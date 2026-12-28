USE simply_renew;

INSERT INTO customers (full_name, phone_number, email) VALUES
    ('Sample Client One', '0000000000', 'client1@example.test'),
    ('Sample Client Two', '0000000001', 'client2@example.test');

INSERT INTO vehicles (customer_id, registration_ref, make, model, model_year, licence_expiry_date) VALUES
    (1, 'TEST001GP', 'Toyota', 'Corolla', 2020, '2027-03-31'),
    (2, 'TEST002L', 'Hyundai', 'i20', 2022, '2027-05-15');

INSERT INTO renewal_orders (vehicle_id, order_status, service_fee, licence_amount) VALUES
    (1, 'paid', 150.00, 684.00),
    (2, 'pending', 150.00, 720.00);

INSERT INTO payments (order_id, amount_paid, payment_method) VALUES
    (1, 834.00, 'EFT');
