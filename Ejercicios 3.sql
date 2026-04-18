-- 2022670191
-- 3CM2
-- Gerardo Arias Magaña


/*1. Listado de proveedores de los productos que no hay existencias
(proveedor	telefono	producto	precio_unidad	cantidad_por_unidad) */

select concat(p.contacto," / ",p.empresa) proveedor, p.telefono, pr.producto, pr.precio_unidad, pr.cantidad_por_unidad
from proveedores p
right join productos pr on(p.id=pr.proveedor_id)
where pr.unidades_existencia=0;

/*2. Listado de productos que no han sido pedidos durante el último trimestre de 1997*/

create view aux1997 as
select * from pedidos p
join detalles d on(p.id=d.pedido_id)
where year(fecha_pedido)=1997 and month(fecha_pedido)>9;

select producto 
from productos p
left join aux1997 a on(p.id=a.producto_id)
where a.producto_id is null;

/*3. Clientes que no han realizado ningún pedido durante el último año (de los años registrados en la BD)*/

create view auxUltimoAnio as
select * from pedidos
where year(fecha_pedido)=1998 or (year(fecha_pedido)=1997 and month(fecha_pedido)>4) or (year(fecha_pedido)=1997 and month(fecha_pedido)=5 and day(fecha_pedido)>5);

select c.codigo, c.empresa 
from auxUltimoAnio a
right join clientes c on(a.cliente_id=c.id)
where a.cliente_id is null;