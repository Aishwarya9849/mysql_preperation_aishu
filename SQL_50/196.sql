this is wrong:
DELETE FROM person 
WHERE id IN (
    SELECT p1.id 
    FROM person p1
    JOIN person p2
    ON p1.email = p2.email
    AND p1.id > p2.id
);
-- ======================================================
correct queries:
1)
DELETE FROM person
WHERE email IN (
    SELECT email FROM (
        SELECT email
        FROM person
        GROUP BY email
        HAVING COUNT(*) > 1
    ) temp
);

2)
# Write your MySQL query statement below
delete p1 from person p1
join person p2
on p1.email=p2.email
and p1.id>p2.id;
