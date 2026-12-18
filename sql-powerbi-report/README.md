# SQL + Power BI Report

_Author: Pavithra Menon_
Goal: build reports on top of a **SQL database** instead of flat files - the way real analytics teams work.

> `.pbix` files can only be created in Power BI Desktop; follow the steps below and add your `.pbix` + screenshot here.

## Architecture
```
 CSV -> SQL database (tables) -> SQL VIEWS (clean, joined) -> Power BI (DirectQuery / Import) -> Report
```

## Option A - Real database (recommended for the portfolio)
1. Install **MySQL** (or PostgreSQL / SQL Server Express) and create a database `retail`.
2. Run `schema.sql`, then import `data/retail_sales.csv` -> `orders` and `data/customers.csv` -> `customers`
   (MySQL Workbench: *Table Data Import Wizard*).
3. Run `views_mysql.sql` (MySQL). For PostgreSQL / SQL Server adapt `views.sql` using the porting notes at its bottom.
4. Power BI Desktop -> **Get Data -> MySQL database** (or PostgreSQL / SQL Server) -> server `localhost`, database `retail`
   -> select the 3 `vw_*` views -> **Import** (or DirectQuery) -> Load.
5. Build the report with the measures from `../retail-business-insights/measures.dax`.

## Option B - No database server (still demonstrates the workflow)
```bash

python sql-powerbi-report/create_views_and_export.py   # writes exports/*.csv from the SQL views
```
Load the CSVs from `exports/` into Power BI. (SQLite can also be used via an ODBC driver.)

## Report to build (3 pages)
| Page | Source view | Visuals |
|---|---|---|
| Sales Overview | `vw_sales_detail` | KPI cards, revenue by region/category, slicers |
| Monthly Performance | `vw_monthly_kpis` | Revenue + margin combo chart, MoM table |
| Customer Value | `vw_customer_rfm` | Scatter frequency vs monetary, top-20 customers table |

## What to write in your final README
- Which database you used and why views instead of raw tables (performance, one source of truth, security)
- Import vs DirectQuery choice and the trade-off
- 3 insights you found
