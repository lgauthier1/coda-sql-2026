-- Module SQL CODA 2026
-- =====================================================================
-- J3 · 05 · Découvrir une règle que le schéma ne garantit pas
-- Lancer : \i tp/J3/05-contrainte-note.sql   (réinitialise ecole au début)
-- Règle métier : « on ne peut être noté que dans un cours où l'on est
-- inscrit ». Le schéma de lundi ne l'impose pas (question Q4 de J1).
-- =====================================================================
\ir ../../sql/reset-ecole.sql

-- j3_21 · Les notes qui violent la règle : id_note, id_etudiant, id_cours.
-- Colonnes attendues : id_note, id_etudiant, id_cours
SELECT tp.verifier('j3_21', $$
    -- votre requête ici
$$);

-- Faire respecter la règle : une clé étrangère composée, de note vers
-- inscription (le couple (id_etudiant, id_cours) y est UNIQUE).
-- Tant que la donnée fautive est là, PostgreSQL refuse :
ALTER TABLE ecole.note
    ADD CONSTRAINT note_inscription_fkey
    FOREIGN KEY (id_etudiant, id_cours) REFERENCES ecole.inscription (id_etudiant, id_cours); -- erreur attendue

-- Décision métier (donnée par la scolarité) : Jules Moreau suit bien Réseaux
-- depuis le 2 septembre, son inscription a été oubliée. On corrige la
-- donnée, pas la règle.
-- j3_22 · Corrigez la donnée, puis ajoutez la contrainte note_inscription_fkey.
-- à vous :

SELECT tp.controle('j3_22',
    EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'note_inscription_fkey'
             AND conrelid = 'ecole.note'::regclass AND contype = 'f'),
    'la contrainte note_inscription_fkey n''existe pas sur ecole.note');

-- La règle est maintenant garantie par la base :
SELECT tp.rejete('j3_23', $$INSERT INTO ecole.note (id_etudiant, id_cours, valeur, date_note) VALUES (19, 1, 12, '2026-12-01')$$);

-- j3_24 · ALTER TABLE, suite : ajoutez à ecole.note une colonne coefficient
--         (numeric(3,1), obligatoire, 1 par défaut, strictement positive).
--         Les notes existantes doivent recevoir 1.
-- à vous :

SELECT tp.controle('j3_24',
    (SELECT count(*) FROM ecole.note WHERE coefficient = 1) = 47,
    'les 47 notes doivent avoir un coefficient égal à 1');
SELECT tp.rejete('j3_24b', $$UPDATE ecole.note SET coefficient = 0 WHERE id_note = 1$$);

-- Question · Pourquoi corriger la donnée dans une transaction ?
-- à vous :

