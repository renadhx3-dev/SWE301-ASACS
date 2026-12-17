-- MySQL dump 10.13  Distrib 8.4.13, for Win64 (x86_64)
--
-- Host: localhost    Database: asacs
-- ------------------------------------------------------
-- Server version	8.4.13

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `asacs`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `asacs` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `asacs`;

--
-- Table structure for table `academicdepartment`
--

DROP TABLE IF EXISTS `academicdepartment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `academicdepartment` (
  `departmentId` varchar(50) NOT NULL,
  `name` varchar(100) NOT NULL,
  PRIMARY KEY (`departmentId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `academicdepartment`
--

LOCK TABLES `academicdepartment` WRITE;
/*!40000 ALTER TABLE `academicdepartment` DISABLE KEYS */;
INSERT INTO `academicdepartment` VALUES ('DEP001','Computer Science');
/*!40000 ALTER TABLE `academicdepartment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `assessment`
--

DROP TABLE IF EXISTS `assessment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `assessment` (
  `assessmentId` varchar(50) NOT NULL,
  `title` varchar(150) NOT NULL,
  `assessmentType` varchar(50) NOT NULL,
  `assessmentDate` datetime NOT NULL,
  `status` varchar(50) NOT NULL,
  PRIMARY KEY (`assessmentId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `assessment`
--

LOCK TABLES `assessment` WRITE;
/*!40000 ALTER TABLE `assessment` DISABLE KEYS */;
INSERT INTO `assessment` VALUES ('AS001','Project Submission','Project','2026-12-20 10:00:00','Published'),('AS002','Database Quiz','Quiz','2026-12-22 12:00:00','Published'),('AS003','Final Exam','Exam','2026-12-25 09:00:00','Draft');
/*!40000 ALTER TABLE `assessment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `assessmentsection`
--

DROP TABLE IF EXISTS `assessmentsection`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `assessmentsection` (
  `assessmentId` varchar(50) NOT NULL,
  `sectionId` varchar(50) NOT NULL,
  PRIMARY KEY (`assessmentId`,`sectionId`),
  KEY `sectionId` (`sectionId`),
  CONSTRAINT `assessmentsection_ibfk_1` FOREIGN KEY (`assessmentId`) REFERENCES `assessment` (`assessmentId`),
  CONSTRAINT `assessmentsection_ibfk_2` FOREIGN KEY (`sectionId`) REFERENCES `section` (`sectionId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `assessmentsection`
--

LOCK TABLES `assessmentsection` WRITE;
/*!40000 ALTER TABLE `assessmentsection` DISABLE KEYS */;
INSERT INTO `assessmentsection` VALUES ('AS001','SEC001'),('AS003','SEC001'),('AS001','SEC002'),('AS002','SEC003');
/*!40000 ALTER TABLE `assessmentsection` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `calendarfeed`
--

DROP TABLE IF EXISTS `calendarfeed`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `calendarfeed` (
  `feedId` varchar(50) NOT NULL,
  `subscriptionURL` varchar(500) NOT NULL,
  `lastUpdated` datetime NOT NULL,
  `studentId` varchar(50) NOT NULL,
  PRIMARY KEY (`feedId`),
  UNIQUE KEY `studentId` (`studentId`),
  CONSTRAINT `calendarfeed_ibfk_1` FOREIGN KEY (`studentId`) REFERENCES `student` (`studentId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `calendarfeed`
--

LOCK TABLES `calendarfeed` WRITE;
/*!40000 ALTER TABLE `calendarfeed` DISABLE KEYS */;
INSERT INTO `calendarfeed` VALUES ('FEED001','http://127.0.0.1:5001/calendar/FEED001.ics','2026-12-17 14:07:18','ST001'),('FEED002','https://example.com/mona.ics','2026-12-14 12:00:00','ST002');
/*!40000 ALTER TABLE `calendarfeed` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `course`
--

DROP TABLE IF EXISTS `course`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `course` (
  `courseId` varchar(50) NOT NULL,
  `courseName` varchar(150) NOT NULL,
  `difficultyRating` int NOT NULL,
  PRIMARY KEY (`courseId`),
  CONSTRAINT `course_chk_1` CHECK ((`difficultyRating` between 1 and 5))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `course`
--

LOCK TABLES `course` WRITE;
/*!40000 ALTER TABLE `course` DISABLE KEYS */;
INSERT INTO `course` VALUES ('CS301','Software Engineering',4),('CS302','Database Systems',3);
/*!40000 ALTER TABLE `course` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `courseselection`
--

DROP TABLE IF EXISTS `courseselection`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `courseselection` (
  `selectionId` varchar(50) NOT NULL,
  `selectedAt` datetime NOT NULL,
  `studentId` varchar(50) NOT NULL,
  `sectionId` varchar(50) NOT NULL,
  PRIMARY KEY (`selectionId`),
  KEY `studentId` (`studentId`),
  KEY `sectionId` (`sectionId`),
  CONSTRAINT `courseselection_ibfk_1` FOREIGN KEY (`studentId`) REFERENCES `student` (`studentId`),
  CONSTRAINT `courseselection_ibfk_2` FOREIGN KEY (`sectionId`) REFERENCES `section` (`sectionId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `courseselection`
--

LOCK TABLES `courseselection` WRITE;
/*!40000 ALTER TABLE `courseselection` DISABLE KEYS */;
INSERT INTO `courseselection` VALUES ('556d69df-0031-4c1e-8fc2-163c9f64e62f','2026-12-17 14:05:50','ST001','SEC002'),('d245f2d7-07e7-4fdb-8541-c447832c12b5','2026-12-17 14:05:50','ST001','SEC003'),('SEL003','2026-12-01 10:00:00','ST002','SEC002');
/*!40000 ALTER TABLE `courseselection` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `examperiod`
--

DROP TABLE IF EXISTS `examperiod`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `examperiod` (
  `periodId` varchar(50) NOT NULL,
  `startDate` date NOT NULL,
  `endDate` date NOT NULL,
  `departmentId` varchar(50) NOT NULL,
  PRIMARY KEY (`periodId`),
  KEY `departmentId` (`departmentId`),
  CONSTRAINT `examperiod_ibfk_1` FOREIGN KEY (`departmentId`) REFERENCES `academicdepartment` (`departmentId`),
  CONSTRAINT `examperiod_chk_1` CHECK ((`endDate` >= `startDate`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `examperiod`
--

LOCK TABLES `examperiod` WRITE;
/*!40000 ALTER TABLE `examperiod` DISABLE KEYS */;
INSERT INTO `examperiod` VALUES ('PER001','2026-12-20','2026-12-30','DEP001');
/*!40000 ALTER TABLE `examperiod` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `instructor`
--

DROP TABLE IF EXISTS `instructor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `instructor` (
  `instructorId` varchar(50) NOT NULL,
  `name` varchar(100) NOT NULL,
  PRIMARY KEY (`instructorId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `instructor`
--

LOCK TABLES `instructor` WRITE;
/*!40000 ALTER TABLE `instructor` DISABLE KEYS */;
INSERT INTO `instructor` VALUES ('INS001','Dr. Ahmad'),('INS002','Dr. Fatima');
/*!40000 ALTER TABLE `instructor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `schedulingrecommendation`
--

DROP TABLE IF EXISTS `schedulingrecommendation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `schedulingrecommendation` (
  `recommendationId` varchar(50) NOT NULL,
  `suggestedDate` datetime NOT NULL,
  `conflictDetected` tinyint(1) NOT NULL,
  `status` varchar(50) NOT NULL,
  `departmentId` varchar(50) NOT NULL,
  `assessmentId` varchar(50) NOT NULL,
  `periodId` varchar(50) NOT NULL,
  PRIMARY KEY (`recommendationId`),
  KEY `departmentId` (`departmentId`),
  KEY `assessmentId` (`assessmentId`),
  KEY `periodId` (`periodId`),
  CONSTRAINT `schedulingrecommendation_ibfk_1` FOREIGN KEY (`departmentId`) REFERENCES `academicdepartment` (`departmentId`),
  CONSTRAINT `schedulingrecommendation_ibfk_2` FOREIGN KEY (`assessmentId`) REFERENCES `assessment` (`assessmentId`),
  CONSTRAINT `schedulingrecommendation_ibfk_3` FOREIGN KEY (`periodId`) REFERENCES `examperiod` (`periodId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `schedulingrecommendation`
--

LOCK TABLES `schedulingrecommendation` WRITE;
/*!40000 ALTER TABLE `schedulingrecommendation` DISABLE KEYS */;
INSERT INTO `schedulingrecommendation` VALUES ('REC001','2026-12-25 09:00:00',0,'Pending','DEP001','AS003','PER001');
/*!40000 ALTER TABLE `schedulingrecommendation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `section`
--

DROP TABLE IF EXISTS `section`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `section` (
  `sectionId` varchar(50) NOT NULL,
  `sectionNumber` varchar(20) NOT NULL,
  `courseId` varchar(50) NOT NULL,
  `instructorId` varchar(50) NOT NULL,
  PRIMARY KEY (`sectionId`),
  KEY `courseId` (`courseId`),
  KEY `instructorId` (`instructorId`),
  CONSTRAINT `section_ibfk_1` FOREIGN KEY (`courseId`) REFERENCES `course` (`courseId`),
  CONSTRAINT `section_ibfk_2` FOREIGN KEY (`instructorId`) REFERENCES `instructor` (`instructorId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `section`
--

LOCK TABLES `section` WRITE;
/*!40000 ALTER TABLE `section` DISABLE KEYS */;
INSERT INTO `section` VALUES ('SEC001','01','CS301','INS001'),('SEC002','02','CS301','INS001'),('SEC003','01','CS302','INS002');
/*!40000 ALTER TABLE `section` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student`
--

DROP TABLE IF EXISTS `student`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student` (
  `studentId` varchar(50) NOT NULL,
  `name` varchar(100) NOT NULL,
  PRIMARY KEY (`studentId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student`
--

LOCK TABLES `student` WRITE;
/*!40000 ALTER TABLE `student` DISABLE KEYS */;
INSERT INTO `student` VALUES ('ST001','Sara Ahmed'),('ST002','Mona Khaled');
/*!40000 ALTER TABLE `student` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-17 14:52:52
