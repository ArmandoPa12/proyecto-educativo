DROP TABLE IF EXISTS usuarios;
DROP TABLE IF EXISTS contactos;
DROP TABLE IF EXISTS servicios;

CREATE TABLE usuarios (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre_completo TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    password_hash TEXT NOT NULL,
    telefono TEXT,
    sitio_web TEXT,
    edad INTEGER,
    nivel_experiencia INTEGER DEFAULT 5,
    fecha_nacimiento TEXT,
    hora_preferida TEXT,
    rol TEXT NOT NULL,
    genero TEXT,
    acepta_terminos INTEGER NOT NULL,
    recibir_boletin INTEGER DEFAULT 0,
    color_favorito TEXT DEFAULT '#0d6efd',
    biografia TEXT,
    avatar_ruta TEXT,
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE servicios (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre TEXT NOT NULL,
    descripcion TEXT NOT NULL,
    horario TEXT NOT NULL,
    precio REAL NOT NULL
);

CREATE TABLE contactos (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre TEXT NOT NULL,
    email TEXT NOT NULL,
    telefono TEXT NOT NULL,
    mensaje TEXT NOT NULL,
    fecha_envio TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Datos de prueba iniciales
INSERT INTO usuarios (
    nombre_completo, email, password_hash, telefono, sitio_web,
    edad, nivel_experiencia, fecha_nacimiento, hora_preferida,
    rol, genero, acepta_terminos, recibir_boletin,
    color_favorito, biografia, avatar_ruta
) VALUES (
    'Ana Gómez', 'ana@prueba.com', '123456', '+591 70012345', 'https://anagomez.edu',
    22, 8, '2004-05-14', '14:30',
    'estudiante', 'F', 1, 1,
    '#198754', 'Usuario de prueba con todos los campos.', 'default.png'
);

INSERT INTO servicios (nombre, descripcion, horario, precio) VALUES 
('Entrenamiento Funcional', 'Acondicionamiento físico integral.', 'Lunes y Miércoles 15:00 - 17:00', 150.00),
('Natación Competitiva', 'Técnica de estilos y resistencia.', 'Martes y Jueves 16:00 - 18:00', 180.00),
('Nutrición Deportiva', 'Evaluación y plan alimenticio.', 'Viernes 14:00 - 17:00', 120.00);