-- =====================================================================
-- Seed "ecole" - fixed values, no random(): every student gets the same
-- data, so every exercise has one expected result.
-- Cases built in on purpose:
--   * establishment without students (Campus Numérique)
--   * students without inscription (18, 19), course without inscription (8)
--   * NULL telephone, NULL note (absent), homonyms (3 x Martin)
--   * ties: two 18.50 in course 1, two 16.00 in course 2
--   * several notes for one inscription (course 1)
--   * one note without inscription (student 7, course 5)
-- =====================================================================
SET search_path TO ecole, public;

INSERT INTO etablissement (id_etablissement, nom, ville) VALUES
    (1, 'CODA Dijon',        'Dijon'),
    (2, 'CODA Orléans',      'Orléans'),
    (3, 'CODA Avignon',      'Avignon'),
    (4, 'Campus Numérique',  'Dijon');

INSERT INTO etudiant (id_etudiant, nom, prenom, email, date_naissance, telephone, id_etablissement) VALUES
    ( 1, 'Martin',   'Léa',     'lea.martin@coda.local',      '2007-03-14', '06 11 22 33 01', 1),
    ( 2, 'Bernard',  'Hugo',    'hugo.bernard@coda.local',    '2006-11-02', NULL,             1),
    ( 3, 'Martin',   'Lucas',   'lucas.martin@coda.local',    '2007-07-21', '06 11 22 33 03', 1),
    ( 4, 'Petit',    'Chloé',   'chloe.petit@coda.local',     '2008-01-09', '06 11 22 33 04', 1),
    ( 5, 'Durand',   'Nathan',  'nathan.durand@coda.local',   '2006-05-30', NULL,             1),
    ( 6, 'Leroy',    'Inès',    'ines.leroy@coda.local',      '2007-09-17', '06 11 22 33 06', 2),
    ( 7, 'Moreau',   'Jules',   'jules.moreau@coda.local',    '2007-12-03', '06 11 22 33 07', 2),
    ( 8, 'Simon',    'Camille', 'camille.simon@coda.local',   '2006-02-25', '06 11 22 33 08', 2),
    ( 9, 'Laurent',  'Sarah',   'sarah.laurent@coda.local',   '2008-04-12', NULL,             2),
    (10, 'Michel',   'Adam',    'adam.michel@coda.local',     '2007-06-06', '06 11 22 33 10', 2),
    (11, 'Garcia',   'Zoé',     'zoe.garcia@coda.local',      '2007-10-28', '06 11 22 33 11', 3),
    (12, 'Roux',     'Théo',    'theo.roux@coda.local',       '2006-08-19', '06 11 22 33 12', 3),
    (13, 'David',    'Manon',   'manon.david@coda.local',     '2007-01-31', NULL,             3),
    (14, 'Bertrand', 'Louis',   'louis.bertrand@coda.local',  '2008-03-03', '06 11 22 33 14', 3),
    (15, 'Morel',    'Alice',   'alice.morel@coda.local',     '2007-05-15', '06 11 22 33 15', 1),
    (16, 'Fournier', 'Raphaël', 'raphael.fournier@coda.local','2006-12-24', '06 11 22 33 16', 2),
    (17, 'Girard',   'Emma',    'emma.girard@coda.local',     '2007-08-08', '06 11 22 33 17', 3),
    (18, 'Bonnet',   'Paul',    'paul.bonnet@coda.local',     '2008-02-14', '06 11 22 33 18', 1),
    (19, 'Blanc',    'Jade',    'jade.blanc@coda.local',      '2007-11-11', NULL,             2),
    (20, 'Martin',   'Noé',     'noe.martin@coda.local',      '2006-09-09', '06 11 22 33 20', 3);

INSERT INTO cours (id_cours, titre, categorie, credits) VALUES
    (1, 'Bases de données relationnelles', 'Données',        6),
    (2, 'Algorithmique',                   'Informatique',   6),
    (3, 'Développement web',               'Informatique',   4),
    (4, 'Statistiques',                    'Mathématiques',  3),
    (5, 'Réseaux',                         'Informatique',   3),
    (6, 'Python pour la data',             'Données',        4),
    (7, 'Communication professionnelle',   'Communication',  2),
    (8, 'Cryptographie',                   'Mathématiques',  3);

INSERT INTO inscription (id_etudiant, id_cours, date_inscription) VALUES
    ( 1, 1, '2026-09-01'), ( 1, 2, '2026-09-01'), ( 1, 4, '2026-09-02'), ( 1, 6, '2026-09-03'),
    ( 2, 1, '2026-09-01'), ( 2, 2, '2026-09-02'), ( 2, 3, '2026-09-02'),
    ( 3, 1, '2026-09-01'), ( 3, 3, '2026-09-03'), ( 3, 5, '2026-09-04'),
    ( 4, 1, '2026-09-02'), ( 4, 2, '2026-09-02'), ( 4, 6, '2026-09-05'), ( 4, 7, '2026-09-05'),
    ( 5, 2, '2026-09-03'), ( 5, 3, '2026-09-03'),
    ( 6, 1, '2026-09-01'), ( 6, 4, '2026-09-04'), ( 6, 6, '2026-09-04'),
    ( 7, 1, '2026-09-02'), ( 7, 2, '2026-09-02'),
    ( 8, 3, '2026-09-01'), ( 8, 5, '2026-09-01'), ( 8, 7, '2026-09-06'),
    ( 9, 1, '2026-09-03'), ( 9, 6, '2026-09-03'),
    (10, 2, '2026-09-04'), (10, 4, '2026-09-04'),
    (11, 1, '2026-09-01'), (11, 2, '2026-09-01'), (11, 3, '2026-09-02'),
    (12, 3, '2026-09-05'), (12, 7, '2026-09-05'),
    (13, 1, '2026-09-02'), (13, 4, '2026-09-02'), (13, 6, '2026-09-03'),
    (14, 2, '2026-09-03'), (14, 5, '2026-09-03'),
    (15, 1, '2026-09-04'), (15, 3, '2026-09-04'), (15, 6, '2026-09-04'),
    (16, 2, '2026-09-01'), (16, 3, '2026-09-01'), (16, 4, '2026-09-02'),
    (17, 1, '2026-09-06'), (17, 7, '2026-09-06'),
    (20, 6, '2026-09-07');

INSERT INTO note (id_etudiant, id_cours, valeur, date_note) VALUES
    -- Bases de données: two exams
    ( 1, 1, 15.50, '2026-10-05'), ( 1, 1, 17.00, '2026-11-16'),
    ( 2, 1, 11.00, '2026-10-05'), ( 2, 1,  NULL, '2026-11-16'),
    ( 3, 1, 18.50, '2026-10-05'), ( 3, 1, 16.00, '2026-11-16'),
    ( 4, 1,  9.50, '2026-10-05'),
    ( 6, 1, 14.00, '2026-10-05'), ( 6, 1, 12.50, '2026-11-16'),
    ( 7, 1, 18.50, '2026-11-16'),
    ( 9, 1,  7.00, '2026-10-05'),
    (11, 1, 13.00, '2026-10-05'),
    (13, 1, 16.00, '2026-10-05'),
    (15, 1, 10.00, '2026-11-16'),
    (17, 1,  NULL, '2026-10-05'),
    -- Algorithmique
    ( 1, 2, 12.00, '2026-10-12'), ( 2, 2, 14.50, '2026-10-12'), ( 4, 2, 16.00, '2026-10-12'),
    ( 5, 2,  8.50, '2026-10-12'), ( 7, 2, 11.00, '2026-10-12'), (10, 2, 13.50, '2026-10-12'),
    (11, 2, 15.00, '2026-10-12'), (14, 2,  9.00, '2026-10-12'), (16, 2, 16.00, '2026-10-12'),
    -- Développement web (student 16 has no note yet)
    ( 2, 3, 13.00, '2026-10-19'), ( 3, 3, 17.50, '2026-10-19'), ( 5, 3, 12.00, '2026-10-19'),
    ( 8, 3, 14.00, '2026-10-19'), (11, 3, 11.50, '2026-10-19'), (12, 3, 15.00, '2026-10-19'),
    (15, 3, 13.00, '2026-10-19'),
    -- Statistiques
    ( 1, 4, 10.50, '2026-10-26'), ( 6, 4, 12.00, '2026-10-26'), (10, 4,  6.50, '2026-10-26'),
    (13, 4, 14.00, '2026-10-26'),
    -- Réseaux: student 7 has a note but no inscription in this course
    ( 3, 5, 15.00, '2026-11-02'), ( 8, 5,  NULL, '2026-11-02'), (14, 5, 10.00, '2026-11-02'),
    ( 7, 5, 12.00, '2026-11-02'),
    -- Python pour la data
    ( 1, 6, 16.50, '2026-11-09'), ( 4, 6, 13.00, '2026-11-09'), ( 6, 6, 11.00, '2026-11-09'),
    ( 9, 6, 14.50, '2026-11-09'), (13, 6, 17.00, '2026-11-09'),
    -- Communication professionnelle
    ( 4, 7, 15.00, '2026-11-23'), ( 8, 7, 16.00, '2026-11-23'), (12, 7, 12.00, '2026-11-23');

-- Identity columns: continue after the explicit ids
DO $$
BEGIN
    PERFORM setval(pg_get_serial_sequence('ecole.etablissement', 'id_etablissement'), (SELECT max(id_etablissement) FROM ecole.etablissement));
    PERFORM setval(pg_get_serial_sequence('ecole.etudiant', 'id_etudiant'), (SELECT max(id_etudiant) FROM ecole.etudiant));
    PERFORM setval(pg_get_serial_sequence('ecole.cours', 'id_cours'), (SELECT max(id_cours) FROM ecole.cours));
END $$;
