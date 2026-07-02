# Diccionario de Datos de la Base de Datos Hospital

# 1. Información General

| Elemento | Valor |
| :--- | :--- |
| Proyecto | Base de Datos de un Hospital |
| Versión | 1.0 |
| Fecha | 27 de junio de 2026 |
| Elaboró | Beatriz Adriana Judith Santiago Nieto |
| SGBD | SQL Server |

---

# 2. Descripción del Sistema de Base de Datos

El sistema administra la siguiente información:

- Pacientes
- Expedientes

Su objetivo es controlar la identificación de cada paciente y garantizar la vinculación permanente y única con su historial clínico.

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

## Tabla: Paciente

**Descripción:** *Almacena la información personal de los pacientes registrados.*

| Campo | Tipo | Longitud | Restricciones | Descripción |
| :--- | :--- | :---: | :--- | :--- |
| num_paciente | INT | - | PK, AI, NN | Identificador único del paciente |
| nombre | VARCHAR | 100 | NN | Nombre del paciente |
| apellido_1 | VARCHAR | 50 | NN | Apellido paterno |
| apellido_2 | VARCHAR | 50 | NULL | Apellido materno |
| fecha_naci | DATE | - | NN | Fecha de nacimiento |

---

## Tabla: Expediente

**Descripción:** *Almacena la información médica específica vinculada a un paciente.*

| Campo | Tipo | Longitud | Restricciones | Descripción |
| :--- | :--- | :---: | :--- | :--- |
| num_expediente | INT | - | PK, AI, NN | Identificador único del expediente |
| fecha_apertura | DATE | - | NN | Fecha de creación del expediente |
| tipo_de_sangre | VARCHAR | 5 | NN | Grupo sanguíneo y factor RH |
| num_paciente | INT | - | FK, NN, UQ | Identificador del paciente |

---

# 5. Relaciones

| Relación | Cardinalidad | Descripción |
| :--- | :---: | :--- |
| Paciente → Expediente | 1:1 | Cada paciente debe tener un único expediente médico asignado. |
| Expediente → Paciente | 1:1 | Cada expediente médico pertenece a un único paciente. |

---

# 6. Matriz de Claves Foráneas

| Tabla | Campo FK | Referencia |
| :--- | :--- | :--- |
| Expediente | num_paciente | Paciente (num_paciente) |

---

# 7. Integridad Referencial

| Código | Descripción |
| :--- | :--- |
| IR-01 | No se puede registrar un expediente médico sin estar asociado a un paciente válido existente. |
| IR-02 | No se puede eliminar un paciente si tiene un expediente médico asociado, evitando registros huérfanos. |
| IR-03 | La actualización del identificador de un paciente (`num_paciente`) debe replicarse automáticamente en su expediente correspondiente. |

---

# 8. Reglas de Negocio

| Código | Regla |
| :--- | :--- |
| RN-01 | Cada paciente debe tener un expediente médico. |
| RN-02 | Cada expediente médico pertenece a un único paciente. |
| RN-03 | No puede existir un expediente sin un paciente asociado. |
| RN-04 | No puede existir un paciente sin un expediente médico. |

---

# 9. Diagrama Relacional

![Diagrama Relacional](../img/Relacional/Ejercicio%201%20Relacional.png)