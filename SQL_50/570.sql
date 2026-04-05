-- # Write your MySQL query statement below
-- this explained me to use aggregate funtions not only with select but also with having!
select e.name
from employee e
join employee e2
on e.id=e2.managerid
group by e.name, e.id
having count(e.id)>=5;
