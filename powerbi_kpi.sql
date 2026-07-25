CREATE DATABASE superstore_db;
USE superstore_db;

SELECT ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore;
SELECT ROUND(SUM(Profit),2) AS Total_Profit
FROM superstore;
SELECT Region,
ROUND(SUM(Sales),2) AS Sales
FROM superstore
GROUP BY Region
ORDER BY Sales DESC;
SELECT Region,
ROUND(SUM(Profit),2) AS Profit
FROM superstore
GROUP BY Region
ORDER BY Profit DESC;
SELECT Category,
ROUND(SUM(Sales),2) AS Sales
FROM superstore
GROUP BY Category;
SELECT YEAR(Order_Date) AS Year,
MONTH(Order_Date) AS Month,
ROUND(SUM(Sales),2) AS Sales
FROM superstore
GROUP BY YEAR(Order_Date), MONTH(Order_Date)
ORDER BY Year, Month;
SELECT Order_ID,
Customer_Name,
Sales,
Profit
FROM superstore
ORDER BY Profit DESC
LIMIT 10;