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