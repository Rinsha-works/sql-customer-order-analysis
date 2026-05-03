-- ============================================================
-- FILE 05: SUBQUERIES
-- Nested SELECT, IN, EXISTS, correlated subqueries
-- ============================================================

USE frostonline;

-- 1. Products with price above average price
SELECT ProductName, Price
FROM products
WHERE Price > (SELECT AVG(Price) FROM products)
ORDER BY Price DESC;

-- 2. Customer who placed the most orders
SELECT CustomerName
FROM customers
WHERE CustomerID = (
    SELECT CustomerID
    FROM orders
    GROUP BY CustomerID
    ORDER BY COUNT(OrderID) DESC
    LIMIT 1
);

-- 3. Products that have never been ordered
SELECT ProductName
FROM products
WHERE ProductID NOT IN (
    SELECT DISTINCT ProductID FROM ordersdetails
);

-- 4. Customers from countries that have more than 5 customers
SELECT CustomerName, Country
FROM customers
WHERE Country IN (
    SELECT Country
    FROM customers
    GROUP BY Country
    HAVING COUNT(CustomerID) > 5
)
ORDER BY Country, CustomerName;

-- 5. Orders that include the most expensive product
SELECT DISTINCT o.OrderID, o.OrderDate
FROM orders o
JOIN ordersdetails od ON o.OrderID = od.OrderID
WHERE od.ProductID = (
    SELECT ProductID FROM products ORDER BY Price DESC LIMIT 1
);

-- 6. Top 3 best-selling products by quantity (subquery in FROM)
SELECT ProductName, TotalQuantity
FROM (
    SELECT 
        p.ProductName,
        SUM(od.Quantity) AS TotalQuantity
    FROM ordersdetails od
    JOIN products p ON od.ProductID = p.ProductID
    GROUP BY p.ProductID, p.ProductName
) AS ProductSales
ORDER BY TotalQuantity DESC
LIMIT 3;

-- 7. Employees who handled orders in 1997
SELECT CONCAT(FirstName, ' ', LastName) AS EmployeeName
FROM employees
WHERE EmployeeID IN (
    SELECT DISTINCT EmployeeID
    FROM orders
    WHERE YEAR(OrderDate) = 1997
);
