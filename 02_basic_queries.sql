-- ============================================================
-- FILE 02: BASIC QUERIES
-- SELECT, WHERE, ORDER BY, LIMIT, DISTINCT
-- ============================================================

USE frostonline;

-- 1. View all customers
SELECT * FROM customers;

-- 2. View all products with price
SELECT ProductName, Price FROM products ORDER BY Price DESC;

-- 3. Customers from a specific country
SELECT CustomerName, City, Country
FROM customers
WHERE Country = 'Germany'
ORDER BY CustomerName;

-- 4. Products under price 20
SELECT ProductName, Price
FROM products
WHERE Price < 20
ORDER BY Price ASC;

-- 5. Most expensive 5 products
SELECT ProductName, Price
FROM products
ORDER BY Price DESC
LIMIT 5;

-- 6. Cheapest 5 products
SELECT ProductName, Price
FROM products
ORDER BY Price ASC
LIMIT 5;

-- 7. How many unique countries are customers from?
SELECT COUNT(DISTINCT Country) AS TotalCountries FROM customers;

-- 8. All unique countries of customers
SELECT DISTINCT Country FROM customers ORDER BY Country;

-- 9. Orders placed in 1997
SELECT * FROM orders
WHERE YEAR(OrderDate) = 1997
ORDER BY OrderDate;

-- 10. Total number of records in each table
SELECT COUNT(*) AS TotalCustomers    FROM customers;
SELECT COUNT(*) AS TotalOrders       FROM orders;
SELECT COUNT(*) AS TotalProducts     FROM products;
SELECT COUNT(*) AS TotalOrderDetails FROM ordersdetails;
SELECT COUNT(*) AS TotalEmployees    FROM employees;
SELECT COUNT(*) AS TotalSuppliers    FROM suppliers;
SELECT COUNT(*) AS TotalCategories   FROM categories;
SELECT COUNT(*) AS TotalShippers     FROM shippers;
