CREATE DATABASE retail_sales;
USE retail_sales;

-- 1. Category Performance Analysis
SELECT 
    category,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM retail
GROUP BY category;

-- 2. Regional Profitability Analysis
SELECT 
    region,
    SUM(profit) AS total_profit
FROM retail
GROUP BY region
ORDER BY total_profit DESC;

-- 3. Discount Impact on Profit
SELECT 
    discount,
    AVG(profit) AS avg_profit
FROM retail
GROUP BY discount
ORDER BY discount;

-- 4. Loss-Making Products
SELECT 
    product_name,
    SUM(profit) AS total_profit
FROM retail
GROUP BY product_name
ORDER BY total_profit ASC
LIMIT 5;

-- 5. Top 5 Products by Sales
SELECT 
    product_name,
    SUM(sales) AS total_sales
FROM retail
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 5;

-- 6. Monthly Sales Trend
SELECT 
    MONTH(order_date) AS sales_month,
    SUM(sales) AS total_sales
FROM retail
GROUP BY sales_month
ORDER BY sales_month;