-- MySQL version of the reporting views (use this one if your database is MySQL)
-- Run AFTER creating the tables (schema.sql) and importing the two CSVs.
-- Author: Pavithra Menon
USE retail;

CREATE OR REPLACE VIEW vw_sales_detail AS
SELECT o.order_id, o.order_date, o.region, o.city, o.category, o.quantity, o.discount,
       o.revenue, o.cost, o.profit, o.payment_mode,
       c.customer_id, c.name AS customer_name, c.age, c.gender,
       CASE WHEN c.age < 25 THEN '18-24' WHEN c.age < 35 THEN '25-34'
            WHEN c.age < 50 THEN '35-49' ELSE '50+' END AS age_group
FROM orders o JOIN customers c ON c.customer_id = o.customer_id;

CREATE OR REPLACE VIEW vw_monthly_kpis AS
SELECT DATE_FORMAT(order_date, '%Y-%m') AS month,
       COUNT(*) AS orders,
       ROUND(SUM(revenue), 2) AS revenue,
       ROUND(SUM(profit), 2) AS profit,
       ROUND(SUM(profit) / SUM(revenue), 4) AS margin
FROM orders
GROUP BY DATE_FORMAT(order_date, '%Y-%m');

CREATE OR REPLACE VIEW vw_customer_rfm AS
SELECT customer_id,
       DATEDIFF((SELECT MAX(order_date) FROM orders), MAX(order_date)) AS recency_days,
       COUNT(*) AS frequency,
       ROUND(SUM(revenue), 2) AS monetary
FROM orders
GROUP BY customer_id;

-- Quick check: should return 5000, 24 and 798
SELECT (SELECT COUNT(*) FROM vw_sales_detail) AS detail_rows,
       (SELECT COUNT(*) FROM vw_monthly_kpis) AS months,
       (SELECT COUNT(*) FROM vw_customer_rfm) AS customers_with_orders;
