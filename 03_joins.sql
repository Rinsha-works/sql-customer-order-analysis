-- ============================================================
-- FILE 03: JOIN QUERIES
-- INNER JOIN, LEFT JOIN across multiple tables
-- ============================================================

USE frostonline;

-- 1. Orders with customer names
SELECT 
    o.OrderID,
    c.CustomerName,
    o.OrderDate
FROM orders o
INNER JOIN customers c ON o.CustomerID = c.CustomerID
ORDER BY o.OrderDate;

-- 2. Order details with product names
SELECT 
    od.OrderDetailID,
    od.OrderID,
    p.ProductName,
    od.Quantity,
    p.Price,
    (od.Quantity * p.Price) AS LineTotal
FROM ordersdetails od
INNER JOIN products p ON od.ProductID = p.ProductID
ORDER BY od.OrderID;

-- 3. Orders with customer + employee who handled it
SELECT 
    o.OrderID,
    c.CustomerName,
    CONCAT(e.FirstName, ' ', e.LastName) AS EmployeeName,
    o.OrderDate
FROM orders o
INNER JOIN customers c  ON o.CustomerID = c.CustomerID
INNER JOIN employees e  ON o.EmployeeID = e.EmployeeID
ORDER BY o.OrderDate;

-- 4. Orders with shipper name
SELECT 
    o.OrderID,
    c.CustomerName,
    s.ShipperName,
    o.OrderDate
FROM orders o
INNER JOIN customers c ON o.CustomerID = c.CustomerID
INNER JOIN shippers  s ON o.ShipperID  = s.ShipperID
ORDER BY o.OrderDate;

-- 5. Products with their category name and supplier name
SELECT 
    p.ProductName,
    cat.CategoryName,
    sup.SuppliersName,
    p.Price
FROM products p
INNER JOIN categories cat ON p.CategoryID  = cat.CategoryID
INNER JOIN suppliers  sup ON p.SuppliersID = sup.SupplierID
ORDER BY cat.CategoryName, p.ProductName;

-- 6. Full order breakdown (all tables joined)
SELECT 
    o.OrderID,
    c.CustomerName,
    c.Country,
    CONCAT(e.FirstName,' ',e.LastName) AS Employee,
    s.ShipperName,
    p.ProductName,
    cat.CategoryName,
    od.Quantity,
    p.Price,
    (od.Quantity * p.Price) AS LineTotal,
    o.OrderDate
FROM orders o
JOIN customers   c   ON o.CustomerID  = c.CustomerID
JOIN employees   e   ON o.EmployeeID  = e.EmployeeID
JOIN shippers    s   ON o.ShipperID   = s.ShipperID
JOIN ordersdetails od ON o.OrderID    = od.OrderID
JOIN products    p   ON od.ProductID  = p.ProductID
JOIN categories  cat ON p.CategoryID  = cat.CategoryID
ORDER BY o.OrderDate;

-- 7. Customers with NO orders (LEFT JOIN)
SELECT c.CustomerID, c.CustomerName, c.Country
FROM customers c
LEFT JOIN orders o ON c.CustomerID = o.CustomerID
WHERE o.OrderID IS NULL;
