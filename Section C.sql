CREATE DATABASE Customerss;
USE Customerss;


CREATE TABLE Customerss (
    CustomersId INT PRIMARY KEY,
    CustomersName VARCHAR(50),
    City VARCHAR(50)
);

CREATE TABLE Orders (
    OrderId INT PRIMARY KEY,
    CustomersId INT,
    ProductName VARCHAR(50),
    Quantity INT,
    Price DECIMAL(10,2),
    FOREIGN KEY (CustomersId) REFERENCES Customerss(CustomersId)
);

INSERT INTO Customerss VALUES
(101,'Rahul','Chennai'),
(102,'Priya','Bangalore'),
(103,'Arjun','Hyderabad'),
(104,'Sneha','Mumbai'),
(105,'Kiran','Coimbatore');

INSERT INTO Orders VALUES
(1,101,'Laptop',1,55000),
(2,101,'Mouse',2,800),
(3,102,'Mobile',1,18000),
(4,103,'Keyboard',1,1500),
(5,103,'Monitor',2,12000);

SELECT
    c.CustomersId,
    c.CustomersName,
    c.City,
    o.OrderId,
    o.ProductName,
    o.Quantity,
    o.Price
FROM Customerss c
INNER JOIN Orders o
ON c.CustomersId = o.CustomersId;

SELECT
    c.CustomersId,
    c.CustomersName,
    c.City
FROM Customerss c
LEFT JOIN Orders o
ON c.CustomersId = o.CustomersId
WHERE o.OrderId IS NULL;


SELECT
    c.CustomersId,
    c.CustomersName,
    SUM(o.Quantity * o.Price) AS TotalAmount
FROM Customerss c
INNER JOIN Orders o
ON c.CustomersId = o.CustomersId
GROUP BY c.CustomersId, c.CustomersName;

SELECT
    c.CustomersId,
    c.CustomersName,
    SUM(o.Quantity * o.Price) AS TotalAmount
FROM Customerss c
INNER JOIN Orders o
ON c.CustomersId = o.CustomersId
GROUP BY c.CustomersId, c.CustomersName
HAVING SUM(o.Quantity * o.Price) > 10000;

SELECT
    c.CustomersId,
    c.CustomersName,
    COUNT(o.OrderId) AS NumberOfOrders
FROM Customerss c
INNER JOIN Orders o
ON c.CustomersId = o.CustomersId
GROUP BY c.CustomersId, c.CustomersName
ORDER BY NumberOfOrders DESC
LIMIT 1;

SELECT
    c.CustomersId,
    c.CustomersName,
    SUM(o.Quantity * o.Price) AS TotalAmount
FROM Customerss c
INNER JOIN Orders o
ON c.CustomersId = o.CustomersId
GROUP BY c.CustomersId, c.CustomersName
ORDER BY TotalAmount DESC;