-- =====================================================================
-- Schema "boutique" - generated data for the performance exercises.
-- Deterministic: setseed() makes random() give the same values on every
-- machine, so everyone gets the same rows.
--
-- Size = scale (default 1):
--   scale 1  ->  10 000 clients, 100 000 orders, about 300 000 lines
--                (about 40 MB, a few seconds on a laptop)
--   scale 5  ->  50 000 clients, 500 000 orders, about 1.5 million lines
--
-- From psql:
--   \i sql/boutique/load.sql                       (scale 1)
--   \set scale 5
--   \i sql/boutique/load.sql                       (scale 5)
-- =====================================================================
\set ON_ERROR_STOP on
\if :{?scale}
\else
\set scale 1
\endif
\echo 'Chargement de boutique, scale =' :scale '...'
SET client_min_messages = warning;
DROP SCHEMA IF EXISTS boutique CASCADE;
CREATE SCHEMA boutique;
SET search_path TO boutique;
\ir ddl.sql

SELECT setseed(0.42);

-- Clients: skewed cities (Paris 30 %, Lyon 15 %, ... Dijon 4 %)
INSERT INTO client (nom, email, ville, date_inscription)
SELECT 'Client ' || i,
       'client' || i || '@exemple.test',
       CASE WHEN r < 0.30 THEN 'Paris'      WHEN r < 0.45 THEN 'Lyon'
            WHEN r < 0.57 THEN 'Marseille'  WHEN r < 0.67 THEN 'Toulouse'
            WHEN r < 0.76 THEN 'Bordeaux'   WHEN r < 0.84 THEN 'Lille'
            WHEN r < 0.91 THEN 'Nantes'     WHEN r < 0.96 THEN 'Strasbourg'
            ELSE 'Dijon' END,
       DATE '2022-01-01' + (random() * 1400)::int
FROM (SELECT i, random() AS r FROM generate_series(1, 10000 * :scale) AS i) s;

-- Products: 1 000, whatever the scale
INSERT INTO produit (nom, categorie, prix)
SELECT 'Produit ' || i,
       (ARRAY['Informatique', 'Audio', 'Accessoires', 'Maison', 'Livres',
              'Sport', 'Jeux', 'Bureau'])[1 + (i % 8)],
       round((2 + random() * 498)::numeric, 2)
FROM generate_series(1, 1000) AS i;

-- Orders: 85 % delivered, 12 % in progress, 3 % cancelled; 2024-2025
INSERT INTO commande (id_client, date_commande, statut, montant_total)
SELECT 1 + floor(random() * 10000 * :scale)::int,
       DATE '2024-01-01' + floor(random() * 731)::int,
       CASE WHEN r < 0.85 THEN 'livree' WHEN r < 0.97 THEN 'en_cours' ELSE 'annulee' END,
       0
FROM (SELECT random() AS r FROM generate_series(1, 100000 * :scale)) s;

-- Lines: 1 to 5 distinct products per order (3 on average).
-- No random() here: the result must not depend on the join order chosen
-- by the planner, so quantities are computed from (order, line number).
INSERT INTO ligne_commande (id_commande, id_produit, quantite, prix_unitaire)
SELECT c.id_commande,
       1 + ((c.id_commande * 7919 + k * 729) % 1000),
       1 + ((c.id_commande * 31 + k * 17) % 4)::int,
       p.prix
FROM commande c
CROSS JOIN LATERAL generate_series(1, 1 + (c.id_commande * 2654435761 % 5)::int) AS k
JOIN produit p ON p.id_produit = 1 + ((c.id_commande * 7919 + k * 729) % 1000);

-- Stored total = sum of the lines
UPDATE commande c
   SET montant_total = s.total
  FROM (SELECT id_commande, sum(quantite * prix_unitaire) AS total
          FROM ligne_commande GROUP BY id_commande) s
 WHERE s.id_commande = c.id_commande;

RESET client_min_messages;
VACUUM ANALYZE client, produit, commande, ligne_commande;
SELECT (SELECT count(*) FROM client)         AS clients,
       (SELECT count(*) FROM commande)       AS commandes,
       (SELECT count(*) FROM ligne_commande) AS lignes,
       pg_size_pretty(sum(pg_total_relation_size(c.oid))) AS taille
FROM pg_class c JOIN pg_namespace n ON n.oid = c.relnamespace
WHERE n.nspname = 'boutique' AND c.relkind = 'r';
\set ON_ERROR_STOP off
