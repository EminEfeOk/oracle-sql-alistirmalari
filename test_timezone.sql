select current_date ,
 current_timestamp , -- zaman bolgesi var
 localtimestamp -- zaman bolgesi yok
 from dual;

alter session set time_zone = '-3:00';

alter session set time_zone = 'EUROPE/ISTANBUL';

create table zaman_ornek (
    zaman1 timestamp with time zone,
    zaman2 timestamp with local time zone,
    zaman3 date
);

insert into zaman_ornek 
values (current_date, current_timestamp + 2, sysdate);

select * from zaman_ornek;

commit;

create table uyarici (
    uyarici_id number,
    uyarici_araligi interval year(3) to month -- year(3) 3 haneli hassasiyetle tutar 1000 gibi seyleri yazmayi engeller
);

insert into uyarici
values (1, interval '6' month); -- 6 ay ekler

insert into uyarici
values (2, interval '-3' month);  -- 3 ay cikar

insert into uyarici
values (3, interval '100' year(3)); -- 100 yil ekle

insert into uyarici
values (4,'50-10'); -- 50 yil 10 ay ekle 

insert into uyarici
values (5,'-1-2'); -- 1 yil 2 ay azalt

select trunc(sysdate) simdiki_zaman,
        uyarici_araligi,
        trunc(sysdate + uyarici_araligi) uyari_zamani
from uyarici;

ALTER SESSION SET NLS_DATE_FORMAT = 'DD.MM.YYYY'; -- mevcut oturumundaki tarihlerin varsayılan görüntülenme biçimini değiştirmek

create table sure_asimi (
    sure_id int,
    sure_araligi interval day(2) to second
);

insert into sure_asimi
values (1, '90 00:00:00'); -- gun saat:dk:saniye

insert into sure_asimi
values (2, interval '6 03:30:16' day to second); -- gun saat:dk:saniye


select trunc(sysdate) simdiki_zaman,
        sure_araligi,
        trunc(sysdate + sure_araligi) sure_zamani
from sure_asimi;

create table interval_ornek(
    sure interval year(3) to month
);

insert into interval_ornek
values('10-02');

select sysdate , sure ,
    sysdate + sure sonus1,
    sysdate + to_yminterval('10-02') sonus2,
    add_months(sysdate, 122) sonus3
from interval_ornek;
