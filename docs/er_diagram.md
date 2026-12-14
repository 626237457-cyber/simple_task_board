# Entity-Relationship Diagram

## Entities
- **Project**: A task board containing a name and description.
- **Task**: A to-do item belonging to a project, with title, completed status, and due date.

## Relationships
- A **Project** has many **Tasks**.
- A **Task** belongs to a **Project**.

## Schema
```mermaid
erDiagram
    PROJECT ||--o{ TASK : "has many"
    PROJECT {
        integer id PK
        string name
        text description
        datetime created_at
        datetime updated_at
    }
    TASK {
        integer id PK
        string title
        boolean completed
        date due_date
        integer project_id FK
        datetime created_at
        datetime updated_at
    }