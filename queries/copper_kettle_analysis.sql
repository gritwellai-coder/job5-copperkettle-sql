-- Copper Kettle Tea Co. - Sales questions (Jan-Jun 2026)
-- Database: data/copper_kettle.db (SQLite)
-- Prepared by: Mustafa Monwar

-- Q1. How many orders, and how many were refunded?

SELECT COUNT(*) as total_orders
FROM orders;

SELECT COUNT(*) as refunded_orders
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








