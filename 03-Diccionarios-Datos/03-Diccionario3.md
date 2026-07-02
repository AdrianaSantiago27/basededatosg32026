# Diccionario de Datos de la Base de Datos Escuela


# 1. Información General

| Elemento | Valor |
| :--- | :--- |
| Proyecto | Base de Datos Registro de Alumnos - Materias |
| Versión | 1.0 |
| Fecha | 27 de junio de 2026 |
| Elaboró | Beatriz Adriana Judith Santiago Nieto |
| SGBD | SQL Server |

---

# 2. Descripción del Sistema de Base de Datos

El sistema administra la siguiente información:

- Alumnos
- Materias
- Inscripciones

Su objetivo es gestionar el proceso de inscripción escolar y el historial académico, garantizando la correcta vinculación entre los alumnos y las materias que cursan, así como el registro histórico de sus calificaciones.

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

## Tabla: Alumno

**Descripción:** *Almacena la información personal y académica de los estudiantes registrados en la institución.*

| Campo | Tipo | Longitud | Restricciones | Descripción |
| :--- | :--- | :---: | :--- | :--- |
| id_alumno | INT | - | PK, AI, NN | Identificador único del alumno |
| matricula | VARCHAR | 10 | NN, UQ | Clave de control del alumno |
| nombre | NVARCHAR | 30 | NN | Nombre del estudiante |
| apellido_1 | NVARCHAR | 20 | NN | Apellido paterno |
| apellido_2 | NVARCHAR | 20 | NULL | Apellido materno |
| semestre | INT | - | NN, CK (>0) | Semestre que cursa el alumno |

---

## Tabla: Materia

**Descripción:** *Almacena las asignaturas disponibles que pueden ser cursadas por los alumnos.*

| Campo | Tipo | Longitud | Restricciones | Descripción |
| :--- | :--- | :---: | :--- | :--- |
| id_materia | INT | - | PK, AI, NN | Identificador único de la materia |
| nombre | VARCHAR | 20 | NN, UQ | Nombre de la asignatura |
| creditos | INT | - | NN, CK (>0) | Créditos de la asignatura |

---

## Tabla: Inscribe

**Descripción:** *Almacena la relación muchos a muchos entre alumnos y materias, registrando las inscripciones y la calificación obtenida.*

| Campo | Tipo | Longitud | Restricciones | Descripción |
| :--- | :--- | :---: | :--- | :--- |
| id_alumno | INT | - | PK, FK, NN | Referencia al alumno inscrito |
| id_materia | INT | - | PK, FK, NN | Referencia a la materia cursada |
| fecha_inscripcion | DATE | - | NN | Fecha en la que se realizó la inscripción |
| cali_final | DECIMAL | - | NN, CK (>=0) | Calificación final obtenida |

---

# 5. Relaciones

| Relación | Cardinalidad | Descripción |
| :--- | :---: | :--- |
| Alumno → Inscribe | 1:N | Un alumno puede tener varias inscripciones en distintas materias. |
| Materia → Inscribe | 1:N | Una materia puede estar presente en múltiples inscripciones de alumnos. |

---

# 6. Matriz de Claves Foráneas

| Tabla | Campo FK | Referencia |
| :--- | :--- | :--- |
| Inscribe | id_alumno | Alumno (id_alumno) |
| Inscribe | id_materia | Materia (id_materia) |

---

# 7. Integridad Referencial

| Código | Descripción |
| :--- | :--- |
| IR-01 | No se puede registrar una inscripción sin que `id_alumno` e `id_materia` existan previamente en sus respectivas tablas. |
| IR-02 | No se puede eliminar un alumno del sistema si cuenta con inscripciones vinculadas. |
| IR-03 | No se puede eliminar una materia si existen alumnos inscritos en ella. |
| IR-04 | La actualización del identificador de un alumno (`id_alumno`) o de una materia (`id_materia`) debe replicarse automáticamente en la tabla **Inscribe**. |

---

# 8. Reglas de Negocio

| Código | Regla |
| :--- | :--- |
| RN-01 | Un alumno puede inscribirse en varias materias. |
| RN-02 | Una materia puede tener muchos alumnos inscritos. |
| RN-03 | Puede existir una materia sin alumnos inscritos. |
| RN-04 | Todo alumno debe estar inscrito en al menos una materia. |
| RN-05 | De cada inscripción se debe almacenar la fecha de inscripción y la calificación final. |

---

# 9. Diagrama Relacional

![Diagrama Relacional](../img/Relacional/Ejercicio%203%20Relacional.png)