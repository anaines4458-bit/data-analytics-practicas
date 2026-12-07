## ¿Por qué usaste LEFT JOIN para la Consulta 1 y no INNER JOIN? ¿Qué se perdería si usaras INNER JOIN? ##
Se usó LEFT JOIN en lugar de INNER JOIN para incluir todos los productos del catálogo, incluso aquellos que todavía no tuvieron ninguna venta registrada.
## ¿Por qué usaste RIGHT JOIN para la Consulta 2? ¿Qué tabla está a la izquierda y cuál a la derecha en tu consulta? ##
Se usó RIGHT JOIN para conservar todas las ventas registradas (incluso si tienen un producto_id que no existe en el catálogo) y así detectar registros huérfanos o errores de carga de datos.
La tabla de la izquierda es productos  y la tabla de la derecha ventas.
## ¿Qué representan los valores NULL en cada resultado? Explicá con un ejemplo concreto de los datos qué significa que venta_id sea NULL en la Consulta 1 y que producto_id de productos sea NULL en la Consulta 2. ##
En ambos casos, el valor NULL representa la ausencia de una coincidencia en la tabla secundaria al cruzar los datos por producto_id.
Que la  venta_id sea NULL en la Consulta 1, significa que ese producto no se vendio  y que producto_id de productos sea NULL en la Consulta 2, significa que hubo ventas que no tienen asociado un producto_ que esta en la tabla producto

## ¿Cuándo usarías FULL OUTER JOIN en un caso real de negocio? ##
Se usa FULL OUTER JOIN en auditorías de datos, conciliaciones o migraciones de sistemas cuando necesito s una vista completa de dos tablas , con el 100 %  y detectar discrepancias en ambos sentidos .
