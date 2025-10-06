-- MySQL dump 10.13  Distrib 8.0.29, for Win64 (x86_64)
--
-- Host: localhost    Database: ormark_db
-- ------------------------------------------------------
-- Server version	8.0.29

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
-- Table structure for table `address`
--

DROP TABLE IF EXISTS `address`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `address` (
  `id` int NOT NULL AUTO_INCREMENT,
  `line1` text NOT NULL,
  `line2` text NOT NULL,
  `postal_code` varchar(10) NOT NULL,
  `mobile` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8_general_ci DEFAULT NULL,
  `city_id` int NOT NULL,
  `user_id` int NOT NULL,
  `first_name` varchar(50) DEFAULT NULL,
  `last_name` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_address_city1_idx` (`city_id`),
  KEY `fk_address_user1_idx` (`user_id`),
  CONSTRAINT `fk_address_city1` FOREIGN KEY (`city_id`) REFERENCES `city` (`id`),
  CONSTRAINT `fk_address_user1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `address`
--

LOCK TABLES `address` WRITE;
/*!40000 ALTER TABLE `address` DISABLE KEYS */;
INSERT INTO `address` VALUES (2,'88 a PAlliyapara aa','Wtinapha','12343','0776677654',1,8,'Kalani','Perera'),(3,'88 a PAlliyapara','Wtinapha','22555','0776677654',1,8,'Kalani','Perera'),(4,'100 B Kadawatha Rd','Malwatta','11231','0776677654',1,8,'Kalani','Perera'),(5,'88 a PAlliyapara','Wtinapha','12009','0776677654',1,8,'Kalani','Perera'),(6,'','Wtinapha','12009','0776677654',1,8,'Kalani','Perera'),(7,'Kandy','Wtinapha','12009','0776677654',1,8,'Kalani','Perera'),(8,'Kajj','haha','11550','0765555654',2,9,'Savindi','Lallka'),(13,'D Galloluwa','Minuwangoda','12988','0774433432',1,8,'Kavishka','Perera'),(14,'52/D,  Galloluwa , Minuwangoda','Pilimathala','11550','0774464138',2,8,'Savindi','Duleesha'),(15,'52/D Galloluwa','Minuwangoda','11234','776677656',2,8,'Kalani','Perera'),(16,'22 D Church Rd','Naiwala','12998','0774444440',2,9,'Samadhi','Anuththara'),(17,'22 D Church Rd','Naiwala','12998','0774444440',1,9,'Samadhini','Anuththara'),(19,'D Galloluwa Rd','Minuwangoda','12988','0774433432',1,9,'Kavishka','Perera');
/*!40000 ALTER TABLE `address` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart`
--

DROP TABLE IF EXISTS `cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart` (
  `id` int NOT NULL AUTO_INCREMENT,
  `qty` varchar(45) NOT NULL,
  `user_id` int NOT NULL,
  `product_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_cart_user1_idx` (`user_id`),
  KEY `fk_cart_product1_idx` (`product_id`),
  CONSTRAINT `fk_cart_product1` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`),
  CONSTRAINT `fk_cart_user1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=49 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart`
--

LOCK TABLES `cart` WRITE;
/*!40000 ALTER TABLE `cart` DISABLE KEYS */;
/*!40000 ALTER TABLE `cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `category`
--

DROP TABLE IF EXISTS `category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `category` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(45) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `category`
--

LOCK TABLES `category` WRITE;
/*!40000 ALTER TABLE `category` DISABLE KEYS */;
INSERT INTO `category` VALUES (1,'Men'),(2,'Women'),(3,'Kid');
/*!40000 ALTER TABLE `category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `city`
--

DROP TABLE IF EXISTS `city`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `city` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(45) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `city`
--

LOCK TABLES `city` WRITE;
/*!40000 ALTER TABLE `city` DISABLE KEYS */;
INSERT INTO `city` VALUES (1,'Colombo'),(2,'Minuwangoda');
/*!40000 ALTER TABLE `city` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `color`
--

DROP TABLE IF EXISTS `color`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `color` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(45) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `color`
--

LOCK TABLES `color` WRITE;
/*!40000 ALTER TABLE `color` DISABLE KEYS */;
INSERT INTO `color` VALUES (1,'Black'),(4,'#f8daaf'),(5,'#92c874'),(6,'#00bfff'),(7,'#e6e6e6'),(8,'#ff0000'),(9,'#9e0000'),(10,'#e100ff'),(11,'#c344fd'),(12,'#aeff00'),(13,'#5900ff'),(14,'#3c2020'),(15,'#009dff'),(16,'#ff0000'),(17,'#00ff40'),(18,'#ffffff'),(24,'#874a22'),(25,'#877d4a'),(26,'#3addfd'),(27,'#7300ff');
/*!40000 ALTER TABLE `color` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `metirial`
--

DROP TABLE IF EXISTS `metirial`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `metirial` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(45) NOT NULL DEFAULT '',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `metirial`
--

LOCK TABLES `metirial` WRITE;
/*!40000 ALTER TABLE `metirial` DISABLE KEYS */;
INSERT INTO `metirial` VALUES (1,'Leather'),(2,'Canvas'),(3,'Rubber'),(4,'Mesh'),(5,'Knit Fabric');
/*!40000 ALTER TABLE `metirial` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `model`
--

DROP TABLE IF EXISTS `model`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `model` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(45) NOT NULL,
  `category_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_model_category1_idx` (`category_id`),
  CONSTRAINT `fk_model_category1` FOREIGN KEY (`category_id`) REFERENCES `category` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `model`
--

LOCK TABLES `model` WRITE;
/*!40000 ALTER TABLE `model` DISABLE KEYS */;
INSERT INTO `model` VALUES (1,'Formal',1),(2,'Casual',1),(3,'Sports Shoes',1),(4,'Sandals',1),(5,'Heels',2),(6,'Flats',2),(7,'Sports Shoes -F',2),(8,'Sandals -F',2),(9,'School Shoes',3);
/*!40000 ALTER TABLE `model` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_item`
--

DROP TABLE IF EXISTS `order_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_item` (
  `id` int NOT NULL AUTO_INCREMENT,
  `order_id` int NOT NULL,
  `product_id` int NOT NULL,
  `qty` int NOT NULL,
  `order_status_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_order_item_order_idx` (`order_status_id`),
  KEY `fk_order_item_product1_idx` (`product_id`),
  KEY `fk_order_item_order1_idx` (`order_id`),
  CONSTRAINT `fk_order_item_order` FOREIGN KEY (`order_status_id`) REFERENCES `order_status` (`id`),
  CONSTRAINT `FK_order_item_orders` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  CONSTRAINT `fk_order_item_product1` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_item`
--

LOCK TABLES `order_item` WRITE;
/*!40000 ALTER TABLE `order_item` DISABLE KEYS */;
INSERT INTO `order_item` VALUES (1,3,4,2,3),(2,4,15,1,4),(3,6,15,1,3),(4,7,6,1,4),(5,8,15,1,3),(6,9,13,1,3),(7,10,17,1,4),(8,11,10,1,4),(9,12,17,1,3),(10,13,6,1,4),(11,15,18,1,5),(12,16,22,1,5),(13,17,22,1,2),(14,18,21,1,2),(15,18,20,1,2),(16,19,24,1,2),(17,19,21,1,2),(18,20,21,1,2),(19,20,20,1,2),(20,21,24,1,2),(21,21,23,1,2),(23,23,24,1,2),(24,24,20,1,2),(26,26,24,1,2),(29,29,8,1,2);
/*!40000 ALTER TABLE `order_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_status`
--

DROP TABLE IF EXISTS `order_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_status` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(10) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_status`
--

LOCK TABLES `order_status` WRITE;
/*!40000 ALTER TABLE `order_status` DISABLE KEYS */;
INSERT INTO `order_status` VALUES (1,'Paid'),(2,'Pending'),(3,'Processing'),(4,'Shipped'),(5,'Delivered');
/*!40000 ALTER TABLE `order_status` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` int NOT NULL AUTO_INCREMENT,
  `date_time` datetime NOT NULL,
  `address_id` int NOT NULL,
  `user_id` int NOT NULL,
  `total` double DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_order_address1_idx` (`address_id`),
  KEY `fk_order_user1_idx` (`user_id`),
  CONSTRAINT `fk_order_address1` FOREIGN KEY (`address_id`) REFERENCES `address` (`id`),
  CONSTRAINT `fk_order_user1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (3,'2024-09-14 20:28:56',17,8,500),(4,'2024-09-14 20:30:23',17,9,200),(5,'2024-09-14 20:30:35',17,8,2200),(6,'2024-09-14 20:37:23',17,9,129),(7,'2024-09-14 22:46:40',17,8,344),(8,'2024-09-14 22:52:24',17,9,223),(9,'2024-09-14 23:13:43',17,8,1000),(10,'2024-09-14 23:20:39',17,9,1200),(11,'2024-09-14 23:55:13',17,9,280),(12,'2024-09-15 00:08:41',17,8,980),(13,'2024-09-15 00:12:53',15,8,760),(14,'2024-09-15 00:12:55',15,8,540),(15,'2024-09-15 13:30:01',17,9,800),(16,'2024-09-15 19:49:38',17,9,300),(17,'2024-09-16 13:41:42',15,8,450),(18,'2024-09-16 13:43:13',15,8,1000),(19,'2024-09-16 13:49:12',15,8,1300),(20,'2024-09-16 13:51:29',15,8,1000),(21,'2024-09-16 13:52:27',15,8,1500),(22,'2024-09-16 13:54:56',15,8,450),(23,'2024-09-16 13:57:17',15,8,750),(24,'2024-09-16 13:58:00',15,8,450),(25,'2024-09-16 14:24:49',15,8,450),(26,'2024-09-16 14:27:55',15,8,750),(27,'2024-09-16 14:36:26',15,8,450),(28,'2024-09-16 14:40:18',15,8,450),(29,'2024-09-16 17:45:25',19,9,330);
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product`
--

DROP TABLE IF EXISTS `product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` text NOT NULL,
  `description` text NOT NULL,
  `price` double NOT NULL,
  `qty` int NOT NULL,
  `model_id` int NOT NULL,
  `size_id` int NOT NULL,
  `user_id` int NOT NULL,
  `date_time` datetime NOT NULL,
  `metirial_id` int DEFAULT NULL,
  `product_status_id` int DEFAULT NULL,
  `color` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_product_model1_idx` (`model_id`),
  KEY `fk_product_user1_idx` (`user_id`),
  KEY `product_status_id` (`product_status_id`),
  KEY `fk_product_storage1_idx` (`size_id`) USING BTREE,
  KEY `condition_id` (`metirial_id`) USING BTREE,
  CONSTRAINT `condition_id` FOREIGN KEY (`metirial_id`) REFERENCES `metirial` (`id`),
  CONSTRAINT `fk_product_model1` FOREIGN KEY (`model_id`) REFERENCES `model` (`id`),
  CONSTRAINT `fk_product_storage1` FOREIGN KEY (`size_id`) REFERENCES `size` (`id`),
  CONSTRAINT `fk_product_user1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`),
  CONSTRAINT `product_status_id` FOREIGN KEY (`product_status_id`) REFERENCES `product_status` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2224 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product`
--

LOCK TABLES `product` WRITE;
/*!40000 ALTER TABLE `product` DISABLE KEYS */;
INSERT INTO `product` VALUES (2,'Handcrafted Tan Leather Chukka Boots','Elegant Midnight Velvet Stiletto Heels\r\nStep into sophistication with our Elegant Midnight Velvet Stiletto Heels, crafted to elevate your evening look. Featuring a luxurious velvet exterior, these heels offer a smooth, soft touch with a deep midnight hue that exudes mystery and charm. The sleek, pointed toe and slender stiletto heel provide a classic silhouette, perfect for formal events, parties, or a night out. A cushioned insole ensures comfort, while the non-slip sole offers confidence with every step. Pair these timeless heels with your favorite gown or cocktail dress for an unforgettable look.\r\n\r\nIdeal for: Elegant dinners, formal events, and special occasions.\r\nHeel height: 4 inches.\r\nMaterial: Velvet, leather insole.',350,5,1,3,8,'2024-09-11 17:14:50',1,2,'#ff00c8'),(3,'Loro Piana Highcopy Mens Shoe Collection','Looking for luxury fashion brands like Loro Piana Explore our curated list of top-tier labels that offer the same opulent quality and style.',400,7,1,6,9,'2024-09-12 01:38:34',1,2,'#ffb83d'),(4,'New Fancy Heels Shoes Collection','Looking for luxury fashion brands like Loro Piana? Explore our curated list of top-tier labels that offer the same opulent quality and style.',600,19,5,3,9,'2024-09-12 01:41:17',1,1,'#f8daaf'),(5,'Knot Decor Point Singback Flats','Looking for luxury fashion brands like Loro Piana? Explore our curated list of top-tier labels that offer the same opulent quality and style.',900,20,5,3,9,'2024-09-12 01:43:01',1,1,'#000000'),(6,'Lisa EcoGreen Heels for Women','Looking for luxury fashion brands like Loro Piana? Explore our curated list of top-tier labels that offer the same opulent quality and style.',450,3,5,6,9,'2024-09-12 01:45:41',1,1,'#92c874'),(7,'Sky Blue new Girls Heel Collection','Looking for luxury fashion brands like Loro Piana? Explore our curated list of top-tier labels that offer the same opulent quality and style.',420,19,5,3,9,'2024-09-12 01:47:12',1,1,'#00bfff'),(8,'Letter Patch Front Chunky Sniakers','Looking for luxury fashion brands like Loro Piana? Explore our curated list of top-tier labels that offer the same opulent quality and style.',230,18,7,4,9,'2024-09-12 01:48:49',1,1,'#e6e6e6'),(10,'Minimalist Grey Suede Chelsea Ankle Boots','Elegant Midnight Velvet Stiletto Heels\r\nStep into sophistication with our Elegant Midnight Velvet Stiletto Heels, crafted to elevate your evening look. Featuring a luxurious velvet exterior, these heels offer a smooth, soft touch with a deep midnight hue that exudes mystery and charm. The sleek, pointed toe and slender stiletto heel provide a classic silhouette, perfect for formal events, parties, or a night out. A cushioned insole ensures comfort, while the non-slip sole offers confidence with every step. Pair these timeless heels with your favorite gown or cocktail dress for an unforgettable look.\r\n\r\nIdeal for: Elegant dinners, formal events, and special occasions.\r\nHeel height: 4 inches.\r\nMaterial: Velvet, leather insole.',130,5,1,3,9,'2024-09-12 03:27:05',1,1,'#ff0000'),(11,'Glossy Nude Patent Pointed-Toe Heels','Elegant Midnight Velvet Stiletto Heels\r\nStep into sophistication with our Elegant Midnight Velvet Stiletto Heels, crafted to elevate your evening look. Featuring a luxurious velvet exterior, these heels offer a smooth, soft touch with a deep midnight hue that exudes mystery and charm. The sleek, pointed toe and slender stiletto heel provide a classic silhouette, perfect for formal events, parties, or a night out. A cushioned insole ensures comfort, while the non-slip sole offers confidence with every step. Pair these timeless heels with your favorite gown or cocktail dress for an unforgettable look.\r\n\r\nIdeal for: Elegant dinners, formal events, and special occasions.\r\nHeel height: 4 inches.\r\nMaterial: Velvet, leather insole.',800,7,1,3,9,'2024-09-12 03:40:01',1,1,'#9e0000'),(13,'Classic Brown Leather Wingtip Brogues','Elegant Midnight Velvet Stiletto Heels\r\nStep into sophistication with our Elegant Midnight Velvet Stiletto Heels, crafted to elevate your evening look. Featuring a luxurious velvet exterior, these heels offer a smooth, soft touch with a deep midnight hue that exudes mystery and charm. The sleek, pointed toe and slender stiletto heel provide a classic silhouette, perfect for formal events, parties, or a night out. A cushioned insole ensures comfort, while the non-slip sole offers confidence with every step. Pair these timeless heels with your favorite gown or cocktail dress for an unforgettable look.\r\n\r\nIdeal for: Elegant dinners, formal events, and special occasions.\r\nHeel height: 4 inches.\r\nMaterial: Velvet, leather insole.',900,2,2,6,9,'2024-09-13 00:40:10',1,1,'#0011ff'),(14,'Bright Rainbow Glow-in-the-Dark Sneakers','Elegant Midnight Velvet Stiletto Heels\r\nStep into sophistication with our Elegant Midnight Velvet Stiletto Heels, crafted to elevate your evening look. Featuring a luxurious velvet exterior, these heels offer a smooth, soft touch with a deep midnight hue that exudes mystery and charm. The sleek, pointed toe and slender stiletto heel provide a classic silhouette, perfect for formal events, parties, or a night out. A cushioned insole ensures comfort, while the non-slip sole offers confidence with every step. Pair these timeless heels with your favorite gown or cocktail dress for an unforgettable look.\r\n\r\nIdeal for: Elegant dinners, formal events, and special occasions.\r\nHeel height: 4 inches.\r\nMaterial: Velvet, leather insole.',600,4,9,3,9,'2024-09-13 00:43:17',1,1,'#00ff4c'),(15,'Sleek Black Italian Dress Oxford Shoes','Elegant Midnight Velvet Stiletto Heels\r\nStep into sophistication with our Elegant Midnight Velvet Stiletto Heels, crafted to elevate your evening look. Featuring a luxurious velvet exterior, these heels offer a smooth, soft touch with a deep midnight hue that exudes mystery and charm. The sleek, pointed toe and slender stiletto heel provide a classic silhouette, perfect for formal events, parties, or a night out. A cushioned insole ensures comfort, while the non-slip sole offers confidence with every step. Pair these timeless heels with your favorite gown or cocktail dress for an unforgettable look.\r\n\r\nIdeal for: Elegant dinners, formal events, and special occasions.\r\nHeel height: 4 inches.\r\nMaterial: Velvet, leather insole.',788,1,1,1,9,'2024-09-13 00:45:44',2,1,'#d4ff00'),(17,'Adventurous Blue Velcro Strap Running Shoes','Elegant Midnight Velvet Stiletto Heels\r\nStep into sophistication with our Elegant Midnight Velvet Stiletto Heels, crafted to elevate your evening look. Featuring a luxurious velvet exterior, these heels offer a smooth, soft touch with a deep midnight hue that exudes mystery and charm. The sleek, pointed toe and slender stiletto heel provide a classic silhouette, perfect for formal events, parties, or a night out. A cushioned insole ensures comfort, while the non-slip sole offers confidence with every step. Pair these timeless heels with your favorite gown or cocktail dress for an unforgettable look.\r\n\r\nIdeal for: Elegant dinners, formal events, and special occasions.\r\nHeel height: 4 inches.\r\nMaterial: Velvet, leather insole.',900,2,9,4,9,'2024-09-14 12:13:24',1,1,'#00fbff'),(18,'Colorful Cartoon Character Playtime Sandals','Elegant Midnight Velvet Stiletto Heels\r\nStep into sophistication with our Elegant Midnight Velvet Stiletto Heels, crafted to elevate your evening look. Featuring a luxurious velvet exterior, these heels offer a smooth, soft touch with a deep midnight hue that exudes mystery and charm. The sleek, pointed toe and slender stiletto heel provide a classic silhouette, perfect for formal events, parties, or a night out. A cushioned insole ensures comfort, while the non-slip sole offers confidence with every step. Pair these timeless heels with your favorite gown or cocktail dress for an unforgettable look.\r\n\r\nIdeal for: Elegant dinners, formal events, and special occasions.\r\nHeel height: 4 inches.\r\nMaterial: Velvet, leather insole.',340,6,9,6,8,'2024-09-15 00:16:42',1,1,'#e100ff'),(19,'Cute Pink Bunny Ears Slip-Ons for Kid','Elegant Midnight Velvet Stiletto Heels\r\nStep into sophistication with our Elegant Midnight Velvet Stiletto Heels, crafted to elevate your evening look. Featuring a luxurious velvet exterior, these heels offer a smooth, soft touch with a deep midnight hue that exudes mystery and charm. The sleek, pointed toe and slender stiletto heel provide a classic silhouette, perfect for formal events, parties, or a night out. A cushioned insole ensures comfort, while the non-slip sole offers confidence with every step. Pair these timeless heels with your favorite gown or cocktail dress for an unforgettable look.\r\n\r\nIdeal for: Elegant dinners, formal events, and special occasions.\r\nHeel height: 4 inches.\r\nMaterial: Velvet, leather insole.',209,3,9,3,9,'2024-09-15 00:20:32',1,2,'#c344fd'),(20,'Rustic Tan Suede Lace-Up Desert Boots','Elegant Midnight Velvet Stiletto Heels\r\nStep into sophistication with our Elegant Midnight Velvet Stiletto Heels, crafted to elevate your evening look. Featuring a luxurious velvet exterior, these heels offer a smooth, soft touch with a deep midnight hue that exudes mystery and charm. The sleek, pointed toe and slender stiletto heel provide a classic silhouette, perfect for formal events, parties, or a night out. A cushioned insole ensures comfort, while the non-slip sole offers confidence with every step. Pair these timeless heels with your favorite gown or cocktail dress for an unforgettable look.\r\n\r\nIdeal for: Elegant dinners, formal events, and special occasions.\r\nHeel height: 4 inches.\r\nMaterial: Velvet, leather insole.',200,8,1,3,9,'2024-09-15 00:32:28',1,1,'#aeff00'),(21,'Fun Yellow Dino-Print Lace-Up Sneakers','Elegant Midnight Velvet Stiletto Heels\r\nStep into sophistication with our Elegant Midnight Velvet Stiletto Heels, crafted to elevate your evening look. Featuring a luxurious velvet exterior, these heels offer a smooth, soft touch with a deep midnight hue that exudes mystery and charm. The sleek, pointed toe and slender stiletto heel provide a classic silhouette, perfect for formal events, parties, or a night out. A cushioned insole ensures comfort, while the non-slip sole offers confidence with every step. Pair these timeless heels with your favorite gown or cocktail dress for an unforgettable look.\r\n\r\nIdeal for: Elegant dinners, formal events, and special occasions.\r\nHeel height: 4 inches.\r\nMaterial: Velvet, leather insole.',300,5,9,3,9,'2024-09-15 12:17:22',1,1,'#5900ff'),(22,'Lightweight Green Jungle-Themed Adventure Boots','Elegant Midnight Velvet Stiletto Heels\r\nStep into sophistication with our Elegant Midnight Velvet Stiletto Heels, crafted to elevate your evening look. Featuring a luxurious velvet exterior, these heels offer a smooth, soft touch with a deep midnight hue that exudes mystery and charm. The sleek, pointed toe and slender stiletto heel provide a classic silhouette, perfect for formal events, parties, or a night out. A cushioned insole ensures comfort, while the non-slip sole offers confidence with every step. Pair these timeless heels with your favorite gown or cocktail dress for an unforgettable look.\r\n\r\nIdeal for: Elegant dinners, formal events, and special occasions.\r\nHeel height: 4 inches.\r\nMaterial: Velvet, leather insole.',200,5,9,4,8,'2024-09-15 12:41:48',1,1,'#3c2020'),(23,'Sophisticated Tan Suede Slingback Heels','Elegant Midnight Velvet Stiletto Heels\r\nStep into sophistication with our Elegant Midnight Velvet Stiletto Heels, crafted to elevate your evening look. Featuring a luxurious velvet exterior, these heels offer a smooth, soft touch with a deep midnight hue that exudes mystery and charm. The sleek, pointed toe and slender stiletto heel provide a classic silhouette, perfect for formal events, parties, or a night out. A cushioned insole ensures comfort, while the non-slip sole offers confidence with every step. Pair these timeless heels with your favorite gown or cocktail dress for an unforgettable look.\r\n\r\nIdeal for: Elegant dinners, formal events, and special occasions.\r\nHeel height: 4 inches.\r\nMaterial: Velvet, leather insole.',500,1,6,3,8,'2024-09-15 12:59:04',1,1,'#009dff'),(24,'Sparkly Purple Unicorn High-Top Sneakers','Elegant Midnight Velvet Stiletto Heels\r\nStep into sophistication with our Elegant Midnight Velvet Stiletto Heels, crafted to elevate your evening look. Featuring a luxurious velvet exterior, these heels offer a smooth, soft touch with a deep midnight hue that exudes mystery and charm. The sleek, pointed toe and slender stiletto heel provide a classic silhouette, perfect for formal events, parties, or a night out. A cushioned insole ensures comfort, while the non-slip sole offers confidence with every step. Pair these timeless heels with your favorite gown or cocktail dress for an unforgettable look.\r\n\r\nIdeal for: Elegant dinners, formal events, and special occasions.\r\nHeel height: 4 inches.\r\nMaterial: Velvet, leather insole.',500,1,9,3,9,'2024-09-15 13:12:39',1,1,'#ff0000'),(26,'Elegant Pure White Luxe Stiletto Heels','Step into sophistication with these elegant pure white stiletto heels. Crafted from high-quality materials, they are designed to elevate your look with a sleek silhouette. Perfect for weddings, formal events, or a glamorous night out, these luxe heels provide the ultimate blend of style and comfort',550,12,5,3,9,'2024-09-16 15:07:57',5,1,'#ffffff'),(27,'Sophisticated Snow White Custom Heel Design','Step into sophistication with these elegant pure white stiletto heels. Crafted from high-quality materials, they are designed to elevate your look with a sleek silhouette. Perfect for weddings, formal events, or a glamorous night out, these luxe heels provide the ultimate blend of style and comfort',200,13,5,3,9,'2024-09-16 15:08:45',5,1,'#ffffff'),(28,'Chic White Satin Custom High Heels','Step into sophistication with these elegant pure white stiletto heels. Crafted from high-quality materials, they are designed to elevate your look with a sleek silhouette. Perfect for weddings, formal events, or a glamorous night out, these luxe heels provide the ultimate blend of style and comfort',300,19,5,3,9,'2024-09-16 15:09:32',1,1,'#ffffff'),(29,'Glamorous Classic White Tailored Heel Style','Step into sophistication with these elegant pure white stiletto heels. Crafted from high-quality materials, they are designed to elevate your look with a sleek silhouette. Perfect for weddings, formal events, or a glamorous night out, these luxe heels provide the ultimate blend of style and comfort',300,17,5,3,9,'2024-09-16 15:10:17',1,1,'#ffffff'),(30,'Refined White Leather Personalized Heels','Step into sophistication with these elegant pure white stiletto heels. Crafted from high-quality materials, they are designed to elevate your look with a sleek silhouette. Perfect for weddings, formal events, or a glamorous night out, these luxe heels provide the ultimate blend of style and comfort',200,19,5,3,9,'2024-09-16 15:11:07',2,1,'#ffffff'),(31,'Stylish Pure White Customized Heel Fashion','Step into sophistication with these elegant pure white stiletto heels. Crafted from high-quality materials, they are designed to elevate your look with a sleek silhouette. Perfect for weddings, formal events, or a glamorous night out, these luxe heels provide the ultimate blend of style and comfort',200,19,5,3,9,'2024-09-16 15:11:52',5,1,'#ffffff'),(32,'Classic Black Leather Tailored Dress Shoes','Step into sophistication with these elegant pure white stiletto heels. Crafted from high-quality materials, they are designed to elevate your look with a sleek silhouette. Perfect for weddings, formal events, or a glamorous night out, these luxe heels provide the ultimate blend of style and comfort',300,1,1,1,9,'2024-09-16 15:21:30',1,1,'#874a22'),(33,'Sophisticated Custom Brown Formal Oxford Shoes','Step into sophistication with these elegant pure white stiletto heels. Crafted from high-quality materials, they are designed to elevate your look with a sleek silhouette. Perfect for weddings, formal events, or a glamorous night out, these luxe heels provide the ultimate blend of style and comfort',200,1,1,1,9,'2024-09-16 15:22:22',1,1,'#877d4a'),(34,'ladies customeized  heel names with 6 words','Step into sophistication with these elegant pure white stiletto heels. Crafted from high-quality materials, they are designed to elevate your look with a sleek silhouette. Perfect for weddings, formal events, or a glamorous night out, these luxe heels provide the ultimate blend of style and comfort',300,10,8,3,9,'2024-09-16 15:35:07',5,1,'#3addfd'),(2223,'new heel','text',300,7,5,3,9,'2024-09-16 17:44:15',5,1,'#7300ff');
/*!40000 ALTER TABLE `product` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_status`
--

DROP TABLE IF EXISTS `product_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_status` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_status`
--

LOCK TABLES `product_status` WRITE;
/*!40000 ALTER TABLE `product_status` DISABLE KEYS */;
INSERT INTO `product_status` VALUES (1,'Active'),(2,'Inactive');
/*!40000 ALTER TABLE `product_status` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `size`
--

DROP TABLE IF EXISTS `size`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `size` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(6) CHARACTER SET utf8mb3 COLLATE utf8_general_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `size`
--

LOCK TABLES `size` WRITE;
/*!40000 ALTER TABLE `size` DISABLE KEYS */;
INSERT INTO `size` VALUES (1,'32 '),(2,'64 '),(3,'23'),(4,'12'),(5,'51'),(6,'45');
/*!40000 ALTER TABLE `size` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(45) NOT NULL,
  `last_name` varchar(45) NOT NULL,
  `email` varchar(45) NOT NULL,
  `password` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8_general_ci NOT NULL,
  `verification` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8_general_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (8,'Saritha','Mandakini','duleeshasavindi1@gmail.com','1234','Verified'),(9,'Kumulitha','Kumudumali','kumudu@gmail.com','12345','Verified'),(10,'Kavishka','Perera','kavishka@gmail.com','1234','Verified');
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-10-06 18:11:17
