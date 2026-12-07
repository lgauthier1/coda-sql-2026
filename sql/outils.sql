-- =====================================================================
-- Schema "tp" - self-check and measurement tools for the exercises
--
--   SELECT tp.verifier('j2_03', $$ SELECT ... $$);
--       runs the query, compares its result with the expected fingerprint
--       (row count + md5 of the rows, never the solution itself) and
--       answers OK or KO with a hint.
--
--   SELECT tp.controle('j2_18', <condition>, 'message if false');
--       checks the state of the data after an INSERT / UPDATE / DELETE.
--
--   SELECT * FROM tp.mesurer($$ SELECT ... $$, 5);
--       runs EXPLAIN (ANALYZE, BUFFERS) n times: time, buffers, rows.
--       Warning: EXPLAIN ANALYZE really executes the query.
--
-- Expected fingerprints: sql/tp-attendus.sql.
-- =====================================================================
SET client_min_messages = warning;
DROP SCHEMA IF EXISTS tp CASCADE;
CREATE SCHEMA tp;

CREATE TABLE tp.attendu (
    code              text PRIMARY KEY,      -- j2_03 = day 2, exercise 3
    ordonne           boolean NOT NULL DEFAULT false,  -- true: row order is checked
    colonnes          text NOT NULL,         -- expected columns, in order
    indice            text,                  -- hint shown on KO
    nb_lignes         integer,
    empreinte         text,                  -- md5 of the rows (in order if ordonne)
    empreinte_triee   text                   -- md5 of the sorted rows
);

-- Row count, md5 in the result order, md5 of the sorted rows.
CREATE FUNCTION tp.empreinte(requete text,
                             OUT nb_lignes integer, OUT empreinte text, OUT empreinte_triee text)
LANGUAGE plpgsql AS $f$
DECLARE
    q text := rtrim(btrim(requete), E'; \n\t');
BEGIN
    EXECUTE format(
        'SELECT count(*)::int,
                md5(coalesce(string_agg(x, E''\n'' ORDER BY n), '''')),
                md5(coalesce(string_agg(x, E''\n'' ORDER BY x), ''''))
           FROM (SELECT t::text AS x, row_number() OVER () AS n FROM (%s) t) s', q)
    INTO nb_lignes, empreinte, empreinte_triee;
END $f$;

CREATE FUNCTION tp.verifier(code_exo text, requete text)
RETURNS text
LANGUAGE plpgsql AS $f$
DECLARE
    a          tp.attendu;
    r          record;
    obtenu     text;
    attendu    text;
BEGIN
    SELECT * INTO a FROM tp.attendu WHERE code = code_exo;
    IF NOT FOUND THEN
        RETURN code_exo || ' : exercice inconnu (vérifiez le code)';
    END IF;
    IF btrim(regexp_replace(requete, '--[^\n]*', '', 'g'), E' \n\t\r') = '' THEN
        RETURN code_exo || ' : à faire';
    END IF;

    BEGIN
        r := tp.empreinte(requete);
    EXCEPTION WHEN OTHERS THEN
        RETURN code_exo || ' : ERREUR SQL - ' || SQLERRM;
    END;

    -- Teacher mode: record instead of checking
    IF current_setting('tp.enregistrer', true) = 'on' THEN
        UPDATE tp.attendu
           SET nb_lignes = r.nb_lignes, empreinte = r.empreinte, empreinte_triee = r.empreinte_triee
         WHERE code = code_exo;
        RETURN code_exo || ' : enregistré (' || r.nb_lignes || ' ligne(s))';
    END IF;

    obtenu  := CASE WHEN a.ordonne THEN r.empreinte ELSE r.empreinte_triee END;
    attendu := CASE WHEN a.ordonne THEN a.empreinte ELSE a.empreinte_triee END;
    IF obtenu = attendu THEN
        RETURN code_exo || ' : OK (' || r.nb_lignes || ' ligne(s))';
    END IF;
    IF r.nb_lignes <> a.nb_lignes THEN
        RETURN format('%s : KO - %s ligne(s) obtenue(s), %s attendue(s). Colonnes attendues : %s.%s',
                      code_exo, r.nb_lignes, a.nb_lignes, a.colonnes,
                      coalesce(' Indice : ' || a.indice, ''));
    END IF;
    IF a.ordonne AND r.empreinte_triee = a.empreinte_triee THEN
        RETURN code_exo || ' : KO - les bonnes lignes, mais pas dans le bon ordre (ORDER BY ?)';
    END IF;
    RETURN format('%s : KO - bon nombre de lignes, valeurs différentes. Colonnes attendues, dans cet ordre : %s.%s',
                  code_exo, a.colonnes, coalesce(' Indice : ' || a.indice, ''));
END $f$;

CREATE FUNCTION tp.controle(code_exo text, condition boolean, message_ko text)
RETURNS text
LANGUAGE sql AS $f$
    SELECT code_exo || CASE WHEN condition THEN ' : OK'
                            ELSE ' : KO - ' || message_ko END;
$f$;

-- Counter-example: the statement MUST be refused by a constraint.
-- The statement is always undone (subtransaction), accepted or not.
CREATE FUNCTION tp.rejete(code_exo text, instruction text)
RETURNS text
LANGUAGE plpgsql AS $f$
BEGIN
    BEGIN
        EXECUTE instruction;
        RAISE EXCEPTION USING ERRCODE = 'P0001', MESSAGE = '__accepte__';
    EXCEPTION WHEN OTHERS THEN
        IF SQLERRM = '__accepte__' THEN
            RETURN code_exo || ' : KO - accepté alors qu''il devrait être refusé';
        END IF;
        -- A missing table or column is not a refusal by a constraint
        IF SQLSTATE IN ('42P01', '42703') THEN
            RETURN code_exo || ' : à faire - ' || SQLERRM;
        END IF;
        RETURN code_exo || ' : OK (refusé : ' || SQLERRM || ')';
    END;
END $f$;

-- Valid example: the statement MUST be accepted. Always undone too.
CREATE FUNCTION tp.accepte(code_exo text, instruction text)
RETURNS text
LANGUAGE plpgsql AS $f$
BEGIN
    BEGIN
        EXECUTE instruction;
        RAISE EXCEPTION USING ERRCODE = 'P0001', MESSAGE = '__accepte__';
    EXCEPTION WHEN OTHERS THEN
        IF SQLERRM = '__accepte__' THEN
            RETURN code_exo || ' : OK (accepté)';
        END IF;
        RETURN code_exo || ' : KO - refusé alors qu''il est valide : ' || SQLERRM;
    END;
END $f$;

-- n executions of EXPLAIN (ANALYZE, BUFFERS): one row per execution.
-- shared_hit = pages found in PostgreSQL's shared buffers,
-- shared_read = pages requested from the OS (OS cache or disk: SQL cannot tell).
CREATE FUNCTION tp.mesurer(requete text, n integer DEFAULT 5)
RETURNS TABLE (execution integer, temps_ms numeric, shared_hit bigint, shared_read bigint,
               lignes numeric, noeud_racine text, lignes_estimees numeric)
LANGUAGE plpgsql AS $f$
DECLARE
    plan json;
    q text := rtrim(btrim(requete), E'; \n\t');
BEGIN
    FOR i IN 1..n LOOP
        EXECUTE 'EXPLAIN (ANALYZE, BUFFERS, FORMAT JSON) ' || q INTO plan;
        execution       := i;
        temps_ms        := round((plan -> 0 ->> 'Execution Time')::numeric, 2);
        shared_hit      := (plan -> 0 -> 'Plan' ->> 'Shared Hit Blocks')::bigint;
        shared_read     := (plan -> 0 -> 'Plan' ->> 'Shared Read Blocks')::bigint;
        lignes          := (plan -> 0 -> 'Plan' ->> 'Actual Rows')::numeric;
        noeud_racine    := plan -> 0 -> 'Plan' ->> 'Node Type';
        lignes_estimees := (plan -> 0 -> 'Plan' ->> 'Plan Rows')::numeric;
        RETURN NEXT;
    END LOOP;
END $f$;

RESET client_min_messages;
