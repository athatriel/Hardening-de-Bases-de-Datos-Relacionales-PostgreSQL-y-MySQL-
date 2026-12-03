# Hardening de Bases de Datos Relacionales (PostgreSQL y MySQL)

Laboratorio de seguridad orientado al despliegue, explotación y endurecimiento de bases de datos relacionales utilizando Docker, PostgreSQL, MySQL y Python.

## Objetivos

El laboratorio implementa las siguientes medidas de seguridad:

- Mitigación de SQL Injection mediante consultas parametrizadas.
- Principio de mínimo privilegio mediante usuarios específicos para la aplicación.
- Eliminación de exposición innecesaria de puertos.
- Auditoría y registro de eventos.
- Cifrado de comunicaciones mediante TLS.
- Cifrado en reposo mediante pgcrypto.
- Copias de seguridad y restauración.

## Estructura del proyecto

```text
.
├── app/
│   ├── Dockerfile
│   ├── requirements.txt
│   ├── vulnerable.py
│   └── seguro.py
│
├── certs/
│   ├── postgres.crt
│   └── postgres.key
│
├── mysql/
│   └── my.cnf
│
├── docker-compose.yml
├── init_mysql.sql
├── init_postgres.sql
└── README.md
```

## Requisitos

- Docker
- Docker Compose

Comprobación:

```bash
docker --version
docker compose version
```

## Despliegue

Levantar el entorno:

```bash
docker compose up -d
```

Comprobar los contenedores:

```bash
docker ps
```

## Servicios desplegados

| Servicio | Descripción |
|-----------|------------|
| PostgreSQL | Base de datos principal |
| MySQL | Base de datos secundaria |
| App | Aplicación Python de pruebas |

## Usuarios utilizados

### PostgreSQL

Administrador:

```text
postgres
```

Usuario de aplicación:

```text
appuser
```

### MySQL

Administrador:

```text
root
```

Usuario de aplicación:

```text
app
```

## Acceso a los contenedores

### PostgreSQL

```bash
docker exec -it actividad2-postgres-1 bash
```

### MySQL

```bash
docker exec -it actividad2-mysql-1 bash
```

### Aplicación

```bash
docker exec -it actividad2-app-1 bash
```

## Ejecución de la aplicación

Versión vulnerable:

```bash
python vulnerable.py
```

Versión securizada:

```bash
python seguro.py
```

## TLS

Los certificados utilizados se encuentran en:

```text
certs/
```

Se emplea un certificado autofirmado para fines exclusivamente académicos.

## Cifrado en reposo

La protección de datos sensibles se implementa mediante la extensión:

```sql
pgcrypto
```

de PostgreSQL.

## Backups

### PostgreSQL

```bash
pg_dump \
-U postgres \
-F c \
-f /tmp/backup_pg.dump \
postgres
```

### MySQL

```bash
mysqldump \
-u root \
-p \
tienda > /tmp/backup_mysql.sql
```

## Restauración

### PostgreSQL

```bash
pg_restore \
-U postgres \
-d postgres \
/tmp/backup_pg.dump
```

### MySQL

```sql
SOURCE /tmp/backup_mysql.sql;
```

## Evolución del laboratorio

El proyecto incluye dos versiones de la aplicación:

- `vulnerable.py`: versión original vulnerable a SQL Injection.
- `seguro.py`: versión corregida mediante consultas parametrizadas.

Asimismo, la configuración final incorpora:

- Usuarios de aplicación con mínimos privilegios (`appuser` y `app`).
- Eliminación de la exposición directa de PostgreSQL y MySQL al host.
- Auditoría mediante logs de conexiones y consultas.
- Comunicación cifrada mediante TLS en PostgreSQL.
- Cifrado en reposo utilizando `pgcrypto`.
- Procedimientos de backup y restauración.

## Eliminación del laboratorio

Detener contenedores:

```bash
docker compose down
```

Eliminar también los volúmenes:

```bash
docker compose down -v
```

## Autor

Alberto Villar Rodríguez

Asignatura: Seguridad en Bases de Datos, Blockchain y Big Data
