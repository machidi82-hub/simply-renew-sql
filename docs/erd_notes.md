# ERD and Design Notes

- Entities: `CLIENT`, `EMPLOYEE`, `VEHICLE`, and `TRANSACTION` with primary and foreign keys.
- Normalization: Separates client contact data from repeated vehicle and transaction entries.
- Constraints: Non-negative `Amount` and `Status` values covering `Pending`, `Batched`, `Incomplete`, and `Completed`.
- Sizing: Estimated around 2.77 MB/year raw data (about 5.5 MB/year with a 100% buffer).

## Entity Relationship Diagram

```mermaid
erDiagram
    CLIENT {
        INT Client_id PK "AUTO_INCREMENT"
        VARCHAR Surname "NOT_NULL"
        VARCHAR Initials "NOT_NULL"
        VARCHAR Phone_number
    }

    EMPLOYEE {
        INT Employee_id PK "AUTO_INCREMENT"
        VARCHAR Name "NOT_NULL"
        VARCHAR Surname "NOT_NULL"
        VARCHAR Position "NOT_NULL"
    }

    VEHICLE {
        INT Vehicle_id PK
        INT Client_id FK "NOT_NULL"
        VARCHAR Registration_number
        VARCHAR License_number
        VARCHAR Make
        VARCHAR Model
    }

    TRANSACTION {
        INT Transaction_id PK
        INT Vehicle_id FK "NOT_NULL"
        INT Employee_id FK "NOT_NULL"
        DATE Transaction_date "NOT_NULL"
        DECIMAL Amount "NON_NEGATIVE"
        VARCHAR Status "ENUM_VALUES"
    }

    CLIENT ||--o{ VEHICLE : owns
    VEHICLE ||--o{ TRANSACTION : has
    EMPLOYEE ||--o{ TRANSACTION : processes
