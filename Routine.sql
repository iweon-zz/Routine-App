-- MySQL dump 10.13  Distrib 8.0.41, for macos15 (arm64)
--
-- Host: 127.0.0.1    Database: routine_db
-- ------------------------------------------------------
-- Server version	8.4.4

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
-- Table structure for table `study_records`
--

DROP TABLE IF EXISTS `study_records`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `study_records` (
  `record_id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `focus_minutes` int NOT NULL,
  `record_date` date NOT NULL,
  PRIMARY KEY (`record_id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `study_records`
--

LOCK TABLES `study_records` WRITE;
/*!40000 ALTER TABLE `study_records` DISABLE KEYS */;
INSERT INTO `study_records` VALUES (1,'wldnjs',25,'2025-12-03'),(2,'wldnjs',25,'2025-12-04'),(3,'wldnjs',25,'2025-12-04'),(4,'wldnjs',1,'2025-12-04'),(5,'wldnjs',3,'2025-12-04'),(6,'wldnjs',3,'2025-12-04'),(7,'wldnjs',5,'2025-12-04'),(8,'wldnjs',10,'2025-12-04'),(9,'wldnjs',2,'2025-12-04'),(10,'wldnjs',2,'2025-12-04'),(11,'wldnjs',2,'2025-12-04'),(12,'soso',2,'2025-12-04');
/*!40000 ALTER TABLE `study_records` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tasks`
--

DROP TABLE IF EXISTS `tasks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tasks` (
  `id` varchar(36) NOT NULL,
  `title` varchar(255) NOT NULL,
  `isCompleted` tinyint(1) DEFAULT '0',
  `date` datetime DEFAULT NULL,
  `subject` varchar(255) DEFAULT NULL,
  `username` varchar(50) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tasks`
--

LOCK TABLES `tasks` WRITE;
/*!40000 ALTER TABLE `tasks` DISABLE KEYS */;
INSERT INTO `tasks` VALUES ('29F65443-85F4-4B79-9429-BF637DD655AF','과제하기',0,'2025-12-05 12:00:00','기타','wldnjs'),('4E332F27-54F7-4AB1-AD0A-6C8051FD8181','발표',0,'2025-12-07 03:00:00','기타','wldnjs'),('835A6C75-6F93-403B-B7DC-44B0442D0826','소개실 수업',0,'2025-12-04 12:00:00','기타','bobo'),('ADAECC0C-9870-4E21-98E2-968202BD12EF','DB 발표하기',0,'2025-12-02 15:00:00','기타','soso'),('C90C0700-BAB8-4C67-8A48-4936B23BFE62','DB 공부하기',0,'2025-12-02 13:02:44','기타','');
/*!40000 ALTER TABLE `tasks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `username` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL,
  `name` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES ('alswl','11','민지'),('bobo','1111','보경핑'),('ehddnr','1111','동욱'),('so','11','소빈'),('soso','0000','이소빈'),('wldnjs','1111','김지원');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-05 15:18:39
