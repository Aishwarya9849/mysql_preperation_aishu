MAX() on empty set → returns NULL
limit on empty row -> Returns no row
# Write your MySQL query statement below
select max(salary) as SecondHighestSalary
from employee
where salary<(
    select max(salary)
    from employee
);

 not accepted in leetcode below code:

 solutions:
 1)SELECT (
    SELECT salary
    FROM employee
    ORDER BY salary DESC
    LIMIT 1,1
) AS SecondHighestSalary;

If inner query returns:
1 row → value returned
0 rows → NULL returned ✅
different cases of  subquery:
❌ Case 2: Subquery with IN
SELECT *
FROM employee
WHERE salary IN (
    SELECT salary FROM employee WHERE 1=0
);

👉 Inner query = empty set
👉 Result = no rows, NOT NULL ❌

❌ Case 3: Subquery in FROM
SELECT *
FROM (
    SELECT * FROM employee WHERE 1=0
) t;

👉 Output = empty table, not NULL ❌