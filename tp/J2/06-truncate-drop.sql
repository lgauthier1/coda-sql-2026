-- Module SQL CODA 2026
-- =====================================================================
-- J2 · 06 · CREATE TABLE, TRUNCATE, DROP dans un bac à sable
-- Lancer : \i tp/J2/06-truncate-drop.sql
-- Tout se passe dans le schéma bac_a_sable : on peut tout casser.
-- =====================================================================
\ir ../../sql/maj-outils.sql
SET client_min_messages = warning;
DROP SCHEMA IF EXISTS bac_a_sable CASCADE;
CREATE SCHEMA bac_a_sable;
RESET client_min_messages;

-- j2_19 · Créez bac_a_sable.salle : id_salle (identité, clé primaire),
--         nom (texte obligatoire et unique), capacite (entier > 0).
--         Puis bac_a_sable.reservation : id_reservation (identité, PK),
--         id_salle (FK obligatoire vers salle), debut et fin (timestamp
--         obligatoires), avec fin après debut.
-- à vous :

INSERT INTO bac_a_sable.salle (nom, capacite) VALUES ('Turing', 30), ('Lovelace', 24), ('Hopper', 12);
INSERT INTO bac_a_sable.reservation (id_salle, debut, fin)
SELECT s.id_salle, TIMESTAMP '2026-12-14 09:00' + (n || ' days')::interval,
       TIMESTAMP '2026-12-14 12:30' + (n || ' days')::interval
FROM bac_a_sable.salle s CROSS JOIN generate_series(0, 4) AS n;
SELECT tp.rejete('j2_19a', $$INSERT INTO bac_a_sable.salle (nom, capacite) VALUES ('Turing', 10)$$);
SELECT tp.rejete('j2_19b', $$INSERT INTO bac_a_sable.salle (nom, capacite) VALUES ('Vide', 0)$$);
SELECT tp.rejete('j2_19c', $$INSERT INTO bac_a_sable.reservation (id_salle, debut, fin) VALUES (1, '2026-12-14 10:00', '2026-12-14 09:00')$$);
SELECT tp.rejete('j2_19d', $$INSERT INTO bac_a_sable.reservation (id_salle, debut, fin) VALUES (42, '2026-12-14 10:00', '2026-12-14 11:00')$$);

-- Trois façons de vider ou supprimer. Observez chaque résultat.
-- 1. DELETE sans WHERE : supprime toutes les lignes, une par une
--    (et peut être annulé dans une transaction, comme le reste).
DELETE FROM bac_a_sable.reservation;

-- 2. TRUNCATE : vide la table d'un coup (beaucoup plus rapide sur une grosse
--    table). Refusé si une autre table la référence :
TRUNCATE bac_a_sable.salle; -- erreur attendue

-- j2_20 · Videz salle ET reservation en une seule instruction TRUNCATE,
--         et remettez les compteurs d'identité à 1.
-- à vous :

INSERT INTO bac_a_sable.salle (nom, capacite) VALUES ('Nouvelle', 20);
SELECT tp.controle('j2_20',
    (SELECT count(*) FROM bac_a_sable.reservation) = 0
    AND (SELECT id_salle FROM bac_a_sable.salle WHERE nom = 'Nouvelle') = 1,
    'reservation doit être vide et la nouvelle salle doit recevoir l''id 1');

-- 3. DROP : supprime la table elle-même (structure + données).
-- j2_21 · Supprimez la table reservation, puis vérifiez avec \dt bac_a_sable.*
-- à vous :

SELECT tp.controle('j2_21',
    to_regclass('bac_a_sable.reservation') IS NULL AND to_regclass('bac_a_sable.salle') IS NOT NULL,
    'la table reservation doit avoir disparu, salle doit rester');

-- Question · DELETE, TRUNCATE, DROP : lequel garde la structure ? lequel
--            garde les compteurs d'identité ? lequel est bloqué par une FK ?
-- à vous :

