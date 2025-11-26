-- =============================================
-- SCHEMA.SQL (Estructura)
-- =============================================
CREATE TABLE categorias (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);

CREATE TABLE usuarios (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL
);

CREATE TABLE servicios (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    descripcion TEXT,
    precio_jornada DECIMAL(10, 2) NOT NULL CHECK (precio_jornada >= 0),
    imagen_url VARCHAR(255),
    categoria_id INT NOT NULL REFERENCES categorias(id)
);

CREATE TABLE inventario (
    id SERIAL PRIMARY KEY,
    servicio_id INT NOT NULL UNIQUE REFERENCES servicios(id),
    stock INT NOT NULL DEFAULT 0 CHECK (stock >= 0)
);

CREATE TABLE ordenes (
    id SERIAL PRIMARY KEY,
    usuario_id INT NOT NULL REFERENCES usuarios(id),
    fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    monto_total DECIMAL(10, 2) DEFAULT 0,
    estado VARCHAR(50) DEFAULT 'pendiente'
);

CREATE TABLE detalles_orden (
    id SERIAL PRIMARY KEY,
    orden_id INT NOT NULL REFERENCES ordenes(id),
    servicio_id INT NOT NULL REFERENCES servicios(id),
    cantidad_jornadas INT NOT NULL CHECK (cantidad_jornadas > 0),
    precio_acordado DECIMAL(10, 2) NOT NULL
);