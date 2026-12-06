-- Module SQL CODA 2026
-- =====================================================================
-- J2 · 01 · Filtrer : comparaisons, BETWEEN, IN, LIKE, AND / OR
-- Lancer : \i tp/J2/01-filtrer.sql
-- =====================================================================

-- j2_01 · Nom, prénom et date de naissance des étudiants nés en 2007.
-- Colonnes attendues : nom, prenom, date_naissance
SELECT tp.verifier('j2_01', $$
    -- votre requête ici
$$);

-- j2_02 · Titre et catégorie des cours de catégorie Données ou Mathématiques.
-- Colonnes attendues : titre, categorie
SELECT tp.verifier('j2_02', $$
    -- votre requête ici
$$);

-- j2_03 · Nom et prénom des étudiants dont le nom commence par M.
-- Colonnes attendues : nom, prenom
SELECT tp.verifier('j2_03', $$
    -- votre requête ici
$$);

-- j2_04 · Étudiants des établissements 1 ou 2, nés en 2008 : nom, prénom.
--         Essayez d'abord sans parenthèses et comptez les lignes.
-- Colonnes attendues : nom, prenom
SELECT tp.verifier('j2_04', $$
    -- votre requête ici
$$);

-- Question · Sans parenthèses, la requête j2_04 renvoie plus de lignes.
--            Lesquelles, et pourquoi ?
-- à vous :

