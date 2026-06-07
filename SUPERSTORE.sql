-- ========================================================
-- PROJECT: Superstore Business Performance Analysis
-- AUTHOR: Manas Bhardwaj
-- DATABASE: MySQL / Compatible SQL Dialects
-- ========================================================

-- 1. Database Initialization & Setup
CREATE DATABASE IF NOT EXISTS orders;
USE orders;

-- SECTION 1: Data Integrity & Quality Checks --

-- Check for missing values in critical transactional columns
SELECT COUNT(*) AS missing_records
FROM orders
WHERE `sales` IS NULL OR `order id` IS NULL;

-- Verify total row count vs. unique records to check for duplicates
SELECT 
    COUNT(*) AS total_rows, 
    COUNT(DISTINCT `row id`) AS unique_rows
FROM orders;

-- SECTION 2: High-Level Financial Metrics --

-- Calculate total revenue and overall profitability
SELECT 
    SUM(sales) AS total_revenue,
    SUM(profit) AS total_profit
FROM orders;

-- Profitability broken down by broad product category
SELECT 
    `category`,
    SUM(`profit`) AS total_profit
FROM orders
GROUP BY `category`
ORDER BY total_profit DESC;

-- Identify performance and efficiency margins per sub-category
SELECT 
    `sub-category`,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    ROUND((SUM(profit) / SUM(sales)) * 100, 2) AS profit_margin_percent
FROM orders
GROUP BY `sub-category`
ORDER BY profit_margin_percent DESC;

-- SECTION 3: Customer & Operational Insights --

-- Top 5 highest-spending customers
SELECT 
    `customer name`,
    SUM(sales) AS total_spent
FROM orders
GROUP BY `customer name`
ORDER BY total_spent DESC
LIMIT 5;

-- Analyze volume distribution across different customer market segments
SELECT 
    `segment`,
    COUNT(*) AS total_orders
FROM orders
GROUP BY `segment`
ORDER BY total_orders DESC;

-- Distribution of orders across different shipping methods
SELECT 
    `ship mode`,
    COUNT(*) AS total_orders
FROM orders
GROUP BY `ship mode`
ORDER BY total_orders DESC;

-- Calculate average operational fulfillment time (order to shipping)
SELECT 
    ROUND(AVG(DATEDIFF(
        STR_TO_DATE(`ship date`, '%m/%d/%Y'), 
        STR_TO_DATE(`order date`, '%m/%d/%Y')
    )), 1) AS avg_shipping_days 
FROM orders;



-- SECTION 4: Regional & Geographic Analysis --

-- Total profit breakdown by region
SELECT 
    `region`,
    SUM(profit) AS total_profit
FROM orders
GROUP BY `region`
ORDER BY total_profit DESC;

-- Average discount percentage given per state
SELECT 
    `state`,
    ROUND(AVG(discount), 4) AS average_discount
FROM orders
GROUP BY `state`
ORDER BY average_discount DESC;

-- Deep-dive into itemized performance for a key city (Los Angeles)
SELECT 
    `product name`,
    `category`,
    `sales`,
    `profit`
FROM orders
WHERE LOWER(city) = 'los angeles'
ORDER BY `sales` DESC;

-- SECTION 5: Profit Loss & Risk Analysis --

-- Track volume of unprofitable transactions by region
SELECT 
    `region`, 
    COUNT(*) AS total_unprofitable_orders
FROM orders
WHERE `profit` < 0
GROUP BY `region`
ORDER BY total_unprofitable_orders DESC;

-- Audit specific items generating a financial loss
SELECT
    `product name`,
    `category`,
    `sub-category`,
    `profit`
FROM orders
WHERE `profit` < 0
ORDER BY `profit` ASC;

-- Identify the transaction with the highest revenue yield
SELECT 
    `product name`, 
    `sales` AS highest_transaction_value
FROM orders
ORDER BY highest_transaction_value DESC
limit 1;

-- SECTION 6: Time-Series Trend Analysis -- 

-- Year-over-year macro order volume trends
SELECT
    YEAR(STR_TO_DATE(`order date`, '%m/%d/%Y')) AS order_year,
    COUNT(`order id`) AS total_orders
FROM orders
GROUP BY order_year
ORDER BY order_year ASC;

-- Seasonality analysis: total sales distribution across months
SELECT
    MONTH(STR_TO_DATE(`order date`, '%m/%d/%Y')) AS order_month,
    SUM(`sales`) AS total_sales
FROM orders
GROUP BY order_month
ORDER BY total_sales DESC;