# Simply Renew

A normalized relational database design and SQL query layer built in MySQL Workbench for a vehicle license renewal service.

## Overview

Models customers, vehicles, renewal orders, payment records, and expiry or status tracking so staff can check upcoming renewals, verify payments, and review service history without duplicating records.

## Files

- `sql/01_schema.sql` — Tables, foreign keys, and indexes
- `sql/02_seed_sample_data.sql` — Synthetic test records
- `sql/03_queries_and_views.sql` — Operational queries and views
- `docs/erd_notes.md` — Modeling and normalization notes
- `diagrams/simply_renew_erd.png` — Exported EER diagram
