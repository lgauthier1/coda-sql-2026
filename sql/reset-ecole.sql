-- Puts the "ecole" schema back in its initial state (data and structure).
-- From psql:  \i sql/reset-ecole.sql
\set ON_ERROR_STOP on
\set QUIET on
\ir ecole/schema.sql
\ir ecole/seed.sql
\set QUIET off
\echo 'Schéma ecole réinitialisé.'
\set ON_ERROR_STOP off
