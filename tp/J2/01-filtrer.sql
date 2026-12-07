-- Module SQL CODA 2026
-- =====================================================================
-- J2 · 01 · Filtrer : comparaisons, BETWEEN, IN, LIKE, AND / OR
-- Lancer : \i tp/J2/01-filtrer.sql
-- =====================================================================
\ir ../../sql/reset-ecole.sql

-- j2_01 · La scolarité refait les cartes d'étudiant des étudiants nés en
--         2007 : il lui faut leur nom, prénom et date de naissance.
-- Colonnes attendues : nom, prenom, date_naissance
SELECT tp.verifier('j2_01', $$
    -- votre requête ici
$$);

-- j2_02 · Une entreprise cherche un stagiaire en data. Elle veut voir les
--         cours des catégories Données et Mathématiques : titre, catégorie.
-- Colonnes attendues : titre, categorie
SELECT tp.verifier('j2_02', $$
    -- votre requête ici
$$);

-- j2_03 · Une copie a été rendue sans nom complet : on ne lit que la
--         première lettre du nom, un M. À qui peut-elle être ? nom, prénom.
-- Colonnes attendues : nom, prenom
SELECT tp.verifier('j2_03', $$
    -- votre requête ici
$$);

-- j2_04 · Sortie au musée pour Dijon (établissement 1) et Orléans (2) :
--         les étudiants nés en 2008 doivent rapporter une autorisation
--         signée. Lesquels ? nom, prénom.
--         Essayez d'abord sans parenthèses et comptez les lignes.
-- Colonnes attendues : nom, prenom
SELECT tp.verifier('j2_04', $$
    -- votre requête ici
$$);

-- Question · Sans parenthèses, la requête j2_04 renvoie plus de lignes.
--            Lesquelles, et pourquoi ?
-- à vous :

