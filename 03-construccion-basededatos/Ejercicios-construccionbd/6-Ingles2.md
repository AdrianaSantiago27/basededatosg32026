´´´SQL
CREATE DATABASE ingles2;
GO

USE ingles2;
GO

--- CREAR TABLA DEPARTMENT ---

CREATE TABLE department(
	dept_number INT NOT NULL IDENTITY(1,1)
	CONSTRAINT pk_department
	PRIMARY KEY,

	dept_name VARCHAR(40) NOT NULL
	CONSTRAINT uq_department_name
	UNIQUE,

	manager VARCHAR(15) NULL,

	start_date DATE NOT NULL,

	created_at DATETIME2 NOT NULL
	CONSTRAINT df_department_created_at
	DEFAULT SYSDATETIME(),

	updated_at DATETIME2 NOT NULL
	CONSTRAINT df_department_updated_at
	DEFAULT SYSDATETIME()
);
GO

--- CREAR TABLA EMPLOYEE ---

CREATE TABLE employee(
	ssn VARCHAR(15) NOT NULL
	CONSTRAINT pk_employee
	PRIMARY KEY,

	first_name VARCHAR(30) NOT NULL,

	last_name VARCHAR(30) NOT NULL,

	birthdate DATE NOT NULL,

	salary DECIMAL(10,2) NOT NULL
	CONSTRAINT ck_employee_salary
	CHECK(salary>0),

	address VARCHAR(100) NOT NULL,

	sex CHAR(1) NOT NULL
	CONSTRAINT ck_employee_sex
	CHECK(sex IN('M','F')),

	jefe VARCHAR(15) NULL,

	dept_number INT NOT NULL,

	created_at DATETIME2 NOT NULL
	CONSTRAINT df_employee_created_at
	DEFAULT SYSDATETIME(),

	updated_at DATETIME2 NOT NULL
	CONSTRAINT df_employee_updated_at
	DEFAULT SYSDATETIME()
);
GO

--- CREAR TABLA PROJECT ---

CREATE TABLE project(
	proj_number INT NOT NULL IDENTITY(1,1)
	CONSTRAINT pk_project
	PRIMARY KEY,

	proj_name VARCHAR(50) NOT NULL
	CONSTRAINT uq_project_name
	UNIQUE,

	location VARCHAR(50) NOT NULL,

	dept_number INT NOT NULL,

	created_at DATETIME2 NOT NULL
	CONSTRAINT df_project_created_at
	DEFAULT SYSDATETIME(),

	updated_at DATETIME2 NOT NULL
	CONSTRAINT df_project_updated_at
	DEFAULT SYSDATETIME()
);
GO

--- CREAR TABLA DEPENDENT ---

CREATE TABLE dependent(
	id_dependent INT NOT NULL IDENTITY(1,1)
	CONSTRAINT pk_dependent
	PRIMARY KEY,

	name VARCHAR(40) NOT NULL,

	sex CHAR(1) NOT NULL
	CONSTRAINT ck_dependent_sex
	CHECK(sex IN('M','F')),

	relationship VARCHAR(30) NOT NULL,

	birthdate DATE NOT NULL,

	ssn VARCHAR(15) NOT NULL,

	created_at DATETIME2 NOT NULL
	CONSTRAINT df_dependent_created_at
	DEFAULT SYSDATETIME(),

	updated_at DATETIME2 NOT NULL
	CONSTRAINT df_dependent_updated_at
	DEFAULT SYSDATETIME()
);
GO

--- CREAR TABLA LOCATIONS ---

CREATE TABLE locations(
	id_location INT NOT NULL IDENTITY(1,1)
	CONSTRAINT pk_locations
	PRIMARY KEY,

	location VARCHAR(50) NOT NULL,

	dept_number INT NOT NULL,

	created_at DATETIME2 NOT NULL
	CONSTRAINT df_locations_created_at
	DEFAULT SYSDATETIME(),

	updated_at DATETIME2 NOT NULL
	CONSTRAINT df_locations_updated_at
	DEFAULT SYSDATETIME()
);
GO

--- CREAR TABLA WORKS_ON ---

CREATE TABLE works_on(
	id_work INT NOT NULL IDENTITY(1,1)
	CONSTRAINT pk_workson
	PRIMARY KEY,

	ssn VARCHAR(15) NOT NULL,

	project_number INT NOT NULL,

	created_at DATETIME2 NOT NULL
	CONSTRAINT df_workson_created_at
	DEFAULT SYSDATETIME(),

	updated_at DATETIME2 NOT NULL
	CONSTRAINT df_workson_updated_at
	DEFAULT SYSDATETIME()
);
GO

--- AGREGAR FOREIGN KEYS ---

ALTER TABLE employee
ADD CONSTRAINT fk_employee_department
FOREIGN KEY(dept_number)
REFERENCES department(dept_number);
GO

ALTER TABLE employee
ADD CONSTRAINT fk_employee_jefe
FOREIGN KEY(jefe)
REFERENCES employee(ssn);
GO

ALTER TABLE department
ADD CONSTRAINT fk_department_manager
FOREIGN KEY(manager)
REFERENCES employee(ssn);
GO

ALTER TABLE project
ADD CONSTRAINT fk_project_department
FOREIGN KEY(dept_number)
REFERENCES department(dept_number);
GO

ALTER TABLE dependent
ADD CONSTRAINT fk_dependent_employee
FOREIGN KEY(ssn)
REFERENCES employee(ssn);
GO

ALTER TABLE locations
ADD CONSTRAINT fk_locations_department
FOREIGN KEY(dept_number)
REFERENCES department(dept_number);
GO

ALTER TABLE works_on
ADD CONSTRAINT fk_workson_employee
FOREIGN KEY(ssn)
REFERENCES employee(ssn);
GO

ALTER TABLE works_on
ADD CONSTRAINT fk_workson_project
FOREIGN KEY(project_number)
REFERENCES project(proj_number);
GO
´´´

![Inlges2](../../img/Construccion/TablaIngles2.png)
