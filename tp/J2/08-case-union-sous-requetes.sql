-- Module SQL CODA 2026
-- =====================================================================
-- J2 · 08 · CASE, UNION, sous-requêtes
-- Lancer : \i tp/J2/08-case-union-sous-requetes.sql
-- =====================================================================
\ir ../../sql/maj-outils.sql
\ir ../../sql/reset-ecole.sql

-- Observez d'abord : la sous-requête seule, puis la requête complète.
SELECT id_etablissement FROM ecole.etablissement WHERE ville = 'Dijon';
SELECT nom, prenom FROM ecole.etudiant
WHERE id_etablissement IN (SELECT id_etablissement FROM ecole.etablissement WHERE ville = 'Dijon');

-- j2_26 · Le relevé d'Algorithmique (cours 2) écrit une mention à côté de
--         chaque note : 'très bien' à partir de 16, 'bien' à partir de 14,
--         'assez bien' à partir de 12, 'passable' à partir de 10,
--         'insuffisant' en dessous. id_etudiant, valeur, mention.
-- Colonnes attendues : id_etudiant, valeur, mention
SELECT tp.verifier('j2_26', $$
    -- votre requête ici
$$);

-- j2_27 · Le jury de Bases de données (cours 1) veut un résultat par note :
--         'absent' si la note manque, 'validé' à partir de 10, 'non validé'
--         sinon. Un absent ne doit jamais sortir « validé ».
--         id_etudiant, valeur, resultat.
-- Colonnes attendues : id_etudiant, valeur, resultat
SELECT tp.verifier('j2_27', $$
    -- votre requête ici
$$);

-- j2_28 · Léa Martin (id_etudiant 1) a perdu son emploi du temps.
--         Retrouvez les titres de ses cours, sans écrire leurs numéros à
--         la main : titre.
-- Colonnes attendues : titre
SELECT tp.verifier('j2_28', $$
    -- votre requête ici
$$);

-- j2_29 · Le responsable pédagogique reçoit en entretien tout étudiant qui
--         a au moins une note sous 10, ou au moins une absence. Une seule
--         convocation par étudiant : id_etudiant.
-- Colonnes attendues : id_etudiant
SELECT tp.verifier('j2_29', $$
    -- votre requête ici
$$);

-- j2_30 · Le cours 1 est-il noté plus large ? Les notes du cours 1
--         strictement au-dessus de la meilleure note d'Algorithmique
--         (cours 2), sans écrire cette note : id_etudiant, valeur.
-- Colonnes attendues : id_etudiant, valeur
SELECT tp.verifier('j2_30', $$
    -- votre requête ici
$$);

-- Question · Remplacez IN par = dans la requête « Observez » du début.
--            Que dit PostgreSQL, et pourquoi ?
-- à vous :

