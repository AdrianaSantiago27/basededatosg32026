CREATE DATABASE employee;
GO

USE employee;
GO

--- CREAR TABLA DEPARTAMENTO ---

CREATE TABLE departamento(
	departamento_id INT NOT NULL IDENTITY(1,1)
	CONSTRAINT pk_departamento
	PRIMARY KEY,
	nombre_departamento VARCHAR(50) NOT NULL
	CONSTRAINT uq_departamento_nombre
	UNIQUE,
	fecha_inicio_gestion DATE NULL,
	gerente_id INT NULL,
	
	created_at DATETIME2 NOT NULL
	CONSTRAINT df_departamento_created_at
	DEFAULT SYSDATETIME(),
	updated_at DATETIME2 NOT NULL
	CONSTRAINT df_departamento_updated_at
	DEFAULT SYSDATETIME()
);
GO

--- CREAR TABLA EMPLEADO ---

CREATE TABLE empleado(
	empleado_id INT NOT NULL IDENTITY(1,1)
	CONSTRAINT pk_empleado
	PRIMARY KEY,

	nombre VARCHAR(60) NOT NULL,

	nss VARCHAR(15) NOT NULL
	CONSTRAINT uq_empleado_nss
	UNIQUE,

	direccion VARCHAR(100) NOT NULL,

	salario DECIMAL(10,2) NOT NULL
	CONSTRAINT ck_empleado_salario
	CHECK(salario>0),

	sexo CHAR(1) NOT NULL
	CONSTRAINT ck_empleado_sexo
	CHECK(sexo IN('M','F')),

	fecha_nacimiento DATE NOT NULL,

	departamento_id INT NOT NULL,

	supervisor_id INT NULL,

	created_at DATETIME2 NOT NULL
	CONSTRAINT df_empleado_created_at
	DEFAULT SYSDATETIME(),

	updated_at DATETIME2 NOT NULL
	CONSTRAINT df_empleado_updated_at
	DEFAULT SYSDATETIME()
);
GO

--- CREAR TABLA PROYECTO ---

CREATE TABLE proyecto(
	proyecto_id INT NOT NULL IDENTITY(1,1)
	CONSTRAINT pk_proyecto
	PRIMARY KEY,

	nombre_proyecto VARCHAR(50) NOT NULL,

	ubicacion VARCHAR(50) NOT NULL,

	departamento_id INT NOT NULL,

	created_at DATETIME2 NOT NULL
	CONSTRAINT df_proyecto_created_at
	DEFAULT SYSDATETIME(),

	updated_at DATETIME2 NOT NULL
	CONSTRAINT df_proyecto_updated_at
	DEFAULT SYSDATETIME()
);
GO

--- CREAR TABLA DEPENDIENTE ---

CREATE TABLE dependiente(
	dependiente_id INT NOT NULL IDENTITY(1,1)
	CONSTRAINT pk_dependiente
	PRIMARY KEY,

	nombre VARCHAR(50) NOT NULL,

	sexo CHAR(1) NOT NULL
	CONSTRAINT ck_dependiente_sexo
	CHECK(sexo IN('M','F')),

	fecha_nacimiento DATE NOT NULL,

	parentesco VARCHAR(30) NOT NULL,

	empleado_id INT NOT NULL,

	created_at DATETIME2 NOT NULL
	CONSTRAINT df_dependiente_created_at
	DEFAULT SYSDATETIME(),

	updated_at DATETIME2 NOT NULL
	CONSTRAINT df_dependiente_updated_at
	DEFAULT SYSDATETIME()
);
GO

--- CREAR TABLA UBICACION ---

CREATE TABLE ubicacion(
	ubicacion_id INT NOT NULL IDENTITY(1,1)
	CONSTRAINT pk_ubicacion
	PRIMARY KEY,

	nombre_ubicacion VARCHAR(50) NOT NULL,

	departamento_id INT NOT NULL
);
GO

--- CREAR TABLA TRABAJA_EN ---

CREATE TABLE trabaja_en(
	empleado_id INT NOT NULL,

	proyecto_id INT NOT NULL,

	horas_semanales DECIMAL(4,1) NOT NULL
	CONSTRAINT ck_trabaja_horas
	CHECK(horas_semanales>0),

	CONSTRAINT pk_trabaja_en
	PRIMARY KEY(empleado_id,proyecto_id),

	CONSTRAINT fk_trabaja_empleado
	FOREIGN KEY(empleado_id)
	REFERENCES empleado(empleado_id),

	CONSTRAINT fk_trabaja_proyecto
	FOREIGN KEY(proyecto_id)
	REFERENCES proyecto(proyecto_id)
);
GO

--- AGREGAR FOREIGN KEYS ---

ALTER TABLE empleado
ADD CONSTRAINT fk_empleado_departamento
FOREIGN KEY(departamento_id)
REFERENCES departamento(departamento_id);
GO

ALTER TABLE empleado
ADD CONSTRAINT fk_empleado_supervisor
FOREIGN KEY(supervisor_id)
REFERENCES empleado(empleado_id);
GO

ALTER TABLE departamento
ADD CONSTRAINT fk_departamento_gerente
FOREIGN KEY(gerente_id)
REFERENCES empleado(empleado_id);
GO

ALTER TABLE proyecto
ADD CONSTRAINT fk_proyecto_departamento
FOREIGN KEY(departamento_id)
REFERENCES departamento(departamento_id);
GO

ALTER TABLE dependiente
ADD CONSTRAINT fk_dependiente_empleado
FOREIGN KEY(empleado_id)
REFERENCES empleado(empleado_id);
GO

ALTER TABLE ubicacion
ADD CONSTRAINT fk_ubicacion_departamento
FOREIGN KEY(departamento_id)
REFERENCES departamento(departamento_id);
GO