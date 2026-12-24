-- Add domain rules and sensible defaults. Drop/re-add makes this lesson
-- script repeatable against a database created by 02_create_tables.sql.
ALTER TABLE users
    ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP,
    DROP CONSTRAINT IF EXISTS users_email_unique,
    ADD CONSTRAINT users_email_unique UNIQUE (email),
    DROP CONSTRAINT IF EXISTS users_role_check,
    ADD CONSTRAINT users_role_check
        CHECK (role IN ('admin', 'manager', 'employee', 'client'));

ALTER TABLE projects
    ALTER COLUMN status SET DEFAULT 'planned',
    ALTER COLUMN budget SET DEFAULT 0.00,
    ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP,
    DROP CONSTRAINT IF EXISTS projects_name_unique,
    ADD CONSTRAINT projects_name_unique UNIQUE (name),
    DROP CONSTRAINT IF EXISTS projects_status_check,
    ADD CONSTRAINT projects_status_check
        CHECK (status IN ('planned', 'active', 'on_hold', 'completed', 'cancelled')),
    DROP CONSTRAINT IF EXISTS projects_budget_nonnegative,
    ADD CONSTRAINT projects_budget_nonnegative CHECK (budget >= 0);

ALTER TABLE tasks
    ALTER COLUMN status SET DEFAULT 'todo',
    ALTER COLUMN priority SET DEFAULT 'medium',
    ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP,
    DROP CONSTRAINT IF EXISTS tasks_project_title_unique,
    ADD CONSTRAINT tasks_project_title_unique UNIQUE (project_id, title),
    DROP CONSTRAINT IF EXISTS tasks_status_check,
    ADD CONSTRAINT tasks_status_check
        CHECK (status IN ('todo', 'in_progress', 'blocked', 'done', 'cancelled')),
    DROP CONSTRAINT IF EXISTS tasks_priority_check,
    ADD CONSTRAINT tasks_priority_check
        CHECK (priority IN ('low', 'medium', 'high', 'urgent'));

-- Foreign-key indexes support common joins and parent-row lookups.
CREATE INDEX IF NOT EXISTS idx_projects_owner_id ON projects (owner_id);
CREATE INDEX IF NOT EXISTS idx_projects_status ON projects (status);
CREATE INDEX IF NOT EXISTS idx_tasks_project_id ON tasks (project_id);
CREATE INDEX IF NOT EXISTS idx_tasks_assigned_to ON tasks (assigned_to);
CREATE INDEX IF NOT EXISTS idx_tasks_status_due_date ON tasks (status, due_date);
