create database mysql_practice;
use mysql_practice;

CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(50),
    salary INT,
    city VARCHAR(50),
    manager_id INT
);

INSERT INTO employees VALUES
(1, 'Aman', 'IT', 60000, 'Delhi', 3),
(2, 'Riya', 'HR', 40000, 'Mumbai', NULL),
(3, 'Karan', 'IT', 80000, 'Delhi', NULL),
(4, 'Sneha', 'Sales', 50000, 'Pune', 3),
(5, 'Arjun', 'HR', 45000, 'Mumbai', 2),
(6, 'Priya', 'IT', 70000, 'Chennai', 3);
 --Find employees working in IT department.
 SELECT * FROM employees WHERE department = 'IT';
SELECT * FROM employees WHERE department IN ('IT');

-- =====================================================
-- Day 1: SQL Fundamentals Practice
-- Topics Covered:
-- SELECT, WHERE, AND, OR, IN, BETWEEN, LIKE,
-- IS NULL, ORDER BY, LIMIT, DISTINCT
-- =====================================================
USE mysql_practice;
-- -----------------------------------------------------
-- Q1: Find employees working in IT department
-- -----------------------------------------------------
-- Solution 1
SELECT * 
FROM employees
WHERE department = 'IT';
-- Solution 2 (Alternative using IN)
SELECT * 
FROM employees
WHERE department IN ('IT');
-- -----------------------------------------------------
-- Q2: Find employees earning more than 50000
-- -----------------------------------------------------
SELECT * 
FROM employees
WHERE salary > 50000;
-- -----------------------------------------------------
-- Q3: Find employees from Mumbai or Delhi
-- -----------------------------------------------------
-- Solution 1 (Using OR)
SELECT * 
FROM employees
WHERE city = 'Mumbai' OR city = 'Delhi';
-- Solution 2 (Using IN - Preferred)
SELECT * 
FROM employees
WHERE city IN ('Mumbai', 'Delhi');
-- -----------------------------------------------------
-- Q4: Find employees whose name starts with 'A'
-- -----------------------------------------------------
SELECT * 
FROM employees
WHERE name LIKE 'A%';
-- -----------------------------------------------------
-- Q5: Find employees whose name ends with 'a'
-- -----------------------------------------------------
SELECT * 
FROM employees
WHERE name LIKE '%a';
-- -----------------------------------------------------
-- Q6: Find employees whose salary is between 45000 and 75000
-- -----------------------------------------------------
-- Solution 1 (Using BETWEEN)
SELECT * 
FROM employees
WHERE salary BETWEEN 45000 AND 75000;
-- Solution 2 (Using >= AND <=)
SELECT * 
FROM employees
WHERE salary >= 45000 
AND salary <= 75000;
-- -----------------------------------------------------
-- Q7: Find employees who do NOT have a manager
-- -----------------------------------------------------
SELECT * 
FROM employees
WHERE manager_id IS NULL;
-- -----------------------------------------------------
-- Q8: Show distinct departments
-- -----------------------------------------------------

SELECT DISTINCT department 
FROM employees;


-- -----------------------------------------------------
-- Q9: Show top 3 highest paid employees
-- -----------------------------------------------------

SELECT * 
FROM employees
ORDER BY salary DESC
LIMIT 3;


-- -----------------------------------------------------
-- Q10: Display employees ordered by salary descending
-- -----------------------------------------------------

SELECT * 
FROM employees
ORDER BY salary DESC;


-- =====================================================
-- End of Day 1 Practice
-- =====================================================
