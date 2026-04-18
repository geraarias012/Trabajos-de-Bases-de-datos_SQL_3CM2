use neptuno;

select year(fecha_pedido) año, 
sum(case when e.id= 1 then 1 else 0 end) "Speedy Express",
sum(case when e.id= 2 then 1 else 0 end) "United Package",
sum(case when e.id= 3 then 1 else 0 end) "Federal Shipping"
from pedidos p inner join envios e on(p.envio_id=e.id) group by 1;

select year(fecha_pedido) año, 
sum(e.id= 1) "Speedy Express",
sum(e.id= 2) "United Package",
sum(e.id= 3) "Federal Shipping"
from pedidos p inner join envios e on(p.envio_id=e.id) group by 1;