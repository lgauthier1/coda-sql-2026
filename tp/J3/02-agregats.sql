-- Module SQL CODA 2026
-- =====================================================================
-- J3 · 02 · Agrégations : COUNT, AVG, GROUP BY, HAVING, granularité
-- Lancer : \i tp/J3/02-agregats.sql
-- Avant d'écrire : « une ligne du résultat = quoi ? » (un cours, un
-- étudiant, un établissement...). C'est la granularité.
-- =====================================================================

-- j3_08 · Pour le cours 1, en une ligne : nombre de notes (nb_notes),
--         nombre de notes saisies (nb_saisies), nombre d'étudiants notés
--         (nb_etudiants). Pourquoi trois nombres différents ?
-- Colonnes attendues : nb_notes, nb_saisies, nb_etudiants
SELECT tp.verifier('j3_08', $$
    -- votre requête ici
$$);

-- j3_09 · Nombre d'inscrits par cours (titre, nb_inscrits), cours sans
--         inscrit compris (0). Essayez COUNT(*) : que vaut la Cryptographie ?
-- Colonnes attendues : titre, nb_inscrits
SELECT tp.verifier('j3_09', $$
    -- votre requête ici
$$);

-- j3_10 · Moyenne des notes saisies par cours, arrondie à 2 décimales
--         (titre, moyenne), pour les cours qui ont au moins une note.
-- Colonnes attendues : titre, moyenne
SELECT tp.verifier('j3_10', $$
    -- votre requête ici
$$);

-- j3_11 · Les cours qui ont au moins 5 inscrits (titre, nb_inscrits).
-- Colonnes attendues : titre, nb_inscrits
SELECT tp.verifier('j3_11', $$
    -- votre requête ici
$$);

-- j3_12 · Nombre d'étudiants par établissement (etablissement, nb_etudiants),
--         établissement vide compris.
-- Colonnes attendues : etablissement, nb_etudiants
SELECT tp.verifier('j3_12', $$
    -- votre requête ici
$$);

-- j3_13 · Doublons de jointure. Total des crédits des cours auxquels chaque
--         étudiant est inscrit (nom, prenom, total_credits).
--         Version fausse à observer d'abord (elle joint aussi les notes) :
SELECT e.nom, e.prenom, SUM(c.credits) AS total_credits_faux
FROM ecole.etudiant e
JOIN ecole.inscription i ON i.id_etudiant = e.id_etudiant
JOIN ecole.cours c       ON c.id_cours = i.id_cours
JOIN ecole.note n        ON n.id_etudiant = e.id_etudiant AND n.id_cours = c.id_cours
WHERE e.id_etudiant = 1
GROUP BY e.id_etudiant, e.nom, e.prenom;
--         Léa Martin a deux notes en BDD : les 6 crédits sont comptés deux
--         fois, et un cours sans note ne serait pas compté du tout.
-- Colonnes attendues : nom, prenom, total_credits
SELECT tp.verifier('j3_13', $$
    -- votre requête ici
$$);

-- j3_14 · Ex æquo. La ou les meilleures notes de chaque cours : titre, nom,
--         valeur. Tous les ex æquo doivent apparaître.
-- Colonnes attendues : titre, nom, valeur
SELECT tp.verifier('j3_14', $$
    -- votre requête ici
$$);

-- Défi · Moyenne générale de chaque étudiant : moyenne de ses moyennes par
--        cours, pondérée par les crédits. Pourquoi est-ce différent de
--        AVG(valeur) sur toutes ses notes ?
-- à vous :

