--- CREAR BD ---

CREATE DATABASE empresaexamen;
GO

USE empresaexamen;
GO

--- CREAR TABLA EMPLEADO ---

CREATE TABLE empleado(
	num_empleado INT NOT NULL IDENTITY(1,1)
	CONSTRAINT pk_empleado
	PRIMARY KEY,

	nombre VARCHAR(30) NOT NULL,

	apellido1 VARCHAR(30) NOT NULL,

	apellido2 VARCHAR(30) NULL,

	fecha_nacimiento DATE NOT NULL,

	curp CHAR(18) NOT NULL
	CONSTRAINT uq_empleado_curp
	UNIQUE,

	fecha_ingreso DATE NOT NULL,

	departamento_id INT NOT NULL,

	puesto_id INT NOT NULL,

	sucursal_id INT NOT NULL,

	jefe_id INT NULL,

	created_at DATETIME2 NOT NULL
	CONSTRAINT df_empleado_created_at
	DEFAULT SYSDATETIME(),

	updated_at DATETIME2 NOT NULL
	CONSTRAINT df_empleado_updated_at
	DEFAULT SYSDATETIME()
);
GO

--- CREAR TABLA DEPARTAMENTO --- 

CREATE TABLE departamento(
	id_departamento INT NOT NULL IDENTITY(1,1)
	CONSTRAINT pk_departamento
	PRIMARY KEY,

	nombre VARCHAR(40) NOT NULL
	CONSTRAINT uq_departamento_nombre
	UNIQUE,

	presupuesto DECIMAL(12,2) NOT NULL
	CONSTRAINT ck_departamento_presupuesto
	CHECK(presupuesto>0),

	ubicacion VARCHAR(50) NOT NULL,

	gerente_id INT NULL,

	created_at DATETIME2 NOT NULL
	CONSTRAINT df_departamento_created_at
	DEFAULT SYSDATETIME(),

	updated_at DATETIME2 NOT NULL
	CONSTRAINT df_departamento_updated_at
	DEFAULT SYSDATETIME()
);
GO

--- CREAR TABLA PUESTO ---

CREATE TABLE puesto(
    id_puesto INT NOT NULL IDENTITY(1,1)
        CONSTRAINT pk_puesto PRIMARY KEY,

    nombre VARCHAR(40) NOT NULL
        CONSTRAINT uq_puesto_nombre UNIQUE,

    nivel_jerarquico INT NOT NULL
        CONSTRAINT ck_puesto_nivel
        CHECK(nivel_jerarquico BETWEEN 1 AND 10),

    salario_minimo DECIMAL(10,2) NOT NULL
        CONSTRAINT ck_puesto_salario_min
        CHECK(salario_minimo > 0),

    salario_maximo DECIMAL(10,2) NOT NULL,

    created_at DATETIME2 NOT NULL
        CONSTRAINT df_puesto_created_at
        DEFAULT SYSDATETIME(),

    updated_at DATETIME2 NOT NULL
        CONSTRAINT df_puesto_updated_at
        DEFAULT SYSDATETIME(),

    CONSTRAINT ck_puesto_salarios
        CHECK(salario_maximo >= salario_minimo)
);
GO

--- CREAR TABLA SUCURSAL ---

CREATE TABLE sucursal(
	id_sucursal INT NOT NULL IDENTITY(1,1)
	CONSTRAINT pk_sucursal
	PRIMARY KEY,

	nombre VARCHAR(40) NOT NULL
	CONSTRAINT uq_sucursal_nombre
	UNIQUE,

	ciudad VARCHAR(40) NOT NULL,

	estado VARCHAR(40) NOT NULL,

	telefono VARCHAR(15) NOT NULL,

	created_at DATETIME2 NOT NULL
	CONSTRAINT df_sucursal_created_at
	DEFAULT SYSDATETIME(),

	updated_at DATETIME2 NOT NULL
	CONSTRAINT df_sucursal_updated_at
	DEFAULT SYSDATETIME()
);
GO

--- CREAR TABLA CAPACITACION ---

CREATE TABLE capacitacion(
	id_capacitacion INT NOT NULL IDENTITY(1,1)
	CONSTRAINT pk_capacitacion
	PRIMARY KEY,

	nombre VARCHAR(60) NOT NULL
	CONSTRAINT uq_capacitacion_nombre
	UNIQUE,

	descripcion VARCHAR(200) NULL,

	created_at DATETIME2 NOT NULL
	CONSTRAINT df_capacitacion_created_at
	DEFAULT SYSDATETIME(),

	updated_at DATETIME2 NOT NULL
	CONSTRAINT df_capacitacion_updated_at
	DEFAULT SYSDATETIME()
);
GO


--- CREAR TABLA PROYECTO ---

CREATE TABLE proyecto(
	id_proyecto INT NOT NULL IDENTITY(1,1)
	CONSTRAINT pk_proyecto
	PRIMARY KEY,

	nombre VARCHAR(60) NOT NULL
	CONSTRAINT uq_proyecto_nombre
	UNIQUE,

	fecha_inicio DATE NOT NULL,

	fecha_termino DATE NULL,

	presupuesto DECIMAL(12,2) NOT NULL
	CONSTRAINT ck_proyecto_presupuesto
	CHECK(presupuesto > 0),

	created_at DATETIME2 NOT NULL
	CONSTRAINT df_proyecto_created_at
	DEFAULT SYSDATETIME(),

	updated_at DATETIME2 NOT NULL
	CONSTRAINT df_proyecto_updated_at
	DEFAULT SYSDATETIME()
);
GO

--- CREAR TABLA PARTICIPA ---

CREATE TABLE participa(

	num_empleado INT NOT NULL,

	id_proyecto INT NOT NULL,

	fecha_asignacion DATE NOT NULL
	CONSTRAINT df_participa_fecha
	DEFAULT GETDATE(),

	horas DECIMAL(5,2) NOT NULL
	CONSTRAINT ck_participa_horas
	CHECK(horas > 0),

	rol VARCHAR(40) NOT NULL,

	created_at DATETIME2 NOT NULL
	CONSTRAINT df_participa_created_at
	DEFAULT SYSDATETIME(),

	updated_at DATETIME2 NOT NULL
	CONSTRAINT df_participa_updated_at
	DEFAULT SYSDATETIME(),

	CONSTRAINT pk_participa
	PRIMARY KEY(num_empleado,id_proyecto)
);
GO

--- CREAR TABLA ASISTIR ---

CREATE TABLE asistir(

	num_empleado INT NOT NULL,

	id_capacitacion INT NOT NULL,

	fecha_inicio DATE NOT NULL,

	calificacion DECIMAL(4,2) NULL
	CONSTRAINT ck_asistir_calificacion
	CHECK(calificacion BETWEEN 0 AND 10),

	status VARCHAR(20) NOT NULL
	CONSTRAINT ck_asistir_status
	CHECK(status IN('Inscrito','En curso','Aprobado','Reprobado')),

	created_at DATETIME2 NOT NULL
	CONSTRAINT df_asistir_created_at
	DEFAULT SYSDATETIME(),

	updated_at DATETIME2 NOT NULL
	CONSTRAINT df_asistir_updated_at
	DEFAULT SYSDATETIME(),

	CONSTRAINT pk_asistir
	PRIMARY KEY(num_empleado,id_capacitacion)
);
GO

--- AGREGAR FOREIGN KEYS ---

ALTER TABLE empleado
ADD CONSTRAINT fk_empleado_departamento
FOREIGN KEY(departamento_id)
REFERENCES departamento(id_departamento);
GO

ALTER TABLE departamento
ADD CONSTRAINT fk_departamento_gerente
FOREIGN KEY(gerente_id)
REFERENCES empleado(num_empleado);
GO

ALTER TABLE empleado
ADD CONSTRAINT fk_empleado_jefe
FOREIGN KEY(jefe_id)
REFERENCES empleado(num_empleado);
GO

ALTER TABLE empleado
ADD CONSTRAINT fk_empleado_puesto
FOREIGN KEY(puesto_id)
REFERENCES puesto(id_puesto);
GO

ALTER TABLE empleado
ADD CONSTRAINT fk_empleado_sucursal
FOREIGN KEY(sucursal_id)
REFERENCES sucursal(id_sucursal);
GO

ALTER TABLE participa
ADD CONSTRAINT fk_participa_empleado
FOREIGN KEY(num_empleado)
REFERENCES empleado(num_empleado);
GO

ALTER TABLE participa
ADD CONSTRAINT fk_participa_proyecto
FOREIGN KEY(id_proyecto)
REFERENCES proyecto(id_proyecto);
GO

ALTER TABLE asistir
ADD CONSTRAINT fk_asistir_empleado
FOREIGN KEY(num_empleado)
REFERENCES empleado(num_empleado);
GO

ALTER TABLE asistir
ADD CONSTRAINT fk_asistir_capacitacion
FOREIGN KEY(id_capacitacion)
REFERENCES capacitacion(id_capacitacion);
GO

