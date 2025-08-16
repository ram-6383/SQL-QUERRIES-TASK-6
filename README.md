Task 6: Sales Trend Analysis Using SQL Aggregations
🎯 Objective

Analyze monthly revenue and order volume trends using SQL aggregations.

🛠️ Tools & Technologies

Database: MySQL / PostgreSQL / SQLite

SQL Concepts:

EXTRACT(MONTH FROM order_date)

SUM() for revenue

COUNT(DISTINCT order_id) for order volume

GROUP BY and ORDER BY

Filtering by year

📂 Dataset

Database: online_sales
Table: orders

Column	Type	Description
order_id	INT (PK)	Unique order ID
order_date	DATE	Date of order
amount	DECIMAL(10,2)	Order revenue amount
product_id	INT	Purchased product ID
📥 Sample Data Inserted
INSERT INTO orders (order_date, amount, product_id) VALUES
('2024-01-15', 250.00, 1),
('2024-04-18', 1200.00, 5),
('2024-07-05', 2000.00, 5),
('2024-12-01', 2500.00, 5),
('2025-01-05', 1800.00, 1),
('2025-03-03', 2100.00, 5),
('2025-04-22', 950.00, 3);

📜 Queries
1️⃣ Monthly Revenue & Order Volume
SELECT 
    YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS total_orders
FROM orders
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY year, month;

2️⃣ Yearly Revenue & Order Volume
SELECT 
    YEAR(order_date) AS year,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS total_orders
FROM orders
GROUP BY YEAR(order_date)
ORDER BY year;

3️⃣ Filter – Only 2025 Trends
SELECT 
    YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS total_orders
FROM orders
WHERE YEAR(order_date) = 2025
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY month;

📊 Example Output
Year	Month	Total Revenue	Total Orders
2024	01	700.00	2
2024	04	2000.00	2
2025	01	1800.00	1
2025	03	2100.00	1
✅ Outcomes

Learned how to use SQL aggregations (SUM, COUNT)

Applied GROUP BY & ORDER BY for time series analysis

Extracted yearly & monthly sales trends

Built queries to filter results for specific time periods