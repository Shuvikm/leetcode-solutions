# Write your MySQL query statement below
select i.customer_number
from Orders o join Orders i on o.customer_number=i.customer_number
group by o.customer_number order by count(i.customer_number)/2 desc limit 1;