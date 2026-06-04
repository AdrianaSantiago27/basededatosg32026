CREATE DATABASE pruebadb;

CREATE TABLE tbl1 (
	 id INT, 
	 Nombre VARCHAR(30)

);

INSERT INTO tbl1
VALUES (1, 'Pepito'),
		(2, 'Luis'),
		(3, 'Luar');
		
SELECT *
FROM tbl1;




--EJEMPLO EN MARIA DB
# Crea una base de datos
CREATE DATABASE prueba_atributos;

#Utiliza la base de datos
USE prueba_atributos;

#Creacion de tabla de empleado
CREATE TABLE empleado(
id INT NOT NULL PRIMARY KEY,
nombre varchar(50) NOT NULL,
apellido1 varchar (15) NOT NULL,
apellido2 varchar (15) NULL,
fecha_ingreso DATE NOT NULL
);


INSERT INTO empleado
VALUES (1, 'Reberiano','Robles','De la Torre','1983-04-06');

SELECT 
*, YEAR (fecha_ingreso), MONTH (fecha_ingreso), DAY (fecha_ingreso)
FROM empleado;

ALTER TABLE empleado
ADD COLUMN fecha_naci DATE NOT NULL;

UPDATE empleado
SET fecha_naci = '1983-04-06'
WHERE id = 1;

SELECT 
    nombre,
    apellido1,
    apellido2,
    fecha_ingreso,
    fecha_naci,
    TIMESTAMPDIFF(YEAR, fecha_naci, NOW()) AS edad
FROM empleado; 



