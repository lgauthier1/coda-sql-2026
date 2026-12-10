-- Rebuilds everything the course creates in the database: ecole, tp tools,
-- and drops the work schemas (bar, sandbox, boutique, boutique_mini, sport, media, asso).
-- From psql:  \i sql/reset-tout.sql
\set ON_ERROR_STOP on
\set QUIET on
SET client_min_messages = warning;
DROP SCHEMA IF EXISTS bar, bac_a_sable, boutique, boutique_mini, sport, media, asso CASCADE;
\ir ecole/schema.sql
\ir ecole/seed.sql
\ir outils.sql
\ir tp-attendus.sql
\set QUIET off
\echo 'Base réinitialisée : ecole + outils tp.'
\set ON_ERROR_STOP off
