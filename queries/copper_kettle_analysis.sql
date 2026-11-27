-- Copper Kettle Tea Co. - Sales questions (Jan-Jun 2026)
-- Database: data/copper_kettle.db (SQLite)
-- Prepared by: Mustafa Monwar

-- Q1. How many orders, and how many were refunded?

SELECT COUNT(*) as total_orders
FROM orders;

SELECT COUNT(*) as refunded_orders
FROM orders
WHERE status = 'Refunded';