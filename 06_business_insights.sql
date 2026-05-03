-- ============================================================
-- FILE 06: BUSINESS INSIGHTS
-- Top customers, best products, revenue analysis
-- ============================================================

USE frostonline;

-- ─────────────────────────────────────────────────
-- INSIGHT 1: TOP 10 CUSTOMERS BY TOTAL REVENUE
-- ─────────────────────────────────────────────────
SELECT 
    c.CustomerName,
    c.Country,
    COUNT(DISTINCT o.OrderID)          AS TotalOrders,
    SUM(od.Quantity * p.Price)         AS TotalRevenue,
    ROUND(AVG(od.Quantity * p.Price), 2) AS AvgOrderValue
FROM customers c
JOIN orders       o   ON c.CustomerID  = o.CustomerID
JOIN ordersdetails od ON o.OrderID     = od.OrderID
JOIN products      p  ON od.ProductID  = p.ProductID
GROUP BY c.CustomerID, c.CustomerName, c.Country
ORDER BY TotalRevenue DESC
LIMIT 10;

-- ─────────────────────────────────────────────────
-- INSIGHT 2: TOP 10 BEST-SELLING PRODUCTS BY REVENUE
-- ─────────────────────────────────────────────────
SELECT 
    p.ProductName,
    cat.CategoryName,
    SUM(od.Quantity)               AS TotalUnitsSold,
    ROUND(SUM(od.Quantity * p.Price), 2) AS TotalRevenue
FROM ordersdetails od
JOIN products   p   ON od.ProductID  = p.ProductID
JOIN categories cat ON p.CategoryID  = cat.CategoryID
GROUP BY p.ProductID, p.ProductName, cat.CategoryName
ORDER BY TotalRevenue DESC
LIMIT 10;

-- ─────────────────────────────────────────────────
-- INSIGHT 3: TOP 10 BEST-SELLING PRODUCTS BY QUANTITY
-- ─────────────────────────────────────────────────
SELECT 
    p.ProductName,
    cat.CategoryName,
    SUM(od.Quantity) AS TotalUnitsSold
FROM ordersdetails od
JOIN products   p   ON od.ProductID = p.ProductID
JOIN categories cat ON p.CategoryID = cat.CategoryID
GROUP BY p.ProductID, p.ProductName, cat.CategoryName
ORDER BY TotalUnitsSold DESC
LIMIT 10;

-- ─────────────────────────────────────────────────
-- INSIGHT 4: REVENUE BY COUNTRY
-- ─────────────────────────────────────────────────
SELECT 
    c.Country,
    COUNT(DISTINCT c.CustomerID)         AS TotalCustomers,
    COUNT(DISTINCT o.OrderID)            AS TotalOrders,
    ROUND(SUM(od.Quantity * p.Price), 2) AS TotalRevenue
FROM customers c
JOIN orders        o  ON c.CustomerID = o.CustomerID
JOIN ordersdetails od ON o.OrderID    = od.OrderID
JOIN products      p  ON od.ProductID = p.ProductID
GROUP BY c.Country
ORDER BY TotalRevenue DESC;

-- ─────────────────────────────────────────────────
-- INSIGHT 5: EMPLOYEE SALES PERFORMANCE
-- ─────────────────────────────────────────────────
SELECT 
    CONCAT(e.FirstName, ' ', e.LastName) AS EmployeeName,
    COUNT(DISTINCT o.OrderID)            AS TotalOrders,
    ROUND(SUM(od.Quantity * p.Price), 2) AS TotalRevenue
FROM employees e
JOIN orders        o  ON e.EmployeeID = o.EmployeeID
JOIN ordersdetails od ON o.OrderID    = od.OrderID
JOIN products      p  ON od.ProductID = p.ProductID
GROUP BY e.EmployeeID, e.FirstName, e.LastName
ORDER BY TotalRevenue DESC;

-- ─────────────────────────────────────────────────
-- INSIGHT 6: REVENUE BY PRODUCT CATEGORY
-- ─────────────────────────────────────────────────
SELECT 
    cat.CategoryName,
    COUNT(DISTINCT p.ProductID)          AS TotalProducts,
    SUM(od.Quantity)                     AS TotalUnitsSold,
    ROUND(SUM(od.Quantity * p.Price), 2) AS TotalRevenue
FROM categories cat
JOIN products      p  ON cat.CategoryID = p.CategoryID
JOIN ordersdetails od ON p.ProductID    = od.ProductID
GROUP BY cat.CategoryID, cat.CategoryName
ORDER BY TotalRevenue DESC;

-- ─────────────────────────────────────────────────
-- INSIGHT 7: MOST USED SHIPPER
-- ─────────────────────────────────────────────────
SELECT 
    s.ShipperName,
    COUNT(o.OrderID)                       AS TotalOrders,
    ROUND(COUNT(o.OrderID)*100.0 / 
        (SELECT COUNT(*) FROM orders), 1)  AS UsagePercent
FROM shippers s
JOIN orders o ON s.ShipperID = o.ShipperID
GROUP BY s.ShipperID, s.ShipperName
ORDER BY TotalOrders DESC;

-- ─────────────────────────────────────────────────
-- INSIGHT 8: AVERAGE ORDER VALUE PER CUSTOMER
-- ─────────────────────────────────────────────────
SELECT 
    c.CustomerName,
    COUNT(DISTINCT o.OrderID)                AS TotalOrders,
    ROUND(SUM(od.Quantity * p.Price), 2)     AS TotalRevenue,
    ROUND(SUM(od.Quantity * p.Price) / 
          COUNT(DISTINCT o.OrderID), 2)      AS AvgOrderValue
FROM customers c
JOIN orders        o  ON c.CustomerID = o.CustomerID
JOIN ordersdetails od ON o.OrderID    = od.OrderID
JOIN products      p  ON od.ProductID = p.ProductID
GROUP BY c.CustomerID, c.CustomerName
ORDER BY AvgOrderValue DESC
LIMIT 10;
