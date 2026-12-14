# Write your MySQL query statement below
select max(SecondHighestSalary) as SecondHighestSalary from
(select salary as SecondHighestSalary,dense_rank() over(order by salary desc) as rnk
from Employee) e 
where rnk=2;