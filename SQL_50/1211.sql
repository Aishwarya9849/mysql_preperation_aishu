-- After GROUP BY, all aggregate functions (COUNT, SUM, AVG) work on each group separately, not the entire table.
-- GROUP BY affects only the main query — NOT subqueries,
-- Step 1: Subqueries run FIRST
-- Step 2: GROUP BY runs
-- Step 3: But subquery result is SAME for all rows
-- GROUP BY → affects aggregates in SELECT
-- Subquery → independent unless correlated (depends on values from the outer query)
-- example:
----------------------------------------------------------------------
-- this is wrong for leetcode 1211:

select query_name, 
round(avg(rating/position),2) as quality,
 round(((select count() from queries where rating<3)/(select count() from queries))*100),2) as poor_query_percentage 
from queries group by query_name;
———————————————————————————
-- correct :
-- After GROUP BY, all aggregate functions (COUNT, SUM, AVG) work on each group separately, not the entire table.
SELECT 
    query_name,
    ROUND(AVG(rating / position), 2) AS quality,
    ROUND(
        SUM(rating < 3) * 100.0 / COUNT(*),
        2
    ) AS poor_query_percentage
FROM queries
GROUP BY query_name;