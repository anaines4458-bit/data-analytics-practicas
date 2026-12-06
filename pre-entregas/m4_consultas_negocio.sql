USE ventas_tech_db


--Consulta 1 — Resumen ejecutivo mensual Total facturado,

SELECT
MONTH(fecha_venta) AS mes,
COUNT (* ) as cantidad_de_pedido,
SUM(cantidad * precio_unitario) AS total_facturado,
AVG(cantidad * precio_unitario) AS ticket_promedio
FROM ventas
GROUP BY MONTH(fecha_venta)
ORDER BY mes;

--Consulta 2 — Ranking de productos Top 5 de id_producto por total facturado, mostrando las unidades
SELECT TOP 5 
    id_producto,
    SUM(cantidad) AS unidades_vendidas,
    SUM(cantidad * precio_unitario) AS total_facturado
FROM ventas
GROUP BY id_producto
ORDER BY total_facturado DESC;

--Consulta 3 — Clientes recurrentes id_cliente que hayan realizado más de un pedido, mostrando la cantidad de pedidos y el total gastado. Usá GROUP BY id_cliente y HAVING COUNT(*) > 1

SELECT
    id_cliente,
    COUNT(*) AS cantidad_de_pedidos,
    SUM(cantidad * precio_unitario) AS total_gastado
FROM ventas
GROUP BY id_cliente
HAVING COUNT(*) > 1
ORDER BY total_gastado DESC;

--Consulta 4 — Productos por encima/por debajo del promedio
WITH facturacion_por_producto AS (
    SELECT 
        id_producto,
        SUM(cantidad * precio_unitario) AS total_facturado
    FROM ventas
    GROUP BY id_producto)
SELECT 
    id_producto,
    total_facturado,
    CASE 
        WHEN total_facturado > (SELECT AVG(total_facturado) FROM facturacion_por_producto) 
            THEN 'Por encima'
        ELSE 'Por debajo'
    END AS estado_promedio
FROM facturacion_por_producto
ORDER BY total_facturado DESC;

--Bloque de cierre Al final del archivo agregá un bloque de comentarios -- con 3 hallazgos concretos que encontraste al revisar los resultados
--1.En el mes de marzo se ha vendido 10 pedidos por un monto de $ 6.444 , con un ticket promedio de $ 645
--2. Sobre los top five de marzo :El producto 2 es el mayor facturacion en cantidad vendida durante dicho mes  , asimismo el que se lleva la menor venta de los top 5 .
--3.El clientes 1 fue durante del mes marzo el top 1 el monto de facturacion
--4. El producto 4  es el que menor monto de factuacion tuvo  y mas dispersion tiene con el ticket promedio.