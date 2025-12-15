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
-- Table structure for table `novels`
--

DROP TABLE IF EXISTS `novels`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `novels` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `cover_image` varchar(255) DEFAULT 'default.jpg',
  `type` enum('original','translated') NOT NULL DEFAULT 'original',
  `status` enum('ongoing','completed','hiatus','dropped') DEFAULT 'ongoing',
  `author_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `author_id` (`author_id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `novels`
--

LOCK TABLES `novels` WRITE;
/*!40000 ALTER TABLE `novels` DISABLE KEYS */;
INSERT INTO `novels` VALUES (1,'That Time I Got Reincarnated as a Slime','A man is reincarnated as a slime in a fantasy world and builds his own nation.','slime.jpg','translated','ongoing',1,'2025-05-21 13:48:19','2025-05-21 13:48:19'),(2,'Overlord','A player trapped in a game world takes on the role of an undead overlord, seeking to dominate the realm.','overlord.jpg','translated','ongoing',1,'2025-05-21 13:48:19','2025-05-21 13:48:19'),(3,'Re:Zero – Starting Life in Another World','A young man gains the power to rewind time upon death, facing hardships and tragedies.','rezero.jpg','translated','ongoing',1,'2025-05-21 13:48:19','2025-05-21 13:48:19'),(4,'No Game No Life','A genius gaming sibling duo is transported to a world where games determine everything.','nogame_nolife.jpg','translated','hiatus',1,'2025-05-21 13:48:19','2025-05-21 13:48:19'),(5,'The Rising of the Shield Hero','A man is summoned to another world as the Shield Hero and faces betrayal and adversity.','shield_hero.jpg','translated','ongoing',1,'2025-05-21 13:48:19','2025-05-21 13:48:19'),(6,'My Isekai Life','A corporate worker is transported to another world and becomes the strongest sage.','my_isekai_life.jpg','translated','ongoing',1,'2025-05-21 13:48:19','2025-05-21 13:48:19'),(7,'Mushoku Tensei: Jobless Reincarnation','A NEET is reincarnated in a fantasy world with all his past memories intact.','mushoku_tensei.jpg','translated','ongoing',2,'2025-05-21 13:48:19','2025-05-21 13:48:19'),(8,'Arifureta: From Commonplace to World’s Strongest','A weak student is betrayed and left for dead, only to rise as one of the strongest.','arifureta.jpg','translated','ongoing',2,'2025-05-21 13:48:19','2025-05-21 13:48:19'),(9,'Sword Art Online','Players trapped in a VR MMORPG must clear the game to escape.','sao.jpg','translated','ongoing',2,'2025-05-21 13:48:19','2025-05-21 13:48:19'),(10,'Log Horizon','A group of gamers is trapped in an MMORPG and must learn to survive in the virtual world.','log_horizon.jpg','translated','ongoing',1,'2025-05-21 13:48:19','2025-05-21 13:48:19'),(11,'How a Realist Hero Rebuilt the Kingdom','A man summoned to another world uses his modern knowledge to rebuild a struggling kingdom.','realist_hero.jpg','translated','ongoing',1,'2025-05-21 13:48:19','2025-05-21 13:48:19'),(12,'The Saga of Tanya the Evil','A ruthless salaryman is reincarnated as a little girl in a world of war and magic.','tanya_evil.jpg','translated','ongoing',2,'2025-05-21 13:48:19','2025-05-21 13:48:19'),(13,'Konosuba: God’s Blessing on This Wonderful World!','A boy is reincarnated in a fantasy world with a useless goddess by his side.','konosuba.jpg','translated','ongoing',1,'2025-05-21 13:48:19','2025-05-21 13:48:19'),(14,'Cautious Hero: The Hero is Overpowered but Overly Cautious','A hero is summoned but refuses to fight unless he is 100% prepared.','cautious_hero.jpg','translated','completed',2,'2025-05-21 13:48:19','2025-05-21 13:48:19'),(15,'That Time I Got Reincarnated as a Slime: The Side Stories','A collection of side stories from the Slime universe.','slime_side.jpg','translated','completed',2,'2025-05-21 13:48:19','2025-05-21 13:48:19');
/*!40000 ALTER TABLE `novels` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-05-21 15:01:55
