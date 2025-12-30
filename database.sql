-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: gear_rent_pro
-- ------------------------------------------------------
-- Server version	8.0.43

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
-- Table structure for table `branches`
--

DROP TABLE IF EXISTS `branches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `branches` (
  `branch_id` varchar(10) NOT NULL,
  `name` varchar(100) NOT NULL,
  `address` text,
  `contact` varchar(20) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`branch_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `branches`
--

LOCK TABLES `branches` WRITE;
/*!40000 ALTER TABLE `branches` DISABLE KEYS */;
INSERT INTO `branches` VALUES ('COL','Colombo Branch','672 High Level Rd,Colombo','0726549076','2025-12-05 06:05:07'),('GAL','Galle Branch','746 Galle Road,Galle','0718652389','2025-12-05 06:05:07'),('MAT','Matara Branch','489 Main Road,Matara','0773237888','2025-12-27 14:31:36'),('PAN','Panadura Branch','398 Main St,Panadura','0771285643','2025-12-05 06:05:07');
/*!40000 ALTER TABLE `branches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `category_id` varchar(20) NOT NULL,
  `name` varchar(50) NOT NULL,
  `description` text,
  `base_price_factor` decimal(4,2) NOT NULL DEFAULT '1.00',
  `weekend_multiplier` decimal(3,2) NOT NULL DEFAULT '1.00',
  `late_fee_per_day` decimal(10,2) DEFAULT '0.00',
  `is_active` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`category_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES ('AUD','Audio',NULL,0.90,1.10,400.00,1),('CAM','Camera',NULL,1.00,1.20,500.00,1),('DRN','Drone','Description here',2.50,1.20,0.00,1),('LEN','Lens',NULL,0.80,1.15,300.00,1),('LGT','Lighting',NULL,1.20,1.10,800.00,1);
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customers`
--

DROP TABLE IF EXISTS `customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customers` (
  `customer_id` varchar(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  `nic_passport` varchar(20) NOT NULL,
  `contact_no` varchar(15) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `address` text,
  `membership_level` enum('Regular','Silver','Gold') DEFAULT 'Regular',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`customer_id`),
  UNIQUE KEY `nic_passport` (`nic_passport`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customers`
--

LOCK TABLES `customers` WRITE;
/*!40000 ALTER TABLE `customers` DISABLE KEYS */;
INSERT INTO `customers` VALUES ('','','','','','',NULL,'2025-12-27 14:55:15'),('CUST001','John Doe','199012345678','0771111122','john@email.com',NULL,'Gold','2025-12-05 06:48:56'),('CUST002','Jane Smith','198512345679','0772222222','jane@email.com',NULL,'Silver','2025-12-05 06:48:56'),('CUST003','Mike Johnson','199512345680','0773333333','mike@email.com',NULL,'Regular','2025-12-05 06:48:56'),('CUST004','Sara Lee','199012345682','0774444444','sara@email.com',NULL,'Gold','2025-12-05 06:48:56'),('CUST005','David Brown','198812345682','0775555555','david@email.com',NULL,'Silver','2025-12-05 06:48:56'),('CUST006','Emma Wilson','199712345683','0776666666','emma@email.com',NULL,'Regular','2025-12-05 06:48:56'),('CUST007','Tom Clark','199212345684','0777777777','tom@email.com',NULL,'Gold','2025-12-05 06:48:56'),('CUST008','Lisa Green','198912345686','0778888889','lisa@email.com',NULL,'Silver','2025-12-05 06:48:56'),('CUST009','Alex Taylor','200012345686','0779999999','alex@email.com',NULL,'Regular','2025-12-05 06:48:56'),('CUST010','Rachel White','199412345687','0770000000','rachel@email.com',NULL,'Gold','2025-12-05 06:48:56'),('CUST011','Chris Evans','198712345688','0771010101','chris@email.com',NULL,'Silver','2025-12-05 06:48:56'),('CUST012','John Wans','197812345689','0779999944','wans@email.com',NULL,'Silver','2025-12-30 05:28:47');
/*!40000 ALTER TABLE `customers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `equipment`
--

DROP TABLE IF EXISTS `equipment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `equipment` (
  `equipment_id` varchar(20) NOT NULL,
  `category_id` varchar(20) DEFAULT NULL,
  `brand` varchar(50) DEFAULT NULL,
  `model` varchar(100) DEFAULT NULL,
  `purchase_year` year DEFAULT NULL,
  `base_daily_price` decimal(10,2) NOT NULL,
  `security_deposit` decimal(10,2) NOT NULL,
  `current_status` enum('Available','Reserved','Rented','Under Maintenance') DEFAULT 'Available',
  `branch_id` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`equipment_id`),
  KEY `category_id` (`category_id`),
  KEY `idx_equip_status_branch` (`branch_id`,`current_status`),
  CONSTRAINT `equipment_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`),
  CONSTRAINT `equipment_ibfk_2` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`branch_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `equipment`
--

LOCK TABLES `equipment` WRITE;
/*!40000 ALTER TABLE `equipment` DISABLE KEYS */;
INSERT INTO `equipment` VALUES ('AUD001','AUD','Rode','Wireless GO II',2023,2500.00,12000.00,'Available','COL'),('AUD002','AUD','Sennheiser','EW-DX',2024,4000.00,20000.00,'Available','PAN'),('AUD003','AUD','Shuren','SM7B',2022,3200.00,16000.00,'Available','GAL'),('AUD004','AUD','Zoom','H6',2024,2800.00,13000.00,'Available','COL'),('AUD005','AUD','Canon','N/A',2023,0.00,0.00,'Available','COL'),('CAM001','CAM','Canon','EOS R5',2024,5000.00,25000.00,'Available','PAN'),('CAM002','CAM','Sony','A7IV',2022,4500.00,20000.00,'Available','PAN'),('CAM003','CAM','Nikon','Z6 II',2022,4800.00,22000.00,'Available','COL'),('CAM004','CAM','Fujifilm','X-T5',2024,4200.00,19000.00,'Available','GAL'),('CAM005','CAM','Panasonic','GH6',2024,3800.00,17000.00,'Reserved','PAN'),('DRN001','DRN','DJI','Mavic 3',2024,12000.00,80000.00,'Under Maintenance','GAL'),('DRN002','DRN','Autel','EVO Lite',2024,9000.00,60000.00,'Available','COL'),('DRN003','DRN','DJI','Air 3',2025,11000.00,75000.00,'Available','PAN'),('LEN001','LEN','Canon','RF 24-70mm',2023,3000.00,15000.00,'Available','GAL'),('LEN002','LEN','Sigma','85mm Art',2023,3500.00,18000.00,'Available','PAN'),('LEN003','LEN','Tamron','28-75mm',2023,2800.00,14000.00,'Under Maintenance','COL'),('LEN004','LEN','Canon','RF 50mm',2023,2500.00,12000.00,'Available','GAL'),('LGT001','LGT','Godox','SL-60W Kit',2023,2000.00,10000.00,'Available','PAN'),('LGT002','LGT','Aputure','Amaran 200d',2023,1800.00,9000.00,'Available','GAL'),('LGT003','LGT','Nanlite','FS-150',2023,2200.00,11000.00,'Rented','COL'),('LGT004','LGT','Godox','VL150',2024,1900.00,9500.00,'Available','PAN');
/*!40000 ALTER TABLE `equipment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `membership_configs`
--

DROP TABLE IF EXISTS `membership_configs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `membership_configs` (
  `level` enum('Silver','Gold') NOT NULL,
  `discount_percentage` decimal(5,2) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (`level`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `membership_configs`
--

LOCK TABLES `membership_configs` WRITE;
/*!40000 ALTER TABLE `membership_configs` DISABLE KEYS */;
INSERT INTO `membership_configs` VALUES ('Silver',10.00),('Gold',20.00);
/*!40000 ALTER TABLE `membership_configs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rental_details`
--

DROP TABLE IF EXISTS `rental_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rental_details` (
  `rental_id` varchar(50) NOT NULL,
  `equipment_id` varchar(50) NOT NULL,
  `amount` double DEFAULT NULL,
  `qty` int DEFAULT NULL,
  PRIMARY KEY (`rental_id`,`equipment_id`),
  KEY `fk_equipment` (`equipment_id`),
  CONSTRAINT `fk_equipment` FOREIGN KEY (`equipment_id`) REFERENCES `equipment` (`equipment_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rental_details`
--

LOCK TABLES `rental_details` WRITE;
/*!40000 ALTER TABLE `rental_details` DISABLE KEYS */;
INSERT INTO `rental_details` VALUES ('REN001','AUD001',2500,1),('REN002','AUD001',2500,1),('REN003','AUD002',4000,1),('REN004','CAM002',4500,1),('REN005','CAM002',4500,1),('REN006','LEN002',3500,1),('REN007','LGT003',2200,1),('REN008','DRN001',12000,1);
/*!40000 ALTER TABLE `rental_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rentals`
--

DROP TABLE IF EXISTS `rentals`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rentals` (
  `rental_id` varchar(20) NOT NULL,
  `reservation_id` varchar(20) DEFAULT NULL,
  `equipment_id` varchar(20) DEFAULT NULL,
  `customer_id` varchar(20) DEFAULT NULL,
  `branch_id` varchar(10) DEFAULT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `actual_return_date` date DEFAULT NULL,
  `rental_amount` decimal(12,2) NOT NULL,
  `security_deposit` decimal(10,2) NOT NULL,
  `membership_discount` decimal(10,2) DEFAULT '0.00',
  `long_rental_discount` decimal(10,2) DEFAULT '0.00',
  `late_fee` decimal(10,2) DEFAULT '0.00',
  `damage_charge` decimal(10,2) DEFAULT '0.00',
  `damage_description` text,
  `final_payable` decimal(12,2) NOT NULL,
  `payment_status` enum('Paid','Partially Paid','Unpaid') DEFAULT 'Unpaid',
  `rental_status` enum('Active','Returned','Overdue','Cancelled') DEFAULT 'Active',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`rental_id`),
  KEY `reservation_id` (`reservation_id`),
  KEY `equipment_id` (`equipment_id`),
  KEY `branch_id` (`branch_id`),
  KEY `idx_rental_status_date` (`rental_status`,`start_date`,`end_date`),
  KEY `idx_cust_active_deposits` (`customer_id`,`rental_status`),
  CONSTRAINT `rentals_ibfk_1` FOREIGN KEY (`reservation_id`) REFERENCES `reservations` (`reservation_id`),
  CONSTRAINT `rentals_ibfk_2` FOREIGN KEY (`equipment_id`) REFERENCES `equipment` (`equipment_id`),
  CONSTRAINT `rentals_ibfk_3` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`),
  CONSTRAINT `rentals_ibfk_4` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`branch_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rentals`
--

LOCK TABLES `rentals` WRITE;
/*!40000 ALTER TABLE `rentals` DISABLE KEYS */;
INSERT INTO `rentals` VALUES ('REN001',NULL,'CAM002','CUST001','PAN','2025-11-25','2025-11-30',NULL,32000.00,20000.00,0.00,0.00,0.00,0.00,NULL,160000.00,'Paid','Returned','2025-12-05 08:38:52'),('REN002',NULL,'LEN002','CUST004','PAN','2025-12-01','2025-12-10',NULL,28400.00,16000.00,0.00,25560.00,0.00,0.00,NULL,230040.00,'Unpaid','Returned','2025-12-05 08:38:52'),('REN003',NULL,'DRN001','CUST005','GAL','2025-11-28','2025-12-05',NULL,60000.00,80000.00,0.00,0.00,0.00,0.00,NULL,54000.00,'Partially Paid','Active','2025-12-05 08:38:52'),('REN004','RES001','AUD001','CUST006','COL','2025-12-01','2025-12-20',NULL,45000.00,12000.00,0.00,0.00,0.00,0.00,NULL,40500.00,'Paid','Returned','2025-12-05 08:38:52'),('REN005','RES001','AUD003','CUST002','GAL','2025-12-09','2025-12-30',NULL,3200.00,20000.00,5.00,7104.00,0.00,0.00,NULL,60739.20,'Partially Paid','Returned','2025-12-29 04:40:00'),('REN006',NULL,'AUD002','CUST003','MAT','2025-11-26','2025-12-09',NULL,5000.00,20000.00,0.00,0.00,0.00,50000.00,NULL,40000.00,'Partially Paid','Returned','2025-12-30 04:05:49');
/*!40000 ALTER TABLE `rentals` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reservations`
--

DROP TABLE IF EXISTS `reservations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reservations` (
  `reservation_id` varchar(20) NOT NULL,
  `equipment_id` varchar(20) DEFAULT NULL,
  `customer_id` varchar(20) DEFAULT NULL,
  `branch_id` varchar(10) DEFAULT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `status` enum('Active','Cancelled') DEFAULT 'Active',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`reservation_id`),
  KEY `equipment_id` (`equipment_id`),
  KEY `customer_id` (`customer_id`),
  KEY `branch_id` (`branch_id`),
  CONSTRAINT `reservations_ibfk_1` FOREIGN KEY (`equipment_id`) REFERENCES `equipment` (`equipment_id`),
  CONSTRAINT `reservations_ibfk_2` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`),
  CONSTRAINT `reservations_ibfk_3` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`branch_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reservations`
--

LOCK TABLES `reservations` WRITE;
/*!40000 ALTER TABLE `reservations` DISABLE KEYS */;
INSERT INTO `reservations` VALUES ('RES001','AUD001','CUST001','COL','2025-12-05','2025-12-07','Active','2025-12-05 06:49:41'),('RES002','CAM005','CUST002','PAN','2025-12-10','2025-12-15','Active','2025-12-05 06:49:41'),('RES003','LGT003','CUST003','COL','2025-12-08','2025-12-12','Active','2025-12-05 06:49:41'),('RES004','AUD003','CUST004','COL','2025-12-29','2025-12-31','Active','2025-12-29 05:21:49'),('RES005','AUD002','CUST004','COL','2025-12-30','2026-01-01','Active','2025-12-29 08:15:55');
/*!40000 ALTER TABLE `reservations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('Admin','Branch Manager','Staff') NOT NULL,
  `branch_id` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `username` (`username`),
  KEY `branch_id` (`branch_id`),
  CONSTRAINT `users_ibfk_1` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`branch_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'admin','a665a45920422f9d417e4867efdc4fb8a04a1f3fff1fa07e998e86f7f7a27ae3','Admin',NULL),(2,'pan_manager','a665a45920422f9d417e4867efdc4fb8a04a1f3fff1fa07e998e86f7f7a27ae3','Branch Manager','PAN'),(3,'gal_staff','a665a45920422f9d417e4867efdc4fb8a04a1f3fff1fa07e998e86f7f7a27ae3','Staff','GAL');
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

-- Dump completed on 2025-12-30 16:39:34
