-- Module SQL CODA 2026
-- =====================================================================
-- J4 · 01 · Analyse de données : la bonne granularité avant tout
-- Lancer : \i tp/J4/01-analyse.sql
-- Données : boutique_mini (4 clients, 6 commandes, 12 lignes), assez
-- petite pour calculer chaque résultat à la main AVANT d'écrire la requête.
--
-- Méthode pour chaque question :
--   1. une ligne du résultat = quoi ?  2. quelles lignes entrent dans le
--   calcul ?  3. résultat attendu à la main  4. requête  5. comparer.
-- =====================================================================
\ir ../../sql/boutique/load-mini.sql

-- Regardez les données : SELECT * FROM boutique_mini.commande;
--                        SELECT * FROM boutique_mini.ligne_commande;
-- Règle : montant_total d'une commande = somme de quantite * prix_unitaire
-- de ses lignes. Le chiffre d'affaires (CA) ne compte que les commandes livrées.

-- j4_01 · Contrôle qualité avant toute analyse : les commandes dont
--         montant_total ne correspond pas à la somme de leurs lignes
--         (id_commande, montant_total, somme_lignes). On attend 0 ligne.
-- Colonnes attendues : id_commande, montant_total, somme_lignes
SELECT tp.verifier('j4_01', $$
    -- votre requête ici
$$);

-- j4_02 · Le CA total des commandes livrées (une ligne, colonne ca).
--         À la main d'abord : 90 + 150 + 90 + 140 = ?
-- Colonnes attendues : ca
SELECT tp.verifier('j4_02', $$
    -- votre requête ici
$$);

-- Requête rapide, propre, et fausse : CA livré par ville en joignant les lignes.
SELECT cl.ville, SUM(c.montant_total) AS ca_faux
FROM boutique_mini.client cl
JOIN boutique_mini.commande c       ON c.id_client = cl.id_client
JOIN boutique_mini.ligne_commande l ON l.id_commande = c.id_commande
WHERE c.statut = 'livree'
GROUP BY cl.ville;
-- Paris 980 ? La commande 5 (140 €, 4 lignes) est comptée 4 fois.

-- j4_03 · CA livré par ville (ville, ca). Une ligne par ville ayant au
--         moins une commande livrée.
-- Colonnes attendues : ville, ca
SELECT tp.verifier('j4_03', $$
    -- votre requête ici
$$);

-- j4_04 · Panier moyen par client = montant moyen de ses commandes livrées
--         (nom, panier_moyen arrondi à 2). Alice : (90 + 150) / 2 = 120.
-- Colonnes attendues : nom, panier_moyen
SELECT tp.verifier('j4_04', $$
    -- votre requête ici
$$);

-- j4_05 · Nombre moyen d'articles par commande livrée (une ligne,
--         articles_moyen arrondi à 2). Un article = une unité : 2 souris = 2.
--         Pourquoi AVG(quantite) sur les lignes donne-t-il 1,40 ?
-- Colonnes attendues : articles_moyen
SELECT tp.verifier('j4_05', $$
    -- votre requête ici
$$);

-- j4_06 · La ou les plus petites commandes livrées (id_commande,
--         montant_total), ex æquo compris.
-- Colonnes attendues : id_commande, montant_total
SELECT tp.verifier('j4_06', $$
    -- votre requête ici
$$);

-- j4_07 · Les clients qui n'ont aucune commande livrée (nom). Bruno a une
--         commande annulée : est-il concerné ?
-- Colonnes attendues : nom
SELECT tp.verifier('j4_07', $$
    -- votre requête ici
$$);
