use neptuno;

create view vPedidos as
select p.id, p.fecha_pedido, d.producto_id, d.precio_unidad, d.cantidad
from pedidos p join detalles d on (p.id=d.pedido_id);

select * from vPedidos;

select id, sum(precio_unidad*cantidad) total from vpedidos group by id;

create view vProductos as
select p.id as ID_producto, p.producto as nombreProducto, c.id as ID_categoria, c.categoria as nombreCategoria, p.unidades_existencia
from productos p join categorias c on (p.categoria_id=c.id)
order by 1;

select * from vproductos;

select vp.id, vpr.nombreCategoria, sum(vp.precio_unidad*vp.cantidad) subtotal
from vpedidos vp join vproductos vpr on (vp.producto_id=vpr.ID_producto)
group by vpr.ID_categoria, vp.id
order by 1;



/*select d.pedido_id, pr.id, pr.producto, d.precio_unidad, d.cantidad 
from productos pr
right join detalles d on(pr.id=d.producto_id)
where d.pedido_id=10526;/*

