create table uq_emp_orders as 
select 
    e.employee_id , e.first_name , e.last_name,
    o.order_date , o.freight , o.ship_city
from employees e , orders o
where e.country = 'UK' and e.employee_id = o.employee_id;

select * from uq_emp_orders;