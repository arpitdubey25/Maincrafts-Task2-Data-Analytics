-- ============================================================
-- Data Analytics & Business Intelligence - Task 2
-- SQL Queries File
-- Prepared by: Arpit Kumar Dubey
-- Organization: Maincrafts Technology
-- Date: 27 June 2026
-- Tool: SQLite Online (https://sqliteonline.com/)
-- ============================================================


-- ============================================================
-- STEP 1: CREATE TABLES
-- ============================================================

CREATE TABLE Customers (
  Customer_ID   TEXT PRIMARY KEY,
  Customer_Name TEXT,
  Region        TEXT,
  Segment       TEXT
);

CREATE TABLE Orders (
  Order_ID         TEXT,
  Order_Date       TEXT,
  Customer_ID      TEXT,
  Product_Category TEXT,
  Sales            REAL,
  Quantity         INTEGER,
  Profit           REAL,
  Discount         REAL
);


-- ============================================================
-- STEP 2: INSERT DATA - CUSTOMERS
-- ============================================================

INSERT INTO Customers VALUES
('C001','Alice Johnson','East','Consumer'),
('C002','Bob Smith','West','Corporate'),
('C003','Carol White','North','Consumer'),
('C004','David Lee','South','Home Office'),
('C005','Eva Brown','East','Corporate'),
('C006','Frank Miller','West','Consumer'),
('C007','Grace Wilson','North','Corporate'),
('C008','Henry Davis','South','Consumer'),
('C009','Iris Taylor','East','Home Office'),
('C010','Jack Anderson','West','Consumer');


-- ============================================================
-- STEP 3: INSERT DATA - ORDERS
-- ============================================================

INSERT INTO Orders VALUES
('O001','2024-01-15','C001','Furniture',1200.00,3,180.00,0.10),
('O002','2024-01-22','C002','Technology',3500.00,2,700.00,0.05),
('O003','2024-02-05','C003','Office Supplies',450.00,10,90.00,0.20),
('O004','2024-02-18','C001','Technology',2200.00,1,440.00,0.00),
('O005','2024-03-10','C004','Furniture',950.00,2,95.00,0.15),
('O006','2024-03-25','C005','Office Supplies',320.00,8,64.00,0.10),
('O007','2024-04-08','C002','Technology',4100.00,3,820.00,0.05),
('O008','2024-04-20','C006','Furniture',780.00,2,78.00,0.20),
('O009','2024-05-12','C007','Office Supplies',560.00,12,112.00,0.00),
('O010','2024-05-28','C003','Technology',1800.00,1,360.00,0.10),
('O011','2024-06-15','C008','Furniture',1100.00,3,110.00,0.15),
('O012','2024-06-22','C009','Technology',2900.00,2,580.00,0.05),
('O013','2024-07-10','C010','Office Supplies',680.00,15,136.00,0.10),
('O014','2024-07-25','C004','Technology',3200.00,2,640.00,0.00),
('O015','2024-08-08','C005','Furniture',1500.00,4,225.00,0.10),
('O016','2024-08-20','C001','Office Supplies',290.00,6,58.00,0.20),
('O017','2024-09-05','C006','Technology',2600.00,1,520.00,0.05),
('O018','2024-09-18','C007','Furniture',870.00,2,87.00,0.15),
('O019','2024-10-10','C008','Office Supplies',410.00,9,82.00,0.10),
('O020','2024-10-25','C009','Technology',3800.00,3,760.00,0.00),
('O021','2024-11-12','C010','Furniture',1300.00,3,195.00,0.10),
('O022','2024-11-28','C002','Office Supplies',520.00,11,104.00,0.05),
('O023','2024-12-10','C003','Technology',4500.00,2,900.00,0.00),
('O024','2024-12-20','C004','Furniture',680.00,2,68.00,0.20),
('O025','2024-12-28','C005','Technology',2100.00,1,420.00,0.10);


-- ============================================================
-- STEP 4: INNER JOIN - Combine Orders & Customers
-- ============================================================

SELECT
    o.Order_ID,
    o.Order_Date,
    c.Customer_Name,
    c.Region,
    c.Segment,
    o.Product_Category,
    o.Sales,
    o.Profit
FROM Orders o
INNER JOIN Customers c
ON o.Customer_ID = c.Customer_ID;


-- ============================================================
-- STEP 5: KPI QUERIES
-- ============================================================

-- KPI 1: Total Sales by Region
SELECT
    c.Region,
    ROUND(SUM(o.Sales), 2) AS Total_Sales
FROM Orders o
JOIN Customers c ON o.Customer_ID = c.Customer_ID
GROUP BY c.Region
ORDER BY Total_Sales DESC;


-- KPI 2: Profit Margin by Category
SELECT
    Product_Category,
    ROUND(SUM(Profit)/SUM(Sales) * 100, 2) AS Profit_Margin_Percent
FROM Orders
GROUP BY Product_Category
ORDER BY Profit_Margin_Percent DESC;


-- KPI 3: Monthly Sales Trend
SELECT
    SUBSTR(Order_Date, 6, 2) AS Month,
    ROUND(SUM(Sales), 2)     AS Monthly_Sales
FROM Orders
GROUP BY Month
ORDER BY Month;


-- KPI 4: Top 5 Customers by Revenue
SELECT
    c.Customer_Name,
    ROUND(SUM(o.Sales), 2) AS Total_Revenue
FROM Orders o
JOIN Customers c ON o.Customer_ID = c.Customer_ID
GROUP BY c.Customer_Name
ORDER BY Total_Revenue DESC
LIMIT 5;


-- KPI 5: Average Order Value by Segment
SELECT
    c.Segment,
    ROUND(AVG(o.Sales), 2) AS Avg_Order_Value,
    COUNT(o.Order_ID)      AS Total_Orders
FROM Orders o
JOIN Customers c ON o.Customer_ID = c.Customer_ID
GROUP BY c.Segment
ORDER BY Avg_Order_Value DESC;


-- KPI 6: Discount Impact on Profit
SELECT
    CASE
        WHEN Discount = 0    THEN 'No Discount'
        WHEN Discount <= 0.10 THEN 'Low Discount'
        ELSE                      'High Discount'
    END AS Discount_Level,
    ROUND(AVG(Profit), 2) AS Avg_Profit,
    COUNT(*)              AS Order_Count
FROM Orders
GROUP BY Discount_Level;


-- KPI 7: Overall Business Summary
SELECT
    ROUND(SUM(Sales), 2)                   AS Total_Sales,
    ROUND(SUM(Profit), 2)                  AS Total_Profit,
    ROUND(SUM(Profit)/SUM(Sales)*100, 2)   AS Overall_Profit_Margin,
    COUNT(DISTINCT Customer_ID)            AS Total_Customers,
    COUNT(Order_ID)                        AS Total_Orders,
    ROUND(AVG(Sales), 2)                   AS Avg_Order_Value
FROM Orders;

-- ============================================================
-- END OF FILE
-- Maincrafts Technology | Task 2 | Arpit Kumar Dubey
-- ============================================================
