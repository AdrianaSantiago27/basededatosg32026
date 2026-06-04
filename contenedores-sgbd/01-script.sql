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


USE EJEMPLOBD

CREATE TABLE ALUMNO(
	id_alumno INT NOT NULL PRIMARY KEY,
	nombre VARCHAR (30)  NOT NULL,
	apellido1 VARCHAR (15) NOT NULL,
	apellido2 VARCHAR (15) NULL,
	telefono VARCHAR (13),
	calle VARCHAR (50) NOT NULL,
	numeroInterior INT,
	numeroExtrerior INT,
	fechaNacimiento DATE NOT NULL
);

INSERT INTO ALUMNO
VALUES (1,'KEVIN','KOSNER',NULL,'+527331458723','INFIERNO',666,NULL,'2007-02-18');


INSERT INTO ALUMNO (id_alumno,nombre,apellido1,calle,fechaNacimiento)
VALUES (2,'Jose Luis',
'GALLARDO',
'ANGEL',
'1942-04-06');

INSERT INTO ALUMNO (id_alumno,nombre,apellido1,apellido2,calle,fechaNacimiento)
VALUES (3,'Jimena',
'Valdez',
'Delgadillo',
'Flor de Mayo',
'2007-06-01');

SELECT * ,DATEDIFF(YEAR, fechaNacimiento,GETDATE()) AS Edad
FROM ALUMNO

--Razon de Cardinalidad 1:N--

CREATE TABLE categoria2(
categoria_id INT NOT NULL PRIMARY KEY,
nombre VARCHAR (20) NOT NULL,
);

CREATE TABLE productos2(
producto_id INT NOT NULL PRIMARY KEY,
nombre VARCHAR (20) NOT NULL,
precio MONEY NOT NULL,
existencia INT NOT NULL,
categoria_id INT NULL,
CONSTRAINT fk_producto2_categoria2
FOREIGN KEY (categoria_id)
REFERENCES categoria2(categoria_id)
);

SELECT *
FROM categoria2;

SELECT*
FROM productos2
WHERE categoria_id=1;


