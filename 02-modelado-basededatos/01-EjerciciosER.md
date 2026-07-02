# Ejercicios del modelos E-R

## Ejercicio 1.
Un hospital registra informacion de sus pacientes
> De cada paciente se almacena la siguiente informacion:
- Valor que lo identifica.
- Nombre.
- Fecha de Nacimiento.
> De cada expediente medico debemos almacenar:
- Numero de expediente.
- Fecha de apertura.
- Tipo de sangre.
>Reglas del negocio:
1. Cada paciente debe tener 1 expediente medico.
2. Cada expediente medico pertenece a un paciente.
3. No puede existir un expediente sin paciente.
4. No puede existir un paciente sin expediente.

![Solucion Ejercicio 1](../img/ER/Ejercicio%201.png)

## Ejercicio 2.
Una univeridad administra profesores y cursos
> De cada profesor se almacena 
- Numero de Profesor 
- Nombre 
- Especialidad

> De cada curso se alamacena
- Numero de curso
- Nombre del curso
- Creditos

> Reglas del negocio 
1. Un profesor puede impartir varios cursos.
2. Un curso solamente puede ser impartido por 1 profesor.
3. Puede existir un profesor que actualmente no imparta cursos.
4. Todo curso debe estar asignado a 1 profesor.

>Lo que se debe realizar.

- Identificar y dibujar las entidades (en mayusculas y singular).
- Identificar y dibujar la relacion. (**IMPARTE**).
- Determinar la razon de cardinalidad.
- Determinar la participacion.

![Solucion Ejercicio 2](../img/ER/Ejercicio%202.png)

## Ejercicio 3.

Una escuela administra alumnos y materias 

> De cada alumno se alamcena:
- Matricula
- Nombre 
- Semestre

> De cada materia se alamacena: 
- Clave de la materia
- Nombre de la materia 
- Creditos
> Reglas del negocio 
1. Un alumno puede inscribirse en varias materias
2. Una materia puede tener muchos alumnos inscritos.
3. Puede existir una materia sin alumnos inscritos
4. Todo alumno debe estar inscrito en almenos 1 materia.
5. De cada inscripcion se dese almacenas:   
 
    - Fecha de Inscripcion.
    - Calificacion Final

>NOTA: La relacion se debe llamar **INSCRIBE**

![Solucion Ejercicio 3](../img/ER/Ejercicio%203.png)

## Ejercicio 4
Una empresa se dedica a la venta de productos al por mayor y necesita registrar lo siguiente:
> De los clientes necesita almacenar 
- Identidicador del cliente.
- Nombre del cliente, el cual una persona moral.
> De los pedidos
- Numero de pedido.
- Fecha del pedido.
> De los productos
- Numero de producto.
- Nombre del producto.
- Precio del producto.

> Reglas del negocio : 

1. Un cliente puede realizar muchos pedidos.
2. Cada pedido pertenece a un solo cliente.
3. Un pedido contiene varios productos.
4. Un producto puede aparecer en muchos pedidos.
5. Un pedido debe contener al menos 1 producto.
6. Un producto puede no haber sido vendido.
7. El detalle del pedido no existe sin pedido.
8. El detalle del pedido no existe sin producto.
9. El detalle del pedido almacena:
    - Cantidad vendidad
    - Precio de venta

 ![Solucion Ejercicio 4](../img/ER/Ejercicio%204.1.png)

## Ejercicio 5.

Una empresa administra departamentos, empleados, proyectos y dependientes.

> De cada departamento se almacena
 - Nombre del departamento
 - Numero del departamento
 - Empleado que lo gestiona 
 - Fecha de inico de la gestion 
 - Ubicacion(es)

 > De cada proyecto se almacena:
 - Nombre del proyecto 
 - NUmero del proyecto
 - Ubicacion

 > De cada empleado se almacena:
 - Nombre
 - Numero de Seguridad Social (NSS)
 - Direccion
 - Salario
 - Sexo
 - Fecha de nacimiento
 
 > De cada dependiente se alamcena:
 - Nombre
 - Sexo
 - Fecha de nacimiento
 - Relacion de parentesco
 
 > Reglas del negocio
1. Un departamento puede tener varias ubicaciones.
2. Un departamento controla varios proyectos.
3. Cada proyecto pertenece a un solo departamento.
4. Un empleado está asignado a un solo departamento.
5. Un departamento puede tener varios empleados.
6. Un empleado puede trabajar en varios proyectos.
7. Un proyecto puede tener varios empleados trabajando en él.
8. De cada participación de un empleado en un proyecto se debe almacenar:
 - Horas semanales trabajadas.
9. Cada departamento es gestionado por un empleado.
10. De la gestión de un departamento se debe almacenar:
11. Fecha de inicio de la gestión.
12. Un empleado tiene un supervisor directo.
13. El supervisor de un empleado también es un empleado.
14. Un empleado puede tener varios dependientes.
15. Cada dependiente pertenece a un solo empleado.

  **NOTA: Las relaciones se deben llamar:**
  
- GESTIONA (Empleado <-> Departamento)
- CONTROLA (Departamento <-> Proyecto)
- TRABAJA_EN (Empleado <-> Proyecto)
- PERTENECE (Empleado <-> Departamento)
- SUPERVISA (Empleado <-> Empleado)
- TIENE (Empleado <-> Dependiente)




