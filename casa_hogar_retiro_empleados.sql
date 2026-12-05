-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: casa_hogar_retiro
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Modulo de gestion de personal `empleados`
--

DROP TABLE IF EXISTS `empleados`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `empleados` (
  `id_empleado` int NOT NULL AUTO_INCREMENT,
  `nombres` varchar(100) NOT NULL,
  `apellidos` varchar(100) NOT NULL,
  `documento` varchar(20) NOT NULL,
  `cargo` varchar(80) NOT NULL,
  `area` varchar(80) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `correo` varchar(100) DEFAULT NULL,
  `fecha_contratacion` date DEFAULT NULL,
  `turno` enum('Mañana','Tarde','Noche','Rotativo') DEFAULT 'Mañana',
  `estado` enum('Activo','Inactivo') DEFAULT 'Activo',
  `fecha_registro` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_empleado`),
  UNIQUE KEY `documento` (`documento`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Respaldo de datos de `empleados`
--

LOCK TABLES `empleados` WRITE;
/*!40000 ALTER TABLE `empleados` DISABLE KEYS */;
INSERT INTO `empleados` VALUES (1,'Laura','Martínez','EMP1001','Enfermera','Enfermería','3001112233','laura@gmail.com','2025-03-10','Mañana','Activo','2026-11-29 02:23:03'),(2,'Carlos','Rodríguez','EMP1002','Cuidador','Atención al residente','3002223344','carlos@example.com','2025-04-15','Tarde','Activo','2026-11-29 02:23:03'),(3,'Marta','Gómez','EMP1003','Auxiliar administrativa','Administración','3003334455','marta@example.com','2025-05-20','Mañana','Activo','2026-11-29 02:23:03');
/*!40000 ALTER TABLE `empleados` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-28 21:25:56
CREATE DATABASE IF NOT EXISTS centro_asistencial
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE centro_asistencial;

-- 1. Tabla de residentes (datos personales y contacto de emergencia)
CREATE TABLE residentes (
    id_residente INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    tipo_documento ENUM('CC', 'CE', 'PA', 'TI') NOT NULL DEFAULT 'CC',
    numero_documento VARCHAR(20) NOT NULL UNIQUE,
    nombres VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    genero ENUM('M', 'F', 'Otro') NOT NULL,
    telefono VARCHAR(20) NULL,
    correo_electronico VARCHAR(120) NULL,
    direccion_residencia VARCHAR(200) NOT NULL,
    contacto_emergencia_nombre VARCHAR(120) NOT NULL,
    contacto_emergencia_telefono VARCHAR(20) NOT NULL,
    fecha_ingreso DATE NOT NULL,
    estado ENUM('Activo', 'Inactivo', 'Egresado') NOT NULL DEFAULT 'Activo',
    creado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actualizado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_residente_nombre (apellidos, nombres)
) ENGINE=InnoDB;

-- 2. Tabla de historial medico vinculada a residentes
CREATE TABLE historial_medico (
    id_historial INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_residente INT UNSIGNED NOT NULL,
    fecha_consulta DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    motivo_consulta VARCHAR(255) NOT NULL,
    diagnostico TEXT NOT NULL,
    codigo_cie10 VARCHAR(10) NULL,
    tratamiento TEXT NOT NULL,
    medicamentos_recetados TEXT NULL,
    observaciones TEXT NULL,
    profesional_salud VARCHAR(120) NOT NULL,
    proxima_revision DATE NULL,
    creado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_historial_residente
        FOREIGN KEY (id_residente)
        REFERENCES residentes (id_residente)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    INDEX idx_historial_residente_fecha (id_residente, fecha_consulta)
) ENGINE=InnoDB;
CREATE DATABASE IF NOT EXISTS centro_asistencial
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE centro_asistencial;

-- 1. Tabla de residentes
CREATE TABLE IF NOT EXISTS residentes (
    id_residente INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    tipo_documento ENUM('CC', 'CE', 'PA', 'TI') NOT NULL DEFAULT 'CC',
    numero_documento VARCHAR(20) NOT NULL UNIQUE,
    nombres VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    genero ENUM('M', 'F', 'Otro') NOT NULL,
    telefono VARCHAR(20) NULL,
    correo_electronico VARCHAR(120) NULL,
    direccion_residencia VARCHAR(200) NOT NULL,
    contacto_emergencia_nombre VARCHAR(120) NOT NULL,
    contacto_emergencia_telefono VARCHAR(20) NOT NULL,
    fecha_ingreso DATE NOT NULL,
    estado ENUM('Activo', 'Inactivo', 'Egresado') NOT NULL DEFAULT 'Activo',
    creado_en TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_residente_nombre (apellidos, nombres),
    INDEX idx_residente_estado (estado)
) ENGINE=InnoDB;

-- 2. Tabla de historial medico vinculada a residentes
CREATE TABLE IF NOT EXISTS historial_medico (
    id_historial INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_residente INT UNSIGNED NOT NULL,
    fecha_consulta DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    motivo_consulta VARCHAR(255) NOT NULL,
    diagnostico TEXT NOT NULL,
    codigo_cie10 VARCHAR(10) NULL,
    tratamiento TEXT NOT NULL,
    medicamentos_recetados TEXT NULL,
    observaciones TEXT NULL,
    profesional_salud VARCHAR(120) NOT NULL,
    proxima_revision DATE NULL,
    creado_en TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_historial_residente
        FOREIGN KEY (id_residente)
        REFERENCES residentes (id_residente)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    INDEX idx_historial_residente_fecha (id_residente, fecha_consulta),
    INDEX idx_historial_fecha_consulta (fecha_consulta)
) ENGINE=InnoDB;
