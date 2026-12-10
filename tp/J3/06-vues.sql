-- Module SQL CODA 2026
-- =====================================================================
-- J3 · 06 · Les vues : une requête qui porte un nom
-- Lancer : \i tp/J3/06-vues.sql   (réinitialise ecole au début)
-- =====================================================================
-- Le secrétariat ne sait pas écrire de jointure. Il veut ouvrir chaque
-- matin « la liste des inscriptions » comme une table. Une vue fait ça :
-- on écrit la requête une fois, on l'interroge ensuite comme une table.
-- C'est aussi ce que demande le projet : trois vues imposées.
-- =====================================================================
\ir ../../sql/maj-outils.sql
\ir ../../sql/reset-ecole.sql

-- j3_v1 · Créez la vue ecole.v_inscription : une ligne par inscription,
--         colonnes prenom, nom, cours (le titre du cours).
--         Écrivez CREATE OR REPLACE VIEW : le fichier se relance.
-- Colonnes attendues : prenom, nom, cours
-- à vous :

SELECT tp.verifier('j3_v1', $$SELECT * FROM ecole.v_inscription$$);

-- j3_v2 · Le secrétariat veut les inscrits au cours « Réseaux », sans
--         jointure : interrogez la vue (colonnes prenom, nom).
-- Colonnes attendues : prenom, nom
SELECT tp.verifier('j3_v2', $$
    -- votre requête ici
$$);

-- j3_v3 · La direction veut un tableau de bord : la vue ecole.v_cours, une
--         ligne par cours, Cryptographie comprise avec 0
--         (colonnes cours, categorie, nb_inscrits).
-- Colonnes attendues : cours, categorie, nb_inscrits
-- à vous :

SELECT tp.verifier('j3_v3', $$SELECT * FROM ecole.v_cours$$);

-- Observez : une vue ne stocke rien, elle relance sa requête à chaque
-- lecture. Léa s'inscrit en Cryptographie : la vue le voit tout de suite.
INSERT INTO ecole.inscription (id_etudiant, id_cours) VALUES (1, 8);
SELECT * FROM ecole.v_cours WHERE cours = 'Cryptographie';
SELECT tp.controle('j3_v4',
    (SELECT nb_inscrits FROM ecole.v_cours WHERE cours = 'Cryptographie') = 1,
    'ecole.v_cours doit montrer 1 inscrit en Cryptographie après l''INSERT');
DELETE FROM ecole.inscription WHERE id_etudiant = 1 AND id_cours = 8;

-- Question · Une vue matérialisée (CREATE MATERIALIZED VIEW) stocke son
--            résultat. Pourquoi le projet demande-t-il des vues simples ?
-- à vous :

