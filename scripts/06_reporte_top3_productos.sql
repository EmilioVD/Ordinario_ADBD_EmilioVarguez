USE ejemplo_db;

SELECT
  pr.id AS id_producto,
  pr.nombre AS producto,
  SUM(pd.cantidad) AS total_piezas_vendidas,
  SUM(pd.cantidad * pd.precio_unitario) AS total_venta
FROM pedidos_detalle pd
JOIN pedidos p   ON pd.id_pedido   = p.id
JOIN productos pr ON pd.id_producto = pr.id
WHERE p.fecha >= '2025-11-01 00:00:00'
  AND p.fecha <  '2025-12-01 00:00:00'
GROUP BY pr.id, pr.nombre
ORDER BY total_piezas_vendidas DESC
LIMIT 3;
