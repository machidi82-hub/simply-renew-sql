CREATE DATABASE IF NOT EXISTS school_db;
USE school_db;

CREATE TABLE CLIENT (
    Client_id INT PRIMARY KEY AUTO_INCREMENT,
    Surname VARCHAR(50) NOT NULL,
    Initials VARCHAR(50) NOT NULL,
    Phone_number VARCHAR(15)
);

CREATE TABLE EMPLOYEE (
    Employee_id INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(50) NOT NULL,
    Surname VARCHAR(50) NOT NULL,
    Position VARCHAR(20) NOT NULL
);

CREATE TABLE VEHICLE (
    Vehicle_id INT PRIMARY KEY,
    Client_id INT NOT NULL,
    Registration_number VARCHAR(30),
    License_number VARCHAR(30),
    Make VARCHAR(30),
    Model VARCHAR(30),
    CONSTRAINT fk_vehicle_client
        FOREIGN KEY (Client_id) REFERENCES CLIENT(Client_id)
);

CREATE TABLE TRANSACTION (
    Transaction_id INT PRIMARY KEY,
    Vehicle_id INT NOT NULL,
    Employee_id INT NOT NULL,
    Transaction_date DATE NOT NULL,
    Amount DECIMAL(10, 2) CHECK (Amount >= 0),
    Status VARCHAR(15) CHECK (Status IN ('Pending', 'Batched', 'Incomplete', 'Completed')),
    CONSTRAINT fk_transaction_vehicle
        FOREIGN KEY (Vehicle_id) REFERENCES VEHICLE(Vehicle_id),
    CONSTRAINT fk_transaction_employee
        FOREIGN KEY (Employee_id) REFERENCES EMPLOYEE(Employee_id)
);
