-- MySQL dump 10.13  Distrib 8.0.34, for Win64 (x86_64)
--
-- Host: localhost    Database: tour_firm
-- ------------------------------------------------------
-- Server version	8.0.34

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
-- Table structure for table `client`
--

DROP TABLE IF EXISTS `client`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `client` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `first_name` varchar(45) NOT NULL,
  `last_name` varchar(45) NOT NULL,
  `middle_name` varchar(45) DEFAULT NULL,
  `birth_date` date NOT NULL,
  `gender` enum('M','F') NOT NULL,
  `city_of_birth` varchar(45) NOT NULL,
  `nationality` varchar(45) NOT NULL,
  `date_of_issue` date NOT NULL,
  `date_of_expiry` date NOT NULL,
  `record_number` varchar(45) NOT NULL,
  `authority` varchar(45) NOT NULL,
  `passport_number` varchar(45) NOT NULL,
  `email` varchar(45) DEFAULT NULL,
  `phone_number` varchar(45) DEFAULT NULL,
  `register_date` date NOT NULL,
  `desires` varchar(200) DEFAULT NULL,
  `discount_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`),
  UNIQUE KEY `passport_number_UNIQUE` (`passport_number`),
  KEY `client_discount_FK_idx` (`discount_id`),
  CONSTRAINT `client_discount_FK` FOREIGN KEY (`discount_id`) REFERENCES `discount` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `client`
--

LOCK TABLES `client` WRITE;
/*!40000 ALTER TABLE `client` DISABLE KEYS */;
INSERT INTO `client` VALUES (1,'John','Doe','William','1990-05-15','M','New York','American','2015-06-20','2025-06-20','AB123456','US Gov','ABC123456','john@example.com','+1234567890','2023-01-01','Sightseeing in Europe',1),(2,'Alice','Smith','Jane','1985-09-22','F','London','British','2014-07-10','2024-07-10','CD654321','UK Gov','XYZ987654','alice@example.com','+1987654321','2023-02-15','Beach vacations',2),(3,'Emma','Johnson',NULL,'1992-12-10','F','Los Angeles','American','2016-04-05','2026-04-05','EF789012','US Gov','DEF456789','emma@example.com','+1122334455','2023-03-20','Adventure travel',3),(4,'Michael','Brown','Andrew','1988-07-28','M','Chicago','American','2017-10-15','2027-10-15','GH345678','US Gov','GHI123456','michael@example.com','+9988776655','2023-04-12','Mountain trekking',4),(5,'Sophia','Lee','Grace','1995-03-18','F','Seoul','Korean','2018-08-25','2028-08-25','KL901234','Korean Gov','KLM987654','sophia@example.com','+8212345678','2023-05-07','Cultural tours',1),(6,'Max','Martinez',NULL,'1990-11-29','M','Madrid','Spanish','2017-06-30','2027-06-30','MN567890','Spain Gov','MNO345678','max@example.com','+3467890123','2023-06-18','Beach holidays',2);
/*!40000 ALTER TABLE `client` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `country`
--

DROP TABLE IF EXISTS `country`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `country` (
  `id` bigint unsigned NOT NULL,
  `name` varchar(45) NOT NULL,
  `description` varchar(200) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `country`
--

LOCK TABLES `country` WRITE;
/*!40000 ALTER TABLE `country` DISABLE KEYS */;
INSERT INTO `country` VALUES (1,'France','European country famous for its art, culture, and cuisine.'),(2,'France','Known for its rich history, beautiful landscapes, and vibrant culture.'),(3,'Italy','Renowned for its history, art, and delicious cuisine.'),(4,'Germany','Country known for its technological innovation and rich cultural heritage.'),(5,'Germany','Known for its ancient history, stunning islands, and Mediterranean coastline.'),(6,'Japan','Famous for its unique blend of tradition and modernity.');
/*!40000 ALTER TABLE `country` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discount`
--

DROP TABLE IF EXISTS `discount`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `discount` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(45) NOT NULL,
  `percent` decimal(10,0) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discount`
--

LOCK TABLES `discount` WRITE;
/*!40000 ALTER TABLE `discount` DISABLE KEYS */;
INSERT INTO `discount` VALUES (1,'Initial',0),(2,'Basic',5),(3,'Extended',10),(4,'Premium',15),(5,'VIP',20);
/*!40000 ALTER TABLE `discount` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `event`
--

DROP TABLE IF EXISTS `event`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `event` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(45) NOT NULL,
  `description` varchar(200) DEFAULT NULL,
  `time_start` date NOT NULL,
  `time_end` date DEFAULT NULL,
  `place_start` varchar(45) DEFAULT NULL,
  `place_end` varchar(45) DEFAULT NULL,
  `type` varchar(45) DEFAULT NULL,
  `station_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`),
  KEY `event_station_FK_idx` (`station_id`),
  CONSTRAINT `event_station_FK` FOREIGN KEY (`station_id`) REFERENCES `station` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `event`
--

LOCK TABLES `event` WRITE;
/*!40000 ALTER TABLE `event` DISABLE KEYS */;
INSERT INTO `event` VALUES (1,'City Tour','Guided tour around the city','2023-05-16','2023-05-16','Paris','Paris','Tour',1),(2,'Fine Dining Experience','Exclusive dining at a renowned restaurant','2023-05-17','2023-05-17','Paris','Paris','Dining',1),(3,'Beach Day','Relaxing day at the beach','2023-05-18','2023-05-18','Barcelona','Barcelona','Leisure',2),(4,'Historical Museum Visit','Visit to a historical museum','2023-06-11','2023-06-11','Barcelona','Barcelona','Visit',2),(5,'Ancient Ruins Exploration','Exploring ancient ruins','2023-07-06','2023-07-06','Rome','Rome','Exploration',3),(6,'Italian Cuisine Cooking Class','Hands-on Italian cuisine experience','2023-07-07','2023-07-07','Rome','Rome','Cooking',3),(7,'Mountain Hike','Guided hike through scenic trails','2023-07-25','2023-07-25','Athens','Athens','Hike',5),(8,'Ancient Temples Tour','Tour of historic temples','2023-07-26','2023-07-26','Athens','Athens','Tour',5),(9,'Beach Volleyball Tournament','Fun beach volleyball event','2023-08-15','2023-08-15','Tokyo','Tokyo','Sport',6),(10,'Sushi Making Workshop','Learning to make sushi','2023-08-16','2023-08-16','Tokyo','Tokyo','Workshop',6),(11,'Tea Ceremony Experience','Traditional Japanese tea ceremony','2023-08-25','2023-08-25','Tokyo','Tokyo','Ceremony',6),(12,'Shrine Visit','Visit to a Japanese shrine','2023-08-26','2023-08-26','Tokyo','Tokyo','Visit',6);
/*!40000 ALTER TABLE `event` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `international_passport`
--

DROP TABLE IF EXISTS `international_passport`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `international_passport` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `first_name` varchar(45) NOT NULL,
  `last_name` varchar(45) NOT NULL,
  `middle_name` varchar(45) DEFAULT NULL,
  `birth_date` date NOT NULL,
  `gender` enum('M','F') NOT NULL,
  `city_of_birth` varchar(45) NOT NULL,
  `nationality` varchar(45) NOT NULL,
  `date_of_issue` date NOT NULL,
  `date_of_expiry` date NOT NULL,
  `passport_number` varchar(45) NOT NULL,
  `record_number` varchar(45) NOT NULL,
  `authority` varchar(45) NOT NULL,
  `type` enum('P','F','R','B') NOT NULL,
  `country_code` varchar(45) NOT NULL,
  `client_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`),
  KEY `international_passport_client_FK_idx` (`client_id`),
  CONSTRAINT `international_passport_client_FK` FOREIGN KEY (`client_id`) REFERENCES `client` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `international_passport`
--

LOCK TABLES `international_passport` WRITE;
/*!40000 ALTER TABLE `international_passport` DISABLE KEYS */;
INSERT INTO `international_passport` VALUES (1,'John','Doe','William','1990-05-15','M','New York','American','2015-06-20','2025-06-20','ABC123456','AB123456','US Gov','P','US',1),(2,'Alice','Smith','Jane','1985-09-22','F','London','British','2014-07-10','2024-07-10','XYZ987654','CD654321','UK Gov','P','UK',2),(3,'Emma','Johnson',NULL,'1992-12-10','F','Los Angeles','American','2016-04-05','2026-04-05','DEF456789','EF789012','US Gov','F','US',3),(4,'Michael','Brown','Andrew','1988-07-28','M','Chicago','American','2017-10-15','2027-10-15','GHI123456','GH345678','US Gov','R','US',4),(5,'Sophia','Lee','Grace','1995-03-18','F','Seoul','Korean','2018-08-25','2028-08-25','KLM987654','KL901234','Korean Gov','P','KR',5),(6,'Max','Martinez',NULL,'1990-11-29','M','Madrid','Spanish','2017-06-30','2027-06-30','MNO345678','MN567890','Spain Gov','P','ES',6);
/*!40000 ALTER TABLE `international_passport` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `station`
--

DROP TABLE IF EXISTS `station`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `station` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(45) NOT NULL,
  `date_arrival` date NOT NULL,
  `date_departure` date NOT NULL,
  `country_id` bigint unsigned NOT NULL,
  `tour_id` bigint unsigned NOT NULL,
  `city` varchar(45) NOT NULL,
  `living_title` varchar(45) DEFAULT NULL,
  `living_address` varchar(45) DEFAULT NULL,
  `living_description` varchar(200) DEFAULT NULL,
  `transport_arrival` enum('plane','train','bus','car','ship','other') NOT NULL,
  `order` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`),
  KEY `station_country_idx` (`country_id`),
  KEY `station_tour_idx` (`tour_id`),
  CONSTRAINT `station_country` FOREIGN KEY (`country_id`) REFERENCES `country` (`id`),
  CONSTRAINT `station_tour` FOREIGN KEY (`tour_id`) REFERENCES `tour` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `station`
--

LOCK TABLES `station` WRITE;
/*!40000 ALTER TABLE `station` DISABLE KEYS */;
INSERT INTO `station` VALUES (1,'Paris','2023-05-15','2023-05-17',1,1,'Paris','Hotel Eiffel','123 Rue de Rivoli','Cozy hotel near the Eiffel Tower','plane',1),(2,'Barcelona','2023-06-10','2023-06-12',2,2,'Barcelona','Beach Resort','456 Beachfront Avenue','Beautiful resort by the sea','train',2),(3,'Rome','2023-07-05','2023-07-07',3,1,'Rome','Roman Villa','789 Colosseum Street','Charming villa with a view of the Colosseum','plane',3),(4,'Berlin','2023-08-20','2023-08-22',4,2,'Berlin','City Center Apartments','101 Brandenburg Blvd','Modern apartments in the heart of the city','train',4),(5,'Athens','2023-09-12','2023-09-14',5,5,'Athens','Acropolis View Hotel','246 Parthenon Road','Hotel with a view of the Acropolis','plane',5),(6,'Tokyo','2023-10-08','2023-10-10',6,6,'Tokyo','Traditional Ryokan','369 Cherry Blossom Lane','Traditional Japanese inn experience','plane',6);
/*!40000 ALTER TABLE `station` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tour`
--

DROP TABLE IF EXISTS `tour`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tour` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(45) NOT NULL,
  `description` varchar(200) DEFAULT NULL,
  `price` decimal(10,0) unsigned NOT NULL,
  `date_start` date NOT NULL,
  `date_end` date NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tour`
--

LOCK TABLES `tour` WRITE;
/*!40000 ALTER TABLE `tour` DISABLE KEYS */;
INSERT INTO `tour` VALUES (1,'Paris Adventure','Explore the beauty of Paris',1500,'2023-05-15','2023-05-25'),(2,'Sunny France','Discover the charm of Spain',1200,'2023-12-24','2023-06-20'),(3,'Italian Dream','Experience the wonders of Italy',1800,'2023-12-28','2023-07-15'),(4,'German Getaway','Explore the best of Germany',1000,'2023-08-20','2023-08-30'),(5,'German Odyssey','Adventures in the heart of Germany',1400,'2023-09-12','2023-09-22'),(6,'Japanese Journey','Discover the traditions of Japan',2000,'2023-10-08','2023-10-18');
/*!40000 ALTER TABLE `tour` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tour_card`
--

DROP TABLE IF EXISTS `tour_card`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tour_card` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `tour_id` bigint unsigned NOT NULL,
  `client_id` bigint unsigned NOT NULL,
  `sold_date` date NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`),
  KEY `card_tour_FK_idx` (`tour_id`),
  KEY `card_client_FK_idx` (`client_id`),
  CONSTRAINT `card_client_FK` FOREIGN KEY (`client_id`) REFERENCES `client` (`id`),
  CONSTRAINT `card_tour_FK` FOREIGN KEY (`tour_id`) REFERENCES `tour` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tour_card`
--

LOCK TABLES `tour_card` WRITE;
/*!40000 ALTER TABLE `tour_card` DISABLE KEYS */;
INSERT INTO `tour_card` VALUES (1,1,1,'2023-12-01'),(2,2,2,'2023-12-02'),(3,3,3,'2023-12-03'),(4,4,4,'2023-12-04'),(5,5,5,'2023-12-05'),(6,6,6,'2023-12-06');
/*!40000 ALTER TABLE `tour_card` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `visa`
--

DROP TABLE IF EXISTS `visa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `visa` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `visa_info_id` bigint unsigned NOT NULL,
  `client_id` bigint unsigned NOT NULL,
  `date_of_issue` date NOT NULL,
  `date_of_expiry` date NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`),
  KEY `visa_info_FK_idx` (`visa_info_id`),
  KEY `visa_client_FK_idx` (`client_id`),
  CONSTRAINT `visa_client_FK` FOREIGN KEY (`client_id`) REFERENCES `client` (`id`),
  CONSTRAINT `visa_info_FK` FOREIGN KEY (`visa_info_id`) REFERENCES `visa_info` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `visa`
--

LOCK TABLES `visa` WRITE;
/*!40000 ALTER TABLE `visa` DISABLE KEYS */;
INSERT INTO `visa` VALUES (1,1,1,'2023-01-15','2023-02-15'),(2,2,2,'2023-03-20','2023-09-20'),(3,3,3,'2023-05-10','2023-11-10'),(4,4,4,'2023-07-25','2024-07-25'),(5,5,5,'2023-09-05','2023-10-05'),(6,6,6,'2023-11-12','2024-08-12');
/*!40000 ALTER TABLE `visa` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `visa_country`
--

DROP TABLE IF EXISTS `visa_country`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `visa_country` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `visa_info_id` bigint unsigned NOT NULL,
  `country_id` bigint unsigned NOT NULL,
  `country_whitelisted` tinyint unsigned NOT NULL,
  `price_standard` decimal(10,0) unsigned NOT NULL,
  `price_fast` decimal(10,0) unsigned NOT NULL,
  `min_period_standard` int unsigned NOT NULL,
  `max_period_standard` int unsigned NOT NULL,
  `min_period_fast` int unsigned NOT NULL,
  `max_period_fast` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`),
  KEY `visa_country_info_id_idx` (`visa_info_id`),
  KEY `visa_country_country_id_FK_idx` (`country_id`),
  CONSTRAINT `visa_country_country_id_FK` FOREIGN KEY (`country_id`) REFERENCES `country` (`id`),
  CONSTRAINT `visa_country_info_id_FK` FOREIGN KEY (`visa_info_id`) REFERENCES `visa_info` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `visa_country`
--

LOCK TABLES `visa_country` WRITE;
/*!40000 ALTER TABLE `visa_country` DISABLE KEYS */;
INSERT INTO `visa_country` VALUES (1,1,1,1,100,150,15,30,7,15),(2,2,2,1,120,180,20,45,10,20),(3,3,3,1,130,200,25,50,12,25),(4,4,4,0,90,130,10,25,5,12),(5,5,5,0,110,160,18,35,8,18),(6,6,6,1,140,210,30,60,15,30);
/*!40000 ALTER TABLE `visa_country` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `visa_info`
--

DROP TABLE IF EXISTS `visa_info`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `visa_info` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(45) NOT NULL,
  `form` enum('shengen','green') NOT NULL,
  `type` enum('student','touristic','working') NOT NULL,
  `duracity` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `visa_info`
--

LOCK TABLES `visa_info` WRITE;
/*!40000 ALTER TABLE `visa_info` DISABLE KEYS */;
INSERT INTO `visa_info` VALUES (1,'Business Schengen Visa','shengen','working',90),(2,'Tourist Green Visa','green','touristic',60),(3,'Student Schengen Visa','shengen','student',180),(4,'Working Green Visa','green','working',365),(5,'Travel Schengen Visa','shengen','touristic',30),(6,'Student Green Visa','green','student',270);
/*!40000 ALTER TABLE `visa_info` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2023-12-21 19:46:41
