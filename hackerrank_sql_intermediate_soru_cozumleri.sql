SELECT sku ,product_name 
from product p
where not EXISTS (
    SELECT 1 
    from invoice_item i
    where p.id = i.product_id
)
order by 1;

select c.customer_name , to_char(i.total_price,'9999D000000')
from customer c right join invoice i
    on c.id = i.customer_id
where i.total_price < (
    select round((avg(total_price) * 0.25),3)
    from invoice
)
order by 1;