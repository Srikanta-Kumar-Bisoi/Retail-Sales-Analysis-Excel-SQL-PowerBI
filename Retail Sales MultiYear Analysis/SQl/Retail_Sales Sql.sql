
--  Query 1: Total Orders
SELECT COUNT(*) AS Total_Orders
FROM retail_sales;

-- Query 2: Total Customers 
SELECT COUNT(DISTINCT CustomerID) AS Total_Customers
FROM retail_sales;

-- Query 3: Total Product
  SELECT COUNT(DISTINCT ProductID) AS Total_Products
FROM retail_sales;

--  Query 4: Total Revenue
SELECT
    SUM(Quantity * UnitPrice * (1 - DiscountPct)) AS Total_Revenue
FROM retail_sales
WHERE ReturnFlag = 0;

--  Query 5: Total Profit 

SELECT
    SUM(Quantity * (UnitPrice * (1 - DiscountPct) - CostPrice)) AS Total_Profit
FROM retail_sales
WHERE ReturnFlag = 0;

--  Query 6: Category Wise Revenue
SELECT
    Category,
    SUM(Quantity * UnitPrice * (1 - DiscountPct)) AS Total_Revenue
FROM retail_sales
GROUP BY Category;

-- Query 7: Region Wise Revenue
SELECT
    Region,
    SUM(Quantity * UnitPrice) AS Total_Revenue
FROM retail_sales
GROUP BY Region
ORDER BY Total_Revenue DESC;

-- Query 8 – Payment Mode Wise Revenue
SELECT
    PaymentMode,
    SUM(Quantity * UnitPrice) AS Total_Revenue
FROM retail_sales
GROUP BY PaymentMode
ORDER BY Total_Revenue DESC;

-- Query 9 – Brand Wise Sales 
SELECT
    Brand,
    SUM(Quantity) AS Total_Quantity
FROM retail_sales
GROUP BY Brand
ORDER BY Total_Quantity DESC;

--  Query 10 – Store Wise Revenue
SELECT
    StoreName,
    SUM(Quantity * UnitPrice) AS Total_Revenue
FROM retail_sales
GROUP BY StoreName
ORDER BY Total_Revenue DESC;

-- Query 11 – Customer Wise Orders 
SELECT
    CustomerID,
    COUNT(DISTINCT OrderID) AS Total_Orders
FROM retail_sales
GROUP BY CustomerID
ORDER BY Total_Orders DESC
LIMIT 10;


-- Query 12 – Category Having 
SELECT
    Category,
    SUM(Quantity) AS Total_Quantity
FROM retail_sales
GROUP BY Category
HAVING Total_Quantity > 500
ORDER BY Total_Quantity DESC;

-- Query 13 – Return Analysis
SELECT
    ReturnFlag,
    COUNT(*) AS Total_Records
FROM retail_sales
GROUP BY ReturnFlag; 

-- Query 14 – Monthly Revenue
 SELECT
    MONTH(OrderDate) AS Month_No,
    SUM(Quantity * UnitPrice * (1 - DiscountPct)) AS Revenue
FROM retail_sales
GROUP BY MONTH(OrderDate)
ORDER BY Month_No;

-- Query 15 – Top 10 Customers
SELECT
    MONTH(OrderDate) AS Month_No,
    SUM(Quantity * UnitPrice * (1 - DiscountPct)) AS Revenue
FROM retail_sales
GROUP BY MONTH(OrderDate)
ORDER BY Month_No; 

