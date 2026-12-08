-- Module SQL CODA 2026
-- =====================================================================
-- J2 · 03b · Échauffement : une règle, une contrainte
-- Lancer : \i tp/J2/03b-contraintes-une-par-une.sql   (relançable)
-- =====================================================================
-- Une médiathèque. 5 règles, 5 petites tables, 5 contraintes.
-- À chaque étape : ajoutez UN mot-clé dans le CREATE TABLE, relancez.
-- tp.rejete  = cet INSERT doit être refusé  -> OK quand la contrainte existe
-- tp.accepte = cet INSERT doit passer       -> reste OK
-- =====================================================================
SET client_min_messages = warning;
DROP SCHEMA IF EXISTS media CASCADE;
CREATE SCHEMA media;
RESET client_min_messages;


-- Étape 1 · NOT NULL · « Un adhérent a forcément un nom. »
-- à vous :

CREATE TABLE media.adherent (
    nom text
);
SELECT tp.rejete ('j2_c01', $$INSERT INTO media.adherent VALUES (NULL)$$);
SELECT tp.accepte('j2_c02', $$INSERT INTO media.adherent VALUES ('Lina')$$);


-- Étape 2 · UNIQUE · « Deux cartes n'ont jamais le même numéro. »
-- à vous :

CREATE TABLE media.carte (
    numero text
);
INSERT INTO media.carte VALUES ('C-001');
SELECT tp.rejete ('j2_c03', $$INSERT INTO media.carte VALUES ('C-001')$$);
SELECT tp.accepte('j2_c04', $$INSERT INTO media.carte VALUES ('C-002')$$);


-- Étape 3 · CHECK · « Une pénalité de retard est toujours positive. »
-- à vous :

CREATE TABLE media.penalite (
    montant numeric
);
SELECT tp.rejete ('j2_c05', $$INSERT INTO media.penalite VALUES (-2)$$);
SELECT tp.accepte('j2_c06', $$INSERT INTO media.penalite VALUES (1.50)$$);


-- Étape 4 · REFERENCES · « On ne réserve que les livres du catalogue. »
-- La table livre est donnée (livres 1, 2 et 3) : complétez reservation.
CREATE TABLE media.livre (
    id_livre integer PRIMARY KEY,
    titre    text
);
INSERT INTO media.livre VALUES (1, 'Le Petit Prince'), (2, 'Astérix'), (3, 'Dune');
-- à vous :

CREATE TABLE media.reservation (
    id_livre integer
);
SELECT tp.rejete ('j2_c07', $$INSERT INTO media.reservation VALUES (99)$$);
SELECT tp.accepte('j2_c08', $$INSERT INTO media.reservation VALUES (3)$$);


-- Étape 5 · UNIQUE (a, b) · « Un lecteur donne UN avis par livre,
--           mais il peut donner son avis sur plusieurs livres. »
-- Ici, la contrainte s'écrit en bas du CREATE TABLE.
-- à vous :

CREATE TABLE media.avis (
    id_livre integer,
    pseudo   text
);
INSERT INTO media.avis VALUES (1, 'lina42');
SELECT tp.rejete ('j2_c09', $$INSERT INTO media.avis VALUES (1, 'lina42')$$);
SELECT tp.accepte('j2_c10', $$INSERT INTO media.avis VALUES (2, 'lina42')$$);
