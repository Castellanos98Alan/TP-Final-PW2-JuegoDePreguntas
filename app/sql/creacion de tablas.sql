-- =========================================================
-- BASE DE DATOS
-- =========================================================

DROP DATABASE IF EXISTS preguntados2;

CREATE DATABASE preguntados2
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE preguntados2;


-- =========================================================
-- TABLA ROL
-- =========================================================

CREATE TABLE rol (
    id INT AUTO_INCREMENT PRIMARY KEY,

    nombre VARCHAR(50) NOT NULL UNIQUE
);


INSERT INTO rol (id, nombre)
VALUES
    (1, 'jugador'),
    (2, 'editor'),
    (3, 'administrador');
    



-- =========================================================
-- TABLA USUARIO
-- =========================================================

CREATE TABLE usuario (
    id INT AUTO_INCREMENT PRIMARY KEY,

    nombre_completo VARCHAR(100) NOT NULL,

    anio_nacimiento INT NOT NULL,

    sexo ENUM(
        'Masculino',
        'Femenino',
        'Prefiero no cargarlo'
    ) NOT NULL,

    pais VARCHAR(100) NOT NULL,

    ciudad VARCHAR(100) NOT NULL,

    latitud DECIMAL(10,8) NULL,

    longitud DECIMAL(11,8) NULL,

    email VARCHAR(150) NOT NULL UNIQUE,

    username VARCHAR(50) NOT NULL UNIQUE,

    password VARCHAR(255) NOT NULL,

    foto_perfil VARCHAR(255)
        DEFAULT 'default.png',

    token_validacion VARCHAR(100) NULL,

    esta_activo TINYINT(1)
        NOT NULL DEFAULT 1,

    id_rol INT
        NOT NULL DEFAULT 1,

    puntaje_acumulado INT
        NOT NULL DEFAULT 0,

    created_at TIMESTAMP
        DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_usuario_rol
        FOREIGN KEY (id_rol)
        REFERENCES rol(id)
);


-- =========================================================
-- USUARIOS DE PRUEBA
-- =========================================================

INSERT INTO usuario (
    nombre_completo,
    anio_nacimiento,
    sexo,
    pais,
    ciudad,
    email,
    username,
    password,
    foto_perfil,
    esta_activo,
    id_rol,
    puntaje_acumulado
)
VALUES (
    'Facundo Docente',
    1995,
    'Masculino',
    'Argentina',
    'Buenos Aires',
    'facu@unlam.edu.ar',
    'facu',
    MD5('1234'),
    'default.png',
    1,
    1,
    0
);
INSERT INTO usuario (nombre_completo, anio_nacimiento, sexo, pais, ciudad, email, username, password, foto_perfil, esta_activo, id_rol, puntaje_acumulado)
VALUES
    ('Facundo Dos', 1996, 'Masculino', 'Argentina', 'Buenos Aires', 'facu2@unlam.edu.ar', 'facu2', MD5('12345'), 'default.png', 1, 1, 0),
    ('Facundo Tres', 1997, 'Masculino', 'Argentina', 'Buenos Aires', 'facu3@unlam.edu.ar', 'facu3', MD5('12345'), 'default.png', 1, 1, 0),
    ('Facundo Cuatro', 1998, 'Masculino', 'Argentina', 'Buenos Aires', 'facu4@unlam.edu.ar', 'facu4', MD5('12345'), 'default.png', 1, 1, 0),
    ('Facundo Cinco', 1999, 'Masculino', 'Argentina', 'Buenos Aires', 'facu5@unlam.edu.ar', 'facu5', MD5('12345'), 'default.png', 1, 1, 0),
    ('Facundo Seis', 2000, 'Masculino', 'Argentina', 'Buenos Aires', 'facu6@unlam.edu.ar', 'facu6', MD5('12345'), 'default.png', 1, 1, 0)
    ON DUPLICATE KEY UPDATE esta_activo = 1;

INSERT INTO usuario (
    nombre_completo,
    anio_nacimiento,
    sexo,
    pais,
    ciudad,
    email,
    username,
    password,
    foto_perfil,
    esta_activo,
    id_rol,
    puntaje_acumulado
)
VALUES (
    'Administrador',
    1995,
    'Masculino',
    'Argentina',
    'Buenos Aires',
    'admin@admin.com.ar',
    'admin',
    MD5('admin'),
    'default.png',
    1,
    3,
    0
);


INSERT INTO usuario (
    nombre_completo,
    anio_nacimiento,
    sexo,
    pais,
    ciudad,
    email,
    username,
    password,
    foto_perfil,
    esta_activo,
    id_rol,
    puntaje_acumulado
)
VALUES (
    'Editor',
    1995,
    'Masculino',
    'Argentina',
    'Buenos Aires',
    'editor@editor.edu.ar',
    'editor',
    MD5('editor'),
    'default.png',
    1,
    2,
    0
);


-- =========================================================
-- USUARIOS PARA ESTADÍSTICAS DEL PANEL ADMIN (DEMOGRÁFICOS)
-- =========================================================

-- 1. Registrados HOY (Día, Semana, Mes, Año)
INSERT INTO usuario (
    nombre_completo, anio_nacimiento, sexo, pais, ciudad, email, username,
    password, foto_perfil, esta_activo, id_rol, puntaje_acumulado, created_at
)
VALUES
('Lucas Mendoza', YEAR(CURDATE()) - 16, 'Masculino', 'Argentina', 'Buenos Aires', 'lucas.mendoza@gmail.com', 'lucasm', MD5('1234'), 'default.png', 1, 1, 140, CURDATE() + INTERVAL 2 HOUR + INTERVAL 15 MINUTE),
('Camila Ríos', YEAR(CURDATE()) - 15, 'Femenino', 'Chile', 'Santiago', 'camila.rios@gmail.com', 'camilar', MD5('1234'), 'default.png', 1, 1, 90, CURDATE() + INTERVAL 14 HOUR + INTERVAL 40 MINUTE),
('Joaquín Castillo', YEAR(CURDATE()) - 17, 'Masculino', 'México', 'Guadalajara', 'joaquin.castillo@gmail.com', 'joaquinc', MD5('1234'), 'default.png', 1, 1, 210, CURDATE() + INTERVAL 21 HOUR + INTERVAL 10 MINUTE),
('Sofía Valenzuela', YEAR(CURDATE()) - 22, 'Femenino', 'España', 'Madrid', 'sofia.valenzuela@gmail.com', 'sofiav', MD5('1234'), 'default.png', 1, 1, 180, CURDATE() + INTERVAL 8 HOUR + INTERVAL 30 MINUTE),
('Alex Ortiz', YEAR(CURDATE()) - 24, 'Prefiero no cargarlo', 'Uruguay', 'Montevideo', 'alex.ortiz@gmail.com', 'alexortiz', MD5('1234'), 'default.png', 1, 1, 120, CURDATE() + INTERVAL 16 HOUR + INTERVAL 05 MINUTE),
('Lucía Benítez', YEAR(CURDATE()) - 20, 'Femenino', 'Argentina', 'Mendoza', 'lucia.benitez@gmail.com', 'luciab', MD5('1234'), 'default.png', 1, 1, 310, CURDATE() + INTERVAL 22 HOUR + INTERVAL 00 MINUTE),
('Mateo Fernández', YEAR(CURDATE()) - 30, 'Masculino', 'México', 'Ciudad de México', 'mateo.fernandez@gmail.com', 'mateof', MD5('1234'), 'default.png', 1, 1, 250, CURDATE() + INTERVAL 9 HOUR + INTERVAL 45 MINUTE),
('Mariana Gómez', YEAR(CURDATE()) - 33, 'Femenino', 'Argentina', 'Rosario', 'mariana.gomez@gmail.com', 'marianag', MD5('1234'), 'default.png', 1, 1, 160, CURDATE() + INTERVAL 17 HOUR + INTERVAL 50 MINUTE),
('Valentina Morales', YEAR(CURDATE()) - 42, 'Femenino', 'Colombia', 'Bogotá', 'valentina.morales@gmail.com', 'valem', MD5('1234'), 'default.png', 1, 1, 220, CURDATE() + INTERVAL 11 HOUR + INTERVAL 20 MINUTE),
('Diego Paredes', YEAR(CURDATE()) - 48, 'Masculino', 'Perú', 'Lima', 'diego.paredes@gmail.com', 'diegop', MD5('1234'), 'default.png', 1, 1, 190, CURDATE() + INTERVAL 19 HOUR + INTERVAL 15 MINUTE),
('Roberto Navarro', YEAR(CURDATE()) - 58, 'Masculino', 'Argentina', 'Córdoba', 'roberto.navarro@gmail.com', 'roberton', MD5('1234'), 'default.png', 1, 1, 80, CURDATE() + INTERVAL 13 HOUR + INTERVAL 10 MINUTE),
('Carmen Herrera', YEAR(CURDATE()) - 63, 'Femenino', 'España', 'Barcelona', 'carmen.herrera@gmail.com', 'carmenh', MD5('1234'), 'default.png', 1, 1, 110, CURDATE() + INTERVAL 20 HOUR + INTERVAL 30 MINUTE)
ON DUPLICATE KEY UPDATE esta_activo = 1;

-- 2. Registrados ESTA SEMANA (Semana, Mes, Año)
INSERT INTO usuario (
    nombre_completo, anio_nacimiento, sexo, pais, ciudad, email, username,
    password, foto_perfil, esta_activo, id_rol, puntaje_acumulado, created_at
)
VALUES
('Martín Acosta', YEAR(CURDATE()) - 14, 'Masculino', 'Argentina', 'La Plata', 'martin.acosta@gmail.com', 'martina', MD5('1234'), 'default.png', 1, 1, 130, DATE_SUB(CURDATE(), INTERVAL LEAST(WEEKDAY(CURDATE()), 1) DAY) + INTERVAL 10 HOUR),
('Florencia Romero', YEAR(CURDATE()) - 17, 'Femenino', 'Argentina', 'Mar del Plata', 'florencia.romero@gmail.com', 'florr', MD5('1234'), 'default.png', 1, 1, 175, DATE_SUB(CURDATE(), INTERVAL LEAST(WEEKDAY(CURDATE()), 2) DAY) + INTERVAL 15 HOUR),
('Ignacio Figueroa', YEAR(CURDATE()) - 16, 'Masculino', 'Chile', 'Concepción', 'ignacio.figueroa@gmail.com', 'ignaciof', MD5('1234'), 'default.png', 1, 1, 95, DATE_SUB(CURDATE(), INTERVAL LEAST(WEEKDAY(CURDATE()), 4) DAY) + INTERVAL 10 HOUR),
('Elena Silva', YEAR(CURDATE()) - 21, 'Femenino', 'España', 'Valencia', 'elena.silva@gmail.com', 'elenas', MD5('1234'), 'default.png', 1, 1, 240, DATE_SUB(CURDATE(), INTERVAL LEAST(WEEKDAY(CURDATE()), 1) DAY) + INTERVAL 14 HOUR),
('Sam Vega', YEAR(CURDATE()) - 25, 'Prefiero no cargarlo', 'Chile', 'Valparaíso', 'sam.vega@gmail.com', 'samvega', MD5('1234'), 'default.png', 1, 1, 215, DATE_SUB(CURDATE(), INTERVAL LEAST(WEEKDAY(CURDATE()), 2) DAY) + INTERVAL 9 HOUR),
('Kenji Sato', YEAR(CURDATE()) - 23, 'Masculino', 'Japón', 'Tokio', 'kenji.sato@gmail.com', 'kenjis', MD5('1234'), 'default.png', 1, 1, 320, DATE_SUB(CURDATE(), INTERVAL LEAST(WEEKDAY(CURDATE()), 3) DAY) + INTERVAL 13 HOUR),
('Morgan Lee', YEAR(CURDATE()) - 24, 'Prefiero no cargarlo', 'Estados Unidos', 'Miami', 'morgan.lee@gmail.com', 'morganl', MD5('1234'), 'default.png', 1, 1, 150, DATE_SUB(CURDATE(), INTERVAL LEAST(WEEKDAY(CURDATE()), 5) DAY) + INTERVAL 12 HOUR),
('Gabriel Rojas', YEAR(CURDATE()) - 28, 'Masculino', 'Colombia', 'Medellín', 'gabriel.rojas@gmail.com', 'gabrielr', MD5('1234'), 'default.png', 1, 1, 280, DATE_SUB(CURDATE(), INTERVAL LEAST(WEEKDAY(CURDATE()), 1) DAY) + INTERVAL 17 HOUR),
('Nicolás Bravo', YEAR(CURDATE()) - 32, 'Masculino', 'Perú', 'Arequipa', 'nicolas.bravo@gmail.com', 'nicob', MD5('1234'), 'default.png', 1, 1, 190, DATE_SUB(CURDATE(), INTERVAL LEAST(WEEKDAY(CURDATE()), 2) DAY) + INTERVAL 18 HOUR),
('Victoria Gil', YEAR(CURDATE()) - 29, 'Femenino', 'Argentina', 'Salta', 'victoria.gil@gmail.com', 'victoriag', MD5('1234'), 'default.png', 1, 1, 260, DATE_SUB(CURDATE(), INTERVAL LEAST(WEEKDAY(CURDATE()), 4) DAY) + INTERVAL 14 HOUR),
('Patricia Duarte', YEAR(CURDATE()) - 39, 'Femenino', 'México', 'Monterrey', 'patricia.duarte@gmail.com', 'patriciad', MD5('1234'), 'default.png', 1, 1, 310, DATE_SUB(CURDATE(), INTERVAL LEAST(WEEKDAY(CURDATE()), 1) DAY) + INTERVAL 21 HOUR),
('Daniela Cárdenas', YEAR(CURDATE()) - 45, 'Femenino', 'Colombia', 'Cali', 'daniela.cardenas@gmail.com', 'danielac', MD5('1234'), 'default.png', 1, 1, 140, DATE_SUB(CURDATE(), INTERVAL LEAST(WEEKDAY(CURDATE()), 3) DAY) + INTERVAL 11 HOUR),
('Rodrigo Salazar', YEAR(CURDATE()) - 37, 'Masculino', 'México', 'Puebla', 'rodrigo.salazar@gmail.com', 'rodrigos', MD5('1234'), 'default.png', 1, 1, 225, DATE_SUB(CURDATE(), INTERVAL LEAST(WEEKDAY(CURDATE()), 4) DAY) + INTERVAL 17 HOUR),
('Gonzalo Méndez', YEAR(CURDATE()) - 54, 'Masculino', 'Uruguay', 'Punta del Este', 'gonzalo.mendez@gmail.com', 'gonzalom', MD5('1234'), 'default.png', 1, 1, 105, DATE_SUB(CURDATE(), INTERVAL LEAST(WEEKDAY(CURDATE()), 2) DAY) + INTERVAL 12 HOUR),
('Beatriz Soto', YEAR(CURDATE()) - 61, 'Femenino', 'España', 'Sevilla', 'beatriz.soto@gmail.com', 'beatrizs', MD5('1234'), 'default.png', 1, 1, 160, DATE_SUB(CURDATE(), INTERVAL LEAST(WEEKDAY(CURDATE()), 3) DAY) + INTERVAL 16 HOUR),
('Esteban Ramos', YEAR(CURDATE()) - 51, 'Masculino', 'Brasil', 'São Paulo', 'esteban.ramos@gmail.com', 'estebanr', MD5('1234'), 'default.png', 1, 1, 195, DATE_SUB(CURDATE(), INTERVAL LEAST(WEEKDAY(CURDATE()), 5) DAY) + INTERVAL 15 HOUR)
ON DUPLICATE KEY UPDATE esta_activo = 1;

-- 3. Registrados ESTE MES (Mes, Año)
INSERT INTO usuario (
    nombre_completo, anio_nacimiento, sexo, pais, ciudad, email, username,
    password, foto_perfil, esta_activo, id_rol, puntaje_acumulado, created_at
)
VALUES
('Santiago Quiroga', YEAR(CURDATE()) - 15, 'Masculino', 'Argentina', 'San Juan', 'santiago.quiroga@gmail.com', 'santiagoq', MD5('1234'), 'default.png', 1, 1, 120, DATE_SUB(CURDATE(), INTERVAL LEAST(DAY(CURDATE()) - 1, 7) DAY) + INTERVAL 11 HOUR),
('Clara Villalba', YEAR(CURDATE()) - 17, 'Femenino', 'Argentina', 'Santa Fe', 'clara.villalba@gmail.com', 'clarav', MD5('1234'), 'default.png', 1, 1, 185, DATE_SUB(CURDATE(), INTERVAL LEAST(DAY(CURDATE()) - 1, 12) DAY) + INTERVAL 15 HOUR),
('Paula Vidal', YEAR(CURDATE()) - 16, 'Femenino', 'México', 'León', 'paula.vidal@gmail.com', 'paulav', MD5('1234'), 'default.png', 1, 1, 140, DATE_SUB(CURDATE(), INTERVAL LEAST(DAY(CURDATE()) - 1, 18) DAY) + INTERVAL 13 HOUR),
('Natalia Pardo', YEAR(CURDATE()) - 22, 'Femenino', 'España', 'Bilbao', 'natalia.pardo@gmail.com', 'nataliap', MD5('1234'), 'default.png', 1, 1, 260, DATE_SUB(CURDATE(), INTERVAL LEAST(DAY(CURDATE()) - 1, 8) DAY) + INTERVAL 16 HOUR),
('Taylor Quinn', YEAR(CURDATE()) - 23, 'Prefiero no cargarlo', 'Estados Unidos', 'Nueva York', 'taylor.quinn@gmail.com', 'taylorq', MD5('1234'), 'default.png', 1, 1, 170, DATE_SUB(CURDATE(), INTERVAL LEAST(DAY(CURDATE()) - 1, 13) DAY) + INTERVAL 10 HOUR),
('Tomás Aguirre', YEAR(CURDATE()) - 25, 'Masculino', 'Argentina', 'Neuquén', 'tomas.aguirre@gmail.com', 'tomasa', MD5('1234'), 'default.png', 1, 1, 230, DATE_SUB(CURDATE(), INTERVAL LEAST(DAY(CURDATE()) - 1, 19) DAY) + INTERVAL 18 HOUR),
('Yuki Tanaka', YEAR(CURDATE()) - 19, 'Femenino', 'Japón', 'Osaka', 'yuki.tanaka@gmail.com', 'yukit', MD5('1234'), 'default.png', 1, 1, 350, DATE_SUB(CURDATE(), INTERVAL LEAST(DAY(CURDATE()) - 1, 22) DAY) + INTERVAL 14 HOUR),
('Jordan Cruz', YEAR(CURDATE()) - 20, 'Prefiero no cargarlo', 'México', 'Querétaro', 'jordan.cruz@gmail.com', 'jordanc', MD5('1234'), 'default.png', 1, 1, 115, DATE_SUB(CURDATE(), INTERVAL LEAST(DAY(CURDATE()) - 1, 26) DAY) + INTERVAL 17 HOUR),
('Felipe Guzmán', YEAR(CURDATE()) - 34, 'Masculino', 'Colombia', 'Barranquilla', 'felipe.guzman@gmail.com', 'felipeg', MD5('1234'), 'default.png', 1, 1, 290, DATE_SUB(CURDATE(), INTERVAL LEAST(DAY(CURDATE()) - 1, 9) DAY) + INTERVAL 12 HOUR),
('Bruno Alarcón', YEAR(CURDATE()) - 30, 'Masculino', 'Perú', 'Cusco', 'bruno.alarcon@gmail.com', 'brunoa', MD5('1234'), 'default.png', 1, 1, 210, DATE_SUB(CURDATE(), INTERVAL LEAST(DAY(CURDATE()) - 1, 14) DAY) + INTERVAL 17 HOUR),
('Melisa Ocampo', YEAR(CURDATE()) - 27, 'Femenino', 'Colombia', 'Cartagena', 'melisa.ocampo@gmail.com', 'melisao', MD5('1234'), 'default.png', 1, 1, 275, DATE_SUB(CURDATE(), INTERVAL LEAST(DAY(CURDATE()) - 1, 20) DAY) + INTERVAL 11 HOUR),
('Federico Ponce', YEAR(CURDATE()) - 35, 'Masculino', 'Argentina', 'Tucumán', 'federico.ponce@gmail.com', 'federicop', MD5('1234'), 'default.png', 1, 1, 195, DATE_SUB(CURDATE(), INTERVAL LEAST(DAY(CURDATE()) - 1, 23) DAY) + INTERVAL 16 HOUR),
('Lorena Ibáñez', YEAR(CURDATE()) - 41, 'Femenino', 'México', 'Tijuana', 'lorena.ibanez@gmail.com', 'lorenai', MD5('1234'), 'default.png', 1, 1, 320, DATE_SUB(CURDATE(), INTERVAL LEAST(DAY(CURDATE()) - 1, 10) DAY) + INTERVAL 14 HOUR),
('Andrea Miranda', YEAR(CURDATE()) - 38, 'Femenino', 'Uruguay', 'Maldonado', 'andrea.miranda@gmail.com', 'andream', MD5('1234'), 'default.png', 1, 1, 240, DATE_SUB(CURDATE(), INTERVAL LEAST(DAY(CURDATE()) - 1, 15) DAY) + INTERVAL 19 HOUR),
('Leonardo Rangel', YEAR(CURDATE()) - 46, 'Masculino', 'Brasil', 'Rio de Janeiro', 'leonardo.rangel@gmail.com', 'leonardor', MD5('1234'), 'default.png', 1, 1, 310, DATE_SUB(CURDATE(), INTERVAL LEAST(DAY(CURDATE()) - 1, 21) DAY) + INTERVAL 15 HOUR),
('Ariel Varela', YEAR(CURDATE()) - 40, 'Masculino', 'España', 'Zaragoza', 'ariel.varela@gmail.com', 'arielv', MD5('1234'), 'default.png', 1, 1, 220, DATE_SUB(CURDATE(), INTERVAL LEAST(DAY(CURDATE()) - 1, 25) DAY) + INTERVAL 10 HOUR),
('Hugo Delgado', YEAR(CURDATE()) - 57, 'Masculino', 'Chile', 'Antofagasta', 'hugo.delgado@gmail.com', 'hugod', MD5('1234'), 'default.png', 1, 1, 130, DATE_SUB(CURDATE(), INTERVAL LEAST(DAY(CURDATE()) - 1, 11) DAY) + INTERVAL 10 HOUR),
('Guillermo Serrano', YEAR(CURDATE()) - 64, 'Masculino', 'España', 'Málaga', 'guillermo.serrano@gmail.com', 'guillermos', MD5('1234'), 'default.png', 1, 1, 170, DATE_SUB(CURDATE(), INTERVAL LEAST(DAY(CURDATE()) - 1, 16) DAY) + INTERVAL 16 HOUR),
('Silvia Carrillo', YEAR(CURDATE()) - 53, 'Femenino', 'Chile', 'Temuco', 'silvia.carrillo@gmail.com', 'silviac', MD5('1234'), 'default.png', 1, 1, 155, DATE_SUB(CURDATE(), INTERVAL LEAST(DAY(CURDATE()) - 1, 24) DAY) + INTERVAL 12 HOUR),
('Gloria Bustamante', YEAR(CURDATE()) - 67, 'Femenino', 'Argentina', 'Corrientes', 'gloria.bustamante@gmail.com', 'gloriab', MD5('1234'), 'default.png', 1, 1, 140, DATE_SUB(CURDATE(), INTERVAL LEAST(DAY(CURDATE()) - 1, 27) DAY) + INTERVAL 18 HOUR)
ON DUPLICATE KEY UPDATE esta_activo = 1;

-- 4. Registrados ESTE AÑO (Año)
INSERT INTO usuario (
    nombre_completo, anio_nacimiento, sexo, pais, ciudad, email, username,
    password, foto_perfil, esta_activo, id_rol, puntaje_acumulado, created_at
)
VALUES
('Javier Soler', YEAR(CURDATE()) - 15, 'Masculino', 'España', 'Madrid', 'javier.soler@gmail.com', 'javiers', MD5('1234'), 'default.png', 1, 1, 110, DATE_SUB(CURDATE(), INTERVAL LEAST(MONTH(CURDATE()) - 1, 1) MONTH) - INTERVAL 4 DAY + INTERVAL 11 HOUR),
('Iván Domínguez', YEAR(CURDATE()) - 17, 'Masculino', 'México', 'Guadalajara', 'ivan.dominguez@gmail.com', 'ivand', MD5('1234'), 'default.png', 1, 1, 160, DATE_SUB(CURDATE(), INTERVAL LEAST(MONTH(CURDATE()) - 1, 3) MONTH) - INTERVAL 8 DAY + INTERVAL 15 HOUR),
('Lucas Correa', YEAR(CURDATE()) - 16, 'Masculino', 'Uruguay', 'Montevideo', 'lucas.correa@gmail.com', 'lucasc', MD5('1234'), 'default.png', 1, 1, 195, DATE_SUB(CURDATE(), INTERVAL LEAST(MONTH(CURDATE()) - 1, 6) MONTH) - INTERVAL 12 DAY + INTERVAL 10 HOUR),
('Gonzalo Godoy', YEAR(CURDATE()) - 14, 'Masculino', 'Chile', 'Rancagua', 'gonzalo.godoy@gmail.com', 'gonzalog', MD5('1234'), 'default.png', 1, 1, 85, DATE_SUB(CURDATE(), INTERVAL LEAST(MONTH(CURDATE()) - 1, 8) MONTH) - INTERVAL 15 DAY + INTERVAL 16 HOUR),
('Carolina Cabrera', YEAR(CURDATE()) - 24, 'Femenino', 'Argentina', 'Buenos Aires', 'carolina.cabrera@gmail.com', 'carolinac', MD5('1234'), 'default.png', 1, 1, 280, DATE_SUB(CURDATE(), INTERVAL LEAST(MONTH(CURDATE()) - 1, 1) MONTH) - INTERVAL 10 DAY + INTERVAL 14 HOUR),
('Julieta Carrizo', YEAR(CURDATE()) - 22, 'Femenino', 'Argentina', 'Córdoba', 'julieta.carrizo@gmail.com', 'julietac', MD5('1234'), 'default.png', 1, 1, 230, DATE_SUB(CURDATE(), INTERVAL LEAST(MONTH(CURDATE()) - 1, 4) MONTH) - INTERVAL 6 DAY + INTERVAL 17 HOUR),
('Agustina Paz', YEAR(CURDATE()) - 25, 'Femenino', 'Argentina', 'Mendoza', 'agustina.paz@gmail.com', 'agustinap', MD5('1234'), 'default.png', 1, 1, 310, DATE_SUB(CURDATE(), INTERVAL LEAST(MONTH(CURDATE()) - 1, 6) MONTH) - INTERVAL 18 DAY + INTERVAL 13 HOUR),
('Valeria Arismendi', YEAR(CURDATE()) - 20, 'Femenino', 'Colombia', 'Bucaramanga', 'valeria.arismendi@gmail.com', 'valeriaa', MD5('1234'), 'default.png', 1, 1, 245, DATE_SUB(CURDATE(), INTERVAL LEAST(MONTH(CURDATE()) - 1, 9) MONTH) - INTERVAL 9 DAY + INTERVAL 18 HOUR),
('Marco Rossi', YEAR(CURDATE()) - 31, 'Masculino', 'Italia', 'Roma', 'marco.rossi@gmail.com', 'marcor', MD5('1234'), 'default.png', 1, 1, 340, DATE_SUB(CURDATE(), INTERVAL LEAST(MONTH(CURDATE()) - 1, 2) MONTH) - INTERVAL 12 DAY + INTERVAL 16 HOUR),
('Casey Santos', YEAR(CURDATE()) - 28, 'Prefiero no cargarlo', 'Estados Unidos', 'Los Ángeles', 'casey.santos@gmail.com', 'caseys', MD5('1234'), 'default.png', 1, 1, 175, DATE_SUB(CURDATE(), INTERVAL LEAST(MONTH(CURDATE()) - 1, 4) MONTH) - INTERVAL 14 DAY + INTERVAL 12 HOUR),
('Haruto Takahashi', YEAR(CURDATE()) - 33, 'Masculino', 'Japón', 'Kioto', 'haruto.takahashi@gmail.com', 'harutot', MD5('1234'), 'default.png', 1, 1, 410, DATE_SUB(CURDATE(), INTERVAL LEAST(MONTH(CURDATE()) - 1, 7) MONTH) - INTERVAL 5 DAY + INTERVAL 19 HOUR),
('Emilio Ceballos', YEAR(CURDATE()) - 27, 'Masculino', 'Argentina', 'La Plata', 'emilio.ceballos@gmail.com', 'emilioc', MD5('1234'), 'default.png', 1, 1, 220, DATE_SUB(CURDATE(), INTERVAL LEAST(MONTH(CURDATE()) - 1, 9) MONTH) - INTERVAL 20 DAY + INTERVAL 11 HOUR),
('Robin Morales', YEAR(CURDATE()) - 32, 'Prefiero no cargarlo', 'España', 'Granada', 'robin.morales@gmail.com', 'robinm', MD5('1234'), 'default.png', 1, 1, 190, DATE_SUB(CURDATE(), INTERVAL LEAST(MONTH(CURDATE()) - 1, 10) MONTH) - INTERVAL 3 DAY + INTERVAL 15 HOUR),
('Fernanda Lagos', YEAR(CURDATE()) - 44, 'Femenino', 'Chile', 'Santiago', 'fernanda.lagos@gmail.com', 'fernandal', MD5('1234'), 'default.png', 1, 1, 290, DATE_SUB(CURDATE(), INTERVAL LEAST(MONTH(CURDATE()) - 1, 2) MONTH) - INTERVAL 19 DAY + INTERVAL 13 HOUR),
('Pablo Espinosa', YEAR(CURDATE()) - 36, 'Masculino', 'Colombia', 'Bogotá', 'pablo.espinosa@gmail.com', 'pabloe', MD5('1234'), 'default.png', 1, 1, 330, DATE_SUB(CURDATE(), INTERVAL LEAST(MONTH(CURDATE()) - 1, 5) MONTH) - INTERVAL 7 DAY + INTERVAL 17 HOUR),
('Mario Fonseca', YEAR(CURDATE()) - 48, 'Masculino', 'México', 'Monterrey', 'mario.fonseca@gmail.com', 'mariof', MD5('1234'), 'default.png', 1, 1, 270, DATE_SUB(CURDATE(), INTERVAL LEAST(MONTH(CURDATE()) - 1, 7) MONTH) - INTERVAL 16 DAY + INTERVAL 14 HOUR),
('Gastón Soria', YEAR(CURDATE()) - 43, 'Masculino', 'Argentina', 'Bahía Blanca', 'gaston.soria@gmail.com', 'gastons', MD5('1234'), 'default.png', 1, 1, 215, DATE_SUB(CURDATE(), INTERVAL LEAST(MONTH(CURDATE()) - 1, 10) MONTH) - INTERVAL 14 DAY + INTERVAL 12 HOUR),
('Renato Silva', YEAR(CURDATE()) - 59, 'Masculino', 'Brasil', 'Porto Alegre', 'renato.silva@gmail.com', 'renatos', MD5('1234'), 'default.png', 1, 1, 180, DATE_SUB(CURDATE(), INTERVAL LEAST(MONTH(CURDATE()) - 1, 3) MONTH) - INTERVAL 2 DAY + INTERVAL 18 HOUR),
('Teresa Valdés', YEAR(CURDATE()) - 55, 'Femenino', 'España', 'Valencia', 'teresa.valdes@gmail.com', 'teresav', MD5('1234'), 'default.png', 1, 1, 195, DATE_SUB(CURDATE(), INTERVAL LEAST(MONTH(CURDATE()) - 1, 5) MONTH) - INTERVAL 21 DAY + INTERVAL 10 HOUR),
('Adriana Morales', YEAR(CURDATE()) - 62, 'Femenino', 'Perú', 'Lima', 'adriana.morales@gmail.com', 'adrianam', MD5('1234'), 'default.png', 1, 1, 140, DATE_SUB(CURDATE(), INTERVAL LEAST(MONTH(CURDATE()) - 1, 8) MONTH) - INTERVAL 11 DAY + INTERVAL 15 HOUR),
('Rosa Quintana', YEAR(CURDATE()) - 52, 'Femenino', 'México', 'Cancún', 'rosa.quintana@gmail.com', 'rosaq', MD5('1234'), 'default.png', 1, 1, 250, DATE_SUB(CURDATE(), INTERVAL LEAST(MONTH(CURDATE()) - 1, 10) MONTH) - INTERVAL 8 DAY + INTERVAL 16 HOUR),
('Manuela Lira', YEAR(CURDATE()) - 66, 'Femenino', 'Chile', 'Iquique', 'manuela.lira@gmail.com', 'manuelal', MD5('1234'), 'default.png', 1, 1, 160, DATE_SUB(CURDATE(), INTERVAL LEAST(MONTH(CURDATE()) - 1, 10) MONTH) - INTERVAL 22 DAY + INTERVAL 17 HOUR)
ON DUPLICATE KEY UPDATE esta_activo = 1;

-- 5. Registrados en AÑOS ANTERIORES (2025, 2024, 2023, 2022)
INSERT INTO usuario (
    nombre_completo, anio_nacimiento, sexo, pais, ciudad, email, username,
    password, foto_perfil, esta_activo, id_rol, puntaje_acumulado, created_at
)
VALUES
('Damián Peralta', YEAR(CURDATE()) - 17, 'Masculino', 'Argentina', 'Buenos Aires', 'damian.peralta@gmail.com', 'damianp', MD5('1234'), 'default.png', 1, 1, 380, DATE_SUB(CURDATE(), INTERVAL 1 YEAR) - INTERVAL 2 MONTH + INTERVAL 11 HOUR),
('Marina Fuentes', YEAR(CURDATE()) - 23, 'Femenino', 'España', 'Madrid', 'marina.fuentes@gmail.com', 'marinaf', MD5('1234'), 'default.png', 1, 1, 450, DATE_SUB(CURDATE(), INTERVAL 1 YEAR) - INTERVAL 4 MONTH + INTERVAL 15 HOUR),
('Alejandro Garza', YEAR(CURDATE()) - 30, 'Masculino', 'México', 'Ciudad de México', 'alejandro.garza@gmail.com', 'alejandrog', MD5('1234'), 'default.png', 1, 1, 520, DATE_SUB(CURDATE(), INTERVAL 1 YEAR) - INTERVAL 6 MONTH + INTERVAL 18 HOUR),
('Brenda Cardona', YEAR(CURDATE()) - 42, 'Femenino', 'Colombia', 'Medellín', 'brenda.cardona@gmail.com', 'brendac', MD5('1234'), 'default.png', 1, 1, 340, DATE_SUB(CURDATE(), INTERVAL 1 YEAR) - INTERVAL 8 MONTH + INTERVAL 9 HOUR),
('Jorge Almonte', YEAR(CURDATE()) - 58, 'Masculino', 'Chile', 'Santiago', 'jorge.almonte@gmail.com', 'jorgea', MD5('1234'), 'default.png', 1, 1, 210, DATE_SUB(CURDATE(), INTERVAL 1 YEAR) - INTERVAL 10 MONTH + INTERVAL 14 HOUR),
('Matías Montenegro', YEAR(CURDATE()) - 16, 'Masculino', 'Argentina', 'Rosario', 'matias.montenegro@gmail.com', 'matiasm', MD5('1234'), 'default.png', 1, 1, 410, DATE_SUB(CURDATE(), INTERVAL 2 YEAR) - INTERVAL 1 MONTH + INTERVAL 10 HOUR),
('Claudia Cisneros', YEAR(CURDATE()) - 25, 'Femenino', 'Perú', 'Lima', 'claudia.cisneros@gmail.com', 'claudiac', MD5('1234'), 'default.png', 1, 1, 490, DATE_SUB(CURDATE(), INTERVAL 2 YEAR) - INTERVAL 3 MONTH + INTERVAL 16 HOUR),
('Avery Brooks', YEAR(CURDATE()) - 34, 'Prefiero no cargarlo', 'Estados Unidos', 'Nueva York', 'avery.brooks@gmail.com', 'averyb', MD5('1234'), 'default.png', 1, 1, 305, DATE_SUB(CURDATE(), INTERVAL 2 YEAR) - INTERVAL 5 MONTH + INTERVAL 12 HOUR),
('Gustavo Aranda', YEAR(CURDATE()) - 47, 'Masculino', 'España', 'Barcelona', 'gustavo.aranda@gmail.com', 'gustavoa', MD5('1234'), 'default.png', 1, 1, 560, DATE_SUB(CURDATE(), INTERVAL 2 YEAR) - INTERVAL 7 MONTH + INTERVAL 17 HOUR),
('Silvia Toledo', YEAR(CURDATE()) - 61, 'Femenino', 'Uruguay', 'Montevideo', 'silvia.toledo@gmail.com', 'silviat', MD5('1234'), 'default.png', 1, 1, 290, DATE_SUB(CURDATE(), INTERVAL 2 YEAR) - INTERVAL 9 MONTH + INTERVAL 13 HOUR),
('Sebastián Rivas', YEAR(CURDATE()) - 15, 'Masculino', 'México', 'Guadalajara', 'sebastian.rivas@gmail.com', 'sebastianr', MD5('1234'), 'default.png', 1, 1, 370, DATE_SUB(CURDATE(), INTERVAL 3 YEAR) - INTERVAL 2 MONTH + INTERVAL 14 HOUR),
('Romina Sosa', YEAR(CURDATE()) - 22, 'Femenino', 'Argentina', 'Córdoba', 'romina.sosa@gmail.com', 'rominas', MD5('1234'), 'default.png', 1, 1, 620, DATE_SUB(CURDATE(), INTERVAL 3 YEAR) - INTERVAL 4 MONTH + INTERVAL 11 HOUR),
('Thiago Santos', YEAR(CURDATE()) - 29, 'Masculino', 'Brasil', 'Curitiba', 'thiago.santos@gmail.com', 'thiagos', MD5('1234'), 'default.png', 1, 1, 480, DATE_SUB(CURDATE(), INTERVAL 3 YEAR) - INTERVAL 6 MONTH + INTERVAL 15 HOUR),
('Ángela Roldán', YEAR(CURDATE()) - 39, 'Femenino', 'Colombia', 'Cali', 'angela.roldan@gmail.com', 'angelar', MD5('1234'), 'default.png', 1, 1, 510, DATE_SUB(CURDATE(), INTERVAL 3 YEAR) - INTERVAL 8 MONTH + INTERVAL 19 HOUR),
('Vicente Palacios', YEAR(CURDATE()) - 54, 'Masculino', 'Chile', 'Valparaíso', 'vicente.palacios@gmail.com', 'vicentep', MD5('1234'), 'default.png', 1, 1, 350, DATE_SUB(CURDATE(), INTERVAL 3 YEAR) - INTERVAL 10 MONTH + INTERVAL 10 HOUR),
('Nicolás Ojeda', YEAR(CURDATE()) - 17, 'Masculino', 'Argentina', 'San Luis', 'nicolas.ojeda@gmail.com', 'nicolaso', MD5('1234'), 'default.png', 1, 1, 430, DATE_SUB(CURDATE(), INTERVAL 4 YEAR) - INTERVAL 2 MONTH + INTERVAL 16 HOUR),
('Sara Montero', YEAR(CURDATE()) - 24, 'Femenino', 'España', 'Salamanca', 'sara.montero@gmail.com', 'saram', MD5('1234'), 'default.png', 1, 1, 680, DATE_SUB(CURDATE(), INTERVAL 4 YEAR) - INTERVAL 4 MONTH + INTERVAL 12 HOUR),
('Julio Barreto', YEAR(CURDATE()) - 33, 'Masculino', 'México', 'Hermosillo', 'julio.barreto@gmail.com', 'juliob', MD5('1234'), 'default.png', 1, 1, 540, DATE_SUB(CURDATE(), INTERVAL 4 YEAR) - INTERVAL 6 MONTH + INTERVAL 14 HOUR),
('Marta Salgado', YEAR(CURDATE()) - 49, 'Femenino', 'Argentina', 'Santa Fe', 'marta.salgado@gmail.com', 'martas', MD5('1234'), 'default.png', 1, 1, 460, DATE_SUB(CURDATE(), INTERVAL 4 YEAR) - INTERVAL 8 MONTH + INTERVAL 17 HOUR),
('Pierre Dubois', YEAR(CURDATE()) - 65, 'Masculino', 'Francia', 'París', 'pierre.dubois@gmail.com', 'pierred', MD5('1234'), 'default.png', 1, 1, 390, DATE_SUB(CURDATE(), INTERVAL 4 YEAR) - INTERVAL 10 MONTH + INTERVAL 11 HOUR)
ON DUPLICATE KEY UPDATE esta_activo = 1;


-- =========================================================
-- TABLA ANIME
-- =========================================================

CREATE TABLE anime (
    id INT AUTO_INCREMENT PRIMARY KEY,

    nombre VARCHAR(100)
        NOT NULL UNIQUE,

    imagen VARCHAR(500)
        DEFAULT NULL,

    esta_activo TINYINT(1)
        NOT NULL DEFAULT 1
);


INSERT INTO anime (nombre)
VALUES
    ('One Piece'),
    ('Naruto'),
    ('Dragon Ball'),
    ('Bleach'),
    ('Jujutsu Kaisen'),
    ('Demon Slayer'),
    ('Death Note'),
    ('Pokémon'),
    ('Fullmetal Alchemist'),
    ('Attack on Titan'),
    ('Hunter x Hunter');


-- =========================================================
-- TABLA CATEGORIA
-- =========================================================

CREATE TABLE categoria (
    id INT AUTO_INCREMENT PRIMARY KEY,

    nombre VARCHAR(100)
        NOT NULL UNIQUE,

    descripcion VARCHAR(255)
        DEFAULT NULL,

    esta_activa TINYINT(1)
        NOT NULL DEFAULT 1
);


INSERT INTO categoria (
    nombre,
    descripcion
)
VALUES
(
    'Normal',
    'Pregunta tradicional de conocimiento'
),
(
    'Silueta',
    'Identificar un personaje mediante una silueta'
),
(
    'Voz',
    'Identificar un personaje mediante un audio'
),
(
    'Imagen',
    'Responder una pregunta utilizando una imagen'
),
(
    'Recompensa',
    'Identificar información mediante un cartel de recompensa'
);


-- =========================================================
-- TABLA PREGUNTA
-- =========================================================

CREATE TABLE pregunta (
    id INT AUTO_INCREMENT PRIMARY KEY,

    enunciado VARCHAR(500)
        NOT NULL,

    respuesta_a VARCHAR(255)
        NOT NULL,

    respuesta_b VARCHAR(255)
        NOT NULL,

    respuesta_c VARCHAR(255)
        NOT NULL,

    respuesta_d VARCHAR(255)
        NOT NULL,

    respuesta_correcta CHAR(1)
        NOT NULL,

    anime_id INT
        NOT NULL,

    categoria_id INT
        NOT NULL,

    tipo_pregunta ENUM(
        'texto',
        'imagen',
        'audio'
    ) NOT NULL DEFAULT 'texto',

    recurso VARCHAR(500)
        DEFAULT NULL,

    dificultad ENUM(
        'facil',
        'media',
        'dificil'
    ) NOT NULL ,

    esta_activa TINYINT(1)
        NOT NULL DEFAULT 1,

    estado_revision ENUM(
        'Pendiente',
        'Aprobada',
        'Rechazada'
    ) NOT NULL DEFAULT 'Aprobada',

    created_at TIMESTAMP
        DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_pregunta_anime
        FOREIGN KEY (anime_id)
        REFERENCES anime(id),

    CONSTRAINT fk_pregunta_categoria
        FOREIGN KEY (categoria_id)
        REFERENCES categoria(id),

    CONSTRAINT chk_respuesta_correcta
        CHECK (
            respuesta_correcta IN (
                'A',
                'B',
                'C',
                'D'
            )
        )
);


-- =========================================================
-- TABLA PARTIDA
-- =========================================================

CREATE TABLE partida (
    id INT AUTO_INCREMENT PRIMARY KEY,

    id_usuario INT
        NOT NULL,

    puntaje INT
        NOT NULL DEFAULT 0,

    resultado ENUM(
        'En curso',
        'Ganada',
        'Perdida'
    ) NOT NULL DEFAULT 'En curso',

    created_at TIMESTAMP
        DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_partida_usuario
        FOREIGN KEY (id_usuario)
        REFERENCES usuario(id)
);


-- =========================================================
-- TABLA USUARIO_PREGUNTA
-- =========================================================

CREATE TABLE usuario_pregunta (
    id INT AUTO_INCREMENT PRIMARY KEY,

    usuario_id INT
        NOT NULL,

    pregunta_id INT
        NOT NULL,

    respondida_correctamente TINYINT(1)
        DEFAULT NULL,

    fecha_respuesta TIMESTAMP
        DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT uq_usuario_pregunta
        UNIQUE (
            usuario_id,
            pregunta_id
        ),

    CONSTRAINT fk_usuario_pregunta_usuario
        FOREIGN KEY (usuario_id)
        REFERENCES usuario(id),

    CONSTRAINT fk_usuario_pregunta_pregunta
        FOREIGN KEY (pregunta_id)
        REFERENCES pregunta(id)
);

-- =========================================================
-- Introducir las imagenes
-- =========================================================

UPDATE anime SET imagen = 'OnePiece.png' WHERE id = 1;
UPDATE anime SET imagen = 'Naruto.png' WHERE id = 2;
UPDATE anime SET imagen = 'DragonBallZ.png' WHERE id = 3;
UPDATE anime SET imagen = 'Bleach.png' WHERE id = 4;
UPDATE anime SET imagen = 'JujutsuKaisen.png' WHERE id = 5;
UPDATE anime SET imagen = 'KimetsuNoYaiba.png' WHERE id = 6;
UPDATE anime SET imagen = 'DeathNote.png' WHERE id = 7;
UPDATE anime SET imagen = 'Pokemon.png' WHERE id = 8;
UPDATE anime SET imagen = 'FullMetalAlchemist.png' WHERE id = 9;
UPDATE anime SET imagen = 'ShingekiNoKyojin.png' WHERE id = 10;
UPDATE anime SET imagen = 'HunterXHunter.png' WHERE id = 11;
UPDATE anime SET imagen = 'Frieren.png' WHERE id = 12;

UPDATE `preguntados2`.`anime` SET `esta_activo` = '0' WHERE (`id` = '4');
UPDATE `preguntados2`.`anime` SET `esta_activo` = '0' WHERE (`id` = '5');
UPDATE `preguntados2`.`anime` SET `esta_activo` = '0' WHERE (`id` = '6');
UPDATE `preguntados2`.`anime` SET `esta_activo` = '0' WHERE (`id` = '7');
UPDATE `preguntados2`.`anime` SET `esta_activo` = '0' WHERE (`id` = '9');
UPDATE `preguntados2`.`anime` SET `esta_activo` = '0' WHERE (`id` = '10');
UPDATE `preguntados2`.`anime` SET `esta_activo` = '0' WHERE (`id` = '11');
UPDATE `preguntados2`.`anime` SET `esta_activo` = '0' WHERE (`id` = '12');


-- =========================================================
-- TABLA REPORTE_PREGUNTA
-- =========================================================

CREATE TABLE reporte_pregunta (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    pregunta_id INT NOT NULL,
    motivo VARCHAR(100) NOT NULL,
    descripcion TEXT NOT NULL,
    estado ENUM('Pendiente', 'Revisado', 'Descartado') NOT NULL DEFAULT 'Pendiente',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_reporte_usuario FOREIGN KEY (usuario_id) REFERENCES usuario(id),
    CONSTRAINT fk_reporte_pregunta FOREIGN KEY (pregunta_id) REFERENCES pregunta(id)
);

-- =========================================================
-- TABLA HISTORIAL_RESPUESTA
-- =========================================================


CREATE TABLE historial_respuesta (
                                     id INT AUTO_INCREMENT PRIMARY KEY,
                                     usuario_id INT NOT NULL,
                                     pregunta_id INT NOT NULL,
                                     fue_correcta TINYINT(1) NOT NULL,
                                     fecha_respuesta TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

                                     FOREIGN KEY (usuario_id) REFERENCES usuario(id),
                                     FOREIGN KEY (pregunta_id) REFERENCES pregunta(id)
);


ALTER TABLE pregunta
    MODIFY COLUMN estado_revision
    ENUM(
    'Pendiente',
    'Aprobada',
    'Rechazada',
    'Baja por reportes'
    )
    NOT NULL DEFAULT 'Aprobada';


-- =========================================================
-- PARTIDAS GENERADAS PARA ESTADÍSTICAS DEL PANEL ADMIN
-- =========================================================

-- Primera partida por cada jugador, fechada según su fecha de registro
INSERT INTO partida (id_usuario, puntaje, resultado, created_at)
SELECT 
    u.id,
    ROUND(10 + (RAND() * 80)),
    CASE WHEN (u.id % 3 = 0) THEN 'Perdida' ELSE 'Ganada' END,
    u.created_at + INTERVAL 20 MINUTE
FROM usuario u
WHERE u.id_rol = 1
  AND u.username NOT IN ('facu', 'facu2', 'facu3', 'facu4', 'facu5', 'facu6');

-- Segunda partida para la mitad de los usuarios
INSERT INTO partida (id_usuario, puntaje, resultado, created_at)
SELECT 
    u.id,
    ROUND(20 + (RAND() * 90)),
    CASE WHEN (u.id % 2 = 0) THEN 'Ganada' ELSE 'Perdida' END,
    u.created_at + INTERVAL 1 HOUR + INTERVAL 15 MINUTE
FROM usuario u
WHERE u.id_rol = 1
  AND (u.id % 2 = 0)
  AND u.username NOT IN ('facu', 'facu2', 'facu3', 'facu4', 'facu5', 'facu6');


