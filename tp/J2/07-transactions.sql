-- Module SQL CODA 2026
-- =====================================================================
-- J2 · 07 · Transactions : COMMIT, ROLLBACK, échec, SAVEPOINT, RETURNING
-- Lancer : \i tp/J2/07-transactions.sql   (réinitialise ecole au début)
-- Regardez l'invite de psql : coda=*#  = transaction en cours,
--                             coda=!#  = transaction en échec.
-- =====================================================================
\ir ../../sql/reset-ecole.sql

-- ---------------------------------------------------------------------
-- 1. ROLLBACK annule tout depuis BEGIN, même un DELETE ou un TRUNCATE
-- ---------------------------------------------------------------------
BEGIN;
DELETE FROM ecole.note;
SELECT count(*) AS notes_pendant FROM ecole.note;
ROLLBACK;
SELECT count(*) AS notes_apres_rollback FROM ecole.note;

-- j2_22 · Dans une transaction : videz ecole.note avec TRUNCATE, vérifiez
--         qu'elle est vide, puis annulez. Les 47 notes doivent revenir.
-- à vous :

SELECT tp.controle('j2_22', (SELECT count(*) FROM ecole.note) = 47,
    'les 47 notes doivent être revenues après ROLLBACK');

-- ---------------------------------------------------------------------
-- 2. Une erreur met la transaction en échec
-- ---------------------------------------------------------------------
BEGIN;
INSERT INTO ecole.cours (titre, categorie, credits) VALUES ('Cours A', 'Informatique', 2);
INSERT INTO ecole.cours (titre, categorie, credits) VALUES ('Cours B', 'Informatique', 99); -- erreur attendue
SELECT count(*) FROM ecole.cours; -- erreur attendue
-- « current transaction is aborted » : plus rien n'est exécuté jusqu'à la
-- fin de la transaction. COMMIT ici ne validerait rien : il ferait un ROLLBACK.
ROLLBACK;
SELECT tp.controle('j2_23',
    NOT EXISTS (SELECT 1 FROM ecole.cours WHERE titre = 'Cours A'),
    'Cours A ne doit pas exister : la transaction a été annulée en entier');

-- ---------------------------------------------------------------------
-- 3. SAVEPOINT : annuler une partie seulement
-- ---------------------------------------------------------------------
-- j2_24 · Dans une seule transaction : insérez le cours 'Cours A' (2 crédits),
--         posez un SAVEPOINT, tentez 'Cours B' avec 99 crédits (refusé),
--         revenez au SAVEPOINT, insérez 'Cours C' (3 crédits), validez.
-- à vous :

SELECT tp.controle('j2_24',
    EXISTS (SELECT 1 FROM ecole.cours WHERE titre = 'Cours A')
    AND EXISTS (SELECT 1 FROM ecole.cours WHERE titre = 'Cours C')
    AND NOT EXISTS (SELECT 1 FROM ecole.cours WHERE titre = 'Cours B'),
    'attendus : Cours A et Cours C présents, Cours B absent');

-- ---------------------------------------------------------------------
-- 4. Récupérer les identifiants créés : RETURNING, pas LASTVAL()
-- ---------------------------------------------------------------------
-- Le piège : LASTVAL() rend la dernière valeur de N'IMPORTE QUELLE séquence
-- utilisée dans la session.
INSERT INTO ecole.cours (titre, categorie, credits) VALUES ('Cours D', 'Données', 2);
INSERT INTO ecole.etudiant (nom, prenom, email, date_naissance, id_etablissement)
VALUES ('Nouveau', 'Né', 'nouveau@coda.local', '2008-01-01', 3);
SELECT lastval() AS lastval_cense_etre_le_cours,
       (SELECT id_cours FROM ecole.cours WHERE titre = 'Cours D') AS vrai_id_cours;

-- j2_25 · En UNE instruction : créez le cours 'Cours E' (Informatique,
--         2 crédits) et inscrivez-y tous les étudiants de CODA Avignon (3),
--         en récupérant l'id du cours avec RETURNING dans un WITH.
-- à vous :

SELECT tp.controle('j2_25',
    (SELECT count(*) FROM ecole.inscription i JOIN ecole.cours c ON c.id_cours = i.id_cours
      WHERE c.titre = 'Cours E')
    = (SELECT count(*) FROM ecole.etudiant WHERE id_etablissement = 3),
    'chaque étudiant de l''établissement 3 doit être inscrit au Cours E');

-- Question · Pourquoi les id_cours de Cours C, D, E ne se suivent-ils pas
--            forcément ? Est-ce un problème ?
-- à vous :

