-- Mostrar las ventas realizadas en Francia, brazil y belgica --
-- de 10 de julio e 1996 al 31 de Diciembre de 1998, que tenga Region de Envio, --
-- para los clientes VICTE, HANAR y SUPRD, y ordenados por fecha de pedido de la mas --
-- cercana a la mas antigua. --

SELECT
	o.OrderID AS [Numero Orden],
	o.CustomerID AS [Cliente],
	o.ShipCountry AS [Lugar Envio],
	o.OrderDate AS [Fecha Orden],
	UPPER (FORMAT (o.OrderDate, 'MMMM', 'es-ES')) AS [Mes Orden],
	UPPER (FORMAT (o.OrderDate, 'dddd', 'es-ES')) AS [Dia Orden],
	DATEPART (YEAR, o.OrderDate) AS [Año Orden],
	O.ShipRegion as [Region]
FROM Orders AS o
WHERE o.ShipCountry IN ('France', 'Brazil','Belgium')
	AND
	o.CustomerID IN ('VICTE','HANAR','SUPRD')
	AND 
	o.ShipRegion IS NOT NULL
	AND
	o.OrderDate BETWEEN '1996-07-10' AND '1998-12-31'
	ORDER BY [Fecha Orden] DESC;

-- Consulta con IS --
SELECT
	OrderID,
	OrderDate,
	ShipRegion
FROM Orders 
WHERE ShipRegion IS NULL;

--- Consulta con IS NOT --
SELECT
	OrderID,
	OrderDate,
	ShipRegion
FROM Orders 
WHERE ShipRegion IS NOT NULL;

-- USO DE % --
SELECT
	o.OrderID,
	o.OrderDate,
	p.ProductName,
	p.UnitPrice
FROM Orders AS o
INNER JOIN
[Order Details] AS od
ON o.OrderID = od.OrderID
INNER JOIN Products AS p
ON od.ProductID = p.ProductID
WHERE o.OrderDate BETWEEN '1996-07-10' AND '1998-12-31'
	AND p.ProductName LIKE 'chan%';

SELECT 
	c.CustomerID,
	c.CompanyName,
	c.ContactName
FROM Customers AS c
WHERE c.CompanyName LIKE '%ta%';
