-- Reloads the self-check tools and the expected fingerprints, so that a
-- database created before the latest update knows the new exercises.
-- Student data (ecole, bar...) is not touched. Skipped while the expected
-- fingerprints are being recorded.
\set QUIET on
SELECT coalesce(current_setting('tp.enregistrer', true), '') = 'on' AS tp_enregistre \gset
\if :tp_enregistre
\else
\ir outils.sql
\ir tp-attendus.sql
\endif
\set QUIET off
