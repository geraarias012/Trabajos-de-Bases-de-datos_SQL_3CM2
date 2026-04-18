use clientes;

/*select * from cliente where cargo_contacto like("Representante de ventas") and ciudad like("Londres");*/
select * from cliente;
update cliente set codigo=lcase(codigo);
update cliente set codigo=ucase(codigo)
where cargo_contacto="Propietario";
update cliente set telefono = replace(telefono,"("," ");
update cliente set telefono = replace(telefono,")"," ");
select id, telefono, length(telefono), substr(telefono,2) as tel from cliente where telefono like("(%");
update cliente set telefono = substr(telefono,2)where telefono like("(%");

use neptuno;
select id, concat(nombre," ",apellidos) as nombre_completo, fecha_nacimiento, timestampdiff(year,fecha_nacimiento,curdate()) as edad, cargo, telefono_domicilio from empleados order by edad;
select * from empleados;
select id, truncate(cargo, 1) from pedidos;
select id, round(cargo, 2), round(cargo, 1), truncate(cargo, 1) from pedidos;