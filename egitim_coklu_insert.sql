insert into ceza_bilgi
select personel_id , 'uzmanlar haksiz yere isyan etti',
    sysdate, sysdate + 10
from personel
where unvan = 'UZMAN';

select * from ceza_bilgi;

select * from personel_izinleri;

insert into personel_izinleri
select personel_id , 1 , sysdate + 1, sysdate+3 ,null ,null
from personel where unvan = 'MÜDÜR';

create table personel_bordro
(
    personel_id number,
    maas number,
    prim number
);

insert into personel_bordro(personel_id,maas,prim)
select personel_id, maas , prim from personel;

-- insert all

create table personel_sicil as select personel_id, ad, soyad from personel where 1=0;
create table personel_maas as select personel_id, maas, prim from personel where 1=0;

insert all
    into personel_sicil values (personel_id, ad, soyad)
    into personel_maas values (personel_id, maas, prim)
select ad, soyad, personel_id, maas, prim 
from personel 
where unvan = 'UZMAN';

-- sartli

create table personel_uzman as select personel_id, ad, soyad, maas, unvan from personel where 1=0;
create table personel_yonetici as select personel_id, ad, soyad, maas, unvan from personel where 1=0;

insert all
    when unvan = 'UZMAN' then
        into personel_uzman values (personel_id, ad, soyad, maas, unvan)
    when unvan in ('MÜDÜR','GRUP MÜDÜRÜ') then
        into personel_yonetici values (personel_id, ad, soyad, maas, unvan)
select ad, soyad, personel_id, maas, unvan
from personel;

-- ayni sorgu insert all olmadan
insert into personel_yonetici
select personel_id, ad, soyad,  maas, unvan
from personel
where unvan in ('MÜDÜR','GRUP MÜDÜRÜ');

-- insert first
insert first
    when maas <= 3000 then -- bu sarti karsiliyan digerine vermez
        into dusuk_maas values (personel_id, ad, soyad, maas)
    when maas between 3000 and 5000 then -- yani 3000 degeri gelmeyecek ama all kullansak ikisinede 3000 gelir
        into orta_maas values (personel_id, ad, soyad, maas)
    else
        into yuksek_maas values (personel_id, ad, soyad, maas)
select personel_id, ad, soyad, maas
from personel;

-- dikey insert
create table bilgiler (
    personel_id number,
    kod int,
    aciklama varchar2(100),
    deger varchar2(100)
);

insert all 
    into bilgiler values (personel_id, 1,'Adi-Soyadi', ad||' '|| soyad)
    into bilgiler values (personel_id, 2,'Unvan', unvan)
    into bilgiler values (personel_id, 3,'maas', to_char(maas))
    into bilgiler values (personel_id, 4,'semt', semt)
    into bilgiler values (personel_id, 5,'giris_tarihi', to_char(giris_tarihi, 'dd.mm.yyyy'))
select * from personel;

-- Merge
-- sadece uzman ve muhendis olan personel tablosu
create table prs1 as 
select personel_id, ad, soyad, maas , unvan from personel where unvan in ('MÜHENDİS', 'UZMAN');

-- sadece mudur uzman ve muhendis olan personel tablosu
create table prs2 as 
select personel_id, ad, soyad, maas , unvan from personel where unvan in ('MÜHENDİS', 'UZMAN', 'MÜDÜR');

-- mudur harici personele %5 zam yapiliyor
update prs2 set maas = maas * 1.05 where unvan != 'MÜDÜR';

-- 2 tablo prs1 uzerinden merge ediliyor

merge into prs1 p1
using prs2 p2
    on (p1.personel_id = p2.personel_id)
when matched then
    update set p1.maas = p2.maas
    delete where maas > 5000
when not matched then
    insert (personel_id, ad, soyad, maas , unvan)
    values (p2.personel_id, p2.ad, p2.soyad, p2.maas , p2.unvan);
