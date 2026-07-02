# Diccionario de Datos de la Base de Datos Universidad

# 1. Información General

| Elemento | Valor |
| :--- | :--- |
| Proyecto | Sistema de Control Profesores |
| Versión | 1.0 |
| Fecha | 27 de junio de 2026 |
| Elaboró | Beatriz Adriana Judith Santiago Nieto |
| SGBD | SQL Server |

---

# 2. Descripción del Sistema de Base de Datos

El sistema administra la siguiente información:

- Profesores
- Cursos
- Especialidades

Su objetivo es controlar la carga académica de los docentes y la asignación eficiente de los cursos, garantizando la trazabilidad de la especialidad académica de cada profesor dentro de la institución.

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

## Tabla: Profesor

**Descripción:** *Almacena la información académica y personal de los docentes.*

| Campo | Tipo | Longitud | Restricciones | Descripción |
| :--- | :--- | :---: | :--- | :--- |
| id_profesor | INT | - | PK, AI, NN | Identificador único del profesor |
| nombre | NVARCHAR | 100 | NN | Nombre del profesor |
| apellido_1 | NVARCHAR | 20 | NN | Apellido paterno |
| apellido_2 | NVARCHAR | 20 | NULL | Apellido materno |

---

## Tabla: Curso

**Descripción:** *Almacena los cursos impartidos por los docentes.*

| Campo | Tipo | Longitud | Restricciones | Descripción |
| :--- | :--- | :---: | :--- | :--- |
| id_curso | INT | - | PK, AI, NN | Identificador único del curso |
| nombre_curso | NVARCHAR | 20 | UQ, NN | Nombre del curso |
| creditos | INT | - | NN, CK (>0) | Créditos del curso |
| id_profesor | INT | - | FK, NN | Profesor que imparte el curso |

---

## Tabla: Especialidad

**Descripción:** *Catálogo maestro de las áreas de especialidad disponibles para los profesores.*

| Campo | Tipo | Longitud | Restricciones | Descripción |
| :--- | :--- | :---: | :--- | :--- |
| num_especialidad | INT | - | PK, AI, NN | Identificador único de la especialidad |
| nom_especialidad | NVARCHAR | 30 | UQ, NN | Nombre de la especialidad |
| id_profesor | INT | - | FK, NN | Profesor al que pertenece la especialidad |

---

# 5. Relaciones

| Relación | Cardinalidad | Descripción |
| :--- | :---: | :--- |
| Profesor → Curso | 1:N | Un profesor puede impartir varios cursos. |
| Curso → Profesor | N:1 | Cada curso es impartido por un único profesor. |
| Profesor → Especialidad | 1:N | Un profesor puede tener registradas varias especialidades. |
| Especialidad → Profesor | N:1 | Cada especialidad está asociada a un único profesor. |

---

# 6. Matriz de Claves Foráneas

| Tabla | Campo FK | Referencia |
| :--- | :--- | :--- |
| Curso | id_profesor | Profesor (id_profesor) |
| Especialidad | id_profesor | Profesor (id_profesor) |

---

# 7. Integridad Referencial

| Código | Descripción |
| :--- | :--- |
| IR-01 | No se puede registrar un curso sin estar asociado a un profesor válido existente. |
| IR-02 | No se puede registrar una especialidad sin estar asociada a un profesor válido existente. |
| IR-03 | No se puede eliminar un profesor del sistema si tiene cursos o especialidades vinculadas. |
| IR-04 | La actualización del identificador de un profesor (`id_profesor`) debe replicarse automáticamente en las tablas **Curso** y **Especialidad**. |

---

# 8. Reglas de Negocio

| Código | Regla |
| :--- | :--- |
| RN-01 | Un profesor puede impartir varios cursos. |
| RN-02 | Un curso solamente puede ser impartido por un profesor. |
| RN-03 | Puede existir un profesor que actualmente no imparta cursos. |
| RN-04 | Todo curso debe estar asignado a un profesor. |
| RN-05 | Cada especialidad está ligada directamente al registro de un profesor. |

---

# 9. Diagrama Relacional

![Diagrama Relacional](../img/Relacional/Ejercicio%202%20Relacional.png)