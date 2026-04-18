use neptuno;

select * from categorias;

insert into categorias value (9,"Juguetes","Autos, Balones, etc. ");

select * from categorias c left join productos p on (c.id=p.categoria_id);

select * from categorias c left join productos p on (c.id=p.categoria_id) where p.categoria_id is null;

select * from productos p right join categorias c on (c.id=p.categoria_id);

select * from productos p right join categorias c on (c.id=p.categoria_id) where p.categoria_id is null;