/*=========================================================
SQL-DQL en SQLServer

Archivo: 04-practice.sql
Descripcion: Realiza los ejemplos del comando SELECT

=========================================================*/


SELECT * FROM [dbo].[ciudades];
SELECT * FROM [dbo].[clientes];
SELECT * FROM [dbo].[departamentos];
SELECT * FROM [dbo].[categorias];
SELECT * FROM [dbo].[detalle_ventas];
SELECT * FROM [dbo].[empleados];
SELECT * FROM [dbo].[estados];
SELECT * FROM [dbo].[productos];
SELECT * FROM [dbo].[proveedores];
SELECT * FROM [dbo].[ventas];

SELECT COUNT (*) FROM [dbo].[ciudades];
SELECT COUNT (*) FROM [dbo].[clientes];
SELECT COUNT (*) FROM [dbo].[departamentos];
SELECT COUNT (*) FROM [dbo].[categorias];
SELECT COUNT (*) FROM [dbo].[detalle_ventas];
SELECT COUNT (*) FROM [dbo].[empleados];
SELECT COUNT (*) FROM [dbo].[estados];
SELECT COUNT (*) FROM [dbo].[productos];
SELECT COUNT (*) FROM [dbo].[proveedores];
SELECT COUNT (*) FROM [dbo].[ventas];

/*==============================================================

Instruccion SELECT, es la instruccion mas utilizada en SQL. 
Su onjetivo es consultar infromar de una o varias tablas 
Sintaxis

SELECT 
	columna_1,
	columna_2,
	columna_3,
	columna_n,
FROM nombre_tabla;

Operadores relacionales: (<,>,>=,<=
)

* <- Significa todas las columnas

==============================================================*/

-- Mostrar todos los estados

-- No es recomendable usarla cuando hay muchos datos ---
SELECT * 
FROM estados;
GO

-- Asi solo muestra la columna de "nombre" ---
SELECT 
	nombre
FROM estados;
GO

-- Mostrar los nombre de los departamentos ---
SELECT 
	nombre
FROM departamentos;
GO

-- Mostrar el nombre del proveedor, el telefono y su contacto ---
SELECT
	empresa,
	telefono,
	contacto
FROM proveedores;
GO

----- Alias de columnas -----

--Mostrar los nombres de los estados --
--vForma 1 --
SELECT 
	nombre 'Nombre del Estado'
FROM estados;

-- Forma 2 --
SELECT 
	nombre AS 'Nombre del Estado'
FROM estados;

-- Forma 3 --
SELECT 
	nombre NombredelEstado
FROM estados;

--Forma 4 --
SELECT 
	nombre AS Nombre_del_Estado
FROM estados;

-- Forma 5 --
SELECT 
	nombre [Nombre del Estado]
FROM estados;

-- Forma 6 --
SELECT 
	nombre AS [Nombre del Estado]
FROM estados;

-- Funcion de agregado, cuenta las filas de una tabla
SELECT COUNT(*) [Total de Ventas Detalle]
FROM detalle_ventas;


--- Mostrar el codigo del producto nombre y precio pero con nombres mas adecuados para el usuario
SELECT 
	codigo AS codigo_producto,
	UPPER (nombre) AS producto,
	precio AS precio_unitario
FROM productos;
GO


-- Orden Logico de una consulta SELECT

-- Orden de como escribimos la consulta

-- SELECT
-- FROM 
-- WHERE
-- GROUP BY
-- HAVING
-- ORDER BY

-- Orden de ejecucion de SQL SERVER

 --FROM 
 --WHERE
 --GROUP BY
 --HAVING 
 --SELECT
 --ORDER BY


