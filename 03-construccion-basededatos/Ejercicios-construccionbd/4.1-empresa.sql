CREATE DATABASE empresa2;
GO

USE empresa2;
GO

--- CREAR TABLA CLIENTE ---

CREATE TABLE cliente(
	cliente_id INT NOT NULL IDENTITY(1,1)
	CONSTRAINT pk_cliente
	PRIMARY KEY,
	nombre_cliente VARCHAR(60) NOT NULL
	CONSTRAINT uq_cliente_nombre
	UNIQUE,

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
	producto_id INT NOT NULL IDENTITY(1,1)
	CONSTRAINT pk_producto
	updated_at DATETIME2 NOT NULL
	CONSTRAINT df_producto_updated_at
	DEFAULT SYSDATETIME()
);
GO

--- CREAR TABLA PEDIDO ---

CREATE TABLE pedido(
	pedido_id INT NOT NULL IDENTITY(1,1)
	CONSTRAINT pk_pedido
	PRIMARY KEY,
	fecha_pedido DATE NOT NULL
	CONSTRAINT df_pedido_fecha
	DEFAULT GETDATE(),
	cliente_id INT NOT NULL,

	created_at DATETIME2 NOT NULL
	CONSTRAINT df_pedido_created_at
	DEFAULT SYSDATETIME(),

	updated_at DATETIME2 NOT NULL
	CONSTRAINT df_pedido_updated_at
	DEFAULT SYSDATETIME(),

	CONSTRAINT fk_pedido_cliente
	FOREIGN KEY(cliente_id)
	REFERENCES cliente(cliente_id)
);
GO

--- CREAR TABLA DETALLE PEDIDO ---

CREATE TABLE detalle_pedido(
	num_detalles INT NOT NULL IDENTITY(1,1)
	CONSTRAINT pk_detalle_pedido
	PRIMARY KEY,
	cantidad INT NOT NULL
	CONSTRAINT ck_detalle_cantidad
	CHECK(cantidad > 0),
	precio_venta DECIMAL(10,2) NOT NULL
	CONSTRAINT ck_detalle_precio
	CHECK(precio_venta > 0),
	pedido_id INT NOT NULL,
	producto_id INT NOT NULL,

	created_at DATETIME2 NOT NULL
	CONSTRAINT df_detalle_created_at
	DEFAULT SYSDATETIME(),

	updated_at DATETIME2 NOT NULL
	CONSTRAINT df_detalle_updated_at
	DEFAULT SYSDATETIME(),

	CONSTRAINT fk_detalle_pedido
	FOREIGN KEY(pedido_id)
	REFERENCES pedido(pedido_id),

	CONSTRAINT fk_detalle_producto
	FOREIGN KEY(producto_id)
	REFERENCES producto(producto_id)
);
GO