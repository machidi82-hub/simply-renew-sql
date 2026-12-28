# ERD Notes

- `customers` holds contact details once per client.
- `vehicles` links each car to one customer via `customer_id` and tracks `licence_expiry_date`.
- `renewal_orders` separates renewal fees and status from the vehicle record.
- `payments` supports multiple or partial payment entries per order.
