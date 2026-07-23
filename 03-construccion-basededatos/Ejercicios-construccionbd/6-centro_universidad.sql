CREATE DATABASE centro_universidad;
GO

USE centro_universidad;
GO

--- CREAR TABLA ALUMNO ---

CREATE TABLE alumno(
	matricula INT NOT NULL
	CONSTRAINT pk_alumno
	PRIMARY KEY,
	nombre VARCHAR(30) NOT NULL,
	apellido1 VARCHAR(30) NOT NULL,
	apellido2 VARCHAR(30) NULL,
	correo VARCHAR(60) NOT NULL
	CONSTRAINT uq_alumno_correo
	UNIQUE,
	birthdate DATE NOT NULL,
	
	created_at DATETIME2 NOT NULL
	CONSTRAINT df_alumno_created_at
	DEFAULT SYSDATETIME(),

	updated_at DATETIME2 NOT NULL
	CONSTRAINT df_alumno_updated_at
	DEFAULT SYSDATETIME()
);
GO

--- CREAR TABLA TELEFONO ---

CREATE TABLE telefono(
	clave_tel INT NOT NULL IDENTITY(1,1)
	CONSTRAINT pk_telefono
	PRIMARY KEY,
	matricula INT NOT NULL,
	telefono VARCHAR(15) NOT NULL
	CONSTRAINT uq_telefono
	UNIQUE,
	
	created_at DATETIME2 NOT NULL
	CONSTRAINT df_telefono_created_at
	DEFAULT SYSDATETIME(),

	updated_at DATETIME2 NOT NULL
	CONSTRAINT df_telefono_updated_at
	DEFAULT SYSDATETIME(),

	CONSTRAINT fk_telefono_alumno
	FOREIGN KEY(matricula)
	REFERENCES alumno(matricula)
);
GO

--- CREAR TABLA CREDENCIAL ---

CREATE TABLE credencial(
	num_credencial INT NOT NULL
	CONSTRAINT pk_credencial
	PRIMARY KEY,
	fecha_expedicion DATE NOT NULL,
	vigencia DATE NOT NULL,
	matricula INT NOT NULL
	CONSTRAINT uq_credencial_matricula
	UNIQUE,
	
	created_at DATETIME2 NOT NULL
	CONSTRAINT df_credencial_created_at
	DEFAULT SYSDATETIME(),

	updated_at DATETIME2 NOT NULL
	CONSTRAINT df_credencial_updated_at
	DEFAULT SYSDATETIME(),

	CONSTRAINT fk_credencial_alumno
	FOREIGN KEY(matricula)
	REFERENCES alumno(matricula)
);
GO

--- CREAR TABLA DEPARTAMENTO ---

CREATE TABLE departamento(
	num_depto INT NOT NULL
	CONSTRAINT pk_departamento
	PRIMARY KEY,
	nombre_depto VARCHAR(50) NOT NULL
	CONSTRAINT uq_departamento_nombre
	UNIQUE,
	edificio VARCHAR(30) NOT NULL,

	created_at DATETIME2 NOT NULL
	CONSTRAINT df_departamento_created_at
	DEFAULT SYSDATETIME(),

	updated_at DATETIME2 NOT NULL
	CONSTRAINT df_departamento_updated_at
	DEFAULT SYSDATETIME()
);
GO

--- CREAR TABLA PROFESOR ---

CREATE TABLE profesor(
	num_prof INT NOT NULL
	CONSTRAINT pk_profesor
	PRIMARY KEY,
	nombre VARCHAR(30) NOT NULL,
	apellido1 VARCHAR(30) NOT NULL,
	apellido2 VARCHAR(30) NULL,
	num_depto INT NOT NULL,

	created_at DATETIME2 NOT NULL
	CONSTRAINT df_profesor_created_at
	DEFAULT SYSDATETIME(),

	updated_at DATETIME2 NOT NULL
	CONSTRAINT df_profesor_updated_at
	DEFAULT SYSDATETIME(),

	CONSTRAINT fk_profesor_departamento
	FOREIGN KEY(num_depto)
	REFERENCES departamento(num_depto)
);
GO

--- CREAR TABLA DEPENDIENTE ---

CREATE TABLE dependiente(
	nombre_depen VARCHAR(50) NOT NULL,
	num_prof INT NOT NULL,
	birthdate DATE NOT NULL,
	parentesco VARCHAR(30) NOT NULL,

	created_at DATETIME2 NOT NULL
	CONSTRAINT df_dependiente_created_at
	DEFAULT SYSDATETIME(),

	updated_at DATETIME2 NOT NULL
	CONSTRAINT df_dependiente_updated_at
	DEFAULT SYSDATETIME(),

	CONSTRAINT pk_dependiente
	PRIMARY KEY(nombre_depen, num_prof),

	CONSTRAINT fk_dependiente_profesor
	FOREIGN KEY(num_prof)
	REFERENCES profesor(num_prof)
);
GO

--- CREAR TABLA MATERIA ---

CREATE TABLE materia(
	clave_materia INT NOT NULL
	CONSTRAINT pk_materia
	PRIMARY KEY,
	nombre_materia VARCHAR(50) NOT NULL
	CONSTRAINT uq_materia_nombre
	UNIQUE,
	creditos INT NOT NULL
	CONSTRAINT ck_materia_creditos
	CHECK(creditos BETWEEN 1 AND 20),
	num_prof INT NOT NULL,
	
	created_at DATETIME2 NOT NULL
	CONSTRAINT df_materia_created_at
	DEFAULT SYSDATETIME(),

	updated_at DATETIME2 NOT NULL
	CONSTRAINT df_materia_updated_at
	DEFAULT SYSDATETIME(),

	CONSTRAINT fk_materia_profesor
	FOREIGN KEY(num_prof)
	REFERENCES profesor(num_prof)
);
GO

--- CREAR TABLA CURSA ---

CREATE TABLE cursa(
	matricula INT NOT NULL,
	clave_materia INT NOT NULL,
	fecha_inscripcion DATE NOT NULL
	CONSTRAINT df_cursa_fecha
	DEFAULT GETDATE(),
	calif_final DECIMAL(4,2) NULL
	CONSTRAINT ck_cursa_calificacion
	CHECK(calif_final BETWEEN 0 AND 10),

	created_at DATETIME2 NOT NULL
	CONSTRAINT df_cursa_created_at
	DEFAULT SYSDATETIME(),

	updated_at DATETIME2 NOT NULL
	CONSTRAINT df_cursa_updated_at
	DEFAULT SYSDATETIME(),

	CONSTRAINT pk_cursa
	PRIMARY KEY(matricula, clave_materia),

	CONSTRAINT fk_cursa_alumno
	FOREIGN KEY(matricula)
	REFERENCES alumno(matricula),

	CONSTRAINT fk_cursa_materia
	FOREIGN KEY(clave_materia)
	REFERENCES materia(clave_materia)
);
GO

--- CREAR TABLA PROYECTO ---

CREATE TABLE proyecto(
	num_proyec INT NOT NULL
	CONSTRAINT pk_proyecto
	PRIMARY KEY,
	nombre VARCHAR(60) NOT NULL
	CONSTRAINT uq_proyecto_nombre
	UNIQUE,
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
	num_proyec INT NOT NULL,
	num_prof INT NOT NULL,
	rol VARCHAR(40) NOT NULL,

	created_at DATETIME2 NOT NULL
	CONSTRAINT df_participa_created_at
	DEFAULT SYSDATETIME(),

	updated_at DATETIME2 NOT NULL
	CONSTRAINT df_participa_updated_at
	DEFAULT SYSDATETIME(),

	CONSTRAINT pk_participa
	PRIMARY KEY(num_proyec, num_prof),

	CONSTRAINT fk_participa_proyecto
	FOREIGN KEY(num_proyec)
	REFERENCES proyecto(num_proyec),

	CONSTRAINT fk_participa_profesor
	FOREIGN KEY(num_prof)
	REFERENCES profesor(num_prof)
);
GO