-- Module SQL CODA 2026
-- =====================================================================
-- J1 · 01 · Premiers pas : psql, la base ecole, SELECT et WHERE
--
-- Ouvrir psql :      docker compose exec db psql
-- Lancer ce fichier : \i tp/J1/01-premiers-pas.sql
-- Chaque exercice affiche OK, KO (avec un indice) ou « à faire ».
-- Modifiez le fichier dans votre éditeur, puis relancez \i : c'est la boucle.
-- =====================================================================

-- Commandes psql (commencent par \, sans point-virgule) à essayer d'abord :
--   \dn                  liste des schémas
--   \dt ecole.*          tables du schéma ecole
--   \d ecole.etudiant    colonnes, clé primaire, clés étrangères
--   \x                   affichage vertical (pratique pour les lignes larges)
--   \q                   quitter psql

-- j1_01 · Pour voir le mécanisme : écrivez  SELECT * FROM ecole.etablissement
--         entre les deux $$, puis relancez le fichier.
-- Colonnes attendues : id_etablissement, nom, ville
SELECT tp.verifier('j1_01', $$
    -- votre requête ici
$$);

-- j1_02 · Le titre et le nombre de crédits de tous les cours.
-- Colonnes attendues : titre, credits
SELECT tp.verifier('j1_02', $$
    -- votre requête ici
$$);

-- j1_03 · Le nom, le prénom et l'email de tous les étudiants.
-- Colonnes attendues : nom, prenom, email
SELECT tp.verifier('j1_03', $$
    -- votre requête ici
$$);

-- j1_04 · Un cours d'un crédit représente 10 heures de travail.
--         Affichez le titre (nommé cours) et le volume horaire (nommé heures).
-- Colonnes attendues : cours, heures
SELECT tp.verifier('j1_04', $$
    -- votre requête ici
$$);

-- j1_05 · Le nom et le prénom des étudiants de l'établissement numéro 1.
-- Colonnes attendues : nom, prenom
SELECT tp.verifier('j1_05', $$
    -- votre requête ici
$$);

-- j1_06 · Le titre et les crédits des cours d'au moins 4 crédits.
-- Colonnes attendues : titre, credits
SELECT tp.verifier('j1_06', $$
    -- votre requête ici
$$);

-- j1_07 · Le prénom et l'email des étudiants dont le nom est Martin.
-- Colonnes attendues : prenom, email
SELECT tp.verifier('j1_07', $$
    -- votre requête ici
$$);

-- Question · Combien d'étudiants s'appellent Martin ? Pourquoi « nom » ne
--            peut-il pas servir d'identifiant ? Répondez en commentaire.
-- à vous :

