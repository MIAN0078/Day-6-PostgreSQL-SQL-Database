-- CRUD examples. Writes are rolled back so running this lesson never leaves
-- the seeded dataset modified.

-- CREATE: insert a sample user, inspect the generated ID, then undo the row.
BEGIN;
INSERT INTO users (full_name, email, role)
VALUES ('Sample User', 'sample.user@example.com', 'employee')
RETURNING id, full_name, email, created_at;
ROLLBACK;

-- READ: retrieve selected fields for currently active projects.
SELECT id, name, status, budget
FROM projects
WHERE status = 'active'
ORDER BY name;

-- UPDATE: make a bounded change and inspect it, then undo the change.
BEGIN;
UPDATE projects
SET budget = budget + 1000.00
WHERE name = 'Customer Portal Refresh'
RETURNING id, name, budget;
ROLLBACK;

-- DELETE: target one named sample task and inspect the row, then undo deletion.
BEGIN;
DELETE FROM tasks
WHERE project_id = (SELECT id FROM projects WHERE name = 'Supplier Onboarding')
  AND title = 'Design supplier review checklist'
RETURNING id, title, project_id;
ROLLBACK;
