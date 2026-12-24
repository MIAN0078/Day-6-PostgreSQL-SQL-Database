# Business Management Database

A Day 6 practical project for learning PostgreSQL 16 and relational SQL. It uses Docker Compose and `psql`; there is no application framework or ORM.

## Requirements

- Docker Desktop with Docker Compose
- `psql` (optional on the host; the PostgreSQL container includes it)

## Start PostgreSQL

In PowerShell, copy the example environment file and set a local password:

```powershell
Copy-Item .env.example .env
notepad .env
docker compose up -d
docker compose ps
```

Set a unique `POSTGRES_PASSWORD` in `.env` before starting. The `.env` file is ignored by Git. The database container exposes port `5432` by default; change `POSTGRES_PORT` in `.env` if that port is already in use.

Connect with the container's `psql` client:

```powershell
docker compose exec postgres psql -U business_user -d postgres
```

Or, if `psql` is installed on the host:

```powershell
psql "host=localhost port=5432 dbname=postgres user=business_user"
```

Enter the password configured in `.env` when prompted. Avoid putting passwords directly in shell history or connection strings.

## Create and populate the database

Run these commands from the project directory, in order. `-v ON_ERROR_STOP=1` makes `psql` stop on the first SQL error.

```powershell
docker compose exec -T postgres psql -v ON_ERROR_STOP=1 -U business_user -d postgres -f /sql/01_create_database.sql
docker compose exec -T postgres psql -v ON_ERROR_STOP=1 -U business_user -d business_management_db -f /sql/02_create_tables.sql
docker compose exec -T postgres psql -v ON_ERROR_STOP=1 -U business_user -d business_management_db -f /sql/03_constraints_and_indexes.sql
docker compose exec -T postgres psql -v ON_ERROR_STOP=1 -U business_user -d business_management_db -f /sql/04_seed_data.sql
```

The database creation script uses a `psql` meta-command (`\gexec`), so run it with `psql -f`, not by pasting it into a generic SQL editor.

## Run the learning examples

Each file below is an independent `psql -f` invocation after setup. Run them in sequence to follow the lesson:

```powershell
docker compose exec -T postgres psql -v ON_ERROR_STOP=1 -U business_user -d business_management_db -f /sql/05_crud_queries.sql
docker compose exec -T postgres psql -v ON_ERROR_STOP=1 -U business_user -d business_management_db -f /sql/06_joins.sql
docker compose exec -T postgres psql -v ON_ERROR_STOP=1 -U business_user -d business_management_db -f /sql/07_aggregates.sql
docker compose exec -T postgres psql -v ON_ERROR_STOP=1 -U business_user -d business_management_db -f /sql/08_subqueries.sql
docker compose exec -T postgres psql -v ON_ERROR_STOP=1 -U business_user -d business_management_db -f /sql/09_transactions.sql
docker compose exec -T postgres psql -v ON_ERROR_STOP=1 -U business_user -d business_management_db -f /sql/10_homework_15_queries.sql
```

The CRUD examples wrap their sample insert, update, and delete in a transaction and roll them back. The transaction lesson also rolls back its data change. These scripts demonstrate writes without altering the sample records. The seed script is additive and uses conflict handling for its sample natural keys; it does not truncate tables.

## Verify the results

Check the database and table names:

```powershell
docker compose exec postgres psql -U business_user -d business_management_db -c "\dt"
```

Check the sample row counts and relationship integrity:

```powershell
docker compose exec postgres psql -U business_user -d business_management_db -c "SELECT (SELECT count(*) FROM users) AS users, (SELECT count(*) FROM projects) AS projects, (SELECT count(*) FROM tasks) AS tasks;"
docker compose exec postgres psql -U business_user -d business_management_db -c "SELECT p.name, count(t.id) AS task_count FROM projects AS p LEFT JOIN tasks AS t ON t.project_id = p.id GROUP BY p.name ORDER BY p.name;"
```

The supplied seed data contains 8 users, 5 projects, and 15 tasks. Each of the learning and homework files is intended to execute without requiring manual edits.

## Stop Docker

Stop the service while retaining the named database volume:

```powershell
docker compose down
```

To also permanently remove the database's persisted contents, use `docker compose down -v`. This is destructive; do not run it if you need the stored database.

## Relational design in beginner-friendly terms

- **Primary key:** Each row's unique ID card. A table's primary key cannot be missing or duplicated.
- **Foreign key:** A reference from one table to a primary key in another. For example, each project has an `owner_id` that must identify a real user.
- **Relationships:** One user can own many projects; one project can contain many tasks; one user can be assigned many tasks. These are one-to-many relationships.
- **Normalization:** Store each fact in one appropriate place. User details live in `users`, project details in `projects`, and task details in `tasks`; IDs connect them. This avoids copying the same user or project details into every task and reduces inconsistent updates.
- **Constraints:** `NOT NULL`, `UNIQUE`, `CHECK`, and defaults make the database reject invalid values or fill in sensible values consistently.
- **Indexes:** Indexes help PostgreSQL find rows faster for common lookups and joins. They use storage and add some cost to writes, so add them for real query patterns rather than indexing every column.
- **ACID transactions:** Atomicity means all transaction changes happen or none do; Consistency means constraints remain valid; Isolation means concurrent transactions do not see partial changes; Durability means committed changes persist. The examples in `sql/09_transactions.sql` demonstrate `BEGIN`, `COMMIT`, and `ROLLBACK`.

See [docs/ER_DIAGRAM.md](docs/ER_DIAGRAM.md) for the Mermaid diagram and [docs/RELATIONAL_DESIGN.md](docs/RELATIONAL_DESIGN.md) for more detail.
