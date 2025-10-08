-- MySQL dump 10.13  Distrib 8.0.43, for macos15.4 (arm64)
--
-- Host: localhost    Database: round2
-- ------------------------------------------------------
-- Server version	8.3.0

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
-- Table structure for table `dc_competition`
--

DROP TABLE IF EXISTS `dc_competition`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dc_competition` (
  `id` int NOT NULL AUTO_INCREMENT,
  `is_active` tinyint(1) DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `ix_dc_competition_id` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dc_competition`
--

LOCK TABLES `dc_competition` WRITE;
/*!40000 ALTER TABLE `dc_competition` DISABLE KEYS */;
INSERT INTO `dc_competition` (`id`, `is_active`, `created_at`, `updated_at`) VALUES (1,1,'2025-10-01 12:09:22','2025-10-03 13:36:51');
/*!40000 ALTER TABLE `dc_competition` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dc_meta`
--

DROP TABLE IF EXISTS `dc_meta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dc_meta` (
  `id` int NOT NULL AUTO_INCREMENT,
  `answer` varchar(255) NOT NULL,
  `bonus_points` int DEFAULT '50',
  `is_active` tinyint(1) DEFAULT '1',
  `required_count` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dc_meta`
--

LOCK TABLES `dc_meta` WRITE;
/*!40000 ALTER TABLE `dc_meta` DISABLE KEYS */;
INSERT INTO `dc_meta` (`id`, `answer`, `bonus_points`, `is_active`, `required_count`, `created_at`) VALUES (1,'flag{META_SOLVED}',50,1,10,'2025-09-29 10:07:44');
/*!40000 ALTER TABLE `dc_meta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dc_meta_submissions`
--

DROP TABLE IF EXISTS `dc_meta_submissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dc_meta_submissions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `submission` varchar(255) NOT NULL,
  `is_correct` tinyint(1) NOT NULL,
  `awarded_points` int DEFAULT '0',
  `timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_meta_user_correct_once` (`user_id`,`is_correct`),
  CONSTRAINT `dc_meta_submissions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `dc_users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dc_meta_submissions`
--

LOCK TABLES `dc_meta_submissions` WRITE;
/*!40000 ALTER TABLE `dc_meta_submissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `dc_meta_submissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dc_questions`
--

DROP TABLE IF EXISTS `dc_questions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dc_questions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(100) NOT NULL,
  `description` text NOT NULL,
  `cipher_text` text,
  `answer` varchar(255) NOT NULL,
  `difficulty` enum('easy','medium','hard') NOT NULL,
  `points` int NOT NULL,
  `hint` text,
  `meta_fragment` text,
  `meta_position` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dc_questions`
--

LOCK TABLES `dc_questions` WRITE;
/*!40000 ALTER TABLE `dc_questions` DISABLE KEYS */;
INSERT INTO `dc_questions` (`id`, `title`, `description`, `cipher_text`, `answer`, `difficulty`, `points`, `hint`, `meta_fragment`, `meta_position`, `created_at`) VALUES (1,'The Classic','The enemy intercepted a short message. It looks gibberish, but maybe it’s just wearing a disguise.','djNSeV9FYSR5==','v3Ry_Ea$y','easy',10,'Used to transmit binary data over text channels, like email attachments.','f',1,'2025-09-29 10:07:44');
INSERT INTO `dc_questions` (`id`, `title`, `description`, `cipher_text`, `answer`, `difficulty`, `points`, `hint`, `meta_fragment`, `meta_position`, `created_at`) VALUES (2,'Simple Shift','This message is scrambled with the simplest substitution of them all.','BUU_LBH_XABJ_EBG','OHH_YOU_KNOW_ROT','easy',10,'Caesar shift by 13.','la',2,'2025-09-29 10:07:44');
INSERT INTO `dc_questions` (`id`, `title`, `description`, `cipher_text`, `answer`, `difficulty`, `points`, `hint`, `meta_fragment`, `meta_position`, `created_at`) VALUES (3,'Pairs of Numbers','It looks like pairs of numbers and letters. Maybe each pair is hiding something.','744869735f5740735f6833585f21','tHis_W@s_h3X_!','easy',10,'Base-16. Every two characters = one byte.','g{',3,'2025-09-29 10:07:44');
INSERT INTO `dc_questions` (`id`, `title`, `description`, `cipher_text`, `answer`, `difficulty`, `points`, `hint`, `meta_fragment`, `meta_position`, `created_at`) VALUES (4,'Double Trouble','Two layers of disguise. One is a shift, the other an encoding.','dkFxMzNxX3EwaE95M19nRTBoT3kz','iNd33d_d0uBl3_tR0uBl3','medium',20,'ROT13 first, then Base64.','ME',4,'2025-09-29 10:07:44');
INSERT INTO `dc_questions` (`id`, `title`, `description`, `cipher_text`, `answer`, `difficulty`, `points`, `hint`, `meta_fragment`, `meta_position`, `created_at`) VALUES (5,'Hash Clash','This short string looks random but always produces the same output. Can you guess what word made it?','6eea9b7ef19179a06954edd0f6c05ceb','qwertyuiop','medium',20,'It’s a 32-character MD5 hash.','T',5,'2025-09-29 10:07:44');
INSERT INTO `dc_questions` (`id`, `title`, `description`, `cipher_text`, `answer`, `difficulty`, `points`, `hint`, `meta_fragment`, `meta_position`, `created_at`) VALUES (6,'Emoji Speak','Seems like someone tried to write in emojis instead of binary.','🔴🔴🔵🔵 🔴🔵🔴🔵','---','medium',20,'Think binary → ASCII.','A_',6,'2025-09-29 10:07:44');
INSERT INTO `dc_questions` (`id`, `title`, `description`, `cipher_text`, `answer`, `difficulty`, `points`, `hint`, `meta_fragment`, `meta_position`, `created_at`) VALUES (7,'Key to the Lock','Classic polyalphabetic substitution. The title hides the secret.','Lxfopvefrnhr','---','medium',20,'This is a Vigenère cipher. The key is LOCK.','SO',7,'2025-09-29 10:07:44');
INSERT INTO `dc_questions` (`id`, `title`, `description`, `cipher_text`, `answer`, `difficulty`, `points`, `hint`, `meta_fragment`, `meta_position`, `created_at`) VALUES (8,'Hidden in Whitespace','The file might look empty, but is it really ???','https://drive.google.com/file/d/1SAotcWrPXpF93L8plPM0gxpKXuMGl7oV/view?usp=sharing','Wasn\'t_it_really_bizarre!!','hard',40,'Inspect the file carefully. Whitespace isn’t always empty. It can be a language too.','LV',8,'2025-09-29 10:07:44');
INSERT INTO `dc_questions` (`id`, `title`, `description`, `cipher_text`, `answer`, `difficulty`, `points`, `hint`, `meta_fragment`, `meta_position`, `created_at`) VALUES (9,'Metadata Matters','This image looks innocent. But files often have secrets in their properties.','https://drive.google.com/file/d/1B4RBrV4N_irs_pocYZP3Zgp001nOd801/view?usp=sharing','Heh3_y0U_g0t_H3r3','hard',40,'Check EXIF metadata.','E',9,'2025-09-29 10:07:44');
INSERT INTO `dc_questions` (`id`, `title`, `description`, `cipher_text`, `answer`, `difficulty`, `points`, `hint`, `meta_fragment`, `meta_position`, `created_at`) VALUES (10,'Final Lock','Last test. A simple substitution where A=Z, B=Y … the world flipped.','WZNM_ZGYZHS_XIZXPVW\n','DAMN_ATBASH_CRACKED','hard',40,'It’s the Atbash cipher.','D}',10,'2025-09-29 10:07:44');
/*!40000 ALTER TABLE `dc_questions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dc_solves`
--

DROP TABLE IF EXISTS `dc_solves`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dc_solves` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `question_id` int NOT NULL,
  `is_correct` tinyint(1) NOT NULL,
  `used_hint` tinyint(1) DEFAULT '0',
  `timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `question_id` (`question_id`),
  CONSTRAINT `dc_solves_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `dc_users` (`id`),
  CONSTRAINT `dc_solves_ibfk_2` FOREIGN KEY (`question_id`) REFERENCES `dc_questions` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dc_solves`
--

LOCK TABLES `dc_solves` WRITE;
/*!40000 ALTER TABLE `dc_solves` DISABLE KEYS */;
INSERT INTO `dc_solves` (`id`, `user_id`, `question_id`, `is_correct`, `used_hint`, `timestamp`) VALUES (1,1,1,0,1,'2025-10-03 10:44:01');
/*!40000 ALTER TABLE `dc_solves` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dc_users`
--

DROP TABLE IF EXISTS `dc_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dc_users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `score` int DEFAULT '0',
  `is_admin` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `is_blocked` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dc_users`
--

LOCK TABLES `dc_users` WRITE;
/*!40000 ALTER TABLE `dc_users` DISABLE KEYS */;
INSERT INTO `dc_users` (`id`, `username`, `password`, `score`, `is_admin`, `created_at`, `is_blocked`) VALUES (1,'admin','admin123',10,1,'2025-09-29 10:07:44',0);
INSERT INTO `dc_users` (`id`, `username`, `password`, `score`, `is_admin`, `created_at`, `is_blocked`) VALUES (2,'demo','demo123',10,0,'2025-09-29 10:07:44',0);
INSERT INTO `dc_users` (`id`, `username`, `password`, `score`, `is_admin`, `created_at`, `is_blocked`) VALUES (3,'demo1','demo1234',10,0,'2025-09-30 11:57:19',0);
INSERT INTO `dc_users` (`id`, `username`, `password`, `score`, `is_admin`, `created_at`, `is_blocked`) VALUES (4,'demo2','demo12345',10,0,'2025-09-30 13:00:22',0);
INSERT INTO `dc_users` (`id`, `username`, `password`, `score`, `is_admin`, `created_at`, `is_blocked`) VALUES (5,'demo3','demo123456',10,0,'2025-09-30 13:01:05',0);
/*!40000 ALTER TABLE `dc_users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'round2'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-10-04 11:13:31
