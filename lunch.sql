-- Sales table create karna
CREATE TABLE sales (
    sale_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(50),
    product_category VARCHAR(50),
    order_date DATE,
    amount DECIMAL(10,2)
);
INSERT INTO sales (product_name, product_category, order_date, amount)
VALUES
('Laptop', 'Electronics', '2025-01-10', 850.00),
('Headphones', 'Electronics', '2025-01-15', 120.00),
('Shoes', 'Fashion', '2025-02-01', 75.00),
('T-Shirt', 'Fashion', '2025-02-05', 30.00),
('Mobile', 'Electronics', '2025-03-12', 600.00),
('Watch', 'Accessories', '2025-03-20', 150.00),
('Bag', 'Accessories', '2025-04-02', 90.00),
('Tablet', 'Electronics', '2025-04-10', 300.00),
('Jacket', 'Fashion', '2025-05-15', 120.00),
('Camera', 'Electronics', '2025-05-25', 1000.00);
SELECT product_category, SUM(amount) AS total_sales
FROM sales
GROUP BY product_category;
SELECT MONTH(order_date) AS month, SUM(amount) AS total_sales
FROM sales
GROUP BY MONTH(order_date)
ORDER BY month;
SELECT product_name, SUM(amount) AS total_sales
FROM sales
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 3;


