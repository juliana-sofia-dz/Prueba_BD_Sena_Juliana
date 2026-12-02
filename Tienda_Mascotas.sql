CREATE DATABASE Tienda_Mascotas;
USE Tienda_Mascotas;


CREATE TABLE Direccion (
    direccion_id INT AUTO_INCREMENT PRIMARY KEY,
    calle VARCHAR(100),
    ciudad VARCHAR(50),
    departamento VARCHAR(50),
    pais VARCHAR(50)
);


CREATE TABLE Categoria (
    categoria_id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50),
    descripcion TEXT
);


CREATE TABLE Marca (
    marca_id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50),
    descripcion TEXT
);


CREATE TABLE Proveedor (
    proveedor_id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    email VARCHAR(100),
    telefono VARCHAR(20),
    direccion VARCHAR(200)
);


CREATE TABLE Cliente (
    cliente_id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    apellido VARCHAR(100),
    email VARCHAR(100),
    telefono VARCHAR(20),
    direccion_id INT
);


CREATE TABLE Producto (
    producto_id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    descripcion TEXT,
    precio DECIMAL(10,2),
    stock INT,
    categoria_id INT,
    marca_id INT,

    CONSTRAINT fk_producto_categoria
    FOREIGN KEY (categoria_id)
    REFERENCES Categoria(categoria_id),

    CONSTRAINT fk_producto_marca
    FOREIGN KEY (marca_id)
    REFERENCES Marca(marca_id)
);


CREATE TABLE Pedido (
    pedido_id INT AUTO_INCREMENT PRIMARY KEY,
    cliente_id INT,
    fecha_pedido DATETIME,
    estado VARCHAR(20),
    total DECIMAL(10,2),
    direccion_envio_id INT,

    CONSTRAINT fk_pedido_cliente
    FOREIGN KEY (cliente_id)
    REFERENCES Cliente(cliente_id)
);


CREATE TABLE Detalle_Pedido (
    detalle_id INT AUTO_INCREMENT PRIMARY KEY,
    pedido_id INT,
    producto_id INT,
    cantidad INT,
    precio_unitario DECIMAL(10,2),
    descuento DECIMAL(10,2),

    CONSTRAINT fk_detalle_pedido
    FOREIGN KEY (pedido_id)
    REFERENCES Pedido(pedido_id),

    CONSTRAINT fk_detalle_producto
    FOREIGN KEY (producto_id)
    REFERENCES Producto(producto_id)
);


CREATE TABLE Inventario (
    inventario_id INT AUTO_INCREMENT PRIMARY KEY,
    producto_id INT UNIQUE,
    cantidad_disponible INT,
    ubicacion VARCHAR(50),
    fecha_actualizacion DATETIME,

    CONSTRAINT fk_inventario_producto
    FOREIGN KEY (producto_id)
    REFERENCES Producto(producto_id)
);


CREATE TABLE Producto_Proveedor (
    producto_id INT,
    proveedor_id INT,
    precio_compra DECIMAL(10,2),
    fecha_suministro DATE,

    PRIMARY KEY (producto_id, proveedor_id),

    CONSTRAINT fk_pp_producto
    FOREIGN KEY (producto_id)
    REFERENCES Producto(producto_id),

    CONSTRAINT fk_pp_proveedor
    FOREIGN KEY (proveedor_id)
    REFERENCES Proveedor(proveedor_id)
);


DESC Cliente;
DESC Proveedor;
DESC Producto;
DESC Categoria;
DESC Marca;
DESC Direccion;
DESC Pedido;
DESC Detalle_Pedido;
DESC Inventario;
DESC Producto_Proveedor;


INSERT INTO Categoria (nombre, descripcion)
VALUES
('Alimentos', 'Alimentos para perros y gatos'),
('Snacks', 'Premios y golosinas para mascotas'),
('Accesorios', 'Productos de uso para mascotas'),
('Higiene', 'Productos para el cuidado e higiene');


INSERT INTO Marca (nombre, descripcion)
VALUES
('Dog Chow', 'Alimentos para perros'),
('Cat Chow', 'Alimentos para gatos'),
('Pro Plan', 'Alimentos para perros y gatos'),
('Whiskas', 'Alimentos para gatos'),
('Felix', 'Alimentos humedos para gatos');


INSERT INTO Proveedor (nombre, email, telefono, direccion)
VALUES
('Nestle Purina PetCare de Colombia S.A.', 'contacto1@example.com', '0000000000', 'Colombia'),
('MASTERFOODS COLOMBIA LTDA', 'contacto2@example.com', '0000000000', 'Colombia');


INSERT INTO Direccion (calle, ciudad, departamento, pais)
VALUES
('Calle 10 # 5-20', 'Facatativa', 'Cundinamarca', 'Colombia'),
('Carrera 15 # 8-30', 'Bogota', 'Cundinamarca', 'Colombia'),
('Calle 20 # 12-40', 'Medellin', 'Antioquia', 'Colombia');


INSERT INTO Cliente (nombre, apellido, email, telefono, direccion_id)
VALUES
('Laura', 'Martinez', 'laura@example.com', '3104567890', 1),
('Andres', 'Rodriguez', 'andres@example.com', '3205678901', 2),
('Camila', 'Torres', 'camila@example.com', '3006789012', 3);


INSERT INTO Producto (nombre, descripcion, precio, stock, categoria_id, marca_id)
VALUES
('Dog Chow Adultos', 'Alimento seco para perros adultos', 85000.00, 50, 1, 1),
('Cat Chow Adultos', 'Alimento seco para gatos adultos', 72000.00, 35, 1, 2),
('Pro Plan Adulto', 'Alimento para perros adultos', 125000.00, 25, 1, 3),
('Whiskas Pollo', 'Alimento para gatos sabor pollo', 65000.00, 40, 1, 4),
('Felix Pate', 'Alimento humedo para gatos', 4500.00, 60, 1, 5);


INSERT INTO Pedido (cliente_id, fecha_pedido, estado, total, direccion_envio_id)
VALUES
(1, '2026-12-01 10:30:00', 'Entregado', 85000.00, 1),
(2, '2026-12-02 11:00:00', 'Pendiente', 72000.00, 2),
(3, '2026-12-02 14:30:00', 'En proceso', 125000.00, 3);


INSERT INTO Detalle_Pedido (pedido_id, producto_id, cantidad, precio_unitario, descuento)
VALUES
(1, 1, 1, 85000.00, 0.00),
(2, 2, 1, 72000.00, 0.00),
(3, 3, 1, 125000.00, 5000.00);


INSERT INTO Inventario (producto_id, cantidad_disponible, ubicacion, fecha_actualizacion)
VALUES
(1, 50, 'Bodega A', '2026-12-02 08:00:00'),
(2, 35, 'Bodega B', '2026-12-02 08:30:00'),
(3, 25, 'Bodega A', '2026-12-02 09:00:00'),
(4, 40, 'Bodega C', '2026-12-02 09:30:00'),
(5, 60, 'Bodega B', '2026-12-02 10:00:00');


INSERT INTO Producto_Proveedor (producto_id, proveedor_id, precio_compra, fecha_suministro)
VALUES
(1, 1, 65000.00, '2026-11-20'),
(2, 1, 55000.00, '2026-11-21'),
(3, 1, 95000.00, '2026-11-22'),
(4, 2, 48000.00, '2026-11-23'),
(5, 2, 3000.00, '2026-11-24');


SELECT * FROM Cliente;
SELECT * FROM Proveedor;
SELECT * FROM Producto;
SELECT * FROM Categoria;
SELECT * FROM Marca;
SELECT * FROM Direccion;
SELECT * FROM Pedido;
SELECT * FROM Detalle_Pedido;
SELECT * FROM Inventario;
SELECT * FROM Producto_Proveedor;