-- Project - BookVerse Retail Business Intelligence & Sales Analytics

create database BookVerse_DB;

use BookVerse_DB;

CREATE TABLE Books
(
    Book_ID INT PRIMARY KEY,
    Title VARCHAR(250) NOT NULL,
    Author VARCHAR(150) NOT NULL,
    Genre VARCHAR(80),Published_Year YEAR,
    Price DECIMAL(10,2),
    Stock INT
);

CREATE TABLE Customers
(
    Customer_ID INT PRIMARY KEY,
    Name VARCHAR(120),
    Email VARCHAR(150) UNIQUE,
    Phone VARCHAR(20),
    City VARCHAR(100),
    Country VARCHAR(100)
);

CREATE TABLE Orders
(
    Order_ID INT PRIMARY KEY,
    Customer_ID INT,
    Book_ID INT,
    Order_Date DATE,
    Quantity INT,
    Total_Amount DECIMAL(10,2),

    CONSTRAINT FK_Order_Customer
        FOREIGN KEY(Customer_ID)
        REFERENCES Customers(Customer_ID),

    CONSTRAINT FK_Order_Book
        FOREIGN KEY(Book_ID)
        REFERENCES Books(Book_ID)
);

SHOW DATABASES;

USE BookVerse_DB;

SHOW TABLES;

DESC Books;

select * from orders;
select * from books;
select * from customers;

SELECT
    (SELECT COUNT(*) FROM Books) AS Total_Books,
    (SELECT COUNT(*) FROM Customers) AS Total_Customers,
    (SELECT COUNT(*) FROM Orders) AS Total_Orders;
    
SELECT * FROM Books LIMIT 5;

SELECT * FROM Customers LIMIT 5;

SELECT * FROM Orders LIMIT 5;

-- Check Missing values 
SELECT
    SUM(Book_ID IS NULL) AS Missing_Book_ID,
    SUM(Title IS NULL) AS Missing_Title,
    SUM(Author IS NULL) AS Missing_Author,
    SUM(Genre IS NULL) AS Missing_Genre,
    SUM(Price IS NULL) AS Missing_Price,
    SUM(Stock IS NULL) AS Missing_Stock
FROM Books;

SELECT
    SUM(Customer_ID IS NULL) AS Missing_Customer_ID,
    SUM(Name IS NULL) AS Missing_Name,
    SUM(Email IS NULL) AS Missing_Email,
    SUM(Phone IS NULL) AS Missing_Phone,
    SUM(City IS NULL) AS Missing_City,
    SUM(Country IS NULL) AS Missing_Country
FROM Customers;

SELECT
    SUM(Order_ID IS NULL) AS Missing_Order_ID,
    SUM(Customer_ID IS NULL) AS Missing_Customer_ID,
    SUM(Book_ID IS NULL) AS Missing_Book_ID,
    SUM(Order_Date IS NULL) AS Missing_Order_Date,
    SUM(Quantity IS NULL) AS Missing_Quantity,
    SUM(Total_Amount IS NULL) AS Missing_Total_Amount
FROM Orders;

-- check duplicates 
SELECT Book_ID, COUNT(*)
FROM Books
GROUP BY Book_ID
HAVING COUNT(*) > 1;

SELECT Customer_ID, COUNT(*)
FROM Customers
GROUP BY Customer_ID
HAVING COUNT(*) > 1;

SELECT Order_ID, COUNT(*)
FROM Orders
GROUP BY Order_ID
HAVING COUNT(*) > 1;

-- Check foreign key consistency
SELECT o.*
FROM Orders o
LEFT JOIN Customers c
    ON o.Customer_ID = c.Customer_ID
WHERE c.Customer_ID IS NULL;

SELECT o.*
FROM Orders o
LEFT JOIN Books b
    ON o.Book_ID = b.Book_ID
WHERE b.Book_ID IS NULL;

-- Check invalid business values
SELECT *
FROM Books
WHERE Price <= 0 OR Stock < 0;

SELECT *
FROM Orders
WHERE Quantity <= 0
   OR Total_Amount <= 0;
   
-- Check date validity
SELECT
    MIN(Order_Date) AS First_Order_Date,
    MAX(Order_Date) AS Last_Order_Date
FROM Orders;

SELECT *
FROM Orders
WHERE Order_Date IS NULL;

--  Validate order amounts
SELECT
    o.Order_ID,
    b.Title,
    b.Price,
    o.Quantity,
    o.Total_Amount,
    (b.Price * o.Quantity) AS Expected_Amount
FROM Orders o
JOIN Books b
    ON o.Book_ID = b.Book_ID
WHERE ABS(o.Total_Amount - (b.Price * o.Quantity)) > 0.01;

-- Exploration
-- Different book genres
SELECT DISTINCT Genre
FROM Books
ORDER BY Genre;

-- Different customer countries
SELECT DISTINCT Country
FROM Customers
ORDER BY Country;

-- Total quantity of books sold
SELECT SUM(Quantity) AS Total_Books_Sold
FROM Orders;

-- Total revenue generated
SELECT
    SUM(Total_Amount) AS Total_Revenue
FROM Orders;

-- Average Order Value (AOV)
SELECT
    AVG(Total_Amount) AS Average_Order_Value
FROM Orders;



