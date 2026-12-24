# Entity-Relationship Diagram

The diagram shows each primary key and the foreign keys that connect the three tables. A crow's-foot (`}o`) marks the many side of a one-to-many relationship.

```mermaid
erDiagram
    USERS ||--o{ PROJECTS : owns
    USERS ||--o{ TASKS : "is assigned"
    PROJECTS ||--o{ TASKS : contains

    USERS {
        bigint id PK
        varchar full_name
        varchar email UK
        varchar role
        timestamptz created_at
    }

    PROJECTS {
        bigint id PK
        varchar name UK
        text description
        bigint owner_id FK
        varchar status
        numeric budget
        timestamptz created_at
    }

    TASKS {
        bigint id PK
        varchar title
        text description
        bigint project_id FK
        bigint assigned_to FK
        varchar status
        varchar priority
        date due_date
        timestamptz created_at
    }
```

`projects.owner_id` references `users.id`. `tasks.project_id` references `projects.id`, and nullable `tasks.assigned_to` references `users.id`. Deleting a project cascades to its tasks; deleting an assigned user sets `assigned_to` to `NULL`, preserving the task. A user who owns a project cannot be deleted until ownership is reassigned.
