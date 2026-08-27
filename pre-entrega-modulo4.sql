SELECT 
    p.categoria,
    SUM(v.cantidad * p.precio) AS rentabilidad_total
FROM ventas v
JOIN productos p ON v.producto_id = p.id
GROUP BY p.categoria
HAVING SUM(v.cantidad * p.precio) > 100;

SELECT 
    c.id AS cliente_id,
    c.nombre,
    c.email
FROM clientes c
LEFT JOIN ventas v ON c.id = v.cliente_id
WHERE v.id IS NULL;

SELECT 
    c.id AS cliente_id,
    c.nombre,
    SUM(v.cantidad) AS total_productos_comprados
FROM clientes c
JOIN ventas v ON c.id = v.cliente_id
GROUP BY c.id, c.nombre
ORDER BY total_productos_comprados DESC;
