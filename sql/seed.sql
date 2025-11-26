-- =============================================
-- SEED.SQL 
-- =============================================

-- 1. Insertar CATEGORIAS
INSERT INTO categorias (nombre) VALUES
('Gestión de Datos'),     -- ID 1
('Producción Técnica'),   -- ID 2
('Post-Producción'),      -- ID 3
('Logística');            -- ID 4

-- 2. Insertar USUARIOS (¡Vital hacerlo antes de las órdenes!)
INSERT INTO usuarios (nombre, email, password) VALUES
('Productora Fabula', 'contacto@fabula.cl', 'pass123'),         -- ID 1
('Canal 13 Área Dramática', 'produccion@canal13.cl', 'securePass'), -- ID 2
('Jpf Rental House', 'lcanales.jpf@jpf.com', 'miClaveSecreta'); -- ID 3

-- 3. Insertar SERVICIOS (Los 8 servicios completos)
INSERT INTO servicios (nombre, descripcion, precio_jornada, imagen_url, categoria_id) VALUES
('DIT On-Set', 'Gestión y control de datos en el set.', 250000.00, 'img/dit.png', 1),                -- ID 1
('Data Manager', 'Descargas seguras y checksum.', 170000.00, 'img/data_manager.png', 1),             -- ID 2
('Transcoder Ridder', 'Procesamiento de dailies.', 100000.00, 'img/transcoder.png', 3),              -- ID 3
('Productor Técnico', 'Gestión integral de equipos.', 280000.00, 'img/productor.png', 2),            -- ID 4
('Prod. Técnica Eventos', 'CCTV y grabación para streaming.', 350000.00, 'img/eventos.png', 2),      -- ID 5
('Coord. Post-Produccion', 'Coordinación de FXs en set.', 210000.00, 'img/proptech1.png', 3),        -- ID 6
('Tech Prop Master', 'Pantallas y gadgets en escena.', 210000.00, 'img/tech_prop.png', 2),           -- ID 7
('Coord. Transporte', 'Coordinación segura de equipos.', 210000.00, 'img/transporte.png', 4);        -- ID 8

-- 4. Insertar INVENTARIO (Para los 8 servicios)
INSERT INTO inventario (servicio_id, stock) VALUES
(1, 1), (2, 3), (3, 2), (4, 2), (5, 1), (6, 2), (7, 1),(8, 2);


-- 5. Insertar ORDENES (Ahora sí funcionará porque existen los Usuarios 1 y 2)
INSERT INTO ordenes (usuario_id, fecha, estado, monto_total) VALUES
(1, '2024-10-15 10:00:00', 'pagada', 1250000.00),     -- ID 1 (Fabula)
(2, '2024-11-01 14:30:00', 'confirmada', 510000.00),  -- ID 2 (Canal 13)
(1, '2024-11-20 09:00:00', 'pendiente', 0.00);        -- ID 3 (Fabula - Pendiente)


-- 6. Insertar DETALLES (Ahora sí funcionará porque existen las Órdenes 1, 2 y 3)
-- Orden 1: Llevó DIT (ID 1)
INSERT INTO detalles_orden (orden_id, servicio_id, cantidad_jornadas, precio_acordado) VALUES
(1, 1, 5, 250000.00);

-- Orden 2: Llevó Data Manager (ID 2)
INSERT INTO detalles_orden (orden_id, servicio_id, cantidad_jornadas, precio_acordado) VALUES
(2, 2, 3, 170000.00);

-- Orden 3 (La pendiente): Pide Productor (ID 4) y Transporte (ID 5)
INSERT INTO detalles_orden (orden_id, servicio_id, cantidad_jornadas, precio_acordado) VALUES
(3, 4, 2, 280000.00),
(3, 5, 1, 210000.00);

SELECT * FROM servicios