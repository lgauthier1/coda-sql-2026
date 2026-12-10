-- Module SQL CODA 2026
-- =====================================================================
-- J3 · 00 · Les quatre jointures sur deux petites tables
-- Lancer : \i tp/J3/00-quatre-jointures.sql   (recrée les tables au début)
-- =====================================================================
-- Le BDE tient la liste des clubs et de leurs membres. Deux tables :
--
--   asso.etudiant                      asso.club
--   id_etudiant  prenom  id_club       id_club  nom
--   1            Léa     1             1        Échecs
--   2            Hugo    1             2        Théâtre
--   3            Inès    2             3        Escalade   <- aucun membre
--   4            Tom     NULL  <- sans club
--
-- Avant d'écrire chaque requête : combien de lignes attendez-vous ?
-- =====================================================================
\ir ../../sql/maj-outils.sql
\ir ../../sql/asso/schema.sql

-- j3_j1 · Le BDE imprime les cartes de membre : une carte par étudiant
--         inscrit dans un club, avec le nom du club (colonnes prenom, club).
-- Colonnes attendues : prenom, club
SELECT tp.verifier('j3_j1', $$
    -- votre requête ici
$$);

-- j3_j2 · Le BDE envoie un mail à TOUS les étudiants, avec leur club s'ils
--         en ont un (colonnes prenom, club). Tom doit recevoir le mail.
-- Colonnes attendues : prenom, club
SELECT tp.verifier('j3_j2', $$
    -- votre requête ici
$$);

-- j3_j3 · Le forum des associations : chaque club a un stand, même sans
--         membre. Écrivez-la avec RIGHT JOIN, en partant de asso.etudiant
--         (colonnes prenom, club).
-- Colonnes attendues : prenom, club
SELECT tp.verifier('j3_j3', $$
    -- votre requête ici
$$);

-- j3_j4 · La même liste que j3_j3, avec LEFT JOIN cette fois.
--         Qu'avez-vous changé ?
-- Colonnes attendues : prenom, club
SELECT tp.verifier('j3_j4', $$
    -- votre requête ici
$$);

-- j3_j5 · Fin d'année : le BDE veut tout voir d'un coup, les étudiants sans
--         club ET les clubs sans membre (colonnes prenom, club).
-- Colonnes attendues : prenom, club
SELECT tp.verifier('j3_j5', $$
    -- votre requête ici
$$);

-- j3_j6 · Le BDE relance les étudiants qui n'ont choisi aucun club
--         (colonne prenom).
-- Colonnes attendues : prenom
SELECT tp.verifier('j3_j6', $$
    -- votre requête ici
$$);

-- j3_j7 · Le club qui n'a aucun membre risque de fermer : lequel ?
--         (colonne club)
-- Colonnes attendues : club
SELECT tp.verifier('j3_j7', $$
    -- votre requête ici
$$);

-- j3_j8 · Le nombre de membres de chaque club, Escalade comprise avec 0
--         (colonnes club, nb_membres).
-- Colonnes attendues : club, nb_membres
SELECT tp.verifier('j3_j8', $$
    -- votre requête ici
$$);
