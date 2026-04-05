# Write your MySQL query statement below
select x,y,z,
 case
    when x+y>z
    and x+z>y
    and y+z>x
    then 'Yes'
    else 'No'
  end as triangle
from Triangle;
-- ========================
case syntax example:
CASE
    WHEN condition1 THEN result1
    WHEN condition2 THEN result2
    ELSE result3
END