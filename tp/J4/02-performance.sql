-- Module SQL CODA 2026
-- =====================================================================
-- J4 · 02 · Analyse des performances : EXPLAIN et index
-- Lancer : \i tp/J4/02-performance.sql
-- Ce fichier recharge le schéma boutique (scale 1 : 100 000 commandes,
-- 300 000 lignes, environ 2 secondes) : les index créés sont repartis.
-- Les vérifications j4_xx supposent scale = 1.
--
-- En classe : sections 1 et 2 (j4_08, j4_09, la question du Seq Scan).
-- Section 3 (j4_13) : bonus en classe si vous avez fini. La suite
-- (sections 4 à 8) est un bonus, à faire à la maison.
--
-- Règles du jeu :
--   * On vérifie le RÉSULTAT avant et après chaque optimisation : une
--     requête plus rapide qui change le résultat est une régression.
--   * EXPLAIN montre le plan estimé, sans exécuter. EXPLAIN ANALYZE
--     EXÉCUTE la requête (attention aux INSERT, UPDATE, DELETE).
--   * PostgreSQL 18 : EXPLAIN ANALYZE affiche les buffers par défaut.
--   * On compare des mesures répétées (tp.mesurer, 5 exécutions), jamais
--     une exécution isolée. Les temps dépendent de la machine : on note
--     aussi les buffers et le plan, qui le sont beaucoup moins.
-- =====================================================================
\set scale 1
\ir ../../sql/boutique/load.sql

-- 0 · Quels index existent déjà ? Un index oublié d'un essai précédent
--     fausserait toutes les comparaisons.
SELECT tablename, indexname, indexdef
FROM pg_indexes WHERE schemaname = 'boutique' ORDER BY tablename, indexname;

-- ---------------------------------------------------------------------
-- 1 · Un index qui aide : les commandes d'un client
-- ---------------------------------------------------------------------
EXPLAIN SELECT id_commande, date_commande, montant_total
        FROM boutique.commande WHERE id_client = 4242;
-- Lisez : nœud (Seq Scan), rows estimées, cost. Puis exécutez et mesurez :
SELECT * FROM tp.mesurer($$
    SELECT id_commande, date_commande, montant_total FROM boutique.commande WHERE id_client = 4242
$$);

-- j4_08 · Le résultat de référence (avant optimisation).
-- Colonnes attendues : id_commande, date_commande, montant_total
SELECT tp.verifier('j4_08', $$
    -- votre requête ici
$$);

-- j4_09 · Créez l'index qui permet de trouver directement les commandes
--         d'un client (nommez-le commande_id_client_idx), puis relancez
--         EXPLAIN et tp.mesurer. Notez le nœud, les buffers et le temps.
-- à vous :

SELECT tp.controle('j4_09',
    EXISTS (SELECT 1 FROM pg_indexes WHERE schemaname = 'boutique'
             AND indexname = 'commande_id_client_idx' AND indexdef LIKE '%(id_client)%'),
    'index commande_id_client_idx sur commande (id_client) introuvable');
EXPLAIN SELECT id_commande, date_commande, montant_total
        FROM boutique.commande WHERE id_client = 4242;
SELECT * FROM tp.mesurer($$
    SELECT id_commande, date_commande, montant_total FROM boutique.commande WHERE id_client = 4242
$$);
-- Même résultat qu'avant l'index ? (doit afficher OK)
SELECT tp.verifier('j4_08', $$
    -- votre requête ici
$$);

-- ---------------------------------------------------------------------
-- 2 · Un index que PostgreSQL n'utilise pas, et il a raison
-- ---------------------------------------------------------------------
CREATE INDEX commande_statut_idx ON boutique.commande (statut);
SELECT statut, count(*), round(100.0 * count(*) / sum(count(*)) OVER (), 1) AS pct
FROM boutique.commande GROUP BY statut ORDER BY statut;
EXPLAIN SELECT * FROM boutique.commande WHERE statut = 'livree';
EXPLAIN SELECT * FROM boutique.commande WHERE statut = 'annulee';
-- Question · Pourquoi un Seq Scan pour 'livree' et pas pour 'annulee' ?
-- à vous :


-- ---------------------------------------------------------------------
-- 3 · Rapide et faux, puis juste (et plus simple)
-- ---------------------------------------------------------------------
-- La requête « CA livré par ville » de l'analyse, sur 100 000 commandes :
SELECT * FROM tp.mesurer($$
    SELECT cl.ville, SUM(c.montant_total) AS ca
    FROM boutique.client cl
    JOIN boutique.commande c       ON c.id_client = cl.id_client
    JOIN boutique.ligne_commande l ON l.id_commande = c.id_commande
    WHERE c.statut = 'livree'
    GROUP BY cl.ville
$$, 3);
-- j4_13 · Écrivez la version juste (ville, ca), mesurez-la, comparez les
--         résultats ET les plans.
-- Colonnes attendues : ville, ca
SELECT tp.verifier('j4_13', $$
    -- votre requête ici
$$);
SELECT * FROM tp.mesurer($$
    SELECT cl.ville, SUM(c.montant_total) AS ca
    FROM boutique.client cl
    JOIN boutique.commande c ON c.id_client = cl.id_client
    WHERE c.statut = 'livree'
    GROUP BY cl.ville
$$, 3);
-- à vous :


-- =====================================================================
-- BONUS, à la maison (facultatif) : sections 4 à 8.
-- =====================================================================

-- ---------------------------------------------------------------------
-- 4 · Estimations contre réalité : une fonction sur la colonne
-- ---------------------------------------------------------------------
CREATE INDEX commande_date_idx ON boutique.commande (date_commande);
EXPLAIN ANALYZE
SELECT count(*) FROM boutique.commande
WHERE extract(year FROM date_commande) = 2025 AND extract(month FROM date_commande) = 3;
-- Comparez « rows » estimées et lignes réelles du nœud de scan.

-- j4_10 · Réécrivez le filtre « mars 2025 » pour qu'il porte sur la colonne
--         elle-même (un intervalle de dates). Même résultat attendu (n).
-- Colonnes attendues : n
SELECT tp.verifier('j4_10', $$
    -- votre requête ici
$$);
EXPLAIN ANALYZE
SELECT count(*) FROM boutique.commande
WHERE date_commande >= DATE '2025-03-01' AND date_commande < DATE '2025-04-01';
-- Question · Pourquoi l'estimation devient-elle juste ?
-- à vous :


-- ---------------------------------------------------------------------
-- 5 · Statistiques périmées et ANALYZE
-- ---------------------------------------------------------------------
CREATE TABLE boutique.evenement (id integer, type text) WITH (autovacuum_enabled = off);
INSERT INTO boutique.evenement SELECT i, 'clic' FROM generate_series(1, 1000) i;
ANALYZE boutique.evenement;
INSERT INTO boutique.evenement SELECT i, 'achat' FROM generate_series(1001, 51000) i;
-- Les statistiques datent d'avant les 50 000 'achat' :
EXPLAIN ANALYZE SELECT * FROM boutique.evenement WHERE type = 'achat';
-- j4_14 · Mettez à jour les statistiques de boutique.evenement, puis relancez
--         l'EXPLAIN ANALYZE : comparez rows estimées et réelles.
-- à vous :

SELECT tp.controle('j4_14',
    EXISTS (SELECT 1 FROM pg_stats WHERE schemaname = 'boutique' AND tablename = 'evenement'
                 AND attname = 'type' AND 'achat' = ANY (most_common_vals::text::text[])),
    'les statistiques de boutique.evenement ne connaissent pas encore la valeur achat');
EXPLAIN ANALYZE SELECT * FROM boutique.evenement WHERE type = 'achat';

-- ---------------------------------------------------------------------
-- 6 · Index composite : l'ordre des colonnes compte
-- ---------------------------------------------------------------------
-- j4_11 · Les 5 dernières commandes du client 4242 (id_commande,
--         date_commande), de la plus récente à la plus ancienne ; à date
--         égale, id_commande décroissant.
-- Colonnes attendues : id_commande, date_commande (l'ordre des lignes est vérifié)
SELECT tp.verifier('j4_11', $$
    -- votre requête ici
$$);
EXPLAIN ANALYZE
SELECT id_commande, date_commande FROM boutique.commande
WHERE id_client = 4242 ORDER BY date_commande DESC, id_commande DESC LIMIT 5;
-- j4_12 · Créez commande_client_date_idx sur (id_client, date_commande,
--         id_commande), relancez l'EXPLAIN : quel nœud a disparu ? Combien
--         de lignes sont lues ?
-- à vous :

SELECT tp.controle('j4_12',
    EXISTS (SELECT 1 FROM pg_indexes WHERE schemaname = 'boutique'
             AND indexname = 'commande_client_date_idx'
             AND indexdef LIKE '%(id_client, date_commande, id_commande)%'),
    'index commande_client_date_idx sur (id_client, date_commande, id_commande) introuvable');
EXPLAIN ANALYZE
SELECT id_commande, date_commande FROM boutique.commande
WHERE id_client = 4242 ORDER BY date_commande DESC, id_commande DESC LIMIT 5;
-- à vous :


-- ---------------------------------------------------------------------
-- 7 · Un index a un coût : stockage et écritures
-- ---------------------------------------------------------------------
SELECT pg_size_pretty(pg_relation_size('boutique.commande')) AS table_commande,
       pg_size_pretty(pg_indexes_size('boutique.commande'))  AS index_commande;
SELECT indexname, pg_size_pretty(pg_relation_size(format('boutique.%I', indexname)::regclass)) AS taille
FROM pg_indexes WHERE schemaname = 'boutique' AND tablename = 'commande' ORDER BY indexname;

-- Même insertion de 100 000 lignes, sans puis avec 4 index secondaires.
-- Notez les deux temps (Time:) ; ils varient d'une machine à l'autre.
CREATE TABLE boutique.copie_sans_index (LIKE boutique.commande);
CREATE TABLE boutique.copie_avec_index (LIKE boutique.commande);
CREATE INDEX ON boutique.copie_avec_index (id_client);
CREATE INDEX ON boutique.copie_avec_index (statut);
CREATE INDEX ON boutique.copie_avec_index (date_commande);
CREATE INDEX ON boutique.copie_avec_index (id_client, date_commande);
\timing on
INSERT INTO boutique.copie_sans_index SELECT * FROM boutique.commande;
INSERT INTO boutique.copie_avec_index SELECT * FROM boutique.commande;
\timing off
-- Question · Faut-il garder commande_statut_idx ? commande_id_client_idx ?
-- à vous :


-- ---------------------------------------------------------------------
-- 8 · Trois caches, à ne pas confondre
-- ---------------------------------------------------------------------
-- DISCARD PLANS vide le cache des PLANS de la session (requêtes préparées).
-- Il ne touche pas aux données en mémoire : shared_hit reste élevé.
DISCARD PLANS;
SELECT * FROM tp.mesurer($$ SELECT count(*) FROM boutique.ligne_commande $$, 3);
-- Les buffers partagés de PostgreSQL (shared_buffers) se vident au
-- redémarrage du serveur :  docker compose restart db  (puis reconnectez-
-- vous et relancez la mesure : shared_read > 0 à la 1re exécution).
-- Le cache du système (Linux de Docker) peut encore servir ces pages :
-- « shared_read » ne dit pas si la page venait du disque ou de la RAM.
-- Une nouvelle connexion ne vide aucun de ces deux caches.
