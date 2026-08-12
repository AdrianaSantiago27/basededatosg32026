´´´SQL
CREATE DATABASE ventas;
GO

USE ventas;
GO

--- CREAR TABLA CLIENTE ---

CREATE TABLE cliente(
	id_cliente INT NOT NULL IDENTITY(1,1)
	CONSTRAINT pk_cliente
	PRIMARY KEY,

	nombre VARCHAR(30) NOT NULL,

	apellido1 VARCHAR(30) NOT NULL,

	apellido2 VARCHAR(30) NULL,

	birthdate DATE NOT NULL
	CONSTRAINT ck_cliente_birthdate
	CHECK (birthdate <= GETDATE()),

	created_at DATETIME2 NOT NULL
	CONSTRAINT df_cliente_created_at
	DEFAULT SYSDATETIME(),

	updated_at DATETIME2 NOT NULL
	CONSTRAINT df_cliente_updated_at
	DEFAULT SYSDATETIME()
);
GO

--- CREAR TABLA PRODUCTO ---

CREATE TABLE producto(
	num_producto INT NOT NULL IDENTITY(1,1)
	CONSTRAINT pk_producto
	PRIMARY KEY,

	nombre_producto VARCHAR(50) NOT NULL
	CONSTRAINT uq_producto_nombre
	UNIQUE,

	precio_producto DECIMAL(10,2) NOT NULL
	CONSTRAINT ck_producto_precio
	CHECK(precio_producto > 0),

	created_at DATETIME2 NOT NULL
	CONSTRAINT df_producto_created_at
	DEFAULT SYSDATETIME(),

	updated_at DATETIME2 NOT NULL
	CONSTRAINT df_producto_updated_at
	DEFAULT SYSDATETIME()
);
GO

--- CREAR TABLA PEDIDO ---

CREATE TABLE pedido(
	num_pedido INT NOT NULL IDENTITY(1,1)
	CONSTRAINT pk_pedido
	PRIMARY KEY,

	fecha_pedido DATE NOT NULL
	CONSTRAINT df_pedido_fecha
	DEFAULT GETDATE(),

	id_cliente INT NOT NULL,

	created_at DATETIME2 NOT NULL
	CONSTRAINT df_pedido_created_at
	DEFAULT SYSDATETIME(),

	updated_at DATETIME2 NOT NULL
	CONSTRAINT df_pedido_updated_at
	DEFAULT SYSDATETIME(),

	CONSTRAINT fk_pedido_cliente
	FOREIGN KEY(id_cliente)
	REFERENCES cliente(id_cliente)
);
GO

--- CREAR TABLA DETALLE_PEDIDO ---

CREATE TABLE detalle_pedido(

	num_pedido INT NOT NULL,

	num_producto INT NOT NULL,

	cant_venta INT NOT NULL
	CONSTRAINT ck_detalle_cantidad
	CHECK(cant_venta > 0),

	precio_venta DECIMAL(10,2) NOT NULL
	CONSTRAINT ck_detalle_precio
	CHECK(precio_venta > 0),

	created_at DATETIME2 NOT NULL
	CONSTRAINT df_detalle_created_at
	DEFAULT SYSDATETIME(),

	updated_at DATETIME2 NOT NULL
	CONSTRAINT df_detalle_updated_at
	DEFAULT SYSDATETIME(),

	CONSTRAINT pk_detalle_pedido
	PRIMARY KEY(num_pedido, num_producto),

	CONSTRAINT fk_detalle_pedido
	FOREIGN KEY(num_pedido)
	REFERENCES pedido(num_pedido),

	CONSTRAINT fk_detalle_producto
	FOREIGN KEY(num_producto)
	REFERENCES producto(num_producto)
);
GO
´´´
![Empresa](../../img/Construccion/Tabla4.png)

