-- ============================================================
-- FILE 07: ADVANCED ANALYSIS
-- Month-on-Month Growth, CTEs, Window Functions
-- ============================================================

USE frostonline;

-- ─────────────────────────────────────────────────
-- ANALYSIS 1: MONTHLY ORDER TRENDS
-- ─────────────────────────────────────────────────
SELECT 
    YEAR(OrderDate)                     AS Year,
    MONTH(OrderDate)                    AS Month,
    DATE_FORMAT(OrderDate, '%b %Y')     AS MonthName,
    COUNT(OrderID)                      AS TotalOrders
FROM orders
GROUP BY YEAR(OrderDate), MONTH(OrderDate), DATE_FORMAT(OrderDate, '%b %Y')
ORDER BY Year, Month;

-- ─────────────────────────────────────────────────
-- ANALYSIS 2: MONTH-ON-MONTH REVENUE GROWTH (CTE)
-- ─────────────────────────────────────────────────
WITH MonthlyRevenue AS (
    SELECT 
        YEAR(o.OrderDate)                     AS Year,
        MONTH(o.OrderDate)                    AS Month,
        DATE_FORMAT(o.OrderDate, '%b %Y')     AS MonthName,
        ROUND(SUM(od.Quantity * p.Price), 2)  AS Revenue
    FROM orders o
    JOIN ordersdetails od ON o.OrderID    = od.OrderID
    JOIN products      p  ON od.ProductID = p.ProductID
    GROUP BY YEAR(o.OrderDate), MONTH(o.OrderDate), DATE_FORMAT(o.OrderDate, '%b %Y')
)
SELECT 
    MonthName,
    Revenue,
    LAG(Revenue) OVER (ORDER BY Year, Month)  AS PrevMonthRevenue,
    ROUND(
        (Revenue - LAG(Revenue) OVER (ORDER BY Year, Month)) 
        / LAG(Revenue) OVER (ORDER BY Year, Month) * 100
    , 1) AS GrowthPercent
FROM MonthlyRevenue
ORDER BY Year, Month;

-- ─────────────────────────────────────────────────
-- ANALYSIS 3: RUNNING TOTAL OF REVENUE (WINDOW FUNCTION)
-- ─────────────────────────────────────────────────
WITH MonthlyRev AS (
    SELECT 
        DATE_FORMAT(o.OrderDate, '%Y-%m') AS YearMonth,
        ROUND(SUM(od.Quantity * p.Price), 2) AS MonthlyRevenue
    FROM orders o
    JOIN ordersdetails od ON o.OrderID    = od.OrderID
    JOIN products      p  ON od.ProductID = p.ProductID
    GROUP BY DATE_FORMAT(o.OrderDate, '%Y-%m')
)
SELECT 
    YearMonth,
    MonthlyRevenue,
    SUM(MonthlyRevenue) OVER (ORDER BY YearMonth) AS RunningTotal
FROM MonthlyRev
ORDER BY YearMonth;

-- ─────────────────────────────────────────────────
-- ANALYSIS 4: CUSTOMER RANK BY REVENUE (WINDOW FUNCTION)
-- ─────────────────────────────────────────────────
SELECT 
    CustomerName,
    Country,
    TotalRevenue,
    RANK() OVER (ORDER BY TotalRevenue DESC)           AS RevenueRank,
    RANK() OVER (PARTITION BY Country ORDER BY TotalRevenue DESC) AS RankWithinCountry
FROM (
    SELECT 
        c.CustomerName,
        c.Country,
        ROUND(SUM(od.Quantity * p.Price), 2) AS TotalRevenue
    FROM customers c
    JOIN orders        o  ON c.CustomerID = o.CustomerID
    JOIN ordersdetails od ON o.OrderID    = od.OrderID
    JOIN products      p  ON od.ProductID = p.ProductID
    GROUP BY c.CustomerID, c.CustomerName, c.Country
) AS CustomerRevenue
ORDER BY RevenueRank;

-- ─────────────────────────────────────────────────
-- ANALYSIS 5: PRODUCT REVENUE RANK WITHIN CATEGORY
-- ─────────────────────────────────────────────────
SELECT 
    CategoryName,
    ProductName,
    TotalRevenue,
    RANK() OVER (PARTITION BY CategoryName ORDER BY TotalRevenue DESC) AS RankInCategory
FROM (
    SELECT 
        cat.CategoryName,
        p.ProductName,
        ROUND(SUM(od.Quantity * p.Price), 2) AS TotalRevenue
    FROM ordersdetails od
    JOIN products   p   ON od.ProductID = p.ProductID
    JOIN categories cat ON p.CategoryID = cat.CategoryID
    GROUP BY cat.CategoryID, cat.CategoryName, p.ProductID, p.ProductName
) AS ProductRev
ORDER BY CategoryName, RankInCategory;

-- ─────────────────────────────────────────────────
-- ANALYSIS 6: QUARTERLY REVENUE SUMMARY
-- ─────────────────────────────────────────────────
SELECT 
    YEAR(o.OrderDate)                        AS Year,
    QUARTER(o.OrderDate)                     AS Quarter,
    COUNT(DISTINCT o.OrderID)                AS TotalOrders,
    ROUND(SUM(od.Quantity * p.Price), 2)     AS QuarterlyRevenue
FROM orders o
JOIN ordersdetails od ON o.OrderID    = od.OrderID
JOIN products      p  ON od.ProductID = p.ProductID
GROUP BY YEAR(o.OrderDate), QUARTER(o.OrderDate)
ORDER BY Year, Quarter;
