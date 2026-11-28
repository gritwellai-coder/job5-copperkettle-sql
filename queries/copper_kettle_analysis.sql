-- Copper Kettle Tea Co. - Sales questions (Jan-Jun 2026)
-- Database: data/copper_kettle.db (SQLite)
-- Prepared by: Mustafa Monwar

-- Q1. How many orders, and how many were refunded?
SELECT COUNT(*) AS total_orders
FROM orders;

SELECT COUNT(*) AS refunded_orders
FROM orders
WHERE status = 'Refunded';

-- Q2. Total revenue (completed orders only)
SELECT ROUND(SUM(order_total), 2) AS total_revenue
FROM orders
WHERE status = 'Completed';

-- Q3. Revenue by category (completed orders only), highest first
SELECT category, ROUND(SUM(order_total), 2) AS revenue
FROM orders
WHERE status = 'Completed'
GROUP BY category
ORDER BY revenue DESC;

-- Q4.  Top 5 products by revenue (completed orders only)
SELECT product_name, ROUND(SUM(order_total), 2) AS revenue
FROM orders
WHERE status = 'Completed'
GROUP BY product_name
ORDER BY revenue DESC
LIMIT 5;

-- Q5. Revenue and average order value by channel (completed orders only)
SELECT channel,
	COUNT(*) AS orders,
	ROUND(SUM(order_total), 2) AS revenue,
	ROUND(AVG(order_total), 2) AS avg_order_value
FROM orders
WHERE status = 'Completed'
GROUP BY channel
ORDER BY revenue DESC;

-- Q6. Orders and revenue by month (completed orders only)
SELECT
	SUBSTR(order_date, 1, 7) AS month,
	COUNT(*) AS orders,
	ROUND(SUM(order_total), 2) AS revenue,
	ROUND(AVG(order_total), 2) AS avg_order_value
FROM orders
WHERE status = 'Completed'
GROUP BY month
ORDER BY month;

-- Q7. Orders of £50 or more (for thank-you notes), largest first
SELECT order_id, order_date, customer_id, customer_city, product_name, order_total
FROM orders
WHERE order_total >= 50 AND status = 'Completed'
ORDER BY order_total DESC;

-- Q7. check: how many different customers placed these orders?
SELECT COUNT(DISTINCT customer_id) AS customers
FROM orders
WHERE order_total >= 50 AND status = 'Completed';

-- Q8. Orders and revenue by city (completed orders only), most orders first 
SELECT
	customer_city,
	COUNT(*) AS orders,
	ROUND(SUM(order_total), 2) AS revenue,
	ROUND(AVG(order_total), 2) AS avg_order_value
FROM orders
WHERE status = 'Completed'
GROUP BY customer_city
ORDER BY orders DESC;
