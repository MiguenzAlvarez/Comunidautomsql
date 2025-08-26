CREATE TABLE Autos (
    id_auto INT PRIMARY KEY,
    modelo VARCHAR(50),
    marca VARCHAR(50),
    precio DECIMAL(12,2)
);

INSERT INTO Autos (id_auto, modelo, marca, precio) VALUES
(1, 'Fiesta', 'Ford', 8500000),
(2, 'Onix', 'Chevrolet', 9800000),
(3, 'Corolla', 'Toyota', 12500000),
(4, 'Civic', 'Honda', 14200000),
(5, 'Kwid', 'Renault', 7900000);

CREATE TABLE Clientes (
    id_cliente INT PRIMARY KEY,
    nombre VARCHAR(50),
    apellido VARCHAR(50)
);

INSERT INTO Clientes (id_cliente, nombre, apellido) VALUES
(1, 'Ana', 'Rodríguez'),
(2, 'Luis', 'Martínez'),
(3, 'Carla', 'Gómez'),
(4, 'Tomás', 'Fernández'),
(5, 'Sofía', 'Ramírez'),
(6, 'Carlos', 'Alvarez'),
(7, 'Lautaro', 'José');

 SELECT * FROM clientes;

CREATE TABLE Ventas (
    id_venta INT PRIMARY KEY,
    id_cliente INT,
    id_auto INT,
    fecha DATE,
    FOREIGN KEY (id_cliente) REFERENCES Clientes(id_cliente),
    FOREIGN KEY (id_auto) REFERENCES Autos(id_auto)
);

INSERT INTO Ventas (id_venta, id_cliente, id_auto, fecha) VALUES
(1, 1, 3, '2022-03-15'),
(2, 2, 1, '2023-07-10'),
(3, 1, 4, '2024-01-22'),
(4, 3, 2, '2023-11-05'),
(5, 2, 5, '2025-02-18'),
(6, 4, 2, '2022-09-30'),
(7, 5, 1, '2025-06-12'),
(8, 3, 3, '2024-08-03'),
(9, 1, 5, '2025-03-27'),
(10, 5, 3, '2022-03-15');

-- Listar todos los autos ordenados por precio de menor a mayor
SELECT * FROM autos ORDER BY precio ASC;

-- Mostrar los autos cuyo precio sea menor a 10.000.000
SELECT * FROM autos WHERE precio < 10000000;

-- Obtener todos los clientes que hayan realizado al menos una compra
SELECT * FROM clientes c
JOIN ventas v ON c.id_cliente = v.id_cliente
ORDER BY v.fecha ASC;

-- Mostrar el total de autos vendidos por cada cliente
SELECT 
	c.id_cliente,
    CONCAT(c.nombre, ' ', c.apellido) AS cliente,
    COUNT(v.id_auto) AS 'total autos vendidos'
FROM clientes c
JOIN ventas v ON c.id_cliente = v.id_cliente
GROUP BY 
    c.id_cliente, c.nombre, c.apellido;
    
-- Mostrar el auto más vendido (nombre del modelo + cantidad)
SELECT 
	a.modelo,
    COUNT(v.id_auto) AS cantidad_vendida
FROM autos a
JOIN ventas v ON a.id_auto = v.id_auto 
GROUP BY a.modelo
ORDER BY 
    cantidad_vendida DESC
LIMIT 1; -- resultado corolla, total de veces vendido 3
    