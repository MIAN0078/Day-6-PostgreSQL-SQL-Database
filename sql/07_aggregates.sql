-- Basic aggregate functions across the complete sample dataset.
SELECT
    COUNT(*) AS project_count,
    SUM(budget) AS total_budget,
    AVG(budget) AS average_budget,
    MIN(budget) AS smallest_budget,
    MAX(budget) AS largest_budget
FROM projects;

-- GROUP BY counts tasks in each status; HAVING filters grouped results.
SELECT status, COUNT(*) AS task_count
FROM tasks
GROUP BY status
HAVING COUNT(*) >= 2
ORDER BY task_count DESC, status;

-- Per-project counts and budget summaries, including projects with zero tasks.
SELECT
    p.name,
    COUNT(t.id) AS task_count,
    p.budget AS project_budget
FROM projects AS p
LEFT JOIN tasks AS t ON t.project_id = p.id
GROUP BY p.id, p.name, p.budget
ORDER BY task_count DESC, p.name;
