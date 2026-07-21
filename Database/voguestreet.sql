-- MySQL dump 10.13  Distrib 8.0.40, for Win64 (x86_64)
--
-- Host: localhost    Database: voguestreet
-- ------------------------------------------------------
-- Server version	8.0.40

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
-- Table structure for table `admin`
--

DROP TABLE IF EXISTS `admin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admin` (
  `id` int NOT NULL AUTO_INCREMENT,
  `email` varchar(255) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin`
--

LOCK TABLES `admin` WRITE;
/*!40000 ALTER TABLE `admin` DISABLE KEYS */;
INSERT INTO `admin` VALUES (1,'admin@voguestreet.com','admin123');
/*!40000 ALTER TABLE `admin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart`
--

DROP TABLE IF EXISTS `cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart` (
  `id` int NOT NULL AUTO_INCREMENT,
  `product_id` int DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  `size` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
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
  `icon` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `category`
--

LOCK TABLES `category` WRITE;
/*!40000 ALTER TABLE `category` DISABLE KEYS */;
INSERT INTO `category` VALUES (1,'fa-female','Women','active'),(2,'fa-male','Men','active'),(3,'fa-child','Kids','active'),(4,'fa-shopping-bag','Accessories','active'),(5,'fa-gem','Luxury','active');
/*!40000 ALTER TABLE `category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contact`
--

DROP TABLE IF EXISTS `contact`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contact` (
  `id` int NOT NULL AUTO_INCREMENT,
  `email` varchar(255) DEFAULT NULL,
  `full_name` varchar(255) DEFAULT NULL,
  `message` varchar(255) DEFAULT NULL,
  `subject` varchar(255) DEFAULT NULL,
  `reply` varchar(255) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contact`
--

LOCK TABLES `contact` WRITE;
/*!40000 ALTER TABLE `contact` DISABLE KEYS */;
INSERT INTO `contact` VALUES (3,'sahil45@gmail.com','Sahil Sanjay Dhane','djsdkdsldidu','dsdjdsdk',NULL,'Resolved'),(4,'sahildhane45@gmail.com','Sahil Dhane','order are not arrive since one week','order delayed','            \r\n			dsersesr','Resolved'),(5,'kunaldhane07@gmail.com','Kunal Anil Dhane','SDFIcdgjiosrgjo','order delayed',NULL,'Pending');
/*!40000 ALTER TABLE `contact` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_item`
--

DROP TABLE IF EXISTS `order_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_item` (
  `id` int NOT NULL AUTO_INCREMENT,
  `order_id` int DEFAULT NULL,
  `price` double DEFAULT NULL,
  `product_id` int DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `size` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_item`
--

LOCK TABLES `order_item` WRITE;
/*!40000 ALTER TABLE `order_item` DISABLE KEYS */;
INSERT INTO `order_item` VALUES (1,1,4999,1,2,NULL),(2,2,4999,1,3,NULL),(3,3,4999,1,2,NULL),(4,4,4999,1,4,NULL),(5,5,1299,2,2,NULL),(6,6,2499,7,1,NULL),(7,6,1299,2,1,NULL),(8,7,1299,2,1,NULL),(9,8,1799,10,1,'L'),(10,9,4999,1,1,'S'),(11,10,4999,1,8,'L'),(12,11,4999,1,2,'S'),(13,11,1299,2,1,'S'),(14,12,1299,2,1,'S'),(15,12,1899,5,1,'S'),(16,13,2299,9,2,'S'),(17,14,2499,7,1,'L'),(18,15,1990,6,1,'M'),(19,16,2299,9,1,'M'),(20,17,2499,7,3,'L'),(21,18,1799,10,1,'M'),(22,19,1299,2,3,'M'),(23,20,4999,1,1,'S'),(24,21,1299,2,1,'S'),(25,22,1699,4,1,'S'),(26,23,1899,5,1,'S');
/*!40000 ALTER TABLE `order_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` int NOT NULL AUTO_INCREMENT,
  `address` varchar(500) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `discount` double DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `full_name` varchar(255) DEFAULT NULL,
  `mobile` varchar(255) DEFAULT NULL,
  `order_date` datetime(6) DEFAULT NULL,
  `payment_method` varchar(255) DEFAULT NULL,
  `pincode` varchar(255) DEFAULT NULL,
  `shipping` double DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `subtotal` double DEFAULT NULL,
  `tax` double DEFAULT NULL,
  `total` double DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  `payment_status` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,'At Post Padali Tal Dist Satara',NULL,499.90000000000003,'sahil45@gmail.com','Sahil Sanjay Dhane','7058134510','2026-07-03 11:35:01.690013','RAZORPAY',NULL,0,'Delivered',9998,799.84,10297.94,1,NULL),(2,'At Post Padali Tal Dist Satara','Satara',749.85,'sahil45@gmail.com','Sahil Sanjay Dhane','7058134510','2026-07-03 12:34:16.631763','COD','415519',0,'Delivered',14997,1199.76,15446.91,1,NULL),(3,'At Post Padali Tal Dist Satara','Pune',499.90000000000003,'sahil45@gmail.com','Sahil Sanjay Dhane','7058134510','2026-07-03 12:36:39.661641','RAZORPAY','411046',0,'Delivered',9998,799.84,10297.94,1,NULL),(4,'At Post Padali Tal Dist Satara','Mumbai',999.8000000000001,'sahil45@gmail.com','Sahil Sanjay Dhane','7058134510','2026-07-03 12:40:55.360446','COD','400001',0,'Delivered',19996,1599.68,20595.88,1,NULL),(5,'At Post Padali Tal Dist Satara','Satara',0,'sahil45@gmail.com','Sahil Sanjay Dhane','7058134510','2026-07-04 04:35:24.581231','COD','415519',0,'Delivered',2598,207.84,2805.84,1,NULL),(6,'At Post Padali Tal Dist Satara','Satara',0,'sahil45@gmail.com','Sahil Sanjay Dhane','7058134510','2026-07-04 06:59:35.796757','COD','415519',0,'Delivered',3798,303.84000000000003,4101.84,1,NULL),(7,'At Post Padali Tal Dist Satara','Sataramh',0,'sahil45@gmail.com','Sahil Sanjay Dhane','7058134510','2026-07-04 09:47:07.184875','COD','400001',0,'Delivered',1299,103.92,1402.92,1,NULL),(8,'At Post Padali Tal Dist Satara','jhwehid',0,'sahil45@gmail.com','Sahil Sanjay Dhane','7058134510','2026-07-04 10:03:14.346595','COD','357868589',0,'Delivered',1799,143.92000000000002,1942.92,1,NULL),(9,'At Post Padali Tal Dist Satara','saa',0,'sahil45@gmail.com','Sahil Sanjay Dhane','7058134510','2026-07-04 11:30:36.812744','RAZORPAY','ccad',0,'Delivered',4999,399.92,5398.92,1,NULL),(10,'At Post Padali Tal Dist Satara','fgdgvsfg',1999.6000000000001,'sahil45@gmail.com','Sahil Sanjay Dhane','7058134510','2026-07-04 11:47:52.603328','COD','868689',0,'Delivered',39992,3199.36,41191.76,1,NULL),(11,'At Post Padali Tal Dist Satara','dqede',564.85,'sahil45@gmail.com','Sahil Sanjay Dhane','7058134510','2026-07-04 13:34:34.280138','COD','rfr',0,'Delivered',11297,903.76,11635.91,1,NULL),(12,'At Post Padali Tal Dist Satara','Pune',0,'sahil45@gmail.com','Sahil Sanjay Dhane','7058134510','2026-07-04 13:59:12.503696','RAZORPAY','415519',0,'Delivered',3198,255.84,3453.84,1,NULL),(13,'At Post Padali Tal Dist Satara','Karad',0,'sahil45@gmail.com','Sahil Sanjay Dhane','7058134510','2026-07-05 06:26:11.083723','RAZORPAY','400001',0,'Paid',4598,367.84000000000003,4965.84,1,NULL),(14,'At Post Padali Tal Dist Satara','Satara',0,'sahil45@gmail.com','Sahil Sanjay Dhane','7058134504','2026-07-05 13:03:48.771330','RAZORPAY','415519',0,'Cancelled',2499,199.92000000000002,2698.92,1,NULL),(15,'At Post Padali Tal Dist Satara','Satara',0,'sahil45@gmail.com','Sahil Sanjay Dhane','7058134504','2026-07-06 11:31:52.662076','COD','415519',0,'Delivered',1990,159.20000000000002,2149.2,1,'Paid'),(16,'At Post Padali Tal Dist Satara','Satara',0,'sahil45@gmail.com','Sahil Sanjay Dhane','7058134504','2026-07-06 11:36:57.743273','COD','415519',0,'Delivered',2299,183.92000000000002,2482.92,1,'Paid'),(17,'At Post Padali Tal Dist Satara','Satara',374.85,'sahil45@gmail.com','Sahil Sanjay Dhane','7058134504','2026-07-06 11:42:44.850760','RAZORPAY','415519',0,'Processing',7497,599.76,7721.91,1,'Paid'),(18,'At Post Padali Tal Dist Satara','Satara',0,'sahil45@gmail.com','Sahil Sanjay Dhane','7058134504','2026-07-07 05:47:19.071602','COD','415519',0,'Delivered',1799,143.92000000000002,1942.92,1,NULL),(19,'At Post Padali Tal Dist Satara','Satara',0,'kunal@gmail.com','Kunal Dhane','7058467823','2026-07-07 15:47:49.564348','RAZORPAY','415519',0,'Delivered',3897,311.76,4208.76,2,NULL),(20,'At Post Padali Tal Dist Satara','Satara',0,'kunaldhane07@gmail.com','Kunal Anil Dhane','9067673040','2026-07-12 07:51:30.704625','RAZORPAY','415519',0,'Processing',4999,399.92,5398.92,3,NULL),(21,'At Post Padali Tal Dist Satara','Satara',0,'kunaldhane07@gmail.com','Kunal Anil Dhane','9067673040','2026-07-12 07:54:42.683704','COD','415519',0,'Processing',1299,103.92,1402.92,3,NULL),(22,'At Post Padali Tal Dist Satara','Satara',0,'kunaldhane07@gmail.com','Kunal Anil Dhane','9067673040','2026-07-12 08:01:19.775387','COD','415519',0,'Processing',1699,135.92000000000002,1834.92,3,NULL),(23,'At Post Padali Tal Dist Satara','Satara',0,'kunaldhane07@gmail.com','Kunal Anil Dhane','9067673040','2026-07-12 08:02:47.760679','RAZORPAY','415519',0,'Processing',1899,151.92000000000002,2050.92,3,NULL);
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
  `brand` varchar(255) DEFAULT NULL,
  `category` varchar(255) DEFAULT NULL,
  `description` varchar(2000) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `original_price` double DEFAULT NULL,
  `price` double DEFAULT NULL,
  `sku` varchar(255) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `stock` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product`
--

LOCK TABLES `product` WRITE;
/*!40000 ALTER TABLE `product` DISABLE KEYS */;
INSERT INTO `product` VALUES (1,'Classic','Men','Premium navy blue checked men\'s blazer crafted from high-quality fabric for a modern and sophisticated look. Features a slim fit design, notch lapel, two-button closure, functional pockets, and fine stitching. Suitable for weddings, business meetings, parties, and formal occasions. Comfortable, stylish, and easy to pair with dress shirts and trousers.','https://res.cloudinary.com/anuacfps/image/upload/v1783059483/voguestreet/products/kpxaesp8v4mk3skqvmal.jpg','Premium Navy Blue Checked Blazer',6999,4999,'VS-MEN-BLZ-001','active',25),(2,'Classic','Men','Premium men\'s white textured polo t-shirt made from soft breathable cotton fabric. Features a classic polo collar, half sleeves, and a comfortable regular fit. Perfect for casual outings, office wear, and everyday styling. Lightweight, durable, and easy to maintain.','https://res.cloudinary.com/anuacfps/image/upload/v1783083351/voguestreet/products/hkk1a19omkyyyxa05w1e.jpg','Men\'s White Textured Polo T-Shirt',1799,1299,'VS-MP-1001','active',50),(4,'Walk','Men','Stylish men\'s camouflage jogger pants crafted from premium cotton-blend fabric. Features a comfortable elastic waistband, tapered fit, ribbed ankle cuffs, and multiple side pockets. Ideal for casual wear, travel, gym sessions, and street fashion. Soft, breathable, and durable for everyday comfort.','https://res.cloudinary.com/anuacfps/image/upload/v1783083510/voguestreet/products/u7hevobwrj6sxun11nn5.jpg','Men\'s Camouflage Jogger Pants',2299,1699,'VS-MJ-1002','active',40),(5,'Luxe','Women','Elegant women\'s floral print wide-leg pants crafted from lightweight breathable fabric. Features a vibrant red floral pattern, high-rise waistband, side pockets, and a relaxed fit for all-day comfort. Perfect for casual outings, vacations, brunches, and summer styling. Soft, stylish, and easy to pair with tops and shirts.','https://res.cloudinary.com/anuacfps/image/upload/v1783083615/voguestreet/products/kj8aktoyeyiz8qt4sadc.jpg','Women\'s Floral Print Wide Leg Pants',2599,1899,'VS-WP-1003','active',35),(6,'Tailor','Men','Premium men\'s blue checked full-sleeve formal shirt crafted from soft breathable cotton fabric. Features a classic spread collar, button-down front, chest pocket, and regular fit. Ideal for office wear, business meetings, casual outings, and festive occasions. Lightweight, wrinkle-resistant, and comfortable for all-day wear.','https://res.cloudinary.com/anuacfps/image/upload/v1783083771/voguestreet/products/pcp3hlcblphj8euowe6t.jpg','Men\'s Premium Blue Checked Formal Shirt',2799,1990,'VS-MS-1004','active',30),(7,'Essential','Women','Elegant women\'s mustard yellow cotton striped kurta paired with a soft multicolor striped dupatta. Designed with a V-neck, three-quarter sleeves, and a comfortable straight fit. Crafted from breathable premium cotton, making it perfect for office wear, festive occasions, casual outings, and traditional gatherings. Lightweight, stylish, and comfortable for all-day wear.','https://res.cloudinary.com/anuacfps/image/upload/v1783083879/voguestreet/products/g7tlfnq2kxl2xyvi2boh.jpg','Women\'s Cotton Striped Kurta',3499,2499,'VS-WK-1005','active',20),(8,'Luxe','Women','Elegant women\'s black floral maxi dress featuring a charming all-over floral print, full sleeves, a round neckline, and a matching waist belt for a flattering fit. Crafted from lightweight, breathable fabric for all-day comfort. Perfect for casual outings, brunches, parties, vacations, and evening wear.','https://res.cloudinary.com/anuacfps/image/upload/v1783083979/voguestreet/products/qgenusuksno428v15jvo.jpg','Women\'s Black Floral Belted Maxi Dress',3499,2899,'VS-WD-1006','active',18),(9,'Studio','Men','Premium men\'s oversized black hoodie featuring a bold monochrome graphic print on the back. Made from soft cotton fleece for superior warmth and comfort. Designed with a spacious hood, ribbed cuffs, and a relaxed streetwear fit. Ideal for casual outings, winter wear, travel, and everyday fashion.','https://res.cloudinary.com/anuacfps/image/upload/v1783084132/voguestreet/products/ads82e6mshvw0g3xlefi.jpg','Men\'s Black Graphic Oversized Hoodie',4149,2299,'VS-MH-1007','active',30),(10,'Mini','Kids','Elegant girls\' ivory party dress featuring a textured premium fabric, short sleeves, a classic round neckline, and beautiful decorative bows on the front. Designed for comfort and style, making it perfect for birthdays, weddings, festive celebrations, family gatherings, and special occasions. Soft, lightweight, and skin-friendly fabric ensures all-day comfort for kids.','https://res.cloudinary.com/anuacfps/image/upload/v1783084952/voguestreet/products/ex7os2uaq4pcr2ecuenf.jpg','Girls\' Ivory Bow Party Dress',2499,1799,'VS-KD-1009','active',30),(11,'Mini','Kids','Beautiful girls\' floral cotton dress featuring a charming yellow and blue floral print, puff sleeves, and a comfortable round neckline. Made from soft, breathable cotton fabric that is gentle on kids\' skin. Perfect for summer outings, birthdays, vacations, family gatherings, and everyday casual wear. Lightweight, stylish, and designed for all-day comfort.','https://res.cloudinary.com/anuacfps/image/upload/v1783085447/voguestreet/products/v4avhtrztb3rxwhua3nq.jpg','Girls\' Floral Puff Sleeve Cotton Dress',2299,1599,'VS-KD-1010','active',50);
/*!40000 ALTER TABLE `product` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `register`
--

DROP TABLE IF EXISTS `register`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `register` (
  `id` int NOT NULL AUTO_INCREMENT,
  `email` varchar(255) DEFAULT NULL,
  `full_name` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `mobile` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `register`
--

LOCK TABLES `register` WRITE;
/*!40000 ALTER TABLE `register` DISABLE KEYS */;
INSERT INTO `register` VALUES (1,'sahil45@gmail.com','Sahil Sanjay Dhane','sahil45','At Post Padali Tal Dist Satara','7058134504'),(2,'kunal@gmail.com','Kunal Dhane','kunal12','At Post Padali Tal Dist Satara','7058467823'),(3,'kunaldhane07@gmail.com','Kunal Anil Dhane','1234',NULL,NULL);
/*!40000 ALTER TABLE `register` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wishlist`
--

DROP TABLE IF EXISTS `wishlist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wishlist` (
  `id` int NOT NULL AUTO_INCREMENT,
  `product_id` int DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wishlist`
--

LOCK TABLES `wishlist` WRITE;
/*!40000 ALTER TABLE `wishlist` DISABLE KEYS */;
INSERT INTO `wishlist` VALUES (5,9,1),(6,10,1);
/*!40000 ALTER TABLE `wishlist` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-07-12 13:42:41
