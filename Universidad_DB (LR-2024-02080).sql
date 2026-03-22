USE UniversidadDB;

CREATE TABLE Carrera (
ID_Carrera INT PRIMARY KEY,
Nombre_Carrera VARCHAR (100) NOT NULL,
Duracion_Semestres INT NOT NULL
);

CREATE TABLE Estudiante (
ID_Estudiante INT PRIMARY KEY,
Nombre VARCHAR (100) NOT NULL,
Apellido VARCHAR (100) NOT NULL,
Correo VARCHAR (100) UNIQUE,
ID_Carrera INT,
FOREIGN KEY (ID_Carrera) REFERENCES Carrera(ID_Carrera)
);

CREATE TABLE Curso (
ID_Curso INT PRIMARY KEY,
Nombre_Curso VARCHAR(100) NOT NULL,
Creditos INT NOT NULL
);

CREATE TABLE Matriculas (
ID_Matricula INT PRIMARY KEY,
ID_Estudiante INT,
ID_Curso INT,
Fecha_Matricula DATE NOT NULL,
Nota DECIMAL(4,2) NULL,
FOREIGN KEY (ID_Estudiante) REFERENCES Estudiante(ID_Estudiante),
FOREIGN KEY (ID_Curso) REFERENCES Curso(ID_Curso)
);


-- Insertar Carreras
INSERT INTO Carrera VALUES (1, 'Ingeniería de Sistemas', 10);
INSERT INTO Carrera VALUES (2, 'Agropecuaria', 8);
INSERT INTO Carrera VALUES (3, 'Medicina', 12);
INSERT INTO Carrera VALUES (4, 'Ingenieria Industrial', 13);
INSERT INTO Carrera VALUES (5, 'Administracion de Empresas Turisticas', 12);
INSERT INTO Carrera VALUES (6, 'Ingeniería de Sistemas', 10);
INSERT INTO Carrera VALUES (7, 'Derecho', 8);
INSERT INTO Carrera VALUES (8, 'Medicina', 12);
INSERT INTO Carrera VALUES (9, 'Ingeniería de Sistemas', 10);
INSERT INTO Carrera VALUES (10, 'Arquitectura', 10);

-- Insertar Estudiantes
INSERT INTO Estudiante VALUES (1, 'Juan', 'Pérez', 'juan.perez@Ufhec.edu.do', 1);
INSERT INTO Estudiante VALUES (2, 'Maria', 'Alcantara', 'm.alcantara@Ufhec.edu.do', 2);
INSERT INTO Estudiante VALUES (3, 'Josias', 'Juan', 'j.juan@Ufhec.edu.do', 4);
INSERT INTO Estudiante VALUES (4, 'Olkys', 'Olivo', 'o. olivo@Ufhec.edu.do', 3);
INSERT INTO Estudiante VALUES (5, 'Waleska', 'Polanco', 'w.polanco@Ufhec.edu.do', 4);
INSERT INTO Estudiante VALUES (6, 'Carlos', 'Méndez', 'c.mendez@uce.edu.do', 1);
INSERT INTO Estudiante VALUES (7, 'Sofía', 'Rojas', 's.rojas@uce.edu.do', 2);
INSERT INTO Estudiante VALUES (8, 'Diego', 'Herrera', 'd.herrera@uce.edu.do', 3);
INSERT INTO Estudiante VALUES (9, 'Valentina', 'López', 'v.lopez@uce.edu.do', 4);
INSERT INTO Estudiante VALUES (10, 'Ricardo Juan', 'Silva', 'r.juan@uce.edu.do', 1);

-- Insertar Cursos
INSERT INTO Curso VALUES (1, 'Base de Datos I', 4);
INSERT INTO Curso VALUES (2, 'Programación Orientada a Objetos', 5);
INSERT INTO Curso VALUES (3, 'Fundamentos de Matematicas Superiores', 4);
INSERT INTO Curso VALUES (4, 'Recepcion Hotelera', 3);
INSERT INTO Curso VALUES (5, 'Etica', 2);
INSERT INTO Curso VALUES (6, 'Cálculo Diferencial', 5);
INSERT INTO Curso VALUES (7, 'Psicología Cognitiva', 4);
INSERT INTO Curso VALUES (8, 'Estrategia de Contenidos', 3);
INSERT INTO Curso VALUES (9, 'Análisis Estructural', 5);
INSERT INTO Curso VALUES (10, 'Termodinámica', 4);

-- Insertar Matrículas (con nota inicial NULL)
INSERT INTO Matricula VALUES (1, 1, 1, '2025-01-15', NULL);
INSERT INTO Matricula VALUES (2, 2, 3, '2025-01-16', 85.50);
INSERT INTO Matricula VALUES (3, 3, 1, '2025-01-15', 75.00);
INSERT INTO Matricula VALUES (6, 4, 1, '2025-01-20', 95.00);
INSERT INTO Matricula VALUES (8, 2, 2, '2025-01-21', 72.50);
INSERT INTO Matricula VALUES (10, 3, 3, '2025-01-22', NULL);
INSERT INTO Matricula VALUES (7, 4, 4, '2025-01-23', 88.00);
INSERT INTO Matricula VALUES (9, 5, 5, '2025-01-24', NULL);

-- Consultas
SELECT * FROM Estudiante WHERE ID_Carrera = 1;

SELECT Nombre_Curso FROM Curso JOIN Matricula ON Curso.ID_Curso = Matricula.ID_Curso 
WHERE Matricula.ID_Estudiante = 1;

SELECT E.Nombre, E.Apellido, C.Nombre_Carrera FROM Estudiante E
JOIN Carrera C ON E.ID_Carrera = C.ID_Carrera;

SELECT E.Nombre, M.Nota FROM Estudiante E JOIN Matricula M 
ON E.ID_Estudiante = M.ID_Estudiante WHERE M.Nota > 80;

SELECT * FROM Estudiante WHERE Nombre LIKE '%Juan%';

-- Update y Delete
UPDATE Matricula SET Nota = 89.00 WHERE ID_Estudiante = 3 
AND ID_Curso = 1; -- Actualizar nota

DELETE FROM Matricula WHERE ID_Matricula = 2; -- Eliminar matricula

SELECT * FROM Estudiante;