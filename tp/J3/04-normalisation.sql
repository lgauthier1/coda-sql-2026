-- Module SQL CODA 2026
-- =====================================================================
-- J3 · 04 · Normalisation : pourquoi on découpe en tables
-- Lancer : \i tp/J3/04-normalisation.sql
-- On fabrique une table « tout-en-un », comme un export de tableur.
-- =====================================================================
\ir ../../sql/reset-ecole.sql
SET client_min_messages = warning;
DROP SCHEMA IF EXISTS bac_a_sable CASCADE;
CREATE SCHEMA bac_a_sable;
RESET client_min_messages;

CREATE TABLE bac_a_sable.inscription_plate AS
SELECT e.email        AS etudiant_email,
       e.nom          AS etudiant_nom,
       et.nom         AS etablissement,
       et.ville       AS etablissement_ville,
       c.titre        AS cours,
       c.categorie    AS cours_categorie,
       c.credits      AS cours_credits
FROM ecole.inscription i
JOIN ecole.etudiant e       ON e.id_etudiant = i.id_etudiant
JOIN ecole.etablissement et ON et.id_etablissement = e.id_etablissement
JOIN ecole.cours c          ON c.id_cours = i.id_cours;

-- Une saisie à la main s'est mal passée, comme dans tout tableur :
UPDATE bac_a_sable.inscription_plate
   SET etablissement_ville = 'Dijon '
 WHERE etudiant_email = 'chloe.petit@coda.local' AND cours = 'Algorithmique';

-- Q1 · Dépendances fonctionnelles : complétez « X détermine Y » (si je
--      connais X, je connais Y) pour cette table.
-- à vous :


-- j3_18 · Anomalie de mise à jour. Les couples distincts (etablissement,
--         etablissement_ville) de la table plate. Combien de villes pour
--         CODA Dijon ?
-- Colonnes attendues : etablissement, etablissement_ville
SELECT tp.verifier('j3_18', $$
    -- votre requête ici
$$);

-- j3_19 · CODA Orléans déménage : combien de lignes faudrait-il modifier
--         dans la table plate (nb_lignes) ? Et dans ecole.etablissement ?
-- Colonnes attendues : nb_lignes
SELECT tp.verifier('j3_19', $$
    -- votre requête ici
$$);

-- j3_20 · Anomalie d'insertion et de suppression. Quels cours de
--         ecole.cours sont absents de la table plate (titre) ?
-- Colonnes attendues : titre
SELECT tp.verifier('j3_20', $$
    -- votre requête ici
$$);

-- Q2 · Pourquoi la Cryptographie ne peut-elle pas exister dans la table
--      plate ? Que perd-on si le dernier étudiant d'un cours se désinscrit ?
-- à vous :


-- Q3 · Le schéma ecole est-il en 3FN ? Citez une colonne qui pourrait poser
--      question si on poussait plus loin.
-- à vous :

