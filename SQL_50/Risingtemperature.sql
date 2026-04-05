-- w1 table        w2 table
-- ---------       ---------
-- 1 | 20 | 10     1 | 20 | 10
-- 2 | 21 | 15     2 | 21 | 15
-- 3 | 22 | 20     3 | 22 | 20
-- 4 | 24 | 25     4 | 24 | 25
-- Write a solution to find all dates' id with higher temperatures compared to its previous dates (yesterday).

select  w1.id 
from weather w1
join weather w2
on w1.recordDate=DATe_add(w2.recordDate,Interval 1 day)
where w1.temperature>w2.temperature;
 -- =====================================================================
 👉 Sort by date first
👉 Then compare each row with the previous smaller date (after sorting)
👉 If current temp > previous temp → include current row

date | temp | prev_temp
------------------------
26   | t1   | NULL
29   | t2   | t1
30   | t3   | t2
31   | t4   | t3
id | value
-----------
1  | 10
2  | 20
3  | 15
4  | 25
SELECT 
    id,
    value,
    LAG(value) OVER (ORDER BY id) AS prev_value
FROM table_name;
id | value | prev_value
-----------------------
1  | 10    | NULL
2  | 20    | 10
3  | 15    | 20
4  | 25    | 15