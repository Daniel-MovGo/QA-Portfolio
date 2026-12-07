# 04 - Validación de datos con SQL

**Objetivo:** practicar cómo un QA comprueba con SQL que los datos de una tienda en línea sean consistentes: pedidos, impuestos, precios, usuarios y productos.

## Aclaración importante

La base de datos de este proyecto es **de práctica y con datos ficticios**. La armé para simular el backend de una tienda como Sauce Demo (la aplicación que probé en los proyectos 01 y 05) y **sembré a propósito 8 inconsistencias** para entrenar la detección de defectos de datos. No son datos reales de ningún sistema ni cliente.

**Reglas de negocio de la tienda simulada:**
- El impuesto es el 8 % del subtotal.
- El total es subtotal + impuesto.

## Archivos

| Archivo | Contenido |
|---|---|
| `datos_practica.sql` | Crea las 4 tablas (`usuarios`, `productos`, `pedidos`, `detalle_pedido`) y las llena con datos ficticios |
| `mis_consultas.sql` | Las 22 consultas, ordenadas por nivel y comentadas |

## Cómo ejecutarlo

1. Abre [dbfiddle.uk](https://dbfiddle.uk) y elige **SQLite**.
2. Pega `datos_practica.sql` en el panel izquierdo (Schema SQL).
3. Pega cada consulta de `mis_consultas.sql` en el panel derecho (Query SQL), una a la vez, y pulsa **Run**.

## Hallazgos: los 8 problemas encontrados

| Consulta | Dónde | Qué encontré |
|---|---|---|
| Ej. 15 | Pedido 7 | Está completado pero con total 0.00: una compra sin valor. Equivale al bug SDQ-8 de Jira (checkout con el carrito vacío). |
| Ej. 16 | Pedido 9 | Impuesto de 2.00 cuando el 8 % de 15.99 es 1.28. |
| Ej. 17 | Pedido 10 | Total de 11.00, pero subtotal + impuesto es 10.79. |
| Ej. 18 | Pedido 11 | Lo hizo `locked_out_user`, un usuario bloqueado que no debería poder comprar (caso LOG-05). |
| Ej. 19 | Pedido 12 | El `usuario_id` 99 aparece en pedidos, pero en la tabla de usuarios solo existen los id 1 a 8. Es un dato huérfano. |
| Ej. 20 | Pedido 13 | Cobró la Camiseta Bolt a 12.99 cuando el catálogo dice 15.99. Es el mismo tipo de defecto que SDQ-7 (precio inconsistente). |
| Ej. 21 | Pedido 16 | Tiene una línea con cantidad -1. |
| Ej. 22 | Producto 8 | El sticker de demostración tiene precio 0.00. |

Cada consulta de este nivel devuelve exactamente una fila, la del problema sembrado. La excepción es la Ej. 19, que lista los `usuario_id` de los pedidos para compararlos con los de la tabla `usuarios`.

## Detalle de cada consulta

### Nivel 1: mirar datos

**Ej. 1: Todos los productos**

```sql
SELECT * FROM productos;
```

| id | nombre | categoria | precio | stock |
|---|---|---|---|---|
| 1 | Mochila Sauce | Accesorios | 29.99 | 40 |
| 2 | Luz de bicicleta | Accesorios | 9.99 | 120 |
| 3 | Camiseta Bolt | Ropa | 15.99 | 75 |
| 4 | Chaqueta de polar | Ropa | 49.99 | 20 |
| 5 | Body de bebé | Ropa | 7.99 | 0 |
| 6 | Camiseta roja | Ropa | 15.99 | 60 |
| 7 | Botella de agua | Accesorios | 12.50 | 15 |
| 8 | Sticker de demostración | Accesorios | 0.00 | 5 |

**Ej. 2: Nombre y precio de los productos de la categoría Ropa**

```sql
SELECT nombre, precio FROM productos WHERE categoria = 'Ropa';
```

| nombre | precio |
|---|---|
| Camiseta Bolt | 15.99 |
| Chaqueta de polar | 49.99 |
| Body de bebé | 7.99 |
| Camiseta roja | 15.99 |

**Ej. 3: Productos de más de 20, del más caro al más barato**

```sql
SELECT nombre, precio FROM productos WHERE precio > 20 ORDER BY precio DESC;
```

| nombre | precio |
|---|---|
| Chaqueta de polar | 49.99 |
| Mochila Sauce | 29.99 |

**Ej. 4: Los 3 pedidos más recientes**

```sql
SELECT id, usuario_id, fecha, total, estado FROM pedidos ORDER BY fecha DESC LIMIT 3;
```

| id | usuario_id | fecha | total | estado |
|---|---|---|---|---|
| 16 | 4 | 2026-11-29 | 45.36 | completado |
| 15 | 1 | 2026-11-28 | 30.21 | pendiente |
| 14 | 3 | 2026-11-25 | 17.27 | cancelado |

**Ej. 5: Ciudades distintas de los usuarios**

```sql
SELECT DISTINCT ciudad FROM usuarios;
```

| ciudad |
|---|
| Bogotá |
| Medellín |
| Cali |

### Nivel 2: contar y resumir

**Ej. 6: Cantidad total de pedidos**

```sql
SELECT COUNT(*) AS total_pedidos FROM pedidos;
```

| total_pedidos |
|---|
| 16 |

**Ej. 7: Suma de los totales de los pedidos completados**

```sql
SELECT SUM(total) AS total_completados FROM pedidos WHERE estado = 'completado';
```

| total_completados |
|---|
| 401.43 |

**Ej. 8: Pedidos por estado**

```sql
SELECT estado, COUNT(*) AS pedidos FROM pedidos GROUP BY estado;
```

| estado | pedidos |
|---|---|
| cancelado | 1 |
| completado | 14 |
| pendiente | 1 |

**Ej. 9: Usuarios por ciudad**

```sql
SELECT ciudad, COUNT(*) AS usuarios FROM usuarios GROUP BY ciudad;
```

| ciudad | usuarios |
|---|---|
| Bogotá | 3 |
| Cali | 3 |
| Medellín | 2 |

**Ej. 10: Precio más alto y más bajo del catálogo**

```sql
SELECT MAX(precio) AS precio_maximo, MIN(precio) AS precio_minimo FROM productos;
```

| precio_maximo | precio_minimo |
|---|---|
| 49.99 | 0.00 |

### Nivel 3: cruzar tablas y agrupar

**Ej. 11: Cada pedido con el username de quien lo hizo**

```sql
SELECT p.id AS pedido, u.username, p.total
FROM pedidos p
JOIN usuarios u ON u.id = p.usuario_id;
```

| pedido | username | total |
|---|---|---|
| 1 | standard_user | 32.39 |
| 2 | standard_user | 43.18 |
| 3 | problem_user | 53.99 |
| 4 | performance_glitch_user | 34.54 |
| 5 | error_user | 25.90 |
| 6 | visual_user | 32.37 |
| 7 | standard_user | 0.00 |
| 8 | problem_user | 49.66 |
| 9 | error_user | 17.99 |
| 10 | performance_glitch_user | 11.00 |
| 11 | locked_out_user | 32.39 |
| 13 | visual_user | 14.03 |
| 14 | problem_user | 17.27 |
| 15 | standard_user | 30.21 |
| 16 | performance_glitch_user | 45.36 |

**Ej. 12: Productos del pedido 2, con nombre y cantidad**

```sql
SELECT pr.nombre, d.cantidad
FROM detalle_pedido d
JOIN productos pr ON pr.id = d.producto_id
WHERE d.pedido_id = 2;
```

| nombre | cantidad |
|---|---|
| Mochila Sauce | 1 |
| Luz de bicicleta | 1 |

**Ej. 13: Cantidad de pedidos por usuario (usuario_id)**

```sql
SELECT usuario_id, COUNT(*) AS pedidos FROM pedidos GROUP BY usuario_id;
```

| usuario_id | pedidos |
|---|---|
| 1 | 4 |
| 2 | 1 |
| 3 | 3 |
| 4 | 3 |
| 5 | 2 |
| 6 | 2 |
| 99 | 1 |

**Ej. 14: Unidades vendidas por producto (producto_id)**

```sql
SELECT producto_id, SUM(cantidad) AS unidades FROM detalle_pedido GROUP BY producto_id;
```

| producto_id | unidades |
|---|---|
| 1 | 4 |
| 2 | 7 |
| 3 | 4 |
| 4 | 2 |
| 5 | 2 |
| 6 | 3 |

### Nivel 4: detectar problemas

**Ej. 15: Pedidos con total en cero (sospechoso: una compra sin valor)**

```sql
SELECT id AS pedido, usuario_id, total FROM pedidos WHERE total = 0;
```

| pedido | usuario_id | total |
|---|---|---|
| 7 | 1 | 0.00 |

**Ej. 16: Pedidos con el impuesto mal calculado (regla: 8 % del subtotal)**

```sql
SELECT id AS pedido, subtotal, impuesto, ROUND(subtotal * 0.08, 2) AS impuesto_esperado
FROM pedidos
WHERE impuesto <> ROUND(subtotal * 0.08, 2);
```

| pedido | subtotal | impuesto | impuesto_esperado |
|---|---|---|---|
| 9 | 15.99 | 2.00 | 1.28 |

**Ej. 17: Pedidos cuyo total no es subtotal + impuesto**

```sql
SELECT id AS pedido, subtotal, impuesto, total, ROUND(subtotal + impuesto, 2) AS total_esperado
FROM pedidos
WHERE total <> ROUND(subtotal + impuesto, 2);
```

| pedido | subtotal | impuesto | total | total_esperado |
|---|---|---|---|---|
| 10 | 9.99 | 0.80 | 11.00 | 10.79 |

**Ej. 18: Pedidos hechos por usuarios bloqueados**

```sql
SELECT p.id AS pedido, u.username, u.estado
FROM pedidos p
JOIN usuarios u ON u.id = p.usuario_id
WHERE u.estado = 'bloqueado';
```

| pedido | username | estado |
|---|---|---|
| 11 | locked_out_user | bloqueado |

**Ej. 19: usuario_id que aparecen en pedidos**

```sql
SELECT DISTINCT usuario_id FROM pedidos ORDER BY usuario_id;
```

| usuario_id |
|---|
| 1 |
| 2 |
| 3 |
| 4 |
| 5 |
| 6 |
| 99 |

**Ej. 20: Líneas cobradas a un precio distinto del catálogo**

```sql
SELECT d.pedido_id AS pedido, pr.nombre,
       pr.precio AS precio_catalogo, d.precio_unitario AS precio_cobrado
FROM detalle_pedido d
JOIN productos pr ON pr.id = d.producto_id
WHERE d.precio_unitario <> pr.precio;
```

| pedido | nombre | precio_catalogo | precio_cobrado |
|---|---|---|---|
| 13 | Camiseta Bolt | 15.99 | 12.99 |

**Ej. 21: Líneas con cantidad cero o negativa**

```sql
SELECT pedido_id AS pedido, producto_id, cantidad
FROM detalle_pedido
WHERE cantidad <= 0;
```

| pedido | producto_id | cantidad |
|---|---|---|
| 16 | 5 | -1 |

**Ej. 22: Productos con precio cero o negativo**

```sql
SELECT id, nombre, precio FROM productos WHERE precio <= 0;
```

| id | nombre | precio |
|---|---|---|
| 8 | Sticker de demostración | 0.00 |

## Conceptos de SQL que practiqué

- `SELECT`, `WHERE`, `ORDER BY`, `LIMIT` y `DISTINCT` para consultar y filtrar.
- `COUNT`, `SUM`, `MIN`, `MAX` y `GROUP BY` para contar y resumir.
- `JOIN` para cruzar tablas relacionadas.
- `ROUND` para redondear a 2 decimales al comparar dinero.

## Qué aprendí

Una validación de datos no solo comprueba que algo se guardó: comprueba reglas de negocio (el impuesto es del 8 %, el total es la suma de sus partes, un usuario bloqueado no compra). Cuando una consulta devuelve filas, ese resultado es la evidencia para abrir un defecto en Jira.
