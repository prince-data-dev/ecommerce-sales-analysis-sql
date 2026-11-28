-- ==========================================
-- PROJECT: E-Commerce Sales Data Analysis
-- AUTHOR: Prince Kumar Singh
-- ==========================================

-- 1. Database aur Tables Banana
CREATE DATABASE IF NOT EXISTS ecommerce_project;
USE ecommerce_project;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(30),
    price DECIMAL(10, 2)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- 2. Sample Data Dalna
INSERT INTO customers VALUES
(1, 'Amit Sharma', 'Delhi'),
(2, 'Priya Verma', 'Mumbai'),
(3, 'Rahul Singh', 'Patna'),
(4, 'Sneha Gupta', 'Delhi'),
(5, 'Vikram Kumar', 'Bangalore');

INSERT INTO products VALUES
(101, 'Laptop', 'Electronics', 55000.00),
(102, 'Smartphone', 'Electronics', 20000.00),
(103, 'Running Shoes', 'Fashion', 2500.00),
(104, 'Headphones', 'Electronics', 1500.00),
(105, 'Backpack', 'Fashion', 1200.00);

INSERT INTO orders VALUES
(1001, 1, 101, 1, '2026-10-01'),
(1002, 2, 102, 2, '2026-10-05'),
(1003, 1, 104, 2, '2026-10-10'),
(1004, 3, 103, 1, '2026-10-12'),
(1005, 4, 102, 1, '2026-10-15'),
(1006, 5, 105, 3, '2026-10-20'),
(1007, 1, 103, 1, '2026-11-02');

-- ==========================================
-- BUSINESS ANALYSIS QUERIES (Interview Level)
-- ==========================================

-- Q1: Total kitni kamai (Revenue) hui?
SELECT SUM(p.price * o.quantity) AS total_revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id;

-- Q2: Har city se kitne orders aaye aur kitni sales hui?
SELECT c.city, COUNT(o.order_id) AS total_orders, SUM(p.price * o.quantity) AS city_sales
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id
GROUP BY c.city
ORDER BY city_sales DESC;

-- Q3: Sabse zyada kharch karne wale Top 3 Customers kaun hain?
SELECT c.customer_name, SUM(p.price * o.quantity) AS total_spent
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id
GROUP BY c.customer_name
ORDER BY total_spent DESC
LIMIT 3;

-- Q4: Kis category (Electronics vs Fashion) se zyada revenue aaya?
SELECT p.category, SUM(o.quantity) AS units_sold, SUM(p.price * o.quantity) AS category_revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.category;

