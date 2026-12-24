-- Exactly 15 numbered practice queries. Every write that could alter sample
-- records is wrapped in ROLLBACK so the homework is safe to run end-to-end.

-- Query 1 - Read: list users in name order for a basic filtered-table review.
SELECT id, full_name, email, role
FROM users
ORDER BY full_name;

-- Query 2 - Create: practice INSERT and inspect generated values; then undo it.
BEGIN;
INSERT INTO users (full_name, email, role)
VALUES ('Homework User', 'homework.user@example.com', 'employee')
RETURNING id, full_name, email;
ROLLBACK;

-- Query 3 - Update: raise one project's budget and inspect the result; undo it.
BEGIN;
UPDATE projects
SET budget = budget + 250.00
WHERE name = 'Supplier Onboarding'
RETURNING name, budget;
ROLLBACK;

-- Query 4 - Delete: remove a precisely selected task inside a transaction;
-- inspect the affected row and undo the deletion.
BEGIN;
DELETE FROM tasks
WHERE project_id = (SELECT id FROM projects WHERE name = 'Supplier Onboarding')
  AND title = 'Document supplier intake fields'
RETURNING title, project_id;
ROLLBACK;

-- Query 5 - INNER JOIN: display task, project, and assignee details together.
SELECT t.title, p.name AS project, u.full_name AS assignee
FROM tasks AS t
INNER JOIN projects AS p ON p.id = t.project_id
INNER JOIN users AS u ON u.id = t.assigned_to
ORDER BY p.name, t.title;

-- Query 6 - LEFT JOIN: show every project and its number of tasks, including 0.
SELECT p.name, COUNT(t.id) AS task_count
FROM projects AS p
LEFT JOIN tasks AS t ON t.project_id = p.id
GROUP BY p.id, p.name
ORDER BY p.name;

-- Query 7 - COUNT: measure how many tasks are assigned to each user.
SELECT u.full_name, COUNT(t.id) AS assigned_task_count
FROM users AS u
LEFT JOIN tasks AS t ON t.assigned_to = u.id
GROUP BY u.id, u.full_name
ORDER BY assigned_task_count DESC, u.full_name;

-- Query 8 - SUM: total the budget of projects in each lifecycle status.
SELECT status, SUM(budget) AS status_budget_total
FROM projects
GROUP BY status
ORDER BY status;

-- Query 9 - AVG: compare the typical project budgets by status.
SELECT status, AVG(budget) AS average_budget
FROM projects
GROUP BY status
ORDER BY status;

-- Query 10 - MIN and MAX: find the earliest and latest task deadlines.
SELECT MIN(due_date) AS earliest_due_date, MAX(due_date) AS latest_due_date
FROM tasks;

-- Query 11 - GROUP BY and HAVING: find projects with at least three tasks.
SELECT p.name, COUNT(t.id) AS task_count
FROM projects AS p
INNER JOIN tasks AS t ON t.project_id = p.id
GROUP BY p.id, p.name
HAVING COUNT(t.id) >= 3
ORDER BY task_count DESC, p.name;

-- Query 12 - Scalar subquery: find projects over the average project budget.
SELECT name, budget
FROM projects
WHERE budget > (SELECT AVG(budget) FROM projects)
ORDER BY budget DESC;

-- Query 13 - EXISTS subquery: find users assigned to at least one urgent task.
SELECT u.full_name
FROM users AS u
WHERE EXISTS (
    SELECT 1
    FROM tasks AS t
    WHERE t.assigned_to = u.id
      AND t.priority = 'urgent'
)
ORDER BY u.full_name;

-- Query 14 - Transaction commit: commit only temporary example data.
BEGIN;
CREATE TEMPORARY TABLE homework_commit_demo (message TEXT NOT NULL);
INSERT INTO homework_commit_demo (message)
VALUES ('Committed example; temporary to this connection.');
COMMIT;
SELECT message FROM homework_commit_demo;
DROP TABLE homework_commit_demo;

-- Query 15 - Transaction rollback: demonstrate that an update can be undone.
BEGIN;
UPDATE projects
SET budget = budget + 100.00
WHERE name = 'Customer Portal Refresh'
RETURNING name, budget;
ROLLBACK;
