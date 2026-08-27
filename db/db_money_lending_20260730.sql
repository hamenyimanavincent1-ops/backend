-- MySQL dump 10.13  Distrib 8.0.46, for Linux (x86_64)
--
-- Host: localhost    Database: db_money_lending
-- ------------------------------------------------------
-- Server version	8.0.46-0ubuntu0.22.04.3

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
-- Table structure for table `customers`
--

DROP TABLE IF EXISTS `customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customers` (
  `customerId` bigint NOT NULL AUTO_INCREMENT,
  `fullName` varchar(50) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `email` varchar(200) NOT NULL,
  `physicalAddress` text,
  `nin` varchar(30) DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `createdBy` bigint DEFAULT NULL,
  `createAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `status` enum('Active','Pending','Suspended','Delete') DEFAULT 'Active',
  `updatedBy` bigint DEFAULT NULL,
  `updatedAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`customerId`),
  UNIQUE KEY `phone` (`phone`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customers`
--

LOCK TABLES `customers` WRITE;
/*!40000 ALTER TABLE `customers` DISABLE KEYS */;
/*!40000 ALTER TABLE `customers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `firm`
--

DROP TABLE IF EXISTS `firm`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `firm` (
  `firmId` bigint NOT NULL AUTO_INCREMENT,
  `firmName` varchar(100) NOT NULL,
  `contactName` varchar(50) NOT NULL,
  `phone` varchar(12) DEFAULT NULL,
  `email` varchar(200) NOT NULL,
  `status` enum('Pending','Active','Suspended','Delete') DEFAULT 'Pending',
  `createdAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updateAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`firmId`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `firm`
--
INSERT INTO firm (
    firmId,
    firmName,
    contactName,
    phone,
    email,
    status,
    createdAt,
    updateAt
) VALUES
(1, 'Elabman Ltd', 'Noah Nambale', '0787836784', 'namnoah@gmail.com', 'Pending', '2026-07-24 09:30:10', '2026-07-29 10:31:03'),
(2, 'John Doe', 'businessrw', '0787836785', 'johndoe@gmail.com', 'Active', '2026-07-24 09:30:10', '2026-07-29 10:31:03'),
(3, 'Jane Smith', 'businessrw2', '0787836786', 'janesmith@gmail.com', 'Pending', '2026-07-24 09:30:10', '2026-07-29 10:31:03');
LOCK TABLES `firm` WRITE;
/*!40000 ALTER TABLE `firm` DISABLE KEYS */;
INSERT INTO `firm` VALUES (1,'Elabman Ltd','Noah Nambale','0787836784','namnoah@gmail.com','Pending','2026-07-24 09:30:10','2026-07-29 10:31:03');
/*!40000 ALTER TABLE `firm` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `firmCustomers`
--

DROP TABLE IF EXISTS `firmCustomers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `firmCustomers` (
  `fcId` bigint NOT NULL AUTO_INCREMENT,
  `firmId` bigint NOT NULL,
  `customerId` bigint DEFAULT NULL,
  `createdAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `status` enum('Active','Suspended','Deleted') DEFAULT 'Active',
  PRIMARY KEY (`fcId`),
  UNIQUE KEY `customerId` (`customerId`,`firmId`),
  KEY `firmId` (`firmId`),
  CONSTRAINT `firmCustomers_ibfk_1` FOREIGN KEY (`firmId`) REFERENCES `firm` (`firmId`),
  CONSTRAINT `firmCustomers_ibfk_2` FOREIGN KEY (`customerId`) REFERENCES `customers` (`customerId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `firmCustomers`
--

LOCK TABLES `firmCustomers` WRITE;
/*!40000 ALTER TABLE `firmCustomers` DISABLE KEYS */;
/*!40000 ALTER TABLE `firmCustomers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `loanApplications`
--

DROP TABLE IF EXISTS `loanApplications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `loanApplications` (
  `laId` bigint NOT NULL AUTO_INCREMENT,
  `customerId` bigint NOT NULL,
  `firmId` bigint NOT NULL,
  `amount` double NOT NULL,
  `applicationDate` date DEFAULT NULL,
  `createdAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `status` enum('Pending','Approved','Rejected','Deleted') DEFAULT 'Pending',
  PRIMARY KEY (`laId`),
  KEY `customerId` (`customerId`),
  KEY `firmId` (`firmId`),
  CONSTRAINT `loanApplications_ibfk_1` FOREIGN KEY (`customerId`) REFERENCES `customers` (`customerId`),
  CONSTRAINT `loanApplications_ibfk_2` FOREIGN KEY (`firmId`) REFERENCES `firm` (`firmId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `loanApplications`
--

LOCK TABLES `loanApplications` WRITE;
/*!40000 ALTER TABLE `loanApplications` DISABLE KEYS */;
/*!40000 ALTER TABLE `loanApplications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `loanApprovals`
--

DROP TABLE IF EXISTS `loanApprovals`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `loanApprovals` (
  `lapprovalId` bigint NOT NULL AUTO_INCREMENT,
  `laId` bigint NOT NULL,
  `status` enum('Approved','Rejected') DEFAULT 'Approved',
  `approvedBy` bigint DEFAULT NULL,
  `createdAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`lapprovalId`),
  KEY `laId` (`laId`),
  KEY `approvedBy` (`approvedBy`),
  CONSTRAINT `loanApprovals_ibfk_1` FOREIGN KEY (`laId`) REFERENCES `loanApplications` (`laId`),
  CONSTRAINT `loanApprovals_ibfk_2` FOREIGN KEY (`approvedBy`) REFERENCES `users` (`userId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `loanApprovals`
--

LOCK TABLES `loanApprovals` WRITE;
/*!40000 ALTER TABLE `loanApprovals` DISABLE KEYS */;
/*!40000 ALTER TABLE `loanApprovals` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `loanDisbursement`
--

DROP TABLE IF EXISTS `loanDisbursement`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `loanDisbursement` (
  `ldId` bigint NOT NULL AUTO_INCREMENT,
  `laId` bigint NOT NULL,
  `amount` double NOT NULL,
  `disbursementDate` date DEFAULT NULL,
  `disbursedBy` bigint DEFAULT NULL,
  `createdAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ldId`),
  KEY `laId` (`laId`),
  KEY `disbursedBy` (`disbursedBy`),
  CONSTRAINT `loanDisbursement_ibfk_1` FOREIGN KEY (`laId`) REFERENCES `loanApplications` (`laId`),
  CONSTRAINT `loanDisbursement_ibfk_2` FOREIGN KEY (`disbursedBy`) REFERENCES `users` (`userId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `loanDisbursement`
--

LOCK TABLES `loanDisbursement` WRITE;
/*!40000 ALTER TABLE `loanDisbursement` DISABLE KEYS */;
/*!40000 ALTER TABLE `loanDisbursement` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `loanRepayments`
--

DROP TABLE IF EXISTS `loanRepayments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `loanRepayments` (
  `lrId` bigint NOT NULL AUTO_INCREMENT,
  `ldId` bigint NOT NULL,
  `principalAmount` double DEFAULT NULL,
  `interestAmount` double DEFAULT NULL,
  `receivedBy` bigint DEFAULT NULL,
  `datePaid` date DEFAULT NULL,
  `createdAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`lrId`),
  KEY `ldId` (`ldId`),
  KEY `receivedBy` (`receivedBy`),
  CONSTRAINT `loanRepayments_ibfk_1` FOREIGN KEY (`ldId`) REFERENCES `loanDisbursement` (`ldId`),
  CONSTRAINT `loanRepayments_ibfk_2` FOREIGN KEY (`receivedBy`) REFERENCES `users` (`userId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `loanRepayments`
--

LOCK TABLES `loanRepayments` WRITE;
/*!40000 ALTER TABLE `loanRepayments` DISABLE KEYS */;
/*!40000 ALTER TABLE `loanRepayments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `passwords`
--

DROP TABLE IF EXISTS `passwords`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `passwords` (
  `passwordId` bigint NOT NULL AUTO_INCREMENT,
  `password` text,
  `userId` bigint DEFAULT NULL,
  `createdAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`passwordId`),
  KEY `userId` (`userId`),
  CONSTRAINT `passwords_ibfk_1` FOREIGN KEY (`userId`) REFERENCES `users` (`userId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `passwords`
--

LOCK TABLES `passwords` WRITE;
/*!40000 ALTER TABLE `passwords` DISABLE KEYS */;
/*!40000 ALTER TABLE `passwords` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `roleId` int NOT NULL AUTO_INCREMENT,
  `roleName` varchar(30) NOT NULL,
  `createdAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`roleId`),
  UNIQUE KEY `roleName` (`roleName`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'System Administrator','2026-07-24 09:19:02'),(2,'Manager','2026-07-24 09:19:02'),(3,'Accountant','2026-07-24 09:19:02');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `userId` bigint NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `email` varchar(200) NOT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `physicalAddress` varchar(100) DEFAULT NULL,
  `status` enum('Active','Pending','Suspended','Deleted') DEFAULT 'Pending',
  `createdAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `firmId` bigint NOT NULL,
  `roleId` int NOT NULL,
  PRIMARY KEY (`userId`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `username` (`username`),
  KEY `firmId` (`firmId`),
  KEY `roleId` (`roleId`),
  CONSTRAINT `users_ibfk_1` FOREIGN KEY (`firmId`) REFERENCES `firm` (`firmId`),
  CONSTRAINT `users_ibfk_2` FOREIGN KEY (`roleId`) REFERENCES `roles` (`roleId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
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

-- Dump completed on 2026-07-30 10:23:37
