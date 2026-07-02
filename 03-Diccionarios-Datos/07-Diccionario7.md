# Diccionario de Datos de la Base de Datos Credenciales

# 1. Información General

| Elemento | Valor |
| :--- | :--- |
| Proyecto | Sistema Integral Escolar y Administrativo |
| Versión | 1.0 |
| Fecha | 28 de junio de 2026 |
| Elaboró | Beatriz Adriana Judith Santiago Nieto |
| SGBD | SQL Server |

---

# 2. Descripción del Sistema de Base de Datos

El sistema administra la siguiente información:

- Alumnos
- Teléfonos
- Credenciales
- Materias
- Profesores
- Departamentos
- Dependientes
- Proyectos
- Participaciones

Su objetivo es gestionar de manera integral la información académica y administrativa de una institución educativa, vinculando el historial académico de los alumnos, la administración del personal docente y la participación en proyectos institucionales mediante una estructura relacional.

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

---

# 4. Diccionario de Datos

## Tabla: Alumno

**Descripción:** *Almacena la información personal y académica de los estudiantes.*

| Campo | Tipo | Longitud | Restricciones | Descripción |
| :--- | :--- | :---: | :--- | :--- |
| Matricula | VARCHAR | 20 | PK, NN | Identificador único del alumno |
| Nombre | NVARCHAR | 50 | NN | Nombre del alumno |
| Apellido1 | NVARCHAR | 50 | NN | Apellido paterno |
| Apellido2 | NVARCHAR | 50 | NULL | Apellido materno |
| Correo | NVARCHAR | 50 | UQ | Correo electrónico |
| FechaNaci | DATE | - | NN | Fecha de nacimiento |

---

## Tabla: Materia

**Descripción:** *Catálogo de las asignaturas impartidas en la institución.*

| Campo | Tipo | Longitud | Restricciones | Descripción |
| :--- | :--- | :---: | :--- | :--- |
| ClaveMateria | INT | - | PK, NN | Identificador de la materia |
| NombreMateria | NVARCHAR | 50 | NN | Nombre de la materia |
| Creditos | INT | - | NN, CK (>0) | Créditos otorgados |
| NumProf | INT | - | FK, NN | Profesor responsable |

---

## Tabla: Cursa

**Descripción:** *Tabla asociativa que registra la inscripción de los alumnos en las materias.*

| Campo | Tipo | Longitud | Restricciones | Descripción |
| :--- | :--- | :---: | :--- | :--- |
| Matricula | VARCHAR | 20 | PK, FK, NN | Alumno inscrito |
| ClaveMateria | INT | - | PK, FK, NN | Materia cursada |
| FechaInscrip | DATE | - | NN | Fecha de inscripción |
| CalificacionFinal | DECIMAL | - | CK (>=0) | Calificación final obtenida |

---

## Tabla: Profesor

**Descripción:** *Almacena la información laboral de los profesores.*

| Campo | Tipo | Longitud | Restricciones | Descripción |
| :--- | :--- | :---: | :--- | :--- |
| NumProf | INT | - | PK, NN | Identificador del profesor |
| Nombre | NVARCHAR | 50 | NN | Nombre del profesor |
| Apellido1 | NVARCHAR | 50 | NN | Apellido paterno |
| Apellido2 | NVARCHAR | 50 | NULL | Apellido materno |
| NumDepFK | INT | - | FK, NN | Departamento al que pertenece |

---

## Tabla: Proyecto

**Descripción:** *Almacena los proyectos institucionales.*

| Campo | Tipo | Longitud | Restricciones | Descripción |
| :--- | :--- | :---: | :--- | :--- |
| NumProyecto | INT | - | PK, NN | Identificador del proyecto |
| Nombre | NVARCHAR | 50 | NN | Nombre del proyecto |
| Presupuesto | MONEY | - | CK (>0) | Presupuesto asignado |

---

## Tabla: Participa

**Descripción:** *Registra la participación de los profesores en los proyectos institucionales.*

| Campo | Tipo | Longitud | Restricciones | Descripción |
| :--- | :--- | :---: | :--- | :--- |
| NumProfFK | INT | - | PK, FK, NN | Profesor participante |
| NumProyFK | INT | - | PK, FK, NN | Proyecto asignado |
| Rol | NVARCHAR | 30 | NN | Función desempeñada |

---

## Tabla: Telefono

**Descripción:** *Almacena los números telefónicos registrados por cada alumno.*

| Campo | Tipo | Longitud | Restricciones | Descripción |
| :--- | :--- | :---: | :--- | :--- |
| ClaveTel | INT | - | PK, NN | Identificador del teléfono |
| Telefono | VARCHAR | 15 | NN | Número telefónico |
| Matricula | VARCHAR | 20 | FK, NN | Alumno propietario |

---

## Tabla: Credencial

**Descripción:** *Registra la información de las credenciales emitidas para los alumnos.*

| Campo | Tipo | Longitud | Restricciones | Descripción |
| :--- | :--- | :---: | :--- | :--- |
| NumCred | INT | - | PK, NN | Identificador de la credencial |
| FechaExp | DATE | - | NN | Fecha de expedición |
| Vigencia | DATE | - | NN | Fecha de vencimiento |
| Matricula | VARCHAR | 20 | FK, NN, UQ | Alumno propietario |

---

## Tabla: Departamento

**Descripción:** *Catálogo de departamentos académicos.*

| Campo | Tipo | Longitud | Restricciones | Descripción |
| :--- | :--- | :---: | :--- | :--- |
| NumDep | INT | - | PK, NN | Identificador del departamento |
| NombreDep | NVARCHAR | 30 | NN | Nombre del departamento |
| Edificio | NVARCHAR | 50 | NN | Edificio donde se ubica |

---

## Tabla: Dependiente

**Descripción:** *Registra la información de los dependientes de cada profesor.*

| Campo | Tipo | Longitud | Restricciones | Descripción |
| :--- | :--- | :---: | :--- | :--- |
| NombreDepend | NVARCHAR | 30 | PK, NN | Nombre del dependiente |
| NumProfesor | INT | - | FK, NN | Profesor asociado |
| FechaNaci | DATE | - | NN | Fecha de nacimiento |
| Parentesco | NVARCHAR | 30 | NN | Parentesco con el profesor |

---

# 5. Relaciones

| Relación | Cardinalidad | Descripción |
| :--- | :---: | :--- |
| Alumno → Cursa | 1:N | Un alumno puede cursar varias materias. |
| Materia → Cursa | 1:N | Una materia puede ser cursada por muchos alumnos. |
| Alumno → Telefono | 1:N | Un alumno puede registrar varios números telefónicos. |
| Alumno → Credencial | 1:1 | Cada alumno posee una única credencial. |
| Profesor → Materia | 1:N | Un profesor puede impartir varias materias. |
| Departamento → Profesor | 1:N | Un departamento tiene varios profesores. |
| Profesor → Dependiente | 1:N | Un profesor puede registrar varios dependientes. |
| Profesor ↔ Proyecto | N:M | Relación resuelta mediante la tabla **Participa**. |

---

# 6. Matriz de Claves Foráneas

| Tabla | Campo FK | Referencia |
| :--- | :--- | :--- |
| Cursa | Matricula | Alumno (Matricula) |
| Cursa | ClaveMateria | Materia (ClaveMateria) |
| Materia | NumProf | Profesor (NumProf) |
| Profesor | NumDepFK | Departamento (NumDep) |
| Participa | NumProfFK | Profesor (NumProf) |
| Participa | NumProyFK | Proyecto (NumProyecto) |
| Telefono | Matricula | Alumno (Matricula) |
| Credencial | Matricula | Alumno (Matricula) |
| Dependiente | NumProfesor | Profesor (NumProf) |

---

# 7. Integridad Referencial

| Código | Descripción |
| :--- | :--- |
| IR-01 | No se puede registrar una inscripción sin que existan el alumno y la materia correspondientes. |
| IR-02 | No se puede eliminar un profesor mientras tenga materias, dependientes o participaciones asociadas. |
| IR-03 | No se puede emitir una credencial para un alumno inexistente. |
| IR-04 | La actualización de las llaves primarias debe propagarse automáticamente a las tablas relacionadas. |
| IR-05 | No se puede registrar un teléfono sin un alumno válido. |

---

# 8. Reglas de Negocio

| Código | Regla |
| :--- | :--- |
| RN-01 | Todo profesor debe pertenecer a un departamento. |
| RN-02 | Un alumno puede cursar múltiples materias y cada inscripción almacena una calificación final. |
| RN-03 | Cada alumno debe contar con una única credencial vigente. |
| RN-04 | Un alumno puede registrar uno o varios números telefónicos. |
| RN-05 | La participación de un profesor en un proyecto debe registrarse mediante la tabla **Participa**. |
| RN-06 | Un profesor puede tener registrados varios dependientes. |

---

# 9. Diagrama Relacional

![Diagrama Relacional](../img/Relacional/Ejercicio%207%20Relacional.png)