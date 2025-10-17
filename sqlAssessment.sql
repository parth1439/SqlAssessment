CREATE DATABASE SalesDB;
USE SalesDB;
CREATE TABLE Customer (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50),
    grade INT,
    salesman_id INT
);

CREATE TABLE Salesman (
    salesman_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50),
    commission DECIMAL(5,2)
);
INSERT INTO Salesman (salesman_id, name, city, commission)
VALUES
(5001, 'James', 'New York', 0.15),
(5002, 'Robert', 'London', 0.13),
(5003, 'Michael', 'Paris', 0.14),
(5004, 'Smith', 'Rome', 0.12);

INSERT INTO Customer (customer_id, customer_name, city, grade, salesman_id)
VALUES
(3001, 'John', 'New York', 100, 5001),
(3002, 'David', 'London', 200, 5002),
(3003, 'Alex', 'Paris', 300, 5003),
(3004, 'Steve', 'Rome', 400, 5004);

SELECT 
    c.customer_name AS "Customer Name",
    c.city AS "Customer City",
    s.name AS "Salesman Name",
    s.commission AS "Commission"
FROM 
    Customer c
JOIN 
    Salesman s
ON 
    c.salesman_id = s.salesman_id;



