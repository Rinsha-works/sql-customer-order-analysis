-- ============================================================
-- FILE 04: AGGREGATIONS
-- COUNT, SUM, AVG, MAX, MIN, GROUP BY, HAVING
-- ============================================================

USE frostonline;

-- 1. Total orders per customer
SELECT 
    c.CustomerName,
    COUNT(o.OrderID) AS TotalOrders
FROM customers c
JOIN orders o ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.CustomerName
ORDER BY TotalOrders DESC;

-- 2. Total quantity sold per product
SELECT 
    p.ProductName,
    SUM(od.Quantity) AS TotalQuantitySold
FROM ordersdetails od
JOIN products p ON od.ProductID = p.ProductID
GROUP BY p.ProductID, p.ProductName
ORDER BY TotalQuantitySold DESC;

-- 3. Total revenue per product
SELECT 
    p.ProductName,
    SUM(od.Quantity * p.Price) AS TotalRevenue
FROM ordersdetails od
JOIN products p ON od.ProductID = p.ProductID
GROUP BY p.ProductID, p.ProductName
ORDER BY TotalRevenue DESC;

-- 4. Total revenue per category
SELECT 
    cat.CategoryName,
    SUM(od.Quantity * p.Price) AS TotalRevenue,
    COUNT(DISTINCT od.OrderID) AS TotalOrders
FROM ordersdetails od
JOIN products    p   ON od.ProductID = p.ProductID
JOIN categories  cat ON p.CategoryID = cat.CategoryID
GROUP BY cat.CategoryID, cat.CategoryName
ORDER BY TotalRevenue DESC;

-- 5. Orders per employee
SELECT 
    CONCAT(e.FirstName, ' ', e.LastName) AS EmployeeName,
    COUNT(o.OrderID) AS TotalOrders
FROM employees e
JOIN orders o ON e.EmployeeID = o.EmployeeID
GROUP BY e.EmployeeID, e.FirstName, e.LastName
ORDER BY TotalOrders DESC;

-- 6. Average product price per category
SELECT 
    cat.CategoryName,
    ROUND(AVG(p.Price), 2)  AS AvgPrice,
    MIN(p.Price)            AS MinPrice,
    MAX(p.Price)            AS MaxPrice
FROM products p
JOIN categories cat ON p.CategoryID = cat.CategoryID
GROUP BY cat.CategoryID, cat.CategoryName
ORDER BY AvgPrice DESC;

-- 7. Orders per shipper
SELECT 
    s.ShipperName,
    COUNT(o.OrderID) AS TotalOrders
FROM shippers s
JOIN orders o ON s.ShipperID = o.ShipperID
GROUP BY s.ShipperID, s.ShipperName
ORDER BY TotalOrders DESC;

-- 8. Customers who placed more than 5 orders (HAVING)
SELECT 
    c.CustomerName,
    COUNT(o.OrderID) AS TotalOrders
FROM customers c
JOIN orders o ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.CustomerName
HAVING TotalOrders > 5
ORDER BY TotalOrders DESC;

-- 9. Orders per month
SELECT 
    YEAR(OrderDate)  AS Year,
    MONTH(OrderDate) AS Month,
    COUNT(OrderID)   AS TotalOrders
FROM orders
GROUP BY YEAR(OrderDate), MONTH(OrderDate)
ORDER BY Year, Month;
