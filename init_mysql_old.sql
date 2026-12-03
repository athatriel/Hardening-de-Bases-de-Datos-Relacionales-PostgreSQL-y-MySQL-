CREATE TABLE clientes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    ciudad VARCHAR(100)
);

INSERT INTO clientes (nombre, ciudad)
VALUES
('Juan', 'Madrid'),
('Ana', 'Barcelona');
