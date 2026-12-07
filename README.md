# Module SQL — CODA 2026

Quatre journées de 7 h (lundi, mardi, jeudi, vendredi) sur PostgreSQL 18.
Le cours alterne explications et manipulations : chaque notion se termine
par un fichier `tp/Jx/NN-*.sql` que vous lancez dans `psql`, et qui affiche
`OK` ou `KO` avec la raison.

## Démarrer

Prérequis : Docker (Docker Desktop sous macOS et Windows, lancé), Git.
Sans Git : sur GitHub, bouton Code › Download ZIP, puis dézipper.

```bash
git clone https://github.com/lgauthier1/coda-sql-2026.git
cd coda-sql-2026
docker compose up -d          # premier démarrage : crée la base et charge les données
docker compose exec db psql   # ouvre psql (utilisateur et base : coda)
```

Dans `psql`, les fichiers du dépôt sont accessibles directement :

```sql
\i tp/J1/01-premiers-pas.sql
```

Le port 5432 est déjà pris sur votre machine ? `PG_PORT=5433 docker compose up -d`.

### pgAdmin (facultatif)

```bash
docker compose -f docker-compose.yml -f docker-compose-pgadmin.yml up -d
```

Puis ouvrir http://localhost:5050. Le serveur « CODA SQL 2026 » est déjà
déclaré ; son mot de passe est `coda`.

## Les exercices

| Jour | Fichiers | Thème |
|---|---|---|
| Lundi | `tp/J1/` | tables, clés, contraintes, premiers `SELECT` |
| Mardi | `tp/J2/` | filtres, `NULL`, tri, `CASE`, `UNION`, sous-requêtes, `CREATE TABLE`, modifications, transactions |
| Jeudi | `tp/J3/` | jointures, agrégats, atelier bar, normalisation, `ALTER TABLE` |
| Vendredi | `tp/J4/` | analyse de données, `EXPLAIN`, index, statistiques |

Chaque fichier : lire la consigne en commentaire, écrire la requête à la
place indiquée, relancer le fichier avec `\i`. La base répond OK, ou KO avec
un indice. Les questions sont indépendantes : si l'une bloque, passez à la
suivante.

Les requêtes montrées sur les slides sont dans [REQUETES.md](REQUETES.md),
dans le même ordre : la question, puis la requête et le résultat attendu,
repliés. Pour rattraper une manipulation ou réviser.

En cours, ces fichiers servent aux ateliers (deux ou trois par jour à partir
de mardi). Chaque atelier indique ce qui est essentiel, ce qui va plus loin et
le bonus. Le reste se fait en fin de journée ou à la maison.

Le projet final (lancé vendredi après-midi) :
https://github.com/lgauthier1/coda-sql-2026-projet. Le sujet et la façon
de le rendre sont dans son README.

## Remettre la base à zéro

```sql
\i sql/reset-ecole.sql   -- la base ecole seule
\i sql/reset-tout.sql    -- ecole, outils tp, et suppression des schémas de travail
```

Arrêter sans rien perdre : `docker compose down`. Les données restent dans
le volume `coda-sql-2026_pgdata`. `docker compose down -v` supprime ce
volume ; la base est alors recréée au démarrage suivant.

## Structure du dépôt

| Dossier | Contenu |
|---|---|
| `tp/` | énoncés des exercices, par jour |
| `sql/ecole/` | base `ecole` : petite, fixe, identique pour tous |
| `sql/boutique/` | base `boutique` générée pour la performance (`load.sql`) et sa version de 12 lignes (`load-mini.sql`) |
| `sql/bar/` | base de référence de l'atelier bar |
| `sql/outils.sql`, `sql/tp-attendus.sql` | fonctions d'auto-vérification (`tp.verifier`, `tp.mesurer`…) et résultats attendus |
| `sql/init/` | exécuté au premier démarrage du conteneur |
