-- remove_default_admin.sql
-- One-time cleanup for databases created from schema.sql versions that
-- seeded a default 'admin' account whose password was publicly known
-- (it was printed in the schema comment and the Arabic README).
-- Run once against any existing database created before 2026-11-28:
--   sqlite3 your_database.db < scripts/remove_default_admin.sql
-- Safe to run more than once: it only deletes the seeded 'admin' user
-- when that exact username still exists.
DELETE FROM users WHERE username = 'admin';
