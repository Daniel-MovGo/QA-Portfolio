# 01 - Casos de prueba: login, carrito, checkout y catálogo

**Aplicación probada:** [Sauce Demo](https://www.saucedemo.com), una tienda web pública hecha para practicar pruebas.
**Navegador:** Brave, versión 1.100.62

**Objetivo:** diseñar y ejecutar casos de prueba funcionales, positivos y negativos, y compararlos entre usuarios de prueba para encontrar defectos.

## Resultados

| Usuario | Casos | Aprobados | Fallidos | Bloqueados |
|---|---|---|---|---|
| standard_user | 29 | 28 | 1 | 0 |
| problem_user | 28 | 14 | 8 | 6 |
| visual_user | 3 | 0 | 3 | 0 |
| error_user | 2 | 0 | 2 | 0 |

Un solo defecto de `problem_user` (el campo Last Name sobrescribe First Name) deja 6 casos de checkout sin poder ejecutarse. Por eso aparecen como Bloqueados y no como Fallidos.

## Defectos encontrados

Los defectos están registrados en Jira, y las evidencias en la carpeta `05-jira-evidencias`.

| Ticket | Usuario | Defecto |
|---|---|---|
| SDQ-4 | problem_user | El campo Last Name sobrescribe First Name e impide completar la compra |
| SDQ-5 | error_user | El campo Last Name no permite escribir y Finish no completa la compra |
| SDQ-6 | error_user | Solo se pueden agregar 3 de los 6 productos al carrito |
| SDQ-7 | visual_user | El precio de un producto es distinto en catálogo, detalle y carrito |
| SDQ-8 | standard_user, problem_user | Permite completar el checkout con el carrito vacío |
| SDQ-9 | problem_user | No permite quitar productos desde el catálogo |
| SDQ-10 | problem_user | Los filtros de orden no se aplican |
| SDQ-11 | problem_user | El detalle de la Backpack muestra la Fleece Jacket |
| SDQ-12 | problem_user | Todos los productos muestran la misma imagen |
| SDQ-13 | visual_user | La imagen de un producto no corresponde con su nombre |
| SDQ-14 | error_user | El detalle del producto no muestra la descripción |
| SDQ-15 | visual_user | El ícono del carrito está en otra posición |

## Documento completo

[Ver suite de casos y evidencias (PDF)](casos-de-prueba-sauce-demo.pdf)
