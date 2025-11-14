CREATE TABLE `Estudiantes` (
  `ID_Estudiante` INT AUTO_INCREMENT PRIMARY KEY,
  `Nombre` VARCHAR(100) NOT NULL,
  `Apellido` VARCHAR(100) NOT NULL,
  `Fecha_Nacimiento` DATE NOT NULL,
  `Direccion` VARCHAR(255),
  `Telefono` VARCHAR(20)
)ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


CREATE TABLE `Profesores` (
  `ID_Profesor` INT AUTO_INCREMENT PRIMARY KEY,
  `Nombre` VARCHAR(100) NOT NULL,
  `Apellido` VARCHAR(100) NOT NULL,
  `Email` VARCHAR(150) UNIQUE NOT NULL,
  `Especialidad` VARCHAR(100)
)ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


CREATE TABLE `Asignaturas` (
  `ID_Asignatura` INT AUTO_INCREMENT PRIMARY KEY,
  `Nombre_asignatura` VARCHAR(100) NOT NULL,
  `Codigo_asignatura` VARCHAR(50) UNIQUE NOT NULL,
  `ID_Profesor_Encargado` INT,
  FOREIGN KEY (`ID_Profesor_Encargado`) REFERENCES `Profesores`(`ID_Profesor`) ON DELETE SET NULL
)ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


CREATE TABLE `Matriculas` (
  `ID_Matricula` INT AUTO_INCREMENT PRIMARY KEY,
  `ID_Estudiante` INT NOT NULL,
  `ID_Asignatura` INT NOT NULL,
  `Periodo_Academico` VARCHAR(50) NOT NULL,
  `Fecha_Matricula` DATE NOT NULL,
  FOREIGN KEY (`ID_Estudiante`) REFERENCES `Estudiantes`(`ID_Estudiante`) ON DELETE CASCADE,
  FOREIGN KEY (`ID_Asignatura`) REFERENCES `Asignaturas`(`ID_Asignatura`) ON DELETE CASCADE
)ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `Asistencia` (
  `ID_Asistencia` INT AUTO_INCREMENT PRIMARY KEY,
  `ID_Matricula` INT NOT NULL,
  `Fecha` DATE NOT NULL,
  `Estado` ENUM('Presente', 'Ausente', 'Tarde') NOT NULL,
  `ID_Asignatura` INT NOT NULL,
  FOREIGN KEY (`ID_Matricula`) REFERENCES `Matriculas`(`ID_Matricula`) ON DELETE CASCADE,
  FOREIGN KEY (`ID_Asignatura`) REFERENCES `Asignaturas`(`ID_Asignatura`) ON DELETE CASCADE
)ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


INSERT INTO Estudiantes (Nombre, Apellido, Fecha_Nacimiento, Direccion, Telefono) VALUES
('Ana', 'García', '2005-04-15', 'Calle Mayor 10', '600111222'),
('Luis', 'Pérez', '2004-09-20', 'Avda. Sol 25', '600333444'),
('Marta', 'López', '2006-01-05', 'Calle Luna 7', '600555666');


INSERT INTO Profesores (Nombre, Apellido, Email, Especialidad) VALUES
('Carlos', 'Ramírez', 'carlos.ramirez@escuela.com', 'Matemáticas'),
('Elena', 'Martínez', 'elena.martinez@escuela.com', 'Lengua'),
('Pedro', 'Sánchez', 'pedro.sanchez@escuela.com', 'Historia');

INSERT INTO Asignaturas (Nombre_Asignatura, Codigo_Asignatura, ID_Profesor_Encargado) VALUES
('Matemáticas I', 'MAT101', 1),
('Lengua Española', 'LEN201', 2),
('Historia Universal', 'HIS301', 3);

INSERT INTO Matriculas (ID_Estudiante, ID_Asignatura, Periodo_Academico, Fecha_Matricula) VALUES
(1, 1, '2024-2025', '2024-09-01'),
(1, 2, '2024-2025', '2024-09-01'),
(2, 1, '2024-2025', '2024-09-01'),
(3, 3, '2024-2025', '2024-09-01');

INSERT INTO Asistencia (ID_Matricula, Fecha, Estado, ID_Asignatura) VALUES
(1, '2024-09-15', 'Presente', 1),
(2, '2024-09-15', 'Ausente', 2),
(3, '2024-09-15', 'Tarde', 1),
(4, '2024-09-15', 'Presente', 3);