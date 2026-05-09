CREATE DATABASE Ecommerce_db;
USE Ecommerce_db;
CREATE TABLE Ecommerce_data(
order_date DATE,
product_name VARCHAR(10),
category VARCHAR(20),
region VARCHAR(10),
quantity INT,
sales DECIMAL(10,2),
profit DECIMAL(10,2)ecommerce_data
);
SELECT * FROM ecommerce_data;

---- Total sales -----

SELECT 
SUM(sales) AS total_sales
FROM ecommerce_data;

---- Total profit -----

SELECT
SUM(profit) AS Total_profit
FROM ecommerce_data;

---- Region wise sales ----

SELECT region,
ROUND(SUM(sales), 2) AS total_sales
FROM ecommerce_data
GROUP BY region
ORDER BY total_sales DESC;

---- category wise profit ----

SELECT category,
ROUND(SUM(profit), 2) AS total_profit
FROM ecommerce_data
GROUP BY category
ORDER BY total_profit DESC;

---- total quantity sold by category ----

SELECT category,
SUM(quantity) AS total_quantity
FROM ecommerce_data
GROUP BY category
ORDER BY total_quantity DESC;

--- total quantity sold by region ----

SELECT region,
SUM(quantity) AS total_quantity
FROM ecommerce_data
GROUP BY region
ORDER BY total_quantity DESC;

--- most selling product ----

SELECT product_name,
SUM(quantity) AS total_quantity
FROM ecommerce_data
GROUP BY product_name
ORDER BY total_quantity DESC
LIMIT 5;

---- least selling product ---

SELECT product_name,
SUM(quantity) AS total_quantity
FROM ecommerce_data
GROUP BY product_name
ORDER BY total_quantity ASC
LIMIT 5;

--- monthly profit analysis ---

SELECT 
    MONTH(order_date) AS month_number,
    MONTHNAME(order_date) AS month_name,
    ROUND(SUM(profit),2) AS monthly_profit
FROM ecommerce_data
GROUP BY month_number, month_name
ORDER BY month_number
LIMIT 5;

---- yearly profit percentage ----

SELECT 
    YEAR(order_date) AS year_number,
    ROUND(SUM(profit)*100.0/(SELECT SUM(profit) FROM ecommerce_date)
    ,2) AS yearly_profitpercentage
FROM ecommerce_data
GROUP BY year_number
ORDER BY yearly_profitpercentage DESC;

---- Total percentage distribution by region ---

SELECT region,
SUM(sales) AS total_sales,
ROUND((SUM(sales)*100.0)/
(SELECT SUM(sales) FROM ecommerce_date),
2) AS sales_percentage
FROM ecommerce_data
GROUP BY region;

--- total category percentage of profit ---

SELECT category,
SUM(profit) AS total_profit,
ROUND((SUM(profit)*100.0)/
(SELECT SUM(profit) FROM ecommerce_data),
2) AS profit_percentage
FROM ecommerce_data
GROUP BY category;




















