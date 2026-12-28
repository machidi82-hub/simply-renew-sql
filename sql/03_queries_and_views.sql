USE simply_renew;

SELECT
    c.full_name,
    v.registration_ref,
    v.licence_expiry_date,
    o.order_status
FROM renewal_orders o
JOIN vehicles v ON o.vehicle_id = v.vehicle_id
JOIN customers c ON v.customer_id = c.customer_id
ORDER BY v.licence_expiry_date ASC;
