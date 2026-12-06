-- Module SQL CODA 2026
-- =====================================================================
-- J1 · 02 · Clés primaires, clés étrangères, contraintes : les provoquer
--
-- Lancer : \i tp/J1/02-cles-et-contraintes.sql
-- Les ERROR affichées sont voulues : chaque instruction marquée
-- « erreur attendue » doit être refusée par la base. Lisez le message :
-- il nomme la contrainte qui protège les données.
-- =====================================================================

-- Q1 · Avec  \d ecole.inscription  : quelle est la clé primaire ?
--      Quelles sont les clés étrangères ? Quelle contrainte UNIQUE, et
--      quelle règle métier exprime-t-elle ?
-- à vous :


-- Q2 · Avec  \d ecole.note  : quelles colonnes acceptent NULL ? Que signifie
--      une note dont la valeur est NULL ? (voir le commentaire de la colonne : \d+ ecole.note)
-- à vous :


-- Pour chaque instruction ci-dessous : exécutez, lisez l'erreur, puis
-- écrivez dans le commentaire le nom de la contrainte et la règle protégée.

-- E1 · Un étudiant rattaché à un établissement qui n'existe pas
INSERT INTO ecole.etudiant (nom, prenom, email, date_naissance, id_etablissement) VALUES ('Test', 'Un', 'un.test@coda.local', '2007-01-01', 99); -- erreur attendue
-- à vous :


-- E2 · Un deuxième étudiant avec l'email de Léa Martin
INSERT INTO ecole.etudiant (nom, prenom, email, date_naissance, id_etablissement) VALUES ('Test', 'Deux', 'lea.martin@coda.local', '2007-01-01', 1); -- erreur attendue
-- à vous :


-- E3 · Un étudiant sans email
INSERT INTO ecole.etudiant (nom, prenom, date_naissance, id_etablissement) VALUES ('Test', 'Trois', '2007-01-01', 1); -- erreur attendue
-- à vous :


-- E4 · Une note de 25 sur 20
INSERT INTO ecole.note (id_etudiant, id_cours, valeur, date_note) VALUES (1, 1, 25, '2026-12-01'); -- erreur attendue
-- à vous :


-- E5 · Inscrire une deuxième fois Léa Martin (1) au cours 1
INSERT INTO ecole.inscription (id_etudiant, id_cours) VALUES (1, 1); -- erreur attendue
-- à vous :


-- E6 · Supprimer l'établissement 1, qui a des étudiants
DELETE FROM ecole.etablissement WHERE id_etablissement = 1; -- erreur attendue
-- à vous :


-- j1_08 · Rien n'a été modifié : toutes les instructions ont été refusées.
SELECT tp.controle('j1_08',
    (SELECT count(*) FROM ecole.etudiant) = 20 AND (SELECT count(*) FROM ecole.etablissement) = 4,
    'les données ont changé : lancez \i sql/reset-ecole.sql');

-- Q3 · L'établissement 4 (Campus Numérique) n'a aucun étudiant.
--      Peut-on le supprimer ? Ne le faites pas : expliquez.
-- à vous :


-- Q4 · Question à garder pour jeudi : la base accepte-t-elle une note pour un
--      cours auquel l'étudiant n'est pas inscrit ? Regardez les contraintes
--      de ecole.note et répondez sans rien insérer.
-- à vous :

