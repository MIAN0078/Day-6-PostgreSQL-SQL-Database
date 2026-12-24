-- INNER JOIN returns tasks that have matching project and assignee rows.
SELECT
    t.id AS task_id,
    t.title AS task_title,
    p.name AS project_name,
    u.full_name AS assignee,
    t.status,
    t.due_date
FROM tasks AS t
INNER JOIN projects AS p ON p.id = t.project_id
INNER JOIN users AS u ON u.id = t.assigned_to
ORDER BY p.name, t.due_date;

-- LEFT JOIN retains every project, including projects with no tasks.
SELECT
    p.id AS project_id,
    p.name AS project_name,
    t.title AS task_title,
    t.status AS task_status
FROM projects AS p
LEFT JOIN tasks AS t ON t.project_id = p.id
ORDER BY p.name, t.title;

-- A user-to-project one-to-many relationship: show project owners.
SELECT p.name AS project_name, u.full_name AS owner_name
FROM projects AS p
INNER JOIN users AS u ON u.id = p.owner_id
ORDER BY u.full_name, p.name;
