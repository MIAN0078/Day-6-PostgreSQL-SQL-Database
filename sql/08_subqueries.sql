-- Scalar subquery: projects whose budget is above the overall average.
SELECT name, budget
FROM projects
WHERE budget > (SELECT AVG(budget) FROM projects)
ORDER BY budget DESC;

-- Correlated EXISTS: users assigned to at least one urgent task.
SELECT u.id, u.full_name, u.email
FROM users AS u
WHERE EXISTS (
    SELECT 1
    FROM tasks AS t
    WHERE t.assigned_to = u.id
      AND t.priority = 'urgent'
)
ORDER BY u.full_name;

-- Correlated NOT EXISTS: projects that currently have no tasks.
SELECT p.id, p.name
FROM projects AS p
WHERE NOT EXISTS (
    SELECT 1
    FROM tasks AS t
    WHERE t.project_id = p.id
)
ORDER BY p.name;

-- A derived table computes task counts before the outer query filters them.
SELECT task_summary.project_name, task_summary.task_count
FROM (
    SELECT p.name AS project_name, COUNT(t.id) AS task_count
    FROM projects AS p
    LEFT JOIN tasks AS t ON t.project_id = p.id
    GROUP BY p.id, p.name
) AS task_summary
WHERE task_summary.task_count >= 3
ORDER BY task_summary.task_count DESC;
