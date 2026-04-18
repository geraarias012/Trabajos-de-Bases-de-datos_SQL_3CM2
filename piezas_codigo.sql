drop database if exists piezasBD;
create database if not exists piezasBD;

use piezasBD;

create table if not exists piezas(
tipo varchar(2) not null,
modelo int not null,
descripcion varchar(45) not null,
precio decimal not null,
constraint pk_piezas primary key (tipo)
);

create table if not exists almacenes(
numero int not null,
descripcion varchar(45) not null,
direciion varchar(45) not null,
constraint pk_almacenes primary key (numero)
);

create table if not exists estanterias(
id varchar(3) not null,
id_almacenes int not null,
constraint pk_estanterias primary key (id),
constraint fk_almacenes_estanterias foreign key (id_almacenes) references almacenes(numero)
);

create table if not exists piezas_has_piezas(
id_piezas varchar(2) not null,
id_piezas2 varchar(2) not null, 
constraint pk_piezas_has_piezas primary key (id_piezas,id_piezas2),
constraint fk_piezas_piezas_has_piezas foreign key (id_piezas) references piezas(tipo),
constraint fk_piezas2_piezas_has_piezas foreign key (id_piezas2) references piezas(tipo)
);

create table if not exists detalles(
id_piezas varchar(2) not null,
id_estanterias varchar(3) not null,
cant_piezas int not null,
CONSTRAINT pk_detalles PRIMARY KEY (id_piezas, id_estanterias),
CONSTRAINT fk_piezas_detalles FOREIGN KEY (id_piezas) REFERENCES piezas(tipo),
CONSTRAINT fk_estanterias_detalles FOREIGN KEY (id_estanterias) REFERENCES estanterias(id)
);


