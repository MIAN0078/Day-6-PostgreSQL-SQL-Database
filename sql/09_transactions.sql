-- ACID in practice:
-- Atomicity: a transaction's changes are committed together or rolled back.
-- Consistency: constraints must remain satisfied before and after a commit.
-- Isolation: concurrent transactions do not expose another transaction's
--            uncommitted partial work (the default is READ COMMITTED).
-- Durability: a successful COMMIT is persisted by PostgreSQL.

-- BEGIN and ROLLBACK: inspect a change, then leave the project unchanged.
BEGIN;
UPDATE projects
SET budget = budget + 500.00
WHERE name = 'Warehouse Analytics'
RETURNING name, budget;
ROLLBACK;

-- BEGIN and COMMIT: commit temporary work; the temp table lasts only for this
-- connection and does not change the persistent business tables.
BEGIN;
CREATE TEMPORARY TABLE transaction_demo (
    note TEXT NOT NULL
) ON COMMIT PRESERVE ROWS;
INSERT INTO transaction_demo (note)
VALUES ('This row was committed inside a temporary table.');
COMMIT;
SELECT note FROM transaction_demo;
DROP TABLE transaction_demo;
