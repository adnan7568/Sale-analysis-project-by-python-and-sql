create database Retail_db;
go

USE Retail_db ;
SELECT * FROM orders;

select Top 10 * from  orders;

select count(*) from orders;

SELECT COLUMN_NAME,DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME= 'orders';


-- top 5 products with highest sale (list x quantity)
SELECT [Product Id], 
       SUM([List Price] * Quantity) AS Total_Sales
FROM orders
GROUP BY [Product Id]
ORDER BY Total_Sales DESC
OFFSET 0 ROWS FETCH NEXT 5 ROWS ONLY;


-- top 5 products with lowest sale 
SELECT [Product Id], 
       SUM([List Price] * Quantity) AS Total_Sales
FROM orders
GROUP BY [Product Id]
ORDER BY Total_Sales ASC
OFFSET 0 ROWS FETCH NEXT 5 ROWS ONLY;

--. monthly revenue analysis
SELECT 
    FORMAT([Order Date], 'yyyy-MM') AS Month,
    SUM([List Price] * Quantity) AS Monthly_Revenue
FROM orders
GROUP BY FORMAT([Order Date], 'yyyy-MM')
ORDER BY Month;

--  Top 3 States with Highest Discount Given
SELECT TOP 3 [State], 
       AVG([Discount Percent]) AS Avg_Discount
FROM orders
GROUP BY [State]
ORDER BY Avg_Discount DESC;

--  top 3 states with lowest discount given

SELECT TOP 3 [State], 
       AVG([Discount Percent]) AS Avg_Discount
FROM orders
GROUP BY [State]
ORDER BY Avg_Discount ASC;


-----. sales segment-wise distribution
SELECT Segment, 
       COUNT(*) AS Total_Orders,
       SUM([List Price] * Quantity) AS Total_Sales
FROM orders
GROUP BY Segment
ORDER BY Total_Sales DESC;

-- category vs sub-Category sales comparison
SELECT Category, [Sub Category], 
       SUM([List Price] * Quantity) AS Total_Sales
FROM orders
GROUP BY Category, [Sub Category]
ORDER BY Category, Total_Sales DESC;

