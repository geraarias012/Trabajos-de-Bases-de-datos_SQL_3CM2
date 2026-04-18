USE clientes;
/*select id, empresa, cp, contacto from cliente where contacto LIKE("Ana Trujillo");
SELECT id, empresa, cp, contacto, CONCAT(cargo_contacto," ",contacto) AS cargo_nombre FROM cliente WHERE contacto LIKE("A%") ORDER BY 4;*/
SELECT ciudad FROM cliente ORDER BY ciudad;
/*DISTINCT --> Quita los registros duplicados*/
SELECT DISTINCT ciudad, empresa FROM cliente ORDER BY ciudad;