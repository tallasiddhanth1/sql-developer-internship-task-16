create database task16_sql_queries;
use task16_sql_queries;
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    signup_date DATE
);
desc customers;
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    price DECIMAL(10,2)
);
desc products;
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
desc orders;
INSERT INTO customers VALUES
(1, 'Siddhanth', 'siddhanth@gmail.com', '2023-01-10'),
(2, 'Jagadeesh', 'jagadeesh@gmail.com', '2023-02-15'),
(3, 'Deepak', 'deepak@gmail.com', '2023-03-20');
INSERT INTO products VALUES
(1, 'Laptop', 50000),
(2, 'Phone', 20000),
(3, 'Headphones', 2000);
INSERT INTO orders VALUES
(1, 1, 1, 1, '2024-01-10'),
(2, 2, 2, 2, '2024-01-15'),
(3, 1, 3, 3, '2024-02-01'),
(4, 3, 1, 1, '2024-02-10');
select * from customers;
select * from products;
select * from orders;
SELECT p.product_name, SUM(o.quantity) AS total_sold
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_sold DESC;
SELECT 
    DATE_FORMAT(order_date, '%Y-%m') AS month,
    SUM(o.quantity * p.price) AS revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY month
ORDER BY month;
SELECT c.*
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;
SELECT c.name, SUM(o.quantity * p.price) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN products p ON o.product_id = p.product_id
GROUP BY c.name
HAVING total_spent > 50000;
CREATE INDEX idx_customer ON orders(customer_id);
CREATE INDEX idx_product ON orders(product_id);
select * from customers;
select * from products;
select * from orders;
