CREATE DATABASE IF NOT EXISTS online_sales;
USE online_sales;
CREATE TABLE orders1 (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    order_date DATE NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    product_id INT NOT NULL
);
INSERT INTO orders1 (order_date, amount, product_id) VALUES
('2024-01-15', 250.00, 1),
('2024-01-20', 450.00, 2),
('2024-02-05', 300.00, 3),
('2024-02-15', 700.00, 1),
('2024-03-10', 150.00, 2),
('2024-03-25', 600.00, 4),
('2024-04-12', 800.00, 1),
('2024-04-18', 1200.00, 5),
('2024-05-02', 500.00, 3),
('2024-05-20', 950.00, 2),
('2024-06-11', 1300.00, 4),
('2024-06-22', 400.00, 1),
('2024-07-05', 2000.00, 5),
('2024-07-18', 750.00, 2),
('2024-08-08', 1800.00, 3),
('2024-08-19', 900.00, 1),
('2024-09-15', 2200.00, 4),
('2024-09-25', 650.00, 5),
('2024-10-03', 1750.00, 2),
('2024-10-18', 300.00, 3),
('2024-11-10', 1450.00, 1),
('2024-11-21', 1200.00, 4),
('2024-12-01', 2500.00, 5),
('2024-12-22', 700.00, 2),
('2025-01-05', 1800.00, 1),
('2025-01-20', 600.00, 3),
('2025-02-14', 950.00, 2),
('2025-02-28', 1250.00, 4),
('2025-03-03', 2100.00, 5),
('2025-03-18', 400.00, 1),
('2025-04-07', 750.00, 2),
('2025-04-22', 950.00, 3);
SELECT 
    YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS total_orders
FROM orders1
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY year, month;
SELECT 
    YEAR(order_date) AS year,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS total_orders
FROM orders1
GROUP BY YEAR(order_date)
ORDER BY year;
SELECT 
    YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS total_orders
FROM orders1
WHERE YEAR(order_date) = 2025
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY month;