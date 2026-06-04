#Contenedores de sistemas gestores de base de Datos
![ImagenDocker](./img/docker.png)
##Comandos Docker con Descripcion
| Comando  | Descripcion |
|-----------|-----------|
| **Docker --version**   | _Verifica la version de Docker_    |
| **docker pull nombre_imagen**    |  _Descarga una imagen de Docker Hub_ [DockerHub] https://hub.docker.com/    |
| **docker images**     |  _Visualiza Imagenes_    |
| **docker run**     |   _Crea un Contenedor_    |
| **docker images**     |  _Visualiza Imagenes_    |
| **dokcer ps**   | _Vusualiza todos los contenedores en ejecucion_    |
| **dokcer container ls**   | _Vusualiza todos los contenedores en ejecucion_    |
| **dokcer ps -a**   | _Vusualiza todos los contenedores en ejecucion_    |
| **dokcer container ls -a**   | _Vusualiza todos los contenedores en ejecucion y no en ejecucion_    |
| **dokcer stop (nombre del contenedor)**   | _Deteniene un contenedor_    |
| **dokcer start (nombre del contenedor)**   | _Inicia un contenedor_    |
| **dokcer rm (nombre del contenedor o ID)**   | _Elimina un contenedor que no estar en ejecucion_|
| **dokcer rm -f (nombre del contenedor o ID)**   | _Elimina un contenedor que esta en ejecucion_|
| **dokcer volume ls**   | _Lista los volumenes creados que tiene docker_|
| **dokcer volume create (nombre del volumen)**   | _Este crea el volumen_|
| **dokcer volume rm (nombre del volumen)**   | _Elimina un volumen en ejecucion_|

##Comandos de Contenerodes




```
docker pull docker /getting-started
```

###Contenedor de Tutorial de Docker###

```
docker run -d --name Tutorial-Docker -p 80:80 docker/getting-started:latest
o
docker run -d --name Tutorial-Docker -p 80:80 d7933
```



###Contenerdor de MariaDB sin Volumen

```
docker run -d --name Server-MariaDBG3 -p 3342:3306 -e MARIADB_ROOT_PASSWORD=12345 d8e96
```

###Contenerdor de MariaDB con Volumen

```
docker run -d --name Server-MariaDBG3 -p 3342:3306 -e MARIADB_ROOT_PASSWORD=12345 -v vol-mariadbG3:/var/lib/mysql d8e96 
```

###Contenerdor de Pstgres con Volumen

```
docker run -d --name Server-PostgresG3 \
-p 5456:5432 -e POSTGRES_PASSWORD=12345 \
-v vol-postgresG3:/var/lib/postgresql/data eba8d

eba8ddbdd837ecfbb6ca8a26d8deec68a2f9b076660102ae641dba0f371c099b

###Contenerdor de MySQL con Volumen

```
docker run -d --name Server-MySQLG3 \
-e 5456:3306 -e POSTGRES_PASSWORD=12345 \
-v vol-postgresG3:/var/lib/postgresql/data d8e96

```

###Contenerdor de Sql_Server con Volumen
docker run -e "ACCEPT_EULA=Y" -e "MSSQL_SA_PASSWORD=P4t012345@" \
   -u 0 \
   -p 1451:1433 --name SQLServerG3 \
   -d -v vol-postgresG3:/var/opt/mssql/data \
   e07b9699a2b7
   

###**Ruta donde guarda Datos del contenedor MariaDB**
```
/var/lib/mysql
```
###**Ruta donde guarda Datos del contenedor Postgres**
```
/var/lib/postgresql/data
```
###**Ruta donde guarda Datos del contenedor SQL**
```
/var/opt/mssql
```