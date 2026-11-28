-- ==============================================================================
-- CARGA DE DATOS PARA ESTADÍSTICAS DEL PANEL DE ADMINISTRADOR
-- Base de datos: preguntados2
-- 
-- Distribución demográfica cubierta:
--   - Franjas etarias: Menores de 18, 18 a 25, 26 a 35, 36 a 50, Mayores de 50
--   - Sexos: Masculino, Femenino, Prefiero no cargarlo
--   - Países: Argentina, España, México, Colombia, Chile, Uruguay, Perú, Brasil, etc.
--   - Períodos de registro (created_at):
--       * Hoy (período: Día, Semana, Mes, Año)
--       * Esta semana (período: Semana, Mes, Año)
--       * Este mes (período: Mes, Año)
--       * Este año (período: Año)
--       * Años anteriores: 2025, 2024, 2023, 2022 (histórico general multi-anual)
-- ==============================================================================

USE preguntados2;

-- ==============================================================================
-- 1. USUARIOS REGISTRADOS HOY (Aparecen en: Día, Semana, Mes y Año)
-- ==============================================================================

INSERT INTO usuario (
    nombre_completo, anio_nacimiento, sexo, pais, ciudad, email, username,
    password, foto_perfil, esta_activo, id_rol, puntaje_acumulado, created_at
)
VALUES
-- Menores de 18
('Lucas Mendoza', YEAR(CURDATE()) - 16, 'Masculino', 'Argentina', 'Buenos Aires', 'lucas.mendoza@gmail.com', 'lucasm', MD5('1234'), 'default.png', 1, 1, 140, CURDATE() + INTERVAL 2 HOUR + INTERVAL 15 MINUTE),
('Camila Ríos', YEAR(CURDATE()) - 15, 'Femenino', 'Chile', 'Santiago', 'camila.rios@gmail.com', 'camilar', MD5('1234'), 'default.png', 1, 1, 90, CURDATE() + INTERVAL 14 HOUR + INTERVAL 40 MINUTE),
('Joaquín Castillo', YEAR(CURDATE()) - 17, 'Masculino', 'México', 'Guadalajara', 'joaquin.castillo@gmail.com', 'joaquinc', MD5('1234'), 'default.png', 1, 1, 210, CURDATE() + INTERVAL 21 HOUR + INTERVAL 10 MINUTE),

-- 18 a 25
('Sofía Valenzuela', YEAR(CURDATE()) - 22, 'Femenino', 'España', 'Madrid', 'sofia.valenzuela@gmail.com', 'sofiav', MD5('1234'), 'default.png', 1, 1, 180, CURDATE() + INTERVAL 8 HOUR + INTERVAL 30 MINUTE),
('Alex Ortiz', YEAR(CURDATE()) - 24, 'Prefiero no cargarlo', 'Uruguay', 'Montevideo', 'alex.ortiz@gmail.com', 'alexortiz', MD5('1234'), 'default.png', 1, 1, 120, CURDATE() + INTERVAL 16 HOUR + INTERVAL 05 MINUTE),
('Lucía Benítez', YEAR(CURDATE()) - 20, 'Femenino', 'Argentina', 'Mendoza', 'lucia.benitez@gmail.com', 'luciab', MD5('1234'), 'default.png', 1, 1, 310, CURDATE() + INTERVAL 22 HOUR + INTERVAL 00 MINUTE),

-- 26 a 35
('Mateo Fernández', YEAR(CURDATE()) - 30, 'Masculino', 'México', 'Ciudad de México', 'mateo.fernandez@gmail.com', 'mateof', MD5('1234'), 'default.png', 1, 1, 250, CURDATE() + INTERVAL 9 HOUR + INTERVAL 45 MINUTE),
('Mariana Gómez', YEAR(CURDATE()) - 33, 'Femenino', 'Argentina', 'Rosario', 'mariana.gomez@gmail.com', 'marianag', MD5('1234'), 'default.png', 1, 1, 160, CURDATE() + INTERVAL 17 HOUR + INTERVAL 50 MINUTE),

-- 36 a 50
('Valentina Morales', YEAR(CURDATE()) - 42, 'Femenino', 'Colombia', 'Bogotá', 'valentina.morales@gmail.com', 'valem', MD5('1234'), 'default.png', 1, 1, 220, CURDATE() + INTERVAL 11 HOUR + INTERVAL 20 MINUTE),
('Diego Paredes', YEAR(CURDATE()) - 48, 'Masculino', 'Perú', 'Lima', 'diego.paredes@gmail.com', 'diegop', MD5('1234'), 'default.png', 1, 1, 190, CURDATE() + INTERVAL 19 HOUR + INTERVAL 15 MINUTE),

-- Mayores de 50
('Roberto Navarro', YEAR(CURDATE()) - 58, 'Masculino', 'Argentina', 'Córdoba', 'roberto.navarro@gmail.com', 'roberton', MD5('1234'), 'default.png', 1, 1, 80, CURDATE() + INTERVAL 13 HOUR + INTERVAL 10 MINUTE),
('Carmen Herrera', YEAR(CURDATE()) - 63, 'Femenino', 'España', 'Barcelona', 'carmen.herrera@gmail.com', 'carmenh', MD5('1234'), 'default.png', 1, 1, 110, CURDATE() + INTERVAL 20 HOUR + INTERVAL 30 MINUTE)
ON DUPLICATE KEY UPDATE esta_activo = 1;


-- ==============================================================================
-- 2. USUARIOS REGISTRADOS ESTA SEMANA (Días previos) (Aparecen en: Semana, Mes y Año)
-- ==============================================================================

INSERT INTO usuario (
    nombre_completo, anio_nacimiento, sexo, pais, ciudad, email, username,
    password, foto_perfil, esta_activo, id_rol, puntaje_acumulado, created_at
)
VALUES
-- Menores de 18
('Martín Acosta', YEAR(CURDATE()) - 14, 'Masculino', 'Argentina', 'La Plata', 'martin.acosta@gmail.com', 'martina', MD5('1234'), 'default.png', 1, 1, 130, DATE_SUB(CURDATE(), INTERVAL LEAST(WEEKDAY(CURDATE()), 1) DAY) + INTERVAL 10 HOUR),
('Florencia Romero', YEAR(CURDATE()) - 17, 'Femenino', 'Argentina', 'Mar del Plata', 'florencia.romero@gmail.com', 'florr', MD5('1234'), 'default.png', 1, 1, 175, DATE_SUB(CURDATE(), INTERVAL LEAST(WEEKDAY(CURDATE()), 2) DAY) + INTERVAL 15 HOUR),
('Ignacio Figueroa', YEAR(CURDATE()) - 16, 'Masculino', 'Chile', 'Concepción', 'ignacio.figueroa@gmail.com', 'ignaciof', MD5('1234'), 'default.png', 1, 1, 95, DATE_SUB(CURDATE(), INTERVAL LEAST(WEEKDAY(CURDATE()), 4) DAY) + INTERVAL 10 HOUR),

-- 18 a 25
('Elena Silva', YEAR(CURDATE()) - 21, 'Femenino', 'España', 'Valencia', 'elena.silva@gmail.com', 'elenas', MD5('1234'), 'default.png', 1, 1, 240, DATE_SUB(CURDATE(), INTERVAL LEAST(WEEKDAY(CURDATE()), 1) DAY) + INTERVAL 14 HOUR),
('Sam Vega', YEAR(CURDATE()) - 25, 'Prefiero no cargarlo', 'Chile', 'Valparaíso', 'sam.vega@gmail.com', 'samvega', MD5('1234'), 'default.png', 1, 1, 215, DATE_SUB(CURDATE(), INTERVAL LEAST(WEEKDAY(CURDATE()), 2) DAY) + INTERVAL 9 HOUR),
('Kenji Sato', YEAR(CURDATE()) - 23, 'Masculino', 'Japón', 'Tokio', 'kenji.sato@gmail.com', 'kenjis', MD5('1234'), 'default.png', 1, 1, 320, DATE_SUB(CURDATE(), INTERVAL LEAST(WEEKDAY(CURDATE()), 3) DAY) + INTERVAL 13 HOUR),
('Morgan Lee', YEAR(CURDATE()) - 24, 'Prefiero no cargarlo', 'Estados Unidos', 'Miami', 'morgan.lee@gmail.com', 'morganl', MD5('1234'), 'default.png', 1, 1, 150, DATE_SUB(CURDATE(), INTERVAL LEAST(WEEKDAY(CURDATE()), 5) DAY) + INTERVAL 12 HOUR),

-- 26 a 35
('Gabriel Rojas', YEAR(CURDATE()) - 28, 'Masculino', 'Colombia', 'Medellín', 'gabriel.rojas@gmail.com', 'gabrielr', MD5('1234'), 'default.png', 1, 1, 280, DATE_SUB(CURDATE(), INTERVAL LEAST(WEEKDAY(CURDATE()), 1) DAY) + INTERVAL 17 HOUR),
('Nicolás Bravo', YEAR(CURDATE()) - 32, 'Masculino', 'Perú', 'Arequipa', 'nicolas.bravo@gmail.com', 'nicob', MD5('1234'), 'default.png', 1, 1, 190, DATE_SUB(CURDATE(), INTERVAL LEAST(WEEKDAY(CURDATE()), 2) DAY) + INTERVAL 18 HOUR),
('Victoria Gil', YEAR(CURDATE()) - 29, 'Femenino', 'Argentina', 'Salta', 'victoria.gil@gmail.com', 'victoriag', MD5('1234'), 'default.png', 1, 1, 260, DATE_SUB(CURDATE(), INTERVAL LEAST(WEEKDAY(CURDATE()), 4) DAY) + INTERVAL 14 HOUR),

-- 36 a 50
('Patricia Duarte', YEAR(CURDATE()) - 39, 'Femenino', 'México', 'Monterrey', 'patricia.duarte@gmail.com', 'patriciad', MD5('1234'), 'default.png', 1, 1, 310, DATE_SUB(CURDATE(), INTERVAL LEAST(WEEKDAY(CURDATE()), 1) DAY) + INTERVAL 21 HOUR),
('Daniela Cárdenas', YEAR(CURDATE()) - 45, 'Femenino', 'Colombia', 'Cali', 'daniela.cardenas@gmail.com', 'danielac', MD5('1234'), 'default.png', 1, 1, 140, DATE_SUB(CURDATE(), INTERVAL LEAST(WEEKDAY(CURDATE()), 3) DAY) + INTERVAL 11 HOUR),
('Rodrigo Salazar', YEAR(CURDATE()) - 37, 'Masculino', 'México', 'Puebla', 'rodrigo.salazar@gmail.com', 'rodrigos', MD5('1234'), 'default.png', 1, 1, 225, DATE_SUB(CURDATE(), INTERVAL LEAST(WEEKDAY(CURDATE()), 4) DAY) + INTERVAL 17 HOUR),

-- Mayores de 50
('Gonzalo Méndez', YEAR(CURDATE()) - 54, 'Masculino', 'Uruguay', 'Punta del Este', 'gonzalo.mendez@gmail.com', 'gonzalom', MD5('1234'), 'default.png', 1, 1, 105, DATE_SUB(CURDATE(), INTERVAL LEAST(WEEKDAY(CURDATE()), 2) DAY) + INTERVAL 12 HOUR),
('Beatriz Soto', YEAR(CURDATE()) - 61, 'Femenino', 'España', 'Sevilla', 'beatriz.soto@gmail.com', 'beatrizs', MD5('1234'), 'default.png', 1, 1, 160, DATE_SUB(CURDATE(), INTERVAL LEAST(WEEKDAY(CURDATE()), 3) DAY) + INTERVAL 16 HOUR),
('Esteban Ramos', YEAR(CURDATE()) - 51, 'Masculino', 'Brasil', 'São Paulo', 'esteban.ramos@gmail.com', 'estebanr', MD5('1234'), 'default.png', 1, 1, 195, DATE_SUB(CURDATE(), INTERVAL LEAST(WEEKDAY(CURDATE()), 5) DAY) + INTERVAL 15 HOUR)
ON DUPLICATE KEY UPDATE esta_activo = 1;


-- ==============================================================================
-- 3. USUARIOS REGISTRADOS ESTE MES (Semanas previas) (Aparecen en: Mes y Año)
-- ==============================================================================

INSERT INTO usuario (
    nombre_completo, anio_nacimiento, sexo, pais, ciudad, email, username,
    password, foto_perfil, esta_activo, id_rol, puntaje_acumulado, created_at
)
VALUES
-- Menores de 18
('Santiago Quiroga', YEAR(CURDATE()) - 15, 'Masculino', 'Argentina', 'San Juan', 'santiago.quiroga@gmail.com', 'santiagoq', MD5('1234'), 'default.png', 1, 1, 120, DATE_SUB(CURDATE(), INTERVAL LEAST(DAY(CURDATE()) - 1, 7) DAY) + INTERVAL 11 HOUR),
('Clara Villalba', YEAR(CURDATE()) - 17, 'Femenino', 'Argentina', 'Santa Fe', 'clara.villalba@gmail.com', 'clarav', MD5('1234'), 'default.png', 1, 1, 185, DATE_SUB(CURDATE(), INTERVAL LEAST(DAY(CURDATE()) - 1, 12) DAY) + INTERVAL 15 HOUR),
('Paula Vidal', YEAR(CURDATE()) - 16, 'Femenino', 'México', 'León', 'paula.vidal@gmail.com', 'paulav', MD5('1234'), 'default.png', 1, 1, 140, DATE_SUB(CURDATE(), INTERVAL LEAST(DAY(CURDATE()) - 1, 18) DAY) + INTERVAL 13 HOUR),

-- 18 a 25
('Natalia Pardo', YEAR(CURDATE()) - 22, 'Femenino', 'España', 'Bilbao', 'natalia.pardo@gmail.com', 'nataliap', MD5('1234'), 'default.png', 1, 1, 260, DATE_SUB(CURDATE(), INTERVAL LEAST(DAY(CURDATE()) - 1, 8) DAY) + INTERVAL 16 HOUR),
('Taylor Quinn', YEAR(CURDATE()) - 23, 'Prefiero no cargarlo', 'Estados Unidos', 'Nueva York', 'taylor.quinn@gmail.com', 'taylorq', MD5('1234'), 'default.png', 1, 1, 170, DATE_SUB(CURDATE(), INTERVAL LEAST(DAY(CURDATE()) - 1, 13) DAY) + INTERVAL 10 HOUR),
('Tomás Aguirre', YEAR(CURDATE()) - 25, 'Masculino', 'Argentina', 'Neuquén', 'tomas.aguirre@gmail.com', 'tomasa', MD5('1234'), 'default.png', 1, 1, 230, DATE_SUB(CURDATE(), INTERVAL LEAST(DAY(CURDATE()) - 1, 19) DAY) + INTERVAL 18 HOUR),
('Yuki Tanaka', YEAR(CURDATE()) - 19, 'Femenino', 'Japón', 'Osaka', 'yuki.tanaka@gmail.com', 'yukit', MD5('1234'), 'default.png', 1, 1, 350, DATE_SUB(CURDATE(), INTERVAL LEAST(DAY(CURDATE()) - 1, 22) DAY) + INTERVAL 14 HOUR),
('Jordan Cruz', YEAR(CURDATE()) - 20, 'Prefiero no cargarlo', 'México', 'Querétaro', 'jordan.cruz@gmail.com', 'jordanc', MD5('1234'), 'default.png', 1, 1, 115, DATE_SUB(CURDATE(), INTERVAL LEAST(DAY(CURDATE()) - 1, 26) DAY) + INTERVAL 17 HOUR),

-- 26 a 35
('Felipe Guzmán', YEAR(CURDATE()) - 34, 'Masculino', 'Colombia', 'Barranquilla', 'felipe.guzman@gmail.com', 'felipeg', MD5('1234'), 'default.png', 1, 1, 290, DATE_SUB(CURDATE(), INTERVAL LEAST(DAY(CURDATE()) - 1, 9) DAY) + INTERVAL 12 HOUR),
('Bruno Alarcón', YEAR(CURDATE()) - 30, 'Masculino', 'Perú', 'Cusco', 'bruno.alarcon@gmail.com', 'brunoa', MD5('1234'), 'default.png', 1, 1, 210, DATE_SUB(CURDATE(), INTERVAL LEAST(DAY(CURDATE()) - 1, 14) DAY) + INTERVAL 17 HOUR),
('Melisa Ocampo', YEAR(CURDATE()) - 27, 'Femenino', 'Colombia', 'Cartagena', 'melisa.ocampo@gmail.com', 'melisao', MD5('1234'), 'default.png', 1, 1, 275, DATE_SUB(CURDATE(), INTERVAL LEAST(DAY(CURDATE()) - 1, 20) DAY) + INTERVAL 11 HOUR),
('Federico Ponce', YEAR(CURDATE()) - 35, 'Masculino', 'Argentina', 'Tucumán', 'federico.ponce@gmail.com', 'federicop', MD5('1234'), 'default.png', 1, 1, 195, DATE_SUB(CURDATE(), INTERVAL LEAST(DAY(CURDATE()) - 1, 23) DAY) + INTERVAL 16 HOUR),

-- 36 a 50
('Lorena Ibáñez', YEAR(CURDATE()) - 41, 'Femenino', 'México', 'Tijuana', 'lorena.ibanez@gmail.com', 'lorenai', MD5('1234'), 'default.png', 1, 1, 320, DATE_SUB(CURDATE(), INTERVAL LEAST(DAY(CURDATE()) - 1, 10) DAY) + INTERVAL 14 HOUR),
('Andrea Miranda', YEAR(CURDATE()) - 38, 'Femenino', 'Uruguay', 'Maldonado', 'andrea.miranda@gmail.com', 'andream', MD5('1234'), 'default.png', 1, 1, 240, DATE_SUB(CURDATE(), INTERVAL LEAST(DAY(CURDATE()) - 1, 15) DAY) + INTERVAL 19 HOUR),
('Leonardo Rangel', YEAR(CURDATE()) - 46, 'Masculino', 'Brasil', 'Rio de Janeiro', 'leonardo.rangel@gmail.com', 'leonardor', MD5('1234'), 'default.png', 1, 1, 310, DATE_SUB(CURDATE(), INTERVAL LEAST(DAY(CURDATE()) - 1, 21) DAY) + INTERVAL 15 HOUR),
('Ariel Varela', YEAR(CURDATE()) - 40, 'Masculino', 'España', 'Zaragoza', 'ariel.varela@gmail.com', 'arielv', MD5('1234'), 'default.png', 1, 1, 220, DATE_SUB(CURDATE(), INTERVAL LEAST(DAY(CURDATE()) - 1, 25) DAY) + INTERVAL 10 HOUR),

-- Mayores de 50
('Hugo Delgado', YEAR(CURDATE()) - 57, 'Masculino', 'Chile', 'Antofagasta', 'hugo.delgado@gmail.com', 'hugod', MD5('1234'), 'default.png', 1, 1, 130, DATE_SUB(CURDATE(), INTERVAL LEAST(DAY(CURDATE()) - 1, 11) DAY) + INTERVAL 10 HOUR),
('Guillermo Serrano', YEAR(CURDATE()) - 64, 'Masculino', 'España', 'Málaga', 'guillermo.serrano@gmail.com', 'guillermos', MD5('1234'), 'default.png', 1, 1, 170, DATE_SUB(CURDATE(), INTERVAL LEAST(DAY(CURDATE()) - 1, 16) DAY) + INTERVAL 16 HOUR),
('Silvia Carrillo', YEAR(CURDATE()) - 53, 'Femenino', 'Chile', 'Temuco', 'silvia.carrillo@gmail.com', 'silviac', MD5('1234'), 'default.png', 1, 1, 155, DATE_SUB(CURDATE(), INTERVAL LEAST(DAY(CURDATE()) - 1, 24) DAY) + INTERVAL 12 HOUR),
('Gloria Bustamante', YEAR(CURDATE()) - 67, 'Femenino', 'Argentina', 'Corrientes', 'gloria.bustamante@gmail.com', 'gloriab', MD5('1234'), 'default.png', 1, 1, 140, DATE_SUB(CURDATE(), INTERVAL LEAST(DAY(CURDATE()) - 1, 27) DAY) + INTERVAL 18 HOUR)
ON DUPLICATE KEY UPDATE esta_activo = 1;


-- ==============================================================================
-- 4. USUARIOS REGISTRADOS ESTE AÑO (Meses anteriores) (Aparecen en: Año)
-- ==============================================================================

INSERT INTO usuario (
    nombre_completo, anio_nacimiento, sexo, pais, ciudad, email, username,
    password, foto_perfil, esta_activo, id_rol, puntaje_acumulado, created_at
)
VALUES
-- Menores de 18
('Javier Soler', YEAR(CURDATE()) - 15, 'Masculino', 'España', 'Madrid', 'javier.soler@gmail.com', 'javiers', MD5('1234'), 'default.png', 1, 1, 110, DATE_SUB(CURDATE(), INTERVAL LEAST(MONTH(CURDATE()) - 1, 1) MONTH) - INTERVAL 4 DAY + INTERVAL 11 HOUR),
('Iván Domínguez', YEAR(CURDATE()) - 17, 'Masculino', 'México', 'Guadalajara', 'ivan.dominguez@gmail.com', 'ivand', MD5('1234'), 'default.png', 1, 1, 160, DATE_SUB(CURDATE(), INTERVAL LEAST(MONTH(CURDATE()) - 1, 3) MONTH) - INTERVAL 8 DAY + INTERVAL 15 HOUR),
('Lucas Correa', YEAR(CURDATE()) - 16, 'Masculino', 'Uruguay', 'Montevideo', 'lucas.correa@gmail.com', 'lucasc', MD5('1234'), 'default.png', 1, 1, 195, DATE_SUB(CURDATE(), INTERVAL LEAST(MONTH(CURDATE()) - 1, 6) MONTH) - INTERVAL 12 DAY + INTERVAL 10 HOUR),
('Gonzalo Godoy', YEAR(CURDATE()) - 14, 'Masculino', 'Chile', 'Rancagua', 'gonzalo.godoy@gmail.com', 'gonzalog', MD5('1234'), 'default.png', 1, 1, 85, DATE_SUB(CURDATE(), INTERVAL LEAST(MONTH(CURDATE()) - 1, 8) MONTH) - INTERVAL 15 DAY + INTERVAL 16 HOUR),

-- 18 a 25
('Carolina Cabrera', YEAR(CURDATE()) - 24, 'Femenino', 'Argentina', 'Buenos Aires', 'carolina.cabrera@gmail.com', 'carolinac', MD5('1234'), 'default.png', 1, 1, 280, DATE_SUB(CURDATE(), INTERVAL LEAST(MONTH(CURDATE()) - 1, 1) MONTH) - INTERVAL 10 DAY + INTERVAL 14 HOUR),
('Julieta Carrizo', YEAR(CURDATE()) - 22, 'Femenino', 'Argentina', 'Córdoba', 'julieta.carrizo@gmail.com', 'julietac', MD5('1234'), 'default.png', 1, 1, 230, DATE_SUB(CURDATE(), INTERVAL LEAST(MONTH(CURDATE()) - 1, 4) MONTH) - INTERVAL 6 DAY + INTERVAL 17 HOUR),
('Agustina Paz', YEAR(CURDATE()) - 25, 'Femenino', 'Argentina', 'Mendoza', 'agustina.paz@gmail.com', 'agustinap', MD5('1234'), 'default.png', 1, 1, 310, DATE_SUB(CURDATE(), INTERVAL LEAST(MONTH(CURDATE()) - 1, 6) MONTH) - INTERVAL 18 DAY + INTERVAL 13 HOUR),
('Valeria Arismendi', YEAR(CURDATE()) - 20, 'Femenino', 'Colombia', 'Bucaramanga', 'valeria.arismendi@gmail.com', 'valeriaa', MD5('1234'), 'default.png', 1, 1, 245, DATE_SUB(CURDATE(), INTERVAL LEAST(MONTH(CURDATE()) - 1, 9) MONTH) - INTERVAL 9 DAY + INTERVAL 18 HOUR),

-- 26 a 35
('Marco Rossi', YEAR(CURDATE()) - 31, 'Masculino', 'Italia', 'Roma', 'marco.rossi@gmail.com', 'marcor', MD5('1234'), 'default.png', 1, 1, 340, DATE_SUB(CURDATE(), INTERVAL LEAST(MONTH(CURDATE()) - 1, 2) MONTH) - INTERVAL 12 DAY + INTERVAL 16 HOUR),
('Casey Santos', YEAR(CURDATE()) - 28, 'Prefiero no cargarlo', 'Estados Unidos', 'Los Ángeles', 'casey.santos@gmail.com', 'caseys', MD5('1234'), 'default.png', 1, 1, 175, DATE_SUB(CURDATE(), INTERVAL LEAST(MONTH(CURDATE()) - 1, 4) MONTH) - INTERVAL 14 DAY + INTERVAL 12 HOUR),
('Haruto Takahashi', YEAR(CURDATE()) - 33, 'Masculino', 'Japón', 'Kioto', 'haruto.takahashi@gmail.com', 'harutot', MD5('1234'), 'default.png', 1, 1, 410, DATE_SUB(CURDATE(), INTERVAL LEAST(MONTH(CURDATE()) - 1, 7) MONTH) - INTERVAL 5 DAY + INTERVAL 19 HOUR),
('Emilio Ceballos', YEAR(CURDATE()) - 27, 'Masculino', 'Argentina', 'La Plata', 'emilio.ceballos@gmail.com', 'emilioc', MD5('1234'), 'default.png', 1, 1, 220, DATE_SUB(CURDATE(), INTERVAL LEAST(MONTH(CURDATE()) - 1, 9) MONTH) - INTERVAL 20 DAY + INTERVAL 11 HOUR),
('Robin Morales', YEAR(CURDATE()) - 32, 'Prefiero no cargarlo', 'España', 'Granada', 'robin.morales@gmail.com', 'robinm', MD5('1234'), 'default.png', 1, 1, 190, DATE_SUB(CURDATE(), INTERVAL LEAST(MONTH(CURDATE()) - 1, 10) MONTH) - INTERVAL 3 DAY + INTERVAL 15 HOUR),

-- 36 a 50
('Fernanda Lagos', YEAR(CURDATE()) - 44, 'Femenino', 'Chile', 'Santiago', 'fernanda.lagos@gmail.com', 'fernandal', MD5('1234'), 'default.png', 1, 1, 290, DATE_SUB(CURDATE(), INTERVAL LEAST(MONTH(CURDATE()) - 1, 2) MONTH) - INTERVAL 19 DAY + INTERVAL 13 HOUR),
('Pablo Espinosa', YEAR(CURDATE()) - 36, 'Masculino', 'Colombia', 'Bogotá', 'pablo.espinosa@gmail.com', 'pabloe', MD5('1234'), 'default.png', 1, 1, 330, DATE_SUB(CURDATE(), INTERVAL LEAST(MONTH(CURDATE()) - 1, 5) MONTH) - INTERVAL 7 DAY + INTERVAL 17 HOUR),
('Mario Fonseca', YEAR(CURDATE()) - 48, 'Masculino', 'México', 'Monterrey', 'mario.fonseca@gmail.com', 'mariof', MD5('1234'), 'default.png', 1, 1, 270, DATE_SUB(CURDATE(), INTERVAL LEAST(MONTH(CURDATE()) - 1, 7) MONTH) - INTERVAL 16 DAY + INTERVAL 14 HOUR),
('Gastón Soria', YEAR(CURDATE()) - 43, 'Masculino', 'Argentina', 'Bahía Blanca', 'gaston.soria@gmail.com', 'gastons', MD5('1234'), 'default.png', 1, 1, 215, DATE_SUB(CURDATE(), INTERVAL LEAST(MONTH(CURDATE()) - 1, 10) MONTH) - INTERVAL 14 DAY + INTERVAL 12 HOUR),

-- Mayores de 50
('Renato Silva', YEAR(CURDATE()) - 59, 'Masculino', 'Brasil', 'Porto Alegre', 'renato.silva@gmail.com', 'renatos', MD5('1234'), 'default.png', 1, 1, 180, DATE_SUB(CURDATE(), INTERVAL LEAST(MONTH(CURDATE()) - 1, 3) MONTH) - INTERVAL 2 DAY + INTERVAL 18 HOUR),
('Teresa Valdés', YEAR(CURDATE()) - 55, 'Femenino', 'España', 'Valencia', 'teresa.valdes@gmail.com', 'teresav', MD5('1234'), 'default.png', 1, 1, 195, DATE_SUB(CURDATE(), INTERVAL LEAST(MONTH(CURDATE()) - 1, 5) MONTH) - INTERVAL 21 DAY + INTERVAL 10 HOUR),
('Adriana Morales', YEAR(CURDATE()) - 62, 'Femenino', 'Perú', 'Lima', 'adriana.morales@gmail.com', 'adrianam', MD5('1234'), 'default.png', 1, 1, 140, DATE_SUB(CURDATE(), INTERVAL LEAST(MONTH(CURDATE()) - 1, 8) MONTH) - INTERVAL 11 DAY + INTERVAL 15 HOUR),
('Rosa Quintana', YEAR(CURDATE()) - 52, 'Femenino', 'México', 'Cancún', 'rosa.quintana@gmail.com', 'rosaq', MD5('1234'), 'default.png', 1, 1, 250, DATE_SUB(CURDATE(), INTERVAL LEAST(MONTH(CURDATE()) - 1, 10) MONTH) - INTERVAL 8 DAY + INTERVAL 16 HOUR),
('Manuela Lira', YEAR(CURDATE()) - 66, 'Femenino', 'Chile', 'Iquique', 'manuela.lira@gmail.com', 'manuelal', MD5('1234'), 'default.png', 1, 1, 160, DATE_SUB(CURDATE(), INTERVAL LEAST(MONTH(CURDATE()) - 1, 10) MONTH) - INTERVAL 22 DAY + INTERVAL 17 HOUR)
ON DUPLICATE KEY UPDATE esta_activo = 1;


-- ==============================================================================
-- 5. USUARIOS REGISTRADOS EN AÑOS ANTERIORES (2025, 2024, 2023, 2022)
--    (Aportan al acumulado histórico general y métrica "Total Jugadores")
-- ==============================================================================

INSERT INTO usuario (
    nombre_completo, anio_nacimiento, sexo, pais, ciudad, email, username,
    password, foto_perfil, esta_activo, id_rol, puntaje_acumulado, created_at
)
VALUES
-- --- Año 2025 (Hace 1 año) ---
('Damián Peralta', YEAR(CURDATE()) - 17, 'Masculino', 'Argentina', 'Buenos Aires', 'damian.peralta@gmail.com', 'damianp', MD5('1234'), 'default.png', 1, 1, 380, DATE_SUB(CURDATE(), INTERVAL 1 YEAR) - INTERVAL 2 MONTH + INTERVAL 11 HOUR),
('Marina Fuentes', YEAR(CURDATE()) - 23, 'Femenino', 'España', 'Madrid', 'marina.fuentes@gmail.com', 'marinaf', MD5('1234'), 'default.png', 1, 1, 450, DATE_SUB(CURDATE(), INTERVAL 1 YEAR) - INTERVAL 4 MONTH + INTERVAL 15 HOUR),
('Alejandro Garza', YEAR(CURDATE()) - 30, 'Masculino', 'México', 'Ciudad de México', 'alejandro.garza@gmail.com', 'alejandrog', MD5('1234'), 'default.png', 1, 1, 520, DATE_SUB(CURDATE(), INTERVAL 1 YEAR) - INTERVAL 6 MONTH + INTERVAL 18 HOUR),
('Brenda Cardona', YEAR(CURDATE()) - 42, 'Femenino', 'Colombia', 'Medellín', 'brenda.cardona@gmail.com', 'brendac', MD5('1234'), 'default.png', 1, 1, 340, DATE_SUB(CURDATE(), INTERVAL 1 YEAR) - INTERVAL 8 MONTH + INTERVAL 9 HOUR),
('Jorge Almonte', YEAR(CURDATE()) - 58, 'Masculino', 'Chile', 'Santiago', 'jorge.almonte@gmail.com', 'jorgea', MD5('1234'), 'default.png', 1, 1, 210, DATE_SUB(CURDATE(), INTERVAL 1 YEAR) - INTERVAL 10 MONTH + INTERVAL 14 HOUR),

-- --- Año 2024 (Hace 2 años) ---
('Matías Montenegro', YEAR(CURDATE()) - 16, 'Masculino', 'Argentina', 'Rosario', 'matias.montenegro@gmail.com', 'matiasm', MD5('1234'), 'default.png', 1, 1, 410, DATE_SUB(CURDATE(), INTERVAL 2 YEAR) - INTERVAL 1 MONTH + INTERVAL 10 HOUR),
('Claudia Cisneros', YEAR(CURDATE()) - 25, 'Femenino', 'Perú', 'Lima', 'claudia.cisneros@gmail.com', 'claudiac', MD5('1234'), 'default.png', 1, 1, 490, DATE_SUB(CURDATE(), INTERVAL 2 YEAR) - INTERVAL 3 MONTH + INTERVAL 16 HOUR),
('Avery Brooks', YEAR(CURDATE()) - 34, 'Prefiero no cargarlo', 'Estados Unidos', 'Nueva York', 'avery.brooks@gmail.com', 'averyb', MD5('1234'), 'default.png', 1, 1, 305, DATE_SUB(CURDATE(), INTERVAL 2 YEAR) - INTERVAL 5 MONTH + INTERVAL 12 HOUR),
('Gustavo Aranda', YEAR(CURDATE()) - 47, 'Masculino', 'España', 'Barcelona', 'gustavo.aranda@gmail.com', 'gustavoa', MD5('1234'), 'default.png', 1, 1, 560, DATE_SUB(CURDATE(), INTERVAL 2 YEAR) - INTERVAL 7 MONTH + INTERVAL 17 HOUR),
('Silvia Toledo', YEAR(CURDATE()) - 61, 'Femenino', 'Uruguay', 'Montevideo', 'silvia.toledo@gmail.com', 'silviat', MD5('1234'), 'default.png', 1, 1, 290, DATE_SUB(CURDATE(), INTERVAL 2 YEAR) - INTERVAL 9 MONTH + INTERVAL 13 HOUR),

-- --- Año 2023 (Hace 3 años) ---
('Sebastián Rivas', YEAR(CURDATE()) - 15, 'Masculino', 'México', 'Guadalajara', 'sebastian.rivas@gmail.com', 'sebastianr', MD5('1234'), 'default.png', 1, 1, 370, DATE_SUB(CURDATE(), INTERVAL 3 YEAR) - INTERVAL 2 MONTH + INTERVAL 14 HOUR),
('Romina Sosa', YEAR(CURDATE()) - 22, 'Femenino', 'Argentina', 'Córdoba', 'romina.sosa@gmail.com', 'rominas', MD5('1234'), 'default.png', 1, 1, 620, DATE_SUB(CURDATE(), INTERVAL 3 YEAR) - INTERVAL 4 MONTH + INTERVAL 11 HOUR),
('Thiago Santos', YEAR(CURDATE()) - 29, 'Masculino', 'Brasil', 'Curitiba', 'thiago.santos@gmail.com', 'thiagos', MD5('1234'), 'default.png', 1, 1, 480, DATE_SUB(CURDATE(), INTERVAL 3 YEAR) - INTERVAL 6 MONTH + INTERVAL 15 HOUR),
('Ángela Roldán', YEAR(CURDATE()) - 39, 'Femenino', 'Colombia', 'Cali', 'angela.roldan@gmail.com', 'angelar', MD5('1234'), 'default.png', 1, 1, 510, DATE_SUB(CURDATE(), INTERVAL 3 YEAR) - INTERVAL 8 MONTH + INTERVAL 19 HOUR),
('Vicente Palacios', YEAR(CURDATE()) - 54, 'Masculino', 'Chile', 'Valparaíso', 'vicente.palacios@gmail.com', 'vicentep', MD5('1234'), 'default.png', 1, 1, 350, DATE_SUB(CURDATE(), INTERVAL 3 YEAR) - INTERVAL 10 MONTH + INTERVAL 10 HOUR),

-- --- Año 2022 (Hace 4 años) ---
('Nicolás Ojeda', YEAR(CURDATE()) - 17, 'Masculino', 'Argentina', 'San Luis', 'nicolas.ojeda@gmail.com', 'nicolaso', MD5('1234'), 'default.png', 1, 1, 430, DATE_SUB(CURDATE(), INTERVAL 4 YEAR) - INTERVAL 2 MONTH + INTERVAL 16 HOUR),
('Sara Montero', YEAR(CURDATE()) - 24, 'Femenino', 'España', 'Salamanca', 'sara.montero@gmail.com', 'saram', MD5('1234'), 'default.png', 1, 1, 680, DATE_SUB(CURDATE(), INTERVAL 4 YEAR) - INTERVAL 4 MONTH + INTERVAL 12 HOUR),
('Julio Barreto', YEAR(CURDATE()) - 33, 'Masculino', 'México', 'Hermosillo', 'julio.barreto@gmail.com', 'juliob', MD5('1234'), 'default.png', 1, 1, 540, DATE_SUB(CURDATE(), INTERVAL 4 YEAR) - INTERVAL 6 MONTH + INTERVAL 14 HOUR),
('Marta Salgado', YEAR(CURDATE()) - 49, 'Femenino', 'Argentina', 'Santa Fe', 'marta.salgado@gmail.com', 'martas', MD5('1234'), 'default.png', 1, 1, 460, DATE_SUB(CURDATE(), INTERVAL 4 YEAR) - INTERVAL 8 MONTH + INTERVAL 17 HOUR),
('Pierre Dubois', YEAR(CURDATE()) - 65, 'Masculino', 'Francia', 'París', 'pierre.dubois@gmail.com', 'pierred', MD5('1234'), 'default.png', 1, 1, 390, DATE_SUB(CURDATE(), INTERVAL 4 YEAR) - INTERVAL 10 MONTH + INTERVAL 11 HOUR)
ON DUPLICATE KEY UPDATE esta_activo = 1;


-- ==============================================================================
-- 6. PARTIDAS GENERADAS PARA ESTOS USUARIOS
--    (Para que la métrica "Partidas jugadas" varíe entre Día, Semana, Mes y Año)
-- ==============================================================================

-- 1 partida por cada usuario, fechada 20 minutos después de su registro
INSERT INTO partida (id_usuario, puntaje, resultado, created_at)
SELECT 
    u.id,
    ROUND(10 + (RAND() * 80)),
    CASE WHEN (u.id % 3 = 0) THEN 'Perdida' ELSE 'Ganada' END,
    u.created_at + INTERVAL 20 MINUTE
FROM usuario u
WHERE u.id_rol = 1
  AND u.username NOT IN ('facu', 'facu2', 'facu3', 'facu4', 'facu5', 'facu6');

-- Segunda partida para la mitad de los usuarios, fechada 1 hora después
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


-- ==============================================================================
-- 7. HISTORIAL DE RESPUESTAS ASOCIADO (si existen preguntas en la base)
--    (Para que el % de respuestas correctas y estadísticas de preguntas tengan datos)
-- ==============================================================================

INSERT INTO historial_respuesta (usuario_id, pregunta_id, fue_correcta, fecha_respuesta)
SELECT 
    p.id_usuario,
    pr.id,
    CASE WHEN ((p.id + pr.id) % 3 = 0) THEN 0 ELSE 1 END,
    p.created_at + INTERVAL 2 MINUTE
FROM partida p
JOIN (
    SELECT id FROM pregunta WHERE esta_activa = 1 LIMIT 5
) pr ON 1 = 1
WHERE p.created_at >= DATE_SUB(NOW(), INTERVAL 1 YEAR)
LIMIT 300;
