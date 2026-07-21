CREATE DATABASE ComDB;
USE ComDB;

CREATE TABLE Employees (
    EmpId INT PRIMARY KEY,
    Name VARCHAR(50),
    DepartmentId INT,
    Salary DECIMAL(10,2)
);

CREATE TABLE Department (
    DepartmentId INT PRIMARY KEY,
    DepartmentName VARCHAR(50)
);

INSERT INTO Department (DepartmentId, DepartmentName)
VALUES
(1, 'IT'),
(2, 'HR'),
(3, 'Finance'),
(4, 'Marketing');

INSERT INTO Employees (EmpId, Name, DepartmentId, Salary)
VALUES
(101, 'John', 1, 50000),
(102, 'Priya', 2, 45000),
(103, 'Rahul', 1, 60000),
(104, 'Sneha', 3, 55000),
(105, 'Arun', 1, 70000);


SELECT
    E.EmpId,
    E.Name,
    D.DepartmentName,
    E.Salary
FROM Employees E
INNER JOIN Department D
ON E.DepartmentId = D.DepartmentId;

SELECT
    D.DepartmentId,
    D.DepartmentName,
    E.Name
FROM Department D
LEFT JOIN Employees E
ON D.DepartmentId = E.DepartmentId;

SELECT
    D.DepartmentName,
    SUM(E.Salary) AS TotalSalary
FROM Department D
INNER JOIN Employees E
ON D.DepartmentId = E.DepartmentId
GROUP BY D.DepartmentName;

SELECT
    D.DepartmentName,
    AVG(E.Salary) AS AverageSalary
FROM Department D
INNER JOIN Employees E
ON D.DepartmentId = E.DepartmentId
GROUP BY D.DepartmentName;

SELECT
    D.DepartmentName,
    MAX(E.Salary) AS HighestSalary
FROM Department D
INNER JOIN Employees E
ON D.DepartmentId = E.DepartmentId
GROUP BY D.DepartmentName;

SELECT
    D.DepartmentName,
    AVG(E.Salary) AS AverageSalary
FROM Department D
INNER JOIN Employees E
ON D.DepartmentId = E.DepartmentId
GROUP BY D.DepartmentName
HAVING AVG(E.Salary) > 55000;

SELECT
    D.DepartmentName,
    COUNT(E.EmpId) AS EmployeeCount
FROM Department D
LEFT JOIN Employees E
ON D.DepartmentId = E.DepartmentId
GROUP BY D.DepartmentName;

SELECT
    EmpId,
    Name,
    Salary
FROM Employees
WHERE Salary >
(
    SELECT AVG(Salary)
    FROM Employees
);


SELECT
    EmpId,
    Name,
    Salary
FROM Employees
ORDER BY Salary DESC
LIMIT 3;


SELECT DepartmentName
FROM Department
ORDER BY DepartmentName ASC;