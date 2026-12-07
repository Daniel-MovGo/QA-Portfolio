-- =====================================================================
-- Consultas de práctica y validación sobre datos_practica.sql
-- Ejecutar primero datos_practica.sql y luego cada consulta por separado.
-- =====================================================================

-- ---------------------------- NIVEL 1: mirar datos -------------------

-- Ej. 1: Todos los productos
SELECT * FROM productos;

-- Ej. 2: Nombre y precio de los productos de la categoría Ropa
SELECT nombre, precio FROM productos WHERE categoria = 'Ropa';

-- Ej. 3: Productos de más de 20, del más caro al más barato
SELECT nombre, precio FROM productos WHERE precio > 20 ORDER BY precio DESC;

-- Ej. 4: Los 3 pedidos más recientes
SELECT id, usuario_id, fecha, total, estado FROM pedidos ORDER BY fecha DESC LIMIT 3;

-- Ej. 5: Ciudades distintas de los usuarios
SELECT DISTINCT ciudad FROM usuarios;

-- ---------------------------- NIVEL 2: contar y resumir --------------

-- Ej. 6: Cantidad total de pedidos
SELECT COUNT(*) AS total_pedidos FROM pedidos;

-- Ej. 7: Suma de los totales de los pedidos completados
SELECT SUM(total) AS total_completados FROM pedidos WHERE estado = 'completado';

-- Ej. 8: Pedidos por estado
SELECT estado, COUNT(*) AS pedidos FROM pedidos GROUP BY estado;

-- Ej. 9: Usuarios por ciudad
SELECT ciudad, COUNT(*) AS usuarios FROM usuarios GROUP BY ciudad;

-- Ej. 10: Precio más alto y más bajo del catálogo
SELECT MAX(precio) AS precio_maximo, MIN(precio) AS precio_minimo FROM productos;

-- ---------------------------- NIVEL 3: cruzar tablas y agrupar -------

-- Ej. 11: Cada pedido con el username de quien lo hizo
-- (el JOIN solo muestra los pedidos que tienen un usuario existente)
SELECT p.id AS pedido, u.username, p.total
FROM pedidos p
JOIN usuarios u ON u.id = p.usuario_id;

-- Ej. 12: Productos del pedido 2, con nombre y cantidad
SELECT pr.nombre, d.cantidad
FROM detalle_pedido d
JOIN productos pr ON pr.id = d.producto_id
WHERE d.pedido_id = 2;

-- Ej. 13: Cantidad de pedidos por usuario (usuario_id)
SELECT usuario_id, COUNT(*) AS pedidos FROM pedidos GROUP BY usuario_id;

-- Ej. 14: Unidades vendidas por producto (producto_id)
SELECT producto_id, SUM(cantidad) AS unidades FROM detalle_pedido GROUP BY producto_id;

-- ---------------------------- NIVEL 4: detectar problemas ------------

-- Ej. 15: Pedidos con total en cero (sospechoso: una compra sin valor)
SELECT id AS pedido, usuario_id, total FROM pedidos WHERE total = 0;

-- Ej. 16: Pedidos con el impuesto mal calculado (regla: 8 % del subtotal)
-- ROUND(x, 2) redondea a 2 decimales, para que los decimales no den falsos errores
SELECT id AS pedido, subtotal, impuesto, ROUND(subtotal * 0.08, 2) AS impuesto_esperado
FROM pedidos
WHERE impuesto <> ROUND(subtotal * 0.08, 2);

-- Ej. 17: Pedidos cuyo total no es subtotal + impuesto
SELECT id AS pedido, subtotal, impuesto, total, ROUND(subtotal + impuesto, 2) AS total_esperado
FROM pedidos
WHERE total <> ROUND(subtotal + impuesto, 2);

-- Ej. 18: Pedidos hechos por usuarios bloqueados
SELECT p.id AS pedido, u.username, u.estado
FROM pedidos p
JOIN usuarios u ON u.id = p.usuario_id
WHERE u.estado = 'bloqueado';

-- Ej. 19: usuario_id que aparecen en pedidos
-- Se comparan con los id de la tabla usuarios (1 a 8): el que no está es un dato huérfano
SELECT DISTINCT usuario_id FROM pedidos ORDER BY usuario_id;

-- Ej. 20: Líneas cobradas a un precio distinto del catálogo
SELECT d.pedido_id AS pedido, pr.nombre,
       pr.precio AS precio_catalogo, d.precio_unitario AS precio_cobrado
FROM detalle_pedido d
JOIN productos pr ON pr.id = d.producto_id
WHERE d.precio_unitario <> pr.precio;

-- Ej. 21: Líneas con cantidad cero o negativa
SELECT pedido_id AS pedido, producto_id, cantidad
FROM detalle_pedido
WHERE cantidad <= 0;

-- Ej. 22: Productos con precio cero o negativo
SELECT id, nombre, precio FROM productos WHERE precio <= 0;
