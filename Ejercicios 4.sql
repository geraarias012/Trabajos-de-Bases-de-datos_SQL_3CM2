-- 2022670191
-- 3CM2
-- Gerardo Arias Magaña

/*REALIZAR LAS SIGUIENTES INSTRUCCIONES EN LA SECUENCIA INDICADA*/

/* 1. ACTUALIZAR LOS DATOS DE LA TABLA DETALLES SUMANDO UN 10% AL PRECIO_UNIDAD DONDE ÉSTE SEA MENOR DE 15.00*/
use neptuno;
update detalles set precio_unidad=precio_unidad*1.1 where precio_unidad<15;

/* 2.1 BORRAR DE LA TABLA DETALLES TODOS LOS REGISTROS EN LOS QUE EL PRECIO_UNIDAD SEA IGUAL A 99.00 Y LA CANTIDAD SEA MAYOR A 20*/
delete from detalles where precio_unidad=99 and cantidad>20;

/*2.2 DEMOSTRAR QUE YA NO HAY DATOS EN LA TABLA DETALLES CON LAS CONDICIONES EXPRESADAS EN 2.1 */
select * from detalles where precio_unidad=99 and cantidad>20;

/* 3. PEDIDOS DE LOS CLIENTES ARGENTINOS, AGRUPADO POR AÑOS Y ENCOLUMNADO POR TRIMESTRES*/

create view aux as
select p.id, cargo+sum(d.precio_unidad*(1-d.descuento)*d.cantidad) monto from detalles d
join pedidos p on(d.pedido_id=p.id)
group by p.id;

select year(fecha_pedido) año, codigo,
sum(case when month(fecha_pedido)<4 then monto else 0 end) "Trimestre 1",
sum(case when month(fecha_pedido)>3 and month(fecha_pedido)<7 then monto else 0 end) "Trimestre 2",
sum(case when month(fecha_pedido)>6 and month(fecha_pedido)<10 then monto else 0 end) "Trimestre 3",
sum(case when month(fecha_pedido)>9 then monto else 0 end) "Trimestre 4",
sum(case when month(fecha_pedido)>0 then monto else 0 end) "Total"
from clientes c
join pedidos p on (p.cliente_id=c.id) 
join aux a on(p.id=a.id)
where pais="Argentina"
group by 1,2;

/* 4. PRODUCTOS QUE NO HAN TENIDO DESCUENTO EN LOS PEDIDOS DEL PRIMER TRIMESTRE DE 1998*/

create view aux2 as
select if(sum(d.descuento)=0,p.producto,null) producto
from detalles d
join productos p on(d.producto_id=p.id)
join pedidos pe on(d.pedido_id=pe.id)
where year(pe.fecha_pedido)=1998 and month(pe.fecha_pedido)<4 
group by p.producto;

select * from aux2 where producto is not null;