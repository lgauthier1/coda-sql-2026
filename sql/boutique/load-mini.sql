-- =====================================================================
-- Schema "boutique_mini" - 4 clients, 6 orders, 12 lines.
-- Small enough to compute every expected result by hand (Friday,
-- data analysis). From psql:  \i sql/boutique/load-mini.sql
-- =====================================================================
\set ON_ERROR_STOP on
\set QUIET on
SET client_min_messages = warning;
DROP SCHEMA IF EXISTS boutique_mini CASCADE;
CREATE SCHEMA boutique_mini;
SET search_path TO boutique_mini;
\ir ddl.sql

INSERT INTO client (id_client, nom, email, ville, date_inscription) VALUES
    (1, 'Alice', 'alice@exemple.test', 'Paris', '2025-11-02'),
    (2, 'Bruno', 'bruno@exemple.test', 'Lyon',  '2025-12-15'),
    (3, 'Chloé', 'chloe@exemple.test', 'Paris', '2026-01-05'),
    (4, 'David', 'david@exemple.test', 'Dijon', '2026-02-01');   -- no order

INSERT INTO produit (id_produit, nom, categorie, prix) VALUES
    (1, 'Clavier',    'Informatique', 40.00),
    (2, 'Souris',     'Informatique', 20.00),
    (3, 'Écran',      'Informatique', 150.00),
    (4, 'Câble HDMI', 'Accessoires',  10.00),
    (5, 'Casque',     'Audio',        60.00);

INSERT INTO commande (id_commande, id_client, date_commande, statut, montant_total) VALUES
    (1, 1, '2026-01-10', 'livree',    90.00),   -- 3 lines
    (2, 1, '2026-02-03', 'livree',   150.00),   -- 1 line
    (3, 2, '2026-01-15', 'livree',    90.00),   -- 2 lines, same amount as order 1
    (4, 2, '2026-02-20', 'annulee',  300.00),   -- cancelled
    (5, 3, '2026-02-11', 'livree',   140.00),   -- 4 lines
    (6, 3, '2026-03-01', 'en_cours',  40.00);

INSERT INTO ligne_commande (id_commande, id_produit, quantite, prix_unitaire) VALUES
    (1, 1, 1,  40.00), (1, 2, 2,  20.00), (1, 4, 1, 10.00),
    (2, 3, 1, 150.00),
    (3, 5, 1,  60.00), (3, 4, 3,  10.00),
    (4, 3, 2, 150.00),
    (5, 2, 1,  20.00), (5, 1, 1,  40.00), (5, 5, 1, 60.00), (5, 4, 2, 10.00),
    (6, 1, 1,  40.00);

RESET client_min_messages;
\set QUIET off
\echo 'Schéma boutique_mini chargé : 4 clients, 6 commandes, 12 lignes.'
\set ON_ERROR_STOP off
