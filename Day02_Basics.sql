-- =====================================================
-- Day 2: Self Join Practice
-- Topic: Hierarchical Queries
-- Table: new_employee
-- =====================================================

DROP TABLE IF EXISTS new_employee;

CREATE TABLE new_employee (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50),
    manager_id INT
);

INSERT INTO new_employee VALUES
(1, 'Aman', 3),
(2, 'Riya', NULL),
(3, 'Karan', NULL),
(4, 'Sneha', 3),
(5, 'Arjun', 2),
(6, 'Priya', 1);

-- =====================================================
-- Q1: Show employee name with their manager name
-- =====================================================

-- Solution
SELECT e.name AS employee,
       m.name AS manager
FROM new_employee e
LEFT JOIN new_employee m
ON e.manager_id = m.emp_id;


-- =====================================================
-- Q2: Show only employees who have a manager
-- =====================================================

-- Solution 1 (Simple)
SELECT name
FROM new_employee
WHERE manager_id IS NOT NULL;

-- Solution 2 (Using JOIN)
SELECT e.name
FROM new_employee e
INNER JOIN new_employee m
ON e.manager_id = m.emp_id;


-- =====================================================
-- Q3: Show managers with employees reporting to them
-- =====================================================

SELECT m.name AS manager,
       e.name AS employee
FROM new_employee m
INNER JOIN new_employee e
ON m.emp_id = e.manager_id;


-- =====================================================
-- Q4: Show managers and count of employees reporting to them
-- =====================================================

-- Solution 1
SELECT m.name AS manager,
       COUNT(e.emp_id) AS total_reports
FROM new_employee m
INNER JOIN new_employee e
ON m.emp_id = e.manager_id
GROUP BY m.emp_id, m.name;

-- Solution 2
SELECT m.name,
       COUNT(*) AS total_reports
FROM new_employee m
JOIN new_employee e
ON m.emp_id = e.manager_id
GROUP BY m.emp_id;


-- =====================================================
-- Q5: Show employees who are NOT managers of anyone
-- =====================================================

-- Solution 1 (LEFT JOIN method)
SELECT e.name
FROM new_employee e
LEFT JOIN new_employee m
ON e.emp_id = m.manager_id
WHERE m.emp_id IS NULL;

-- Solution 2 (Subquery method)
SELECT name
FROM new_employee
WHERE emp_id NOT IN (
    SELECT manager_id
    FROM new_employee
    WHERE manager_id IS NOT NULL
);


-- =====================================================
-- Q6: Show managers who do not have their own manager
-- =====================================================

-- Solution 1
SELECT DISTINCT e.name
FROM new_employee e
JOIN new_employee m
ON e.emp_id = m.manager_id
WHERE e.manager_id IS NULL;

-- Solution 2 (Subquery)
SELECT name
FROM new_employee
WHERE manager_id IS NULL
AND emp_id IN (
    SELECT manager_id
    FROM new_employee
    WHERE manager_id IS NOT NULL
);


-- =====================================================
-- Q7: Show employees who report to managers who themselves report to someone
-- =====================================================

SELECT e.name AS employee
FROM new_employee e
JOIN new_employee m
ON e.manager_id = m.emp_id
JOIN new_employee mm
ON m.manager_id = mm.emp_id;


-- =====================================================
-- Q8: Show top-level managers (no manager at all)
-- =====================================================

-- Simple Version
SELECT name
FROM new_employee
WHERE manager_id IS NULL;

-- Strict Version (must manage someone)
SELECT DISTINCT e.name
FROM new_employee e
JOIN new_employee m
ON e.emp_id = m.manager_id
WHERE e.manager_id IS NULL;


-- =====================================================
-- End of Day 2 Practice
-- =====================================================
-- =====================================================
-- Q10: Find employees who have the same manager as Sneha
-- =====================================================

-- Solution 1 (Subquery)
SELECT name
FROM new_employee
WHERE manager_id = (
    SELECT manager_id
    FROM new_employee
    WHERE name = 'Sneha'
)
AND name <> 'Sneha';

-- Solution 2 (Self Join)
SELECT e1.name
FROM new_employee e1
JOIN new_employee e2
ON e1.manager_id = e2.manager_id
WHERE e2.name = 'Sneha'
AND e1.name <> 'Sneha';


-- =====================================================
-- Q11: Show full reporting chain for Priya
-- Expected: Priya → Aman → Karan
-- =====================================================

SELECT e.name AS employee,
       m.name AS manager,
       mm.name AS manager_of_manager
FROM new_employee e
LEFT JOIN new_employee m
ON e.manager_id = m.emp_id
LEFT JOIN new_employee mm
ON m.manager_id = mm.emp_id
WHERE e.name = 'Priya';


-- =====================================================
-- Q12: Show employees who are exactly 2 levels below a top-level manager
-- (Example: Priya is 2 levels below Karan)
-- =====================================================

SELECT e.name AS employee
FROM new_employee e
JOIN new_employee m
ON e.manager_id = m.emp_id
JOIN new_employee mm
ON m.manager_id = mm.emp_id
WHERE mm.manager_id IS NULL;


-- =====================================================
-- Q13: Show managers who manage employees that also manage someone
-- (Manager → Employee → Someone)
-- =====================================================

SELECT DISTINCT m.name AS manager
FROM new_employee m
JOIN new_employee e
ON m.emp_id = e.manager_id
JOIN new_employee sub
ON e.emp_id = sub.manager_id;


-- =====================================================
-- End of Advanced Self Join Practice
-- =====================================================