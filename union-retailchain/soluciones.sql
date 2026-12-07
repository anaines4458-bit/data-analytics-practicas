-- ══════════════════════════════════════════
-- RetailChain — UNION y UNION ALL
-- Autor: ANA BOURLOT
-- Fecha: 7-12-2026
-- tablas usadas inventario_sucursal_norte  y inventario_sucursal_sur;


-- ══════════════════════════════════════════

-- ── CONSULTA 1: UNION ────────────────────
-- Reporte de Catálogo Unificado
-- Pregunta de negocio: ¿Qué productos únicos comercializa
-- la empresa en toda su red de sucursales?
-- Operador: UNION (elimina filas completamente duplicadas)
-- [Tu consulta aquí]

SELECT id_producto,nombre_producto, categoria  from inventario_sucursal_norte
union
SELECT id_producto,nombre_producto, categoria from inventario_sucursal_sur;


-- ── CONSULTA 2: UNION ALL ────────────────
-- Auditoría de Stock Total
-- Pregunta de negocio: ¿Cuántos registros físicos de stock
-- existen en total entre ambas sucursales?
-- Operador: UNION ALL (mantiene todos los registros incluyendo duplicados)

-- [Tu consulta aquí]
SELECT 'Norte' AS sucursal, id_producto, stock FROM inventario_sucursal_norte
UNION ALL
SELECT 'Sur' AS sucursal, id_producto, stock FROM inventario_sucursal_sur
order by  id_producto;


-- ── CONSULTA 3: COMPARACIÓN DE RESULTADOS ─
-- Ejecutá estas dos consultas para comparar cuántas filas
-- devuelve cada operador y explicá la diferencia en tu README

--SELECT COUNT(*) AS filas_union     FROM (/* tu UNION aquí */)     AS resultado_union,

SELECT COUNT(*) AS filas_union from (SELECT id_producto from inventario_sucursal_norte
union
SELECT id_producto from inventario_sucursal_sur)as consulta1;

--SELECT COUNT(*) AS filas_union_all FROM (/* tu UNION ALL aquí */) AS resultado_union_all,

SELECT COUNT(*) AS filas_unionall from (SELECT id_producto from inventario_sucursal_norte
union all
SELECT id_producto from inventario_sucursal_sur)as consulta2;
