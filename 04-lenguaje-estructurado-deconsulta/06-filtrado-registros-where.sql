/* ==============================================================================
SQL-DQL en SQLServer
Archivo: 06-filtrado 
Descripción:
Recuperar unicamente las filas que cumples determinadas condiciones mediante la 
clausula where.
=================================================================================*/

/*=========================================

SINTAXIS GENERAL:

SELECT 
	columna_1,
	columna_2,
	columna_n
FROM tabla
WHERE condicion;

--- Orden sintactico de las consultas ---

SELECT DISTINCT TOP
FROM 
JOIN / ON
WHERE
GROUP BY
HAVING 
ORDER BY

--- ORDEN DE EJECUCION --- 

FROM / JOIN
WHERE
GROUP BY
HAVING
SELECT
DISTINCT
ORDER BY
TOP
============================================*/

-- Selecionar los datos de los clientes donde su numero de cliente sea 25

SELECT 
	c.id_cliente AS [numero_cliente],
	CONCAT (c.nombre, '',
			c.apellido_paterno,'',
			c.apellido_materno, '') AS [nombre_completo],
	c.correo
FROM clientes AS c
WHERE c.id_cliente = 25;

-- Seleccionar todas las categorias que sean de computo

SELECT 
	c.id_categoria,
	c.nombre
FROM categorias AS c 
WHERE c.nombre = 'Cómputo';

-- Seleccionar los datos del Cliente 1

SELECT 
FROM ;

-- Sleccionar los datos de los clientes que no pertenecen al depto 1

-- Seleccionar los productos cuyo precio sea superior a 490

-- Seleccionar los productos con existencia critica inferior a 10 unidades

-- Selecionar los empleador con salario de $30 000 o mas 

-- Seleccionar todas las ventas realizadas el 24 de diciembre del 2025
-- mnejo de fechas
-- las fechas deben ir entre comillas y seguir el formato AAAA-MM-DD

SELECT 
	v.id_venta,
	v.fecha,
	v.id_cliente,
	v.id_empleado
FROM ventas AS v
WHERE fecha = '2025-12-24';

-- Segunda version

SELECT 
	v.id_venta,
	YEAR (v.fecha) AS [Año],
	MONTH (v.fecha) AS [Mes],
	DAY(v.fecha) AS [Dia],
	v.fecha,
	v.id_cliente,
	v.id_empleado
FROM ventas AS v
WHERE fecha = '2025-12-24';

-- Terce forma

SELECT 
	v.id_venta,
	YEAR (v.fecha) AS [Año],
	MONTH (v.fecha) AS [Mes],
	DAY(v.fecha) AS [Dia],
	FORMAT (v.fecha, 'MMMM') AS [Mes en Ingles],
	FORMAT (v.fecha, 'MMMM', 'es-ES') AS [Mes en español],
	FORMAT (v.fecha, 'MMM') AS [Mes abreviado],
	FORMAT (v.fecha, 'MMMM', 'es-ES') AS [Mes en Ingles],

	FORMAT (v.fecha, 'dddd') AS [Dia en Ingles],
	FORMAT (v.fecha, 'dddd', 'es-ES') AS [Mes en español],
	v.fecha,
	v.id_cliente,
	v.id_empleado
FROM ventas AS v
WHERE fecha = '2025-12-24';

-- Comparaciones con expresiones calculadas --
-- El WHERE tambien puede evaluar un calculo --

-- Mostrar productos cuyo valor del inventario sea mayor a $50,000 --

SELECT 
	p.codigo,
	p.nombre,
	p.precio,
	p.existencia,
	(p.precio * p.existencia) AS valor_inventario
FROM productos AS p
WHERE (p.precio * p.existencia) > 50000
ORDER BY valor_inventario DESC;
GO

-- Operador logico AND --
-- Mostrar productos con precios entre $200 y $300 que ademas --
-- tengan menos de 50 unidades --

SELECT 
	p.codigo,
	p.nombre,
	p.precio,
	p.existencia,
	(p.precio * p.existencia) AS valor_inventario
FROM productos AS p
WHERE p.precio >=200 AND p.precio <=300 AND
	  P.existencia <50;
GO

-- Clausula BETWEEN (Equivalente a un rango) --

SELECT 
	p.codigo,
	p.nombre,
	p.precio,
	p.existencia,
	(p.precio * p.existencia) AS valor_inventario
FROM productos AS p
WHERE p.precio BETWEEN 200 AND 300
	  AND
	  p.existencia < 50;

-- Mostrar los empleados del departamento 1 cuyo salario sea superior a $25 000 --

SELECT 
	e.id_empleado,
	e.nombre,
	e.salario,
	e.id_departamento
FROM empleados AS e
WHERE e.id_departamento = 1
	AND
	e.salario > 25000;

-- Mostrar los productos con existencia inferior a 10 o superior a 190 --

SELECT 
	p.codigo,
	p.nombre,
	p.precio,
	p.existencia,
	(p.precio * p.existencia) AS valor_inventario
FROM productos AS p
WHERE p.existencia <10 OR p.existencia >190;

-- Mostrar productos que no tengan precio mayor a 400 --

SELECT 
	p.codigo,
	p.nombre,
	p.precio,
	p.existencia,
	(p.precio * p.existencia) AS valor_inventario
FROM productos AS p
WHERE NOT (p.precio > 400);

SELECT 
	p.codigo,
	p.nombre,
	p.precio,
	p.existencia,
	(p.precio * p.existencia) AS valor_inventario
FROM productos AS p
WHERE (p.precio >= 400);

-- Seleccionar los empleados que pertenezcan al departamento 1 --
-- al departamento 2 con salario mayor a $25 000 --

SELECT 
	e.id_empleado,
	e.nombre,
	e.salario,
	e.id_departamento
FROM empleados AS e
WHERE (e.id_departamento = 1
		OR 
		e.id_departamento = 2)
		AND 
		e.salario > 25000;


-- OPERADOR BETWEEN --
-- BETWEEN permite comprobar si un valor se encuentra dentro de un rango inclusivo --
/*===================================================================================
	
	SINTAXIS

	WHERE columna BETWEEN limite inferior AND limite_superior;

===================================================================================*/

-- Mostrar los empleados con salario entre $15 000.0 y $20 000.0, incluyendo ambos limites

SELECT 
	e.id_empleado,
	e.nombre,
	e.salario
FROM empleados AS e
WHERE e.salario BETWEEN 15000.0 AND 20000.0
ORDER BY 3 DESC;

-- Seleccionar los productos donde el precio este entre $100 y $200 --

-- Seleccionar las ventas realizadas entre el 01/01/2025 al 10/01/2025 --

SELECT 
	v.id_venta AS numero_venta,
	v.id_cliente AS cliente,
	v.id_empleado AS vendedor,
	v.fecha AS fecha_venta,
	UPPER (FORMAT (v.fecha, 'MMMM', 'es-ES')) AS [Mes Venta],
	UPPER (FORMAT (v.fecha, 'dddd', 'es-ES')) AS [Dia Venta],
DATEPART(YEAR, v.fecha) AS [Año Venta]
FROM ventas AS v
WHERE v.fecha BETWEEN '2025-01-01' AND '2025-01-10'
ORDER BY fecha_venta ASC;

-- NOT BEWTEEN 
-- Recupera valores que se encuntrannfuera de un rango


-- SELECIONAR LOS PRODUCTOS QUE NO SE ENCUYENTREN EN EL RANGO DE PRECIOS
-- DE 100 Y 400

SELECT 
	p.codigo,
	p.nombre,
	p.precio,
	p.existencia,
	(p.precio * p.existencia) AS valor_inventario
FROM productos AS p
WHERE p.precio NOT BETWEEN 100 AND 400;
GO


-- OPERADOR IN 
-- Permite comprobar una columna con una lista de valores 

/*================================================================================
	SINTAXIS

	WHERE columna IN (valor_1, valor_2, valor_n)

	Es equivalente a varias condiciones conectadas con OR

=================================================================================*/

-- Mostar los productos pertenecientes a las categorias 1, 7, 12

SELECT 
	p.codigo,
	p.nombre,
	p.precio,
	p.id_categoria
FROM productos AS p
WHERE p.id_categoria IN (1,7,12)
ORDER BY p.id_categoria;
GO

SELECT 
	p.codigo,
	p.nombre,
	p.precio,
	p.id_categoria
FROM productos AS p
WHERE p.id_categoria =1
	OR p.id_categoria =7
	OR p.id_categoria =12
ORDER BY p.id_categoria;
GO


--SELECIONAR LOS DEPARTAMENTOS  DE VENTAS , TI Y DIRECION

SELECT 
	d.id_departamento,
	d.nombre
FROM departamentos AS d
WHERE d.nombre IN ('Ventas','TI','Dirección')
ORDER BY 1;
GO


-- NOT IN
-- Excluye los valores incluidos en la lista

-- Mostrar los datos de los empleados que no pertenezcan ni al departamento 1 ni al 2

SELECT
	e.id_empleado,
	e.nombre,
	e.id_departamento
FROM empleados AS e
WHERE e.id_departamento NOT IN (1,2);

/*
		LIKE
		Permite buscar patrones dentro de valores de texto
		SINTAXIS:
		WHERE columna LIKE 'patron'
		Los patrones pueden contener comodines, los principales son:

		Comodin			Significado
		  %				Cero, uno o varios caracteres
		  _				Exactamente un caracter
		[abc]			Un caracter incluido en la lista
		[a-f]			Un caracter incluido en el rango
		[^abc]			Un caracter no incluido en la lista
*/

-- Comodin % --
-- El simbolo representa cualquier cantidad de caracteres incluyendo 0 caracteres --

--	Comienza con 
-- WHERE nombre LIKE 'Cliente 1%'

-- Significado: Valores que comienzan con Cliente1 

-- TERMINA CON
--WHERE correo LIKE %mail.com
-- Significa: Valores que terminan con mail.com

-- CONTIENE
-- WHERE nombre LIKE '%a%'
-- Significa: Valores que contienen el caracter 'a' en cualquier posision

-- Mostrar los prodcutos donde el codigo comience con P001

SELECT 
	p.codigo,
	p.nombre,
	p.precio
FROM productos AS p
WHERE p.codigo LIKE 'P001%';


-- Mostar los datos de los clientes en donde su correo termine con 10@mail.com --

SELECT
	c.id_cliente,
	c.nombre,
	c.correo
FROM clientes AS c
WHERE c.correo LIKE '%10@mail.com';

-- Mostrar los datos de los prodcutos donde el nombre contenga el carater 1 --

SELECT 
	p.nombre,
	p.precio
FROM productos AS p
WHERE p.nombre LIKE '%1%';

-- Comidn de un caracter --
-- El guion bajo '_' representa exactamente un caracter --

-- SELECCIONAR LOS DATOS DE LOS PRODUCTOS DONDE EL CODIGO COMIENCE CON P000 Y --
-- DESPUES EXACTAMENTE UN CARACTER ADICIONAL --

SELECT 
	p.codigo,
	p.nombre,
	p.precio
FROM productos AS p
WHERE p.codigo LIKE 'P000_';

