## ERD and Design Notes

- Entities: `CLIENT`, `EMPLOYEE`, `VEHICLE`, and `TRANSACTION` with primary/foreign keys.
- Normalization: Separates client contact data from repeated vehicle and transaction entries.
- Constraints: Non-negative `Amount` and `Status` values covering `Pending`, `Batched`, `Incomplete`, and `Completed`.
- Sizing: Estimated around 2.77 MB/year raw data (about 5.5 MB/year with a 100% buffer).

