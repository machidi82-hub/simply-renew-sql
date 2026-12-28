CREATE DATABASE IF NOT EXISTS simply_renew;
USE simply_renew;

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(120) NOT NULL,
    phone_number VARCHAR(30),
    email VARCHAR(120),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE vehicles (
    vehicle_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    registration_ref VARCHAR(30) NOT NULL UNIQUE,
    make VARCHAR(60) NOT NULL,
    model VARCHAR(60) NOT NULL,
    model_year SMALLINT NOT NULL,
    licence_expiry_date DATE NOT NULL,
    CONSTRAINT fk_vehicles_customer
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE renewal_orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    vehicle_id INT NOT NULL,
    order_status ENUM('pending', 'paid', 'submitted', 'completed', 'cancelled') NOT NULL DEFAULT 'pending',
    service_fee DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    licence_amount DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_orders_vehicle
        FOREIGN KEY (vehicle_id) REFERENCES vehicles(vehicle_id)
);

CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    amount_paid DECIMAL(10, 2) NOT NULL,
    payment_method VARCHAR(40) NOT NULL,
    paid_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_payments_order
        FOREIGN KEY (order_id) REFERENCES renewal_orders(order_id)
);

CREATE INDEX idx_vehicles_expiry ON vehicles(licence_expiry_date);
CREATE INDEX idx_orders_status ON renewal_orders(order_status);
