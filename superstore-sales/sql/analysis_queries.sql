-- ============================================
-- SUPERSTORE SALES ANALYSIS
-- Author: Jennifer
-- Date: November 30, 2025
-- Database: PostgreSQL 15
-- ============================================

-- QUERY 1: Overall Sales Summary
-- Purpose: Get total sales, profit, and order count
SELECT 
    COUNT(DISTINCT order_id) as total_orders,
    ROUND(SUM(sales)::numeric, 2) as total_sales,
    ROUND(SUM(profit)::numeric, 2) as total_profit,
    ROUND((SUM(profit) / SUM(sales) * 100)::numeric, 2) as profit_margin_pct
FROM superstore;


-- QUERY 2: Sales Performance by Category
-- Purpose: Identify best-performing product categories
SELECT 
    category,
    COUNT(DISTINCT order_id) as orders,
    ROUND(SUM(sales)::numeric, 2) as total_sales,
    ROUND(SUM(profit)::numeric, 2) as total_profit,
    ROUND(AVG(sales)::numeric, 2) as avg_order_value
FROM superstore
GROUP BY category
ORDER BY total_sales DESC;


-- QUERY 3: Regional Performance Analysis
-- Purpose: Compare sales across different regions
SELECT 
    region,
    COUNT(DISTINCT customer_id) as unique_customers,
    ROUND(SUM(sales)::numeric, 2) as total_sales,
    ROUND(SUM(profit)::numeric, 2) as total_profit,
    ROUND((SUM(profit) / SUM(sales) * 100)::numeric, 2) as profit_margin_pct
FROM superstore
GROUP BY region
ORDER BY total_sales DESC;


-- QUERY 4: Top 10 Most Profitable Products
-- Purpose: Identify star products
SELECT 
    product_name,
    category,
    sub_category,
    COUNT(*) as times_ordered,
    ROUND(SUM(sales)::numeric, 2) as total_sales,
    ROUND(SUM(profit)::numeric, 2) as total_profit
FROM superstore
GROUP BY product_name, category, sub_category
ORDER BY total_profit DESC
LIMIT 10;


-- QUERY 5: Monthly Sales Trend
-- Purpose: Identify seasonality and growth patterns
SELECT 
    TO_CHAR(order_date, 'YYYY-MM') as month,
    COUNT(DISTINCT order_id) as orders,
    ROUND(SUM(sales)::numeric, 2) as total_sales,
    ROUND(SUM(profit)::numeric, 2) as total_profit
FROM superstore
GROUP BY TO_CHAR(order_date, 'YYYY-MM')
ORDER BY month;


-- QUERY 6: Customer Segment Analysis
-- Purpose: Understand different customer segments
SELECT 
    segment,
    COUNT(DISTINCT customer_id) as customer_count,
    ROUND(SUM(sales)::numeric, 2) as total_sales,
    ROUND(AVG(sales)::numeric, 2) as avg_transaction_value,
    ROUND(SUM(profit)::numeric, 2) as total_profit
FROM superstore
GROUP BY segment
ORDER BY total_sales DESC;


-- QUERY 7: Discount Impact Analysis
-- Purpose: Analyze relationship between discounts and profitability
SELECT 
    CASE 
        WHEN discount = 0 THEN 'No Discount'
        WHEN discount <= 0.1 THEN 'Low (1-10%)'
        WHEN discount <= 0.2 THEN 'Medium (11-20%)'
        ELSE 'High (>20%)'
    END as discount_tier,
    COUNT(*) as order_count,
    ROUND(AVG(discount)::numeric, 3) as avg_discount,
    ROUND(SUM(sales)::numeric, 2) as total_sales,
    ROUND(SUM(profit)::numeric, 2) as total_profit,
    ROUND((SUM(profit) / SUM(sales) * 100)::numeric, 2) as profit_margin_pct
FROM superstore
GROUP BY discount_tier
ORDER BY avg_discount;


-- QUERY 8: Top Customers by Revenue
-- Purpose: Identify most valuable customers
SELECT 
    customer_name,
    segment,
    COUNT(DISTINCT order_id) as total_orders,
    ROUND(SUM(sales)::numeric, 2) as total_sales,
    ROUND(SUM(profit)::numeric, 2) as total_profit
FROM superstore
GROUP BY customer_name, segment
ORDER BY total_sales DESC
LIMIT 10;


-- BONUS QUERY: Window Function - Running Total of Sales by Date
-- Purpose: Show cumulative sales over time (first 30 days as sample)
SELECT 
    order_date,
    ROUND(SUM(sales)::numeric, 2) as daily_sales,
    ROUND(SUM(SUM(sales)) OVER (ORDER BY order_date)::numeric, 2) as running_total
FROM superstore
GROUP BY order_date
ORDER BY order_date
LIMIT 30;

