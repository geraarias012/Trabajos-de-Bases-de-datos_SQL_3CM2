-- 2022670191
-- 3CM2
-- Gerardo Arias Magaña

-- Cargo, importe y descuento al introducir un id de pedido 

use neptuno;

drop procedure if exists pedidoID;

delimiter $$
create procedure pedidoID(in idPedido int, out pedidoID int, out cargo double, out importe double, out descuento double, out importe2 double)
begin 
	select p.id into pedidoID
    from pedidos p
    where p.id=idPedido;
    
	select p.cargo into cargo
    from pedidos p
    where p.id=idPedido;
    
    select sum(d.precio_unidad*d.cantidad) into importe
    from pedidos p
    join detalles d on(p.id=d.pedido_id)
    where p.id=idPedido;
    
    select sum(d.precio_unidad*d.cantidad*d.descuento) into descuento
    from pedidos p
    join detalles d on(p.id=d.pedido_id)
    where p.id=idPedido;
    
    select sum(d.precio_unidad*d.cantidad*(1-d.descuento)) into importe2
    from pedidos p
    join detalles d on(p.id=d.pedido_id)
    where p.id=idPedido;
end$$
delimiter ;

call pedidoID(10252,@pedidoID,@cargo,@importeSinDescuento,@descuento,@importeConDescuento);
select @pedidoID,@cargo,@importeSinDescuento,@descuento,@importeConDescuento;
