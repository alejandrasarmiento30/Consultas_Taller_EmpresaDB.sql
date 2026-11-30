-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: empresadb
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
-- Table structure for table `departamento`
--

DROP TABLE IF EXISTS `departamento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `departamento` (
  `DeptID` int NOT NULL,
  `NombreDepto` varchar(80) NOT NULL,
  `Ubicacion` varchar(100) NOT NULL,
  PRIMARY KEY (`DeptID`),
  UNIQUE KEY `UQ_Departamento_Nombre` (`NombreDepto`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `departamento`
--

LOCK TABLES `departamento` WRITE;
/*!40000 ALTER TABLE `departamento` DISABLE KEYS */;
INSERT INTO `departamento` VALUES (1,'Recursos Humanos','Piso 2 - Edificio principal'),(2,'Tecnologia','Piso 3 - Edificio principal'),(3,'Finanzas','Piso 2 - Edificio principal'),(4,'Mercadeo','Piso 1 - Edificio principal'),(5,'Ventas','Sede comercial'),(6,'Operaciones','Centro logistico');
/*!40000 ALTER TABLE `departamento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `empleado`
--

DROP TABLE IF EXISTS `empleado`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `empleado` (
  `EmpID` int NOT NULL,
  `Nombre` varchar(60) NOT NULL,
  `Apellido` varchar(60) NOT NULL,
  `Edad` tinyint unsigned NOT NULL,
  `Salario` decimal(12,2) NOT NULL,
  `DeptID` int NOT NULL,
  PRIMARY KEY (`EmpID`),
  KEY `IX_Empleado_DeptID` (`DeptID`),
  CONSTRAINT `FK_Empleado_Departamento` FOREIGN KEY (`DeptID`) REFERENCES `departamento` (`DeptID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `CK_Empleado_Edad` CHECK ((`Edad` between 18 and 100)),
  CONSTRAINT `CK_Empleado_Salario` CHECK ((`Salario` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `empleado`
--

LOCK TABLES `empleado` WRITE;
/*!40000 ALTER TABLE `empleado` DISABLE KEYS */;
INSERT INTO `empleado` VALUES (101,'Laura','Gomez',29,3200000.00,1),(102,'Carlos','Ramirez',35,4500000.00,2),(103,'Andres','Martinez',27,3800000.00,2),(104,'Diana','Torres',41,5200000.00,3),(105,'Sofia','Herrera',31,4100000.00,4),(106,'Miguel','Castro',38,3600000.00,5),(107,'Valentina','Rojas',26,3000000.00,1),(108,'Jorge','Moreno',45,6100000.00,2),(109,'Camila','Diaz',33,4700000.00,3),(110,'Felipe','Ortiz',24,2800000.00,4),(111,'Natalia','Vargas',37,3900000.00,5),(112,'Daniel','Silva',30,3400000.00,6),(113,'Paula','Mendoza',28,3300000.00,1),(114,'Ricardo','Acosta',50,7200000.00,3),(115,'Mariana','Pineda',32,4400000.00,4),(116,'Sebastian','Navarro',22,2500000.00,6),(117,'Gabriela','Leon',39,5300000.00,2),(118,'Esteban','Cortes',34,4200000.00,5),(119,'Isabella','Reyes',25,3100000.00,6),(120,'Oscar','Fuentes',43,4900000.00,5);
/*!40000 ALTER TABLE `empleado` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-29 23:19:58
