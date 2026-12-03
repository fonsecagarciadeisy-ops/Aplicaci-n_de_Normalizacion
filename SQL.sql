CREATE DATABASE UniversidadDB;

USE UniversidadDB;


CREATE TABLE Estudiante (
    EstudianteID INT PRIMARY KEY,
    NombreEstudiante VARCHAR(100)
);

CREATE TABLE Profesor (
    ProfesorID INT PRIMARY KEY,
    NombreProfesor VARCHAR(100),
    Departamento VARCHAR(100)
);


CREATE TABLE Curso (
    CursoID INT PRIMARY KEY,
    NombreCurso VARCHAR(100),
    ProfesorID INT,
    FOREIGN KEY (ProfesorID)
        REFERENCES Profesor(ProfesorID)
);


CREATE TABLE Matricula (
    EstudianteID INT,
    CursoID INT,
    PRIMARY KEY (EstudianteID, CursoID),
    FOREIGN KEY (EstudianteID)
        REFERENCES Estudiante(EstudianteID),
    FOREIGN KEY (CursoID)
        REFERENCES Curso(CursoID)
);