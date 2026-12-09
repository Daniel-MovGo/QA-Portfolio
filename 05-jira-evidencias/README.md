# 05 - Evidencias de Jira: gestión de defectos de Sauce Demo

**Objetivo:** registrar y organizar en Jira los defectos encontrados al probar Sauce Demo (proyecto 01), con el mismo formato que usaría en un equipo: pasos para reproducir, resultado esperado y actual, evidencia adjunta y trazabilidad con el criterio de aceptación incumplido.

**Herramienta:** Jira (plan gratuito), proyecto Scrum de práctica personal llamado `Sauce Demo QA` (clave `SDQ`). El proyecto no es público, por eso dejo aquí las capturas como evidencia.

## Cómo organicé el proyecto

- **Épica `SDQ-1`:** Pruebas funcionales de Sauce Demo.
- **Historias de usuario**, cada una con sus criterios de aceptación:
  - `SDQ-2`: Completar una compra desde el carrito.
  - `SDQ-3`: Explorar el catálogo y ver el detalle de los productos.
- **Defectos (`SDQ-4` a `SDQ-15`):** registrados como tipo Error, dentro de la épica y vinculados con "relates to" a la historia cuyo criterio incumplen.
- **Sprint:** un sprint con el objetivo de ejecutar las pruebas con cuatro usuarios de prueba y registrar los defectos.

## Formato de cada defecto

Cada ticket incluye:

1. **Título** con el usuario afectado entre corchetes, por ejemplo `[problem_user] Checkout: ...`.
2. **Entorno:** aplicación, navegador y versión, usuario.
3. **Pasos para reproducir**, numerados.
4. **Resultado esperado** y **resultado actual**.
5. **Criterio de aceptación incumplido** (de la historia vinculada).
6. **Caso de prueba de origen** (del PDF del proyecto 01).
7. **Captura adjunta**, **etiqueta** con el usuario y **prioridad**.

## Defectos registrados

| Ticket | Prioridad | Historia | Título |
|---|---|---|---|
| SDQ-4 | Highest | SDQ-2 | [problem_user] Checkout: el campo Last Name sobrescribe First Name e impide completar la compra |
| SDQ-5 | High | SDQ-2 | [error_user] Checkout: el campo Last Name no permite escribir y Finish no completa la compra |
| SDQ-6 | High | SDQ-2 | [error_user] Carrito: solo se pueden agregar 3 de los 6 productos |
| SDQ-7 | High | SDQ-3 | [visual_user] Catálogo: el precio de un producto es distinto en el catálogo, el detalle y el carrito |
| SDQ-8 | Medium | SDQ-2 | [standard_user, problem_user] Checkout: permite completar una compra con el carrito vacío |
| SDQ-9 | Medium | SDQ-2 | [problem_user] Carrito: no permite quitar productos desde el catálogo |
| SDQ-10 | Medium | SDQ-3 | [problem_user] Catálogo: los filtros de orden no se aplican |
| SDQ-11 | Medium | SDQ-3 | [problem_user] Catálogo: al abrir Sauce Labs Backpack se muestra el detalle de Sauce Labs Fleece Jacket |
| SDQ-12 | Medium | SDQ-3 | [problem_user] Catálogo: todos los productos muestran la misma imagen |
| SDQ-13 | Medium | SDQ-3 | [visual_user] Catálogo: la imagen de Sauce Labs Backpack no corresponde con el producto |
| SDQ-14 | Low | SDQ-3 | [error_user] Catálogo: el detalle del producto no muestra la descripción |
| SDQ-15 | Low | SDQ-3 | [visual_user] Catálogo: el ícono del carrito está en una posición distinta |

Los defectos son hallazgos de una aplicación de práctica que no voy a corregir, así que casi todos siguen en estado **Por hacer**. Dejé **SDQ-4** en **En curso** para mostrar el flujo del tablero. La prioridad la asigné según cuánto impide al usuario completar una compra.

## Capturas

### Lista de tickets
![Lista de tickets del proyecto](capturas/01-lista-de-tickets.png)

### Tablero del sprint
![Tablero del sprint](capturas/02-tablero-sprint.png)

### Ejemplo de defecto abierto (SDQ-4)
![Ticket SDQ-4 con pasos, resultado esperado y actual](capturas/03-bug-sdq-4.png)

![Ticket SDQ-4 con la captura adjunta y los vínculos](capturas/03-bug-sdq-4-b.png)

## Qué practiqué

- Organizar el trabajo en Jira con épica, historias de usuario y defectos.
- Escribir defectos reproducibles y con evidencia.
- Vincular cada defecto con el criterio de aceptación que incumple y con su caso de prueba.
- Asignar prioridad según el impacto en el usuario.
- Usar etiquetas, vínculos entre tickets y un sprint con objetivo.
