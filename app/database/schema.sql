DROP TABLE IF EXISTS usuarios;
DROP TABLE IF EXISTS contactos;
DROP TABLE IF EXISTS servicios;

CREATE TABLE usuarios (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    -- Inputs de texto y credenciales
    nombre_completo TEXT NOT NULL,          -- <input type="text">
    email TEXT UNIQUE NOT NULL,             -- <input type="email">
    password_hash TEXT NOT NULL,            -- <input type="password">
    telefono TEXT,                          -- <input type="tel">
    sitio_web TEXT,                         -- <input type="url">
    
    -- Inputs numéricos y rangos
    edad INTEGER,                           -- <input type="number">
    nivel_experiencia INTEGER DEFAULT 5,    -- <input type="range" min="1" max="10">
    
    -- Inputs de fecha y hora
    fecha_nacimiento TEXT,                  -- <input type="date">
    hora_preferida TEXT,                    -- <input type="time">
    
    -- Inputs de selección única y múltiple
    rol TEXT NOT NULL,                      -- <select> (ej. 'estudiante', 'docente', 'admin')
    genero TEXT,                            -- <input type="radio"> (ej. 'M', 'F', 'Otro')
    acepta_terminos INTEGER NOT NULL,       -- <input type="checkbox"> (1 = Sí, 0 = No)
    recibir_boletin INTEGER DEFAULT 0,      -- <input type="checkbox"> (1 = Sí, 0 = No)
    
    -- Inputs visuales y largos
    color_favorito TEXT DEFAULT '#0d6efd',  -- <input type="color">
    biografia TEXT,                         -- <textarea>
    avatar_ruta TEXT,                       -- <input type="file"> (guarda el nombre/ruta)
    
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Usuario de prueba inicial
INSERT INTO usuarios (
    nombre_completo, email, password_hash, telefono, sitio_web,
    edad, nivel_experiencia, fecha_nacimiento, hora_preferida,
    rol, genero, acepta_terminos, recibir_boletin,
    color_favorito, biografia, avatar_ruta
) VALUES (
    'Ana Gómez', 'ana@prueba.com', '123456', '+591 70012345', 'https://anagomez.edu',
    22, 8, '2004-05-14', '14:30',
    'estudiante', 'F', 1, 1,
    '#198754', 'Estudiante de ingeniería probando todos los campos del formulario.', 'default.png'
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