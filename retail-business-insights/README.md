# Power BI Dashboard: Business Insights

_Author: Pavithra Menon_

> **Important:** `.pbix` files can only be created in Power BI Desktop (Windows, free). This folder has the data,
> the full DAX measure library and a page-by-page build guide. Build it, then add `Retail_Dashboard.pbix`
> and a `dashboard.png` screenshot to this folder before pushing to GitHub.

**Screenshot:** `![Dashboard](dashboard.png)`

## 1) Load data
Home -> Get Data -> Text/CSV -> `../data/bi_ready_sales.csv` -> **Transform Data** (Power Query):
- Check types: `order_date` = Date, `revenue/cost/profit/unit_price` = Fixed decimal, `discount` = Percentage
- Remove nothing - data is already clean (see project 02 for cleaning steps)
- Close & Apply

## 2) Date table (needed for time intelligence)
Modeling -> New Table:
```DAX
Calendar =
ADDCOLUMNS(
    CALENDAR(DATE(2024,1,1), DATE(2025,12,31)),
    "Year", YEAR([Date]),
    "Month Num", MONTH([Date]),
    "Month", FORMAT([Date], "MMM"),
    "Quarter", "Q" & QUARTER([Date])
)
```
Then Model view: `Calendar[Date]` -> `bi_ready_sales[order_date]` (one-to-many). Mark as date table.

## 3) Measures (see `measures.dax` for the full list)
Total Revenue, Total Profit, Profit Margin %, Orders, AOV, Revenue LY, YoY Growth %, Revenue YTD, Top Category.

## 4) Report pages
**Page 1 - Executive Summary**
- 4 KPI cards: Total Revenue, Total Profit, Profit Margin %, Orders
- Line chart: `Calendar[Month]` x Total Revenue (+ Revenue LY as 2nd line)
- Clustered bar: Revenue by Category
- Map / filled map: Revenue by `city`
- Slicers: Year, Region, Category

**Page 2 - Customer & Product Insights**
- Stacked column: Revenue by `age_group` split by `gender`
- Matrix: Region (rows) x Category (columns), values = Profit Margin %, conditional formatting (colour scale)
- Donut: Payment mode share
- Scatter: avg discount vs margin by category

**Page 3 - Drill-through (optional)**: right-click a city -> drill through to order-level table.

## 5) Polish checklist
- [ ] Consistent theme (View -> Themes), max 2 fonts
- [ ] Alt text + titles on every visual
- [ ] Sync slicers across pages
- [ ] Bookmarks / navigation buttons between pages
- [ ] Publish to Power BI Service and grab a screenshot (publish-to-web needs an org account; a screenshot is fine)
