USE school_db;

INSERT INTO CLIENT (Surname, Initials, Phone_number) VALUES
    ('SampleA', 'M', '0000000000'),
    ('SampleB', 'Z', '0000000001'),
    ('SampleC', 'TB', '0000000002');

INSERT INTO EMPLOYEE (Name, Surname, Position) VALUES
    ('StaffOne', 'SampleA', 'Manager'),
    ('StaffTwo', 'SampleB', 'Assistant'),
    ('StaffThree', 'SampleC', 'Assistant');

INSERT INTO VEHICLE (Vehicle_id, Client_id, Registration_number, License_number, Make, Model) VALUES
    (501, 1, 'VIN-TEST-001', 'TST 001 L', 'Toyota', 'Hilux'),
    (502, 1, 'VIN-TEST-002', 'TST 002 GP', 'Volkswagen', 'Polo'),
    (503, 2, 'VIN-TEST-003', 'TST 003 GP', 'Ford', 'Ranger'),
    (504, 3, 'VIN-TEST-004', 'TST 004 L', 'BMW', '3 Series');

INSERT INTO TRANSACTION (Transaction_id, Vehicle_id, Employee_id, Transaction_date, Amount, Status) VALUES
    (1001, 501, 1, '2026-06-13', 450.00, 'Pending'),
    (1002, 502, 1, '2026-06-13', 380.00, 'Batched'),
    (1003, 503, 2, '2026-06-13', 600.00, 'Batched'),
    (1004, 504, 3, '2026-06-13', 520.00, 'Pending');
