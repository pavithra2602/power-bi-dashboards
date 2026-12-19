# Retail Business Insights Dashboard (Power BI)

![Executive Summary](page1.png)
![Customer Insights](page2.png)

## Objective
Show where revenue and profit come from across products, cities, customers and discounts.

## Data
`../data/bi_ready_sales.csv`: 5,000 synthetic orders (2024-2025) joined with customer details.

## What it includes
- A Calendar table with a date relationship, and a DAX measure library in `measures.dax`
- KPI cards, monthly revenue by year, and category and city charts
- Region x category profit-margin matrix with colour scale
- Revenue by age group and gender, payment-mode share, and discount level vs margin
- Slicers for year, region and category, synced across pages

## Key insights
- Electronics generates about 58% of total revenue (about 1.51M of 2.61M).
- Margin falls as discounts rise: about 34% with no discount, 28.5% with a low discount and 21% with a high discount.
- Margins are similar across regions and categories (about 27% to 31%), so discount level is the main driver of margin differences.
- Customers aged 50+ bring in the most revenue.
- Chennai is the top city by revenue.
- Payment modes each account for about 20% of revenue.
- Overall margin is 29.6% on 2.61M revenue and 5,000 orders.

## Tools
Power BI Desktop, DAX, Power Query

**Author:** Pavithra Menon · pavithramenon2002@gmail.com
