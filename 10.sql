use neptuno; 
select * from productos;
select * from categorias;
select * from productos, categorias;
select productos.id, producto, categoria from productos JOIN categorias on(productos.categoria_id=categorias.id);
select pr.id, producto, categoria from productos pr JOIN categorias cat on(pr.categoria_id=cat.id);

select * from productos;
select *, replace(categoria_id,1,99) from productos;
update productos set categoria_id = replace(categoria_id,1,99);

select * from detalles where pedido_id>=10250 and pedido_id<=10300;

select d.pedido_id, p.id, p.producto, p.categoria_id from detalles d JOIN productos p on(d.producto_id=p.id) where d.pedido_id>=10250 and d.pedido_id<=10300;

select d.pedido_id, p.categoria_id, count(p.id) cantPorPedidoCategoria from detalles d JOIN productos p on(d.producto_id=p.id) where d.pedido_id>=10250 and d.pedido_id<=10300 group by 1,2;

select p.categoria_id, count(p.id) cantPedidos from detalles d JOIN productos p on(d.producto_id=p.id) where d.pedido_id>=10250 and d.pedido_id<=10300 group by categoria_id;
