# Write your MySQL query statement below
select e.name 
from Employee emp 
join Employee e 
    on emp.managerId=e.id
group by e.id,e.name
having count(emp.department)>=5;