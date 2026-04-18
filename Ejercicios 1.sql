-- Gerardo Arias Magaña 2022670191 3CM2

create view aux as
select p.id, cargo+sum(d.precio_unidad*(1-d.descuento)*d.cantidad) monto from detalles d
join pedidos p on(d.pedido_id=p.id)
group by p.id;

/* MOSTRAR QUIENES SON LOS MEJORES CLIENTES DE 1998 */
use neptuno;

select c.codigo, c.empresa, sum(a.monto) importe, count(p.id) cuenta 
from clientes c 
join pedidos p on (p.cliente_id=c.id)
join aux a on (a.id=p.id) 
where year(fecha_pedido)=1998 
group by c.id
order by 3 desc
limit 5;

/* MOSTRAR LOS MONTOS DE LOS PEDIDOS ENCOLUMNADOS POR MES CONSIDERANDO EL CARGO + EL IMPORTE
DONDE IMPORTE SE OBTIENE DE LA TABLA DETALLES (precio_unidad * cantidad * (1 - descuento)*/

select year(p.fecha_pedido) fecha,
sum(case when month(p.fecha_pedido)=1 then a.monto else 0 end) "Enero",
sum(case when month(p.fecha_pedido)=2 then a.monto else 0 end) "Febrero",
sum(case when month(p.fecha_pedido)=3 then a.monto else 0 end) "Marzo",
sum(case when month(p.fecha_pedido)=4 then a.monto else 0 end) "Abril",
sum(case when month(p.fecha_pedido)=5 then a.monto else 0 end) "Mayo",
sum(case when month(p.fecha_pedido)=6 then a.monto else 0 end) "Junio",
sum(case when month(p.fecha_pedido)=7 then a.monto else 0 end) "Julio",
sum(case when month(p.fecha_pedido)=8 then a.monto else 0 end) "Agosto",
sum(case when month(p.fecha_pedido)=9 then a.monto else 0 end) "Septiembre",
sum(case when month(p.fecha_pedido)=10 then a.monto else 0 end) "Octubre",
sum(case when month(p.fecha_pedido)=11 then a.monto else 0 end) "Noviembre",
sum(case when month(p.fecha_pedido)=12 then a.monto else 0 end) "Deciembre"
from aux a
join pedidos p on(p.id=a.id)
group by year(fecha_pedido);

/*MOSTRAR CUÁNTAS VECES HAN SIDO PEDIDOS LOS PRODUCTOS
DURANTE 1997, AGRUPADO POR LA CATEGORÍA Y EL PAÍS DEL PROVEEDOR */

select c.categoria, pr.pais, count(d.cantidad) cantProductos
from detalles d 
join pedidos p on (p.id=d.pedido_id) 
join productos pt on (d.producto_id=pt.id) 
join proveedores pr on (pt.proveedor_id=pr.id) 
join categorias c on (pt.categoria_id=c.id)
where year(p.fecha_pedido)=1997 
group by 1,2;
