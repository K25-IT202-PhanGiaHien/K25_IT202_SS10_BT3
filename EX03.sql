CREATE DATABASE ss10_b3;
USE ss10_b3;

CREATE TABLE Departments (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(100)
);

CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY,
    FullName VARCHAR(100)
);

CREATE TABLE Invoices (
    Invoice_ID INT PRIMARY KEY,
    Patient_ID INT,
    Dept_ID INT,
    Amount DECIMAL(10, 2)
);

INSERT INTO Departments VALUES (1, 'Nội'), (2, 'Ngoại');
INSERT INTO Patients VALUES (1, 'Minh Vu'), (2, 'Thanh Ha'), (3, 'Cao Cuong');
INSERT INTO Invoices VALUES 
(101, 1, 1, 500.00), 
(102, 2, 1, 300.00), 
(103, 3, 2, 1000.00);

CREATE VIEW Department_Revenue_View AS
SELECT d.Dept_Name,
       COUNT(DISTINCT i.Patient_ID) AS Total_Patients,
       SUM(i.Amount) AS Total_Revenue
FROM Departments d
JOIN Invoices i ON d.Dept_ID = i.Dept_ID
GROUP BY d.Dept_Name;

-- Kiểm thử dữ liệu qua View
SELECT * FROM Department_Revenue_View;

-- Giả lập hành vi kế toán: thử UPDATE trực tiếp trên View
UPDATE Department_Revenue_View
SET Total_Revenue = 999999
WHERE Dept_Name = 'Nội';

