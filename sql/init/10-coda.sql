-- Executed by the postgres image on the first start (empty volume only).
-- Loads the "ecole" schema and the self-check tools.
-- Absolute paths: this file runs from /docker-entrypoint-initdb.d, where
-- the rest of sql/ is not visible; the repository is mounted on /workspace.
\set ON_ERROR_STOP on
\i /workspace/sql/ecole/schema.sql
\i /workspace/sql/ecole/seed.sql
\i /workspace/sql/outils.sql
\i /workspace/sql/tp-attendus.sql
