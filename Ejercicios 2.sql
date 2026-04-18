-- Gerardo Arias Magaña 2022670191 3CM2

/* 1. Muestra qué empleados han generado pedidos de menos de 800 y cunántos pedidos fueron */

select concat(e.nombre," ",e.apellidos) nombreEmpl, count(p.id) cantPedidos, group_concat(p.id) idPedidos 
from pedidos p 
join empleados e on (p.empleado_id=e.id)
join aux a on (p.id=a.id)
where monto<800
group by e.id
order by nombreEmpl;

/* 2. Muestra a cuánto asciende el pedido de mayor monto por empleado*/

select concat(e.nombre," ",e.apellidos) nombreEmpl, max(a.monto) montoMayor 
from pedidos p 
join empleados e on (p.empleado_id=e.id)
join aux a on (p.id=a.id)
group by e.id 
order by nombreEmpl;

/* 3. Muestra cuál pedido ha sido el de menor monto por mes*/
select DATE_FORMAT(p.fecha_pedido,'%Y-%m') "anio/mes", min(a.monto) montoMenor 
from pedidos p 
join aux a on (p.id=a.id)
group by 1;