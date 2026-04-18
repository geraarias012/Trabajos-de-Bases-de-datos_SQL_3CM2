-- Veces que el precio del producto coincido o es diferente al precio del producto pedido durante 1997

select p.producto,
sum(case when p.precio_unidad = d.precio_unidad then 1 else 0 end) "igual",
sum(case when p.precio_unidad = d.precio_unidad then 0 else 1 end) "diferente",
sum(case when p.precio_unidad = d.precio_unidad then 1 else 1 end) "cuenta"
from productos p inner join detalles d on (p.id=d.producto_id)
inner join pedidos pe on (pe.id=d.pedido_id)
where year(pe.fecha_pedido)=1997
group by p.producto;
