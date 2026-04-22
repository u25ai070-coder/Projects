-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: svnit
-- ------------------------------------------------------
-- Server version	8.0.45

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
-- Table structure for table `complaints`
--

DROP TABLE IF EXISTS `complaints`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `complaints` (
  `complaint_id` int NOT NULL AUTO_INCREMENT,
  `student_id` int DEFAULT NULL,
  `prof_id` int DEFAULT NULL,
  `sub_id` int DEFAULT NULL,
  `description` varchar(500) DEFAULT NULL,
  `status` varchar(20) DEFAULT 'pending',
  PRIMARY KEY (`complaint_id`),
  KEY `student_id` (`student_id`),
  KEY `sub_id` (`sub_id`),
  CONSTRAINT `complaints_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `student` (`student_id`) ON DELETE CASCADE,
  CONSTRAINT `complaints_ibfk_2` FOREIGN KEY (`sub_id`) REFERENCES `sub` (`sub_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `complaints`
--

LOCK TABLES `complaints` WRITE;
/*!40000 ALTER TABLE `complaints` DISABLE KEYS */;
INSERT INTO `complaints` VALUES (1,3,94,85,'THIS SUBJECT IS NO WHERE NEAR THE USE OF THE CURRENT CODING CULTURE ','resolved');
/*!40000 ALTER TABLE `complaints` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `course_assignment`
--

DROP TABLE IF EXISTS `course_assignment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `course_assignment` (
  `prof_id` int NOT NULL,
  `sub_id` int NOT NULL,
  PRIMARY KEY (`prof_id`,`sub_id`),
  KEY `sub_id` (`sub_id`),
  CONSTRAINT `course_assignment_ibfk_1` FOREIGN KEY (`prof_id`) REFERENCES `professor` (`prof_id`),
  CONSTRAINT `course_assignment_ibfk_2` FOREIGN KEY (`sub_id`) REFERENCES `sub` (`sub_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `course_assignment`
--

LOCK TABLES `course_assignment` WRITE;
/*!40000 ALTER TABLE `course_assignment` DISABLE KEYS */;
INSERT INTO `course_assignment` VALUES (1,1),(91,2),(91,3),(91,4),(91,5),(92,5),(93,5),(94,5),(95,5),(96,5),(98,5),(91,6),(91,7),(91,8),(91,9),(91,10),(94,10),(95,10),(96,10),(91,11),(2,12),(91,13),(91,14),(91,15),(91,16),(91,17),(91,18),(91,19),(91,20),(91,21),(91,22),(91,23),(91,24),(91,25),(91,26),(91,27),(92,28),(92,29),(92,30),(95,30),(92,31),(92,32),(93,32),(94,32),(95,32),(96,32),(98,32),(92,33),(3,34),(92,35),(92,36),(92,37),(94,37),(92,38),(92,39),(92,40),(92,41),(92,42),(94,42),(95,42),(96,42),(98,42),(92,43),(92,44),(92,45),(92,46),(92,47),(4,48),(92,49),(92,50),(92,51),(92,52),(92,53),(92,54),(93,55),(5,56),(93,57),(93,58),(93,59),(93,60),(93,61),(93,62),(94,62),(93,63),(93,64),(93,65),(93,66),(93,67),(6,68),(93,69),(93,70),(93,71),(93,72),(93,73),(93,74),(93,75),(93,76),(93,77),(93,78),(93,79),(7,80),(94,81),(94,82),(94,83),(94,84),(94,85),(94,86),(94,87),(94,88),(94,89),(94,90),(94,91),(94,92),(94,93),(94,94),(8,95),(94,96),(94,97),(9,98),(94,99),(94,100),(94,101),(94,102),(10,103),(95,104),(96,104),(95,105),(95,106),(95,107),(95,108),(95,109),(95,110),(11,111),(95,112),(95,113),(95,114),(95,115),(95,116),(95,117),(95,118),(95,119),(95,120),(95,121),(95,122),(95,123),(95,124),(12,125),(96,126),(96,127),(96,128),(96,129),(96,130),(96,131),(96,132),(96,133),(13,134),(96,135),(96,136),(96,137),(96,138),(96,139),(96,140),(96,141),(96,142),(96,143),(96,144),(96,145),(96,146),(96,147),(96,148),(96,149),(96,150),(96,151),(96,152),(14,153),(97,154),(97,155),(97,156),(97,157),(97,158),(97,159),(97,160),(97,161),(97,162),(97,163),(97,164),(15,165),(97,166),(97,167),(97,168),(97,169),(97,170),(97,171),(97,172),(97,173),(97,174),(16,175),(98,176),(98,177),(98,178),(98,179),(98,180),(98,181),(98,182),(98,183),(17,184),(98,185),(98,186),(98,187),(98,188),(98,189),(98,190),(98,191),(98,192),(98,193),(98,194),(98,195),(98,196),(98,197),(98,198);
/*!40000 ALTER TABLE `course_assignment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dep_sem_sub`
--

DROP TABLE IF EXISTS `dep_sem_sub`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dep_sem_sub` (
  `dep_id` int NOT NULL,
  `sem_id` int NOT NULL,
  `sub_id` int NOT NULL,
  PRIMARY KEY (`dep_id`,`sem_id`,`sub_id`),
  KEY `sem_id` (`sem_id`),
  KEY `sub_id` (`sub_id`),
  CONSTRAINT `dep_sem_sub_ibfk_1` FOREIGN KEY (`dep_id`) REFERENCES `depart` (`dep_id`) ON DELETE CASCADE,
  CONSTRAINT `dep_sem_sub_ibfk_2` FOREIGN KEY (`sem_id`) REFERENCES `sem` (`sem_id`) ON DELETE CASCADE,
  CONSTRAINT `dep_sem_sub_ibfk_3` FOREIGN KEY (`sub_id`) REFERENCES `sub` (`sub_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dep_sem_sub`
--

LOCK TABLES `dep_sem_sub` WRITE;
/*!40000 ALTER TABLE `dep_sem_sub` DISABLE KEYS */;
INSERT INTO `dep_sem_sub` VALUES (1,1,1),(1,1,2),(1,1,3),(1,1,4),(1,1,5),(2,1,28),(2,1,29),(2,1,30),(2,1,31),(2,1,32),(3,1,32),(3,1,55),(3,1,56),(3,1,57),(3,1,58),(4,1,32),(4,1,80),(4,1,81),(4,1,82),(4,1,83),(5,1,32),(5,1,103),(5,1,104),(5,1,105),(5,1,106),(6,1,5),(6,1,104),(6,1,125),(6,1,126),(6,1,127),(6,1,128),(6,1,129),(7,1,153),(7,1,154),(7,1,155),(7,1,156),(7,1,157),(7,1,158),(8,1,5),(8,1,175),(8,1,176),(8,1,177),(8,1,178),(8,1,179),(1,2,6),(1,2,7),(1,2,8),(1,2,9),(1,2,10),(1,2,11),(2,2,5),(2,2,33),(2,2,34),(2,2,35),(2,2,36),(2,2,37),(3,2,5),(3,2,59),(3,2,60),(3,2,61),(3,2,62),(3,2,63),(4,2,5),(4,2,37),(4,2,62),(4,2,84),(4,2,85),(4,2,86),(5,2,5),(5,2,30),(5,2,107),(5,2,108),(5,2,109),(5,2,110),(6,2,32),(6,2,130),(6,2,131),(6,2,132),(6,2,133),(7,2,159),(7,2,160),(7,2,161),(7,2,162),(7,2,163),(7,2,164),(7,2,165),(8,2,32),(8,2,180),(8,2,181),(8,2,182),(8,2,183),(1,3,12),(1,3,13),(1,3,14),(1,3,15),(2,3,38),(2,3,39),(2,3,40),(2,3,41),(2,3,42),(3,3,64),(3,3,65),(3,3,66),(3,3,67),(4,3,87),(4,3,88),(4,3,89),(4,3,90),(4,3,91),(5,3,111),(5,3,112),(5,3,113),(5,3,114),(6,3,134),(6,3,135),(6,3,136),(6,3,137),(7,3,166),(7,3,167),(7,3,168),(7,3,169),(7,3,170),(8,3,42),(8,3,184),(8,3,185),(8,3,186),(1,4,16),(1,4,17),(1,4,18),(1,4,19),(2,4,43),(2,4,44),(2,4,45),(2,4,46),(2,4,47),(3,4,68),(3,4,69),(3,4,70),(3,4,71),(4,4,92),(4,4,93),(4,4,94),(4,4,95),(4,4,96),(5,4,42),(5,4,115),(5,4,116),(5,4,117),(6,4,42),(6,4,138),(6,4,139),(6,4,140),(7,4,171),(7,4,172),(7,4,173),(7,4,174),(8,4,95),(8,4,187),(8,4,188),(8,4,189),(1,5,20),(1,5,21),(1,5,22),(2,5,48),(2,5,49),(3,5,72),(3,5,73),(3,5,74),(4,5,42),(4,5,97),(4,5,98),(5,5,118),(5,5,119),(5,5,120),(6,5,141),(6,5,142),(6,5,143),(6,5,144),(8,5,190),(8,5,191),(8,5,192),(1,6,23),(1,6,24),(1,6,25),(2,6,50),(2,6,51),(2,6,52),(3,6,75),(3,6,76),(3,6,77),(4,6,10),(4,6,99),(4,6,100),(5,6,121),(5,6,122),(5,6,123),(6,6,145),(6,6,146),(6,6,147),(6,6,148),(8,6,193),(8,6,194),(8,6,195),(8,6,196),(1,7,26),(2,7,53),(3,7,78),(4,7,101),(5,7,10),(6,7,10),(6,7,149),(6,7,150),(6,7,151),(8,7,197),(1,8,27),(2,8,54),(3,8,79),(4,8,102),(5,8,124),(6,8,152),(8,8,198);
/*!40000 ALTER TABLE `dep_sem_sub` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `depart`
--

DROP TABLE IF EXISTS `depart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `depart` (
  `dep_id` int NOT NULL,
  `dep_name` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`dep_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `depart`
--

LOCK TABLES `depart` WRITE;
/*!40000 ALTER TABLE `depart` DISABLE KEYS */;
INSERT INTO `depart` VALUES (1,'Civil Engineering'),(2,'Electronics and Communication Engineering'),(3,'Mathematics and Computing'),(4,'Computer Science and Engineering'),(5,'Electrical Engineering'),(6,'Chemical Engineering'),(7,'MBA Business Analytics'),(8,'Engineering Physics');
/*!40000 ALTER TABLE `depart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `drop_request`
--

DROP TABLE IF EXISTS `drop_request`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drop_request` (
  `drop_id` int NOT NULL AUTO_INCREMENT,
  `student_id` int DEFAULT NULL,
  `sub_id` int DEFAULT NULL,
  `reason` varchar(255) DEFAULT NULL,
  `status` varchar(20) DEFAULT 'pending',
  PRIMARY KEY (`drop_id`),
  KEY `student_id` (`student_id`),
  KEY `sub_id` (`sub_id`),
  CONSTRAINT `drop_request_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `student` (`student_id`) ON DELETE CASCADE,
  CONSTRAINT `drop_request_ibfk_2` FOREIGN KEY (`sub_id`) REFERENCES `sub` (`sub_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `drop_request`
--

LOCK TABLES `drop_request` WRITE;
/*!40000 ALTER TABLE `drop_request` DISABLE KEYS */;
INSERT INTO `drop_request` VALUES (1,3,37,'FUKING HATE THE SUBJECT ','approved');
/*!40000 ALTER TABLE `drop_request` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prof_schedule`
--

DROP TABLE IF EXISTS `prof_schedule`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prof_schedule` (
  `schedule_id` int NOT NULL AUTO_INCREMENT,
  `prof_id` int NOT NULL,
  `sub_id` int NOT NULL,
  `day_of_week` varchar(15) NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `room_number` varchar(20) DEFAULT NULL,
  `dep_id` int DEFAULT NULL,
  `sem_id` int DEFAULT NULL,
  PRIMARY KEY (`schedule_id`),
  KEY `prof_id` (`prof_id`),
  KEY `sub_id` (`sub_id`),
  CONSTRAINT `prof_schedule_ibfk_1` FOREIGN KEY (`prof_id`) REFERENCES `professor` (`prof_id`),
  CONSTRAINT `prof_schedule_ibfk_2` FOREIGN KEY (`sub_id`) REFERENCES `sub` (`sub_id`)
) ENGINE=InnoDB AUTO_INCREMENT=334 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prof_schedule`
--

LOCK TABLES `prof_schedule` WRITE;
/*!40000 ALTER TABLE `prof_schedule` DISABLE KEYS */;
INSERT INTO `prof_schedule` VALUES (1,1,1,'Wednesday','09:00:00','11:00:00','Room 103',1,1),(2,2,12,'Wednesday','09:00:00','11:00:00','Room 114',1,3),(3,3,34,'Wednesday','09:00:00','11:00:00','Room 107',2,2),(4,4,48,'Wednesday','09:00:00','11:00:00','Room 106',2,5),(5,5,56,'Wednesday','09:00:00','11:00:00','Room 115',3,1),(6,6,68,'Wednesday','09:00:00','11:00:00','Room 112',3,4),(7,7,80,'Wednesday','09:00:00','11:00:00','Room 110',4,1),(8,8,95,'Wednesday','09:00:00','11:00:00','Room 110',4,4),(9,8,95,'Thursday','09:00:00','11:00:00','Room 114',8,4),(10,9,98,'Wednesday','09:00:00','11:00:00','Room 113',4,5),(11,10,103,'Wednesday','09:00:00','11:00:00','Room 104',5,1),(12,11,111,'Wednesday','09:00:00','11:00:00','Room 112',5,3),(13,12,125,'Wednesday','09:00:00','11:00:00','Room 112',6,1),(14,13,134,'Wednesday','09:00:00','11:00:00','Room 106',6,3),(15,14,153,'Wednesday','09:00:00','11:00:00','Room 111',7,1),(16,15,165,'Wednesday','09:00:00','11:00:00','Room 108',7,2),(17,16,175,'Wednesday','09:00:00','11:00:00','Room 104',8,1),(18,17,184,'Wednesday','09:00:00','11:00:00','Room 113',8,3),(19,91,2,'Wednesday','09:00:00','11:00:00','Room 104',1,1),(20,91,3,'Thursday','09:00:00','11:00:00','Room 105',1,1),(21,91,4,'Friday','09:00:00','11:00:00','Room 106',1,1),(22,91,5,'Monday','09:00:00','11:00:00','Room 107',1,1),(23,91,6,'Tuesday','09:00:00','11:00:00','Room 108',1,2),(24,91,7,'Wednesday','11:00:00','13:00:00','Room 109',1,2),(25,91,8,'Thursday','11:00:00','13:00:00','Room 110',1,2),(26,91,9,'Friday','11:00:00','13:00:00','Room 111',1,2),(27,91,10,'Monday','11:00:00','13:00:00','Room 112',1,2),(28,91,11,'Tuesday','11:00:00','13:00:00','Room 113',1,2),(29,91,13,'Wednesday','14:00:00','16:00:00','Room 115',1,3),(30,91,14,'Thursday','14:00:00','16:00:00','Room 101',1,3),(31,91,15,'Friday','14:00:00','16:00:00','Room 102',1,3),(32,91,16,'Monday','14:00:00','16:00:00','Room 103',1,4),(33,91,17,'Tuesday','14:00:00','16:00:00','Room 104',1,4),(34,91,18,'Wednesday','16:00:00','18:00:00','Room 105',1,4),(35,91,19,'Thursday','16:00:00','18:00:00','Room 106',1,4),(36,91,20,'Friday','16:00:00','18:00:00','Room 107',1,5),(37,91,21,'Monday','16:00:00','18:00:00','Room 108',1,5),(38,91,22,'Tuesday','16:00:00','18:00:00','Room 109',1,5),(39,91,23,'Wednesday','09:00:00','11:00:00','Room 110',1,6),(40,91,24,'Thursday','09:00:00','11:00:00','Room 111',1,6),(41,91,25,'Friday','09:00:00','11:00:00','Room 112',1,6),(42,91,26,'Monday','09:00:00','11:00:00','Room 113',1,7),(43,91,27,'Tuesday','09:00:00','11:00:00','Room 114',1,8),(44,91,5,'Wednesday','11:00:00','13:00:00','Room 108',2,2),(45,91,5,'Thursday','11:00:00','13:00:00','Room 109',3,2),(46,91,5,'Friday','11:00:00','13:00:00','Room 110',4,2),(47,91,10,'Monday','11:00:00','13:00:00','Room 115',4,6),(48,91,5,'Tuesday','11:00:00','13:00:00','Room 111',5,2),(49,91,10,'Wednesday','14:00:00','16:00:00','Room 101',5,7),(50,91,5,'Thursday','14:00:00','16:00:00','Room 112',6,1),(51,91,10,'Friday','14:00:00','16:00:00','Room 102',6,7),(52,91,5,'Monday','14:00:00','16:00:00','Room 114',8,1),(53,92,5,'Wednesday','09:00:00','11:00:00','Room 107',1,1),(54,92,28,'Thursday','09:00:00','11:00:00','Room 101',2,1),(55,92,29,'Friday','09:00:00','11:00:00','Room 102',2,1),(56,92,30,'Monday','09:00:00','11:00:00','Room 103',2,1),(57,92,31,'Tuesday','09:00:00','11:00:00','Room 104',2,1),(58,92,32,'Wednesday','11:00:00','13:00:00','Room 105',2,1),(59,92,5,'Thursday','11:00:00','13:00:00','Room 108',2,2),(60,92,33,'Friday','11:00:00','13:00:00','Room 106',2,2),(61,92,35,'Monday','11:00:00','13:00:00','Room 108',2,2),(62,92,36,'Tuesday','11:00:00','13:00:00','Room 109',2,2),(63,92,37,'Wednesday','14:00:00','16:00:00','Room 110',2,2),(64,92,38,'Thursday','14:00:00','16:00:00','Room 111',2,3),(65,92,39,'Friday','14:00:00','16:00:00','Room 112',2,3),(66,92,40,'Monday','14:00:00','16:00:00','Room 113',2,3),(67,92,41,'Tuesday','14:00:00','16:00:00','Room 114',2,3),(68,92,42,'Wednesday','16:00:00','18:00:00','Room 115',2,3),(69,92,43,'Thursday','16:00:00','18:00:00','Room 101',2,4),(70,92,44,'Friday','16:00:00','18:00:00','Room 102',2,4),(71,92,45,'Monday','16:00:00','18:00:00','Room 103',2,4),(72,92,46,'Tuesday','16:00:00','18:00:00','Room 104',2,4),(73,92,47,'Wednesday','09:00:00','11:00:00','Room 105',2,4),(74,92,49,'Thursday','09:00:00','11:00:00','Room 107',2,5),(75,92,50,'Friday','09:00:00','11:00:00','Room 108',2,6),(76,92,51,'Monday','09:00:00','11:00:00','Room 109',2,6),(77,92,52,'Tuesday','09:00:00','11:00:00','Room 110',2,6),(78,92,53,'Wednesday','11:00:00','13:00:00','Room 111',2,7),(79,92,54,'Thursday','11:00:00','13:00:00','Room 112',2,8),(80,92,32,'Friday','11:00:00','13:00:00','Room 106',3,1),(81,92,5,'Monday','11:00:00','13:00:00','Room 109',3,2),(82,92,32,'Tuesday','11:00:00','13:00:00','Room 107',4,1),(83,92,5,'Wednesday','14:00:00','16:00:00','Room 110',4,2),(84,92,37,'Thursday','14:00:00','16:00:00','Room 112',4,2),(85,92,42,'Friday','14:00:00','16:00:00','Room 102',4,5),(86,92,32,'Monday','14:00:00','16:00:00','Room 108',5,1),(87,92,5,'Tuesday','14:00:00','16:00:00','Room 111',5,2),(88,92,30,'Wednesday','16:00:00','18:00:00','Room 106',5,2),(89,92,42,'Thursday','16:00:00','18:00:00','Room 103',5,4),(90,92,5,'Friday','16:00:00','18:00:00','Room 112',6,1),(91,92,32,'Monday','16:00:00','18:00:00','Room 109',6,2),(92,92,42,'Tuesday','16:00:00','18:00:00','Room 104',6,4),(93,92,5,'Wednesday','09:00:00','11:00:00','Room 114',8,1),(94,92,32,'Thursday','09:00:00','11:00:00','Room 111',8,2),(95,92,42,'Friday','09:00:00','11:00:00','Room 106',8,3),(96,93,5,'Wednesday','09:00:00','11:00:00','Room 107',1,1),(97,93,32,'Thursday','09:00:00','11:00:00','Room 105',2,1),(98,93,5,'Friday','09:00:00','11:00:00','Room 108',2,2),(99,93,32,'Monday','09:00:00','11:00:00','Room 106',3,1),(100,93,55,'Tuesday','09:00:00','11:00:00','Room 114',3,1),(101,93,57,'Wednesday','11:00:00','13:00:00','Room 101',3,1),(102,93,58,'Thursday','11:00:00','13:00:00','Room 102',3,1),(103,93,5,'Friday','11:00:00','13:00:00','Room 109',3,2),(104,93,59,'Monday','11:00:00','13:00:00','Room 103',3,2),(105,93,60,'Tuesday','11:00:00','13:00:00','Room 104',3,2),(106,93,61,'Wednesday','14:00:00','16:00:00','Room 105',3,2),(107,93,62,'Thursday','14:00:00','16:00:00','Room 106',3,2),(108,93,63,'Friday','14:00:00','16:00:00','Room 107',3,2),(109,93,64,'Monday','14:00:00','16:00:00','Room 108',3,3),(110,93,65,'Tuesday','14:00:00','16:00:00','Room 109',3,3),(111,93,66,'Wednesday','16:00:00','18:00:00','Room 110',3,3),(112,93,67,'Thursday','16:00:00','18:00:00','Room 111',3,3),(113,93,69,'Friday','16:00:00','18:00:00','Room 113',3,4),(114,93,70,'Monday','16:00:00','18:00:00','Room 114',3,4),(115,93,71,'Tuesday','16:00:00','18:00:00','Room 115',3,4),(116,93,72,'Wednesday','09:00:00','11:00:00','Room 101',3,5),(117,93,73,'Thursday','09:00:00','11:00:00','Room 102',3,5),(118,93,74,'Friday','09:00:00','11:00:00','Room 103',3,5),(119,93,75,'Monday','09:00:00','11:00:00','Room 104',3,6),(120,93,76,'Tuesday','09:00:00','11:00:00','Room 105',3,6),(121,93,77,'Wednesday','11:00:00','13:00:00','Room 106',3,6),(122,93,78,'Thursday','11:00:00','13:00:00','Room 107',3,7),(123,93,79,'Friday','11:00:00','13:00:00','Room 108',3,8),(124,93,32,'Monday','11:00:00','13:00:00','Room 107',4,1),(125,93,5,'Tuesday','11:00:00','13:00:00','Room 110',4,2),(126,93,62,'Wednesday','14:00:00','16:00:00','Room 107',4,2),(127,93,32,'Thursday','14:00:00','16:00:00','Room 108',5,1),(128,93,5,'Friday','14:00:00','16:00:00','Room 111',5,2),(129,93,5,'Monday','14:00:00','16:00:00','Room 112',6,1),(130,93,32,'Tuesday','14:00:00','16:00:00','Room 109',6,2),(131,93,5,'Wednesday','16:00:00','18:00:00','Room 114',8,1),(132,93,32,'Thursday','16:00:00','18:00:00','Room 111',8,2),(133,94,5,'Wednesday','09:00:00','11:00:00','Room 107',1,1),(134,94,10,'Thursday','09:00:00','11:00:00','Room 112',1,2),(135,94,32,'Friday','09:00:00','11:00:00','Room 105',2,1),(136,94,5,'Monday','09:00:00','11:00:00','Room 108',2,2),(137,94,37,'Tuesday','09:00:00','11:00:00','Room 110',2,2),(138,94,42,'Wednesday','11:00:00','13:00:00','Room 115',2,3),(139,94,32,'Thursday','11:00:00','13:00:00','Room 106',3,1),(140,94,5,'Friday','11:00:00','13:00:00','Room 109',3,2),(141,94,62,'Monday','11:00:00','13:00:00','Room 106',3,2),(142,94,32,'Tuesday','11:00:00','13:00:00','Room 107',4,1),(143,94,81,'Wednesday','14:00:00','16:00:00','Room 111',4,1),(144,94,82,'Thursday','14:00:00','16:00:00','Room 112',4,1),(145,94,83,'Friday','14:00:00','16:00:00','Room 113',4,1),(146,94,5,'Monday','14:00:00','16:00:00','Room 110',4,2),(147,94,37,'Tuesday','14:00:00','16:00:00','Room 112',4,2),(148,94,62,'Wednesday','16:00:00','18:00:00','Room 107',4,2),(149,94,84,'Thursday','16:00:00','18:00:00','Room 114',4,2),(150,94,85,'Friday','16:00:00','18:00:00','Room 115',4,2),(151,94,86,'Monday','16:00:00','18:00:00','Room 101',4,2),(152,94,87,'Tuesday','16:00:00','18:00:00','Room 102',4,3),(153,94,88,'Wednesday','09:00:00','11:00:00','Room 103',4,3),(154,94,89,'Thursday','09:00:00','11:00:00','Room 104',4,3),(155,94,90,'Friday','09:00:00','11:00:00','Room 105',4,3),(156,94,91,'Monday','09:00:00','11:00:00','Room 106',4,3),(157,94,92,'Tuesday','09:00:00','11:00:00','Room 107',4,4),(158,94,93,'Wednesday','11:00:00','13:00:00','Room 108',4,4),(159,94,94,'Thursday','11:00:00','13:00:00','Room 109',4,4),(160,94,96,'Friday','11:00:00','13:00:00','Room 111',4,4),(161,94,42,'Monday','11:00:00','13:00:00','Room 102',4,5),(162,94,97,'Tuesday','11:00:00','13:00:00','Room 112',4,5),(163,94,10,'Wednesday','14:00:00','16:00:00','Room 115',4,6),(164,94,99,'Thursday','14:00:00','16:00:00','Room 114',4,6),(165,94,100,'Friday','14:00:00','16:00:00','Room 115',4,6),(166,94,101,'Monday','14:00:00','16:00:00','Room 101',4,7),(167,94,102,'Tuesday','14:00:00','16:00:00','Room 102',4,8),(168,94,32,'Wednesday','16:00:00','18:00:00','Room 108',5,1),(169,94,5,'Thursday','16:00:00','18:00:00','Room 111',5,2),(170,94,42,'Friday','16:00:00','18:00:00','Room 103',5,4),(171,94,10,'Monday','16:00:00','18:00:00','Room 101',5,7),(172,94,5,'Tuesday','16:00:00','18:00:00','Room 112',6,1),(173,94,32,'Wednesday','09:00:00','11:00:00','Room 109',6,2),(174,94,42,'Thursday','09:00:00','11:00:00','Room 104',6,4),(175,94,10,'Friday','09:00:00','11:00:00','Room 102',6,7),(176,94,5,'Monday','09:00:00','11:00:00','Room 114',8,1),(177,94,32,'Tuesday','09:00:00','11:00:00','Room 111',8,2),(178,94,42,'Wednesday','11:00:00','13:00:00','Room 106',8,3),(179,95,5,'Wednesday','09:00:00','11:00:00','Room 107',1,1),(180,95,10,'Thursday','09:00:00','11:00:00','Room 112',1,2),(181,95,30,'Friday','09:00:00','11:00:00','Room 103',2,1),(182,95,32,'Monday','09:00:00','11:00:00','Room 105',2,1),(183,95,5,'Tuesday','09:00:00','11:00:00','Room 108',2,2),(184,95,42,'Wednesday','11:00:00','13:00:00','Room 115',2,3),(185,95,32,'Thursday','11:00:00','13:00:00','Room 106',3,1),(186,95,5,'Friday','11:00:00','13:00:00','Room 109',3,2),(187,95,32,'Monday','11:00:00','13:00:00','Room 107',4,1),(188,95,5,'Tuesday','11:00:00','13:00:00','Room 110',4,2),(189,95,42,'Wednesday','14:00:00','16:00:00','Room 102',4,5),(190,95,10,'Thursday','14:00:00','16:00:00','Room 115',4,6),(191,95,32,'Friday','14:00:00','16:00:00','Room 108',5,1),(192,95,104,'Monday','14:00:00','16:00:00','Room 105',5,1),(193,95,105,'Tuesday','14:00:00','16:00:00','Room 106',5,1),(194,95,106,'Wednesday','16:00:00','18:00:00','Room 107',5,1),(195,95,5,'Thursday','16:00:00','18:00:00','Room 111',5,2),(196,95,30,'Friday','16:00:00','18:00:00','Room 106',5,2),(197,95,107,'Monday','16:00:00','18:00:00','Room 108',5,2),(198,95,108,'Tuesday','16:00:00','18:00:00','Room 109',5,2),(199,95,109,'Wednesday','09:00:00','11:00:00','Room 110',5,2),(200,95,110,'Thursday','09:00:00','11:00:00','Room 111',5,2),(201,95,112,'Friday','09:00:00','11:00:00','Room 113',5,3),(202,95,113,'Monday','09:00:00','11:00:00','Room 114',5,3),(203,95,114,'Tuesday','09:00:00','11:00:00','Room 115',5,3),(204,95,42,'Wednesday','11:00:00','13:00:00','Room 103',5,4),(205,95,115,'Thursday','11:00:00','13:00:00','Room 101',5,4),(206,95,116,'Friday','11:00:00','13:00:00','Room 102',5,4),(207,95,117,'Monday','11:00:00','13:00:00','Room 103',5,4),(208,95,118,'Tuesday','11:00:00','13:00:00','Room 104',5,5),(209,95,119,'Wednesday','14:00:00','16:00:00','Room 105',5,5),(210,95,120,'Thursday','14:00:00','16:00:00','Room 106',5,5),(211,95,121,'Friday','14:00:00','16:00:00','Room 107',5,6),(212,95,122,'Monday','14:00:00','16:00:00','Room 108',5,6),(213,95,123,'Tuesday','14:00:00','16:00:00','Room 109',5,6),(214,95,10,'Wednesday','16:00:00','18:00:00','Room 101',5,7),(215,95,124,'Thursday','16:00:00','18:00:00','Room 110',5,8),(216,95,5,'Friday','16:00:00','18:00:00','Room 112',6,1),(217,95,104,'Monday','16:00:00','18:00:00','Room 106',6,1),(218,95,32,'Tuesday','16:00:00','18:00:00','Room 109',6,2),(219,95,42,'Wednesday','09:00:00','11:00:00','Room 104',6,4),(220,95,10,'Thursday','09:00:00','11:00:00','Room 102',6,7),(221,95,5,'Friday','09:00:00','11:00:00','Room 114',8,1),(222,95,32,'Monday','09:00:00','11:00:00','Room 111',8,2),(223,95,42,'Tuesday','09:00:00','11:00:00','Room 106',8,3),(224,96,5,'Wednesday','09:00:00','11:00:00','Room 107',1,1),(225,96,10,'Thursday','09:00:00','11:00:00','Room 112',1,2),(226,96,32,'Friday','09:00:00','11:00:00','Room 105',2,1),(227,96,5,'Monday','09:00:00','11:00:00','Room 108',2,2),(228,96,42,'Tuesday','09:00:00','11:00:00','Room 115',2,3),(229,96,32,'Wednesday','11:00:00','13:00:00','Room 106',3,1),(230,96,5,'Thursday','11:00:00','13:00:00','Room 109',3,2),(231,96,32,'Friday','11:00:00','13:00:00','Room 107',4,1),(232,96,5,'Monday','11:00:00','13:00:00','Room 110',4,2),(233,96,42,'Tuesday','11:00:00','13:00:00','Room 102',4,5),(234,96,10,'Wednesday','14:00:00','16:00:00','Room 115',4,6),(235,96,32,'Thursday','14:00:00','16:00:00','Room 108',5,1),(236,96,104,'Friday','14:00:00','16:00:00','Room 105',5,1),(237,96,5,'Monday','14:00:00','16:00:00','Room 111',5,2),(238,96,42,'Tuesday','14:00:00','16:00:00','Room 103',5,4),(239,96,10,'Wednesday','16:00:00','18:00:00','Room 101',5,7),(240,96,5,'Thursday','16:00:00','18:00:00','Room 112',6,1),(241,96,104,'Friday','16:00:00','18:00:00','Room 106',6,1),(242,96,126,'Monday','16:00:00','18:00:00','Room 113',6,1),(243,96,127,'Tuesday','16:00:00','18:00:00','Room 114',6,1),(244,96,128,'Wednesday','09:00:00','11:00:00','Room 115',6,1),(245,96,129,'Thursday','09:00:00','11:00:00','Room 101',6,1),(246,96,32,'Friday','09:00:00','11:00:00','Room 109',6,2),(247,96,130,'Monday','09:00:00','11:00:00','Room 102',6,2),(248,96,131,'Tuesday','09:00:00','11:00:00','Room 103',6,2),(249,96,132,'Wednesday','11:00:00','13:00:00','Room 104',6,2),(250,96,133,'Thursday','11:00:00','13:00:00','Room 105',6,2),(251,96,135,'Friday','11:00:00','13:00:00','Room 107',6,3),(252,96,136,'Monday','11:00:00','13:00:00','Room 108',6,3),(253,96,137,'Tuesday','11:00:00','13:00:00','Room 109',6,3),(254,96,42,'Wednesday','14:00:00','16:00:00','Room 104',6,4),(255,96,138,'Thursday','14:00:00','16:00:00','Room 110',6,4),(256,96,139,'Friday','14:00:00','16:00:00','Room 111',6,4),(257,96,140,'Monday','14:00:00','16:00:00','Room 112',6,4),(258,96,141,'Tuesday','14:00:00','16:00:00','Room 113',6,5),(259,96,142,'Wednesday','16:00:00','18:00:00','Room 114',6,5),(260,96,143,'Thursday','16:00:00','18:00:00','Room 115',6,5),(261,96,144,'Friday','16:00:00','18:00:00','Room 101',6,5),(262,96,145,'Monday','16:00:00','18:00:00','Room 102',6,6),(263,96,146,'Tuesday','16:00:00','18:00:00','Room 103',6,6),(264,96,147,'Wednesday','09:00:00','11:00:00','Room 104',6,6),(265,96,148,'Thursday','09:00:00','11:00:00','Room 105',6,6),(266,96,10,'Friday','09:00:00','11:00:00','Room 102',6,7),(267,96,149,'Monday','09:00:00','11:00:00','Room 106',6,7),(268,96,150,'Tuesday','09:00:00','11:00:00','Room 107',6,7),(269,96,151,'Wednesday','11:00:00','13:00:00','Room 108',6,7),(270,96,152,'Thursday','11:00:00','13:00:00','Room 109',6,8),(271,96,5,'Friday','11:00:00','13:00:00','Room 114',8,1),(272,96,32,'Monday','11:00:00','13:00:00','Room 111',8,2),(273,96,42,'Tuesday','11:00:00','13:00:00','Room 106',8,3),(274,97,154,'Wednesday','09:00:00','11:00:00','Room 112',7,1),(275,97,155,'Thursday','09:00:00','11:00:00','Room 113',7,1),(276,97,156,'Friday','09:00:00','11:00:00','Room 114',7,1),(277,97,157,'Monday','09:00:00','11:00:00','Room 115',7,1),(278,97,158,'Tuesday','09:00:00','11:00:00','Room 101',7,1),(279,97,159,'Wednesday','11:00:00','13:00:00','Room 102',7,2),(280,97,160,'Thursday','11:00:00','13:00:00','Room 103',7,2),(281,97,161,'Friday','11:00:00','13:00:00','Room 104',7,2),(282,97,162,'Monday','11:00:00','13:00:00','Room 105',7,2),(283,97,163,'Tuesday','11:00:00','13:00:00','Room 106',7,2),(284,97,164,'Wednesday','14:00:00','16:00:00','Room 107',7,2),(285,97,166,'Thursday','14:00:00','16:00:00','Room 109',7,3),(286,97,167,'Friday','14:00:00','16:00:00','Room 110',7,3),(287,97,168,'Monday','14:00:00','16:00:00','Room 111',7,3),(288,97,169,'Tuesday','14:00:00','16:00:00','Room 112',7,3),(289,97,170,'Wednesday','16:00:00','18:00:00','Room 113',7,3),(290,97,171,'Thursday','16:00:00','18:00:00','Room 114',7,4),(291,97,172,'Friday','16:00:00','18:00:00','Room 115',7,4),(292,97,173,'Monday','16:00:00','18:00:00','Room 101',7,4),(293,97,174,'Tuesday','16:00:00','18:00:00','Room 102',7,4),(294,98,5,'Wednesday','09:00:00','11:00:00','Room 107',1,1),(295,98,32,'Thursday','09:00:00','11:00:00','Room 105',2,1),(296,98,5,'Friday','09:00:00','11:00:00','Room 108',2,2),(297,98,42,'Monday','09:00:00','11:00:00','Room 115',2,3),(298,98,32,'Tuesday','09:00:00','11:00:00','Room 106',3,1),(299,98,5,'Wednesday','11:00:00','13:00:00','Room 109',3,2),(300,98,32,'Thursday','11:00:00','13:00:00','Room 107',4,1),(301,98,5,'Friday','11:00:00','13:00:00','Room 110',4,2),(302,98,42,'Monday','11:00:00','13:00:00','Room 102',4,5),(303,98,32,'Tuesday','11:00:00','13:00:00','Room 108',5,1),(304,98,5,'Wednesday','14:00:00','16:00:00','Room 111',5,2),(305,98,42,'Thursday','14:00:00','16:00:00','Room 103',5,4),(306,98,5,'Friday','14:00:00','16:00:00','Room 112',6,1),(307,98,32,'Monday','14:00:00','16:00:00','Room 109',6,2),(308,98,42,'Tuesday','14:00:00','16:00:00','Room 104',6,4),(309,98,5,'Wednesday','16:00:00','18:00:00','Room 114',8,1),(310,98,176,'Thursday','16:00:00','18:00:00','Room 105',8,1),(311,98,177,'Friday','16:00:00','18:00:00','Room 106',8,1),(312,98,178,'Monday','16:00:00','18:00:00','Room 107',8,1),(313,98,179,'Tuesday','16:00:00','18:00:00','Room 108',8,1),(314,98,32,'Wednesday','09:00:00','11:00:00','Room 111',8,2),(315,98,180,'Thursday','09:00:00','11:00:00','Room 109',8,2),(316,98,181,'Friday','09:00:00','11:00:00','Room 110',8,2),(317,98,182,'Monday','09:00:00','11:00:00','Room 111',8,2),(318,98,183,'Tuesday','09:00:00','11:00:00','Room 112',8,2),(319,98,42,'Wednesday','11:00:00','13:00:00','Room 106',8,3),(320,98,185,'Thursday','11:00:00','13:00:00','Room 114',8,3),(321,98,186,'Friday','11:00:00','13:00:00','Room 115',8,3),(322,98,187,'Monday','11:00:00','13:00:00','Room 101',8,4),(323,98,188,'Tuesday','11:00:00','13:00:00','Room 102',8,4),(324,98,189,'Wednesday','14:00:00','16:00:00','Room 103',8,4),(325,98,190,'Thursday','14:00:00','16:00:00','Room 104',8,5),(326,98,191,'Friday','14:00:00','16:00:00','Room 105',8,5),(327,98,192,'Monday','14:00:00','16:00:00','Room 106',8,5),(328,98,193,'Tuesday','14:00:00','16:00:00','Room 107',8,6),(329,98,194,'Wednesday','16:00:00','18:00:00','Room 108',8,6),(330,98,195,'Thursday','16:00:00','18:00:00','Room 109',8,6),(331,98,196,'Friday','16:00:00','18:00:00','Room 110',8,6),(332,98,197,'Monday','16:00:00','18:00:00','Room 111',8,7),(333,98,198,'Tuesday','16:00:00','18:00:00','Room 112',8,8);
/*!40000 ALTER TABLE `prof_schedule` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `professor`
--

DROP TABLE IF EXISTS `professor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `professor` (
  `prof_id` int NOT NULL AUTO_INCREMENT,
  `prof_name` varchar(100) NOT NULL,
  `dep_id` int DEFAULT NULL,
  `password` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`prof_id`),
  KEY `dep_id` (`dep_id`),
  CONSTRAINT `professor_ibfk_1` FOREIGN KEY (`dep_id`) REFERENCES `depart` (`dep_id`)
) ENGINE=InnoDB AUTO_INCREMENT=99 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `professor`
--

LOCK TABLES `professor` WRITE;
/*!40000 ALTER TABLE `professor` DISABLE KEYS */;
INSERT INTO `professor` VALUES (1,'Dr. V. L. Manekar',1,'prof123'),(2,'Dr. J. N. Patel',1,'prof123'),(3,'Dr. Anand D. Darji',2,'prof123'),(4,'Dr. Upena D. Dalal',2,'prof123'),(5,'Dr. A. K. Shukla',3,'prof123'),(6,'Dr. V. H. Pradhan',3,'prof123'),(7,'Dr. Devesh C. Jinwala',4,'prof123'),(8,'Dr. Sankita J. Patel',4,'prof123'),(9,'Dr. Rahul Dixit',4,'prof123'),(10,'Dr. S. N. Sharma',5,'prof123'),(11,'Dr. A. Chowdhury',5,'prof123'),(12,'Dr. V. N. Lad',6,'prof123'),(13,'Dr. Z. V. P. Murthy',6,'prof123'),(14,'Dr. Urvashi Kaushal',7,'prof123'),(15,'Dr. Vaidurya Jain',7,'prof123'),(16,'Dr. Kamlesh N. Pathak',8,'prof123'),(17,'Dr. Ajay Kumar Rai',8,'prof123'),(91,'Teaching Assistant',1,'ta123'),(92,'Teaching Assistant',2,'ta123'),(93,'Teaching Assistant',3,'ta123'),(94,'Teaching Assistant',4,'ta123'),(95,'Teaching Assistant',5,'ta123'),(96,'Teaching Assistant',6,'ta123'),(97,'Teaching Assistant',7,'ta123'),(98,'Teaching Assistant',8,'ta123');
/*!40000 ALTER TABLE `professor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `request_gpa`
--

DROP TABLE IF EXISTS `request_gpa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `request_gpa` (
  `req_id` int DEFAULT NULL,
  `sem_id` int DEFAULT NULL,
  `gpa` float DEFAULT NULL,
  KEY `sem_id` (`sem_id`),
  CONSTRAINT `request_gpa_ibfk_1` FOREIGN KEY (`sem_id`) REFERENCES `sem` (`sem_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `request_gpa`
--

LOCK TABLES `request_gpa` WRITE;
/*!40000 ALTER TABLE `request_gpa` DISABLE KEYS */;
/*!40000 ALTER TABLE `request_gpa` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `request_student`
--

DROP TABLE IF EXISTS `request_student`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `request_student` (
  `req_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) DEFAULT NULL,
  `username` varchar(50) DEFAULT NULL,
  `password` varchar(50) DEFAULT NULL,
  `dep_id` int DEFAULT NULL,
  `current_sem` int DEFAULT NULL,
  PRIMARY KEY (`req_id`),
  KEY `dep_id` (`dep_id`),
  KEY `current_sem` (`current_sem`),
  CONSTRAINT `request_student_ibfk_1` FOREIGN KEY (`dep_id`) REFERENCES `depart` (`dep_id`),
  CONSTRAINT `request_student_ibfk_2` FOREIGN KEY (`current_sem`) REFERENCES `sem` (`sem_id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `request_student`
--

LOCK TABLES `request_student` WRITE;
/*!40000 ALTER TABLE `request_student` DISABLE KEYS */;
/*!40000 ALTER TABLE `request_student` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `schedule`
--

DROP TABLE IF EXISTS `schedule`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `schedule` (
  `student_id` int NOT NULL,
  `sub_id` int NOT NULL,
  `day` varchar(20) DEFAULT NULL,
  `time_slot` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`student_id`,`sub_id`),
  KEY `sub_id` (`sub_id`),
  CONSTRAINT `schedule_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `student` (`student_id`) ON DELETE CASCADE,
  CONSTRAINT `schedule_ibfk_2` FOREIGN KEY (`sub_id`) REFERENCES `sub` (`sub_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `schedule`
--

LOCK TABLES `schedule` WRITE;
/*!40000 ALTER TABLE `schedule` DISABLE KEYS */;
/*!40000 ALTER TABLE `schedule` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sem`
--

DROP TABLE IF EXISTS `sem`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sem` (
  `sem_id` int NOT NULL,
  `sem_name` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`sem_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sem`
--

LOCK TABLES `sem` WRITE;
/*!40000 ALTER TABLE `sem` DISABLE KEYS */;
INSERT INTO `sem` VALUES (1,'Semester 1'),(2,'Semester 2'),(3,'Semester 3'),(4,'Semester 4'),(5,'Semester 5'),(6,'Semester 6'),(7,'Semester 7'),(8,'Semester 8');
/*!40000 ALTER TABLE `sem` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student`
--

DROP TABLE IF EXISTS `student`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student` (
  `student_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) DEFAULT NULL,
  `username` varchar(50) DEFAULT NULL,
  `password` varchar(50) DEFAULT NULL,
  `dep_id` int DEFAULT NULL,
  `current_sem` int DEFAULT NULL,
  PRIMARY KEY (`student_id`),
  UNIQUE KEY `username` (`username`),
  KEY `dep_id` (`dep_id`),
  KEY `current_sem` (`current_sem`),
  CONSTRAINT `student_ibfk_1` FOREIGN KEY (`dep_id`) REFERENCES `depart` (`dep_id`),
  CONSTRAINT `student_ibfk_2` FOREIGN KEY (`current_sem`) REFERENCES `sem` (`sem_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student`
--

LOCK TABLES `student` WRITE;
/*!40000 ALTER TABLE `student` DISABLE KEYS */;
INSERT INTO `student` VALUES (1,'NISHIT','U25AI075','NIGGA',4,1),(3,'MANAN','U25AI038','HIT',4,3);
/*!40000 ALTER TABLE `student` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student_gpa`
--

DROP TABLE IF EXISTS `student_gpa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student_gpa` (
  `student_id` int NOT NULL,
  `sem_id` int NOT NULL,
  `gpa` float DEFAULT NULL,
  PRIMARY KEY (`student_id`,`sem_id`),
  KEY `sem_id` (`sem_id`),
  CONSTRAINT `student_gpa_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `student` (`student_id`) ON DELETE CASCADE,
  CONSTRAINT `student_gpa_ibfk_2` FOREIGN KEY (`sem_id`) REFERENCES `sem` (`sem_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student_gpa`
--

LOCK TABLES `student_gpa` WRITE;
/*!40000 ALTER TABLE `student_gpa` DISABLE KEYS */;
INSERT INTO `student_gpa` VALUES (3,1,8.65),(3,2,9.55);
/*!40000 ALTER TABLE `student_gpa` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student_subjects`
--

DROP TABLE IF EXISTS `student_subjects`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student_subjects` (
  `student_id` int NOT NULL,
  `sub_id` int NOT NULL,
  PRIMARY KEY (`student_id`,`sub_id`),
  KEY `sub_id` (`sub_id`),
  CONSTRAINT `student_subjects_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `student` (`student_id`) ON DELETE CASCADE,
  CONSTRAINT `student_subjects_ibfk_2` FOREIGN KEY (`sub_id`) REFERENCES `sub` (`sub_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student_subjects`
--

LOCK TABLES `student_subjects` WRITE;
/*!40000 ALTER TABLE `student_subjects` DISABLE KEYS */;
INSERT INTO `student_subjects` VALUES (3,87),(3,88),(3,89),(3,90),(3,91);
/*!40000 ALTER TABLE `student_subjects` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sub`
--

DROP TABLE IF EXISTS `sub`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sub` (
  `sub_id` int NOT NULL,
  `sub_name` varchar(100) DEFAULT NULL,
  `sub_code` varchar(20) DEFAULT NULL,
  `credits` int DEFAULT '4',
  PRIMARY KEY (`sub_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sub`
--

LOCK TABLES `sub` WRITE;
/*!40000 ALTER TABLE `sub` DISABLE KEYS */;
INSERT INTO `sub` VALUES (1,'Engineering Graphics','CE101',4),(2,'Building Technology','CE103',4),(3,'Environmental Pollution and Management','CE105',4),(4,'Mathematics-I','MA109',4),(5,'Indian Value System and Social Consciousness','HS120',4),(6,'Mechanics of Materials','CE102',4),(7,'Surveying-I','CE104',4),(8,'Material Science','CY108',4),(9,'Mathematics II','MA108',4),(10,'Innovation, Incubation and Entrepreneurship','MG110',4),(11,'English and Professional Communication','HS112',4),(12,'Hydraulic Engineering','CE201',4),(13,'Environmental Engineering','CE203',4),(14,'Building Planning','CE205',4),(15,'Soil Mechanics','CE207',4),(16,'Concrete Technology','CE202',4),(17,'Highway Materials and Construction','CE204',4),(18,'Surveying-II','CE206',4),(19,'Elementary Structural Mechanics','CE208',4),(20,'Design of Steel Structures','CE301',4),(21,'Structural Analysis','CE303',4),(22,'Transport System Design','CE305',4),(23,'Estimation and Cost Analysis','CE302',4),(24,'Water Resources Engineering','CE304',4),(25,'Design of Concrete Structures','CE306',4),(26,'Construction Project Management','CE401',2),(27,'Industrial Internship/Professional Experience','CEP08',2),(28,'Semiconductor Physics and Devices','EC101',4),(29,'Mathematics-I','MA117',4),(30,'Fundamentals of Computer and Programming','CS110',4),(31,'Fundamentals of Electrical Engineering','EE110',4),(32,'English and Professional Communication','HS110',4),(33,'Mathematics-II','MA116',4),(34,'Electronic Circuits','EC102',4),(35,'Digital Logic Design','EC104',4),(36,'Network Analysis and Synthesis','EE104',4),(37,'Energy and Environmental Engineering','EG110',4),(38,'Analog Circuits','EC201',4),(39,'Signals and Systems','EC203',4),(40,'Microprocessors and Microcontrollers','EC205',4),(41,'Principles of Communication Systems','EC207',4),(42,'Professional Ethics, Economics, and Business Management','MG210',4),(43,'Statistical Signal Analysis','EC202',4),(44,'Linear IC Applications','EC204',4),(45,'Electromagnetic Waves','EC206',4),(46,'Digital Integrated Circuits','EC208',4),(47,'Control Systems','EE258',4),(48,'Digital Communication','EC301',4),(49,'Digital Signal Processing','EC303',4),(50,'Microwave Components and Communication','EC302',4),(51,'VLSI Design','VL312',4),(52,'Project Phase – I','EC304',2),(53,'Project Phase-II','EC401',2),(54,'Internship training in Industry','ECP08',2),(55,'Foundation Course in Mathematics','MA125',4),(56,'Calculus','MA127',4),(57,'Computer Programming using C/C++','MA131',4),(58,'Engineering Physics','EP109',4),(59,'Foundation Course in Algebra','MA122',4),(60,'Advanced Calculus','MA124',4),(61,'Fundamentals of Python Programming','MA134',4),(62,'Digital Electronics and Logic Design','EC106',4),(63,'Probability and Statistics','MA136',4),(64,'Element of Analysis','MA201',4),(65,'Discrete Mathematics for Computing','MA207',4),(66,'Data Structure and algorithm','MA233',4),(67,'Database Management System','MACS2XX',4),(68,'Numerical Analysis','MA202',4),(69,'Computational Linear Algebra','MA206',4),(70,'Elementary Number theory','MA234',4),(71,'Design and Analysis of Algorithms','MA236',4),(72,'Ordinary Differential Equations and computations','MA305',4),(73,'Foundation of Data Science','MA307',4),(74,'Machine Learning','MACS3XX1',4),(75,'Optimization Techniques and Computing','MA306',4),(76,'Partial Differential Equation and Computing','MA308',4),(77,'Fundamentals Artificial Intelligence','MACS3XX2',4),(78,'Topology and Functional Analysis','MA407',4),(79,'Industrial Internship / Professional Experience','MA404',2),(80,'Introduction to Computer Science','CS101',4),(81,'Introduction to Programming','CS103',4),(82,'Electrical Network Analysis','EE103',4),(83,'Fundamentals of Engineering Mathematics','MA105',4),(84,'Data Structures','CS102',4),(85,'Web Programming and Python','CS104',4),(86,'Linear Algebra and Statistics','MA106',4),(87,'Computer Organization','CS201',4),(88,'Database Management Systems','CS203',4),(89,'Design and Analysis of Algorithms','CS205',4),(90,'Discrete Mathematics','CS207',4),(91,'Object Oriented Programming','CS231',4),(92,'Microprocessor and Interfacing Techniques','CS202',4),(93,'Computer Networks','CS204',4),(94,'Automata and Formal Languages','CS206',4),(95,'Artificial Intelligence','CS232',4),(96,'Information Security','CS233',4),(97,'Operating Systems','CS301',4),(98,'Machine Learning','CS331',4),(99,'System Software','CS302',4),(100,'Distributed Computing','CS332',4),(101,'Cyber Physical Systems','CS431',4),(102,'Industrial Internship / Professional Experience','CSP08',2),(103,'Basic Electrical Engineering','EE101',4),(104,'Engineering Drawing','ME110',2),(105,'Fundamentals of Physics','PH109',4),(106,'Mathematics-I','MA113',4),(107,'Electrical Circuits','EE102',4),(108,'Electronics Devices and Circuits','EC108',4),(109,'Applied Thermal Engineering','ME108',4),(110,'Mathematics-II','MA114',4),(111,'Electrical Machines I','EE201',4),(112,'Signals & Systems','EE203',4),(113,'Electromagnetic theory','EE231',4),(114,'Digital Circuits','EC209',4),(115,'Electrical Machines – II','EE202',4),(116,'Elements of Power Systems','EE204',4),(117,'Numerical Methods and Applications to Electrical Engineering','EE232',4),(118,'Control Systems','EE301',4),(119,'Power Electronic Converters','EE303',4),(120,'Power System Analysis','EE331',4),(121,'Electrical and Electronic Measurements','EE302',4),(122,'Micro-processors & Micro-controllers','EE304',4),(123,'Electrical Machine Design','EE332',4),(124,'Industrial Internship','EEP08',2),(125,'Introduction to Chemical Engineering','CH101',4),(126,'Energy and Environment in Chemical Engineering','EG111',4),(127,'Mathematics','MA107',4),(128,'Applied Chemistry','CY107',4),(129,'Workshop Practice','ME105',2),(130,'Process Calculations','CH102',4),(131,'Unit Processes','CH104',4),(132,'Numerical Methods in Chemical Engineering','CH106',4),(133,'Fundamentals of Computer and Programming','CH108',4),(134,'Mechanical Operations','CH201',4),(135,'Fluid Flow Operations','CH203',4),(136,'Heat Transfer Operations','CH205',4),(137,'Mass Transfer Operations-I','CH207',4),(138,'Chemical Engineering Thermodynamics – I','CH202',4),(139,'Mass Transfer Operations – II','CH204',4),(140,'Chemical Reaction Engineering-I','CH206',4),(141,'General Chemical Technology','CH301',4),(142,'Chemical Engineering Thermodynamics– II','CH303',4),(143,'Chemical Reaction Engineering – II','CH305',4),(144,'Seminar','CH307',2),(145,'Instrumentation and Process Control','CH302',4),(146,'Process Equipment Design','CH304',4),(147,'Chemical Engineering Plant Design and Economics','CH306',4),(148,'Project-I','CH308',2),(149,'Process Modelling and Simulation','CH401',4),(150,'Elements of Transport Phenomena','CH403',4),(151,'Project-II','CH405',2),(152,'Industrial Internship','CHP08',2),(153,'Business Statistics','MS101',4),(154,'Management Accounting','MS103',4),(155,'Organizational Behaviour and Principles of Management','MS105',4),(156,'Managerial Economics','MS107',4),(157,'Analytics in Operations Management','MS109',4),(158,'Business Computing and Prescriptive Analytics','MS111',4),(159,'Financial Management','MS102',4),(160,'Marketing Management','MS104',4),(161,'Human Resource Management','MS106',4),(162,'Research Methodology','MS108',4),(163,'Descriptive Analytics, Data Visualization and Analytics','MS110',4),(164,'Data Base and Mining for Managers','MS112',4),(165,'Business Communication Skills','MS114',4),(166,'Business Analytics','MS201',4),(167,'Marketing Analytics','MS203',4),(168,'Financial Analytics','MS205',4),(169,'Econometrics','MS207',4),(170,'Capstone Project','MS209',2),(171,'Advanced Business Analytics','MS202',4),(172,'Predictive Analytics','MS204',4),(173,'Managing Digital Transformation','MS206',4),(174,'Integrative Project and Dissertation','MS208',2),(175,'Waves and Mechanics','EP101',4),(176,'Basics of Electronics','EP103',4),(177,'Thermodynamics','EP105',4),(178,'Numerical Methods and Computer Programming','EP107',4),(179,'Mathematics for Physical Sciences-I','MA123',4),(180,'Basics of Electromagnetics','EP102',4),(181,'Introduction to Python Programming','EP104',4),(182,'Quantum Physics and Applications','EP106',4),(183,'Mathematics for Physical Sciences-II','MA118',4),(184,'Solid State Physics','EP201',4),(185,'Classical Mechanics','EP203',4),(186,'Statistical Mechanics','EP231',4),(187,'Introduction to Mathematical Physics','EP202',4),(188,'Semiconductor Physics','EP204',4),(189,'Electrodynamics and its Applications','EP232',4),(190,'Atomic and Molecular Physics','EP301',4),(191,'Digital Electronics','EP303',4),(192,'Introduction to Nuclear and Particle Physics','EP331',4),(193,'Optics, Laser and Photonics','EP302',4),(194,'Introduction to Quantum Computation','EP304',4),(195,'Plasma Science and Applications','EP332',4),(196,'Machine Learning','EC328',4),(197,'Microprocessor and Microcontrollers','EP401',4),(198,'Industrial Internship','EP402',2);
/*!40000 ALTER TABLE `sub` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `update_sem_request`
--

DROP TABLE IF EXISTS `update_sem_request`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `update_sem_request` (
  `req_sem_id` int NOT NULL AUTO_INCREMENT,
  `student_id` int DEFAULT NULL,
  `new_sem` int DEFAULT NULL,
  PRIMARY KEY (`req_sem_id`),
  KEY `student_id` (`student_id`),
  KEY `new_sem` (`new_sem`),
  CONSTRAINT `update_sem_request_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `student` (`student_id`) ON DELETE CASCADE,
  CONSTRAINT `update_sem_request_ibfk_2` FOREIGN KEY (`new_sem`) REFERENCES `sem` (`sem_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `update_sem_request`
--

LOCK TABLES `update_sem_request` WRITE;
/*!40000 ALTER TABLE `update_sem_request` DISABLE KEYS */;
/*!40000 ALTER TABLE `update_sem_request` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-22 21:46:21
