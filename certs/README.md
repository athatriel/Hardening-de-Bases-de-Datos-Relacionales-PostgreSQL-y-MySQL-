# Generación de certificados TLS

Los certificados utilizados por el laboratorio no se incluyen en el repositorio.

Para generarlos, ejecutar:

```bash
openssl req \
-x509 \
-nodes \
-newkey rsa:2048 \
-keyout postgres.key \
-out postgres.crt \
-days 365 \
-subj "/CN=postgres"
```

Los ficheros generados deben colocarse en este directorio:

```text
certs/
├── postgres.crt
└── postgres.key
```

Estos certificados son autofirmados y se utilizan únicamente con fines académicos para habilitar TLS en PostgreSQL.
