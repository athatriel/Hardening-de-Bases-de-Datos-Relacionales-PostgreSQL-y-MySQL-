CREATE TABLE clientes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    ciudad VARCHAR(100)
);

INSERT INTO clientes (nombre, ciudad)
VALUES
('Juan', 'Madrid'),
('Ana', 'Barcelona');

CREATE USER 'app'@'%'
IDENTIFIED BY 'Fuerte#2025';

GRANT SELECT
ON tienda.*
TO 'app'@'%';

FLUSH PRIVILEGES;
