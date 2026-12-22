# BookVerse – Retail Business Intelligence & Sales Analytics Using SQL

## Project Folder Structure

```text
BookVerse-SQL-Project/
│
├── sql/
│   ├── 01_database_setup.sql
│   ├── 02_data_validation.sql
│   ├── 03_basic_exploration.sql
│   └── 04_business_analysis.sql
│
├── screenshots/
│
├── README.md
│
└── BookVerse_Project_Report.pdf
```

## 1. Project Overview
BookVerse is a SQL-based retail business analytics project focused on analysing book sales, customer purchasing behaviour, product performance, and inventory management.

The objective is to extract meaningful business insights from sales and inventory data and support better business decisions.

## 2. Business Objectives
- Analyse overall sales performance and revenue.
- Understand customer purchasing behaviour.
- Identify top-performing books, authors, and genres.
- Evaluate current inventory and stock levels.
- Identify sales opportunities and inventory replenishment requirements.

## 3. Tools and Technologies
- MySQL
- MySQL Workbench
- SQL

## 4. Database Structure

The project contains three relational tables:

| Table | Description |
|---|---|
| Books | Book details, prices, genres and stock |
| Customers | Customer information and geographical details |
| Orders | Transaction and sales information |

### Database Relationships
- Books.Book_ID → Orders.Book_ID
- Customers.Customer_ID → Orders.Customer_ID

Primary Keys and Foreign Keys are used to maintain data integrity.

## 5. Project Workflow

1. Database and table creation.
2. Data import and validation.
3. Basic data exploration.
4. Business analysis using SQL.
5. Interpretation of query results.
6. Business insights and recommendations.

## 6. SQL Analysis Sections

### 6.1 Sales Performance
- Overall order volume and revenue.
- Book-wise, author-wise and genre-wise sales.
- Monthly and yearly sales trends.
- High-volume and high-revenue books.

### 6.2 Customer Purchasing Behaviour
- Orders and spending per customer.
- Repeat customers.
- Country-wise and city-wise sales.
- Customers purchasing across multiple genres.
- Customer purchasing trends over time.

### 6.3 Product and Genre Performance
- Best-selling books and genres.
- Author-wise performance.
- High-priced and low-selling books.
- Books that have never been ordered.
- Product price and sales comparison.

### 6.4 Inventory Analysis
- Current stock levels.
- Inventory value by genre and author.
- High-stock, low-sales products.
- Low-stock, high-sales products.
- Books that have never been ordered.

### 6.5 Sales and Inventory Opportunities
- Identify popular books with limited stock.
- Identify products requiring replenishment.
- Identify high-value customers.
- Identify promotional opportunities.
- Identify popular genres with limited inventory.

## 7. SQL Files

- `01_database_setup.sql` – Database creation and table relationships.
- `02_data_validation.sql` – Data quality and validation checks.
- `03_basic_exploration.sql` – Basic data exploration.
- `04_business_analysis.sql` – Business analysis queries.

## 8. Business Insights and Recommendations

Add findings based on the actual SQL query outputs, including:
- Best-performing books and genres.
- Customer purchasing patterns.
- Inventory management opportunities.
- Potential promotional and replenishment decisions.

## 9. Conclusion

This project demonstrates how SQL can be used to transform retail transaction data into meaningful business information. It covers database management, data validation, relational queries, aggregations, joins, subqueries, and business-oriented analysis.
