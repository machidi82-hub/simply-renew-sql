# ERD and Design Notes

- Entities: `CLIENT`, `EMPLOYEE`, `VEHICLE`, and `TRANSACTION` with primary and foreign keys.
- Normalization: Separates client contact data from repeated vehicle and transaction entries.
- Constraints: Non-negative `Amount` and `Status` values covering `Pending`, `Batched`, `Incomplete`, and `Completed`.
- Sizing: Estimated around 2.77 MB/year raw data (about 5.5 MB/year with a 100% buffer).

## Entity Relationship Diagram

```mermaid
erDiagram
    CLIENT {
        INT Client_id PK "AUTO_INCREMENT, NOT NULL"
        VARCHAR Surname "NOT NULL"
        VARCHAR Initials "NOT NULL"
        VARCHAR Phone_number
    }

    EMPLOYEE {
        INT Employee_id PK "AUTO_INCREMENT, NOT NULL"
        VARCHAR Name "NOT NULL"
        VARCHAR Surname "NOT NULL"
        VARCHAR Position "NOT NULL"
    }

    VEHICLE {
        INT Vehicle_id PK "NOT NULL"
        INT Client_id FK "NOT NULL"
        VARCHAR Registration_number
        VARCHAR License_number
        VARCHAR Make
        VARCHAR Model
    }

    TRANSACTION {
        INT Transaction_id PK "NOT NULL"
        INT Vehicle_id FK "NOT NULL"
        INT Employee_id FK "NOT NULL"
        DATE Transaction_date "NOT NULL"
        DECIMAL Amount "CHECK >= 0"
        VARCHAR Status "Pending, Batched, Incomplete, Completed"
    }

    CLIENT ||--o{ VEHICLE : "owns"
    VEHICLE ||--o{ TRANSACTION : "has"
    EMPLOYEE ||--o{ TRANSACTION : "processes"
