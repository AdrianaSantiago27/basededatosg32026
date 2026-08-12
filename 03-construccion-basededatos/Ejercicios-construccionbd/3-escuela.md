´´´SQL
CREATE DATABASE escuela;
GO

USE escuela;
GO

--- CREAR TABLA ALUMNO ---

CREATE TABLE alumno(
	alumno_id INT NOT NULL IDENTITY(1,1)
	CONSTRAINT pk_alumno
	PRIMARY KEY,
	primer_nombre VARCHAR(30) NOT NULL,
	apellido_paterno VARCHAR(30) NOT NULL,
	apellido_materno VARCHAR(30) NULL,
	semestre INT NOT NULL
	CONSTRAINT ck_alumno_semestre
	CHECK(semestre BETWEEN 1 AND 12),

	created_at DATETIME2 NOT NULL
	CONSTRAINT df_alumno_created_at
	DEFAULT SYSDATETIME(),
	updated_at DATETIME2 NOT NULL
	CONSTRAINT df_alumno_updated_at
	DEFAULT SYSDATETIME()
);
GO

--- CREAR TABLA MATERIA ---

CREATE TABLE materia(
	materia_id INT NOT NULL IDENTITY(1,1)
	CONSTRAINT pk_materia
	PRIMARY KEY,
	nombre_materia VARCHAR(50) NOT NULL
	CONSTRAINT uq_materia_nombre
	UNIQUE,
	creditos INT NOT NULL
	CONSTRAINT ck_materia_creditos
	CHECK(creditos BETWEEN 1 AND 20),
	
	created_at DATETIME2 NOT NULL
	CONSTRAINT df_materia_created_at
	DEFAULT SYSDATETIME(),
	updated_at DATETIME2 NOT NULL
	CONSTRAINT df_materia_updated_at
	DEFAULT SYSDATETIME()
);
GO

--- CREAR TABLA INSCRIBE ---

CREATE TABLE inscribe(

	alumno_id INT NOT NULL,
	materia_id INT NOT NULL,
	fecha_inscripcion DATE NOT NULL
	CONSTRAINT df_inscribe_fecha
	DEFAULT GETDATE(),
	calificacion_final DECIMAL(4,2) NULL
	CONSTRAINT ck_inscribe_calificacion
	CHECK(calificacion_final BETWEEN 0 AND 10),

	created_at DATETIME2 NOT NULL
	CONSTRAINT df_inscribe_created_at
	DEFAULT SYSDATETIME(),
	updated_at DATETIME2 NOT NULL
	CONSTRAINT df_inscribe_updated_at
	DEFAULT SYSDATETIME(),

	CONSTRAINT pk_inscribe
	PRIMARY KEY(alumno_id, materia_id),

	CONSTRAINT fk_inscribe_alumno
	FOREIGN KEY(alumno_id)
	REFERENCES alumno(alumno_id),

	CONSTRAINT fk_inscribe_materia
	FOREIGN KEY(materia_id)
	REFERENCES materia(materia_id)
);
GO

´´´

![Escuela](../../img/Construccion/Tabla3.png)
