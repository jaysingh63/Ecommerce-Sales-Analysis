CREATE DATABASE EcommerceSales;
GO

USE EcommerceSales;
SELECT COUNT(*) AS TotalRows
FROM dbo.superstore;

SELECT TOP 5 *
FROM dbo.superstore;

-- Total Sales
SELECT SUM(Sales) AS TotalSales
FROM dbo.superstore;

-- Total Profit
SELECT SUM(Profit) AS TotalProfit
FROM dbo.superstore;

-- Total Orders
SELECT COUNT(DISTINCT Order_ID) AS TotalOrders
FROM dbo.superstore;

-- Total Customers
SELECT COUNT(DISTINCT Customer_ID) AS TotalCustomers
FROM dbo.superstore;

-- Sales by Category
SELECT Category,
       SUM(Sales) AS TotalSales
FROM dbo.superstore
GROUP BY Category
ORDER BY TotalSales DESC;

-- Sales by Region
SELECT Region,
       SUM(Sales) AS TotalSales
FROM dbo.superstore
GROUP BY Region
ORDER BY TotalSales DESC;

-- Sales by Segment
SELECT Segment,
       SUM(Sales) AS TotalSales
FROM dbo.superstore
GROUP BY Segment
ORDER BY TotalSales DESC;

-- Top 10 Products
SELECT TOP 10
       Product_Name,
       SUM(Sales) AS TotalSales
FROM dbo.superstore
GROUP BY Product_Name
ORDER BY TotalSales DESC;

-- Sales by State
SELECT State,
       SUM(Sales) AS TotalSales
FROM dbo.superstore
GROUP BY State
ORDER BY TotalSales DESC;

-- Sales by Year
SELECT YEAR(Order_Date) AS OrderYear,
       SUM(Sales) AS TotalSales
FROM dbo.superstore
GROUP BY YEAR(Order_Date)
ORDER BY OrderYear;