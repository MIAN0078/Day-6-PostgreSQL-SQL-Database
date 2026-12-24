# Day 6 Project Audit

## Scope delivered

- [x] PostgreSQL 16 Docker Compose service with persistent named volume, health check, configurable port, and environment-driven credentials.
- [x] `.env.example` template; `.env` and local dumps are ignored.
- [x] Database creation, table definitions, constraints/indexes, and seed data are split into ordered SQL scripts.
- [x] Three relational tables with generated primary keys, foreign keys, validation constraints, defaults, and useful indexes.
- [x] Eight users, five projects, and fifteen tasks with valid references and business-style sample values.
- [x] Raw SQL learning files covering CRUD, joins, aggregates, grouping/HAVING, subqueries, and transactions.
- [x] Homework file contains exactly 15 numbered examples, each with a purpose.
- [x] Beginner-focused setup/use guide, Mermaid ER diagram, and relational design documentation.

## Safety and execution notes

- The examples use explicit columns, bounded predicates, and `RETURNING` to show affected rows.
- CRUD writes are enclosed in transactions and rolled back. The transaction lesson also rolls back its data update and commits only a temporary-table example.
- Seed rows are inserted without truncating existing data. Conflict handling makes the sample users, projects, and tasks re-runnable by their documented natural keys.
- Docker credentials come from environment variables. `.env.example` contains only a replace-before-use local placeholder.
- `01_create_database.sql` is designed for `psql -f`; it uses `\gexec` and connects to the newly created database.

## Validation record

- `docker compose config` succeeded.
- Started the `postgres:16` service and ran `sql/01_create_database.sql` through `sql/10_homework_15_queries.sql` in order with `psql -v ON_ERROR_STOP=1`; each file completed successfully.
- PostgreSQL reported 8 users, 5 projects, and 15 tasks after the seed load; the foreign-key orphan check returned 0.
- The example queries completed, including the CRUD rollback demonstrations and both transaction examples.
- Host port 5432 was already occupied, so validation used `POSTGRES_PORT=55432`.
- After the final aggregate-query correction, setup/idempotency and the corrected aggregate file were rerun successfully on PostgreSQL 16.
