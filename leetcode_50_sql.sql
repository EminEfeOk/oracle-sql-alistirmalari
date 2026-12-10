-- Select

-- 1757 recyclable and low fat products
SELECT product_id 
FROM products
WHERE 1=1
    AND low_fats = 'Y'
    AND recyclable = 'Y';

-- 584 find customer referee
select name
from customer
where referee_id != 2 or referee_id is null; -- not referee_id != 2 null degerleri getirmiyor

-- 595 big countries 

select name , population , area
from world
where area >= 3000000 or population >= 25000000;

-- 1148 Article Views I

select distinct author_id as id
from views
where author_id = viewer_id
order by 1;

-- 1683. Invalid Tweets

select tweet_id   
from tweets
where length(content) > 15;

-- basic Join (joinlerle birlikte grup fonksiyonu eklenince sorun yasiyorum daha cok tekrar )

-- 1378. Replace Employee ID With The Unique Identifier
select eu.unique_id, e.name
from employees e left join employeeuni eu
    on e.id = eu.id; 

-- 1068. Product Sales Analysis I

select p.product_name , s.year , s.price
from sales s , product p 
where s.product_id = p.product_id;

-- 1581. Customer Who Visited but Did Not Make Any Transactions

-- onemli zorlandim sorgulardan biri tekrar yap

-- left join yapip  nulllari getir onlari say

select customer_id , count(*) as count_no_trans
from visits v left join transactions t
    on v.visit_id = t.visit_id
where t.visit_id is null
group by customer_id 
order by 1;

-- 197. Rising Temperature

select w.id
from weather w inner join weather we
    on w.recorddate = we.recorddate + 1
where w.temperature > we.temperature;  

-- 1661. Average Time of Process per Machine
-- guzel soru buna da tekrar bak 
select a.machine_id,
        Round(AVG(ac.timestamp - a.timestamp),3) as processing_time
from activity a  inner join activity ac
    on  a.machine_id = ac.machine_id and a.process_id = ac.process_id
where 1=1
    and a.activity_type = 'start'
    and ac.activity_type = 'end'
GROUP BY a.machine_id
order by 1;

-- 577. Employee Bonus

select name, bonus 
from employee e left join bonus b
    on e.empid = b.empid
where bonus < 1000 or bonus is null;

-- 1280. Students and Examinations

-- count(*) ile count(e.subject_name) farkina bak joinleri birden fazla sartla eslestirmede sorun yasadim buna tekrar don

select s.student_id , student_name , su.subject_name, count(e.subject_name) as attended_exams
from students s cross join subjects su
    left join  examinations e
    on e.student_id = s.student_id
    and su.subject_name = e.subject_name
group by s.student_id , student_name , su.subject_name
order by 1;

-- 570. Managers with at Least 5 Direct Reports

select e.name 
from employee e, employee em
where e.id = em.managerid
group by e.name , e.id
having count(*) >= 5;

-- 1934. Confirmation Rate
-- tekrar bak 
select s.user_id,
    round(count(case when c.action = 'confirmed' then 1 end) / count(*),2) as confirmation_rate
from signups s left join confirmations c
    on s.user_id = c.user_id
group by s.user_id;

-- 620. Not Boring Movies

select id, movie, description ,rating
from cinema c
where not exists (
    select 1
    from cinema ci
    where c.id = ci.id and (description = 'boring' or mod(id,2) = 0)
)
order by 4 desc;

-- 1251. Average Selling Price 

-- tekrar bak bu soruya onemli 
select p.product_id ,  NVL(ROUND(SUM(units * price) / NULLIF(SUM(units), 0), 2), 0) as average_price 
from prices p left join unitssold u
    on p.product_id = u.product_id and purchase_date between start_date and end_date
group by p.product_id;

-- 1075. Project Employees I

select project_id , round(avg(e.experience_years),2) as average_years
from employee e right join project p
    on e.employee_id = p.employee_id
group by project_id;

-- 1633. Percentage of Users Attended a Contest

select contest_id, round((count(r.user_id) / (select count(*) as count_u from users) * 100),2) percentage
from register r left join users u
    on r.user_id = u.user_id
group by contest_id
order by 2 desc , 1 ;

-- 1211. Queries Quality and Percentage

select query_name , round(avg(rating / position),2) as quality,
    round (avg(case 
        when rating < 3 then 1
        else 0
    end) * 100 , 2) as poor_query_percentage
from queries 
group by query_name;

-- 1193. Monthly Transactions I

select to_char(trans_date, 'YYYY-MM') as month,
    country , count(*) as trans_count,
    sum(
        case 
            when state = 'approved' then 1
            else 0
        end
    ) as approved_count,
    sum (amount) as trans_total_amount,
    sum(case 
        when state = 'approved' then amount
        else 0
    end) as approved_total_amount
from transactions
group by to_char(trans_date, 'YYYY-MM'), country
order by 1;

-- 1174. Immediate Food Delivery II

select round(
sum(
    case
        when order_date = customer_pref_delivery_date then 1
        else 0
    end
) / count(*) * 100 ,2) as immediate_percentage
from delivery
where (customer_id,order_date) in (
    select customer_id , min(order_date)
    from delivery
    group by customer_id
);

-- 550. Game Play Analysis IV

with first_date as(
    select player_id , min(event_date) as first_date
    from activity
    group by player_id
)

select  
round(sum(case 
    when a.event_date = f.first_date + 1 then 1
    else 0
end) / count(distinct a.player_id), 2)as fraction
from activity a , first_date f
where a.player_id = f.player_id;

-- 2356. Number of Unique Subjects Taught by Each Teacher

select teacher_id, count(distinct subject_id) as cnt
from teacher 
group by teacher_id;

-- 1141. User Activity for the Past 30 Days I

select to_char(activity_date,'YYYY-MM-DD') as day , count(distinct user_id) as active_users
from activity 
where activity_date between to_date('2019-07-27' , 'YYYY-MM-DD') - 29 and to_date('2019-07-27', 'YYYY-MM-DD')
group by activity_date;

-- 1070. Product Sales Analysis III

with first_year as (
    select product_id , min(year) as fy
    from sales
    group by product_id 
)
select s.product_id , f.fy as first_year , s.quantity , s.price
from sales s , first_year f
where s.product_id = f.product_id and s.year = f.fy;

-- 596. Classes With at Least 5 Students

with std as (
    select class ,  count(*)
    from courses
    group by class
    having count(*) >= 5
)

select distinct c.class
from courses c , std s
where c.class = s.class;

-- 1729. Find Followers Count

select user_id, count(*) as followers_count
from followers
group by user_id
order by 1;

-- 619. Biggest Single Number

with b_s_num as (
    select num
    from mynumbers  
    group by num
    having count(num) = 1
)
select max(b.num) as num
from mynumbers m , b_s_num b
where m.num = b.num;

-- 1045. Customers Who Bought All Products

select customer_id 
from customer c ,product p
where c.product_key = p.product_key
group by customer_id
having count(distinct c.product_key) = (select count(*) from product);


--Advanced Select and Joins

-- 1731. The Number of Employees Which Report to Each Employee

select e.employee_id , e.name ,
    sum(case
        when e.employee_id = em.reports_to then 1
        else 0
    end) as reports_count,
    round(avg(case
        when e.employee_id = em.reports_to then em.age
        else 0
    end)) as average_age
from employees e , employees em
where e.employee_id = em.reports_to
group by e.employee_id , e.name
order by 1;

-- 1789. Primary Department for Each Employee -- tekrar bak 

select employee_id , department_id 
from employee
where primary_flag = 'Y'
union all 
select employee_id, min(department_id) as department_id
from employee
group by employee_id
having count(*) = 1;

-- 610. Triangle Judgement

select x , y, z , case
    when x + y <= z then 'No'
    when x + z <= y then 'No'
    when z + y <= x then 'No'
    else 'Yes'
end as triangle
from triangle;

-- 180. Consecutive Numbers

select distinct lo.num as ConsecutiveNums 
from logs l, logs lo , logs lg
where 1=1
    and lo.num = l.num 
    and lo.num = lg.num
    and (l.id = lo.id + 1 and l.id = lg.id + 2);

-- 1164. Product Price at a Given Date

with prod as (
    select product_id , max(change_date) as change_date 
    from products
    where change_date <= to_date('2019-08-16', 'YYYY-MM-DD')
    group by product_id
), product_d as (
    select distinct product_id
    from products
)
select  d.product_id , case
    when pr.change_date is not null then p.new_price
    else 10 
    end as price 
from product_d d left join prod pr
    on d.product_id = pr.product_id 
    left join products p
    on p.product_id = pr.product_id and p.change_date = pr.change_date;

-- 1204. Last Person to Fit in the Bus
with qu as(
select q1.person_name,
       q1.turn,
       SUM(q2.weight) as total_weight
from queue q1, queue q2
where q1.turn >= q2.turn
group by q1.person_name, q1.turn
having SUM(q2.weight) <= 1000
), qu_max as (
    select max(qu.turn) as turn
    from queue q ,qu
    where q.turn = qu.turn 
)
select person_name 
from queue q , qu_max qm
where q.turn = qm.turn;

-- 1907. Count Salary Categories

select 'Low Salary' as category,
count(*) as accounts_count 
from accounts
where income < 20000

union all

select 'Average Salary' as category,
count(*) as accounts_count
from accounts
where income between 20000 and 50000

union all

select 'High Salary' as category,
count(*) as accounts_count
from accounts
where income > 50000;

-- Subqueries
--1978. Employees Whose Manager Left the Company

