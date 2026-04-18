use neptuno;

/*1. Mostrar cuántos y quiénes son los empleados de cada jefe*/
select * from empleados;
create view vEmpleados as
select jefe_id, group_concat(" ",nombre, " ", apellidos) as empleados, count(nombre) cantEmpleados from empleados group by jefe_id;

select concat(nombre, " ", apellidos) jefe, ve.cantEmpleados, ve.empleados 
from empleados e join vEmpleados ve on(e.id=ve.jefe_id);

select *
from empleados e join empleados ve on(e.jefe_id=ve.id);

select concat(e.nombre, " ", e.apellidos) jefe, count(ve.nombre)as cantEmpleados, group_concat(" ",ve.nombre, " ", ve.apellidos) as empleados
from empleados e join empleados ve on(e.id=ve.jefe_id);

select sum(cargo) from pedidos group by pais_destinatario;
/*2. Indicar la cantidad y el total ($) de pedidos de 1997 por pais del cliente considerando que por cada pedido el monto equivale a (cargo+sum((precio_unitario*cant)*(1-descuento)*/
select pais_destinatario, count(p.id) cantidadPedidos, sum(p.cargo)+sum((d.precio_unidad*d.cantidad)*(1-d.descuento)) totalDinero
from pedidos p 
join detalles d on(p.id=d.pedido_id)
where year(fecha_pedido)=1997 group by p.pais_destinatario;

/*3.1 listado de paises de clientes
3.2 listado de paises de proveedores
3.3 listado de paises de clienetes que no aparecen en proovedores*/
create view vPaisesClientes as
select pais from clientes group by pais;
select distinct(pais) from clientes;

create view vPaisesProveedores as
select pais from proveedores group by pais;

select * from vpaisesclientes left join vpaisesproveedores vpp on(vpc.pais=vpp.pais) where vpp.pais is null;