CREATE DATABASE PremierLeague;

USE PremierLeague;

CREATE TABLE Temporada (
    id_temporada INT AUTO_INCREMENT PRIMARY KEY,
    año_inicio YEAR NOT NULL,
    año_fin YEAR NOT NULL
);

CREATE TABLE Equipo (
    id_equipo INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    ciudad VARCHAR(100)
);

CREATE TABLE Entrenador (
    id_entrenador INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    id_equipo INT NOT NULL,
    FOREIGN KEY (id_equipo) REFERENCES Equipo(id_equipo)
);

CREATE TABLE Jugador (
    id_jugador INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    posicion VARCHAR(50),
    id_equipo INT NOT NULL,
    FOREIGN KEY (id_equipo) REFERENCES Equipo(id_equipo)
);

CREATE TABLE Partido (
    id_partido INT AUTO_INCREMENT PRIMARY KEY,
    fecha DATE NOT NULL,
    id_temporada INT NOT NULL,
    id_equipo1 INT NOT NULL,
    id_equipo2 INT NOT NULL,
    resultado VARCHAR(20),
    FOREIGN KEY (id_temporada) REFERENCES Temporada(id_temporada),
    FOREIGN KEY (id_equipo1) REFERENCES Equipo(id_equipo),
    FOREIGN KEY (id_equipo2) REFERENCES Equipo(id_equipo)
);

CREATE TABLE Evento (
    id_evento INT AUTO_INCREMENT PRIMARY KEY,
    id_partido INT NOT NULL,
    id_jugador INT NOT NULL,
    tipo_evento VARCHAR(50) NOT NULL,
    minuto INT NOT NULL,
    FOREIGN KEY (id_partido) REFERENCES Partido(id_partido),
    FOREIGN KEY (id_jugador) REFERENCES Jugador(id_jugador)
);

CREATE TABLE EstadisticaJugador (
    id_estad INT AUTO_INCREMENT PRIMARY KEY,
    id_jugador INT NOT NULL,
    id_temporada INT NOT NULL,
    gol INT DEFAULT 0,
    asistencia INT DEFAULT 0,
    tarjeta_amarilla INT DEFAULT 0,
    tarjeta_roja INT DEFAULT 0,
    FOREIGN KEY (id_jugador) REFERENCES Jugador(id_jugador),
    FOREIGN KEY (id_temporada) REFERENCES Temporada(id_temporada)
);

CREATE TABLE Clasificacion (
    id_clasif INT AUTO_INCREMENT PRIMARY KEY,
    id_temporada INT NOT NULL,
    id_equipo INT NOT NULL,
    punto INT DEFAULT 0,
    gol_favor INT DEFAULT 0,
    gol_contra INT DEFAULT 0,
    posicion INT,
    partido_jugado INT DEFAULT 0,
    FOREIGN KEY (id_temporada) REFERENCES Temporada(id_temporada),
    FOREIGN KEY (id_equipo) REFERENCES Equipo(id_equipo)
);

INSERT INTO Temporada (año_inicio, año_fin) VALUES
(2010,2011),
(2011,2012),
(2012,2013),
(2013,2014),
(2014,2015),
(2015,2016),
(2016,2017),
(2017,2018),
(2018,2019),
(2019,2020),
(2020,2021),
(2021,2022),
(2022,2023),
(2023,2024),
(2024,2025);

INSERT INTO Equipo (id_equipo, nombre, ciudad) VALUES
(1, 'Arsenal', 'Londres'),
(2, 'Aston Villa', 'Birmingham'),
(3, 'Bournemouth', 'Bournemouth'),
(4, 'Brentford', 'Londres'),
(5, 'Brighton', 'Brighton'),
(6, 'Burnley', 'Burnley'),
(7, 'Chelsea', 'Londres'),
(8, 'Crystal Palace', 'Londres'),
(9, 'Everton', 'Liverpool'),
(10, 'Fulham', 'Londres'),
(11, 'Leeds United', 'Leeds'),
(12, 'Liverpool', 'Liverpool'),
(13, 'Manchester City', 'Manchester'),
(14, 'Manchester United', 'Manchester'),
(15, 'Newcastle United', 'Newcastle'),
(16, 'Nottingham Forest', 'Nottingham'),
(17, 'Sunderland', 'Sunderland'),
(18, 'Tottenham Hotspur', 'Londres'),
(19, 'West Ham United', 'Londres'),
(20, 'Wolverhampton Wanderers', 'Wolverhampton');

INSERT INTO Entrenador (nombre, apellido, id_equipo) VALUES
('Mikel', 'Arteta', 1),
('Unai', 'Emery', 2),
('Andoni', 'Iraola', 3),
('Thomas', 'Frank', 4),
('Fabian', 'Hürzeler', 5),
('Enzo', 'Maresca', 6),
('Oliver', 'Glasner', 7),
('Sean', 'Dyche', 8),
('Marco', 'Silva', 9),
('Kieran', 'McKenna', 10),
('Steve', 'Cooper', 11),
('Arne', 'Slot', 12),
('Pep', 'Guardiola', 13),
('Erik', 'ten Hag', 14),
('Eddie', 'Howe', 15),
('Nuno', 'Santo', 16),
('Russell', 'Martin', 17),
('Ange', 'Postecoglou', 18),
('Julen', 'Lopetegui', 19),
('Gary', 'O\'Neil', 20);

INSERT INTO Jugador (id_jugador, nombre, apellido, posicion, id_equipo) VALUES
(1, 'Bukayo','Saka','Delantero',1),
(2, 'Martin','Ødegaard','Mediocampista',1),
(3, 'Declan','Rice','Mediocampista',1),
(4, 'Gabriel','Jesus','Delantero',1),
(5, 'William','Saliba','Defensor',1),
(6,'Emiliano','Martínez','Arquero',2),
(7,'Pau','Torres','Defensor',2),
(8,'Amadou','Onana','Mediocampista',2),
(9,'Harvey','Elliott','Delantero',2),
(10,'Ollie','Watkins','Delantero',2),
(11,'Marcos','Senesi','Defensor',3),
(12,'Lewis','Cook','Mediocampista',3),
(13,'Alex','Scott','Mediocampista',3),
(14,'Evanilson','','Delantero',3),
(15,'Antoine','Semenyo','Mediocampista',3),
(16,'Rico','Henry','Defensor',4),
(17,'Nathan','Collins','Defensor',4),
(18,'Mathias','Jensen','Mediocampista',4),
(19,'Antoni','Milambo','Mediocampista',4),
(20,'Dango','Ouattara','Delantero',4),
(21,'Bart','Verbruggen','Arquero',5),
(22,'Lewis','Dunk','Defensor',5),
(23,'Carlos','Baleba','Mediocampista',5),
(24,'James','Milner','Mediocampista',5),
(25,'Georginio','Rutter','Delantero',5),
(26,'Kyle','Walker','Defensor',6),
(27,'Lucas','Pires','Defensor',6),
(28,'Josh','Cullen','Mediocampista',6),
(29,'Lyle','Foster','Delantero',6),
(30,'Zeki','Amdouni','Delantero',6),
(31,'Reece','James','Defensor',7),
(32,'Marc','Cucurella','Defensor',7),
(33,'Cole','Palmer','Mediocampista',7),
(34,'Moisés','Caicedo','Mediocampista',7),
(35,'Alejandro','Garnacho','Delantero',7),
(36,'Dean','Henderson','Arquero',8),
(37,'Marc','Guéhi','Defensor',8),
(38,'Will','Hughes','Mediocampista',8),
(39,'Ismaila','Sarr','Delantero',8),
(40,'Yeremy','Pino','Delantero',8),
(41,'Jordan','Pickford','Arquero',9),
(42,'Michael','Keane','Defensor',9),
(43,'Idrissa','Gueye','Mediocampista',9),
(44,'Thierno','Barry','Delantero',9),
(45,'Tyler','Dibling','Delantero',9),
(46,'Bernd','Leno','Arquero',10),
(47,'Jorge','Cuenca','Defensor',10),
(48,'Tom','Cairney','Mediocampista',10),
(49,'Josh','King','Mediocampista',10),
(50,'Raúl','Jiménez','Delantero',10),
(51,'Ethan','Ampadu','Defensor',11),
(52,'Jaka','Bijol','Defensor',11),
(53,'Anton','Stach','Mediocampista',11),
(54,'Lukas','Nmecha','Delantero',11),
(55,'Noah','Okafor','Delantero',11),
(56,'Joe','Gomez','Defensor',12),
(57,'Andrew','Robertson','Defensor',12),
(58,'Florian','Wirtz','Mediocampista',12),
(59,'Alexander','Isak','Delantero',12),
(60,'Mohamed','Salah','Delantero',12),
(61,'John','Stones','Defensor',13),
(62,'Rico','Lewis','Defensor',13),
(63,'Bernardo','Silva','Mediocampista',13),
(64,'Matheus','Nunes','Mediocampista',13),
(65,'Erling','Haaland','Delantero',13),
(66,'Diogo','Dalot','Defensor',14),
(67,'Harry','Maguire','Defensor',14),
(68,'Mason','Mount','Mediocampista',14),
(69,'Bruno','Fernandes','Mediocampista',14),
(70,'Joshua','Zirkzee','Delantero',14),
(71,'Lewis','Hall','Defensor',15),
(72,'Nick','Pope','Arquero',15),
(73,'Tino','Livramento','Defensor',15),
(74,'Yoane','Wissa','Delantero',15),
(75,'Anthony','Elanga','Delantero',15),
(76,'Matz','Sels','Arquero',16),
(77,'Willy','Boly','Defensor',16),
(78,'Elliot','Anderson','Mediocampista',16),
(79,'Ryan','Yates','Mediocampista',16),
(80,'Taiwo','Awoniyi','Delantero',16),
(81,'Simon','Moore','Arquero',17),
(82,'Nordi','Mukiele','Defensor',17),
(83,'Arthur','Masuaku','Defensor',17),
(84,'Granit','Xhaka','Mediocampista',17),
(85,'Brian','Brobbey','Delantero',17),
(86,'Simon','Adingra','Delantero',17),
(87,'Kevin','Danso','Defensor',18),
(88,'Djed','Spence','Defensor',18),
(89,'Yves','Bissouma','Mediocampista',18),
(90,'Lucas','Bergvall','Mediocampista',18),
(91,'Mathys','Tel','Delantero',18),
(92,'Max','Kilman','Defensor',19),
(93,'Lucas','Paquetá','Mediocampista',19),
(94,'Freddie','Potts','Mediocampista',19),
(95,'Luis','Guilherme','Delantero',19),
(96,'Jarrod','Bowen','Delantero',19),
(97,'Sam','Johnstone','Arquero',20),
(98,'Santiago','Bueno','Defensor',20),
(99,'Toti','Gomes','Defensor',20),
(100,'João','Gomes','Mediocampista',20),
(101,'Jhon','Arias','Delantero',20);

INSERT INTO Partido (id_partido, fecha, id_temporada, id_equipo1, id_equipo2, resultado) VALUES
(1,'2024-08-10',15,1,2,'2-1'),
(2,'2024-08-11',15,3,4,'1-1'),
(3,'2024-08-12',15,5,6,'0-0'),
(4,'2024-08-13',15,7,8,'3-2'),
(5,'2024-08-13',15,9,10,'0-1'),
(6,'2024-08-14',15,11,12,'1-4'),
(7,'2024-08-15',15,13,14,'2-2'),
(8,'2024-08-16',15,15,16,'0-0'),
(9,'2024-08-17',15,17,18,'1-2'),
(10,'2024-08-18',15,19,20,'2-0'),
(11,'2024-09-01',15,2,3,'1-3'),
(12,'2024-09-07',15,4,5,'0-0'),
(13,'2024-09-14',15,6,7,'0-1'),
(14,'2024-09-21',15,8,9,'2-1'),
(15,'2024-09-28',15,10,11,'1-1'),
(16,'2024-10-05',15,12,13,'0-2'),
(17,'2024-10-12',15,14,15,'3-0'),
(18,'2024-10-19',15,16,17,'1-1');

INSERT INTO Evento (id_evento, id_partido, id_jugador, tipo_evento, minuto) VALUES
(1,1,4,'gol',23),
(2,1,3,'tarjeta_amarilla',45),
(3,2,14,'gol',56),
(4,2,11,'tarjeta_amarilla',78),
(5,4,59,'gol',12),
(6,4,60,'gol',67),
(7,5,50,'gol',89),
(8,6,56,'gol',34),
(9,6,58,'asistencia',34),
(10,7,65,'gol',80),
(11,8,74,'tarjeta_amarilla',50),
(12,9,86,'gol',10),
(13,10,96,'gol',44),
(14,11,9,'tarjeta_roja',77),
(15,12,25,'asistencia',15),
(16,13,35,'gol',90),
(17,14,43,'gol',22),
(18,15,49,'tarjeta_amarilla',66);

INSERT INTO EstadisticaJugador (id_jugador, id_temporada, gol, asistencia, tarjeta_amarilla, tarjeta_roja) VALUES
(1,15,6,2,1,0),
(2,15,3,5,0,0),
(3,15,1,1,2,0),
(4,15,7,0,1,0),
(5,15,0,0,3,0),
(10,15,9,1,0,0),
(14,15,10,4,2,0),
(15,15,5,3,1,0),
(56,15,4,2,0,0),
(65,15,8,2,1,0),
(60,15,11,6,1,0),
(74,15,3,0,1,0),
(86,15,2,0,0,0),
(59,15,5,1,0,0),
(49,15,1,0,0,0),
(21,15,0,0,0,0),
(22,15,0,0,0,0);

INSERT INTO Clasificacion (id_temporada, id_equipo, punto, gol_favor, gol_contra, posicion, partido_jugado) VALUES
(15,1,86,70,20,1,38),
(15,2,72,58,30,2,38),
(15,3,50,45,40,8,38),
(15,4,68,61,35,3,38),
(15,5,65,60,33,4,38),
(15,6,22,28,55,19,38),
(15,7,54,48,36,6,38),
(15,8,46,40,42,9,38),
(15,9,40,35,45,13,38),
(15,10,44,38,39,11,38),
(15,11,30,30,50,16,38),
(15,12,70,75,32,5,38),
(15,13,88,80,25,0,38), 
(15,14,52,44,41,7,38),
(15,15,60,54,38,4,38),
(15,16,18,25,65,20,38),
(15,17,10,20,72,20,38),
(15,18,48,42,43,10,38),
(15,19,42,39,47,12,38),
(15,20,36,33,50,15,38);

CREATE VIEW vw_equipo_resumen AS
SELECT e.id_equipo,
       e.nombre AS equipo,
       e.ciudad,
       c.punto AS puntos,
       c.posicion,
       c.gol_favor,
       c.gol_contra,
              (SELECT j.nombre FROM Jugador j
         JOIN EstadisticaJugador ej ON ej.id_jugador = j.id_jugador
         WHERE j.id_equipo = e.id_equipo AND ej.id_temporada = 15
         ORDER BY ej.gol DESC LIMIT 1) AS top_scorer_season15
FROM Equipo e
LEFT JOIN Clasificacion c ON c.id_equipo = e.id_equipo AND c.id_temporada = 15;

CREATE VIEW vw_top_scorers_season15 AS
SELECT j.id_jugador, CONCAT(j.nombre,' ',j.apellido) AS jugador, j.posicion, e.nombre AS equipo,
       ej.gol, ej.asistencia
FROM Jugador j
JOIN EstadisticaJugador ej ON ej.id_jugador = j.id_jugador AND ej.id_temporada = 15
JOIN Equipo e ON e.id_equipo = j.id_equipo
WHERE ej.gol >= 3
ORDER BY ej.gol DESC, ej.asistencia DESC;

CREATE VIEW vw_recent_match_events AS
SELECT ev.id_evento,
       p.id_partido, p.fecha,
       loc.nombre AS local, vis.nombre AS visitante,
       CONCAT(j.nombre,' ',j.apellido) AS jugador,
       ev.tipo_evento, ev.minuto
FROM Evento ev
JOIN Partido p ON p.id_partido = ev.id_partido
JOIN Jugador j ON j.id_jugador = ev.id_jugador
JOIN Equipo loc ON loc.id_equipo = p.id_equipo1
JOIN Equipo vis ON vis.id_equipo = p.id_equipo2
WHERE p.fecha >= DATE_SUB((SELECT MAX(fecha) FROM Partido), INTERVAL 30 DAY)
ORDER BY p.fecha DESC, ev.minuto ASC;

DELIMITER //

CREATE FUNCTION fn_get_team_points(p_season INT, p_team INT)
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE v_points INT DEFAULT 0;
    SELECT punto INTO v_points
    FROM Clasificacion
    WHERE id_temporada = p_season AND id_equipo = p_team;
    RETURN v_points;
END //

CREATE FUNCTION fn_get_goal_difference(p_team INT, p_season INT)
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE v_diff INT DEFAULT 0;
    SELECT (gol_favor - gol_contra) INTO v_diff
    FROM Clasificacion
    WHERE id_equipo = p_team AND id_temporada = p_season;
    RETURN v_diff;
END //

DELIMITER ;

DELIMITER //

CREATE PROCEDURE sp_equipos_mas_puntos(IN p_puntos_min INT)
BEGIN
    SELECT e.nombre, c.punto
    FROM Clasificacion c
    JOIN Equipo e ON e.id_equipo = c.id_equipo
    WHERE c.punto >= p_puntos_min
    ORDER BY c.punto DESC;
END //

CREATE PROCEDURE sp_estadisticas_jugador(IN p_jugador_id INT)
BEGIN
    SELECT 
        j.nombre,
        j.apellido,
        e.nombre AS equipo,
        es.gol,
        es.asistencia,
        es.tarjeta_amarilla,
        es.tarjeta_roja
    FROM EstadisticaJugador es
    JOIN Jugador j ON j.id_jugador = es.id_jugador
    JOIN Equipo e ON e.id_equipo = j.id_equipo
    WHERE j.id_jugador = p_jugador_id;
END //

DELIMITER ;

DELIMITER //

CREATE TRIGGER tr_check_goles
BEFORE INSERT ON EstadisticaJugador
FOR EACH ROW
BEGIN
    IF NEW.gol < 0 THEN
        SET NEW.gol = 0;
    END IF;
END //

DELIMITER ;

DELIMITER //

CREATE TRIGGER tr_update_points
AFTER INSERT ON Partido
FOR EACH ROW
BEGIN
    DECLARE equipo1 INT;
    DECLARE equipo2 INT;
    DECLARE g1 INT;
    DECLARE g2 INT;

    SET equipo1 = NEW.id_equipo1;
    SET equipo2 = NEW.id_equipo2;

    -- Extrae los goles del campo resultado (ejemplo "2-1")
    SET g1 = CAST(SUBSTRING_INDEX(NEW.resultado, '-', 1) AS UNSIGNED);
    SET g2 = CAST(SUBSTRING_INDEX(NEW.resultado, '-', -1) AS UNSIGNED);

    IF g1 > g2 THEN
        UPDATE Clasificacion SET punto = punto + 3 WHERE id_equipo = equipo1;
    ELSEIF g1 = g2 THEN
        UPDATE Clasificacion SET punto = punto + 1 WHERE id_equipo IN (equipo1, equipo2);
    ELSE
        UPDATE Clasificacion SET punto = punto + 3 WHERE id_equipo = equipo2;
    END IF;
END //

DELIMITER ;
