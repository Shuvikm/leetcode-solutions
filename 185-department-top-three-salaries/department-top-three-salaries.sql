
select department,employee,salary from
(select e.name as Employee,d.name as Department,departmentId,salary,
dense_rank()over(partition by departmentId order by salary desc) as rnk
from Employee e join Department d on e.departmentId=d.id) k
where rnk<=3;