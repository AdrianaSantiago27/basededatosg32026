/* ========================
SQL-DQL en SQLServer
Archivo: 05-consultas-basicas.sql
Descripción: Introducción a la ejecución a las primeras consultas de recuperación de datos 
===============*/

USE comercial_db;
GO 

-- Utilizando el operardor (*), no es muy recomentable 
-- *: Todas las columnas 

SELECT *
FROM productos;
GO

-- Seleccionar columnas necesarias (Proyección)

SELECT 
	nombre
FROM estados;
GO

SELECT 
	codigo,
	nombre, 
	precio
FROM productos;
GO

SELECT *
FROM clientes;
GO

SELECT 
	nombre, apellido_paterno, telefono, correo
FROM clientes;
GO
SELECT 
	nombre,
	apellido_paterno, 
	telefono, 
	correo
FROM clientes;
GO

-- Alias de columna
-- Es un nombre temporal asignado a una columna dentro del resultado de una consulta

SELECT 
	codigo, 
	nombre, 
	precio
FROM productos;
GO

SELECT 
	codigo AS codigo_producto, 
	nombre AS nombre_producto, 
	precio AS precio_unitario
FROM productos;
GO

SELECT 
	codigo AS [codigo producto], 
	nombre AS [nombre producto], 
	precio AS [precio unitario]
FROM productos;
GO

SELECT 
	codigo AS 'codigo producto', 
	nombre AS 'nombre producto', 
	precio AS 'precio unitario'
FROM productos;
GO
-- Otra forma de ponerle Alias (No recomendada)

SELECT 
	codigo  codigo_producto, 
	nombre  nombre_producto, 
	precio  precio_unitario
FROM productos;
GO

-- Alias de Tabla 
SELECT 
	p.codigo, 
	p.nombre, 
	p.precio
FROM productos AS p
GO

SELECT 
	productos.codigo, 
	productos.nombre, 
	productos.precio
FROM productos;
GO

SELECT 
	productos.codigo, 
	productos.nombre, 
	productos.precio
FROM productos AS p;
GO


SELECT 
	categorias.id_categoria AS [nombre_categoria],
	categorias.nombre AS [nombre_categoria], 
	productos.id_producto AS [numero_producto], 
	productos.nombre AS nombre_producto,
	precio, 
	existencia
FROM categorias
INNER JOIN 
productos 
ON categorias.id_categoria = productos.id_categoria;


SELECT 
	c.id_categoria AS [nombre_categoria],
	c.nombre AS [nombre_categoria], 
	p.id_producto AS [numero_producto], 
	p.nombre AS nombre_producto,
	p.precio, 
	p.existencia
FROM categorias AS c
INNER JOIN 
productos  AS p
ON c.id_categoria = p.id_categoria;

-- Columna calculado 
-- Seleccionar los datos de los productos y el valor del inventario

/*
	()
	*, /
	%
	+,/
*/


SELECT 
	p.codigo AS #, 
	p.nombre AS [nombre_producto],
	p.precio AS [precio_producto],
	p.existencia  AS [existencia],
	(precio * existencia) AS 'valor inventario'
FROM productos AS p;
GO

-- TODO: Ver ejemplos con campos calculados y operadores artimeticos 



--- Seleccionar los datos de las ventas,numero de ventas, cantidad vendidad, 
-- precio, descuento y calcular el importe bruto, el importe con descuento y el importe neto.
-- (importe brutp por descuento entre 100) y 
-- el importe neto (importe bruto por 1 menos el descuentro entre 100)

SELECT 
	dv.id_venta AS [#venta],
	dv.cantidad AS [cantidad_vendida],
	dv.precio AS [precio_venta],
	dv.descuento AS [descuento],
	(dv.cantidad * dv.precio) AS [importe_bruto],
	(dv.cantidad * dv.precio* descuento / 100) AS importe_descuento,
	dv.cantidad * dv.precio * ( 1 - descuento / 100) AS 'importe neto' 
FROM detalle_ventas AS dv;

-- USO DE DISTINCT

--Elimina del resultado las filas que tengan valores repetidos en todas 
-- las columnas seleccionadas

/*=============================
	SELECT DISTINCT columna
	FROM tabla;
===============================*/

-- Ejemplo sin distinct 
-- Selecciona los sexos de los clientes

SELECT 
	sexo
FROM clientes;

-- Emplo con DISTINCT

SELECT DISTINCT
	sexo
FROM clientes;

-- Seleccionar los distintos descuentos que se han aplicado en las ventas

SELECT DISTINCT
	dv.descuento
FROM detalle_ventas AS dv;

--Seleccionar los distintos departamento a los que pertencen los empleados

SELECT DISTINCT
	e.id_departamento AS [departamento]
FROM empleados AS e;

-- DISTINCT para varias columnas
-- Cuando se utiliza con varias columnas se evalua la combinacion completa

SELECT 
	P.id_categoria,
	p.id_proveedor
FROM productos AS p

ORDER BY p.id_categoria, p.id_proveedor;

--- USO DE TOP 
--Este limita la cantidad de filas devueltas por una columna

/*=============================================================

SELECT TOP (cantidad)
	columna_1,
	columna_2,
	columna_n
FROM tabla;

================================================================*/

-- Seleccionar los 5 primeros productos encontrados en la tabla productos

 SELECT TOP (15)
	id_producto,
	codigo
 FROM productos AS p;


 -- Selecionar los primeros 5 productos que aparescan en la consulta mostrando el codigo,
 -- nombre, precio, exsitencia y el valor del inventario de la tabla prodcutos.

 SELECT TOP (5)
	p.codigo,
	p.nombre,
	p.precio,
	p.existencia,
		(p.precio * p.existencia) AS valor_inventario
 FROM productos AS p;

 --TOP CON %
 -- SQL Server permite limitar el resultado mediante un %

 /*==========================================================

 SELECT TOP (porcentaje) PERCENT
	columnas
FROM tabla;

=============================================================*/

-- Seleccionar en 10% de los registros de la tabla podructos 
-- mostrando el numero de producto, codigo y el nombre

SELECT TOP (10) PERCENT
	p.id_producto,
	p.codigo,
	p.nombre
FROM productos AS p;

-- Seleccionar los 3 primeros descuentos distintos

SELECT DISTINCT TOP (5)
	descuento
FROM detalle_ventas AS dv;

