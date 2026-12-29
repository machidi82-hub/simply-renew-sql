USE school_db;

SELECT
    CONCAT(e.Name, ' ', e.Surname) AS EmployeeName,
    CONCAT(c.Surname, ' ', c.Initials) AS ClientName,
    v.License_number,
    t.Amount,
    t.Status
FROM TRANSACTION t
JOIN VEHICLE v ON t.Vehicle_id = v.Vehicle_id
JOIN CLIENT c ON v.Client_id = c.Client_id
JOIN EMPLOYEE e ON t.Employee_id = e.Employee_id
ORDER BY t.Transaction_date, t.Transaction_id;
