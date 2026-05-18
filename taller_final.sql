-- 1. LIMPIEZA Y CREACIÓN
DROP DATABASE IF EXISTS control_escolar;
CREATE DATABASE control_escolar;
USE control_escolar;

-- 2. TABLAS MAESTRAS (Sin llaves foráneas)
CREATE TABLE Sexo (
    ID_SEXO VARCHAR(4) PRIMARY KEY,
    SEXO TEXT
);

CREATE TABLE Carrera (
    ID_CARRERA VARCHAR(4) PRIMARY KEY,
    CARRERA TEXT
);

CREATE TABLE Materias (
    ID_MATERIA VARCHAR(4) PRIMARY KEY,
    MATERIA TEXT
);

-- 3. TABLA DE MAESTROS (Depende de Sexo y Carrera)
CREATE TABLE Datos_maestro (
    ID_MAESTRO VARCHAR(4) PRIMARY KEY,
    NOMBRE TEXT,
    DIRECCIÓN VARCHAR(100), -- Amplié el tamaño para direcciones reales
    TELEFONO VARCHAR(20),
    ID_SEXO VARCHAR(4),
    ID_CARRERA VARCHAR(4),
    FOREIGN KEY (ID_SEXO) REFERENCES Sexo(ID_SEXO),
    FOREIGN KEY (ID_CARRERA) REFERENCES Carrera(ID_CARRERA)
);

-- 4. TABLA DE ASIGNACIÓN (Relación Muchos a Muchos entre Maestro y Materia)
CREATE TABLE Asignación (
    ID_MAESTRO VARCHAR(4),
    ID_MATERIA VARCHAR(4),
    PRIMARY KEY (ID_MAESTRO, ID_MATERIA),
    FOREIGN KEY (ID_MAESTRO) REFERENCES Datos_maestro(ID_MAESTRO),
    FOREIGN KEY (ID_MATERIA) REFERENCES Materias(ID_MATERIA)
);

-- 5. INSERCIÓN DE DATOS REALES
-- Llenado de Sexo
INSERT INTO Sexo VALUES ('S01', 'Masculino'), ('S02', 'Femenino');

-- Llenado de Carreras
INSERT INTO Carrera VALUES 
('C01', 'Ingeniería Electrónica'),
('C02', 'Ingeniería Eléctrica'),
('C03', 'Ingeniería Mecánica'),
('C04', 'Ingeniería de Alimentos');

-- Llenado de Materias
INSERT INTO Materias VALUES 
('M01', 'Desarrollo de Software'),
('M02', 'Calculo Multivariable'),
('M03', 'Teoría Electromagnética'),
('M04', 'Diseño Lógico Secuencial'),
('M05', 'Ecuaciones Diferenciales'),
('M06', 'Taller de Ingeniería');

-- Insertar Maestros (Tú y un ejemplo adicional)
INSERT INTO Datos_maestro VALUES 
('J01', 'Santiago Agirre', 'Sede Meléndez, Univalle', '3000000000', 'S01', 'C01'),
('B01', 'Leonardo Bermeo', 'Edificio E21, Univalle', '3001112233', 'S01', 'C01');

-- Asignación de Materias (Tú dictas Software y Diseño Lógico)
INSERT INTO Asignación VALUES 
('J01', 'M01'), -- Jaider -> Desarrollo de Software
('J01', 'M04'), -- Jaider -> Diseño Lógico
('B01', 'M06'); -- Bermeo -> Taller de Ingeniería

-- 6. CONSULTA FINAL (JOIN)
-- Esta consulta une todas las tablas para mostrar la información completa
SELECT 
    m.NOMBRE AS 'Nombre del Maestro',
    c.CARRERA AS 'Carrera',
    mat.MATERIA AS 'Materia Asignada'
FROM Datos_maestro m
JOIN Carrera c ON m.ID_CARRERA = c.ID_CARRERA
JOIN Asignación a ON m.ID_MAESTRO = a.ID_MAESTRO
JOIN Materias mat ON a.ID_MATERIA = mat.ID_MATERIA
ORDER BY m.NOMBRE;