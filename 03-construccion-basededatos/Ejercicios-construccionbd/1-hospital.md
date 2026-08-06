```sql
CREATE DATABASE hospital;
GO

USE hospital;
GO

--- CREAR TABLA PACIENTE ---

CREATE TABLE paciente(
	paciente_id INT NOT NULL IDENTITY(1,1)
	CONSTRAINT pk_paciente
	PRIMARY KEY,

	primer_nombre VARCHAR(30) NOT NULL,
	apellido_paterno VARCHAR(30) NOT NULL,
	apellido_materno VARCHAR(30) NULL,

	fecha_nacimiento DATE NOT NULL
	CONSTRAINT ck_paciente_fecha_nacimiento
	CHECK (fecha_nacimiento <= GETDATE()),

	created_at DATETIME2 NOT NULL
	CONSTRAINT df_paciente_created_at
	DEFAULT SYSDATETIME(),

	updated_at DATETIME2 NOT NULL
	CONSTRAINT df_paciente_updated_at
	DEFAULT SYSDATETIME()
);
GO

--- CREAR TABLA EXPEDIENTE ---

CREATE TABLE expediente(
	expediente_id INT NOT NULL IDENTITY(1,1)
	CONSTRAINT pk_expediente
	PRIMARY KEY,

	numero_expediente VARCHAR(15) NOT NULL
	CONSTRAINT uq_expediente_numero
	UNIQUE,

	fecha_apertura DATE NOT NULL
	CONSTRAINT df_expediente_fecha_apertura
	DEFAULT GETDATE(),

	tipo_sangre VARCHAR(3) NOT NULL
	CONSTRAINT ck_expediente_tipo_sangre
	CHECK (tipo_sangre IN ('A+','A-','B+','B-','AB+','AB-','O+','O-')),

	created_at DATETIME2 NOT NULL
	CONSTRAINT df_expediente_created_at
	DEFAULT SYSDATETIME(),

	updated_at DATETIME2 NOT NULL
	CONSTRAINT df_expediente_updated_at
	DEFAULT SYSDATETIME(),

	paciente_id INT NOT NULL
	CONSTRAINT uq_expediente_paciente
	UNIQUE,

	CONSTRAINT fk_expediente_paciente
	FOREIGN KEY (paciente_id)
	REFERENCES paciente(paciente_id)
);
GO
```


![Hospital](../../img/Construccion/Tabla1.png)
