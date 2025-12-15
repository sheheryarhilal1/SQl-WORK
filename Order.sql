CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    city VARCHAR(100),
    country VARCHAR(100),
    sales DECIMAL(10,2)
);
INSERT INTO customers (name, city, country, sales) VALUES
('Ali', 'Karachi', 'Pakistan', 5000),
('Ahmed', 'Lahore', 'Pakistan', 3000),
('John', 'New York', 'USA', 7000),
('Sara', 'Islamabad', 'Pakistan', 4500);

SELECT name, city FROM customers;

SELECT name, city 
FROM customers
WHERE city = 'Karachi';

SELECT city, COUNT(*) AS total_customers
FROM customers
GROUP BY city;

SELECT city, SUM(sales) AS total_sales
FROM customers
WHERE country = 'Pakistan'
GROUP BY city;

SELECT city, SUM(sales) AS total_sales
FROM customers
WHERE country = 'Pakistan'
GROUP BY city
HAVING SUM(sales) > 10000;

SELECT city, SUM(amount) AS total_sales
FROM orders
WHERE country = 'Pakistan'
GROUP BY city
HAVING SUM(amount) > 4000;

CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    city VARCHAR(100),
    country VARCHAR(100),
    amount DECIMAL(10,2)
);

INSERT INTO orders (customer_id, city, country, amount) VALUES
(101, 'Karachi', 'Pakistan', 5000),
(102, 'Lahore', 'Pakistan', 3000),
(103, 'Karachi', 'Pakistan', 2000),
(104, 'Delhi', 'India', 4000),
(105, 'Lahore', 'Pakistan', 7000);

SELECT city, SUM(amount) AS total_sales
FROM orders
WHERE country = 'Pakistan'
GROUP BY city
HAVING SUM(amount) > 4000;

show tables