insert into basket_c (id_c , fruit_c)
select rownum , fruit from (
    select fruit_a as fruit
    from basket_a
    union 
    select fruit_b
    from basket_b
);


select * from basket_c;