# Write your MySQL query statement below
select r.contest_id, round(((count(r.contest_id)/(select count(*) from users))*100),2) as  percentage
from users u
join register r
on u.user_id=r.user_id
group by r.contest_id
order by percentage desc, r.contest_id;

first i have done join based on user_id and then grouped all contest_id and counted and 
we know the divisor is fixed that is total number of columns in user table, 
and now we should perform sorting based on percentage it is is tied then based on contest_id asc 
 
 ******** 
 ORDER BY column1, column2;
First by column1
If there is a tie → then by column2