-- ===============================
-- Create Tables
-- ===============================

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category INT
);

-- ===============================
-- Insert Data
-- ===============================

INSERT INTO customers VALUES
(1, 'Arjun'),
(2, 'Kiran'),
(3, 'Meena');

INSERT INTO orders VALUES
(101, 1),
(102, 1),
(103, 2),
(104, 3);

INSERT INTO order_items VALUES
(1, 101, 201),
(2, 101, 202),
(3, 102, 203),
(4, 103, 202),
(5, 104, 204);

INSERT INTO products VALUES
(201, 'Laptop', 1),
(202, 'Mouse', 1),
(203, 'Chair', 2),
(204, 'Table', 2);

-- =====================================================
-- QUESTION
-- Find customers who ordered products from more than
-- one category
-- =====================================================

-- First i have tried but it is wrong
SELECT c.name, COUNT(p.category)
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
INNER JOIN order_items oi
ON o.order_id = oi.order_id
INNER JOIN products p 
ON oi.product_id = p.product_id
GROUP BY c.customer_id 
HAVING COUNT(DISTINCT p.category) > 1;
--the above query is not correct
-- =====================================================
SELECT c.customer_id, c.name, COUNT(DISTINCT p.category) AS category_count
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN order_items oi
ON o.order_id = oi.order_id
JOIN products p
ON oi.product_id = p.product_id
GROUP BY c.customer_id, c.name
HAVING COUNT(DISTINCT p.category) > 1;


-- ============================================
-- QUESTION 1
-- Find customers who ordered more than 1 product
-- Key idea: GROUP BY customer and filter groups using HAVING
-- ============================================

SELECT c.customer_id, c.customer_name, COUNT(oi.product_id) AS total_products
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN order_items oi
ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(oi.product_id) > 1;

-- Notes:
-- GROUP BY creates one group per customer
-- HAVING filters groups after aggregation


-- ============================================
-- QUESTION 2
-- Find total number of orders per customer
-- Key idea: COUNT(order_id) after joining customers and orders
-- ============================================

SELECT c.customer_id, c.customer_name, COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;

-- Notes:
-- Only customers and orders tables are required
-- COUNT() counts number of orders per customer


-- ============================================
-- QUESTION 3
-- Find customers who ordered products from category 2
-- Key idea: Filter rows using WHERE and remove duplicates using DISTINCT
-- ============================================

SELECT DISTINCT c.customer_id, c.customer_name
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN order_items oi
ON o.order_id = oi.order_id
JOIN products p
ON oi.product_id = p.product_id
WHERE p.category = 2;

-- Notes:
-- WHERE filters rows before grouping
-- DISTINCT removes duplicate customers caused by joins


-- ============================================
-- QUESTION 4
-- Find total number of products ordered in each category
-- Key idea: GROUP BY category and count products
-- ============================================

SELECT p.category, COUNT(p.product_id) AS total_products
FROM orders o
JOIN order_items oi
ON o.order_id = oi.order_id
JOIN products p
ON oi.product_id = p.product_id
GROUP BY p.category;

-- Notes:
-- GROUP BY groups rows by category
-- COUNT() counts number of ordered products


-- ============================================
-- QUESTION 5
-- Find customers who ordered products from only one category
-- Key idea: COUNT(DISTINCT category) = 1
-- MIN(category) is used to display the category because GROUP BY requires aggregation
-- ============================================

SELECT c.customer_id, c.customer_name, MIN(p.category) AS category
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN order_items oi
ON o.order_id = oi.order_id
JOIN products p
ON oi.product_id = p.product_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(DISTINCT p.category) = 1;

-- Notes:
-- COUNT(DISTINCT category) counts unique categories per customer
-- MIN() or MAX() safely returns the category value from the group


-- ============================================
-- QUESTION 6
-- Find the category that was ordered the most times
-- Key idea: GROUP BY category and sort by COUNT descending
-- ============================================

SELECT p.category, COUNT(p.product_id) AS total_orders
FROM orders o
JOIN order_items oi
ON o.order_id = oi.order_id
JOIN products p
ON oi.product_id = p.product_id
GROUP BY p.category
ORDER BY total_orders DESC
LIMIT 1;

-- Notes:
-- ORDER BY DESC finds highest count
-- LIMIT 1 returns the most ordered category


-- ============================================
-- QUESTION 7
-- Find customers who bought products from ALL available categories
-- Key idea: Compare customer's category count with total category count
-- ============================================

SELECT c.customer_id, c.customer_name
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN order_items oi
ON o.order_id = oi.order_id
JOIN products p
ON oi.product_id = p.product_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(DISTINCT p.category) =
       (SELECT COUNT(DISTINCT category) FROM products);

-- Notes:
-- Subquery finds total number of categories in the system
-- HAVING ensures customer bought from every category