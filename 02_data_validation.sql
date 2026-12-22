use BookVerse_DB;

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

