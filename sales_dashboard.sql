SELECT * FROM sales_data;
SHOW tables;
SELECT Region, SUM(sales) as total_sales
FROM sales_data
GROUP BY region 
LIMIT 5;
SELECT region , SUM(profit) as total_profit 
FROM sales_data
group by region;
select monthname(order_date) as Month,
SUM(sales) as Total_sales
From sales_data
group by monthname(order_date);
select payment_mode,
count(*) as orders
from sales_data
group by payment_mode;
SELECT Product, SUM(Sales) AS Total_Sales
FROM sales_data
GROUP BY Product
ORDER BY Total_Sales DESC
LIMIT 5;
SELECT State, SUM(Profit) AS Total_Profit
FROM sales_data
GROUP BY State
ORDER BY Total_Profit DESC
LIMIT 5;
SELECT Category, AVG(Sales) AS Average_Sales
FROM sales_data
GROUP BY Category;
SELECT Region, COUNT(Order_ID) AS Total_Orders
FROM sales_data
GROUP BY Region;
