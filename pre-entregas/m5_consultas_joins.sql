
use ventas_tech_db
go

--Consulta 1 — Vista base del proyecto (INNER JOIN)
-- Propósito:. consolidar ventas con clientes, productos, categorías y ciudades como vista base para Power BI y sea fuente de analisis para CRM  y Producto

select v.fecha_venta, v.id_venta,v.id_cliente,c.nombre as nombre_cliente,v.id_producto, ca.nombre_categoria,p.nombre_producto,v.cantidad,v.precio_unitario,(v.cantidad * v.precio_unitario) as total_venta,c.ciudad
from ventas as v
inner join productos as p
on v.id_producto=p.id_producto
inner join clientes as c
on v.id_cliente=c.id_cliente
inner join CATEGORIAS as ca 
on ca.id_categoria=p.id_categoria;

--Hallazgo: se registraron 8 ventas por un total de $5.424 en el 1er trimestre de 2024, destacándose la categoría Computacion

--Consulta 2 — Clientes sin ventas (LEFT JOIN)
--Propósito: detectar clientes registrados que nunca compraron, para que CRM contacte y fidelice a esos clientes .

select c.nombre, c.email, c.fecha_registro
from clientes as c
left join ventas as v
on c.id_cliente=v.id_cliente
where v.id_venta is  null ;

--Hallazgo: Aparecieron 0 registros (todos los clientes registrados realizaron al menos una compra en el 1er trimestre de 2024), lo que indica a CRM que la activación de cuentas nuevas fue efectiva.

--Consulta 3 — Productos sin ventas (LEFT JOIN)
--Propósito: detectar productos que no se han vendido en el 1er trimestre 2024 para generar acciones de marketing

select p.id_producto,p.nombre_producto,ca.nombre_categoria,p.precio
from productos as p
left join ventas as v
on v.id_producto=p.id_producto
inner join categorias as ca
on p.id_categoria=ca.id_categoria
where v.id_venta is  null; 

--Hallazgo: Aparecieron 0 registros (los 6 productos del catálogo se vendieron al menos una vez en el 1er trimestre de 2024), lo que indica al área de Producto que todo el inventario tiene rotación.


-- Consulta 4 — Consolidado por canal (UNION ALL)
-- Propósito: comparar el volumen de ingresos entre ventas mayoristas y minoristas

SELECT canal, SUM(total) AS total_canal
from (
select v.fecha_venta, v.cantidad*precio_unitario as total,'mayorista' as canal
from ventas as v
where v.cantidad > 4
union all
select v.fecha_venta, v.cantidad*precio_unitario as total,'minorista' as canal
from ventas as v
where v.cantidad <= 4) as consolidado
group by canal;

-- Hallazgo: El canal minorista (compras de 4 unidades o menos) generó el mayor ingreso con $5.060 frente a $364 del canal mayorista.