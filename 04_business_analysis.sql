
-- Business Analysis 
use BookVerse_DB;
-- ======================
-- 4.1 SALES PERFORMANCE
-- ======================

-- 1. Overall Sales Summary
SELECT
    COUNT(Order_ID) AS Total_Orders,
    SUM(Quantity) AS Total_Quantity_Sold,
    SUM(Total_Amount) AS Total_Revenue,
    AVG(Total_Amount) AS Average_Order_Value
FROM Orders;

-- =========================================
-- 2. SALES BY BOOK
-- =========================================

SELECT
    b.Book_ID,
    b.Title,
    b.Author,
    SUM(o.Quantity) AS Total_Quantity_Sold,
    SUM(o.Total_Amount) AS Total_Revenue
FROM Books b
JOIN Orders o
    ON b.Book_ID = o.Book_ID
GROUP BY
    b.Book_ID,
    b.Title,
    b.Author
ORDER BY Total_Revenue DESC;

-- ===================
-- 3. SALES BY AUTHOR
-- ===================
SELECT
    b.Author,
    SUM(o.Quantity) AS Total_Quantity_Sold,
    SUM(o.Total_Amount) AS Total_Revenue
FROM Books b
JOIN Orders o
    ON b.Book_ID = o.Book_ID
GROUP BY b.Author
ORDER BY Total_Revenue DESC;

-- =========================================
-- 4. SALES BY GENRE
-- =========================================

SELECT
    b.Genre,
    SUM(o.Quantity) AS Total_Quantity_Sold,
    SUM(o.Total_Amount) AS Total_Revenue
FROM Books b
JOIN Orders o
    ON b.Book_ID = o.Book_ID
GROUP BY b.Genre
ORDER BY Total_Revenue DESC;

-- =========================================
-- 5. MONTHLY SALES TRENDS
-- =========================================

SELECT
    YEAR(Order_Date) AS Sales_Year,
    MONTH(Order_Date) AS Sales_Month,
    Monthname(Order_Date) as Sales_Month_Name,
    SUM(Quantity) AS Total_Quantity_Sold,
    SUM(Total_Amount) AS Monthly_Revenue
FROM Orders
GROUP BY
    YEAR(Order_Date),
    MONTH(Order_Date),
    monthname(Order_Date)
ORDER BY
    Sales_Year,
    Sales_Month;
    
-- =========================================
-- 6. YEARLY SALES TRENDS
-- =========================================

SELECT
    YEAR(Order_Date) AS Sales_Year,
    COUNT(Order_ID) AS Total_Orders,
    SUM(Quantity) AS Total_Quantity_Sold,
    SUM(Total_Amount) AS Yearly_Revenue
FROM Orders
GROUP BY YEAR(Order_Date)
ORDER BY Sales_Year;

-- =========================================
-- 7. TOP 10 HIGH-VOLUME BOOKS
-- =========================================

SELECT
    b.Book_ID,
    b.Title,
    b.Author,
    SUM(o.Quantity) AS Total_Quantity_Sold,
    SUM(o.Total_Amount) AS Total_Revenue
FROM Books b
JOIN Orders o
    ON b.Book_ID = o.Book_ID
GROUP BY
    b.Book_ID,
    b.Title,
    b.Author
ORDER BY Total_Quantity_Sold DESC
LIMIT 10;

-- =========================================
-- 8. RANK BOOKS BY REVENUE
-- =========================================

SELECT
    b.Book_ID,
    b.Title,
    b.Author,
    SUM(o.Total_Amount) AS Total_Revenue,
    RANK() OVER (
        ORDER BY SUM(o.Total_Amount) DESC
    ) AS Revenue_Rank
FROM Books b
JOIN Orders o
    ON b.Book_ID = o.Book_ID
GROUP BY
    b.Book_ID,
    b.Title,
    b.Author
ORDER BY Revenue_Rank
limit 10;

-- =========================================
-- 4.2 CUSTOMER PURCHASING BEHAVIOUR
-- =========================================

-- =========================================
-- 4.2 CUSTOMER PURCHASING BEHAVIOUR
-- =========================================

-- 1. NUMBER OF ORDERS PER CUSTOMER

SELECT
    c.Customer_ID,
    c.Name,
    COUNT(o.Order_ID) AS Total_Orders
FROM Customers c
LEFT JOIN Orders o
    ON c.Customer_ID = o.Customer_ID
GROUP BY
    c.Customer_ID,
    c.Name
ORDER BY
    Total_Orders DESC;
    
-- 2. TOTAL PURCHASE AMOUNT PER CUSTOMER

SELECT
    c.Customer_ID,
    c.Name,
    SUM(o.Total_Amount) AS Total_Purchase_Amount
FROM Customers c
JOIN Orders o
    ON c.Customer_ID = o.Customer_ID
GROUP BY
    c.Customer_ID,
    c.Name
ORDER BY
    Total_Purchase_Amount DESC;
    
-- 3. AVERAGE CUSTOMER SPENDING

SELECT
    c.Customer_ID,
    c.Name,
    AVG(o.Total_Amount) AS Average_Order_Value
FROM Customers c
JOIN Orders o
    ON c.Customer_ID = o.Customer_ID
GROUP BY
    c.Customer_ID,
    c.Name
ORDER BY
    Average_Order_Value DESC;
    
-- 4. REPEAT CUSTOMERS

SELECT
    c.Customer_ID,
    c.Name,
    COUNT(o.Order_ID) AS Total_Orders,
    SUM(o.Total_Amount) AS Total_Spending
FROM Customers c
JOIN Orders o
    ON c.Customer_ID = o.Customer_ID
GROUP BY
    c.Customer_ID,
    c.Name
HAVING COUNT(o.Order_ID) > 1
ORDER BY
    Total_Orders DESC;
    
-- 5. CUSTOMER ACTIVITY BY COUNTRY

SELECT
    c.Country,
    COUNT(DISTINCT c.Customer_ID) AS Total_Customers,
    COUNT(o.Order_ID) AS Total_Orders,
    SUM(o.Total_Amount) AS Total_Revenue
FROM Customers c
JOIN Orders o
    ON c.Customer_ID = o.Customer_ID
GROUP BY
    c.Country
ORDER BY
    Total_Revenue DESC;
    
-- 6. SALES PERFORMANCE BY CITY

SELECT
    c.Country,
    c.City,
    COUNT(o.Order_ID) AS Total_Orders,
    SUM(o.Quantity) AS Total_Quantity_Sold,
    SUM(o.Total_Amount) AS Total_Revenue
FROM Customers c
JOIN Orders o
    ON c.Customer_ID = o.Customer_ID
GROUP BY
    c.Country,
    c.City
ORDER BY
    Total_Revenue DESC;

-- 6. SALES PERFORMANCE BY CITY

SELECT
    c.Country,
    c.City,
    COUNT(o.Order_ID) AS Total_Orders,
    SUM(o.Quantity) AS Total_Quantity_Sold,
    SUM(o.Total_Amount) AS Total_Revenue
FROM Customers c
JOIN Orders o
    ON c.Customer_ID = o.Customer_ID
GROUP BY
    c.Country,
    c.City
ORDER BY
    Total_Revenue DESC;

-- 7. CUSTOMERS PURCHASING ACROSS MULTIPLE GENRES

SELECT
    c.Customer_ID,
    c.Name,
    COUNT(DISTINCT b.Genre) AS Total_Genres
FROM Customers c
JOIN Orders o
    ON c.Customer_ID = o.Customer_ID
JOIN Books b
    ON o.Book_ID = b.Book_ID
GROUP BY
    c.Customer_ID,
    c.Name
HAVING COUNT(DISTINCT b.Genre) > 1
ORDER BY
    Total_Genres DESC;

-- 8. CUSTOMER PURCHASING BEHAVIOUR OVER TIME

SELECT
    YEAR(o.Order_Date) AS Sales_Year,
    MONTH(o.Order_Date) AS Sales_Month,
    COUNT(o.Order_ID) AS Total_Orders,
    COUNT(DISTINCT o.Customer_ID) AS Active_Customers,
    SUM(o.Total_Amount) AS Total_Revenue
FROM Orders o
GROUP BY
    YEAR(o.Order_Date),
    MONTH(o.Order_Date)
ORDER BY
    Sales_Year,
    Sales_Month;
    
-- =========================================
-- 4.3 PRODUCT AND GENRE PERFORMANCE
-- =========================================

-- 1. TOP 10 BOOKS BY QUANTITY SOLD

SELECT
    b.Book_ID,
    b.Title,
    b.Author,
    SUM(o.Quantity) AS Total_Quantity_Sold
FROM Books b
JOIN Orders o
    ON b.Book_ID = o.Book_ID
GROUP BY
    b.Book_ID,
    b.Title,
    b.Author
ORDER BY
    Total_Quantity_Sold DESC
LIMIT 10;

-- 2. GENRE-WISE SALES

SELECT
    b.Genre,
    SUM(o.Quantity) AS Total_Quantity_Sold
FROM Books b
JOIN Orders o
    ON b.Book_ID = o.Book_ID
GROUP BY
    b.Genre
ORDER BY
    Total_Quantity_Sold DESC;

-- 3 GENRE-WISE REVENUE

SELECT
    b.Genre,
    SUM(o.Total_Amount) AS Total_Revenue
FROM Books b
JOIN Orders o
    ON b.Book_ID = o.Book_ID
GROUP BY
    b.Genre
ORDER BY
    Total_Revenue DESC;
    
-- 4  AUTHOR-WISE PERFORMANCE

SELECT
    b.Author,
    SUM(o.Quantity) AS Total_Quantity_Sold,
    SUM(o.Total_Amount) AS Total_Revenue
FROM Books b
JOIN Orders o
    ON b.Book_ID = o.Book_ID
GROUP BY
    b.Author
ORDER BY
    Total_Revenue DESC;

-- 5. TOP 10 HIGH-PRICED BOOKS

SELECT
    Book_ID,Title,Author,e,Price
FROM Books
ORDER BY
    Price DESC
LIMIT 10;

-- 6. TOP 10 BOOKS WITH LOW SALES

SELECT
    b.Book_ID,
    b.Title,
    b.Author,
    SUM(o.Quantity) AS Total_Quantity_Sold
FROM Books b
JOIN Orders o
    ON b.Book_ID = o.Book_ID
GROUP BY
    b.Book_ID,
    b.Title,
    b.Author
ORDER BY
    Total_Quantity_Sold ASC
LIMIT 10;

-- 7 BOOKS THAT HAVE NEVER BEEN ORDERED

SELECT
    b.Book_ID,
    b.Title,
    b.Author,
    b.Genre,
    b.Price
FROM Books b
LEFT JOIN Orders o
    ON b.Book_ID = o.Book_ID
WHERE
    o.Order_ID IS NULL;
    
-- 8 RELATIONSHIP BETWEEN BOOK PRICE AND SALES

SELECT
    b.Book_ID,
    b.Title,
    b.Price,
    COALESCE(SUM(o.Quantity), 0) AS Total_Quantity_Sold,
    COALESCE(SUM(o.Total_Amount), 0) AS Total_Revenue
FROM Books b
LEFT JOIN Orders o
    ON b.Book_ID = o.Book_ID
GROUP BY
    b.Book_ID,
    b.Title,
    b.Price
ORDER BY
    b.Price DESC;
    
-- =========================================
-- 4.4 INVENTORY ANALYSIS
-- =========================================

-- 1. CURRENT STOCK LEVELS

SELECT
    Book_ID,
    Title,
    Author,
    Genre,
    Stock
FROM Books
ORDER BY Stock DESC;

-- 2. TOP 10 BOOKS WITH LOW STOCK

SELECT
    Book_ID,
    Title,
    Author,
    Stock
FROM Books
ORDER BY Stock ASC
LIMIT 10;

-- 3. STOCK BY GENRE

SELECT
    Genre,
    SUM(Stock) AS Total_Stock
FROM Books
GROUP BY Genre
ORDER BY Total_Stock DESC;

-- 4. INVENTORY VALUE BY GENRE

SELECT
    Genre,
    SUM(Price * Stock) AS Inventory_Value
FROM Books
GROUP BY Genre
ORDER BY Inventory_Value DESC;

-- 5. INVENTORY VALUE BY AUTHOR

SELECT
    Author,
    SUM(Price * Stock) AS Inventory_Value
FROM Books
GROUP BY Author
ORDER BY Inventory_Value DESC;

-- 6. TOP 10 HIGH-VALUE INVENTORY BOOKS

SELECT
    Book_ID,Title,Author, Price,Stock,
    (Price * Stock) AS Inventory_Value
FROM Books
ORDER BY Inventory_Value DESC
LIMIT 10;

-- 7. HIGH STOCK BUT LOW SALES

SELECT
    b.Book_ID,b.Title,b.Stock,
    COALESCE(SUM(o.Quantity), 0) AS Total_Quantity_Sold
FROM Books b
LEFT JOIN Orders o
    ON b.Book_ID = o.Book_ID
GROUP BY b.Book_ID,b.Title,b.Stock
HAVING
    b.Stock > (SELECT AVG(Stock) FROM Books)
    AND
    COALESCE(SUM(o.Quantity), 0) <
    (
        SELECT AVG(Book_Sales)
    FROM (
            SELECT
                b2.Book_ID,
                COALESCE(SUM(o2.Quantity), 0) AS Book_Sales
            FROM Books b2
            LEFT JOIN Orders o2
                ON b2.Book_ID = o2.Book_ID
            GROUP BY b2.Book_ID
        ) AS Sales_Summary
    )
ORDER BY b.Stock DESC;

-- 8. LOW STOCK AND HIGH SALES

SELECT
    b.Book_ID,
    b.Title,
    b.Stock,
    SUM(o.Quantity) AS Total_Quantity_Sold
FROM Books b
JOIN Orders o
    ON b.Book_ID = o.Book_ID
GROUP BY
    b.Book_ID,
    b.Title,
    b.Stock
HAVING
    b.Stock < (SELECT AVG(Stock) FROM Books)
    AND
    SUM(o.Quantity) >
    (
        SELECT AVG(Book_Sales)
        FROM (
            SELECT
                SUM(o2.Quantity) AS Book_Sales
            FROM Books b2
            JOIN Orders o2
                ON b2.Book_ID = o2.Book_ID
            GROUP BY b2.Book_ID
        ) AS Sales_Summary
    )
ORDER BY Total_Quantity_Sold DESC;

-- 9. BOOKS THAT HAVE NEVER BEEN ORDERED

SELECT b.Book_ID,b.Title,b.Author,b.Stock,
    (b.Price * b.Stock) AS Inventory_Value
FROM Books b
LEFT JOIN Orders o
    ON b.Book_ID = o.Book_ID
WHERE o.Order_ID IS NULL
ORDER BY b.Stock DESC;


-- 4.5 SALES AND INVENTORY OPPORTUNITIES
-- =========================================

-- 1  POPULAR GENRES WITH LIMITED INVENTORY

SELECT
    b.Genre,
    SUM(o.Quantity) AS Total_Quantity_Sold,
    SUM(b.Stock) AS Total_Available_Stock
FROM Books b
JOIN Orders o
    ON b.Book_ID = o.Book_ID
GROUP BY
    b.Genre
ORDER BY
    Total_Quantity_Sold DESC,
    Total_Available_Stock ASC;
    
-- 2. HIGH-VALUE CUSTOMERS

SELECT
    c.Customer_ID,c.Name,c.Country,
    COUNT(o.Order_ID) AS Total_Orders,
    SUM(o.Total_Amount) AS Total_Spending
FROM Customers c
JOIN Orders o
    ON c.Customer_ID = o.Customer_ID
GROUP BY
    c.Customer_ID,
    c.Name,
    c.Country
ORDER BY
    Total_Spending DESC
LIMIT 10;

-- 3. BOOKS WITH STRONG DEMAND

SELECT b.Book_ID,b.Title,b.Author,b.Stock,
    SUM(o.Quantity) AS Total_Quantity_Sold
FROM Books b
JOIN Orders o
    ON b.Book_ID = o.Book_ID
GROUP BY
    b.Book_ID,
    b.Title,
    b.Author,
    b.Stock
ORDER BY
    Total_Quantity_Sold DESC
LIMIT 10;

-- 4 CUSTOMERS PURCHASING ACROSS MULTIPLE GENRES

SELECT
    c.Customer_ID,
    c.Name,
    COUNT(DISTINCT b.Genre) AS Total_Genres
FROM Customers c
JOIN Orders o
    ON c.Customer_ID = o.Customer_ID
JOIN Books b
    ON o.Book_ID = b.Book_ID
GROUP BY
    c.Customer_ID,
    c.Name
HAVING
    COUNT(DISTINCT b.Genre) > 1
ORDER BY
    Total_Genres DESC;
    
-- 5 PRODUCTS REQUIRING PROMOTIONAL ATTENTION

SELECT b.Book_ID,b.Title,b.Genre,b.Price,b.Stock,
    COALESCE(SUM(o.Quantity), 0) AS Total_Quantity_Sold
FROM Books b
LEFT JOIN Orders o
    ON b.Book_ID = o.Book_ID
GROUP BY b.Book_ID,b.Title,b.Genre,b.Price,b.Stock
HAVING
    COALESCE(SUM(o.Quantity), 0) <
    (
        SELECT AVG(Book_Sales)
        FROM (
            SELECT
                COALESCE(SUM(o2.Quantity), 0) AS Book_Sales
            FROM Books b2
            LEFT JOIN Orders o2
                ON b2.Book_ID = o2.Book_ID
            GROUP BY b2.Book_ID
        ) AS Sales_Summary
    )
ORDER BY
    Total_Quantity_Sold ASC;
    
-- 6. PRODUCTS REQUIRING REPLENISHMENT

SELECT b.Book_ID,b.Title,b.Stock,
    SUM(o.Quantity) AS Total_Quantity_Sold
FROM Books b
JOIN Orders o
    ON b.Book_ID = o.Book_ID
GROUP BY b.Book_ID,b.Title,b.Stock
HAVING
    b.Stock < (SELECT AVG(Stock) FROM Books)
    AND SUM(o.Quantity) >
    (
        SELECT AVG(Book_Sales)
        FROM (
            SELECT
                SUM(o2.Quantity) AS Book_Sales
            FROM Books b2
            JOIN Orders o2
                ON b2.Book_ID = o2.Book_ID
            GROUP BY b2.Book_ID
        ) AS Sales_Summary
    )
ORDER BY
    Total_Quantity_Sold DESC;