# Diccionario de Datos de la Base de Datos Inglés V2

# 1. Información General

| Elemento | Valor |
| :--- | :--- |
| Proyecto | Sistema de Control Empresarial |
| Versión | 1.0 |
| Fecha | 28 de junio de 2026 |
| Elaboró | Beatriz Adriana Judith Santiago Nieto |
| SGBD | SQL Server |

---

# 2. Descripción del Sistema de Base de Datos

El sistema administra la siguiente información:

- Empleados
- Departamentos
- Proyectos
- Dependientes
- Ubicaciones

Su objetivo es administrar la estructura organizacional de la empresa, incluyendo empleados, departamentos, proyectos, ubicaciones y dependientes. Además, permite controlar la jerarquía de supervisión, la asignación de empleados a departamentos y su participación en proyectos mediante una estructura relacional optimizada.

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

## Tabla: Employee

**Descripción:** *Almacena la información general de los empleados, incluyendo su jerarquía dentro de la empresa.*

| Campo | Tipo | Longitud | Restricciones | Descripción |
| :--- | :--- | :---: | :--- | :--- |
| Ssn | INT | - | PK, AI, NN | Identificador único del empleado |
| Firstname | NVARCHAR | 50 | NN | Nombre del empleado |
| Lastname | NVARCHAR | 50 | NN | Apellido del empleado |
| Birthday | DATE | - | NN | Fecha de nacimiento |
| Salary | MONEY | - | NN, CK (>0) | Salario del empleado |
| Address | NVARCHAR | 50 | NN | Dirección del empleado |
| Sex | CHAR | 1 | NN | Sexo del empleado |
| Jef | INT | - | FK | Identificador del jefe inmediato |

---

## Tabla: Department

**Descripción:** *Almacena la información de los departamentos de la empresa.*

| Campo | Tipo | Longitud | Restricciones | Descripción |
| :--- | :--- | :---: | :--- | :--- |
| Number | INT | - | PK, NN | Identificador del departamento |
| Name | NVARCHAR | 30 | NN | Nombre del departamento |
| Manager | INT | - | FK, NN | Empleado que administra el departamento |
| StartDate | DATE | - | NN | Fecha de creación del departamento |

---

## Tabla: Project

**Descripción:** *Registra los proyectos desarrollados por cada departamento.*

| Campo | Tipo | Longitud | Restricciones | Descripción |
| :--- | :--- | :---: | :--- | :--- |
| Number | INT | - | PK, NN | Identificador del proyecto |
| Name | NVARCHAR | 30 | NN | Nombre del proyecto |
| Location | NVARCHAR | 30 | NN | Ubicación del proyecto |
| NumberDep | INT | - | FK, NN | Departamento responsable |

---

## Tabla: Work_On

**Descripción:** *Registra la participación de los empleados en los proyectos.*

| Campo | Tipo | Longitud | Restricciones | Descripción |
| :--- | :--- | :---: | :--- | :--- |
| Ssn | INT | - | PK, FK, NN | Empleado participante |
| NumberProy | INT | - | PK, FK, NN | Proyecto asignado |
| Hours | DECIMAL | - | NN | Horas trabajadas |

---

## Tabla: Dependent

**Descripción:** *Almacena la información de los dependientes de cada empleado.*

| Campo | Tipo | Longitud | Restricciones | Descripción |
| :--- | :--- | :---: | :--- | :--- |
| Ssn | INT | - | PK, FK, NN | Empleado titular |
| Name | NVARCHAR | 30 | PK, NN | Nombre del dependiente |
| Sex | CHAR | 1 | NN | Sexo del dependiente |
| Relationship | NVARCHAR | 30 | NN | Relación con el empleado |
| Birthday | DATE | - | NN | Fecha de nacimiento |

---

## Tabla: Department_Location

**Descripción:** *Registra las diferentes ubicaciones físicas de cada departamento.*

| Campo | Tipo | Longitud | Restricciones | Descripción |
| :--- | :--- | :---: | :--- | :--- |
| NumLocation | INT | - | PK, NN | Identificador de la ubicación |
| NumberDep | INT | - | FK, NN | Departamento al que pertenece |
| Location | NVARCHAR | 50 | NN | Ubicación del departamento |

---

# 5. Relaciones

| Relación | Cardinalidad | Descripción |
| :--- | :---: | :--- |
| Employee → Employee | 1:N | Un empleado puede supervisar a varios empleados. |
| Department → Employee | 1:N | Un departamento puede tener varios empleados. |
| Department → Project | 1:N | Un departamento administra varios proyectos. |
| Employee ↔ Project | N:M | Relación resuelta mediante la tabla **Work_On**. |
| Employee → Dependent | 1:N | Un empleado puede tener varios dependientes. |
| Department → Department_Location | 1:N | Un departamento puede tener varias ubicaciones. |

---

# 6. Matriz de Claves Foráneas

| Tabla | Campo FK | Referencia |
| :--- | :--- | :--- |
| Employee | Jef | Employee (Ssn) |
| Department | Manager | Employee (Ssn) |
| Project | NumberDep | Department (Number) |
| Work_On | Ssn | Employee (Ssn) |
| Work_On | NumberProy | Project (Number) |
| Dependent | Ssn | Employee (Ssn) |
| Department_Location | NumberDep | Department (Number) |

---

# 7. Integridad Referencial

| Código | Descripción |
| :--- | :--- |
| IR-01 | Un empleado no puede ser su propio jefe para evitar ciclos en la jerarquía organizacional. |
| IR-02 | No se puede registrar un dependiente sin un empleado válido. |
| IR-03 | No se puede registrar la participación de un empleado en un proyecto si no existen el empleado y el proyecto. |
| IR-04 | La actualización del identificador del empleado (`Ssn`) debe propagarse automáticamente a las tablas relacionadas. |
| IR-05 | No se puede eliminar un departamento mientras tenga empleados, proyectos o ubicaciones asociadas. |

---

# 8. Reglas de Negocio

| Código | Regla |
| :--- | :--- |
| RN-01 | Un empleado pertenece a un único departamento, pero puede participar en varios proyectos. |
| RN-02 | Todo proyecto pertenece a un único departamento. |
| RN-03 | La participación de un empleado en un proyecto debe registrarse en la tabla **Work_On**. |
| RN-04 | Un empleado puede tener varios dependientes registrados. |
| RN-05 | Un departamento puede operar en una o varias ubicaciones físicas. |

---

# 9. Diagrama Relacional

![Diagrama Relacional](../img/Relacional/Ejercicio%206%20Relacional.png)