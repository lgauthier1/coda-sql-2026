-- Module SQL CODA 2026
-- =====================================================================
-- J3 · 05 · Découvrir une règle que le schéma ne garantit pas
-- Lancer : \i tp/J3/05-contrainte-note.sql   (réinitialise ecole au début)
-- Règle métier : « on ne peut être noté que dans un cours où l'on est
-- inscrit ». Le schéma de lundi ne l'impose pas (question Q4 de J1).
-- =====================================================================
\ir ../../sql/reset-ecole.sql

-- Vu en cours (à lancer, rien à écrire) ------------------------------
-- 1. La note fautive : pour chaque note, on cherche l'inscription du même
--    étudiant au même cours. Aucune trouvée : la note sort.
SELECT n.id_note, n.id_etudiant, n.id_cours
FROM ecole.note n
WHERE NOT EXISTS (SELECT 1 FROM ecole.inscription i
                  WHERE i.id_etudiant = n.id_etudiant AND i.id_cours = n.id_cours);

-- 2. Faire respecter la règle : une clé étrangère composée, de note vers
--    inscription (le couple (id_etudiant, id_cours) y est UNIQUE).
--    Tant que la donnée fautive est là, PostgreSQL refuse :
ALTER TABLE ecole.note
    ADD CONSTRAINT note_inscription_fkey
    FOREIGN KEY (id_etudiant, id_cours) REFERENCES ecole.inscription (id_etudiant, id_cours); -- erreur attendue

-- 3. Décision métier (donnée par la scolarité) : Jules Moreau suit bien
--    Réseaux depuis le 2 septembre, son inscription a été oubliée. On
--    corrige la donnée, pas la règle, puis on ajoute la contrainte :
BEGIN;
INSERT INTO ecole.inscription (id_etudiant, id_cours, date_inscription) VALUES (7, 5, '2026-09-02');
ALTER TABLE ecole.note
    ADD CONSTRAINT note_inscription_fkey
    FOREIGN KEY (id_etudiant, id_cours) REFERENCES ecole.inscription (id_etudiant, id_cours);
COMMIT;
-- ---------------------------------------------------------------------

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

