-- CREACION BASE DE DATOS --
CREATE DATABASE Ventas_Tech_DB;

USE Ventas_Tech_DB;

----------------------- SECCION DDL--------------------------------------
-- ELIMINACION DE TABLAS EXISTENTES--
DROP TABLE IF EXISTS ventas;
DROP TABLE IF EXISTS productos;
DROP TABLE IF EXISTS clientes;
DROP TABLE IF EXISTS categorias;

-- CREACION TABLAS --
CREATE TABLE categorias (
id_categoria INT IDENTITY (1,1) PRIMARY KEY,
nombre_categoria VARCHAR (50) NOT NULL,
descripcion VARCHAR (200)
);

CREATE TABLE clientes (
id_cliente INT IDENTITY (1,1) PRIMARY KEY,
nombre VARCHAR (100) NOT NULL,
email VARCHAR (100) UNIQUE NOT NULL,
ciudad VARCHAR (50),
fecha_registro DATE NOT NULL
);

CREATE TABLE productos (
id_productos INT IDENTITY (1,1) PRIMARY KEY,
nombre_producto VARCHAR (100) NOT NULL,
id_categoria INT,
FOREIGN KEY (id_categoria) REFERENCES Categorias(id_categoria),
precio DECIMAL (10,2) NOT NULL,
stock INT DEFAULT 0,
activo TINYINT DEFAULT 1
);

CREATE TABLE ventas (
id_ventas INT IDENTITY (1,1) PRIMARY KEY,
id_cliente INT,
FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente),
id_productos INT,
FOREIGN KEY (id_productos) REFERENCES productos(id_productos),
cantidad INT NOT NULL,
precio_unitario DECIMAL (10,2) NOT NULL,
fecha_venta DATE NOT NULL
);

-----------------------SECCION DML---------------------------------------
-- INGRESO DE INFORMACION EN LAS COLUMNAS--
INSERT INTO categorias 
VALUES
('Computación', 'Laptos, PCs y monitores'),
('Accesorios', 'Periféricos y complementos'),
('Audio', ' Auriculares y parlantes'),
('Almacenamiento', 'Discos y memorias');

INSERT INTO clientes
VALUES
('María López','maria@mail.com','Buenos Aires', '2024-01-05'),
('Carlos Ruiz','carlos@mail.com','Córdoba', '2024-01-10'),
('Ana Gómez','ana@mail.com','Rosario','2024-02-01'),
('Pedro Sanz','pedro@mail.com','Mendoza','2024-02-15'),
('Laura Torres','laura@mail.com','Tucumán','2024-03-01');

INSERT INTO productos
VALUES
('Laptop Pro15', 1, 1200.00, 15, 1),
('Mouse Inalámbrico', 2, 28.00, 80, 1),
('Monitor 4K 27"', 1, 450.00, 12, 1),
('Auriculares BT Pro', 3, 120.00, 35, 1),
('SSD Externo 1TB', 4, 130.00, 18, 1),
('Teclado Mecánico', 2, 95.00, 40, 1);

INSERT INTO ventas
VALUES
(1, 1, 2, 1200.00, '2024-03-05'),
(2, 2, 5, 28.00, '2024-03-06'),
(3, 3, 1, 450.00, '2024-03-07'),
(1, 4, 2, 120.00, '2024-03-08'),
(4, 5, 3, 130.00, '2024-03-10'),
(2, 6, 4, 95.00, '2024-03-11'),
(5, 1, 1, 1200.00, '2024-03-12'),
(3, 2, 8, 28.00, '2024-03-13'),
(4, 4, 1, 120.00, '2024-03-14'),
(5, 3, 2, 450.00, '2024-03-15');

-- CONFIRMACION DE QUE LAS TABLAS SE CARGARON CORRECTAMENTE--
SELECT * FROM categorias;
SELECT * FROM clientes;
SELECT * FROM productos;
SELECT * FROM ventas;

