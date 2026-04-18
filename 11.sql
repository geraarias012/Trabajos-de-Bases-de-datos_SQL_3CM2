use neptuno;

/*ejercicio 1*/
select * from pedidos;
select * from empleados;
select * from clientes;

select concat(e.nombre," ", e.apellidos) as nombreEmpleado, c.contacto as contactoCliente,  p.id as pedidoID 
from pedidos p 
join empleados e on(p.empleado_id=e.id) 
join clientes c on(p.cliente_id=c.id); 

/*ehercicio 2*/
select * from categorias;
select * from productos;
select * from proveedores;

select c.id as categoriaID, p.producto,  pr.empresa 
from productos p 
join categorias c on(p.categoria_id=c.id) 
join proveedores pr on(p.proveedor_id=pr.id) 
order by c.id; 

/*ejercicio 3*/
select * from pedidos;
select * from detalles;
select * from productos;

select year(p.fecha_pedido) as anio, month(p.fecha_pedido) as mes, sum(d.cantidad) as cant
from detalles d 
join pedidos p on(d.pedido_id=p.id) 
join productos pr on(d.producto_id=pr.id) 
join categorias c on(pr.categoria_id=c.id)
where c.id=7 
group by DATE_FORMAT(p.fecha_pedido,'%Y-%m')
order by cant desc
limit 1; 

select concat(e.nombre," ", e.apellidos) as nombreEmpleado, group_concat(" ",p.id," - ",c.contacto) as pedidos
from pedidos p join empleados e on(p.empleado_id=e.id) 
join clientes c on(p.cliente_id=c.id)
group by 1; 
