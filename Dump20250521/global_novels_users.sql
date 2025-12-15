-- MySQL dump 10.13  Distrib 8.0.40, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: global_novels
-- ------------------------------------------------------
-- Server version	9.1.0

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
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('reader','author','admin') DEFAULT 'reader',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `reset_token` varchar(255) DEFAULT NULL,
  `reset_expires` datetime DEFAULT NULL,
  `avatar` varchar(255) DEFAULT 'default-avatar.jpg',
  `cover_image` varchar(255) DEFAULT 'default-cover.jpg',
  `remember_token` varchar(64) DEFAULT NULL,
  `token_expires` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`),
  KEY `idx_remember_token` (`remember_token`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'author1','yahya0elkhazraoui@gmail.com','$2y$10$bxKcUhtvatIQA.liavpgLOmV9hIyxDIHnWfqpR.ccGTVIbhYCrikq','author','2025-05-21 13:50:11',NULL,NULL,'682ddc7575599-IMG-20220607-WA0015.jpg','682ddc7ab997f-NHM__Ciel_Androgynous_body_neither_male_nor_female_folded_wings_fe232f00-d186-4e67-bf98-9e121e4f0121.png',NULL,NULL),(2,'author2','yahyaaoui@gmail.com','$2y$10$IR4m4R1U4KW6CEuQ7ENFFerleur6exQO3vLSyFKsWMIeh5d8ydYwi','author','2025-05-21 13:50:25',NULL,NULL,'default-avatar.jpg','default-cover.jpg',NULL,NULL),(3,'admin','admin@gmail.com','$2y$10$i/hLA82kmckuzIAnG0/tluqB5rshMLW3aYi.DCxF4WalzHpfdPVd.','admin','2025-05-21 13:50:48',NULL,NULL,'682ddb7375a36-NHM__Ciel_Androgynous_body_neither_male_nor_female_folded_wings_fe232f00-d186-4e67-bf98-9e121e4f0121.png','682ddb78940e3-IMG-20230627-WA0005.jpg',NULL,NULL),(4,'user','user@gmail.com','$2y$10$xweN9JAi3Chlvtb595kyQeJ27tXCg7I2LHvk9/pKQJFIVQZVJnwE.','reader','2025-05-21 13:51:06',NULL,NULL,'default-avatar.jpg','default-cover.jpg',NULL,NULL);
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

-- Dump completed on 2025-05-21 15:01:54
