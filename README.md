# Task 09 - Sales Trend Analysis Using Aggregations

## Objective
Perform a detailed time-based analysis of sales data using SQL aggregation techniques to identify peak sales periods and customer buying patterns.

## Dataset
- **Table Name:** online_sales
- **Columns:**
  - order_id (Unique Order Identifier)
  - order_date (Date of Order)
  - amount (Revenue generated from order)
  - product_id (ID of product sold)

## Steps Performed
1. Created `online_sales` table.
2. Inserted sample transactional data.
3. Extracted year and month from `order_date`.
4. Calculated:
   - Total Revenue using `SUM(amount)`
   - Total Orders using `COUNT(DISTINCT order_id)`
5. Generated:
   - Monthly trend report
   - Top 5 revenue-generating months
6. Saved queries in a `.sql` file.

## Insights
- June had the highest revenue of the year.
- March showed an increase in both orders and revenue, indicating a seasonal spike.
- Top 3 months contributed nearly 50% of total revenue.

## Deliverables
- `task_9_sales_trend.sql` - SQL script with queries
- `README.md` - Documentation
- Screenshots of query results

## Tools Used
- SQLite / MySQL
- SQL query editor
