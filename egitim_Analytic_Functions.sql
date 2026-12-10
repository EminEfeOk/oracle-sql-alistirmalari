select dept_id , sum(maas) as toplam_maas
from personel 
group by dept_id
order by 1;

select ad , soyad , dept_id , maas,sum(maas) over(partition by dept_id) as toplam_maas
from personel 
order by dept_id;

select ad , maas,
    sum(maas) over() as toplam_maas,
    avg(maas) over() as ort_maas
from personel 
order by 1;

select ad,
       maas,
       (select sum(maas) from personel) AS toplam_maas -- alt sorgu ile boyle olur
from personel;

select ad, dept_id , maas ,
    sum(maas) over(partition by dept_id) as toplam_maas,
    round(avg(maas) over(partition by dept_id),2) as ort_maas,
    max(maas) over(partition by dept_id) as max_maas,
    min(maas) over(partition by dept_id) as min_maas,
    count(maas) over(partition by dept_id) as maas_sayisi
from personel
order by 2;

select ad ,  dept_id , unvan, maas, 
    sum(maas) over(partition by dept_id, unvan) as toplam_maas -- group by daki gibi 2 tane koyulabilir
from personel 
order by dept_id,unvan;

-- sirayla personel_idlerin maaslarini toplar mesela 1 de 2100 maas ken 6 da (1+2+3+4+5+6) 21000 maas oluyor 
select personel_id, ad, maas, 
    sum(maas) over(order by personel_id) as toplam_maas
from personel 
order by 1;  

select personel_id, ad, dept_id, maas, 
    sum(maas) over(partition by dept_id order by personel_id) as toplam_maas
from personel 
order by 3,1;  