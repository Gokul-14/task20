CREATE DATABASE DepartmentId;
USE DepartmentId;

CREATE TABLE DepartmentId (
    EmpId INT PRIMARY KEY,
    EmpName VARCHAR(50),
    Department VARCHAR(50),
    Salary DECIMAL(10,2)
);


INSERT INTO DepartmentId VALUES
(101,'Rahul','IT',50000),
(102,'Priya','HR',45000),
(103,'Arjun','IT',60000),
(104,'Sneha','Finance',55000),
(105,'Kiran','HR',40000),
(106,'Anjali','Finance',70000),
(107,'Vijay','IT',65000),
(108,'Meena','Sales',35000);



SELECT Department,
       AVG(Salary) AS AverageSalary
FROM DepartmentId
GROUP BY Department
ORDER BY AverageSalary DESC
LIMIT 1;



SELECT EmpId,
       EmpName,
       Department,
       Salary
FROM DepartmentId d
WHERE Salary >
(
    SELECT AVG(Salary)
    FROM DepartmentId
    WHERE Department = d.Department
);


SELECT Department,
       SUM(Salary) AS TotalSalary
FROM DepartmentId
GROUP BY Department
ORDER BY TotalSalary DESC
LIMIT 2;


USE Customers1;

INSERT INTO Orders VALUES
(9,101,'Headphones',1,2000),
(10,101,'Keyboard',1,2500),
(11,102,'Charger',2,1000);

SELECT
    c.CustomersId,
    c.CustomersName,
    COUNT(o.OrderId) AS TotalOrders
FROM Customers1 c
JOIN Orders o
ON c.CustomersId = o.CustomersId
GROUP BY c.CustomersId, c.CustomersName
HAVING COUNT(o.OrderId) > 2;


SELECT
    c.CustomersId,
    c.CustomersName,
    COUNT(o.OrderId) AS TotalOrders
FROM Customers1.Customers1 c
JOIN Customers1.Orders o
ON c.CustomersId = o.CustomersId
GROUP BY c.CustomersId, c.CustomersName
HAVING COUNT(o.OrderId) > 2;