-- Creating the Database 
CREATE DATABASE FoodService;
-- Using the Database
USE FoodService;
-- Creating a Table - FoodWithRestaurants
CREATE TABLE FoodWithRestaurants (
FoodID INT PRIMARY KEY,
FoodName VARCHAR(50),
RestaurantName VARCHAR(50),
Category VARCHAR(30),
Price DECIMAL(6,2),
Rating DECIMAL(2,1)
);
-- Creating a Table - Customers
CREATE TABLE Customers(
CustomerID INT PRIMARY KEY,
CustomerName VARCHAR(50),
City VARCHAR(30),
FoodID INT,
Quantity INT,
FOREIGN KEY (FoodID) REFERENCES FoodWithRestaurants(FoodID)
);
-- Inserting Values into FoodWithRestaurants
INSERT INTO FoodWithRestaurants VALUES
(1,'Pizza','Dominos','Fast Food',299,4.5),
(2,'Burger','McDonalds','Fast Food',199,4.2),
(3,'Biryani','Paradise','Main Course',249,4.7),
(4,'Dosa','CTR','Breakfast',99,4.8),
(5,'Pasta','Italiano','Italian',349,4.3);
-- Inserting values into Customers
INSERT INTO Customers VALUES
(101,'Amit','Bangalore',1,2),
(102,'Neha','Mumbai',3,1),
(103,'Rahul','Delhi',2,3),
(104,'Sneha','Bangalore',4,4),
(105,'Arjun','Chennai',1,1);
-- Basic DDL Commands (ALTER,DROP,TRUNCATE,CREATE) & DESC 
USE FoodService;
CREATE TABLE Sample(id INT);
DROP TABLE Sample;
ALTER TABLE FoodWithRestaurants ADD Availability VARCHAR(10);
ALTER TABLE FoodWithRestaurants DROP Availability;
ALTER TABLE Customers ADD Phone VARCHAR(15);
ALTER TABLE Customers MODIFY Phone VARCHAR(20);
ALTER TABLE Customers RENAME COLUMN Phone TO Contact; 
RENAME TABLE Customers TO Client;
RENAME TABLE Client TO Customers;
DESCRIBE FoodWithRestaurants;
SHOW TABLES;
ALTER TABLE FoodWithRestaurants MODIFY Price INT;
ALTER TABLE FoodWithRestaurants MODIFY Price DECIMAL(6,2);
-- SELECT and its Clauses Queries
SELECT * FROM FoodWithRestaurants;
SELECT FoodName, Price FROM FoodWithRestaurants;
SELECT DISTINCT Category FROM FoodWithRestaurants;
SELECT * FROM FoodWithRestaurants WHERE Price > 200;
SELECT * FROM FoodWithRestaurants WHERE Category = 'Fast Food';
SELECT * FROM Customers WHERE City = 'Bangalore';
SELECT * FROM FoodWithRestaurants WHERE Rating >= 4.5;
SELECT * FROM FoodWithRestaurants ORDER BY Price;
SELECT * FROM FoodWithRestaurants ORDER BY Price DESC;
SELECT * FROM Customers LIMIT 3;
SELECT * FROM FoodWithRestaurants WHERE Price BETWEEN 200 AND 300;
SELECT * FROM FoodWithRestaurants WHERE Category IN ('Fast Food','Italian');
SELECT * FROM Customers WHERE City LIKE 'B%';
SELECT FoodName AS Dish FROM FoodWithRestaurants;
SELECT * FROM Customers WHERE Quantity > 2;
SELECT * FROM FoodWithRestaurants WHERE RestaurantName <> 'Dominos';
SELECT * FROM Customers ORDER BY CustomerName;
SELECT * FROM FoodWithRestaurants WHERE Price IS NOT NULL;
SELECT * FROM Customers WHERE FoodID = 1;
SELECT * FROM FoodWithRestaurants ORDER BY Rating DESC;
-- Aggregate Functions Using SELECT 
SELECT COUNT(*) FROM FoodWithRestaurants;
SELECT COUNT(*) FROM Customers;
SELECT AVG(Price) FROM FoodWithRestaurants;
SELECT MAX(Price) FROM FoodWithRestaurants;
SELECT MIN(Price) FROM FoodWithRestaurants;
SELECT SUM(Quantity) FROM Customers;
SELECT Category, COUNT(*) FROM FoodWithRestaurants GROUP BY Category;
SELECT FoodID, SUM(Quantity) FROM Customers GROUP BY FoodID;
SELECT City, COUNT(*) FROM Customers GROUP BY City;
SELECT Category, AVG(Price) FROM FoodWithRestaurants GROUP BY Category;
SELECT FoodID, MAX(Quantity) FROM Customers GROUP BY FoodID;
SELECT Category, MIN(Price) FROM FoodWithRestaurants GROUP BY Category;
SELECT City, SUM(Quantity) FROM Customers GROUP BY City;
SELECT COUNT(DISTINCT City) FROM Customers;
SELECT RestaurantName, COUNT(*) FROM FoodWithRestaurants GROUP BY RestaurantName;
SELECT AVG(Rating) FROM FoodWithRestaurants;
SELECT Category, AVG(Rating) FROM FoodWithRestaurants GROUP BY Category;
SELECT FoodID, COUNT(*) FROM Customers GROUP BY FoodID HAVING COUNT(*) > 1;
SELECT Category, COUNT(*) FROM FoodWithRestaurants GROUP BY Category HAVING COUNT(*) > 1;
SELECT SUM(Price) FROM FoodWithRestaurants;
-- JOIN Queries
SELECT *
FROM Customers C
INNER JOIN FoodWithRestaurants F
ON C.FoodID = F.FoodID;

SELECT CustomerName, FoodName
FROM Customers C
INNER JOIN FoodWithRestaurants F
ON C.FoodID = F.FoodID;

SELECT City, FoodName, Price
FROM Customers C
INNER JOIN FoodWithRestaurants F
ON C.FoodID = F.FoodID;

SELECT CustomerName, RestaurantName
FROM Customers C
INNER JOIN FoodWithRestaurants F
ON C.FoodID = F.FoodID;

use foodservice;
-- subquery : query inside another query , inner query executes first before outer query, inner query - Select(DQL),  productscustomerscustomersfoodwithrestaurants
-- 1. select & select combination
SELECT COUNT(*) AS CUSTOMER_COUNT 
FROM foodwithrestaurants
WHERE FoodID IN (
SELECT FoodID
FROM customers
WHERE  CustomerName = 'Neha'
);

SELECT COUNT(*) AS CUSTOMER_COUNT
FROM Customers
WHERE FoodID IN (
    SELECT FoodID
    FROM FoodWithRestaurants
    WHERE FoodName = 'Biryani'
);

SELECT COUNT(*) AS CUSTOMER_COUNT
FROM Customers
WHERE FoodID IN (
    SELECT FoodID
    FROM FoodWithRestaurants
    WHERE FoodName  IN ('Briyani' , 'Pizza')
);
