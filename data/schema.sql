-- Tabla de estado global
CREATE TABLE IF NOT EXISTS estado (
    dia INTEGER DEFAULT 1,
    hambre INTEGER DEFAULT 80,
    suciedad INTEGER DEFAULT 10,
    puntos INTEGER DEFAULT 100
);

-- Criaturas
CREATE TABLE IF NOT EXISTS criaturas (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    tipo TEXT,
    nombre TEXT,
    especie TEXT,
    emoji TEXT,
    x INTEGER,
    y INTEGER,
    dir INTEGER,
    vel INTEGER,
    color TEXT
);

-- Logros
CREATE TABLE IF NOT EXISTS logros (
    id TEXT PRIMARY KEY,
    nombre TEXT,
    descripcion TEXT,
    conseguido INTEGER DEFAULT 0,
    progreso INTEGER DEFAULT 0,
    meta INTEGER
);

-- Misiones diarias (se regeneran)
CREATE TABLE IF NOT EXISTS misiones_diarias (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre TEXT,
    progreso INTEGER DEFAULT 0,
    meta INTEGER,
    recompensa INTEGER
);

-- Biblioteca
CREATE TABLE IF NOT EXISTS libros (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    titulo TEXT,
    autor TEXT,
    categoria TEXT,
    estado TEXT,
    progreso INTEGER DEFAULT 0
);

-- Repositorios GitHub
CREATE TABLE IF NOT EXISTS github_repos (
    full_name TEXT PRIMARY KEY,
    stars INTEGER,
    descripcion TEXT,
    lenguaje TEXT,
    url TEXT
);

-- Insertar logros por defecto (si no existen)
INSERT OR IGNORE INTO logros (id, nombre, descripcion, conseguido, progreso, meta) VALUES
    ('primer_pez', '🐣 Primer Pez', 'Añade tu primer pez', 0, 0, 1),
    ('coleccionista', '🎐 Coleccionista', 'Ten 5 criaturas diferentes', 0, 0, 5),
    ('limpiador', '🧹 Limpiador', 'Limpia la pecera 10 veces', 0, 0, 10),
    ('chef', '👨‍🍳 Chef', 'Alimenta 20 veces', 0, 0, 20),
    ('anciano', '👴 Anciano', 'Llega al día 30', 0, 0, 30),
    ('rico', '💰 Rico', 'Consigue 1000 puntos', 0, 0, 1000),
    ('tiburon', '🦈 Domador', 'Añade un tiburón', 0, 0, 1);
