CREATE TABLE usuarios (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100),
    email VARCHAR(255)
);

INSERT INTO usuarios (nombre,email)
VALUES
('admin','admin@empresa.local'),
('alberto','alberto@empresa.local'),
('usuario','usuario@empresa.local');

CREATE EXTENSION IF NOT EXISTS pgcrypto;

ALTER TABLE usuarios
ADD COLUMN email_enc BYTEA;

UPDATE usuarios
SET email_enc = pgp_sym_encrypt(
    email,
    'Pass#Demo2025'
);

CREATE ROLE appuser
LOGIN
PASSWORD 'Fuerte#2025';

GRANT CONNECT ON DATABASE postgres TO appuser;
GRANT USAGE ON SCHEMA public TO appuser;
GRANT SELECT ON TABLE usuarios TO appuser;

ALTER SYSTEM SET log_connections = 'on';
ALTER SYSTEM SET log_disconnections = 'on';
ALTER SYSTEM SET log_min_error_statement = error;
ALTER SYSTEM SET log_statement = 'ddl';

ALTER SYSTEM SET ssl = 'on';
ALTER SYSTEM SET ssl_cert_file = '/certs/postgres.crt';
ALTER SYSTEM SET ssl_key_file = '/certs/postgres.key';


