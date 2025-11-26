-- =============================================
-- transaction.sql
-- TRANSACCIÓN DE COMPRA (Simulación Real)
-- Objetivo: Asegurar que si falla el stock, no se cree la orden
-- =============================================

-- 1. Iniciamos la transacción
BEGIN;

-- 2. Crear la Orden (Cabecera)
-- Inicialmente el monto es 0 y estado pendiente
INSERT INTO ordenes (usuario_id, fecha, estado, monto_total)
VALUES (2, CURRENT_TIMESTAMP, 'pendiente', 0);

-- 3. Insertar el Detalle (El Producto)
-- Cliente quiere 1 jornada de "DIT On-Set" (ID 1) a $250.000
-- Usamos currval('ordenes_id_seq') para referenciar la orden que acabamos de crear arriba
INSERT INTO detalles_orden (orden_id, servicio_id, cantidad_jornadas, precio_acordado)
VALUES (currval('ordenes_id_seq'), 1, 1, 250000.00);

-- 4. Descontar del Inventario (El paso crítico)
-- Restamos 1 al stock del servicio ID 1
UPDATE inventario
SET stock = stock - 1
WHERE servicio_id = 1;

-- 5. Actualizar el Total de la Orden
-- Sumamos lo que pusimos en detalles y actualizamos la cabecera
UPDATE ordenes
SET monto_total = (
    SELECT SUM(cantidad_jornadas * precio_acordado)
    FROM detalles_orden
    WHERE orden_id = currval('ordenes_id_seq')
)
WHERE id = currval('ordenes_id_seq');

-- 6. Confirmar cambios
-- Si el stock hubiera bajado de 0, el CHECK fallaría y haríamos ROLLBACK automático
COMMIT;

SELECT * FROM ordenes ORDER BY id DESC LIMIT 1;
SELECT * FROM inventario WHERE servicio_id = 1;