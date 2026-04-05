select p.product_id, 
if(sum(u.units) is null, 0,round(sum(u.units*p.price)/sum(u.units),2))  as average_price 
from prices p
left join unitssold u
on p.product_id=u.product_id 
and u.purchase_date between p.start_date and p.end_date
group by p.product_id;

also use :ROUND(
        IFNULL(SUM(u.units * p.price) / SUM(u.units), 0),
        2
    ) AS average_price
     
     -- IFNULL(expression, replacement_value)
-- =======================================================================================================
1075.sql

# Write your MySQL query statement below
select p.project_id, round(sum(e.experience_years)/count(p.project_id),2) as average_years
from project p
join employee e
on p.employee_id=e.employee_id
group by p.project_id;