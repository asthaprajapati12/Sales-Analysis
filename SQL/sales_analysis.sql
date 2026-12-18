CREATE DATABASE sales_project_bd;
USE sales_project_bd;

CREATE TABLE sales_data (
    id INT AUTO_INCREMENT PRIMARY KEY,
    city VARCHAR(50) NOT NULL,
    salesperson VARCHAR(50) NOT NULL,
    total_sales DECIMAL(12, 2) NOT NULL,
    total_profit DECIMAL(12, 2) NOT NULL
);

INSERT INTO sales_data (city, salesperson, total_sales, total_profit) VALUES
('Bhopal', 'Aarav', 520000.00, 95000.00),
('Bhopal', 'Anaya', 452450.00, 82010.00),
('Delhi', 'Diya', 449015.00, 105845.00),
('Gwalior', 'Ishaan', 504045.00, 99035.00),
('Indore', 'Kabir', 677080.00, 127790.00),
('Jaipur', 'Aarav', 495670.00, 108670.00),
('Mumbai', 'Anaya', 790385.00, 126485.00),
('Noida', 'Diya', 833295.00, 153265.00),
('Pune', 'Kabir', 501800.00, 73710.00);

USE sales_project_db;

SELECT 
    city,
    SUM(total_sales) AS total_sales,
    SUM(total_profit) AS total_profit
FROM sales_data
GROUP BY city
ORDER BY total_sales DESC;

USE sales_project_db;

SELECT
    salesperson,
    SUM(total_sales) AS total_sales,
    SUM(total_profit) AS total_profit,
    ROUND((SUM(total_profit) * 100.0) / NULLIF(SUM(total_sales), 0), 2) AS profit_margin_pct
FROM sales_data
GROUP BY salesperson
ORDER BY total_sales DESC;

SELECT
    COUNT(*) AS total_rows,
    SUM(CASE WHEN city IS NULL OR salesperson IS NULL OR total_sales IS NULL OR total_profit IS NULL THEN 1 ELSE 0 END) AS null_rows
FROM sales_data;

SELECT
    city,
    salesperson,
    COUNT(*) AS entry_count
FROM sales_data
GROUP BY city, salesperson
HAVING COUNT(*) > 1;

SELECT
    city,
    SUM(total_sales) AS total_sales,
    SUM(total_profit) AS total_profit
FROM sales_data
GROUP BY city
HAVING SUM(total_sales) >= 500000
ORDER BY total_sales DESC;

SELECT
    salesperson,
    SUM(total_sales) AS total_sales,
    SUM(total_profit) AS total_profit,
    ROUND((SUM(total_profit) * 100.0) / NULLIF(SUM(total_sales), 0), 2) AS profit_margin_pct
FROM sales_data
GROUP BY salesperson
ORDER BY profit_margin_pct DESC;

SHOW TABLES;
SELECT * FROM sales_data;