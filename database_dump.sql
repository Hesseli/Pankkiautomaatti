CREATE DATABASE  IF NOT EXISTS `bankaccount_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `bankaccount_db`;
-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: bankaccount_db
-- ------------------------------------------------------
-- Server version	8.2.0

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
-- Table structure for table `account`
--

DROP TABLE IF EXISTS `account`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `account` (
  `idaccount` int NOT NULL AUTO_INCREMENT,
  `idclient` int NOT NULL,
  `cardnumber` varchar(45) NOT NULL,
  `balance` decimal(10,2) NOT NULL,
  `creditlimit` decimal(10,2) DEFAULT NULL,
  `creditbalance` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`idaccount`,`idclient`,`cardnumber`),
  KEY `client_account_idx` (`idclient`),
  CONSTRAINT `client_account` FOREIGN KEY (`idclient`) REFERENCES `client` (`idclient`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `account`
--

LOCK TABLES `account` WRITE;
/*!40000 ALTER TABLE `account` DISABLE KEYS */;
INSERT INTO `account` VALUES (6,5,'06000DE54E',274.21,0.00,NULL),(8,6,'',1261.00,0.00,NULL),(9,7,'06000623A6',2416.03,0.00,NULL),(10,5,'',0.00,500.00,NULL),(11,8,'123456',0.00,2000.00,NULL),(12,8,'123456',670.00,0.00,NULL),(13,9,'06000626A5',0.00,2000.00,-36.00),(14,9,'06000626A5',1516.00,0.00,NULL);
/*!40000 ALTER TABLE `account` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `card`
--

DROP TABLE IF EXISTS `card`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `card` (
  `cardnumber` varchar(45) NOT NULL,
  `idaccount` int NOT NULL,
  `idclient` int NOT NULL,
  `pin` varchar(255) NOT NULL,
  `is_locked` tinyint DEFAULT '0',
  `login_attempts` int DEFAULT '0',
  PRIMARY KEY (`cardnumber`),
  UNIQUE KEY `cardnumber_UNIQUE` (`cardnumber`),
  KEY `card_client_idx` (`idclient`),
  KEY `card_account_idx` (`idaccount`),
  CONSTRAINT `card_account` FOREIGN KEY (`idaccount`) REFERENCES `account` (`idaccount`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `card_client` FOREIGN KEY (`idclient`) REFERENCES `client` (`idclient`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `card`
--

LOCK TABLES `card` WRITE;
/*!40000 ALTER TABLE `card` DISABLE KEYS */;
INSERT INTO `card` VALUES ('06000623A6',9,7,'$2b$10$KlxQwiMGejodJmivBqtsIOCIFSBeqzDqy3Lxom4VbHyLH5DQ3ixie',0,0),('06000626A5',13,9,'$2b$10$lkmwaTU1cXFjgADFYwHc8OWoKSU/AAD06iKNbyAIPA0wF3cPuvP..',1,3),('06000DE54E',6,5,'$2b$10$/Ps7QCpqr9QAr5qdyNpnmedSYpYDGE71aBAT4BjsqdwQd71XYeNHq',0,0),('123456',8,6,'$2b$10$reacf229MxAHGjK6ulcylesimrs0m.99CeoPujsmMLdFAHTo.bH7S',0,0);
/*!40000 ALTER TABLE `card` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `lock_card` BEFORE UPDATE ON `card` FOR EACH ROW BEGIN
IF NEW.login_attempts >= 3 THEN
   SET NEW.is_locked = 1;
END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `client`
--

DROP TABLE IF EXISTS `client`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `client` (
  `idclient` int NOT NULL AUTO_INCREMENT,
  `fname` varchar(45) NOT NULL,
  `lname` varchar(45) NOT NULL,
  `address` varchar(45) NOT NULL,
  `phone` varchar(45) NOT NULL,
  PRIMARY KEY (`idclient`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `client`
--

LOCK TABLES `client` WRITE;
/*!40000 ALTER TABLE `client` DISABLE KEYS */;
INSERT INTO `client` VALUES (5,'Aatami','Oravainen','Kivikuja 17','0451234'),(6,'Kuisma','Kortiton','Sillanalus 7','0454321'),(7,'Markku','Maanantai','Puupöllintie 28','044987456'),(8,'Paula','Porvari','Westend 42','04491347'),(9,'Reiska','Poppanen','Olminhaara 12','0458329');
/*!40000 ALTER TABLE `client` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transactions`
--

DROP TABLE IF EXISTS `transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transactions` (
  `idtransactions` int NOT NULL AUTO_INCREMENT,
  `idaccount` int NOT NULL,
  `occurdate` timestamp NOT NULL,
  `transaction_type` varchar(45) DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`idtransactions`),
  KEY `transaction_account_idx` (`idaccount`),
  CONSTRAINT `transaction_account` FOREIGN KEY (`idaccount`) REFERENCES `account` (`idaccount`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=168 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transactions`
--

LOCK TABLES `transactions` WRITE;
/*!40000 ALTER TABLE `transactions` DISABLE KEYS */;
INSERT INTO `transactions` VALUES (5,6,'2025-04-04 07:10:47','deposit',1400.70),(6,6,'2025-04-04 07:11:01','withdrawal',125.20),(7,6,'2025-04-04 07:11:16','withdrawal',400.00),(8,6,'2025-04-04 08:55:27','deposit',15.80),(9,6,'2025-04-04 08:57:37','deposit',20.90),(10,6,'2025-04-04 09:01:48','withdrawal',500.00),(11,8,'2025-04-04 09:17:47','deposit',140.70),(12,6,'2025-04-04 10:57:32','deposit',24.35),(13,6,'2025-04-04 10:58:38','withdrawal',49.99),(14,6,'2025-04-04 11:14:56','deposit',205.00),(15,9,'2025-04-07 07:19:44','deposit',205.00),(16,6,'2025-04-07 11:37:55','withdrawal',20.00),(17,6,'2025-04-07 11:59:05','withdrawal',20.00),(18,6,'2025-04-07 12:51:14','withdrawal',20.00),(19,6,'2025-04-07 12:54:20','withdrawal',40.00),(20,6,'2025-04-07 12:54:46','withdrawal',100.00),(21,6,'2025-04-07 12:55:01','withdrawal',60.00),(22,6,'2025-04-08 05:27:26','withdrawal',100.00),(23,8,'2025-04-08 05:29:41','withdrawal',13.70),(24,6,'2025-04-08 06:32:22','withdrawal',40.00),(25,8,'2025-04-08 06:35:25','deposit',170.70),(26,6,'2025-04-08 07:09:50','deposit',20.00),(27,6,'2025-04-08 07:15:44','withdrawal',60.00),(28,6,'2025-04-08 09:29:02','withdrawal',9.00),(29,6,'2025-04-08 09:34:05','withdrawal',523.00),(30,6,'2025-04-08 09:37:57','withdrawal',78.00),(31,6,'2025-04-08 09:41:30','withdrawal',26.00),(32,6,'2025-04-08 09:45:06','withdrawal',150.00),(33,6,'2025-04-08 09:45:20','deposit',100.00),(34,6,'2025-04-08 09:53:58','withdrawal',20.00),(35,6,'2025-04-08 09:56:23','withdrawal',40.00),(36,6,'2025-04-08 09:59:07','withdrawal',200.00),(37,6,'2025-04-08 10:00:54','withdrawal',40.00),(38,6,'2025-04-08 10:05:27','withdrawal',100.00),(39,6,'2025-04-08 10:05:55','withdrawal',45.00),(40,6,'2025-04-08 10:08:04','withdrawal',20.00),(41,6,'2025-04-08 10:08:13','withdrawal',56.00),(42,6,'2025-04-08 10:10:08','withdrawal',40.00),(43,6,'2025-04-08 10:10:14','withdrawal',69.00),(44,6,'2025-04-08 10:10:41','withdrawal',55.00),(45,6,'2025-04-08 11:08:24','withdrawal',40.00),(46,6,'2025-04-09 07:29:53','deposit',20.00),(47,6,'2025-04-09 07:30:29','deposit',60.00),(48,6,'2025-04-09 07:30:34','deposit',58.00),(49,6,'2025-04-09 07:34:25','deposit',69.00),(50,6,'2025-04-09 07:34:34','deposit',20.00),(51,6,'2025-04-09 07:36:01','deposit',20.00),(52,6,'2025-04-09 07:36:06','deposit',65.00),(53,6,'2025-04-09 07:37:49','withdrawal',325.00),(54,6,'2025-04-09 07:37:57','deposit',48.00),(55,6,'2025-04-09 08:15:44','withdrawal',85.00),(56,6,'2025-04-09 08:15:54','deposit',43.00),(57,6,'2025-04-10 10:16:50','withdrawal',100.00),(58,6,'2025-04-10 10:16:57','deposit',65.00),(59,6,'2025-04-10 10:35:15','withdrawal',120.56),(60,6,'2025-04-10 10:35:50','withdrawal',120.56),(61,8,'2025-04-10 10:35:50','deposit',120.56),(62,6,'2025-04-10 10:45:32','withdrawal',12.95),(63,8,'2025-04-10 10:45:32','deposit',12.95),(64,8,'2025-04-10 10:46:15','withdrawal',12.95),(65,9,'2025-04-10 10:46:15','deposit',12.95),(66,6,'2025-04-10 16:56:21','withdrawal',20.00),(67,6,'2025-04-10 16:56:43','deposit',100.00),(68,9,'2025-04-10 17:00:54','withdrawal',1764.72),(69,6,'2025-04-10 17:00:54','deposit',1764.72),(70,6,'2025-04-11 07:52:38','deposit',58.00),(71,6,'2025-04-11 07:52:44','withdrawal',20.00),(72,6,'2025-04-11 08:05:31','withdrawal',25.00),(73,9,'2025-04-11 08:05:31','deposit',25.00),(74,6,'2025-04-11 14:37:31','withdrawal',100.00),(75,6,'2025-04-14 06:49:31','withdrawal',58.00),(76,8,'2025-04-14 06:49:31','deposit',58.00),(77,13,'2025-04-14 07:28:47','credit withdrawal',500.00),(78,13,'2025-04-14 07:29:18','credit withdrawal',2000.00),(79,13,'2025-04-14 07:33:14','credit payment',500.00),(80,13,'2025-04-14 07:33:29','credit payment',1000.00),(81,13,'2025-04-14 07:40:24','credit payment',10000.00),(82,13,'2025-04-14 08:53:42','credit withdrawal',500.00),(83,13,'2025-04-14 08:54:08','credit withdrawal',200.00),(84,13,'2025-04-14 08:54:19','credit withdrawal',1000.00),(85,13,'2025-04-14 09:17:59','credit payment',100.00),(86,13,'2025-04-14 09:18:40','credit payment',100.00),(87,13,'2025-04-14 09:21:06','credit withdrawal',100.00),(88,13,'2025-04-14 09:21:14','credit withdrawal',100.00),(89,13,'2025-04-14 09:23:29','credit payment',1300.00),(90,13,'2025-04-14 09:24:45','credit withdrawal',1200.00),(91,13,'2025-04-14 09:25:01','credit payment',985.30),(92,13,'2025-04-14 09:31:55','withdrawal',56.00),(93,13,'2025-04-14 09:32:51','credit withdrawal',56.00),(94,13,'2025-04-14 09:33:13','credit withdrawal',560.00),(95,13,'2025-04-14 09:34:58','credit payment',780.56),(96,13,'2025-04-14 09:35:16','credit payment',450.00),(97,13,'2025-04-14 09:36:11','credit withdrawal',560.00),(98,13,'2025-04-14 09:36:21','credit withdrawal',560.00),(99,13,'2025-04-14 09:50:50','deposit',450.00),(100,13,'2025-04-14 09:50:57','withdrawal',24.00),(101,6,'2025-04-17 07:14:42','withdrawal',725.00),(102,6,'2025-04-17 07:21:50','withdrawal',84.00),(103,6,'2025-04-17 15:11:38','withdrawal',100.00),(104,13,'2025-04-17 15:15:07','credit withdrawal',46.00),(105,13,'2025-04-17 15:15:14','credit withdrawal',40.00),(106,13,'2025-04-17 15:17:33','credit withdrawal',60.00),(107,13,'2025-04-17 15:17:36','credit withdrawal',20.00),(108,13,'2025-04-17 15:17:39','credit withdrawal',20.00),(109,13,'2025-04-17 15:17:43','credit withdrawal',100.00),(110,13,'2025-04-17 15:59:29','credit withdrawal',21.00),(111,13,'2025-04-17 17:22:24','credit withdrawal',1650.00),(112,13,'2025-04-17 17:24:29','credit withdrawal',43.00),(113,13,'2025-04-17 18:34:44','credit withdrawal',20.00),(114,13,'2025-04-17 18:46:38','credit withdrawal',60.00),(115,13,'2025-04-17 18:48:27','credit withdrawal',40.00),(116,13,'2025-04-17 18:50:58','credit withdrawal',20.00),(117,13,'2025-04-17 19:04:29','credit withdrawal',60.00),(118,13,'2025-04-17 19:11:14','credit withdrawal',40.00),(119,13,'2025-04-17 19:12:42','credit withdrawal',100.00),(120,13,'2025-04-17 19:13:15','credit withdrawal',1500.00),(121,13,'2025-04-17 19:13:53','credit withdrawal',160.00),(122,13,'2025-04-17 19:33:13','credit withdrawal',100.00),(123,13,'2025-04-22 06:26:20','credit payment',2100.00),(124,13,'2025-04-22 06:26:35','credit withdrawal',100.00),(125,13,'2025-04-22 06:27:14','credit withdrawal',20.00),(126,13,'2025-04-22 06:31:14','credit withdrawal',100.00),(127,13,'2025-04-22 06:33:35','credit withdrawal',60.00),(128,13,'2025-04-22 06:34:44','credit withdrawal',100.00),(129,6,'2025-04-22 06:39:22','withdrawal',100.00),(130,6,'2025-04-22 06:39:55','deposit',100.00),(131,6,'2025-04-22 06:40:11','deposit',555.00),(132,6,'2025-04-22 06:40:45','withdrawal',56.00),(133,6,'2025-04-22 06:40:45','deposit',56.00),(134,6,'2025-04-22 06:41:10','withdrawal',562.00),(135,8,'2025-04-22 06:41:10','deposit',562.00),(136,13,'2025-04-22 07:02:18','credit withdrawal',20.00),(137,13,'2025-04-22 07:02:18','credit withdrawal',20.00),(138,13,'2025-04-22 07:02:32','credit withdrawal',5000.00),(139,13,'2025-04-22 07:07:31','credit withdrawal',100.00),(140,13,'2025-04-22 07:07:31','credit withdrawal',100.00),(141,13,'2025-04-22 07:07:48','credit withdrawal',5000000.00),(142,13,'2025-04-22 07:14:51','credit withdrawal',100.00),(143,13,'2025-04-22 07:14:57','credit withdrawal',55555.00),(144,13,'2025-04-22 07:18:22','credit withdrawal',88888.00),(145,13,'2025-04-22 07:21:45','credit withdrawal',100.00),(146,13,'2025-04-22 07:22:23','credit withdrawal',70000.00),(147,13,'2025-04-22 07:26:34','credit withdrawal',100.00),(148,13,'2025-04-22 07:27:15','credit withdrawal',40.00),(149,13,'2025-04-22 07:52:10','credit withdrawal',100.00),(150,13,'2025-04-24 06:42:23','credit withdrawal',100.00),(151,13,'2025-04-24 06:42:29','credit payment',100.00),(152,6,'2025-04-24 06:45:43','withdrawal',100.00),(153,6,'2025-04-24 06:46:16','withdrawal',500.00),(154,8,'2025-04-24 06:46:16','deposit',500.00),(155,6,'2025-04-24 07:12:16','withdrawal',60.00),(156,6,'2025-04-24 07:12:19','deposit',40.00),(157,6,'2025-04-24 07:12:25','withdrawal',6.00),(158,8,'2025-04-24 07:12:25','deposit',6.00),(159,13,'2025-04-24 07:14:50','credit withdrawal',20.00),(160,13,'2025-04-24 07:14:55','credit payment',5.00),(161,14,'2025-04-24 07:20:06','withdrawal',100.00),(162,14,'2025-04-24 07:20:44','withdrawal',84.00),(163,6,'2025-04-24 07:20:44','deposit',84.00),(164,13,'2025-04-24 07:22:13','credit withdrawal',100.00),(165,13,'2025-04-24 07:22:20','credit payment',44.00),(166,13,'2025-04-24 07:29:16','credit payment',55.00),(167,13,'2025-04-24 07:29:20','credit withdrawal',20.00);
/*!40000 ALTER TABLE `transactions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'bankaccount_db'
--
/*!50003 DROP PROCEDURE IF EXISTS `credit_payment` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `credit_payment`(IN account_id INT, IN amount DECIMAL(10,2))
BEGIN
 DECLARE current_balance DECIMAL(10,2);
  START TRANSACTION;
  SELECT creditbalance
  INTO current_balance
  FROM account 
  WHERE idaccount = account_id
  FOR UPDATE;
  
  IF (current_balance + amount) <=0 THEN
  UPDATE account
  SET creditbalance = creditbalance + amount
  WHERE idaccount=account_id;
      COMMIT;
      INSERT INTO transactions(idaccount, occurdate, transaction_type,amount) VALUES(account_id,NOW(),'credit payment',amount );
    ELSE
      ROLLBACK;
  END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `credit_withdraw` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `credit_withdraw`(IN account_id INT, IN amount DECIMAL(10,2))
BEGIN
DECLARE test1 INT DEFAULT 0;
  DECLARE current_balance DECIMAL(10,2);
  DECLARE current_limit DECIMAL(10,2);
  START TRANSACTION;

  SELECT creditbalance, creditlimit 
  INTO current_balance, current_limit
  FROM account 
  WHERE idaccount = account_id;
  
    UPDATE account
    SET creditbalance = creditbalance - amount 
    WHERE idaccount = account_id AND amount <= (current_balance + current_limit);
     SET test1=ROW_COUNT();
		IF (test1 > 0) THEN
			COMMIT;
			INSERT INTO transactions(idaccount, occurdate, transaction_type,amount) VALUES(account_id,NOW(),'credit withdrawal',amount );
  ELSE
    ROLLBACK;
  END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `define_accounts` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `define_accounts`(IN card_number varchar(45))
BEGIN
SELECT idaccount as 'credit_account' from account WHERE creditlimit > 0 and cardnumber = card_number;
SELECT idaccount as 'debit_account' from account WHERE creditlimit = 0 and cardnumber = card_number;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `define_credit` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `define_credit`(IN card_number varchar(45))
BEGIN
SELECT idaccount from account WHERE creditlimit > 0 and cardnumber = card_number;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `define_debit` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `define_debit`(IN card_number varchar(45))
BEGIN
SELECT idaccount from account WHERE creditlimit = 0 and cardnumber = card_number;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `deposit` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `deposit`(IN account_id INT, IN amount decimal(10,2))
BEGIN
  DECLARE test1 INT DEFAULT 0;
  START TRANSACTION;
  UPDATE account SET balance=balance+amount WHERE idaccount=account_id;
  SET test1=ROW_COUNT();
    IF (test1 > 0) THEN
      COMMIT;
      INSERT INTO transactions(idaccount, occurdate, transaction_type,amount) VALUES(account_id,NOW(),'deposit',amount );
    ELSE
      ROLLBACK;
  END IF;
  END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `transfer` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `transfer`(IN first_id INT, IN second_id INT, IN amount decimal(10,2))
BEGIN
  DECLARE test1,test2 INT DEFAULT 0;
  START TRANSACTION;
  UPDATE account SET balance=balance-amount WHERE idaccount=first_id AND balance >= amount;
  SET test1=ROW_COUNT();
  UPDATE account SET balance=balance+amount WHERE idaccount=second_id;
  SET test2=ROW_COUNT();
    IF (test1 > 0 AND test2 >0) THEN   
      COMMIT;    
      INSERT INTO transactions(idaccount,occurdate,transaction_type,amount) VALUES(first_id,NOW(),'withdrawal',amount);
      INSERT INTO transactions(idaccount,occurdate,transaction_type,amount) VALUES(second_id,NOW(),'deposit',amount);
    ELSE
      ROLLBACK;
  END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `withdraw` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `withdraw`(IN account_id INT, amount decimal(10,2))
BEGIN
  DECLARE test1 INT DEFAULT 0;
  START TRANSACTION;
  UPDATE account SET balance=balance-amount WHERE idaccount=account_id AND balance >= amount;
  SET test1=ROW_COUNT();
    IF (test1 > 0) THEN
      COMMIT;
      INSERT INTO transactions(idaccount, occurdate, transaction_type,amount) VALUES(account_id,NOW(),'withdrawal',amount );
    ELSE
      ROLLBACK;
  END IF;
  END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-04-24 10:34:07
