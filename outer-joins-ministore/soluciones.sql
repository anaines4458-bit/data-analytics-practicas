-- ══════════════════════════════════════════
-- MiniStore — Soluciones con Outer JOINs
-- Autor: ana bourlot
-- Fecha:6-12-26
-- ══════════════════════════════════════════
SELECT*FROM ventas
SELECT*FROM productos


-- ── CONSULTA 1: LEFT JOIN ─────────────────
-- Pregunta de negocio: ¿Qué productos del catálogo nunca fueron vendidos?
-- El producto id 108  y 109 nunca fueron vendidos
-- Mostrá todos los productos y sus ventas asociadas.
-- Los productos sin ventas aparecerán con NULL en las columnas de ventas.

-- consulta left join
SELECT v.venta_id, p.producto_id,p.nombre,p.categoria,p.precio
FROM productos as p
LEFT JOIN ventas as v  ON v.producto_id  = p.producto_id 
ORDER BY v.venta_id;

-- ── CONSULTA 2: RIGHT JOIN ────────────────
-- Pregunta de negocio: ¿Existen ventas registradas con productos
-- que no figuran en nuestro catálogo? (posible error de carga de datos)
-- Si existen , el producto_id 999 en la tabla ventas no  esta en la tabla productos 
-- Los registros huérfanos aparecerán con NULL en las columnas de productos.

-- consulta right join

SELECT v.venta_id, v.producto_id,p.nombre
FROM productos as p
RIGHT JOIN ventas as v ON v.producto_id  = p.producto_id 
WHERE p.producto_id IS NULL
ORDER BY v.venta_iD




-- ── CONSULTA 3: FULL OUTER JOIN ───────────
-- Pregunta de negocio: Vista completa de auditoría que muestre
-- todos los productos y todas las ventas sin perder ninguna fila,
-- identificando tanto productos sin ventas como ventas sin producto.

-- FULL OUTER JOIN

SELECT v.venta_id, v.producto_id, p.nombre,p.categoria,p.precio,v.cliente_id, v.cantidad,fecha_venta
FROM productos as p
FULL OUTER JOIN ventas as v on v.producto_id  = p.producto_id 
ORDER BY v.venta_id;