-- Module SQL CODA 2026
-- =====================================================================
-- J2 · 05 · INSERT, UPDATE, DELETE
-- Lancer : \i tp/J2/05-modifier.sql
-- Ce fichier commence par réinitialiser le schéma ecole : relancez-le
-- autant de fois que nécessaire.
-- =====================================================================
\ir ../../sql/reset-ecole.sql

-- ---------------------------------------------------------------------
-- INSERT
-- ---------------------------------------------------------------------
-- j2_13 · Inscrivez-vous comme étudiant de CODA Dijon (établissement 1),
--         email 'moi@coda.local', sans donner d'id_etudiant : la base le
--         choisit. Ajoutez RETURNING id_etudiant pour le voir.
-- à vous :

SELECT tp.controle('j2_13',
    EXISTS (SELECT 1 FROM ecole.etudiant WHERE email = 'moi@coda.local' AND id_etablissement = 1),
    'aucun étudiant avec l''email moi@coda.local dans l''établissement 1');

-- j2_14 · Inscrivez cet étudiant au cours « Bases de données relationnelles »
--         sans écrire les identifiants à la main : retrouvez-les avec des
--         sous-requêtes (SELECT ... WHERE email = ..., WHERE titre = ...).
-- à vous :

SELECT tp.controle('j2_14',
    EXISTS (SELECT 1 FROM ecole.inscription i
             JOIN ecole.etudiant e ON e.id_etudiant = i.id_etudiant
            WHERE e.email = 'moi@coda.local' AND i.id_cours = 1),
    'l''inscription au cours 1 est introuvable');

-- ---------------------------------------------------------------------
-- UPDATE
-- ---------------------------------------------------------------------
-- Avant chaque UPDATE ou DELETE : écrivez d'abord le SELECT avec le même
-- WHERE, et vérifiez les lignes visées. WHERE n'est pas obligatoire pour
-- SQL : sans lui, TOUTES les lignes sont modifiées. C'est parfois voulu,
-- le plus souvent une erreur.

-- j2_15 · Hugo Bernard donne son téléphone : 06 11 22 33 02.
-- à vous :

SELECT tp.controle('j2_15',
    (SELECT telephone FROM ecole.etudiant WHERE id_etudiant = 2) = '06 11 22 33 02'
    AND (SELECT count(*) FROM ecole.etudiant WHERE telephone = '06 11 22 33 02') = 1,
    'le téléphone de Hugo Bernard (id 2), et lui seul, doit valoir 06 11 22 33 02');

-- j2_16 · Les cours de la catégorie Données gagnent 1 crédit.
-- à vous :

SELECT tp.controle('j2_16',
    (SELECT sum(credits) FROM ecole.cours) = 33
    AND (SELECT credits FROM ecole.cours WHERE id_cours = 1) = 7,
    'seuls les cours Données doivent gagner 1 crédit (total attendu : 33)');

-- ---------------------------------------------------------------------
-- DELETE
-- ---------------------------------------------------------------------
-- j2_17 · Supprimez les notes non saisies (valeur NULL) du cours 1.
-- à vous :

SELECT tp.controle('j2_17',
    NOT EXISTS (SELECT 1 FROM ecole.note WHERE id_cours = 1 AND valeur IS NULL)
    AND (SELECT count(*) FROM ecole.note) = 45,
    'il doit rester 45 notes, sans NULL dans le cours 1');

-- j2_18 · Paul Bonnet (18) quitte l'école : supprimez-le. Puis essayez de
--         supprimer Léa Martin (1) : que se passe-t-il, et pourquoi ?
-- à vous :

DELETE FROM ecole.etudiant WHERE id_etudiant = 1; -- erreur attendue
SELECT tp.controle('j2_18',
    NOT EXISTS (SELECT 1 FROM ecole.etudiant WHERE id_etudiant = 18)
    AND EXISTS (SELECT 1 FROM ecole.etudiant WHERE id_etudiant = 1),
    'Paul Bonnet (18) doit être supprimé, Léa Martin (1) toujours présente');
-- à vous :

