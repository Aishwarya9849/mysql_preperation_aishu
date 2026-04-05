# Write your MySQL query statement below
select p.product_id, round(
    ifnull(sum(u.units*p.price)/sum(u.units),0),2) as average_price
from  Prices p
left join UnitsSold u
on p.product_id = u.product_id 
where u.purchase_date between p.start_date and p.end_date  
group by p.product_id;

-- the above one is wrong :Your LEFT JOIN behaves like INNER JOIN, LEFT JOIN keeps unmatched rows (NULLs)
-- But WHERE filters rows after JOIN
# Write your MySQL query statement below
select p.product_id, round(
    ifnull(sum(u.units*p.price)/sum(u.units),0),2) as average_price
from  Prices p
left join UnitsSold u
on p.product_id = u.product_id 
and  u.purchase_date between p.start_date and p.end_date  
group by p.product_id;
-- ========================================================================
-- Next question 1070
-- my solution:
select product_id, year as first_year, quantity, price
from sales
group by product_id 
having min(year); 
-- this is wrong 
-- group by product_id
--👉 You are selecting:
-- year, quantity, price,But they are not aggregated ❌
-- HAVING needs a condition, like:HAVING MIN(year) = something
-- Correct Approach 👉 We must: Find min(year) per product, Join back to get full row
-- “To get full row of MIN/MAX → use subquery + join”
select  s.product_id, s.year as first_year,s.quantity ,s.price
from sales s
join 
  (select product_id, min(year) as min_year
    from sales
    group by product_id
  ) t
on s.product_id=t.product_id and s.year=t.min_year
-- ======================================================================
-- another type of solution unsing self-join
-- LEFT JOIN → NULL only when ZERO matches exist, 
-- If AT LEAST ONE match is TRUE → row is matched (NOT NULL)
-- If NO matches are TRUE → row becomes NULL (in LEFT JOIN)
| product_id | year |
| ---------- | ---- |
| 1          | 2018 |
| 1          | 2019 |
For (1, 2018)
Compare with (1,2018) → ❌
Compare with (1,2019) → ❌
👉 No match found ❌
For (1, 2019)
Compare with (1,2018) → ✅
👉 Match found
| s1.product_id | s1.year | s2.product_id | s2.year |
| ------------- | ------- | ------------- | ------- |
| 1             | 2018    | NULL          | NULL    |
| 1             | 2019    | 1             | 2018    |
--===========================================
select  s.product_id, s.year as first_year,s.quantity ,s.price
from sales s
left join sales s2
on s.product_id=s2.product_id and s.year>s2.year
where s2.product_id is null;
