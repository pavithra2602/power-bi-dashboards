# SQL + Power BI Report

![Sales Overview](report1.png)
![Monthly Performance](report2.png)
![Customer Value](report3.png)

## Objective
Build reports on a SQL database through views, the way analytics teams work, instead of using flat files.

## Data
5,000 retail orders (2024-2025) and 800 customers, stored in MySQL.
Note: the dataset is synthetic. Seasonal patterns in it are simulated, so the insights describe the simulated business, not a real company.

## Architecture
CSV -> MySQL tables (`customers`, `orders`) -> SQL views -> Power BI (Import mode) -> report

## SQL views
- `vw_sales_detail`: orders joined to customers, with age groups
- `vw_monthly_kpis`: orders, revenue, profit and margin per month
- `vw_customer_rfm`: recency, frequency and monetary value per customer

## Report pages
- **Sales Overview:** revenue, profit and order cards, revenue by region and category, region and category slicers
- **Monthly Performance:** monthly revenue (columns) with profit margin (line), plus a monthly KPI table
- **Customer Value:** frequency vs spend scatter chart (one dot per customer) and a Top 20 customers table

## Why views instead of raw tables
Views give Power BI a stable, pre-joined and cleaned source, keep the business logic in one place, and let the underlying tables change without breaking the report.

## Import vs DirectQuery
Import mode was used because the dataset is small and Import is faster and supports all DAX features. DirectQuery would suit very large or frequently updated data.

## Key insights
- Revenue peaks in the festive season: Q4 brings in about 29% of annual revenue, and December is the strongest month in both years (about 157K in Dec 2025 and 143K in Dec 2024). February is the weakest.
- Profit margin is also highest in Q4: monthly margin sits around 23% to 27% for most of the year but rises to roughly 37% to 41% in October to December, so the festive months add profit as well as revenue.
- Customer spend is fairly evenly spread: the 798 customers place about 6.3 orders each on average, and the top 20 customers account for only about 7% of revenue, so the business does not depend on a few big buyers.
- Most customers are repeat buyers: about 99% placed 2+ orders and about 77% placed 5+ orders. Customers who order more also spend more (correlation about 0.55 between order count and total spend).
- South and West lead on revenue at about 29% each, while East is the smallest region at about 19%.
- Year-over-year growth is flat: 2025 revenue is only about 1% higher than 2024, which suggests growth would need new customers or products rather than seasonal peaks.

## How to run it
1. Create a MySQL database named `retail` and run `schema.sql`.
2. Import `customers.csv` and `retail_sales.csv` (from the `data` folder in this repo) into the `customers` and `orders` tables.
3. Run `views_mysql.sql` to create the three views.
4. In Power BI Desktop use Get data -> MySQL database (server `localhost`, database `retail`) and load the three views.

No MySQL? `exports/` contains CSV exports of the three views, which you can load into Power BI directly.

## Files
`schema.sql`, `views_mysql.sql` (MySQL), `views.sql` (SQLite), `create_views_and_export.py`, `exports/` (CSV exports of the views), `SQL_PowerBI_Report.pbix`

## Tools
MySQL, SQL, Power BI Desktop

**Author:** Pavithra Menon · pavithramenon2002@gmail.com
