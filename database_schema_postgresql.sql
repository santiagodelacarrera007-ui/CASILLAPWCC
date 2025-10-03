-- Esquema PostgreSQL para Railway
-- Convertido desde MySQL

-- Tabla de información de socios
CREATE TABLE IF NOT EXISTS info_socios (
    numero_socio VARCHAR(50) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    telefono VARCHAR(20),
    email VARCHAR(100),
    estado VARCHAR(20) DEFAULT 'activo',
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    observacion TEXT
);

-- Tabla de elementos/casilleros
CREATE TABLE IF NOT EXISTS elementos (
    id SERIAL PRIMARY KEY,
    numero_socio VARCHAR(50) REFERENCES info_socios(numero_socio),
    numero_casillero VARCHAR(20),
    tipo_elemento VARCHAR(20),
    estado_elemento VARCHAR(20) DEFAULT 'activo',
    fecha_asignacion DATE,
    fecha_vencimiento DATE
);

-- Tabla de ubicación
CREATE TABLE IF NOT EXISTS ubicacion (
    id SERIAL PRIMARY KEY,
    numero_socio VARCHAR(50) REFERENCES info_socios(numero_socio),
    edificio VARCHAR(50),
    piso VARCHAR(20),
    sector VARCHAR(100),
    coordenadas VARCHAR(50),
    notas_ubicacion TEXT
);

-- Tabla de bodega externa
CREATE TABLE IF NOT EXISTS bodega_externa (
    id SERIAL PRIMARY KEY,
    numero_socio VARCHAR(50) REFERENCES info_socios(numero_socio),
    tiene_bodega_externa BOOLEAN DEFAULT FALSE,
    direccion_bodega TEXT,
    contacto_bodega VARCHAR(100),
    telefono_bodega VARCHAR(20),
    fecha_contrato DATE,
    fecha_vencimiento_contrato DATE,
    costo_mensual DECIMAL(10,2),
    notas_bodega TEXT
);

-- Tabla de observaciones
CREATE TABLE IF NOT EXISTS observaciones (
    id SERIAL PRIMARY KEY,
    numero_socio VARCHAR(50) REFERENCES info_socios(numero_socio),
    observacion TEXT NOT NULL,
    fecha_observacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    usuario VARCHAR(50)
);

-- Índices para mejorar rendimiento
CREATE INDEX IF NOT EXISTS idx_info_socios_nombre ON info_socios(nombre);
CREATE INDEX IF NOT EXISTS idx_info_socios_apellido ON info_socios(apellido);
CREATE INDEX IF NOT EXISTS idx_elementos_casillero ON elementos(numero_casillero);
CREATE INDEX IF NOT EXISTS idx_elementos_socio ON elementos(numero_socio);
CREATE INDEX IF NOT EXISTS idx_ubicacion_socio ON ubicacion(numero_socio);
CREATE INDEX IF NOT EXISTS idx_bodega_socio ON bodega_externa(numero_socio);
CREATE INDEX IF NOT EXISTS idx_observaciones_socio ON observaciones(numero_socio);

-- Datos de ejemplo (opcional - puedes comentar esta sección)
INSERT INTO info_socios (numero_socio, nombre, apellido, telefono, email, estado, observacion) VALUES
('3307', 'Jorge', 'Abarzua Mcrostie', '+56912345678', 'jorge@email.com', 'activo', 'Reincorporado'),
('2516', 'José Ramon', 'Aboitiz Dominguez', '+56987654321', 'jose@email.com', 'activo', ''),
('4472-1', 'Fernando', 'Abud C.', '+56911223344', 'fernando@email.com', 'activo', 'CM, colgado bodega externa'),
('2711', 'Javier', 'Achondo Bauza', '+56955667788', 'javier@email.com', 'activo', 'Comprado CM'),
('4810', 'Roberto', 'Abusleme Atala', '+56999887766', 'roberto@email.com', 'activo', '2 ruedas bod externa')
ON CONFLICT (numero_socio) DO NOTHING;

INSERT INTO elementos (numero_socio, numero_casillero, tipo_elemento, estado_elemento, fecha_asignacion) VALUES
('3307', '4', 'Bolso', 'activo', '2024-01-15'),
('2516', '2', 'Bolso', 'activo', '2024-01-10'),
('4472-1', '246', 'Bolso', 'activo', '2024-01-20'),
('2711', '', 'CM', 'activo', '2024-01-05'),
('4810', '402', 'Bolso', 'activo', '2024-01-25')
ON CONFLICT DO NOTHING;

INSERT INTO ubicacion (numero_socio, edificio, piso, sector) VALUES
('3307', 'Edificio A', '2', 'Pasillo A2.1'),
('2516', 'Edificio A', '1', 'Pasillo A1.2'),
('4472-1', 'Edificio B', '2', 'Pasillo B'),
('2711', 'Edificio C', '1', 'Esp CM Comprado'),
('4810', 'Edificio D', '4', 'Pasillo D')
ON CONFLICT DO NOTHING;

INSERT INTO bodega_externa (numero_socio, tiene_bodega_externa, direccion_bodega, costo_mensual) VALUES
('3307', FALSE, '', 0),
('2516', FALSE, '', 0),
('4472-1', TRUE, 'Calle Principal 123', 50000),
('2711', TRUE, 'Avenida Central 456', 75000),
('4810', FALSE, '', 0)
ON CONFLICT DO NOTHING;
