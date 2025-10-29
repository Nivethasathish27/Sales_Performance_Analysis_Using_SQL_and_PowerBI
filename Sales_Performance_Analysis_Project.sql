create database Sales_DB;
use Sales_DB;

CREATE TABLE Customers (
  Customer_ID VARCHAR(10) PRIMARY KEY,
  Customer_Name VARCHAR(50),
  Region VARCHAR(20),
  Gender CHAR(1)
);
INSERT INTO Customers VALUES
('C001','Priya','South','F'),
('C002','Raj','North','M'),
('C003','Karthik','West','M'),
('C004','Divya','East','F'),
('C005','Manoj','South','M');


CREATE TABLE Products (
  Product_ID VARCHAR(10) PRIMARY KEY,
  Product_Name VARCHAR(50),
  Category VARCHAR(30),
  Unit_Price DECIMAL(10,2)
);
INSERT INTO Products VALUES
('P001','Laptop','Electronics',45000),
('P002','Mobile','Electronics',25000),
('P003','Shoes','Fashion',2500),
('P004','Watch','Fashion',5000),
('P005','TV','Electronics',40000);


CREATE TABLE Sales (
  Sale_ID VARCHAR(10) PRIMARY KEY,
  Customer_ID VARCHAR(10),
  Product_ID VARCHAR(10),
  Quantity INT,
  Total_Sales DECIMAL(10,2),
  Sale_Date DATE,
  FOREIGN KEY (Customer_ID) REFERENCES Customers(Customer_ID),
  FOREIGN KEY (Product_ID) REFERENCES Products(Product_ID)
);
INSERT INTO Sales VALUES
('S001','C001','P001',2,90000,'2024-01-15'),
('S002','C002','P002',3,75000,'2024-02-02'),
('S003','C003','P003',5,12500,'2024-03-10'),
('S004','C004','P005',1,40000,'2024-03-18'),
('S005','C005','P004',2,10000,'2024-04-20');


CREATE TABLE Salesperson (
  Salesperson_ID VARCHAR(10) PRIMARY KEY,
  Salesperson_Name VARCHAR(50),
  Region VARCHAR(20)
);
INSERT INTO Salesperson VALUES
('SP01','Priya','South'),
('SP02','Raj','North'),
('SP03','Karthik','West'),
('SP04','Divya','East');



SELECT c.Region, SUM(s.Total_Sales) AS Total_Sales
FROM Sales s
JOIN Customers c ON s.Customer_ID = c.Customer_ID
GROUP BY c.Region;

SELECT p.Product_Name, SUM(s.Total_Sales) AS Revenue
FROM Sales s
JOIN Products p ON s.Product_ID = p.Product_ID
GROUP BY p.Product_Name
ORDER BY Revenue DESC;

SELECT c.Customer_Name, SUM(s.Total_Sales) AS Total_Spent
FROM Sales s
JOIN Customers c ON s.Customer_ID = c.Customer_ID
GROUP BY c.Customer_Name
ORDER BY Total_Spent DESC;

SELECT p.Category, SUM(s.Total_Sales) AS Category_Sales
FROM Sales s
JOIN Products p ON s.Product_ID = p.Product_ID
GROUP BY p.Category;


SELECT * FROM Customers;
SELECT * FROM Products;
SELECT * FROM Sales;
SELECT * FROM Salesperson;