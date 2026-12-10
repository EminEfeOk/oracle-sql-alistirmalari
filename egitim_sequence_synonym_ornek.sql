select * from konum;

create sequence sq_konum increment by 1 start with 10;

insert into konum(konum_id, konum_adi, il_kodu)
values (sq_konum.nextval ,'Mecidiyekoy', 34);

drop sequence sq_konum;

create synonym sube for mudurluk_sube;

select * from sube;

drop synonym sube;

create public synonym sube for mudurluk_sube; -- baska user da ulasabilsin diye

drop public synonym sube;