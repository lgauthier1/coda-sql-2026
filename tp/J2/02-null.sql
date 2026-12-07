-- Module SQL CODA 2026
-- =====================================================================
-- J2 · 02 · NULL : l'absence de valeur
-- Lancer : \i tp/J2/02-null.sql
-- psql affiche NULL sous la forme [NULL] (réglage du cours).
-- =====================================================================
\ir ../../sql/reset-ecole.sql

-- Observez d'abord : combien de lignes renvoie chaque requête ?
SELECT count(*) AS egal_null     FROM ecole.etudiant WHERE telephone = NULL;
SELECT count(*) AS different_null FROM ecole.etudiant WHERE telephone <> NULL;
SELECT count(*) AS is_null        FROM ecole.etudiant WHERE telephone IS NULL;
SELECT NULL = NULL AS null_egal_null;

-- Question · Pourquoi les deux premières requêtes renvoient-elles 0 ?
-- à vous :


-- j2_05 · Les SMS de rappel des examens partent demain. Qui ne les
--         recevra pas, faute de téléphone connu ? nom, prénom.
-- Colonnes attendues : nom, prenom
SELECT tp.verifier('j2_05', $$
    -- votre requête ici
$$);

-- j2_06 · Avant le jury, chaque note manquante doit être expliquée par
--         le professeur. Lesquelles ? id_etudiant, id_cours.
-- Colonnes attendues : id_etudiant, id_cours
SELECT tp.verifier('j2_06', $$
    -- votre requête ici
$$);

-- j2_07 · Le jury prépare les rattrapages : les notes qui ne valident pas
--         le cours. La règle de l'école dit
--         « un cours est validé avec une note d'au moins 10 ; un absent
--         ne valide pas ». Affichez id_etudiant, id_cours, valeur.
--         Comparez avec  WHERE NOT (valeur >= 10).
-- Colonnes attendues : id_etudiant, id_cours, valeur
SELECT tp.verifier('j2_07', $$
    -- votre requête ici
$$);

-- j2_08 · La direction d'Orléans (établissement 2) imprime une liste
--         d'appel : nom, prénom et téléphone, avec 'non renseigné' à la
--         place d'un téléphone inconnu (colonne nommée telephone).
-- Colonnes attendues : nom, prenom, telephone
SELECT tp.verifier('j2_08', $$
    -- votre requête ici
$$);
