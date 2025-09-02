
CREATE DATABASE feria;
USE Feria;

-- TABLAS
CREATE TABLE Persona (
    idPersona INT PRIMARY KEY,
    nombre VARCHAR(100),
    lastName VARCHAR(100),
    dni VARCHAR(50),
    email VARCHAR(100),
    telephone VARCHAR(20)
);

CREATE TABLE Feria (
    idFeria INT PRIMARY KEY,
    nombre VARCHAR(100),
    fechaInicio DATE,
    fechaFin DATE
);

CREATE TABLE Tematica (
    idTematica INT PRIMARY KEY,
    nombre VARCHAR(100)
);

CREATE TABLE Pabellon (
    idPabellon INT PRIMARY KEY,
    idTematica INT,
    idFeria INT,
    FOREIGN KEY (idTematica) REFERENCES Tematica(idTematica),
    FOREIGN KEY (idFeria) REFERENCES Feria(idFeria)
);

CREATE TABLE Empresa (
    idEmpresa INT PRIMARY KEY,
    nombre VARCHAR(100)
);

CREATE TABLE Stand (
    idStand INT PRIMARY KEY,
    idEmpresa INT,
    idPabellon INT,
    FOREIGN KEY (idEmpresa) REFERENCES Empresa(idEmpresa),
    FOREIGN KEY (idPabellon) REFERENCES Pabellon(idPabellon)
);

CREATE TABLE Responsable (
    idResponsable INT PRIMARY KEY,
    idPersona INT,
    FOREIGN KEY (idPersona) REFERENCES Persona(idPersona)
);

CREATE TABLE Producto (
    idProducto INT PRIMARY KEY,
    idStand INT,
    idResponsable INT,
    FOREIGN KEY (idStand) REFERENCES Stand(idStand),
    FOREIGN KEY (idResponsable) REFERENCES Responsable(idResponsable)
);

CREATE TABLE Ponente (
    idPonente INT PRIMARY KEY,
    idPersona INT,
    FOREIGN KEY (idPersona) REFERENCES Persona(idPersona)
);

CREATE TABLE Charla (
    idCharla INT PRIMARY KEY,
    nombre VARCHAR(100)
);

CREATE TABLE TipoVisitante (
    idTipoVisitante INT PRIMARY KEY,
    nombre VARCHAR(100)
);

CREATE TABLE Visitante (
    idVisitante INT PRIMARY KEY,
    idPersona INT,
    idTipoVisitante INT,
    FOREIGN KEY (idPersona) REFERENCES Persona(idPersona),
    FOREIGN KEY (idTipoVisitante) REFERENCES TipoVisitante(idTipoVisitante)
);

CREATE TABLE Demostracion (
    idDemostracion INT PRIMARY KEY,
    nombre VARCHAR(100)
);

CREATE TABLE Remitido (
    idRemitido INT PRIMARY KEY,
    idDemostracion INT,
    FOREIGN KEY (idDemostracion) REFERENCES Demostracion(idDemostracion)
);

CREATE TABLE Registro (
    idRegistro INT PRIMARY KEY,
    idFeria INT,
    idCharla INT,
    idEmpresa INT,
    idPonente INT,
    idDemostracion INT,
    FOREIGN KEY (idFeria) REFERENCES Feria(idFeria),
    FOREIGN KEY (idCharla) REFERENCES Charla(idCharla),
    FOREIGN KEY (idEmpresa) REFERENCES Empresa(idEmpresa),
    FOREIGN KEY (idPonente) REFERENCES Ponente(idPonente),
    FOREIGN KEY (idDemostracion) REFERENCES Demostracion(idDemostracion)
);

-- INSERTS (10 POR TABLA)

-- PERSONA
INSERT INTO Persona VALUES
(1,'Ana','Lopez','12345','ana@mail.com','300111222'),
(2,'Carlos','Ramirez','67890','carlos@mail.com','300222333'),
(3,'Maria','Gomez','11223','maria@mail.com','300333444'),
(4,'Pedro','Martinez','33445','pedro@mail.com','300444555'),
(5,'Luisa','Rojas','55667','luisa@mail.com','300555666'),
(6,'Andres','Cruz','77889','andres@mail.com','300666777'),
(7,'Laura','Mora','99100','laura@mail.com','300777888'),
(8,'Sofia','Castro','12121','sofia@mail.com','300888999'),
(9,'Felipe','Reyes','14141','felipe@mail.com','300999000'),
(10,'Julian','Diaz','16161','julian@mail.com','300123456');

-- FERIA
INSERT INTO Feria VALUES
(1,'Feria Innovación','2025-06-01','2025-06-05'),
(2,'Feria Tecnología','2025-07-01','2025-07-04'),
(3,'Feria Educación','2025-08-01','2025-08-03'),
(4,'Feria Salud','2025-09-01','2025-09-03'),
(5,'Feria Software','2025-10-01','2025-10-05'),
(6,'Feria Agro','2025-11-01','2025-11-03'),
(7,'Feria Energía','2025-12-01','2025-12-03'),
(8,'Feria Industria','2026-01-10','2026-01-12'),
(9,'Feria Turismo','2026-02-05','2026-02-08'),
(10,'Feria Transporte','2026-03-01','2026-03-04');

-- TEMATICA
INSERT INTO Tematica VALUES
(1,'Robótica'),
(2,'Inteligencia Artificial'),
(3,'Energías Renovables'),
(4,'Biomedicina'),
(5,'Realidad Virtual'),
(6,'Blockchain'),
(7,'Agricultura'),
(8,'Automatización'),
(9,'Ciberseguridad'),
(10,'Internet de las Cosas');

-- PABELLON
INSERT INTO Pabellon VALUES
(1,1,1),(2,2,1),(3,3,2),(4,4,3),(5,5,4),
(6,6,5),(7,7,6),(8,8,7),(9,9,8),(10,10,9);

-- EMPRESA
INSERT INTO Empresa VALUES
(1,'TechCorp'),(2,'EduSoft'),(3,'GreenPower'),
(4,'MediLife'),(5,'VRWorld'),(6,'BlockTech'),
(7,'AgroPlus'),(8,'AutoSys'),(9,'CyberDef'),(10,'IoTSolutions');

-- STAND
INSERT INTO Stand VALUES
(1,1,1),(2,2,2),(3,3,3),(4,4,4),(5,5,5),
(6,6,6),(7,7,7),(8,8,8),(9,9,9),(10,10,10);

-- RESPONSABLE
INSERT INTO Responsable VALUES
(1,1),(2,2),(3,3),(4,4),(5,5),
(6,6),(7,7),(8,8),(9,9),(10,10);

-- PRODUCTO
INSERT INTO Producto VALUES
(1,1,1),(2,2,2),(3,3,3),(4,4,4),(5,5,5),
(6,6,6),(7,7,7),(8,8,8),(9,9,9),(10,10,10);

-- PONENTE
INSERT INTO Ponente VALUES
(1,1),(2,2),(3,3),(4,4),(5,5),
(6,6),(7,7),(8,8),(9,9),(10,10);

-- CHARLA
INSERT INTO Charla VALUES
(1,'Innovación en IA'),(2,'Robótica Avanzada'),(3,'Energía Solar 2030'),
(4,'Salud y Tecnología'),(5,'Realidad Aumentada en Educación'),
(6,'Blockchain en Finanzas'),(7,'Nuevas Técnicas de Cultivo'),
(8,'Automatización Industrial'),(9,'Seguridad Digital 2025'),
(10,'IoT en Ciudades Inteligentes');

-- TIPO_VISITANTE
INSERT INTO TipoVisitante VALUES
(1,'Estudiante'),(2,'Profesor'),(3,'Empresario'),
(4,'Inversionista'),(5,'Investigador'),
(6,'Proveedor'),(7,'Visitante General'),
(8,'Gobierno'),(9,'Prensa'),(10,'Patrocinador');

-- VISITANTE
INSERT INTO Visitante VALUES
(1,1,1),(2,2,2),(3,3,3),(4,4,4),(5,5,5),
(6,6,6),(7,7,7),(8,8,8),(9,9,9),(10,10,10);

-- DEMOSTRACION
INSERT INTO Demostracion VALUES
(1,'Robot Autónomo'),(2,'Sistema de Detección AI'),(3,'Panel Solar Inteligente'),
(4,'Prótesis Biónica'),(5,'Simulador VR'),
(6,'Contrato Inteligente'),(7,'Dron Agrícola'),
(8,'Brazo Robótico Industrial'),(9,'Firewall Avanzado'),
(10,'Sensor IoT de Agua');

-- REMITIDO
INSERT INTO Remitido VALUES
(1,1),(2,2),(3,3),(4,4),(5,5),
(6,6),(7,7),(8,8),(9,9),(10,10);

-- REGISTRO
INSERT INTO Registro VALUES
(1,1,1,1,1,1),(2,2,2,2,2,2),(3,3,3,3,3,3),
(4,4,4,4,4,4),(5,5,5,5,5,5),
(6,6,6,6,6,6),(7,7,7,7,7,7),
(8,8,8,8,8,8),(9,9,9,9,9,9),
(10,10,10,10,10,10);

-- REPORTES
SELECT f.nombre AS Feria, f.fechaInicio, f.fechaFin, t.nombre AS Tematica
FROM Feria f
JOIN Pabellon p ON f.idFeria = p.idFeria
JOIN Tematica t ON p.idTematica = t.idTematica;

SELECT s.idStand, e.nombre AS Empresa, p.idPabellon
FROM Stand s
JOIN Empresa e ON s.idEmpresa = e.idEmpresa
JOIN Pabellon p ON s.idPabellon = p.idPabellon;

SELECT pr.idProducto, per.nombre AS Responsable, e.nombre AS Empresa
FROM Producto pr
JOIN Responsable r ON pr.idResponsable = r.idResponsable
JOIN Persona per ON r.idPersona = per.idPersona
JOIN Stand s ON pr.idStand = s.idStand
JOIN Empresa e ON s.idEmpresa = e.idEmpresa;

SELECT v.idVisitante, per.nombre, tv.nombre AS TipoVisitante
FROM Visitante v
JOIN Persona per ON v.idPersona = per.idPersona
JOIN TipoVisitante tv ON v.idTipoVisitante = tv.idTipoVisitante;

SELECT per.nombre
FROM Persona per
WHERE per.idPersona IN (
    SELECT p.idPersona FROM Ponente p
)
AND per.idPersona IN (
    SELECT r.idPersona FROM Responsable r
);
