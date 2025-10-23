
--CREATE TABLE

CREATE TABLE Carrera (
idCarrera INTEGER PRIMARY KEY AUTOINCREMENT,
nombre varchar(30),
duracion INTEGER
);

CREATE TABLE Alumno (
idAlumno INTEGER PRIMARY KEY AUTOINCREMENT,
id_Carrera INTEGER,
nombre VARCHAR(30),
ApPaterno VARCHAR(30),
ApMaterno VARCHAR(30),
email VARCHAR(40),
FOREIGN KEY (id_Carrera) REFERENCES Carrera(idCarrera)
);

--INSERT SELECT UPDATE Y DELETE

INSERT INTO Carrera (nombre, duracion) VALUES ('Ingenieria En Sistemas', 5);
INSERT INTO Carrera (nombre, duracion) VALUES ('Ingenieria En Computacion', 5);
INSERT INTO Carrera (nombre, duracion) VALUES ('Ingenieria Industrial', 5);

INSERT INTO Alumno (nombre, ApMaterno, ApPaterno, email, id_Carrera) VALUES('Alexis', 'Ramirez', 'Alvarez', 'ramirez15@gmail.com', 1);
INSERT INTO Alumno (nombre, ApMaterno, ApPaterno, email, id_Carrera) VALUES('Pepe', 'Perez', 'Perez', 'perez@gmail.com', 2);
INSERT INTO Alumno (nombre, ApMaterno, ApPaterno, email, id_Carrera) VALUES('Drake', 'Duran', 'Duran', 'drake@gmail.com', 3);

SELECT * FROM Alumno

SELECT * FROM Carrera

UPDATE Carrera SET nombre = 'Marketing', duracion = 4 WHERE idCarrera = 4;
UPDATE Carrera SET nombre = 'Ingenieria Mecatronica' WHERE idCarrera = 5;

DELETE FROM Carrera WHERE idCarrera = 7


--Operadores Relacionales

SELECT * FROM Carrera WHERE duracion = 4 --operador igual que
SELECT * FROM Carrera WHERE duracion <> 4 --operador distinto de
SELECT * FROM Carrera WHERE duracion > 4 --operador mayor que
SELECT * FROM Carrera WHERE duracion < 4 --operador menor que
SELECT * FROM Carrera WHERE duracion >= 4 --operador mayor igual que
SELECT * FROM Carrera WHERE duracion <= 4 --operador menor igual que

SELECT * FROM Carrera WHERE nombre = 'Ingenieria En Sistemas' --operador igual que
SELECT * FROM Carrera WHERE nombre <> 'Ingenieria En Sistemas' --operador distinto de



--Operadores Logicos

SELECT * FROM Alumno WHERE id_Carrera = 1 AND nombre = 'Alexis'
SELECT * FROM Alumno WHERE id_Carrera = 3 OR nombre = 'Alexis'
SELECT * FROM Alumno WHERE NOT  id_Carrera = 1

--Operador BETWEEN

SELECT * FROM Carrera WHERE duracion BETWEEN 4 AND 2;
SELECT * FROM Carrera WHERE NOT duracion BETWEEN 4 AND 2;

--Operador IN

SELECT * FROM Carrera WHERE nombre IN ('Ingenieria Industrial', 'Ingenieria En Computacion');
SELECT * FROM Carrera WHERE nombre NOT IN ('Ingenieria Industrial', 'Ingenieria En Computacion');

--Operador like

--Trae todas las carreras que inicien con la letra I

SELECT * FROM Carrera WHERE nombre LIKE ('I%');

--Trae todas las carreras que terminen con la letra L

SELECT * FROM Carrera WHERE nombre LIKE ('%l');

--Funciones de Agrupamiento

--COUNT

SELECT count(idCarrera) FROM Carrera WHERE duracion = 4;

--SUM 

SELECT sum(duracion) FROM Carrera WHERE nombre like '%sistemas%';

--MAX 

SELECT max(duracion) FROM Carrera;

--MIN 

SELECT min(duracion) FROM Carrera;























