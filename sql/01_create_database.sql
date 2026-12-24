-- Run with psql -d postgres. \gexec executes the CREATE DATABASE statement
-- only when the target database does not already exist.
SELECT 'CREATE DATABASE business_management_db'
WHERE NOT EXISTS (
    SELECT 1
    FROM pg_database
    WHERE datname = 'business_management_db'
)\gexec

\connect business_management_db

SELECT current_database() AS connected_database;
