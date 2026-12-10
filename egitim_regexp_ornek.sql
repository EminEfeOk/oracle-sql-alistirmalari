-- icerisinda AS gecenler
select * from personel
where ad like '%AS%';

-----------------------------

select * from personel
where regexp_like(ad, 'AS');

-- B ile baslayan
select * from personel 
where ad like 'B%';

-----------------------------

select * from personel 
where regexp_like(ad, '^B');

-- S ile biten
select * from personel 
where ad like '%S';

------------------------------

select * from personel 
where regexp_like (ad , 'S$');

-- ilk harfi S 3. harfi R olan

select * from personel 
where ad like 'S_R%';

select * from personel 
where regexp_like(ad, '^S.R');

-------------------------------------------------
-- ismi y ile biten
select * from personel 
where regexp_like(ad, 'y$', 'i');

-- 2. harfi s veya r veya m olan
select * from personel 
where regexp_like(ad, '^.[SRM]');

-- ilk harfi m veya n olan 
select * from personel 
where regexp_like(ad, '^m|^n','i')
order by ad;

select * from personel 
where regexp_like(ad, '^[mn]','i')
order by ad;


--------------------------
-- A harfinin bulundugu ilk pozisyon
select ad,
regexp_instr(ad, 'A') pos_regex,
instr(ad,'A') pos_instr
from personel;

-- ilk buyuk harfin pozisyonu bulma
select regexp_instr('oracle Ogreniyorum', '[A-Z]') from dual; 
-- 4. kelimenin pozisyonu
select regexp_instr('500 oracle parkway, redwood shores, ca', '[^ ]+', 1,4) from dual; 
-- 2. karakterden sonra e harfini 2. kez bulan 
select regexp_instr('Regular Expressions', 'e',2,2,0,'i') from dual; 
-- 532 nin 5 i bulur
select regexp_instr('+90-532-504-32-32', '[0-9]{3}',1,1) from dual; 

select substr('+90-532-504-32-32' ,regexp_instr('+90-532-504-32-32', '[0-9]{3}',1,1), 3) from dual; -- 532 almak icin

select regexp_instr('Urun Kodlari: A1234 B4567 C7890', '[0-9]',1,3) from dual; -- tek rakam 3 bulur

select regexp_instr('Urun Kodlari: A1234 B4567 C7890', '[0-9]+',1,3) from dual; -- grup rakam 7 bulur

select substr('https://www.dbhunter.net/index.html', regexp_instr('https://www.dbhunter.net/index.html', '\W',1,3,1), 
regexp_instr('https://www.dbhunter.net/index.html', '\W',1,5))
from dual;
select  regexp_instr('https://www.dbhunter.net/index.html', 'www\.[a-z]+\.[a-z]+') from dual;

-- substr
-- 2.karakterden sonraki 2 karakteri 
select ad, substr(ad,2, 2) str1, regexp_substr(ad, '..' , 2) str2
from personel;
-- ilk kelime dondurur
select regexp_substr('Oracle sql 2026', '[A-Za-z]+') from dual; -- Oracle gelir [A-Z]+ derse O gelir sadece
select regexp_substr('Oracle sql 2026', '[A-Z]+',1,1,'i') from dual;
select regexp_substr('Oracle sql 2026', '[a-z]+',1,1,'i') from dual;
-- 3. kucuk harfli kelimeyi dondurur
select regexp_substr('one two three four five', '[a-z]+',1,3) from dual; -- [A-Z]+ yazsak hic bisey bulamazdi(null) doner
select regexp_substr('one tWo Three fOUr five', '[A-Z]+',1,3) from dual; -- OU doner
-- 12345 dondurur
select regexp_substr('Siparis no: 12345 siparis miktari: 158.92', '[0-9]+') from dual;
select regexp_substr('Siparis no: 12345 siparis miktari: 158.92', '[0-9]') from dual; -- 1 bulur
select regexp_substr('Siparis no: 12345 siparis miktari: 158.92', '[0-9]+',1,3) from dual; -- 92 bulur

select regexp_substr('Hello world, HELLO WORLD', 'hello', 1,2,'i') from dual; -- 2.hello bulan
-- 2 virgul arasi
select regexp_substr('500 Oracle Parkway, Redwood Shores, CA', ',[^,]+,') from dual; -- , Redwood Shores, cikti 

select regexp_substr('Sirket: Telco, E-mail: user@telco.com',
 '[A-Za-z0-9._%+-]+@[A-Za-z0-9._]+\.[A-Za-z]{2,}') from dual;  -- email verir {2,} en az 2 veya daha fazla

 select regexp_substr('Biz regex fonksiyonlari ogreniyoruz', '[[:alpha:]]+',1,3) from dual; -- 3. kelimeyi dondurur

select regexp_replace('ORACLE SQL', 'SQL','PL/SQL') as result from dual;

select regexp_replace('i am learning    ORACLE SQL', '\s+',' ') as result from dual; -- birden fazla boslugu tek bosluk yapar

select regexp_replace('Siparis no: 12345 siparis miktari: 158.92', '[0-9]', '') from dual; -- sayilari siler

select regexp_replace('hello, world! this is a test.', '[[:punct:]]', '') from dual; -- noktalama isaretleri siler


select ad,
    replace(ad, 'A','X') a1,
    regexp_replace(ad, 'A','X') a2,
    translate(ad, 'ABC', '***') b1,
    regexp_replace(ad, '[ABC]','*') b2,
    translate(ad, 'ABC', 'xyz') c1, -- a yerine x b yerine y c yerine z 
    regexp_replace(ad, '[ABC]','xyz') c2, -- yapamaz a b c yerine xyz gelir
    regexp_replace(ad, 'AN$','*') d1, -- translate yapamaz AN ile biteni * yapar
    regexp_replace(ad, '^ME','*') d2 -- ME ile baslayani * yapar
from personel;

select regexp_count('an apple cost 50 cent, a banana cost 10 cent', '\d+') result from dual;
