USE neptuno;
/*ejercicio 1*/
select * from detalles;
select pedido_id, sum((precio_unidad-(descuento*precio_unidad))*cantidad) as monto from detalles group by 1 order by monto desc;
/*ejercicio 2*/
select * from pedidos;
select envio_id, avg(timestampdiff(day,fecha_envio,fecha_entrega)) as dias_promedio from pedidos group by envio_id;
/*ejercicio 3*/
select * from empleados;
select id, concat(nombre, " ", apellidos) as nombreCompleto from empleados order by (timestampdiff(day,fecha_contratacion,curdate())) desc limit 3;
