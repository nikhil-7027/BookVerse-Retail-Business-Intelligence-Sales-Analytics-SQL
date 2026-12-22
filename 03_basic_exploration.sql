-- Exploration

use BookVerse_DB;
-- =========================================
-- 1. DIFFERENT BOOK GENRES
-- =========================================
SELECT DISTINCT Genre
FROM Books
ORDER BY Genre;

-- 2Different customer countries
SELECT DISTINCT Country
FROM Customers
ORDER BY Country;

-- 3Total quantity of books sold
SELECT SUM(Quantity) AS Total_Books_Sold
FROM Orders;

-- 4Total revenue generated
SELECT
    SUM(Total_Amount) AS Total_Revenue
FROM Orders;

-- 5] Average Order Value (AOV)
SELECT
    AVG(Total_Amount) AS Average_Order_Value
FROM Orders;



SELECT
    (SELECT COUNT(*) FROM Books) AS Total_Books,
    (SELECT COUNT(*) FROM Customers) AS Total_Customers,
    (SELECT COUNT(*) FROM Orders) AS Total_Orders;
