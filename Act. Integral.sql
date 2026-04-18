-- 2022670191
-- 3CM2
-- Gerardo Arias Magaña

use neptuno;

-- 1. Número de pedidos realizados por los empleados durante 1997 y 1998 encolumnado por día de la semana.

select concat(e.nombre," ",e.apellidos) Empleado,
sum(case when dayofweek(p.fecha_pedido)  = 2 then 1 else 0 end) "Lunes",
sum(case when dayofweek(p.fecha_pedido)  = 3 then 1 else 0 end) "Martes",
sum(case when dayofweek(p.fecha_pedido)  = 4 then 1 else 0 end) "Miercoles",
sum(case when dayofweek(p.fecha_pedido)  = 5 then 1 else 0 end) "Jueves",
sum(case when dayofweek(p.fecha_pedido)  = 6 then 1 else 0 end) "Viernes",
sum(case when dayofweek(p.fecha_pedido)  = 7 then 1 else 0 end) "Sabado",
sum(case when dayofweek(p.fecha_pedido)  = 1 then 1 else 0 end) "Domingo"
from pedidos p 
join empleados e on(p.empleado_id=e.id)
where year(p.fecha_pedido)=1998 or year(p.fecha_pedido)=1997
group by e.id
order by 1;

-- 2. El día de la semana que más trabaja un empleado en particular durante los años 1997 y 1998

create view aux as
select e.id, concat(e.nombre," ",e.apellidos) Empleado, p.fecha_pedido 
from empleados e 
join pedidos p on(e.id=p.empleado_id)
where year(p.fecha_pedido)=1998 or year(p.fecha_pedido)=1997
group by p.fecha_pedido, e.id;

create view aux1 as
select Empleado, count(*) cant, dayofweek(fecha_pedido) dia
from aux
group by dayofweek(fecha_pedido), id
order by 1,2 desc;

select Empleado, 
(case when dia = 2 then "Lunes" else case when dia = 3 then "Martes" else case when dia = 4 then "Miercoles" else case when dia = 5 then "Jueves" else "Viernes" end end end end) "Dia de la semna que más trabajó" 
from aux1
group by 1;

-- 3. Ordenar los clientes por la cantidad de oros, plata y bronce de sus pedidos. Considerando para clasificar cada pedido en función de su total:
-- Oro ≥ 15000
-- Plata ≥ 10000 y < 15000
-- Bronce ≥ 5000 y < 10000
-- Resto < 5000

create view aux2 as
select p.id, cargo+sum(d.precio_unidad*(1-d.descuento)*d.cantidad) monto from detalles d
join pedidos p on(d.pedido_id=p.id)
group by p.id;

select contacto,
(case when sum(monto) > 14999 then "Oro" else case when sum(monto) >9999 then "Plata" else case when sum(monto) > 4999 then "Bronce" else "Resto" end end end) "Clasificacion"
from clientes c
join pedidos p on (p.cliente_id=c.id)
join aux2 a on (p.id=a.id)
group by c.id;