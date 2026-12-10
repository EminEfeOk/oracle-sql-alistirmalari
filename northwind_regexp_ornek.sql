-- ard arda 2 tane e olan 
select contact_name from customers
where regexp_like (contact_name, 'e{2}', 'i');

select contact_name from customers 
where regexp_like(contact_name, 'ez$|ng$','i');

select contact_name from customers 
where lower(contact_name) like '%ez' or lower(contact_name) like '%ng';

select contact_name,
    regexp_instr(contact_name, '[ae]',1,1,0,'i') pos -- ilk 1 nereden basladigi 2. 1 kacinci esleneni bulmak istedigimiz 0 eslesmenin baslangic degeri
from customers; 

select address,
    regexp_instr(address, '[0-9]+')
from customers;

select distinct contact_title, regexp_count(contact_title,'[aeiou]',1,'i')
from customers; -- sesli harf sayisi