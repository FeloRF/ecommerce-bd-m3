-- =============================================
-- queries.sql
-- CONSULTAS DE NEGOCIO (KPIs) - Red Flowers
-- =============================================

-- 1. Búsqueda de productos por nombre y por categoría
-- [Requisito: Búsqueda de productos por nombre y por categoría]
-- Buscamos servicios que contengan "Data" en el nombre O que sean de la categoría "Logística"
SELECT 
    s.nombre AS servicio, 
    c.nombre AS categoria, 
    s.precio_jornada
FROM servicios s
JOIN categorias c ON s.categoria_id = c.id
WHERE s.nombre ILIKE '%Data%' OR c.nombre ILIKE '%Logística%';


-- 2. Top N productos por ventas (monto)
-- [Requisito: Top N productos por ventas]
-- Los 3 servicios que más dinero han generado históricamente
SELECT 
    s.nombre, 
    SUM(d.precio_acordado * d.cantidad_jornadas) AS total_generado
FROM detalles_orden d
JOIN servicios s ON d.servicio_id = s.id
GROUP BY s.nombre
ORDER BY total_generado DESC
LIMIT 3;

-- 3. Ventas por mes y por categoría
-- [Requisito: Ventas por mes y por categoría]
-- Agrupamos por mes (ej: 2024-11) y por categoría para ver tendencias
SELECT 
    TO_CHAR(o.fecha, 'YYYY-MM') AS mes,
    c.nombre AS categoria,
    COUNT(o.id) AS cantidad_ordenes,
    SUM(d.precio_acordado * d.cantidad_jornadas) AS total_ventas
FROM ordenes o
JOIN detalles_orden d ON o.id = d.orden_id
JOIN servicios s ON d.servicio_id = s.id
JOIN categorias c ON s.categoria_id = c.id
GROUP BY mes, categoria
ORDER BY mes DESC;

-- 4. Ticket promedio
-- [Requisito: Ticket promedio en rango de fechas]
-- Cuánto gastan en promedio los clientes en todas las órdenes existentes
SELECT 
    ROUND(AVG(monto_total), 2) AS ticket_promedio
FROM ordenes
WHERE fecha BETWEEN '2024-01-01' AND '2024-12-31';

-- 5. Stock bajo (Alerta de Inventario)
-- [Requisito: Stock bajo (umbral configurable)]
-- Buscamos servicios con menos de 3 unidades disponibles (crítico)
SELECT 
    s.nombre, 
    i.stock 
FROM servicios s 
JOIN inventario i ON s.id = i.servicio_id 
WHERE i.stock < 3
ORDER BY i.stock ASC;

-- 6. Productos sin ventas
-- [Requisito: Productos sin ventas]
-- Usamos LEFT JOIN para encontrar servicios que NO están en ninguna orden (ID es NULL)
-- Esto debería mostrarte 'Transcoder Ridder', 'Eventos' o 'Tech Prop' si no los vendimos en el seed.
SELECT 
    s.nombre AS servicio_sin_movimiento,
    s.precio_jornada
FROM servicios s
LEFT JOIN detalles_orden d ON s.id = d.servicio_id
WHERE d.id IS NULL;

-- 7. Clientes frecuentes
-- [Requisito: Clientes frecuentes (>= X órdenes)]
-- Clientes que han hecho 2 o más pedidos (según nuestro seed, 'Fabula' tiene 2)
SELECT 
    u.nombre, 
    COUNT(o.id) AS total_ordenes
FROM usuarios u
JOIN ordenes o ON u.id = o.usuario_id
GROUP BY u.nombre
HAVING COUNT(o.id) >= 2;