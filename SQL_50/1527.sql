two solutions
1)
select * from patients
where conditions like '%DIAB1%'  or conditions like '% DIAB1%';
2)
select * from patients
where conditions regexp '(^| )DIAB1';