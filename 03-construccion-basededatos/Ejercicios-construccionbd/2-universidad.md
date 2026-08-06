´´´ SQL
CREATE DATABASE universidad1;
GO

USE universidad;
GO

--- CREAR TABLA PROFESOR ---

CREATE TABLE profesor(
	profesor_id INT NOT NULL IDENTITY(1,1)
	CONSTRAINT pk_profesor
	PRIMARY KEY,
	primer_nombre VARCHAR(30) NOT NULL,
	apellido_paterno VARCHAR(30) NOT NULL,
	apellido_materno VARCHAR(30) NULL,
	especialidad VARCHAR(40) NOT NULL,
	created_at DATETIME2 NOT NULL
	CONSTRAINT df_profesor_created_at
	DEFAULT SYSDATETIME(),
	updated_at DATETIME2 NOT NULL
	CONSTRAINT df_profesor_updated_at
	DEFAULT SYSDATETIME()
);
GO

--- CREAR TABLA CURSO ---

CREATE TABLE curso(
	curso_id INT NOT NULL IDENTITY(1,1)
	CONSTRAINT pk_curso
	PRIMARY KEY,
	nombre_curso VARCHAR(50) NOT NULL
	CONSTRAINT uq_curso_nombre
	UNIQUE,
	creditos INT NOT NULL
	CONSTRAINT ck_curso_creditos
	CHECK(creditos BETWEEN 1 AND 20),
	created_at DATETIME2 NOT NULL
	CONSTRAINT df_curso_created_at
	DEFAULT SYSDATETIME(),
	updated_at DATETIME2 NOT NULL
	CONSTRAINT df_curso_updated_at
	DEFAULT SYSDATETIME(),
	profesor_id INT NOT NULL
	CONSTRAINT fk_curso_profesor
	FOREIGN KEY(profesor_id)
	REFERENCES profesor(profesor_id)
);
GO
´´´
![Universidad](../../img/Construccion/Tabla2.png)
