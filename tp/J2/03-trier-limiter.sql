-- Module SQL CODA 2026
-- =====================================================================
-- J2 · 03 · ORDER BY, LIMIT, ex æquo, DISTINCT
-- Lancer : \i tp/J2/03-trier-limiter.sql
-- =====================================================================
\ir ../../sql/reset-ecole.sql

-- Observez : lancez cette requête plusieurs fois, puis après un UPDATE.
-- Sans ORDER BY, l'ordre des lignes n'est PAS garanti : « les 3 premiers »
-- n'a pas de sens tant qu'on n'a pas dit selon quel critère.
SELECT nom, prenom FROM ecole.etudiant LIMIT 3;

-- j2_09 · La brochure présente les cours du plus lourd au plus léger en
--         crédits ; à crédits égaux, par ordre alphabétique : titre, credits.
-- Colonnes attendues : titre, credits (l'ordre des lignes est vérifié)
SELECT tp.verifier('j2_09', $$
    -- votre requête ici
$$);

-- j2_10 · Un prix récompense les 3 meilleures notes du cours 1 (Bases de
--         données) : id_etudiant, valeur, de la meilleure à la moins
--         bonne ; à note égale, par id_etudiant.
--         Essayez d'abord  ORDER BY valeur DESC LIMIT 3  : que voyez-vous ?
-- Colonnes attendues : id_etudiant, valeur (l'ordre des lignes est vérifié)
SELECT tp.verifier('j2_10', $$
    -- votre requête ici
$$);

-- j2_11 · Finalement, le prix va aux 4 meilleures notes saisies du cours 1,
--         et un ex æquo de la 4e place ne doit pas être écarté :
--         id_etudiant, valeur. Combien de lignes, et pourquoi ?
-- Colonnes attendues : id_etudiant, valeur
SELECT tp.verifier('j2_11', $$
    -- votre requête ici
$$);

-- j2_12 · Le site de l'école a un menu « catégories » : chaque catégorie
--         de cours doit y figurer une seule fois.
-- Colonnes attendues : categorie
SELECT tp.verifier('j2_12', $$
    -- votre requête ici
$$);

-- Question · « LIMIT 1 » pour trouver « la » meilleure note du cours 1 :
--            quel est le problème ?
-- à vous :

