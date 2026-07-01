CREATE  DATABASE bdconstrains ;
GO

USE bdconstrains;
GO

-- Razon de Cardinalidad de 1 - 1 --

CREATE TABLE paciente(
	Numpaciente INT NOT NULL,
	Nombre VARCHAR(30) NOT NULL,
	Apellido1 VARCHAR(20) NOT NULL,
	Apellido2 VARCHAR(20) NULL,
	Fechanaci DATE NOT NULL,
	CONSTRAINT pk_paciente
	PRIMARY KEY (Numpaciente)
);
GO

CREATE TABLE expediente(
	NumExp INT NOT NULL,
	Fechaapertura DATE NOT NULL,
	Tiposangre CHAR(3) NOT NULL,
	paciente INT NOT NULL,
	CONSTRAINT pk_expediente
	PRIMARY KEY (NumExp),
	CONSTRAINT unique_numpaciente
	UNIQUE(paciente),
	CONSTRAINT fk_expediente_paciente
	FOREIGN KEY (paciente) 
	REFERENCES paciente(Numpaciente)
	);
GO

INSERT INTO paciente
VALUES (1, 'Adriana','Santiago','Nieto', '2003-05-06');

INSERT INTO paciente
VALUES (2, 'Luis','Nieto','Sanchez', '2007-07-04');

INSERT INTO paciente
VALUES (3, 'Karina','Ruiz', NULL, '2007-04-03');

SELECT *
FROM paciente;


INSERT INTO expediente
VALUES (1, GETDATE(), 'O+', 1 );
GO

INSERT INTO expediente
VALUES (2, GETDATE(), 'A+', 2 );
GO

INSERT INTO expediente
VALUES (3, GETDATE(), 'B+', 3 );
GO

SELECT 

e.NumExp,
e.Fechaapertura,
e.Tiposangre,

CONCAT (p.Nombre,' ', p.Apellido1,' ',p.Apellido2) AS [Nombre Completo]
FROM expediente AS e
INNER JOIN paciente AS p
ON e.paciente = p.Numpaciente
GO


-- Razon de Cardinalidad de 1 - N--

CREATE TABLE profesor(
	Numprof INT NOT NULL identity (1,1),
	NombreProf VARCHAR(50) NOT NULL,
	Apellido1 VARCHAR(20) NOT NULL,
	Apellido2 VARCHAR(20) NULL,
	CONSTRAINT pk_profesor
	PRIMARY KEY (Numprof)
);
GO

CREATE TABLE cursos(
	NumCurso INT NOT NULL,
	Nombre VARCHAR (20) NOT NULL,
	Creditos INT NOT NULL,
	Numprof INT NOT NULL,
	CONSTRAINT pk_cursos
	PRIMARY KEY (NumCurso),
	CONSTRAINT unique_nombre
	UNIQUE(Nombre),
	CONSTRAINT	check_creditos
	CHECK (Creditos > 0),
	CONSTRAINT fk_cursos_profesor
	FOREIGN KEY (Numprof)
	REFERENCES profesor (Numprof)
);
GO

CREATE TABLE especialidad (
	Numesp INT NOT NULL,
	Numprof INT NOT NULL,
	NombreEsp VARCHAR (30) NOT NULL,
	CONSTRAINT pk_especialidad
	PRIMARY KEY (Numesp,Numprof),
	CONSTRAINT unique_nombreesp
	UNIQUE (NombreEsp),
	CONSTRAINT fk_especialidad_profesor
	FOREIGN KEY (Numprof)
	REFERENCES profesor(Numprof)
	);
GO

