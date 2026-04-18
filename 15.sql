/*Crear un directorio de clientes emoleados y directorio
nombre completo, telefono, pais
*/

select contacto as nombre, telefono, pais from clientes
union
select concat(nombre," ",apellidos) as nombre, telefono_domicilio, pais from empleados
union
select contacto as nombre, telefono, pais from proveedores ;