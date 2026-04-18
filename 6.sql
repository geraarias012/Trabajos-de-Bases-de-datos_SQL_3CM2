USE neptuno;

SELECT * FROM pedidos WHERE cargo>100 and (envio_id=1 or envio_id=3) ORDER BY cliente_id ;
SELECT * FROM pedidos WHERE cliente_id=84 and cargo<50 ORDER BY fecha_pedido;
SELECT * FROM productos;
SELECT categoria_id, 
sum(unidades_existencia) as total_existencias, 
sum(precio_unidad*unidades_existencia) as monto, 
avg(precio_unidad) precio_promedio, 
max(precio_unidad) as costo_maximo, 
min(precio_unidad) as costo_minimo 
FROM productos 
group by categoria_id 
order by monto desc;