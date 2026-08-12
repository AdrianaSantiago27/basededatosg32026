-- Construcción de Bases de datos con SQL LDD utilizando (CREATE, ALTER, DROP)

-- Crear una base de datos
CREATE DATABASE universidad;
GO

-- Usar la base de datos
USE universidad;
GO

-- Crear una tabla
CREATE TABLE Alumno (
	alumno_id INT,
	nombre_alumno VARCHAR(20),
	apellido_paterno VARCHAR(20),
	apellido_materno VARCHAR(20),
	fecha_nacimiento DATE,
	correo VARCHAR(50)
);
GO

INSERT INTO Alumno VALUES (
	1,
	'Arcadia',
	'Vaca',
	'Del Corral',
	'1987-04-07',
	'Arcadia@ejemplo.com'
);

INSERT INTO Alumno VALUES (
	1,
	'Kevin',
	'Cabeza',
	'De Borrego',
	'1942-05-10',
	'Kevin@ejemplo.com'
);
GO

SELECT * FROM Alumno;

-- Restricciones
/*
	Las restricciones son reglas que garantizan la integridad de los datos

	Las más utilizadas son:
		- PRIMARY KEY
		- FOREIGN KEY
		- NOT NULL
		- UNIQUE
		- CHECK
		- DEFAULT
*/

DROP TABLE Alumno;
GO

-- PRIMARY KEY
CREATE TABLE Alumno (
	alumno_id INT PRIMARY KEY,
	nombre VARCHAR(50),
	correo VARCHAR(50)
);
GO

INSERT INTO Alumno VALUES (
	1,
	'Luis',
	'Luis@ejemplo.com'
);

INSERT INTO Alumno VALUES (
	1,
	'Roberta',
	'Roberta@ejemplo.com'
);
GO

DROP TABLE Alumno;
GO


-- Definir el nombre de la restricción de la Primary Key
CREATE TABLE Alumno (
	alumno_id INT NOT NULL,
	nombre VARCHAR(50),
	correo VARCHAR(50),
	CONSTRAINT pk_alumno PRIMARY KEY (alumno_id)
);
GO

INSERT INTO Alumno VALUES (
	1,
	'Luis',
	'Luis@ejemplo.com'
);

INSERT INTO Alumno VALUES (
	1,
	'Roberta',
	'Roberta@ejemplo.com'
);
GO


DROP TABLE Alumno;
GO




-- PRIMARY KEY con IDENTITY
CREATE TABLE Alumno (
	alumno_id INT IDENTITY(1,1),
	nombre VARCHAR(50),
	correo VARCHAR(50),
	CONSTRAINT pk_alumno PRIMARY KEY (alumno_id)
);
GO

INSERT INTO Alumno VALUES (
	'Luis',
	'Luis@ejemplo.com'
);

INSERT INTO Alumno VALUES (
	'Roberta',
	'Roberta@ejemplo.com'
);
GO

SELECT * FROM Alumno;
GO

DROP TABLE Alumno;
GO


-- NOT NULL
CREATE TABLE Profesor (
	profesor_id INT NOT NULL IDENTITY (1,1),
	numero_nomina VARCHAR(20) NOT NULL,
	nombre VARCHAR(15) NOT NULL,
	apellido_paterno VARCHAR(20) NOT NULL,
	apellido_materno VARCHAR(20),
	fecha_ingreso DATE,
	CONSTRAINT pk_profesor PRIMARY KEY (profesor_id)
);
GO

INSERT INTO Profesor VALUES (
	'55554DSAD','Luis','Hernández',NULL,'2027-05-07'
);
GO

SELECT * FROM Profesor;
GO

INSERT INTO Profesor (numero_nomina, nombre, apellido_paterno) VALUES (
	'sddsds12','Ricarda','Sonrics'
);
GO


-- Restricción UNIQUE

CREATE TABLE categoria(
	categoria_id INT NOT NULL PRIMARY KEY IDENTITY (1,1),
	nombre VARCHAR (20) NOT NULL UNIQUE,
	activo BIT NOT NULL,
);
GO

INSERT INTO categoria
VALUES (UPPER('Carnes Frias'), 1);

INSERT INTO categoria
VALUES (UPPER('Carnes Frias'), 1);

DROP TABLE categoria;
GO

CREATE TABLE categoria(
	categoria_id INT NOT NULL  IDENTITY (1,1)
	CONSTRAINT pk_categoria
	PRIMARY KEY (categoria_id),
	nombre VARCHAR (20) NOT NULL
	CONSTRAINT uq_categoria_nombre
	UNIQUE,
	activo BIT NOT NULL,
);
GO

DROP TABLE categoria;
GO


CREATE TABLE categoria(
	categoria_id INT NOT NULL  IDENTITY (1,1),
	nombre VARCHAR (20) NOT NULL,
	activo BIT NOT NULL,
	CONSTRAINT pk_categoria
	PRIMARY KEY (categoria_id),
	CONSTRAINT uq_categoria_nombre
	UNIQUE (nombre)
);
GO

--	RESTRICCION DEFAULT 

CREATE TABLE categoria(
	categoria_id INT NOT NULL  IDENTITY (1,1),
	nombre VARCHAR (20) NOT NULL,
	activo BIT NOT NULL DEFAULT 1,
	CONSTRAINT pk_categoria
	PRIMARY KEY (categoria_id),
	CONSTRAINT uq_categoria_nombre
	UNIQUE (nombre)
);
GO

INSERT INTO categoria (nombre,activo)
VALUES ('Carnes Frias', DEFAULT);



INSERT INTO categoria (nombre)
VALUES ('Lacteos');

SELECT *
FROM categoria;

-- TODO: CREAR LAS TABLAS DE LA SOTRAS 2 FORMAS

-- TODO: CHECK


CREATE DATABASE empresa_patito;
GO

USE empresa_patito;
GO

--Primera Forma de Construccion (no utilizar en el futuro)

CREATE TABLE producto(
	producto_id INT IDENTITY (1,1) PRIMARY KEY,
	nombre VARCHAR (20) NOT NULL UNIQUE,
	descricion VARCHAR (80),
	precio	DECIMAL(10,2) NOT NULL CHECK (precio>0.0),
	existencia INT NOT NULL CHECK (existencia>0 AND existencia<=100),
	activo BIT NOT NULL DEFAULT 1,
	tipo CHAR (1) NOT NULL CHECK (tipo = 'R' OR tipo = 'P')
);
GO

INSERT INTO producto
VALUES ('Pitufo', 'Corrientona', 12.50, 99, DEFAULT, 'p');

INSERT INTO producto
VALUES ('Quemadita', 'Sabrosona', 12.50, 34, DEFAULT, 'R');

INSERT INTO producto (nombre, precio,existencia,tipo)
VALUES ('Pantera Rosa', 89.9,56, 'P');

SELECT * 
FROM producto;

DROP TABLE producto;

--Segunda forma de Construccion (Restriccion por Columna)

CREATE TABLE producto(
	producto_id INT IDENTITY (1,1) 
	CONSTRAINT pk_producto
	PRIMARY KEY,

	nombre VARCHAR (20) NOT NULL
	CONSTRAINT uq_producto_nombre
	UNIQUE,

	descricion VARCHAR (80),

	precio	DECIMAL(10,2) NOT NULL
	CONSTRAINT ck_producto_precio
	CHECK (precio>0.0),

	existencia INT NOT NULL
	CONSTRAINT ck_prodcuto_existencia
	CHECK (existencia BETWEEN 1 AND 100),

	activo BIT NOT NULL
	CONSTRAINT df_produnto_activo
	DEFAULT 1,
	tipo CHAR (1) NOT NULL
	CONSTRAINT ck_producto_tipo
	CHECK (tipo IN ('R','P'))
	);
GO

--Tercer forma de creacion(Definicion al final)

CREATE TABLE producto(
	producto_id INT IDENTITY (1,1) ,
	nombre VARCHAR (20) NOT NULL,
	descricion VARCHAR (80),
	precio	DECIMAL(10,2) NOT NULL,
	existencia INT NOT NULL,
	activo BIT NOT NULL
	CONSTRAINT df_produnto_activo
	DEFAULT 1,
	tipo CHAR (1) NOT NULL,
	
	CONSTRAINT pk_producto 
	PRIMARY KEY (producto_id),
	CONSTRAINT uq_producto_nombre
	UNIQUE (nombre),
	CONSTRAINT ck_producto_precio
	CHECK (precio > 0.0),
	CONSTRAINT ck_prodcuto_existencia
	CHECK (existencia BETWEEN 1 AND 100),
	CONSTRAINT ck_producto_tipo
	CHECK (tipo IN ('R','P'))
	);
GO

-- Restricción Foreign Key (Integridad Referencial)

CREATE TABLE proveedor(
    proveedor_id INT NOT NULL IDENTITY(1,1),
    empresa VARCHAR(20) NOT NULL,
    limite_credito NUMERIC(10,2) NOT NULL,

    activo BIT NOT NULL
        CONSTRAINT df_proveedor_activo
        DEFAULT 1,

    created_at DATETIME2 NOT NULL
        CONSTRAINT df_proveedor_created_at
        DEFAULT SYSDATETIME(),

    updated_at DATETIME2 NOT NULL
        CONSTRAINT df_proveedor_updated_at
        DEFAULT SYSDATETIME(),

    CONSTRAINT pk_proveedor
        PRIMARY KEY(proveedor_id),

    CONSTRAINT uq_proveedor_empresa
        UNIQUE(empresa),

    CONSTRAINT ck_proveedor_limite_credito
        CHECK(limite_credito BETWEEN 100 AND 100000)
);
GO


CREATE TABLE contacto_proveedor(

    contacto_id INT IDENTITY(1,1)
        CONSTRAINT pk_contacto_proveedor
        PRIMARY KEY,

    nombre VARCHAR(30) NOT NULL,

    apellido_paterno VARCHAR(15) NOT NULL,

    apellido_materno VARCHAR(15) NULL,

    telefono VARCHAR(18) NOT NULL,

    proveedor_id INT NOT NULL
        CONSTRAINT fk_contacto_proveedor_proveedor
        FOREIGN KEY
        REFERENCES proveedor(proveedor_id)
);
GO


INSERT INTO proveedor(empresa, limite_credito)
VALUES
('COCA-COLA',78000),
('PEPSI',100000),
('BIMBO',5000);
GO


SELECT *
FROM proveedor;
GO


INSERT INTO contacto_proveedor
(nombre, apellido_paterno, apellido_materno, telefono, proveedor_id)
VALUES
('Luis','Aguilar',NULL,'5627490648',1);
GO


SELECT *
FROM contacto_proveedor;
GO


INSERT INTO contacto_proveedor
(nombre, apellido_paterno, apellido_materno, telefono, proveedor_id)
VALUES
('Claudia','Cabeza','de vaca','5627490648',1);
GO


-- Este INSERT genera error porque proveedor_id no puede ser NULL

INSERT INTO contacto_proveedor
(nombre, apellido_paterno, apellido_materno, telefono, proveedor_id)
VALUES
('Karen','Cabeza','Grande','6464',3);
GO


--Elimina todos los registros de la tabla y la reinicia los IDENTITIS y que no tenga referencias.
TRUNCATE TABLE contacto_proveedor;

DROP TABLE proveedor;



-- ON DELETE y ON UPDATE NO ACTION

CREATE TABLE proveedor(
    proveedor_id INT NOT NULL,
    empresa VARCHAR(20) NOT NULL,
    limite_credito NUMERIC(10,2) NOT NULL,

    activo BIT NOT NULL
        CONSTRAINT df_proveedor_activo
        DEFAULT 1,

    created_at DATETIME2 NOT NULL
        CONSTRAINT df_proveedor_created_at
        DEFAULT SYSDATETIME(),

    updated_at DATETIME2 NOT NULL
        CONSTRAINT df_proveedor_updated_at
        DEFAULT SYSDATETIME(),

    CONSTRAINT pk_proveedor
        PRIMARY KEY(proveedor_id),

    CONSTRAINT uq_proveedor_empresa
        UNIQUE(empresa),

    CONSTRAINT ck_proveedor_limite_credito
        CHECK(limite_credito BETWEEN 100 AND 100000)
);
GO

CREATE TABLE contacto_proveedor(

    contacto_id INT IDENTITY(1,1)
        CONSTRAINT pk_contacto_proveedor
        PRIMARY KEY,

    nombre VARCHAR(30) NOT NULL,

    apellido_paterno VARCHAR(15) NOT NULL,

    apellido_materno VARCHAR(15) NULL,

    telefono VARCHAR(18) NOT NULL,

    proveedor_id INT NOT NULL
        CONSTRAINT fk_contacto_proveedor_proveedor
        FOREIGN KEY
        REFERENCES proveedor(proveedor_id)
		ON DELETE NO ACTION 
		ON UPDATE NO ACTION
);
GO



INSERT INTO proveedor(proveedor_id, limite_credito)
VALUES
(1,'COCA-COLA',78000),
(2,'PEPSI',100000),
(3,'BIMBO',5000);
GO


SELECT *
FROM proveedor;
GO


INSERT INTO contacto_proveedor
(nombre, apellido_paterno, apellido_materno, telefono, proveedor_id)
VALUES
('Luis','Aguilar',NULL,'5627490648',1);
GO


SELECT *
FROM contacto_proveedor;
GO


INSERT INTO contacto_proveedor
(nombre, apellido_paterno, apellido_materno, telefono, proveedor_id)
VALUES
('Claudia','Cabeza','de vaca','5627490648',1);
GO


INSERT INTO contacto_proveedor
(nombre, apellido_paterno, apellido_materno, telefono, proveedor_id)
VALUES
('Karen','Cabeza','Grande','6464',3);
GO..

--Eliminar el padre con no action 

DELETE FROM contacto_proveedor
WHERE proveedor_id = 1;

DELETE FROM proveedor
WHERE proveedor_id = 1;







--TODO: Se debe rivar el ON UPDATE NO ACTION y las demas integridades referenciales

