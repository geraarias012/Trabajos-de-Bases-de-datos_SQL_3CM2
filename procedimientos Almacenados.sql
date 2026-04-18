-- 2022670191
-- 3CM2
-- Gerardo Arias Magaña


use neptuno;

-- 1. Utilizando procedimientos indicar cuántos pedidos se realizaron en una fecha en particular
drop procedure if exists pedidosFecha;
delimiter //
create procedure pedidosFecha(in fecha date, out numPedidos int)
begin 
	select count(*) into numPedidos
    from pedidos p
    where fecha=p.fecha_pedido;
end//
delimiter ;

call pedidosFecha("1996-07-08",@numPedidos);
select(@numPedidos);

-- 2. Realizar un procedimiento que permite insertar un producto en la tabla productos

drop procedure if exists agregarProducto;
delimiter //
create procedure agregarProducto(in id int, in producto varchar(45), in provedor int, in categoria int,
in cantidad varchar(45), in precio decimal, in unidadesE smallint, in unidadesP smallint, in nivel int, in suspendido tinyint(1))
begin 
	insert into productos 
    values(id,producto,provedor,categoria,cantidad,precio,unidadesE,unidadesP,nivel,suspendido);
end//
delimiter ;

call agregarProducto(78,"Leche deslactosada",15,4,"12 - bot 1L",23,26,2,15,0);
select * from productos;

-- 3. Un procedimiento que incremente un porcentaje especificado a una categoria en particular

drop procedure if exists aumentarPrecio;
delimiter //
create procedure aumentarPrecio(in porcentaje float, in categoria int)
begin 
    update productos set precio_unidad=precio_unidad*(1+porcentaje)
    where categoria=categoria_id;
end//
delimiter ;

call aumentarPrecio(0.1,4);
select * from productos where categoria_id=4;