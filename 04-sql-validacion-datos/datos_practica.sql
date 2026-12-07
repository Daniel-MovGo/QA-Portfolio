-- =====================================================================
-- Base de datos de PRÁCTICA con datos ficticios (simula una tienda en línea)
-- Probado en SQLite (dbfiddle.uk y sqliteonline.com).
-- Las inconsistencias están sembradas a propósito para practicar validación
-- de datos. No son datos reales de ningún sistema ni cliente.
-- Reglas de negocio:
--   * impuesto = 8 % del subtotal
--   * total    = subtotal + impuesto
--   * subtotal = suma de cantidad * precio_unitario de las líneas del pedido
-- No se declaran llaves foráneas para poder simular datos huérfanos.
-- =====================================================================

CREATE TABLE usuarios (
    id INT PRIMARY KEY,
    username VARCHAR(40),
    nombre VARCHAR(40),
    ciudad VARCHAR(20),
    estado VARCHAR(15)
);

CREATE TABLE productos (
    id INT PRIMARY KEY,
    nombre VARCHAR(60),
    categoria VARCHAR(20),
    precio DECIMAL(8,2),
    stock INT
);

CREATE TABLE pedidos (
    id INT PRIMARY KEY,
    usuario_id INT,
    fecha DATE,
    subtotal DECIMAL(8,2),
    impuesto DECIMAL(8,2),
    total DECIMAL(8,2),
    estado VARCHAR(15)
);

CREATE TABLE detalle_pedido (
    pedido_id INT,
    producto_id INT,
    cantidad INT,
    precio_unitario DECIMAL(8,2)
);

INSERT INTO usuarios VALUES
 (1, 'standard_user',           'Ana Pérez',    'Bogotá',   'activo'),
 (2, 'locked_out_user',         'Luis Gómez',   'Medellín', 'bloqueado'),
 (3, 'problem_user',            'Marta Ríos',   'Cali',     'activo'),
 (4, 'performance_glitch_user', 'Carlos Ruiz',  'Bogotá',   'activo'),
 (5, 'error_user',              'Sofía Torres', 'Medellín', 'activo'),
 (6, 'visual_user',             'Pedro León',   'Cali',     'activo'),
 (7, 'cliente_nuevo',           'Laura Díaz',   'Bogotá',   'activo'),
 (8, 'cliente_inactivo',        'Jorge Mora',   'Cali',     'inactivo');

INSERT INTO productos VALUES
 (1, 'Mochila Sauce',            'Accesorios', 29.99,  40),
 (2, 'Luz de bicicleta',         'Accesorios',  9.99, 120),
 (3, 'Camiseta Bolt',            'Ropa',       15.99,  75),
 (4, 'Chaqueta de polar',        'Ropa',       49.99,  20),
 (5, 'Body de bebé',             'Ropa',        7.99,   0),
 (6, 'Camiseta roja',            'Ropa',       15.99,  60),
 (7, 'Botella de agua',          'Accesorios', 12.50,  15),
 (8, 'Sticker de demostración',  'Accesorios',  0.00,   5);

INSERT INTO pedidos VALUES
 ( 1, 1, '2026-11-02', 29.99, 2.40, 32.39, 'completado'),
 ( 2, 1, '2026-11-05', 39.98, 3.20, 43.18, 'completado'),
 ( 3, 3, '2026-11-07', 49.99, 4.00, 53.99, 'completado'),
 ( 4, 4, '2026-11-10', 31.98, 2.56, 34.54, 'completado'),
 ( 5, 5, '2026-11-11', 23.98, 1.92, 25.90, 'completado'),
 ( 6, 6, '2026-11-12', 29.97, 2.40, 32.37, 'completado'),
 ( 7, 1, '2026-11-15',  0.00, 0.00,  0.00, 'completado'),
 ( 8, 3, '2026-11-16', 45.98, 3.68, 49.66, 'completado'),
 ( 9, 5, '2026-11-18', 15.99, 2.00, 17.99, 'completado'),
 (10, 4, '2026-11-20',  9.99, 0.80, 11.00, 'completado'),
 (11, 2, '2026-11-21', 29.99, 2.40, 32.39, 'completado'),
 (12, 99,'2026-11-22',  7.99, 0.64,  8.63, 'completado'),
 (13, 6, '2026-11-23', 12.99, 1.04, 14.03, 'completado'),
 (14, 3, '2026-11-25', 15.99, 1.28, 17.27, 'cancelado'),
 (15, 1, '2026-11-28', 27.97, 2.24, 30.21, 'pendiente'),
 (16, 4, '2026-11-29', 42.00, 3.36, 45.36, 'completado');

INSERT INTO detalle_pedido VALUES
 ( 1, 1, 1, 29.99),
 ( 2, 1, 1, 29.99),
 ( 2, 2, 1,  9.99),
 ( 3, 4, 1, 49.99),
 ( 4, 3, 2, 15.99),
 ( 5, 5, 1,  7.99),
 ( 5, 6, 1, 15.99),
 ( 6, 2, 3,  9.99),
 ( 8, 1, 1, 29.99),
 ( 8, 6, 1, 15.99),
 ( 9, 3, 1, 15.99),
 (10, 2, 1,  9.99),
 (11, 1, 1, 29.99),
 (12, 5, 1,  7.99),
 (13, 3, 1, 12.99),
 (14, 6, 1, 15.99),
 (15, 2, 2,  9.99),
 (15, 5, 1,  7.99),
 (16, 4, 1, 49.99),
 (16, 5, -1, 7.99);
