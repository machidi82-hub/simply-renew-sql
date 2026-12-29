# Simply Renew (INF3703 Assignment 2)

Relational database design and MySQL implementation for Simply Renew in Polokwane, replacing flat spreadsheet tracking with normalized tables (`CLIENT`, `EMPLOYEE`, `VEHICLE`, and `TRANSACTION`).

## Schema Note

The SQL scripts in `sql/` use the `school_db` database name from the original MySQL Workbench lab sessions.

## Files

- `sql/01_schema.sql` — Table definitions, foreign keys, and check constraints
- `sql/02_seed_sample_data.sql` — Synthetic rows for local testing
- `sql/03_queries_and_views.sql` — Joined transaction reporting query
- `docs/erd_notes.md` — Normalization, constraints, and storage notes
