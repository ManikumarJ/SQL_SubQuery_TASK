CREATE DATABASE salesDB;
USE salesDB;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    name VARCHAR(50),
    salary INT
);
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    price INT
);
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50)
);
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    order_amount INT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
INSERT INTO employees VALUES
(1, 'Ravi', 35000),
(2, 'Kumar', 42000),
(3, 'Anjali', 50000),
(4, 'Meena', 30000),
(5, 'Vikram', 60000);

INSERT INTO products VALUES
(101, 'Laptop', 55000),
(102, 'Mouse', 500),
(103, 'Keyboard', 1200),
(104, 'Monitor', 8000),
(105, 'Printer', 7000);

INSERT INTO customers VALUES
(1, 'Ravi'),
(2, 'Meena'),
(3, 'Karthik'),
(4, 'Divya');

INSERT INTO orders VALUES
(1, 1, 101, 55000),
(2, 1, 102, 500),
(3, 2, 105, 7000),
(4, 3, 104, 8000);

-- mployees with salary greater than the average salary
SELECT *
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);

-- products with price higher than the cheapest order
SELECT *
FROM products
WHERE price > (SELECT MIN(order_amount) FROM orders);

-- Fetch customers who have placed at least one order (subquery in WHERE)
SELECT *
FROM customers
WHERE customer_id IN (SELECT customer_id FROM orders);

-- Show each customer with their order count (subquery in SELECT)
SELECT 
    c.customer_id,
    c.customer_name,
    (SELECT COUNT(*) FROM orders o WHERE o.customer_id = c.customer_id) AS total_orders
FROM customers c;

-- Check if a product (‘Laptop’) exists using a subquery
SELECT *
FROM products
WHERE product_id = (
    SELECT product_id
    FROM products
    WHERE product_name = 'Laptop'
);
