# Relational Design

## Tables and keys

- `users` stores a person's or client's identity, unique email, role, and creation time.
- `projects` stores project-specific information. Its `owner_id` is a foreign key to `users.id`.
- `tasks` stores work items. Its `project_id` references `projects.id`; `assigned_to` optionally references `users.id`.
- Each table uses a generated `BIGINT` primary key. These stable identifiers are used for relationships instead of repeating descriptive names.

## Relationships and delete behavior

- One user may own many projects. A project has exactly one owner; `ON DELETE RESTRICT` prevents deleting an owner while their projects still refer to them.
- One project may contain many tasks. A task belongs to one project; `ON DELETE CASCADE` removes its tasks if that project is intentionally deleted.
- One user may be assigned many tasks. A task may be unassigned; `ON DELETE SET NULL` preserves it when its assigned user is removed.

## Normalization

Each business fact is recorded in its natural table: contact information belongs to `users`, budgets and ownership belong to `projects`, and due dates and assignment belong to `tasks`. Relationships store key values rather than copied names. This limits duplication and makes updates consistent. A unique project name and unique `(project_id, title)` pair also provide stable keys for loading this project's sample rows.

## Constraints and indexes

Primary keys prevent duplicate row identities. Foreign keys reject references to missing parents. Unique email and project-name constraints protect sample natural keys. Check constraints restrict roles, project/task statuses, priorities, and negative budgets. `NOT NULL` and defaults make important fields predictable.

Indexes are provided for project owner/status and task project/assignee/status-and-due-date. The primary-key and unique constraints create their own supporting indexes. Index choices should be reviewed against real query patterns as datasets grow.
