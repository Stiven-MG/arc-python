-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Versión del servidor:         12.3.3-MariaDB - MariaDB Server
-- SO del servidor:              Win64
-- HeidiSQL Versión:             12.23.0.7453
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Volcando estructura de base de datos para arc
DROP DATABASE IF EXISTS `arc`;
CREATE DATABASE IF NOT EXISTS `arc` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */;
USE `arc`;

-- Volcando estructura para tabla arc.areas
DROP TABLE IF EXISTS `areas`;
CREATE TABLE IF NOT EXISTS `areas` (
  `idArea` int(11) NOT NULL AUTO_INCREMENT,
  `nombreArea` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`idArea`)
) ENGINE=InnoDB AUTO_INCREMENT=62 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla arc.areas: ~0 rows (aproximadamente)
REPLACE INTO `areas` (`idArea`, `nombreArea`) VALUES
	(1, 'Área de Gestión Administrativa');

-- Volcando estructura para tabla arc.asignacion
DROP TABLE IF EXISTS `asignacion`;
CREATE TABLE IF NOT EXISTS `asignacion` (
  `idAsignacion` int(11) NOT NULL AUTO_INCREMENT,
  `centroFormacion_FK` int(11) NOT NULL,
  `idPrograma_FK` int(11) NOT NULL,
  `idCoordinador_FK` int(11) NOT NULL,
  `idAseguramiento_FK` int(11) NOT NULL,
  `idArea_FK` int(11) NOT NULL,
  `fechaInicio` date NOT NULL,
  `fechaFinal` date NOT NULL,
  PRIMARY KEY (`idAsignacion`),
  KEY `FK_asignacion_registroprograma` (`idPrograma_FK`) USING BTREE,
  KEY `FK_asignacion_centrosformacion` (`centroFormacion_FK`),
  KEY `FK_asignacion_rolsena` (`idCoordinador_FK`) USING BTREE,
  KEY `FK_asignacion_usuarios_2` (`idAseguramiento_FK`),
  KEY `FK_asignacion_areas` (`idArea_FK`),
  CONSTRAINT `FK_asignacion_areas` FOREIGN KEY (`idArea_FK`) REFERENCES `areas` (`idArea`),
  CONSTRAINT `FK_asignacion_centrosformacion` FOREIGN KEY (`centroFormacion_FK`) REFERENCES `centrosformacion` (`idCentroF`),
  CONSTRAINT `FK_asignacion_programa` FOREIGN KEY (`idPrograma_FK`) REFERENCES `programa` (`idRegistro`),
  CONSTRAINT `FK_asignacion_usuarios` FOREIGN KEY (`idCoordinador_FK`) REFERENCES `usuarios` (`idUsuarios`),
  CONSTRAINT `FK_asignacion_usuarios_2` FOREIGN KEY (`idAseguramiento_FK`) REFERENCES `usuarios` (`idUsuarios`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla arc.asignacion: ~1 rows (aproximadamente)
REPLACE INTO `asignacion` (`idAsignacion`, `centroFormacion_FK`, `idPrograma_FK`, `idCoordinador_FK`, `idAseguramiento_FK`, `idArea_FK`, `fechaInicio`, `fechaFinal`) VALUES
	(1, 1, 1, 78, 74, 1, '0000-00-00', '0000-00-00');

-- Volcando estructura para tabla arc.asignacionusuarios
DROP TABLE IF EXISTS `asignacionusuarios`;
CREATE TABLE IF NOT EXISTS `asignacionusuarios` (
  `idAsigUsu` int(11) NOT NULL AUTO_INCREMENT,
  `idUsuario_FK` int(11) NOT NULL,
  `idEvidencia_FK` int(11) NOT NULL,
  `idAsigCf_FK1` int(11) DEFAULT NULL,
  `idAsigCf_FK2` int(11) DEFAULT NULL,
  `idAsigCf_FK3` int(11) DEFAULT NULL,
  `idAsigCf_FK4` int(11) DEFAULT NULL,
  PRIMARY KEY (`idAsigUsu`),
  KEY `FK_asignacionusuarios_programa` (`idEvidencia_FK`) USING BTREE,
  KEY `FK_asignacionusuarios_rolsena` (`idAsigCf_FK1`),
  KEY `FK_asignacionusuarios_rolsena_2` (`idAsigCf_FK2`),
  KEY `FK_asignacionusuarios_rolsena_3` (`idAsigCf_FK3`),
  KEY `FK_asignacionusuarios_rolsena_4` (`idAsigCf_FK4`),
  KEY `FK_asignacionusuarios_asignacion` (`idUsuario_FK`) USING BTREE,
  CONSTRAINT `FK_asignacionusuarios_evidencias` FOREIGN KEY (`idEvidencia_FK`) REFERENCES `evidencias` (`idEvidencia`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `FK_asignacionusuarios_rolsena` FOREIGN KEY (`idAsigCf_FK1`) REFERENCES `rolsena` (`idrolsena`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `FK_asignacionusuarios_rolsena_2` FOREIGN KEY (`idAsigCf_FK2`) REFERENCES `rolsena` (`idrolsena`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `FK_asignacionusuarios_rolsena_3` FOREIGN KEY (`idAsigCf_FK3`) REFERENCES `rolsena` (`idrolsena`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `FK_asignacionusuarios_rolsena_4` FOREIGN KEY (`idAsigCf_FK4`) REFERENCES `rolsena` (`idrolsena`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `FK_asignacionusuarios_usuarios` FOREIGN KEY (`idUsuario_FK`) REFERENCES `usuarios` (`idUsuarios`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=44 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla arc.asignacionusuarios: ~41 rows (aproximadamente)
REPLACE INTO `asignacionusuarios` (`idAsigUsu`, `idUsuario_FK`, `idEvidencia_FK`, `idAsigCf_FK1`, `idAsigCf_FK2`, `idAsigCf_FK3`, `idAsigCf_FK4`) VALUES
	(3, 74, 5, 1, 4, 5, 6),
	(4, 74, 6, 16, 9, 1, 12),
	(5, 74, 7, 3, 2, 8, 14),
	(6, 74, 8, 11, 17, 18, 10),
	(7, 74, 9, 7, 13, 15, 12),
	(8, 74, 10, NULL, NULL, NULL, NULL),
	(9, 74, 11, NULL, NULL, NULL, NULL),
	(10, 74, 12, NULL, NULL, NULL, NULL),
	(11, 74, 13, NULL, NULL, NULL, NULL),
	(12, 74, 14, NULL, NULL, NULL, NULL),
	(13, 74, 15, NULL, NULL, NULL, NULL),
	(14, 74, 16, NULL, NULL, NULL, NULL),
	(15, 74, 17, NULL, NULL, NULL, NULL),
	(16, 74, 18, NULL, NULL, NULL, NULL),
	(17, 74, 19, NULL, NULL, NULL, NULL),
	(18, 74, 20, NULL, NULL, NULL, NULL),
	(19, 74, 21, NULL, NULL, NULL, NULL),
	(20, 74, 22, 17, 15, 18, 13),
	(21, 74, 23, NULL, NULL, NULL, NULL),
	(22, 74, 24, NULL, NULL, NULL, NULL),
	(23, 74, 25, NULL, NULL, NULL, NULL),
	(24, 74, 26, NULL, NULL, NULL, NULL),
	(25, 74, 27, NULL, NULL, NULL, NULL),
	(26, 74, 28, NULL, NULL, NULL, NULL),
	(27, 74, 29, NULL, NULL, NULL, NULL),
	(28, 74, 30, NULL, NULL, NULL, NULL),
	(29, 74, 31, NULL, NULL, NULL, NULL),
	(30, 74, 32, NULL, NULL, NULL, NULL),
	(31, 74, 33, NULL, NULL, NULL, NULL),
	(32, 74, 34, NULL, NULL, NULL, NULL),
	(33, 74, 35, NULL, NULL, NULL, NULL),
	(34, 74, 36, NULL, NULL, NULL, NULL),
	(35, 74, 37, NULL, NULL, NULL, NULL),
	(36, 74, 38, NULL, NULL, NULL, NULL),
	(37, 74, 39, NULL, NULL, NULL, NULL),
	(38, 74, 40, NULL, NULL, NULL, NULL),
	(39, 74, 41, NULL, NULL, NULL, NULL),
	(40, 74, 42, NULL, NULL, NULL, NULL),
	(41, 74, 43, NULL, NULL, NULL, NULL),
	(42, 74, 44, NULL, NULL, NULL, NULL),
	(43, 74, 45, NULL, NULL, NULL, NULL);

-- Volcando estructura para tabla arc.autoevaluacion
DROP TABLE IF EXISTS `autoevaluacion`;
CREATE TABLE IF NOT EXISTS `autoevaluacion` (
  `idAutoevaluacion` int(11) NOT NULL AUTO_INCREMENT,
  `idEvidencia_FK` int(11) NOT NULL,
  `idUsuario_FK` int(11) NOT NULL,
  `idAsigEv_FK1` int(11) DEFAULT NULL,
  `idAsigEv_FK2` int(11) DEFAULT NULL,
  `idAsigEv_FK3` int(11) DEFAULT NULL,
  `idAsigEv_FK4` int(11) DEFAULT NULL,
  `calificacion1` decimal(10,6) DEFAULT 0.000000,
  `calificacion2` decimal(10,6) DEFAULT 0.000000,
  `calificacion3` decimal(10,6) DEFAULT 0.000000,
  `calificacion4` int(11) DEFAULT NULL,
  `porcentajeCalf1` int(11) DEFAULT NULL,
  `porcentajeCalf2` int(11) DEFAULT NULL,
  `porcentajeCalf3` int(11) DEFAULT NULL,
  `porcentajeCalf4` int(11) DEFAULT NULL,
  `promedio` decimal(10,3) DEFAULT NULL,
  `porcentajePromedio` int(11) DEFAULT NULL,
  PRIMARY KEY (`idAutoevaluacion`),
  KEY `FK_autoevaluacion_usuarios` (`idAsigEv_FK1`),
  KEY `FK_autoevaluacion_usuarios_2` (`idAsigEv_FK2`),
  KEY `FK_autoevaluacion_usuarios_3` (`idAsigEv_FK3`),
  KEY `FK_autoevaluacion_evidencias` (`idEvidencia_FK`),
  KEY `FK_autoevaluacion_asignacion` (`idUsuario_FK`) USING BTREE,
  KEY `FK_autoevaluacion_usuarios_5` (`idAsigEv_FK4`),
  CONSTRAINT `FK_autoevaluacion_evidencias` FOREIGN KEY (`idEvidencia_FK`) REFERENCES `evidencias` (`idEvidencia`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `FK_autoevaluacion_usuarios` FOREIGN KEY (`idUsuario_FK`) REFERENCES `usuarios` (`idUsuarios`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `FK_autoevaluacion_usuarios_2` FOREIGN KEY (`idAsigEv_FK1`) REFERENCES `usuarios` (`idUsuarios`) ON UPDATE CASCADE,
  CONSTRAINT `FK_autoevaluacion_usuarios_3` FOREIGN KEY (`idAsigEv_FK2`) REFERENCES `usuarios` (`idUsuarios`) ON UPDATE CASCADE,
  CONSTRAINT `FK_autoevaluacion_usuarios_4` FOREIGN KEY (`idAsigEv_FK3`) REFERENCES `usuarios` (`idUsuarios`) ON UPDATE CASCADE,
  CONSTRAINT `FK_autoevaluacion_usuarios_5` FOREIGN KEY (`idAsigEv_FK4`) REFERENCES `usuarios` (`idUsuarios`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=46 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla arc.autoevaluacion: ~41 rows (aproximadamente)
REPLACE INTO `autoevaluacion` (`idAutoevaluacion`, `idEvidencia_FK`, `idUsuario_FK`, `idAsigEv_FK1`, `idAsigEv_FK2`, `idAsigEv_FK3`, `idAsigEv_FK4`, `calificacion1`, `calificacion2`, `calificacion3`, `calificacion4`, `porcentajeCalf1`, `porcentajeCalf2`, `porcentajeCalf3`, `porcentajeCalf4`, `promedio`, `porcentajePromedio`) VALUES
	(5, 5, 74, NULL, NULL, NULL, NULL, 3.200000, 0.000000, 0.000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(6, 6, 74, NULL, NULL, NULL, NULL, 0.000000, 0.000000, 5.000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(7, 7, 74, NULL, NULL, NULL, NULL, 4.300000, 0.000000, 0.000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(8, 8, 74, NULL, NULL, NULL, NULL, 0.000000, 0.000000, 0.000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(9, 9, 74, NULL, NULL, NULL, NULL, 0.000000, 0.000000, 0.000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(10, 10, 74, NULL, NULL, NULL, NULL, 0.000000, 0.000000, 0.000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(11, 11, 74, NULL, NULL, NULL, NULL, 0.000000, 0.000000, 0.000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(12, 12, 74, NULL, NULL, NULL, NULL, 0.000000, 0.000000, 0.000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(13, 13, 74, NULL, NULL, NULL, NULL, 0.000000, 0.000000, 0.000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(14, 14, 74, NULL, NULL, NULL, NULL, 0.000000, 0.000000, 0.000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(15, 15, 74, NULL, NULL, NULL, NULL, 0.000000, 0.000000, 0.000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(16, 16, 74, NULL, NULL, NULL, NULL, 0.000000, 0.000000, 0.000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(17, 17, 74, NULL, NULL, NULL, NULL, 0.000000, 0.000000, 0.000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(18, 18, 74, NULL, NULL, NULL, NULL, 0.000000, 0.000000, 0.000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(19, 19, 74, NULL, NULL, NULL, NULL, 0.000000, 0.000000, 0.000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(20, 20, 74, NULL, NULL, NULL, NULL, 0.000000, 0.000000, 0.000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(21, 21, 74, NULL, NULL, NULL, NULL, 0.000000, 0.000000, 0.000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(22, 22, 74, NULL, NULL, NULL, NULL, 0.000000, 0.000000, 0.000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(23, 23, 74, NULL, NULL, NULL, NULL, 0.000000, 0.000000, 0.000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(24, 24, 74, NULL, NULL, NULL, NULL, 0.000000, 0.000000, 0.000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(25, 25, 74, NULL, NULL, NULL, NULL, 0.000000, 0.000000, 0.000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(26, 26, 74, NULL, NULL, NULL, NULL, 0.000000, 0.000000, 0.000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(27, 27, 74, NULL, NULL, NULL, NULL, 0.000000, 0.000000, 0.000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(28, 28, 74, NULL, NULL, NULL, NULL, 0.000000, 0.000000, 0.000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(29, 29, 74, NULL, NULL, NULL, NULL, 0.000000, 0.000000, 0.000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(30, 30, 74, NULL, NULL, NULL, NULL, 0.000000, 0.000000, 0.000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(31, 31, 74, NULL, NULL, NULL, NULL, 0.000000, 0.000000, 0.000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(32, 32, 74, NULL, NULL, NULL, NULL, 0.000000, 0.000000, 0.000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(33, 33, 74, NULL, NULL, NULL, NULL, 0.000000, 0.000000, 0.000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(34, 34, 74, NULL, NULL, NULL, NULL, 0.000000, 0.000000, 0.000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(35, 35, 74, NULL, NULL, NULL, NULL, 0.000000, 0.000000, 0.000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(36, 36, 74, NULL, NULL, NULL, NULL, 0.000000, 0.000000, 0.000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(37, 37, 74, NULL, NULL, NULL, NULL, 0.000000, 0.000000, 0.000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(38, 38, 74, NULL, NULL, NULL, NULL, 0.000000, 0.000000, 0.000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(39, 39, 74, NULL, NULL, NULL, NULL, 0.000000, 0.000000, 0.000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(40, 40, 74, NULL, NULL, NULL, NULL, 0.000000, 0.000000, 0.000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(41, 41, 74, NULL, NULL, NULL, NULL, 0.000000, 0.000000, 0.000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(42, 42, 74, NULL, NULL, NULL, NULL, 0.000000, 0.000000, 0.000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(43, 43, 74, NULL, NULL, NULL, NULL, 0.000000, 0.000000, 0.000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(44, 44, 74, NULL, NULL, NULL, NULL, 0.000000, 0.000000, 0.000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(45, 45, 74, NULL, NULL, NULL, NULL, 0.000000, 0.000000, 0.000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- Volcando estructura para tabla arc.autoevaluacionfinal
DROP TABLE IF EXISTS `autoevaluacionfinal`;
CREATE TABLE IF NOT EXISTS `autoevaluacionfinal` (
  `idFinal` int(11) NOT NULL AUTO_INCREMENT,
  `idRegistro_FK` int(11) NOT NULL,
  `notaFinal` decimal(10,6) DEFAULT NULL,
  `porcentajeFinal` int(11) DEFAULT NULL,
  `observacion` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`idFinal`),
  KEY `FK_autoevaluacionfinal_programa` (`idRegistro_FK`) USING BTREE,
  CONSTRAINT `FK_autoevaluacionfinal_registrocalificado` FOREIGN KEY (`idRegistro_FK`) REFERENCES `registrocalificado` (`idCalificado`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla arc.autoevaluacionfinal: ~0 rows (aproximadamente)

-- Volcando estructura para tabla arc.centrosformacion
DROP TABLE IF EXISTS `centrosformacion`;
CREATE TABLE IF NOT EXISTS `centrosformacion` (
  `idCentroF` int(11) NOT NULL AUTO_INCREMENT,
  `nombreCentroF` varchar(200) NOT NULL DEFAULT '',
  `idRegional_FK` int(11) NOT NULL,
  `idDireccion_FK` int(11) NOT NULL,
  PRIMARY KEY (`idCentroF`),
  KEY `FK_centros formacion_regionales` (`idRegional_FK`),
  KEY `FK_centrosformacion_direcciongeneral` (`idDireccion_FK`),
  CONSTRAINT `FK_centrosformacion_direcciongeneral` FOREIGN KEY (`idDireccion_FK`) REFERENCES `direcciongeneral` (`idDireccion`),
  CONSTRAINT `FK_centrosformacion_regionales` FOREIGN KEY (`idRegional_FK`) REFERENCES `regionales` (`idRegional`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla arc.centrosformacion: ~3 rows (aproximadamente)
REPLACE INTO `centrosformacion` (`idCentroF`, `nombreCentroF`, `idRegional_FK`, `idDireccion_FK`) VALUES
	(1, 'centro agropecuario', 0, 0),
	(2, 'Centro de Comercio y Servicios', 0, 0),
	(3, 'Centro de Teleinformática y Producción Industrial', 0, 0);

-- Volcando estructura para tabla arc.condicion
DROP TABLE IF EXISTS `condicion`;
CREATE TABLE IF NOT EXISTS `condicion` (
  `idCondicion` int(11) NOT NULL AUTO_INCREMENT,
  `nombreCondicion` varchar(200) NOT NULL,
  `valorTotal` decimal(10,4) DEFAULT NULL,
  `valorPorcentaje` int(11) DEFAULT NULL,
  PRIMARY KEY (`idCondicion`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla arc.condicion: ~9 rows (aproximadamente)
REPLACE INTO `condicion` (`idCondicion`, `nombreCondicion`, `valorTotal`, `valorPorcentaje`) VALUES
	(1, 'denominacion', NULL, NULL),
	(2, 'Justificacion', NULL, NULL),
	(3, 'Aspectos Curriculares', NULL, NULL),
	(4, 'Organización de actividades académicas y Proceso Formativo', NULL, NULL),
	(5, 'Investigación innovación y/o creación artística y cultural.', NULL, NULL),
	(6, 'Relación con el sector externo', NULL, NULL),
	(7, 'Instructores', NULL, NULL),
	(8, 'Medios Educativos', NULL, NULL),
	(9, 'Infraestructura física y tecnológica', NULL, NULL);

-- Volcando estructura para tabla arc.direcciongeneral
DROP TABLE IF EXISTS `direcciongeneral`;
CREATE TABLE IF NOT EXISTS `direcciongeneral` (
  `idDireccion` int(11) NOT NULL AUTO_INCREMENT,
  `nombreDireccion` varchar(200) NOT NULL,
  `correo` varchar(200) NOT NULL,
  `numero` int(11) NOT NULL,
  PRIMARY KEY (`idDireccion`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla arc.direcciongeneral: ~2 rows (aproximadamente)
REPLACE INTO `direcciongeneral` (`idDireccion`, `nombreDireccion`, `correo`, `numero`) VALUES
	(2, 'DIRECCION GENERAL', '', 0);

-- Volcando estructura para tabla arc.evidencias
DROP TABLE IF EXISTS `evidencias`;
CREATE TABLE IF NOT EXISTS `evidencias` (
  `idEvidencia` int(11) NOT NULL AUTO_INCREMENT,
  `idItem_FK` int(11) NOT NULL,
  `idRegistro_FK` int(11) NOT NULL,
  `idRenovacion_FK` int(11) DEFAULT NULL,
  `idAsig_FK` int(11) DEFAULT NULL,
  `evidencia1` varchar(50) DEFAULT NULL,
  `evidencia2` varchar(50) DEFAULT NULL,
  `evidencia3` varchar(50) DEFAULT NULL,
  `evidencia4` varchar(50) DEFAULT NULL,
  `evidencia5` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`idEvidencia`),
  KEY `FK_evidencias_items` (`idItem_FK`),
  KEY `FK_evidencias_programa` (`idRegistro_FK`),
  KEY `FK_evidencias_asignacion` (`idAsig_FK`),
  KEY `FK_evidencias_renovacion` (`idRenovacion_FK`),
  CONSTRAINT `FK_evidencias_asignacion` FOREIGN KEY (`idAsig_FK`) REFERENCES `asignacion` (`idAsignacion`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `FK_evidencias_items` FOREIGN KEY (`idItem_FK`) REFERENCES `items` (`idItems`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `FK_evidencias_programa` FOREIGN KEY (`idRegistro_FK`) REFERENCES `programa` (`idRegistro`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `FK_evidencias_renovacion` FOREIGN KEY (`idRenovacion_FK`) REFERENCES `renovacion` (`idRenovacion`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=46 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla arc.evidencias: ~41 rows (aproximadamente)
REPLACE INTO `evidencias` (`idEvidencia`, `idItem_FK`, `idRegistro_FK`, `idRenovacion_FK`, `idAsig_FK`, `evidencia1`, `evidencia2`, `evidencia3`, `evidencia4`, `evidencia5`) VALUES
	(5, 1, 1, NULL, NULL, 'pdf', 'doc', 'pdf', 'mp4', 'png'),
	(6, 2, 1, NULL, NULL, 'doc', 'pdf', NULL, NULL, NULL),
	(7, 3, 1, NULL, NULL, 'mp4', 'pdf', NULL, NULL, NULL),
	(8, 4, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(9, 5, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(10, 6, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(11, 7, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(12, 8, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(13, 9, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(14, 10, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(15, 11, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(16, 12, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(17, 13, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(18, 14, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(19, 15, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(20, 16, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(21, 17, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(22, 18, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(23, 19, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(24, 20, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(25, 21, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(26, 22, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(27, 23, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(28, 24, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(29, 25, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(30, 26, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(31, 27, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(32, 28, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(33, 29, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(34, 30, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(35, 31, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(36, 32, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(37, 33, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(38, 34, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(39, 35, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(40, 36, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(41, 37, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(42, 38, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(43, 39, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(44, 40, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(45, 41, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- Volcando estructura para tabla arc.items
DROP TABLE IF EXISTS `items`;
CREATE TABLE IF NOT EXISTS `items` (
  `idItems` int(11) NOT NULL AUTO_INCREMENT,
  `idDireccion_FK` int(11) NOT NULL,
  `idcondicion_FK` int(11) NOT NULL,
  `nombreItem` varchar(200) NOT NULL,
  PRIMARY KEY (`idItems`),
  KEY `FK_items_condicion` (`idcondicion_FK`),
  KEY `FK_items_direcciongeneral` (`idDireccion_FK`),
  CONSTRAINT `FK_items_condicion` FOREIGN KEY (`idcondicion_FK`) REFERENCES `condicion` (`idCondicion`) ON UPDATE CASCADE,
  CONSTRAINT `FK_items_direcciongeneral` FOREIGN KEY (`idDireccion_FK`) REFERENCES `direcciongeneral` (`idDireccion`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=42 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla arc.items: ~41 rows (aproximadamente)
REPLACE INTO `items` (`idItems`, `idDireccion_FK`, `idcondicion_FK`, `nombreItem`) VALUES
	(1, 2, 1, 'Documento de Análisis de la vigencia de la correlación y correspondencia de la denominación'),
	(2, 2, 2, 'Documento de Análisis que contenga los siguientes elementos:'),
	(3, 2, 2, 'Documento de Análisis que contega la Empleabilidad de los egresados del programa.'),
	(4, 2, 2, 'Documento que contenga el análisis de la Matriz de pertinencia asociada al programa de formación. '),
	(5, 2, 3, 'Evidencia que soporte la participación de aprendices e instructores en eventos internacionales'),
	(6, 2, 3, 'Soportes del vínculo con el sector productivo teniendo en cuenta la etapa Lectiva y productiva del programa de formación.'),
	(7, 2, 3, 'Soportes de capacitaciones o formación en pedagogía que hayan recibido los instructores del programa.'),
	(8, 2, 3, 'Soporte de Productos de innovación pedagógica y didáctica del equipo ejecutor del programa'),
	(9, 2, 3, 'Acto administrativo de conformación del equipo pedagógico del centro de formación y las respectivas actas de reunión periódicas.'),
	(10, 2, 3, 'Evidencia actualizada de conceptualización teórica y epistemológica del programa.'),
	(11, 2, 3, ' Seguimiento y evaluación etapa productiva (GFPI-F-023) de aprendices del programa.'),
	(12, 2, 3, 'Lista de verificación aplicación de la ejecución de la Formación (GFPI-F- 025) y/o documentos'),
	(13, 2, 3, 'Reporte Juicios Evaluativos (Sofia Plus) del programa de formación.'),
	(14, 2, 3, 'Actas generadas de equipo Ejecutor del programa.'),
	(15, 2, 3, 'Acta de cierre de la formación (revisión y pertinencia, deserción, diseño de programa) '),
	(16, 2, 3, 'Actas de Comité de evaluación y seguimiento de aprendices del programa de formación.'),
	(17, 2, 3, 'Planes de mejoramiento de aprendices del programa.'),
	(18, 2, 4, 'Documento que de cuenta de la correlación de las horas del programa de formación'),
	(19, 2, 4, 'Planeación Pedagógica del Programa'),
	(20, 2, 4, 'Evidencia de la Organización de actividades en LMS, en concordancia con la planeación pedagógica y modalidad del programa.'),
	(21, 2, 5, 'Soporte que el programa imparte la competencia relacionada con Investigación e innovación.'),
	(22, 2, 5, 'Soporte de capacitación y/o trasferencia de conocimiento en investigación a instructores del programa de formación'),
	(23, 2, 5, 'Evidencia que contenga: 1). Soporte del grupo de investigación y las líneas de investigacion asociadas al programa Formación'),
	(24, 2, 5, 'Reporte de la asignación de horas a instructores para investigación en el programa de Formación.'),
	(25, 2, 5, 'Evidencia que contenga: 1). Reporte de los proyectos de investigación del Centro de Formación asociados al programa.'),
	(26, 2, 6, '* Acuerdos y /o Alianzas para el desarrollo del programa de formación '),
	(27, 2, 6, '*Reporte de proyectos presentados por aprendices y/o egresados del programa de formacion a Fondo emprender'),
	(28, 2, 6, 'Proyectos desarrollados articulados con el Sector externo (Investigación, Productivos, otros)                                                       '),
	(29, 2, 6, 'Soportes del vínculo con el sector productivo en las diferentes etapas (Lectiva- productiva)'),
	(30, 2, 7, 'Plantilla de Instructores - Incluyendo las horas de  dedicación al  programa'),
	(31, 2, 7, 'Anexo 2 Plan de contratación del periodo de Autoevaluación (inicial de cada vigencia)'),
	(32, 2, 7, 'Reporte de contratos del sistema de información de contratistas.'),
	(33, 2, 7, 'Evidencias de Talento Humano que contenga:'),
	(34, 2, 7, 'Informe de capacitaciones o formación en pedagogía técnica y trasversal que hayan recibido los instructores del programa (ENI)'),
	(35, 2, 7, 'Evidencia que contenga:'),
	(36, 2, 8, 'Plantilla validación medios Educativos del programa'),
	(37, 2, 8, 'Plan de mantenimiento, actualización y reposición de los medios educativos.'),
	(38, 2, 8, 'Informe de biblioteca que contenga capacitación y estadísticas de los aprendices e instructores '),
	(39, 2, 9, 'Evidencia que contenga: 1. Fichas técnicas de los ambientes de formación'),
	(40, 2, 9, 'Plantilla de infraestructura del programa de formación.'),
	(41, 2, 9, 'Descripción de la infraestructura tecnológica por parte del operador de servicios tecnológicos.');

-- Volcando estructura para tabla arc.municipios
DROP TABLE IF EXISTS `municipios`;
CREATE TABLE IF NOT EXISTS `municipios` (
  `idMuni` int(11) NOT NULL AUTO_INCREMENT,
  `nombreMuni` varchar(200) NOT NULL,
  `idRegional_FK` int(11) NOT NULL,
  PRIMARY KEY (`idMuni`) USING BTREE,
  KEY `FK_municipios_regionales` (`idRegional_FK`),
  CONSTRAINT `FK_municipios_regionales` FOREIGN KEY (`idRegional_FK`) REFERENCES `regionales` (`idRegional`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla arc.municipios: ~0 rows (aproximadamente)

-- Volcando estructura para tabla arc.programa
DROP TABLE IF EXISTS `programa`;
CREATE TABLE IF NOT EXISTS `programa` (
  `idRegistro` int(11) NOT NULL AUTO_INCREMENT,
  `idDireccion_FK` int(11) NOT NULL,
  `centroRegistro_FK` int(11) NOT NULL,
  `idArea_FK` int(11) DEFAULT NULL,
  `nombreRegistro` varchar(200) NOT NULL,
  `codigoRegistro` varchar(200) NOT NULL,
  `version` int(50) NOT NULL,
  `formacion` enum('Tecnologo') NOT NULL,
  `modalidad` enum('Presencial','Virtual') NOT NULL,
  `mesesDuracion` int(50) NOT NULL,
  `fechainicio` date NOT NULL,
  `fechafinalizacion` date NOT NULL,
  `vigencia` enum('Activo') NOT NULL,
  PRIMARY KEY (`idRegistro`),
  KEY `FK_registroprograma_centros formacion` (`centroRegistro_FK`),
  KEY `FK_programa_direcciongeneral` (`idDireccion_FK`),
  KEY `FK_programa_areas` (`idArea_FK`),
  CONSTRAINT `FK_programa_areas` FOREIGN KEY (`idArea_FK`) REFERENCES `areas` (`idArea`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `FK_programa_centrosformacion` FOREIGN KEY (`centroRegistro_FK`) REFERENCES `centrosformacion` (`idCentroF`),
  CONSTRAINT `FK_programa_direcciongeneral` FOREIGN KEY (`idDireccion_FK`) REFERENCES `direcciongeneral` (`idDireccion`)
) ENGINE=InnoDB AUTO_INCREMENT=169 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla arc.programa: ~0 rows (aproximadamente)
REPLACE INTO `programa` (`idRegistro`, `idDireccion_FK`, `centroRegistro_FK`, `idArea_FK`, `nombreRegistro`, `codigoRegistro`, `version`, `formacion`, `modalidad`, `mesesDuracion`, `fechainicio`, `fechafinalizacion`, `vigencia`) VALUES
	(1, 2, 1, 1, 'ADSO', '111', 1, 'Tecnologo', 'Presencial', 36, '0000-00-00', '0000-00-00', 'Activo');

-- Volcando estructura para tabla arc.regionales
DROP TABLE IF EXISTS `regionales`;
CREATE TABLE IF NOT EXISTS `regionales` (
  `idRegional` int(11) NOT NULL AUTO_INCREMENT,
  `nombreRegional` varchar(50) NOT NULL,
  `idmuni_FK` int(11) DEFAULT NULL,
  `idDireccion_FK` int(11) NOT NULL,
  PRIMARY KEY (`idRegional`),
  KEY `FK_regionales_municipios` (`idmuni_FK`),
  KEY `FK_regionales_direcciongeneral` (`idDireccion_FK`),
  CONSTRAINT `FK_regionales_direcciongeneral` FOREIGN KEY (`idDireccion_FK`) REFERENCES `direcciongeneral` (`idDireccion`),
  CONSTRAINT `FK_regionales_municipios` FOREIGN KEY (`idmuni_FK`) REFERENCES `municipios` (`idMuni`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla arc.regionales: ~0 rows (aproximadamente)
REPLACE INTO `regionales` (`idRegional`, `nombreRegional`, `idmuni_FK`, `idDireccion_FK`) VALUES
	(1, 'CAUCA', NULL, 0);

-- Volcando estructura para tabla arc.registrocalificado
DROP TABLE IF EXISTS `registrocalificado`;
CREATE TABLE IF NOT EXISTS `registrocalificado` (
  `idCalificado` int(11) NOT NULL AUTO_INCREMENT,
  `acta` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `fechaInicio` date NOT NULL,
  `fechaFinal` date DEFAULT NULL,
  `fechaRN` date DEFAULT NULL,
  `fechaAV1` date DEFAULT NULL,
  `fechaAV2` date DEFAULT NULL,
  PRIMARY KEY (`idCalificado`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla arc.registrocalificado: ~7 rows (aproximadamente)
REPLACE INTO `registrocalificado` (`idCalificado`, `acta`, `fechaInicio`, `fechaFinal`, `fechaRN`, `fechaAV1`, `fechaAV2`) VALUES
	(1, 'pdf', '0000-00-00', '0000-00-00', NULL, '0000-00-00', '0000-00-00'),
	(2, 'pdf', '2006-12-02', '0000-00-00', NULL, '0000-00-00', '0000-00-00'),
	(3, 'pdf', '2006-12-02', '0000-00-00', NULL, '0000-00-00', '0000-00-00'),
	(4, 'pdf', '2006-12-02', NULL, NULL, NULL, NULL),
	(5, 'doc', '2023-02-12', NULL, NULL, NULL, NULL),
	(6, 'doc', '2020-04-23', '2027-04-23', '2026-04-21', '2022-10-23', '2025-04-23'),
	(7, '112', '2020-08-29', '2027-08-29', '2026-08-27', '2023-02-28', '2025-08-29');

-- Volcando estructura para tabla arc.renovacion
DROP TABLE IF EXISTS `renovacion`;
CREATE TABLE IF NOT EXISTS `renovacion` (
  `idRenovacion` int(11) NOT NULL AUTO_INCREMENT,
  `idRegistro_FK` int(11) DEFAULT NULL,
  `tipoAutoevaluacion` enum('Primera','Segunda') DEFAULT NULL,
  `fechaInicio` date DEFAULT NULL,
  `fechaCreacion` datetime DEFAULT NULL,
  `estado` enum('Activa','Finalizada','Cancelada') DEFAULT 'Activa',
  PRIMARY KEY (`idRenovacion`),
  KEY `FK_renovacion_registrocalificado` (`idRegistro_FK`),
  CONSTRAINT `FK_renovacion_registrocalificado` FOREIGN KEY (`idRegistro_FK`) REFERENCES `registrocalificado` (`idCalificado`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla arc.renovacion: ~0 rows (aproximadamente)

-- Volcando estructura para tabla arc.rolsena
DROP TABLE IF EXISTS `rolsena`;
CREATE TABLE IF NOT EXISTS `rolsena` (
  `idrolsena` int(11) NOT NULL AUTO_INCREMENT,
  `nombreSena` varchar(50) NOT NULL,
  PRIMARY KEY (`idrolsena`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla arc.rolsena: ~18 rows (aproximadamente)
REPLACE INTO `rolsena` (`idrolsena`, `nombreSena`) VALUES
	(1, 'Aseguramiento de calidad'),
	(2, 'Instructor'),
	(3, 'Coordinador Academico'),
	(4, 'Dinamizador Planeacion'),
	(5, 'Egresado'),
	(6, 'Aprendiz'),
	(7, 'Subdirector'),
	(8, 'Instructor SENNOVA'),
	(9, 'Equipo Pedagogico'),
	(10, 'ENI'),
	(11, 'Bienestar al Aprendiz'),
	(12, 'Coordinador de Formacion'),
	(13, 'Profesional Diseño Curricular'),
	(14, 'Lider Etapa Productiva'),
	(15, 'Dinamizador SENNOVA'),
	(16, 'Profesional de Emprendimiento'),
	(17, 'Coordinador de Administracion'),
	(18, 'Dinamizador SIGA');

-- Volcando estructura para tabla arc.usuarios
DROP TABLE IF EXISTS `usuarios`;
CREATE TABLE IF NOT EXISTS `usuarios` (
  `idUsuarios` int(11) NOT NULL AUTO_INCREMENT,
  `nombreUsuario` varchar(200) NOT NULL,
  `apellidoUsuario` varchar(200) NOT NULL,
  `correoUsuario` varchar(200) NOT NULL,
  `tipoDocumentoU` enum('TI','CC','LM','PSP','CEXT') NOT NULL,
  `numeroDocumentoU` varchar(200) NOT NULL,
  `idRegional_FK` int(11) NOT NULL,
  `centroUsuario_FK` int(11) NOT NULL,
  `idRol_FK` int(11) NOT NULL,
  `claveUsuario` varchar(200) NOT NULL,
  `estadoUsuario` enum('activo','inactivo') NOT NULL,
  PRIMARY KEY (`idUsuarios`),
  KEY `FK_usuarios_centros formacion` (`centroUsuario_FK`),
  KEY `FK_usuarios_regionales` (`idRegional_FK`),
  KEY `FK_usuarios_rolsena` (`idRol_FK`) USING BTREE,
  CONSTRAINT `FK_usuarios_centrosformacion` FOREIGN KEY (`centroUsuario_FK`) REFERENCES `centrosformacion` (`idCentroF`) ON UPDATE CASCADE,
  CONSTRAINT `FK_usuarios_regionales` FOREIGN KEY (`idRegional_FK`) REFERENCES `regionales` (`idRegional`) ON UPDATE CASCADE,
  CONSTRAINT `FK_usuarios_rolsena` FOREIGN KEY (`idRol_FK`) REFERENCES `rolsena` (`idrolsena`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=80 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla arc.usuarios: ~6 rows (aproximadamente)
REPLACE INTO `usuarios` (`idUsuarios`, `nombreUsuario`, `apellidoUsuario`, `correoUsuario`, `tipoDocumentoU`, `numeroDocumentoU`, `idRegional_FK`, `centroUsuario_FK`, `idRol_FK`, `claveUsuario`, `estadoUsuario`) VALUES
	(74, 'stiven', 'martinez', 'stiven@gmail.com', 'CC', '1029600621', 1, 1, 1, '5994471abb01112afcc18159f6cc74b4f511b99806da59b3caf5a9c173cacfc5', 'activo'),
	(75, 'stiven', 'gomez', 'gomez@soysena.edu.co', 'CC', '10296000', 1, 3, 1, '5994471abb01112afcc18159f6cc74b4f511b99806da59b3caf5a9c173cacfc5', 'activo'),
	(76, 'anyi', 'taimal', 'anyi@gmail.com', 'CC', '111111', 1, 1, 1, '5994471abb01112afcc18159f6cc74b4f511b99806da59b3caf5a9c173cacfc5', 'activo'),
	(77, 'stiven', 'martinez', 'stiven@soy.sena.edu.co', 'CC', '1029600621', 1, 1, 1, '5994471abb01112afcc18159f6cc74b4f511b99806da59b3caf5a9c173cacfc5', 'activo'),
	(78, 'karem', 'vasquez', 'karem@soy.sena.edu.co', 'CC', '122345', 1, 1, 1, '5994471abb01112afcc18159f6cc74b4f511b99806da59b3caf5a9c173cacfc5', 'activo'),
	(79, 'tomas', 'torres', 'tomas@soy.sena.edu.co', 'CC', '10222', 1, 1, 3, '5994471abb01112afcc18159f6cc74b4f511b99806da59b3caf5a9c173cacfc5', 'activo');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
