create database pedidos;

use pedidos;

create table if not exists personas(
id int not null primary key,
apellido varchar(45) not null,
nombre varchar(45) not null,
direccion varchar(45),
ciudad varchar(45)
);
create table if not exists ordenes(
id int not null auto_increment,
num_orden varchar(10),
personas_id int not null,
primary key (id, personas_id),
foreign key (personas_id) references personas(id)
);
insert into personas values(1,"Hasen","Ola","Timoteivn 10","Sandnes"),
(2,"Svendson","Tove","Borgvn 23","Sandnes"),
(3,"Pettersen","Kari","Storgt 20","Stavanger"),
(4,"Hernandez","Julia","Centro","Guadalupe");
select * from personas;
delete from personas;

insert into ordenes(num_orden,personas_id) values("77895",3),("44678",3),("22456",2),("24562",1);
select * from ordenes;
/*delete from ordenes;*/


