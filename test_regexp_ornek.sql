select telefon_no , regexp_substr(telefon_no, '^[0-9]{3}-[0-9]{3}-[0-9]{2}-[0-9]{2}$') str1
from telefon
where regexp_like(telefon_no, '^[0-9]{3}-[0-9]{3}-[0-9]{2}-[0-9]{2}$');

select email, regexp_substr(email, '@([^ ]+)',1,1, null ,1)
from customer_email;

select regexp_substr('Bugunun tarihi: 19-02-2025', '[0-9]{4}')
from dual;
select regexp_substr('Bugunun tarihi: 19-02-2025', '[0-9]+',1,3)
from dual;

select email, regexp_replace(email, '@([^ ]+)', '')
from customer_email;


select email, regexp_count(email, '[WXQ]',1,'i')
from customer_email;

select email, regexp_count(email, '[WXQwxq]')
from customer_email;

select email, regexp_count(email, 'w|x|q',1,'i')
from customer_email;