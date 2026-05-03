# SQL Customer Order Analysis
### Database Querying & Business Reporting | 2025–2026

**Tech Stack:** SQL | MySQL | Relational Databases | EDA | Business Intelligence | Reporting & Analytics

---

## Project Overview

End-to-end SQL data analysis on the FrostOnline sample database — a relational e-commerce dataset with 8 tables covering customers, orders, products, employees, suppliers, shippers, and categories.

**Key Deliverables:**
- Top-10 customers by revenue
- Best-selling products by quantity and revenue
- Month-on-month order growth patterns
- Employee sales performance
- Category-wise revenue breakdown
- Country-wise customer distribution

---

## 📊 Database Schema

Open `schema-diagram.html` in any browser to view the full interactive ER diagram.

Tables: `customers` · `orders` · `order_details` · `products` · `categories` · `suppliers` · `employees` · `shippers`
## Files

| File | Description |
|------|-------------|
| `01_create_tables.sql` | Schema creation — all 8 tables with FK constraints |
| `02_basic_queries.sql` | Basic SELECT, WHERE, ORDER BY, LIMIT queries |
| `03_joins.sql` | INNER JOIN, LEFT JOIN across multiple tables |
| `04_aggregations.sql` | GROUP BY, COUNT, SUM, AVG, HAVING |
| `05_subqueries.sql` | Subqueries and nested SELECT statements |
| `06_business_insights.sql` | Top customers, best products, revenue analysis |
| `07_advanced_analysis.sql` | Month-on-month growth, window functions, CTEs |

---

## How to Run

1. Open MySQL Workbench
2. Create schema: `CREATE DATABASE frostonline;`
3. Run files in order: 01 → 02 → 03 → 04 → 05 → 06 → 07
4. Import CSV data using Table Data Import Wizard

---

## Key Business Questions Answered

1. Who are the top 10 customers by total revenue?
2. Which products generate the most revenue?
3. What is the month-on-month order growth trend?
4. Which employees handle the most orders?
5. Which countries have the most customers?
6. What product categories are most popular?
7. Which shipper is used most frequently?
8. What is the average order value per customer?

---

## Author
Rinsha T 
MCA | Data Analytics  
SQL | Python | MySQL 