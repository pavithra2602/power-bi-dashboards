-- Reporting views for Power BI (SQLite syntax; MySQL/PostgreSQL/SQL Server notes at bottom)
-- Power BI should connect to VIEWS (stable, pre-joined) rather than raw tables.

CREATE VIEW IF NOT EXISTS vw_sales_detail AS
SELECT o.order_id, o.order_date, o.region, o.city, o.category, o.quantity, o.discount,
       o.revenue, o.cost, o.profit, o.payment_mode,
       c.customer_id, c.name AS customer_name, c.age, c.gender,
       CASE WHEN c.age < 25 THEN '18-24' WHEN c.age < 35 THEN '25-34'
            WHEN c.age < 50 THEN '35-49' ELSE '50+' END AS age_group
FROM orders o JOIN customers c ON c.customer_id = o.customer_id;

CREATE VIEW IF NOT EXISTS vw_monthly_kpis AS
SELECT strftime('%Y-%m', order_date) AS month,
       COUNT(*) AS orders, ROUND(SUM(revenue),2) AS revenue, ROUND(SUM(profit),2) AS profit,
       ROUND(1.0*SUM(profit)/SUM(revenue),4) AS margin
FROM orders GROUP BY 1;

CREATE VIEW IF NOT EXISTS vw_customer_rfm AS
SELECT customer_id,
       CAST(julianday((SELECT MAX(order_date) FROM orders)) - julianday(MAX(order_date)) AS INTEGER) AS recency_days,
       COUNT(*) AS frequency, ROUND(SUM(revenue),2) AS monetary
FROM orders GROUP BY customer_id;

-- Porting notes:
--   MySQL      : strftime('%Y-%m', d) -> DATE_FORMAT(d,'%Y-%m');  julianday diff -> DATEDIFF(MAX(d), ...)
--   SQL Server : strftime -> FORMAT(d,'yyyy-MM');  CREATE VIEW IF NOT EXISTS -> CREATE OR ALTER VIEW
--   PostgreSQL : strftime -> TO_CHAR(d,'YYYY-MM');  CREATE VIEW IF NOT EXISTS -> CREATE OR REPLACE VIEW
