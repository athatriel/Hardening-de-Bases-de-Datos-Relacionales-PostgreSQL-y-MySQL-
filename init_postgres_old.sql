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
