CREATE DATABASE sales_db;

USE sales_db;

describe sales_table;

SELECT * FROM sales_table
LIMIT 10;

-- BASIC OVERVIEW
-- TOTAL REVENUE
SELECT SUM(sales) AS Total_Revenue
FROM sales_table;
-
-- TOTAL QUANTITY SOLD
SELECT SUM(quantity_ordered) AS Total_Quantity_Sold
FROM sales_table;

-- TOTAL ORDERS
SELECT COUNT(DISTINCT `order_id`) AS Total_Orders
FROM sales_table;

-- = Average Ordered value
SELECT 
	SUM(sales) / COUNT(DISTINCT `order_id`) AS Average_Order_Values
FROM sales_table;

-- MONTHLY ANALYSIS
SELECT month, SUM(sales) AS Monthly_Sales
FROM sales_table
GROUP BY month
ORDER BY month;

-- FIND BEST MONTH
SELECT month, SUM(sales) AS Best_Month
FROM sales_table
GROUP BY month
ORDER BY Best_Month DESC
LIMIT 5;

-- FIND WORST MONTH
SELECT month, SUM(sales) AS Worst_Month
FROM sales_table
GROUP BY month
ORDER BY Worst_Month ASC
LIMIT 5;

-- HOURLY ANALYSIS
SELECT hour, SUM(sales) AS Hourly_Sales
FROM sales_table
GROUP BY hour
ORDER BY hour;

-- BEST HOUR
SELECT 
		hour, 
		SUM(sales) AS Best_Hour
FROM sales_table
GROUP BY hour
ORDER BY Best_Hour DESC
LIMIT 5;

-- WORST HOUR
SELECT 
		hour, 
		SUM(sales) AS Best_Hour
FROM sales_table
GROUP BY hour
ORDER BY Best_Hour ASC
LIMIT 5;

-- PRODUCT ANALYSIS
SELECT 
		product,
        SUM(quantity_ordered) AS Product_Analysis
FROM sales_table
GROUP BY product;

-- Most Ordered Quantity 
SELECT 
		product,
        SUM(quantity_ordered) AS Most_Ordered_Product
FROM sales_table
GROUP BY product
ORDER BY Most_Ordered_Product DESC
LIMIT 5;

-- Top Revenue Products
SELECT 
		product,
        SUM(sales) AS Most_Revenue_Products
FROM sales_table
GROUP BY product
ORDER BY Most_Revenue_Products DESC
LIMIT 5;

-- CITY ANALYSIS
SELECT 
		city,
        SUM(sales) AS Total_City_Revenue
FROM sales_table
GROUP BY city;

-- BEST PERFORMING CITY
SELECT 
		city,
        SUM(sales) AS Best_City_Revenue
FROM sales_table
GROUP BY city
ORDER BY Best_City_Revenue DESC
LIMIT 5;

-- LOWEST PERFORMING CITY
SELECT 
		city,
        SUM(sales) AS Lowest_City_Revenue
FROM sales_table
GROUP BY city
ORDER BY Lowest_City_Revenue ASC
LIMIT 2;





