-- 100 den geriye dogru 2 ser azalan sequence olustur
create sequence test_2ser increment by -2 start with 100 maxvalue 100;

select test_2ser.nextval from dual; -- 1 sonraki adimda kac oldugu 

select test_2ser.currval from dual; -- Son aldığın numara

drop sequence test_2ser;

-- colors tablosuna id kalonu ekle
-- bu id degeri uretebilmek icin sequence olustur
-- tum id degerleri sequence ile guncelle

select * from colors;

alter table colors add (id int);

create sequence colors_id increment by 1 start with 1;

update colors 
set id = colors_id.nextval
where 1=1;
