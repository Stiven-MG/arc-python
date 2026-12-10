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

-- La exportación de datos fue deseleccionada.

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

-- La exportación de datos fue deseleccionada.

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
) ENGINE=InnoDB AUTO_INCREMENT=85 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- La exportación de datos fue deseleccionada.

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
  `calificacion4` decimal(10,6) DEFAULT NULL,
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
) ENGINE=InnoDB AUTO_INCREMENT=87 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- La exportación de datos fue deseleccionada.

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

-- La exportación de datos fue deseleccionada.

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

-- La exportación de datos fue deseleccionada.

-- Volcando estructura para tabla arc.condicion
DROP TABLE IF EXISTS `condicion`;
CREATE TABLE IF NOT EXISTS `condicion` (
  `idCondicion` int(11) NOT NULL AUTO_INCREMENT,
  `nombreCondicion` varchar(200) NOT NULL,
  `valorTotal` decimal(10,4) DEFAULT NULL,
  `valorPorcentaje` int(11) DEFAULT NULL,
  PRIMARY KEY (`idCondicion`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- La exportación de datos fue deseleccionada.

-- Volcando estructura para tabla arc.direcciongeneral
DROP TABLE IF EXISTS `direcciongeneral`;
CREATE TABLE IF NOT EXISTS `direcciongeneral` (
  `idDireccion` int(11) NOT NULL AUTO_INCREMENT,
  `nombreDireccion` varchar(200) NOT NULL,
  `correo` varchar(200) NOT NULL,
  `numero` int(11) NOT NULL,
  PRIMARY KEY (`idDireccion`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- La exportación de datos fue deseleccionada.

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
) ENGINE=InnoDB AUTO_INCREMENT=87 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- La exportación de datos fue deseleccionada.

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

-- La exportación de datos fue deseleccionada.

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

-- La exportación de datos fue deseleccionada.

-- Volcando estructura para tabla arc.programa
DROP TABLE IF EXISTS `programa`;
CREATE TABLE IF NOT EXISTS `programa` (
  `idRegistro` int(11) NOT NULL AUTO_INCREMENT,
  `idDireccion_FK` int(11) NOT NULL DEFAULT 1,
  `centroRegistro_FK` int(11) DEFAULT NULL,
  `idProgramaN_FK` int(11) DEFAULT NULL,
  `formacion` enum('Tecnologo') NOT NULL,
  `modalidad` enum('Presencial','Virtual') NOT NULL,
  `mesesDuracion` int(50) NOT NULL,
  `fechaInicio` date NOT NULL,
  `fechaFinal` date NOT NULL,
  `fechaRN` date DEFAULT NULL,
  `fechaAV1` date NOT NULL,
  `fechaAV2` date DEFAULT NULL,
  `circular` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`idRegistro`),
  KEY `FK_programa_direcciongeneral` (`idDireccion_FK`),
  KEY `FK_programa_centrosformacion` (`centroRegistro_FK`),
  KEY `FK_programa_programasnacional` (`idProgramaN_FK`),
  CONSTRAINT `FK_programa_centrosformacion` FOREIGN KEY (`centroRegistro_FK`) REFERENCES `centrosformacion` (`idCentroF`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `FK_programa_direcciongeneral` FOREIGN KEY (`idDireccion_FK`) REFERENCES `direcciongeneral` (`idDireccion`),
  CONSTRAINT `FK_programa_programasnacional` FOREIGN KEY (`idProgramaN_FK`) REFERENCES `programasnacional` (`idProgramaN`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- La exportación de datos fue deseleccionada.

-- Volcando estructura para tabla arc.programasnacional
DROP TABLE IF EXISTS `programasnacional`;
CREATE TABLE IF NOT EXISTS `programasnacional` (
  `idProgramaN` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  `codigo` int(11) DEFAULT NULL,
  `version` int(11) DEFAULT NULL,
  PRIMARY KEY (`idProgramaN`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- La exportación de datos fue deseleccionada.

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

-- La exportación de datos fue deseleccionada.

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

-- La exportación de datos fue deseleccionada.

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

-- La exportación de datos fue deseleccionada.

-- Volcando estructura para tabla arc.rolsena
DROP TABLE IF EXISTS `rolsena`;
CREATE TABLE IF NOT EXISTS `rolsena` (
  `idrolsena` int(11) NOT NULL AUTO_INCREMENT,
  `nombreSena` varchar(50) NOT NULL,
  PRIMARY KEY (`idrolsena`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- La exportación de datos fue deseleccionada.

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
) ENGINE=InnoDB AUTO_INCREMENT=82 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- La exportación de datos fue deseleccionada.

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
