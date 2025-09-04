-- 1.Listar los productos con stock menor a 5 unidades.
SELECT nombre, categoria, stock
FROM productos
WHERE stock < 5;

-- 2.Calcular ventas totales de un mes específico.


-- 3.Obtener el cliente con más compras realizadas.
SELECT cliente_id, COUNT(*) AS total_compras
FROM ventas
GROUP BY cliente_id
ORDER BY total_compras DESC;

-- 4.Listar los 5 productos más vendidos.
SELECT p.nombre, SUM(vd.cantidad) AS total_vendido
FROM productos p
JOIN ventas_detalle vd ON p.id = vd.producto_id
GROUP BY p.nombre
ORDER BY total_vendido DESC
LIMIT 5;


-- 5.Consultar ventas realizadas en un rango de fechas de tres Días y un Mes.
SELECT *
FROM ventas
WHERE fecha >= CURRENT_DATE - INTERVAL '3 days';

SELECT *
FROM ventas
WHERE fecha >= CURRENT_DATE - INTERVAL '1 month';

-- 6.Identificar clientes que no han comprado en los últimos 6 meses.
SELECT c.id, c.nombre, c.correo
FROM clientes c
LEFT JOIN ventas v ON c.id = v.cliente_id
WHERE v.fecha < CURRENT_DATE - INTERVAL '6 months';

