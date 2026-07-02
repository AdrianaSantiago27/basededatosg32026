# Diccionario de Datos de la Base de Datos Empresa


# 1. Información General

| Elemento | Valor |
| :--- | :--- |
| Proyecto | Sistema de Control Empresarial Ventas|
| Versión | 1.0 |
| Fecha | 28 de junio de 2026 |
| Elaboró | Beatriz Adriana Judith Santiago Nieto |
| SGBD | SQL Server |

---

# 2. Descripción del Sistema de Base de Datos

El sistema administra la siguiente información:

- Clientes
- Pedidos de venta
- Detalles del pedido
- Productos

Su objetivo es gestionar el ciclo de ventas, garantizando la trazabilidad entre los clientes, los pedidos realizados y los productos adquiridos, manteniendo el historial de precios y cantidades vendidas.

---

# 3. Catálogo de Restricciones

| Código | Significado |
| :--- | :--- |
| PK | Primary Key |
| FK | Foreign Key |
| NN | Not Null |
| UQ | Unique |
| AI | Auto Increment |
| CK | Check |
| DF | Default |

---

# 4. Diccionario de Datos

## Tabla: Cliente

**Descripción:** *Almacena la información de los clientes registrados en la empresa. Esta tabla funciona como el catálogo maestro para identificar a quién pertenecen los pedidos realizados.*

| Campo | Tipo | Longitud | Restricciones | Descripción |
| :--- | :--- | :---: | :--- | :--- |
| id_cliente | INT | - | PK, NN | Identificador único del cliente |
| nombre | NVARCHAR | 50 | NN | Nombre del cliente |
| apellido_1 | NVARCHAR | 30 | NN | Apellido paterno |
| apellido_2 | NVARCHAR | 20 | NULL | Apellido materno |
| fecha_naci | DATE | - | NN | Fecha de nacimiento |

---

## Tabla: Pedido

**Descripción:** *Almacena cada operación comercial realizada por los clientes, registrando la fecha del pedido y el cliente que efectuó la compra.*

| Campo | Tipo | Longitud | Restricciones | Descripción |
| :--- | :--- | :---: | :--- | :--- |
| num_pedido | INT | - | PK, NN | Identificador único del pedido |
| fecha_pedido | DATE | - | NN | Fecha en que se realizó el pedido |
| id_cliente | INT | - | FK, NN | Cliente que realiza el pedido |

---

## Tabla: Producto

**Descripción:** *Almacena los productos disponibles para la venta y su precio base actual.*

| Campo | Tipo | Longitud | Restricciones | Descripción |
| :--- | :--- | :---: | :--- | :--- |
| numero_producto | INT | - | PK, NN | Identificador único del producto |
| nombre_producto | NVARCHAR | 30 | NN | Nombre del producto |
| precio_producto | MONEY | - | NN, CK (>0) | Precio del producto |

---

## Tabla: Detalle_del_Pedido

**Descripción:** *Almacena los productos incluidos en cada pedido, la cantidad vendida y el precio aplicado al momento de la venta, preservando el historial de transacciones.*

| Campo | Tipo | Longitud | Restricciones | Descripción |
| :--- | :--- | :---: | :--- | :--- |
| numero_pedido | INT | - | PK, FK, NN | Referencia al pedido |
| numero_producto | INT | - | PK, FK, NN | Referencia al producto |
| cantidad_venta | INT | - | NN, CK (>0) | Cantidad de unidades vendidas |
| precio_venta | MONEY | - | NN, CK (>0) | Precio de venta aplicado |

---

# 5. Relaciones

| Relación | Cardinalidad | Descripción |
| :--- | :---: | :--- |
| Cliente → Pedido | 1:N | Un cliente puede realizar muchos pedidos. |
| Pedido → Detalle_del_Pedido | 1:N | Un pedido puede contener varios productos mediante sus detalles. |
| Producto → Detalle_del_Pedido | 1:N | Un producto puede aparecer en muchos detalles de pedido. |

---

# 6. Matriz de Claves Foráneas

| Tabla | Campo FK | Referencia |
| :--- | :--- | :--- |
| Pedido | id_cliente | Cliente (id_cliente) |
| Detalle_del_Pedido | numero_pedido | Pedido (num_pedido) |
| Detalle_del_Pedido | numero_producto | Producto (numero_producto) |

---

# 7. Integridad Referencial

| Código | Descripción |
| :--- | :--- |
| IR-01 | No se puede registrar un pedido sin estar asociado a un cliente válido. |
| IR-02 | No se puede registrar un detalle de pedido sin un pedido y un producto válidos. |
| IR-03 | No se puede eliminar un pedido mientras existan registros asociados en **Detalle_del_Pedido**. |
| IR-04 | No se puede eliminar un producto mientras existan registros asociados en **Detalle_del_Pedido**. |

---

# 8. Reglas de Negocio

| Código | Regla |
| :--- | :--- |
| RN-01 | Un cliente puede realizar muchos pedidos. |
| RN-02 | Cada pedido pertenece a un único cliente. |
| RN-03 | Un pedido puede contener varios productos. |
| RN-04 | Un producto puede aparecer en muchos pedidos. |
| RN-05 | Todo pedido debe contener al menos un producto. |
| RN-06 | Puede existir un producto que aún no haya sido vendido. |
| RN-07 | No puede existir un detalle de pedido sin un pedido asociado. |
| RN-08 | No puede existir un detalle de pedido sin un producto asociado. |
| RN-09 | El detalle del pedido almacena la cantidad vendida y el precio de venta aplicado. |

---

# 9. Diagrama Relacional

![Diagrama Relacional](../img/Relacional/Ejercicio%204%20Relacional.png)