select ad, giris_tarihi ,
    giris_tarihi + to_yminterval('02-03') int_tarihi, -- ILERI ALIMI
    giris_tarihi - to_yminterval('02-03') int_tarihi2 -- geri alimi
from personel
where giris_tarihi is not null and unvan = 'MÜDÜR';

select ad ,
    to_char(giris_tarihi, 'dd.mm.yy hh24:mi:ss') giris1,
    to_char((giris_tarihi + to_dsinterval('10 10:10:10')), 'dd.mm.yy hh24:mi:ss') giris2 -- 10 gun 10 saat 10 dk 10 sny ekleme
from personel 
where giris_tarihi is not null;

select ad , soyad , giris_tarihi,
    extract (year from giris_tarihi) yil,
    extract (month from giris_tarihi) ay,
    extract (day from giris_tarihi) gun
from personel;

select systimestamp,
    extract (hour from systimestamp) saat,
    extract (timezone_hour from systimestamp) tz_saat,
    extract (timezone_region  from systimestamp) tz_region
from dual;