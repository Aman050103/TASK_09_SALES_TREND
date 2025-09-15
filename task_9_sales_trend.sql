-- Task 9: Sales Trend Analysis Using Aggregations

-- Step 1: Drop table if it already exists
DROP TABLE IF EXISTS online_sales;

-- Step 2: Create table
CREATE TABLE online_sales (
    order_id INT,
    order_date DATE,
    amount DECIMAL(10,2),
    product_id INT
);

-- Step 3: Insert sample data
INSERT INTO online_sales (order_id, order_date, amount, product_id) VALUES
(1, '2024-01-05', 250.00, 101),
(2, '2024-01-07', 120.00, 102),
(3, '2024-02-12', 320.00, 103),
(4, '2024-02-14', 400.00, 104),
(5, '2024-02-20', 150.00, 105),
(6, '2024-03-05', 500.00, 106),
(7, '2024-03-10', 300.00, 107),
(8, '2024-03-15', 700.00, 108),
(9, '2024-04-01', 900.00, 109),
(10, '2024-04-10', 450.00, 110),
(11, '2024-05-01', 650.00, 111),
(12, '2024-05-05', 300.00, 112),
(13, '2024-06-03', 780.00, 113),
(14, '2024-06-15', 920.00, 114),
(15, '2024-06-20', 500.00, 115);

-- Step 4: Extract Year and Month (for SQLite)
SELECT 
    strftime('%Y', order_date) AS Year,
    strftime('%m', order_date) AS Month,
    *
FROM online_sales;

-- Step 5: Monthly Revenue & Order Volume
SELECT 
    strftime('%Y', order_date) AS Year,
    strftime('%m', order_date) AS Month,
    COUNT(DISTINCT order_id) AS Total_Orders,
    SUM(amount) AS Total_Revenue
FROM online_sales
GROUP BY Year, Month
ORDER BY Year, Month;

-- Step 6: Filter by Specific Year (Optional - Here 2024)
SELECT 
    strftime('%Y', order_date) AS Year,
    strftime('%m', order_date) AS Month,
    COUNT(DISTINCT order_id) AS Total_Orders,
    SUM(amount) AS Total_Revenue
FROM online_sales
WHERE strftime('%Y', order_date) = '2024'
GROUP BY Year, Month
ORDER BY Year, Month;

-- Step 7: Top 5 Revenue-Generating Months
SELECT 
    strftime('%Y-%m', order_date) AS Month_Year,
    SUM(amount) AS Total_Revenue
FROM online_sales
GROUP BY Month_Year
ORDER BY Total_Revenue DESC
LIMIT 5;
