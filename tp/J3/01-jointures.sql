-- Module SQL CODA 2026
-- =====================================================================
-- J3 · 01 · Jointures : INNER, LEFT, anti-jointure, ON ou WHERE
-- Lancer : \i tp/J3/01-jointures.sql   (réinitialise ecole au début)
-- =====================================================================
\ir ../../sql/reset-ecole.sql

-- j3_01 · Nom et prénom de chaque étudiant, avec le nom de son établissement
--         (colonne nommée etablissement).
-- Colonnes attendues : nom, prenom, etablissement
SELECT tp.verifier('j3_01', $$
    -- votre requête ici
$$);

-- j3_02 · Nom et prénom des étudiants inscrits au cours « Réseaux ».
-- Colonnes attendues : nom, prenom
SELECT tp.verifier('j3_02', $$
    -- votre requête ici
$$);

-- j3_03 · Tous les établissements (colonne etablissement) avec le nom de
--         leurs étudiants, y compris un établissement sans étudiant.
-- Colonnes attendues : etablissement, nom
SELECT tp.verifier('j3_03', $$
    -- votre requête ici
$$);

-- j3_04 · Nom et prénom des étudiants inscrits à aucun cours.
-- Colonnes attendues : nom, prenom
SELECT tp.verifier('j3_04', $$
    -- votre requête ici
$$);

-- j3_05 · Titre des cours sans aucun inscrit, écrit avec NOT EXISTS.
-- Colonnes attendues : titre
SELECT tp.verifier('j3_05', $$
    -- votre requête ici
$$);

-- j3_06 · Tous les cours (titre) avec leurs notes d'au moins 16 (valeur) :
--         un cours sans note d'au moins 16 apparaît quand même, avec NULL.
--         Essayez la condition dans WHERE, puis dans ON, et comptez.
-- Colonnes attendues : titre, valeur
SELECT tp.verifier('j3_06', $$
    -- votre requête ici
$$);

-- Question · Avec la condition dans WHERE, quels cours disparaissent ? Pourquoi ?
-- à vous :


-- j3_07 · NOT IN et NULL. Notes (id_note, valeur) dont la valeur n'apparaît
--         parmi aucune note du cours 5. Comparez les deux écritures :
SELECT count(*) AS avec_not_in
FROM ecole.note n
WHERE n.valeur NOT IN (SELECT valeur FROM ecole.note WHERE id_cours = 5);
--         Le cours 5 contient une note NULL : « x NOT IN (15, NULL, ...) »
--         n'est jamais vrai. Écrivez la version NOT EXISTS (une note NULL
--         n'est égale à aucune valeur : elle fait partie du résultat).
-- Colonnes attendues : id_note, valeur
SELECT tp.verifier('j3_07', $$
    -- votre requête ici
$$);
