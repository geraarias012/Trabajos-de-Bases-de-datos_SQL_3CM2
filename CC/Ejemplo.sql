create database tiposDatos;

use tiposDatos;

drop table tipos;

create table tipos(
id int not null primary key,
nombre varchar(20) not null,
descripcion varchar(50) not null
);

insert into tipos(id,nombre,descripcion) values(1,"int","Numerico sin decimales");

select * from tipos;