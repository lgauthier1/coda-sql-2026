-- Two tiny tables to see the four joins (Thursday).
-- From psql:  \i sql/asso/schema.sql   (run again at any time)
--   Tom has no club; the climbing club has no member.
SET client_min_messages = warning;
DROP SCHEMA IF EXISTS asso CASCADE;
CREATE SCHEMA asso;
RESET client_min_messages;

CREATE TABLE asso.club (
    id_club integer PRIMARY KEY,
    nom     text NOT NULL UNIQUE
);

CREATE TABLE asso.etudiant (
    id_etudiant integer PRIMARY KEY,
    prenom      text NOT NULL,
    id_club     integer REFERENCES asso.club (id_club)   -- NULL = no club
);

INSERT INTO asso.club VALUES (1, 'Échecs'), (2, 'Théâtre'), (3, 'Escalade');
INSERT INTO asso.etudiant VALUES (1, 'Léa', 1), (2, 'Hugo', 1), (3, 'Inès', 2), (4, 'Tom', NULL);
