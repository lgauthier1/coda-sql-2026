-- Module SQL CODA 2026
-- =====================================================================
-- J3 · 03 · Atelier bar : des questions métier aux requêtes justes
-- Lancer : \i tp/J3/03-bar-analyse.sql
-- Le fichier recharge le modèle bar corrigé (contraintes + données).
-- Date de référence de toutes les questions : le 1er décembre 2026.
-- Une offre est « en vigueur » à une date d si :
--     date_debut <= d  ET  (date_fin IS NULL OU date_fin > d)
-- =====================================================================
\ir ../../sql/bar/reference.sql

-- j3_15 · Les offres en vigueur au 1er décembre 2026 : nom de la bière
--         (biere), conditionnement, volume_cl, prix. Les prix à confirmer
--         (NULL) sont des offres : ils apparaissent.
-- Colonnes attendues : biere, conditionnement, volume_cl, prix
SELECT tp.verifier('j3_15', $$
    -- votre requête ici
$$);

-- Requête correcte en SQL, fausse pour le métier : elle mélange des demis,
-- des pintes et des bouteilles. « 5,96 € en moyenne pour une IPA » : pour quel volume ?
SELECT s.nom AS style, ROUND(AVG(o.prix), 2) AS prix_moyen_sans_unite
FROM bar.offre o
JOIN bar.biere b ON b.id_biere = o.id_biere
JOIN bar.style s ON s.id_style = b.id_style
GROUP BY s.nom
ORDER BY s.nom;

-- j3_16 · Prix moyen au litre par style (style, prix_litre arrondi à 2
--         décimales), sur les offres en vigueur au 1er décembre 2026 dont
--         le prix est connu. Chaque offre compte une fois (pas de pondération).
-- Colonnes attendues : style, prix_litre
SELECT tp.verifier('j3_16', $$
    -- votre requête ici
$$);

-- La requête proposée par l'IA lundi (atelier) pour « l'IPA la moins chère » :
--     SELECT nom FROM biere WHERE type = 'IPA' ORDER BY prix LIMIT 1;
-- Sur notre modèle, son équivalent renvoie une seule ligne :
SELECT b.nom, o.prix
FROM bar.offre o
JOIN bar.biere b ON b.id_biere = o.id_biere
JOIN bar.style s ON s.id_style = b.id_style
WHERE s.nom = 'IPA' AND o.prix IS NOT NULL
ORDER BY o.prix
LIMIT 1;

-- j3_17 · L'IPA la moins chère AU LITRE parmi les offres en vigueur au
--         1er décembre 2026, prix connu, avec TOUS les ex æquo :
--         biere, conditionnement, volume_cl, prix_litre (arrondi à 2).
--         Calculez d'abord à la main sur les 4 offres IPA, puis comparez.
-- Colonnes attendues : biere, conditionnement, volume_cl, prix_litre
SELECT tp.verifier('j3_17', $$
    -- votre requête ici
$$);

-- Question · Listez ce que la requête de l'IA supposait sans le dire.
-- à vous :

