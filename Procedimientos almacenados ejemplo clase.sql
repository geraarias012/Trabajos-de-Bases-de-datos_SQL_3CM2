use neptuno;
drop procedure if exists clienteLetra;
delimiter $$
create procedure clienteLetra(in letra character)
begin 
	select *
    from clientes 
    where contacto like concat(letra,"%");
end$$
delimiter ;

call clientesLetra('a');


drop procedure if exists clienteLetra;
delimiter $$
create procedure clienteLetra(in letra character, out numero int)
begin 
	select count(*) into numero
    from clientes 
    where contacto like concat(letra,"%");
end$$
delimiter ;

call clienteLetra('a',@cantidadContactos);
select @cantidadContactos;

/*introducir un id pedido Cargo,importe,descuento*/