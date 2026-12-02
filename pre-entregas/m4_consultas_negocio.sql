use ventas_tech_db
--select*from ventas; 

--Consulta 1 — Resumen ejecutivo mensual Total facturado,

select
MONTH(fecha_venta) AS mes,
count (* ) as cantidad_de_pedido,
SUM(cantidad * precio_unitario) AS total_facturado,
AVG(cantidad * precio_unitario) AS ticket_promedio
from ventas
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
    count(*) AS cantidad_de_pedidos,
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
--1.El producto 1 es el mayor facturacion en monto vendida durante el mes marzo 2024
--2.El producto 2 es el mayor facturacion en cantidad vendida durante el mes de marzo 2024 , asimismo el que se lleva la menor venta en facturacion.
--3.Para determinar el producto mas y menos rentable se debe determinar los costso de produccion para obtener el dato de rentabilidad
--4.Sobre lo  clientes asignar el vendedor vip para el cliente 1 por su monto de facturacion  y determinar asesores comerciales para que levanten las ventas de resto de la clientela