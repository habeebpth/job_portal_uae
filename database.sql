-- MySQL dump 10.13  Distrib 8.0.42, for macos15.2 (arm64)
--
-- Host: 127.0.0.1    Database: archi_jobbox
-- ------------------------------------------------------
-- Server version	8.0.42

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
-- Table structure for table `activations`
--

DROP TABLE IF EXISTS `activations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `activations` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `code` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `completed` tinyint(1) NOT NULL DEFAULT '0',
  `completed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `activations_user_id_index` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `activations`
--

LOCK TABLES `activations` WRITE;
/*!40000 ALTER TABLE `activations` DISABLE KEYS */;
INSERT INTO `activations` VALUES (1,1,'yzkxinrmKx2K3G1DuN7cGQXoVqquuCiB',1,'2025-05-04 15:53:39','2025-05-04 15:53:39','2025-05-04 15:53:39');
/*!40000 ALTER TABLE `activations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `admin_notifications`
--

DROP TABLE IF EXISTS `admin_notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admin_notifications` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `action_label` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `action_url` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(400) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `permission` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin_notifications`
--

LOCK TABLES `admin_notifications` WRITE;
/*!40000 ALTER TABLE `admin_notifications` DISABLE KEYS */;
/*!40000 ALTER TABLE `admin_notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ads`
--

DROP TABLE IF EXISTS `ads`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ads` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expired_at` datetime DEFAULT NULL,
  `location` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `key` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `url` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `clicked` bigint NOT NULL DEFAULT '0',
  `order` int DEFAULT '0',
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `open_in_new_tab` tinyint(1) NOT NULL DEFAULT '1',
  `tablet_image` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mobile_image` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ads_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `google_adsense_slot_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `ads_key_unique` (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ads`
--

LOCK TABLES `ads` WRITE;
/*!40000 ALTER TABLE `ads` DISABLE KEYS */;
/*!40000 ALTER TABLE `ads` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ads_translations`
--

DROP TABLE IF EXISTS `ads_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ads_translations` (
  `lang_code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ads_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `url` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`lang_code`,`ads_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ads_translations`
--

LOCK TABLES `ads_translations` WRITE;
/*!40000 ALTER TABLE `ads_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `ads_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `audit_histories`
--

DROP TABLE IF EXISTS `audit_histories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `audit_histories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `user_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT 'Botble\\ACL\\Models\\User',
  `module` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `request` longtext COLLATE utf8mb4_unicode_ci,
  `action` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `actor_id` bigint unsigned NOT NULL,
  `actor_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT 'Botble\\ACL\\Models\\User',
  `reference_id` bigint unsigned NOT NULL,
  `reference_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `audit_histories_user_id_index` (`user_id`),
  KEY `audit_histories_module_index` (`module`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `audit_histories`
--

LOCK TABLES `audit_histories` WRITE;
/*!40000 ALTER TABLE `audit_histories` DISABLE KEYS */;
/*!40000 ALTER TABLE `audit_histories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache` (
  `key` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache`
--

LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_locks` (
  `key` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_locks`
--

LOCK TABLES `cache_locks` WRITE;
/*!40000 ALTER TABLE `cache_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_locks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `parent_id` bigint unsigned NOT NULL DEFAULT '0',
  `description` varchar(400) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `author_id` bigint unsigned DEFAULT NULL,
  `author_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Botble\\ACL\\Models\\User',
  `icon` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `order` int unsigned NOT NULL DEFAULT '0',
  `is_featured` tinyint NOT NULL DEFAULT '0',
  `is_default` tinyint unsigned NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `categories_parent_id_index` (`parent_id`),
  KEY `categories_status_index` (`status`),
  KEY `categories_created_at_index` (`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'Design',0,'Vero assumenda deleniti laboriosam ipsa. Aut architecto officia est cum eos alias. Voluptatem praesentium culpa omnis labore harum saepe.','published',NULL,'Botble\\ACL\\Models\\User',NULL,0,0,1,'2025-05-04 15:53:42','2025-05-04 15:53:42'),(2,'Lifestyle',0,'A voluptatem hic distinctio. Porro sed et voluptates consectetur voluptatem.','published',NULL,'Botble\\ACL\\Models\\User',NULL,0,1,0,'2025-05-04 15:53:42','2025-05-04 15:53:42'),(3,'Travel Tips',2,'Quia molestiae vero illum et ut delectus. Odio quia quas maxime cupiditate optio culpa dolor. Hic alias natus veritatis.','published',NULL,'Botble\\ACL\\Models\\User',NULL,0,0,0,'2025-05-04 15:53:42','2025-05-04 15:53:42'),(4,'Healthy',0,'At laudantium aliquam ut dolorem modi. Illum consequatur perferendis est consequatur nesciunt aut. Natus sint rerum reiciendis excepturi.','published',NULL,'Botble\\ACL\\Models\\User',NULL,0,1,0,'2025-05-04 15:53:42','2025-05-04 15:53:42'),(5,'Travel Tips',4,'Corrupti similique facere repudiandae sint. Itaque et dolores impedit laboriosam quae facilis. Beatae sapiente quae et excepturi sint rerum.','published',NULL,'Botble\\ACL\\Models\\User',NULL,0,0,0,'2025-05-04 15:53:42','2025-05-04 15:53:42'),(6,'Hotel',0,'Maiores provident dolor consequatur quo alias est. Nulla labore nulla quis aliquam officiis quis corrupti. Quidem dignissimos nemo sunt nulla in voluptas. Blanditiis ex sunt impedit totam.','published',NULL,'Botble\\ACL\\Models\\User',NULL,0,1,0,'2025-05-04 15:53:42','2025-05-04 15:53:42'),(7,'Nature',6,'Dolorem laudantium fugit fugiat eum et mollitia. Eaque sunt quaerat voluptatibus magni voluptate accusantium voluptates minima. Distinctio autem earum ex veniam sunt debitis ducimus.','published',NULL,'Botble\\ACL\\Models\\User',NULL,0,0,0,'2025-05-04 15:53:42','2025-05-04 15:53:42');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories_translations`
--

DROP TABLE IF EXISTS `categories_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories_translations` (
  `lang_code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `categories_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(400) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`lang_code`,`categories_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories_translations`
--

LOCK TABLES `categories_translations` WRITE;
/*!40000 ALTER TABLE `categories_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `categories_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cities`
--

DROP TABLE IF EXISTS `cities`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cities` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `state_id` bigint unsigned DEFAULT NULL,
  `country_id` bigint unsigned DEFAULT NULL,
  `record_id` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `order` tinyint NOT NULL DEFAULT '0',
  `image` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_default` tinyint unsigned NOT NULL DEFAULT '0',
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `zip_code` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `cities_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cities`
--

LOCK TABLES `cities` WRITE;
/*!40000 ALTER TABLE `cities` DISABLE KEYS */;
INSERT INTO `cities` VALUES (1,'Paris','paris',1,1,NULL,0,'locations/location1.png',0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45',NULL),(2,'London','london',2,2,NULL,0,'locations/location2.png',0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45',NULL),(3,'New York','new-york',3,3,NULL,0,'locations/location3.png',0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45',NULL),(4,'New York','new-york-1',4,4,NULL,0,'locations/location4.png',0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45',NULL),(5,'Copenhagen','copenhagen',5,5,NULL,0,'locations/location5.png',0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45',NULL),(6,'Berlin','berlin',6,6,NULL,0,'locations/location6.png',0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45',NULL);
/*!40000 ALTER TABLE `cities` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cities_translations`
--

DROP TABLE IF EXISTS `cities_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cities_translations` (
  `lang_code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cities_id` bigint unsigned NOT NULL,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `slug` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`lang_code`,`cities_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cities_translations`
--

LOCK TABLES `cities_translations` WRITE;
/*!40000 ALTER TABLE `cities_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `cities_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contact_custom_field_options`
--

DROP TABLE IF EXISTS `contact_custom_field_options`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contact_custom_field_options` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `custom_field_id` bigint unsigned NOT NULL,
  `label` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `value` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `order` int NOT NULL DEFAULT '999',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contact_custom_field_options`
--

LOCK TABLES `contact_custom_field_options` WRITE;
/*!40000 ALTER TABLE `contact_custom_field_options` DISABLE KEYS */;
/*!40000 ALTER TABLE `contact_custom_field_options` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contact_custom_field_options_translations`
--

DROP TABLE IF EXISTS `contact_custom_field_options_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contact_custom_field_options_translations` (
  `contact_custom_field_options_id` bigint unsigned NOT NULL,
  `lang_code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `label` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `value` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`lang_code`,`contact_custom_field_options_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contact_custom_field_options_translations`
--

LOCK TABLES `contact_custom_field_options_translations` WRITE;
/*!40000 ALTER TABLE `contact_custom_field_options_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `contact_custom_field_options_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contact_custom_fields`
--

DROP TABLE IF EXISTS `contact_custom_fields`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contact_custom_fields` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `required` tinyint(1) NOT NULL DEFAULT '0',
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `placeholder` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `order` int NOT NULL DEFAULT '999',
  `status` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contact_custom_fields`
--

LOCK TABLES `contact_custom_fields` WRITE;
/*!40000 ALTER TABLE `contact_custom_fields` DISABLE KEYS */;
/*!40000 ALTER TABLE `contact_custom_fields` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contact_custom_fields_translations`
--

DROP TABLE IF EXISTS `contact_custom_fields_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contact_custom_fields_translations` (
  `contact_custom_fields_id` bigint unsigned NOT NULL,
  `lang_code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `placeholder` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`lang_code`,`contact_custom_fields_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contact_custom_fields_translations`
--

LOCK TABLES `contact_custom_fields_translations` WRITE;
/*!40000 ALTER TABLE `contact_custom_fields_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `contact_custom_fields_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contact_replies`
--

DROP TABLE IF EXISTS `contact_replies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contact_replies` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `message` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `contact_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contact_replies`
--

LOCK TABLES `contact_replies` WRITE;
/*!40000 ALTER TABLE `contact_replies` DISABLE KEYS */;
/*!40000 ALTER TABLE `contact_replies` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contacts`
--

DROP TABLE IF EXISTS `contacts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contacts` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subject` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `custom_fields` text COLLATE utf8mb4_unicode_ci,
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'unread',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contacts`
--

LOCK TABLES `contacts` WRITE;
/*!40000 ALTER TABLE `contacts` DISABLE KEYS */;
INSERT INTO `contacts` VALUES (1,'Janessa Schroeder III','albina.kuhic@example.com','+13236148562','60063 Bechtelar Village\nMichelside, CT 24643','Quasi voluptate distinctio et ipsa.','Autem adipisci porro in illo sed et nisi. Asperiores id fugit similique qui. Voluptas eos magni ut non eos in. Enim dolorem vel itaque molestias id. Quos vel est nam ducimus repellendus. Quos tempora quo debitis a delectus rerum enim et. Exercitationem nostrum iure molestiae quia. Sequi sequi et sint corrupti explicabo est. Dolor harum ullam et maxime laborum. Voluptas labore praesentium blanditiis et. Sunt ea sunt doloremque aliquam voluptas magni ad.',NULL,'read','2025-05-04 15:53:43','2025-05-04 15:53:43'),(2,'Ms. Carley Lowe I','gislason.aditya@example.net','+15164273039','644 Arch Inlet\nEast Wilhelmtown, WA 31349','Odit perspiciatis veritatis rem sapiente facere.','Minima dicta laudantium omnis a quos. Rerum consequatur beatae similique quaerat et. Deserunt quia nobis incidunt quibusdam id voluptas. Voluptas perspiciatis fugit explicabo laboriosam molestiae et ut. Odit harum a dignissimos voluptatem atque. Minus aut officia vel rerum. Quaerat et in quas. Aliquid ratione autem quod. Fuga et eaque quo aliquam. Consequatur accusamus quia qui quas.',NULL,'read','2025-05-04 15:53:43','2025-05-04 15:53:43'),(3,'Richard Krajcik I','gziemann@example.com','+18507353670','4122 Keaton View Suite 604\nDaphneeshire, SC 36653-5655','Esse error earum nulla deserunt.','Voluptatem quae iste earum voluptates eveniet unde ab repellat. Minima totam est tempore aperiam sint necessitatibus doloremque. Modi non explicabo culpa deserunt. Cupiditate quia aspernatur officiis perspiciatis. Ut doloremque quam omnis adipisci commodi. Ratione nihil veniam officia. Sit enim neque voluptatum blanditiis. In et ratione commodi possimus accusantium quia. Nihil et sit voluptatem et. Tenetur suscipit necessitatibus eius voluptatem vitae commodi ut nihil.',NULL,'read','2025-05-04 15:53:43','2025-05-04 15:53:43'),(4,'Dorcas Zulauf','lonnie.wolf@example.com','+16805696886','9086 Kling Roads Apt. 007\nMarisamouth, OR 30678-2939','Corporis sunt blanditiis ad nihil velit cum ab.','Tempore numquam dolores iste est id nesciunt. Tempora autem ipsa tempora. Quidem temporibus consequuntur dolore voluptatum iure ut. Sint distinctio quos officia expedita temporibus. Eveniet quibusdam in odit unde et itaque nostrum. Eum commodi velit vitae vel incidunt ut. Quis magnam consequatur provident. Officia minus voluptas exercitationem quasi.',NULL,'unread','2025-05-04 15:53:43','2025-05-04 15:53:43'),(5,'Prof. Rosendo Crist V','ohill@example.net','+17635954082','6303 Natalia Isle Suite 586\nPadbergfort, ME 28538-8950','Quam id aliquam cum ut et vitae atque.','Asperiores facilis minus aut voluptatum cupiditate perferendis. At quae voluptas at et quos. Debitis officia exercitationem eum consequatur quasi et. Blanditiis eaque aut laudantium neque maiores. Sit illo occaecati aut ab ut ut omnis eius. Et numquam facere veritatis rerum. Fugiat a quidem tempora quibusdam. Voluptatem dolor ea vero vel. Sapiente voluptas nemo cupiditate numquam et blanditiis rem. Quae esse maiores quam natus sunt alias. Voluptas vero rerum rerum ea omnis minima cum.',NULL,'unread','2025-05-04 15:53:43','2025-05-04 15:53:43'),(6,'Derrick Carroll PhD','tbauch@example.com','+17033935451','70656 Pollich Run\nKristinland, MI 51524-7518','Eius consequatur qui eaque esse debitis.','Est debitis quod animi rem ad. Dolorem labore aut rerum et ipsam praesentium veritatis. Aut itaque numquam beatae et vel et animi. Vel voluptatem vero necessitatibus sunt et. Vero voluptas repudiandae nihil nostrum et quas cumque. Et sed et a soluta et quo aspernatur. Aspernatur quia doloremque accusantium et porro. Amet qui molestias perspiciatis aut aut molestiae a. Vel officiis a libero et reprehenderit dolorum.',NULL,'unread','2025-05-04 15:53:43','2025-05-04 15:53:43'),(7,'Rod Kuphal','samara.konopelski@example.net','+13619596297','66935 Luettgen Mills Suite 671\nNorth Toby, DE 60605-8457','Vel modi omnis delectus itaque harum quos ut.','In corrupti est velit blanditiis maiores necessitatibus unde omnis. Dolorum veritatis ut repellendus labore minima at. Ut ea dolores eligendi qui quis non cum dolore. Atque qui est explicabo veniam qui velit magni. Veniam libero ducimus voluptas sint. Voluptatum illum maiores doloremque illo et et modi. Rem suscipit ut commodi consequatur quo. A sed sequi magni rem. Maiores dolorem labore tenetur iure nemo. Sequi unde amet ut fugit illum asperiores praesentium.',NULL,'read','2025-05-04 15:53:43','2025-05-04 15:53:43'),(8,'Johnpaul Rempel II','shaun.marks@example.org','+18459195862','520 Casper Forge\nSavannabury, HI 98467-1538','Qui nesciunt ut non mollitia voluptatibus minus.','Quia modi excepturi quas sed dolores. Aperiam hic sed quis molestias nostrum ea consequatur officiis. Unde temporibus omnis corporis quia repellat qui. Reiciendis ut illo mollitia dolorem vitae. Enim ea consequatur eum et. Est eos dolorem voluptatibus doloribus veniam officiis nam. Exercitationem sit culpa amet mollitia sed. Rem culpa eaque eligendi impedit laborum aperiam accusamus. Nemo praesentium occaecati consequatur molestias voluptas vel tempore. Dolor omnis aut accusamus hic.',NULL,'unread','2025-05-04 15:53:43','2025-05-04 15:53:43'),(9,'Kristy Williamson I','maggie46@example.org','+16696984628','41878 Amani Fall Apt. 830\nNew Monica, WA 90950-0795','Rerum delectus unde autem aspernatur.','Qui cupiditate a expedita dolore magnam vel qui. Nemo qui enim nostrum blanditiis. Maiores dolor veniam vitae provident voluptatibus enim. Amet pariatur officia impedit rerum. Culpa eius culpa cum ratione officia iste hic quia. Quia nam dolores iste dicta consectetur. Praesentium saepe repellendus repellat. Iste nemo sint rerum dolorem libero quia. Omnis aliquid reiciendis iste aut optio omnis. Labore doloribus sit a est. Et consequatur sequi voluptates consequatur est voluptatem qui.',NULL,'unread','2025-05-04 15:53:43','2025-05-04 15:53:43'),(10,'Giovanna Durgan','nellie27@example.org','+13527836362','896 Reynolds Lane Apt. 943\nSkilesbury, MT 36543','Omnis voluptatibus et voluptatem sunt quos non.','Et impedit ipsa iste excepturi. Est voluptas dolor minus ex ducimus facilis natus nulla. Occaecati officiis repellendus quia ut velit. Qui amet voluptate a doloremque. Autem nesciunt sed ut voluptatem. Natus doloribus dolor occaecati consequatur facere odio. Ut dolorem ut facere voluptatum et perferendis fuga. Exercitationem a aspernatur voluptatibus molestias voluptatem culpa.',NULL,'read','2025-05-04 15:53:43','2025-05-04 15:53:43');
/*!40000 ALTER TABLE `contacts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `countries`
--

DROP TABLE IF EXISTS `countries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `countries` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nationality` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `order` tinyint NOT NULL DEFAULT '0',
  `image` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_default` tinyint unsigned NOT NULL DEFAULT '0',
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `code` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `countries`
--

LOCK TABLES `countries` WRITE;
/*!40000 ALTER TABLE `countries` DISABLE KEYS */;
INSERT INTO `countries` VALUES (1,'France','French',0,NULL,0,'published','2025-05-04 15:53:45',NULL,'FRA'),(2,'England','English',0,NULL,0,'published','2025-05-04 15:53:45',NULL,'UK'),(3,'USA','Americans',0,NULL,0,'published','2025-05-04 15:53:45',NULL,'US'),(4,'Holland','Dutch',0,NULL,0,'published','2025-05-04 15:53:45',NULL,'HL'),(5,'Denmark','Danish',0,NULL,0,'published','2025-05-04 15:53:45',NULL,'DN'),(6,'Germany','Danish',0,NULL,0,'published','2025-05-04 15:53:45',NULL,'DN');
/*!40000 ALTER TABLE `countries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `countries_translations`
--

DROP TABLE IF EXISTS `countries_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `countries_translations` (
  `lang_code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `countries_id` bigint unsigned NOT NULL,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nationality` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`lang_code`,`countries_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `countries_translations`
--

LOCK TABLES `countries_translations` WRITE;
/*!40000 ALTER TABLE `countries_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `countries_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dashboard_widget_settings`
--

DROP TABLE IF EXISTS `dashboard_widget_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dashboard_widget_settings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `settings` text COLLATE utf8mb4_unicode_ci,
  `user_id` bigint unsigned NOT NULL,
  `widget_id` bigint unsigned NOT NULL,
  `order` tinyint unsigned NOT NULL DEFAULT '0',
  `status` tinyint unsigned NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `dashboard_widget_settings_user_id_index` (`user_id`),
  KEY `dashboard_widget_settings_widget_id_index` (`widget_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dashboard_widget_settings`
--

LOCK TABLES `dashboard_widget_settings` WRITE;
/*!40000 ALTER TABLE `dashboard_widget_settings` DISABLE KEYS */;
/*!40000 ALTER TABLE `dashboard_widget_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dashboard_widgets`
--

DROP TABLE IF EXISTS `dashboard_widgets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dashboard_widgets` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dashboard_widgets`
--

LOCK TABLES `dashboard_widgets` WRITE;
/*!40000 ALTER TABLE `dashboard_widgets` DISABLE KEYS */;
/*!40000 ALTER TABLE `dashboard_widgets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `faq_categories`
--

DROP TABLE IF EXISTS `faq_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `faq_categories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `order` tinyint NOT NULL DEFAULT '0',
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `description` varchar(400) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `faq_categories`
--

LOCK TABLES `faq_categories` WRITE;
/*!40000 ALTER TABLE `faq_categories` DISABLE KEYS */;
INSERT INTO `faq_categories` VALUES (1,'General',0,'published','2025-05-04 15:54:13','2025-05-04 15:54:13',NULL),(2,'Buying',1,'published','2025-05-04 15:54:13','2025-05-04 15:54:13',NULL),(3,'Payment',2,'published','2025-05-04 15:54:13','2025-05-04 15:54:13',NULL),(4,'Support',3,'published','2025-05-04 15:54:13','2025-05-04 15:54:13',NULL);
/*!40000 ALTER TABLE `faq_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `faq_categories_translations`
--

DROP TABLE IF EXISTS `faq_categories_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `faq_categories_translations` (
  `lang_code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `faq_categories_id` bigint unsigned NOT NULL,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`lang_code`,`faq_categories_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `faq_categories_translations`
--

LOCK TABLES `faq_categories_translations` WRITE;
/*!40000 ALTER TABLE `faq_categories_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `faq_categories_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `faqs`
--

DROP TABLE IF EXISTS `faqs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `faqs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `question` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `answer` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `category_id` bigint unsigned NOT NULL,
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `faqs`
--

LOCK TABLES `faqs` WRITE;
/*!40000 ALTER TABLE `faqs` DISABLE KEYS */;
INSERT INTO `faqs` VALUES (1,'Where does it come from?','If several languages coalesce, the grammar of the resulting language is more simple and regular than that of the individual languages. The new common language will be more simple and regular than the existing European languages.',1,'published','2025-05-04 15:54:13','2025-05-04 15:54:13'),(2,'How JobBox Work?','To an English person, it will seem like simplified English, as a skeptical Cambridge friend of mine told me what Occidental is. The European languages are members of the same family. Their separate existence is a myth.',1,'published','2025-05-04 15:54:13','2025-05-04 15:54:13'),(3,'What is your shipping policy?','Everyone realizes why a new common language would be desirable: one could refuse to pay expensive translators. To achieve this, it would be necessary to have uniform grammar, pronunciation and more common words.',1,'published','2025-05-04 15:54:13','2025-05-04 15:54:13'),(4,'Where To Place A FAQ Page','Just as the name suggests, a FAQ page is all about simple questions and answers. Gather common questions your customers have asked from your support team and include them in the FAQ, Use categories to organize questions related to specific topics.',1,'published','2025-05-04 15:54:13','2025-05-04 15:54:13'),(5,'Why do we use it?','It will be as simple as Occidental; in fact, it will be Occidental. To an English person, it will seem like simplified English, as a skeptical Cambridge friend of mine told me what Occidental.',1,'published','2025-05-04 15:54:13','2025-05-04 15:54:13'),(6,'Where can I get some?','To an English person, it will seem like simplified English, as a skeptical Cambridge friend of mine told me what Occidental is. The European languages are members of the same family. Their separate existence is a myth.',1,'published','2025-05-04 15:54:13','2025-05-04 15:54:13'),(7,'Where does it come from?','If several languages coalesce, the grammar of the resulting language is more simple and regular than that of the individual languages. The new common language will be more simple and regular than the existing European languages.',2,'published','2025-05-04 15:54:13','2025-05-04 15:54:13'),(8,'How JobBox Work?','To an English person, it will seem like simplified English, as a skeptical Cambridge friend of mine told me what Occidental is. The European languages are members of the same family. Their separate existence is a myth.',2,'published','2025-05-04 15:54:13','2025-05-04 15:54:13'),(9,'What is your shipping policy?','Everyone realizes why a new common language would be desirable: one could refuse to pay expensive translators. To achieve this, it would be necessary to have uniform grammar, pronunciation and more common words.',2,'published','2025-05-04 15:54:13','2025-05-04 15:54:13'),(10,'Where To Place A FAQ Page','Just as the name suggests, a FAQ page is all about simple questions and answers. Gather common questions your customers have asked from your support team and include them in the FAQ, Use categories to organize questions related to specific topics.',2,'published','2025-05-04 15:54:13','2025-05-04 15:54:13'),(11,'Why do we use it?','It will be as simple as Occidental; in fact, it will be Occidental. To an English person, it will seem like simplified English, as a skeptical Cambridge friend of mine told me what Occidental.',2,'published','2025-05-04 15:54:13','2025-05-04 15:54:13'),(12,'Where can I get some?','To an English person, it will seem like simplified English, as a skeptical Cambridge friend of mine told me what Occidental is. The European languages are members of the same family. Their separate existence is a myth.',2,'published','2025-05-04 15:54:13','2025-05-04 15:54:13'),(13,'Where does it come from?','If several languages coalesce, the grammar of the resulting language is more simple and regular than that of the individual languages. The new common language will be more simple and regular than the existing European languages.',3,'published','2025-05-04 15:54:13','2025-05-04 15:54:13'),(14,'How JobBox Work?','To an English person, it will seem like simplified English, as a skeptical Cambridge friend of mine told me what Occidental is. The European languages are members of the same family. Their separate existence is a myth.',3,'published','2025-05-04 15:54:13','2025-05-04 15:54:13'),(15,'What is your shipping policy?','Everyone realizes why a new common language would be desirable: one could refuse to pay expensive translators. To achieve this, it would be necessary to have uniform grammar, pronunciation and more common words.',3,'published','2025-05-04 15:54:13','2025-05-04 15:54:13'),(16,'Where To Place A FAQ Page','Just as the name suggests, a FAQ page is all about simple questions and answers. Gather common questions your customers have asked from your support team and include them in the FAQ, Use categories to organize questions related to specific topics.',3,'published','2025-05-04 15:54:13','2025-05-04 15:54:13'),(17,'Why do we use it?','It will be as simple as Occidental; in fact, it will be Occidental. To an English person, it will seem like simplified English, as a skeptical Cambridge friend of mine told me what Occidental.',3,'published','2025-05-04 15:54:13','2025-05-04 15:54:13'),(18,'Where can I get some?','To an English person, it will seem like simplified English, as a skeptical Cambridge friend of mine told me what Occidental is. The European languages are members of the same family. Their separate existence is a myth.',3,'published','2025-05-04 15:54:13','2025-05-04 15:54:13'),(19,'Where does it come from?','If several languages coalesce, the grammar of the resulting language is more simple and regular than that of the individual languages. The new common language will be more simple and regular than the existing European languages.',4,'published','2025-05-04 15:54:13','2025-05-04 15:54:13'),(20,'How JobBox Work?','To an English person, it will seem like simplified English, as a skeptical Cambridge friend of mine told me what Occidental is. The European languages are members of the same family. Their separate existence is a myth.',4,'published','2025-05-04 15:54:13','2025-05-04 15:54:13'),(21,'What is your shipping policy?','Everyone realizes why a new common language would be desirable: one could refuse to pay expensive translators. To achieve this, it would be necessary to have uniform grammar, pronunciation and more common words.',4,'published','2025-05-04 15:54:13','2025-05-04 15:54:13'),(22,'Where To Place A FAQ Page','Just as the name suggests, a FAQ page is all about simple questions and answers. Gather common questions your customers have asked from your support team and include them in the FAQ, Use categories to organize questions related to specific topics.',4,'published','2025-05-04 15:54:13','2025-05-04 15:54:13'),(23,'Why do we use it?','It will be as simple as Occidental; in fact, it will be Occidental. To an English person, it will seem like simplified English, as a skeptical Cambridge friend of mine told me what Occidental.',4,'published','2025-05-04 15:54:13','2025-05-04 15:54:13'),(24,'Where can I get some?','To an English person, it will seem like simplified English, as a skeptical Cambridge friend of mine told me what Occidental is. The European languages are members of the same family. Their separate existence is a myth.',4,'published','2025-05-04 15:54:13','2025-05-04 15:54:13');
/*!40000 ALTER TABLE `faqs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `faqs_translations`
--

DROP TABLE IF EXISTS `faqs_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `faqs_translations` (
  `lang_code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `faqs_id` bigint unsigned NOT NULL,
  `question` text COLLATE utf8mb4_unicode_ci,
  `answer` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`lang_code`,`faqs_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `faqs_translations`
--

LOCK TABLES `faqs_translations` WRITE;
/*!40000 ALTER TABLE `faqs_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `faqs_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `galleries`
--

DROP TABLE IF EXISTS `galleries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `galleries` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_featured` tinyint unsigned NOT NULL DEFAULT '0',
  `order` tinyint unsigned NOT NULL DEFAULT '0',
  `image` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `galleries_user_id_index` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `galleries`
--

LOCK TABLES `galleries` WRITE;
/*!40000 ALTER TABLE `galleries` DISABLE KEYS */;
INSERT INTO `galleries` VALUES (1,'Perfect','In explicabo sit numquam excepturi. Autem aperiam in repellat explicabo dolor aliquid. Voluptates ipsum illo iste doloribus inventore ullam cum.',1,0,'galleries/1.jpg',1,'published','2025-05-04 15:53:42','2025-05-04 15:53:42'),(2,'New Day','Rerum debitis aut ipsum illo. Non voluptate laborum qui optio.',1,0,'galleries/2.jpg',1,'published','2025-05-04 15:53:42','2025-05-04 15:53:42'),(3,'Happy Day','Eius aut ut adipisci tenetur. Autem soluta nisi fuga cupiditate. Corrupti aut a aliquam qui aut facilis nostrum.',1,0,'galleries/3.jpg',1,'published','2025-05-04 15:53:42','2025-05-04 15:53:42'),(4,'Nature','Debitis voluptatem dolorem necessitatibus nobis ut ipsa dolores. Dignissimos aut ut sed suscipit aut enim.',1,0,'galleries/4.jpg',1,'published','2025-05-04 15:53:42','2025-05-04 15:53:42'),(5,'Morning','Nihil ratione ea earum aut magni. Enim quos qui itaque expedita id. Tempora quod dolorem sit nesciunt aut similique doloremque iure.',1,0,'galleries/5.jpg',1,'published','2025-05-04 15:53:42','2025-05-04 15:53:42'),(6,'Photography','Ad deserunt accusantium dignissimos aliquam. Animi enim illum ratione enim fugit suscipit officia illo. Ducimus debitis qui eveniet ad et sunt saepe.',1,0,'galleries/6.jpg',1,'published','2025-05-04 15:53:42','2025-05-04 15:53:42');
/*!40000 ALTER TABLE `galleries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `galleries_translations`
--

DROP TABLE IF EXISTS `galleries_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `galleries_translations` (
  `lang_code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `galleries_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`lang_code`,`galleries_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `galleries_translations`
--

LOCK TABLES `galleries_translations` WRITE;
/*!40000 ALTER TABLE `galleries_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `galleries_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gallery_meta`
--

DROP TABLE IF EXISTS `gallery_meta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gallery_meta` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `images` text COLLATE utf8mb4_unicode_ci,
  `reference_id` bigint unsigned NOT NULL,
  `reference_type` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `gallery_meta_reference_id_index` (`reference_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gallery_meta`
--

LOCK TABLES `gallery_meta` WRITE;
/*!40000 ALTER TABLE `gallery_meta` DISABLE KEYS */;
INSERT INTO `gallery_meta` VALUES (1,'[{\"img\":\"galleries\\/1.jpg\",\"description\":\"Qui temporibus possimus delectus qui consequatur. Sint ad blanditiis vero voluptas quod impedit repellat. Qui autem fuga sunt esse.\"},{\"img\":\"galleries\\/2.jpg\",\"description\":\"Molestiae reprehenderit error deleniti illo aliquam. Et esse incidunt consequatur. Voluptas nihil cumque consequatur et qui et.\"},{\"img\":\"galleries\\/3.jpg\",\"description\":\"Sed quas dolorum non minus. Dolor neque quia amet fuga dolores aut. Voluptatem ipsa cum consectetur ex et.\"},{\"img\":\"galleries\\/4.jpg\",\"description\":\"Est ut quidem vel eaque quas. Neque voluptatem dolores iure nihil. Itaque corporis magni eaque odit. Non aut dolores voluptatem sed aut perspiciatis.\"},{\"img\":\"galleries\\/5.jpg\",\"description\":\"Veniam et minus doloremque facilis voluptatum est. Ipsam facere officia est sunt ad porro quaerat sint.\"},{\"img\":\"galleries\\/6.jpg\",\"description\":\"Cumque maxime fugiat ea vel expedita. Soluta repudiandae aliquam iure vero maxime est in. Deleniti pariatur libero enim fuga.\"},{\"img\":\"galleries\\/7.jpg\",\"description\":\"Quia enim ad sequi in quam ea saepe. Qui in unde tenetur. Quibusdam beatae ut debitis veritatis est et.\"},{\"img\":\"galleries\\/8.jpg\",\"description\":\"Maiores veritatis voluptatum expedita autem et iste. Ut exercitationem vitae reiciendis autem necessitatibus alias necessitatibus ipsum.\"},{\"img\":\"galleries\\/9.jpg\",\"description\":\"Molestias aliquam non autem odit laboriosam aut. Atque et deserunt aperiam inventore aut labore qui quo. Est ut vel commodi dolores ab aliquam eum.\"}]',1,'Botble\\Gallery\\Models\\Gallery','2025-05-04 15:53:42','2025-05-04 15:53:42'),(2,'[{\"img\":\"galleries\\/1.jpg\",\"description\":\"Qui temporibus possimus delectus qui consequatur. Sint ad blanditiis vero voluptas quod impedit repellat. Qui autem fuga sunt esse.\"},{\"img\":\"galleries\\/2.jpg\",\"description\":\"Molestiae reprehenderit error deleniti illo aliquam. Et esse incidunt consequatur. Voluptas nihil cumque consequatur et qui et.\"},{\"img\":\"galleries\\/3.jpg\",\"description\":\"Sed quas dolorum non minus. Dolor neque quia amet fuga dolores aut. Voluptatem ipsa cum consectetur ex et.\"},{\"img\":\"galleries\\/4.jpg\",\"description\":\"Est ut quidem vel eaque quas. Neque voluptatem dolores iure nihil. Itaque corporis magni eaque odit. Non aut dolores voluptatem sed aut perspiciatis.\"},{\"img\":\"galleries\\/5.jpg\",\"description\":\"Veniam et minus doloremque facilis voluptatum est. Ipsam facere officia est sunt ad porro quaerat sint.\"},{\"img\":\"galleries\\/6.jpg\",\"description\":\"Cumque maxime fugiat ea vel expedita. Soluta repudiandae aliquam iure vero maxime est in. Deleniti pariatur libero enim fuga.\"},{\"img\":\"galleries\\/7.jpg\",\"description\":\"Quia enim ad sequi in quam ea saepe. Qui in unde tenetur. Quibusdam beatae ut debitis veritatis est et.\"},{\"img\":\"galleries\\/8.jpg\",\"description\":\"Maiores veritatis voluptatum expedita autem et iste. Ut exercitationem vitae reiciendis autem necessitatibus alias necessitatibus ipsum.\"},{\"img\":\"galleries\\/9.jpg\",\"description\":\"Molestias aliquam non autem odit laboriosam aut. Atque et deserunt aperiam inventore aut labore qui quo. Est ut vel commodi dolores ab aliquam eum.\"}]',2,'Botble\\Gallery\\Models\\Gallery','2025-05-04 15:53:42','2025-05-04 15:53:42'),(3,'[{\"img\":\"galleries\\/1.jpg\",\"description\":\"Qui temporibus possimus delectus qui consequatur. Sint ad blanditiis vero voluptas quod impedit repellat. Qui autem fuga sunt esse.\"},{\"img\":\"galleries\\/2.jpg\",\"description\":\"Molestiae reprehenderit error deleniti illo aliquam. Et esse incidunt consequatur. Voluptas nihil cumque consequatur et qui et.\"},{\"img\":\"galleries\\/3.jpg\",\"description\":\"Sed quas dolorum non minus. Dolor neque quia amet fuga dolores aut. Voluptatem ipsa cum consectetur ex et.\"},{\"img\":\"galleries\\/4.jpg\",\"description\":\"Est ut quidem vel eaque quas. Neque voluptatem dolores iure nihil. Itaque corporis magni eaque odit. Non aut dolores voluptatem sed aut perspiciatis.\"},{\"img\":\"galleries\\/5.jpg\",\"description\":\"Veniam et minus doloremque facilis voluptatum est. Ipsam facere officia est sunt ad porro quaerat sint.\"},{\"img\":\"galleries\\/6.jpg\",\"description\":\"Cumque maxime fugiat ea vel expedita. Soluta repudiandae aliquam iure vero maxime est in. Deleniti pariatur libero enim fuga.\"},{\"img\":\"galleries\\/7.jpg\",\"description\":\"Quia enim ad sequi in quam ea saepe. Qui in unde tenetur. Quibusdam beatae ut debitis veritatis est et.\"},{\"img\":\"galleries\\/8.jpg\",\"description\":\"Maiores veritatis voluptatum expedita autem et iste. Ut exercitationem vitae reiciendis autem necessitatibus alias necessitatibus ipsum.\"},{\"img\":\"galleries\\/9.jpg\",\"description\":\"Molestias aliquam non autem odit laboriosam aut. Atque et deserunt aperiam inventore aut labore qui quo. Est ut vel commodi dolores ab aliquam eum.\"}]',3,'Botble\\Gallery\\Models\\Gallery','2025-05-04 15:53:42','2025-05-04 15:53:42'),(4,'[{\"img\":\"galleries\\/1.jpg\",\"description\":\"Qui temporibus possimus delectus qui consequatur. Sint ad blanditiis vero voluptas quod impedit repellat. Qui autem fuga sunt esse.\"},{\"img\":\"galleries\\/2.jpg\",\"description\":\"Molestiae reprehenderit error deleniti illo aliquam. Et esse incidunt consequatur. Voluptas nihil cumque consequatur et qui et.\"},{\"img\":\"galleries\\/3.jpg\",\"description\":\"Sed quas dolorum non minus. Dolor neque quia amet fuga dolores aut. Voluptatem ipsa cum consectetur ex et.\"},{\"img\":\"galleries\\/4.jpg\",\"description\":\"Est ut quidem vel eaque quas. Neque voluptatem dolores iure nihil. Itaque corporis magni eaque odit. Non aut dolores voluptatem sed aut perspiciatis.\"},{\"img\":\"galleries\\/5.jpg\",\"description\":\"Veniam et minus doloremque facilis voluptatum est. Ipsam facere officia est sunt ad porro quaerat sint.\"},{\"img\":\"galleries\\/6.jpg\",\"description\":\"Cumque maxime fugiat ea vel expedita. Soluta repudiandae aliquam iure vero maxime est in. Deleniti pariatur libero enim fuga.\"},{\"img\":\"galleries\\/7.jpg\",\"description\":\"Quia enim ad sequi in quam ea saepe. Qui in unde tenetur. Quibusdam beatae ut debitis veritatis est et.\"},{\"img\":\"galleries\\/8.jpg\",\"description\":\"Maiores veritatis voluptatum expedita autem et iste. Ut exercitationem vitae reiciendis autem necessitatibus alias necessitatibus ipsum.\"},{\"img\":\"galleries\\/9.jpg\",\"description\":\"Molestias aliquam non autem odit laboriosam aut. Atque et deserunt aperiam inventore aut labore qui quo. Est ut vel commodi dolores ab aliquam eum.\"}]',4,'Botble\\Gallery\\Models\\Gallery','2025-05-04 15:53:42','2025-05-04 15:53:42'),(5,'[{\"img\":\"galleries\\/1.jpg\",\"description\":\"Qui temporibus possimus delectus qui consequatur. Sint ad blanditiis vero voluptas quod impedit repellat. Qui autem fuga sunt esse.\"},{\"img\":\"galleries\\/2.jpg\",\"description\":\"Molestiae reprehenderit error deleniti illo aliquam. Et esse incidunt consequatur. Voluptas nihil cumque consequatur et qui et.\"},{\"img\":\"galleries\\/3.jpg\",\"description\":\"Sed quas dolorum non minus. Dolor neque quia amet fuga dolores aut. Voluptatem ipsa cum consectetur ex et.\"},{\"img\":\"galleries\\/4.jpg\",\"description\":\"Est ut quidem vel eaque quas. Neque voluptatem dolores iure nihil. Itaque corporis magni eaque odit. Non aut dolores voluptatem sed aut perspiciatis.\"},{\"img\":\"galleries\\/5.jpg\",\"description\":\"Veniam et minus doloremque facilis voluptatum est. Ipsam facere officia est sunt ad porro quaerat sint.\"},{\"img\":\"galleries\\/6.jpg\",\"description\":\"Cumque maxime fugiat ea vel expedita. Soluta repudiandae aliquam iure vero maxime est in. Deleniti pariatur libero enim fuga.\"},{\"img\":\"galleries\\/7.jpg\",\"description\":\"Quia enim ad sequi in quam ea saepe. Qui in unde tenetur. Quibusdam beatae ut debitis veritatis est et.\"},{\"img\":\"galleries\\/8.jpg\",\"description\":\"Maiores veritatis voluptatum expedita autem et iste. Ut exercitationem vitae reiciendis autem necessitatibus alias necessitatibus ipsum.\"},{\"img\":\"galleries\\/9.jpg\",\"description\":\"Molestias aliquam non autem odit laboriosam aut. Atque et deserunt aperiam inventore aut labore qui quo. Est ut vel commodi dolores ab aliquam eum.\"}]',5,'Botble\\Gallery\\Models\\Gallery','2025-05-04 15:53:42','2025-05-04 15:53:42'),(6,'[{\"img\":\"galleries\\/1.jpg\",\"description\":\"Qui temporibus possimus delectus qui consequatur. Sint ad blanditiis vero voluptas quod impedit repellat. Qui autem fuga sunt esse.\"},{\"img\":\"galleries\\/2.jpg\",\"description\":\"Molestiae reprehenderit error deleniti illo aliquam. Et esse incidunt consequatur. Voluptas nihil cumque consequatur et qui et.\"},{\"img\":\"galleries\\/3.jpg\",\"description\":\"Sed quas dolorum non minus. Dolor neque quia amet fuga dolores aut. Voluptatem ipsa cum consectetur ex et.\"},{\"img\":\"galleries\\/4.jpg\",\"description\":\"Est ut quidem vel eaque quas. Neque voluptatem dolores iure nihil. Itaque corporis magni eaque odit. Non aut dolores voluptatem sed aut perspiciatis.\"},{\"img\":\"galleries\\/5.jpg\",\"description\":\"Veniam et minus doloremque facilis voluptatum est. Ipsam facere officia est sunt ad porro quaerat sint.\"},{\"img\":\"galleries\\/6.jpg\",\"description\":\"Cumque maxime fugiat ea vel expedita. Soluta repudiandae aliquam iure vero maxime est in. Deleniti pariatur libero enim fuga.\"},{\"img\":\"galleries\\/7.jpg\",\"description\":\"Quia enim ad sequi in quam ea saepe. Qui in unde tenetur. Quibusdam beatae ut debitis veritatis est et.\"},{\"img\":\"galleries\\/8.jpg\",\"description\":\"Maiores veritatis voluptatum expedita autem et iste. Ut exercitationem vitae reiciendis autem necessitatibus alias necessitatibus ipsum.\"},{\"img\":\"galleries\\/9.jpg\",\"description\":\"Molestias aliquam non autem odit laboriosam aut. Atque et deserunt aperiam inventore aut labore qui quo. Est ut vel commodi dolores ab aliquam eum.\"}]',6,'Botble\\Gallery\\Models\\Gallery','2025-05-04 15:53:42','2025-05-04 15:53:42');
/*!40000 ALTER TABLE `gallery_meta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gallery_meta_translations`
--

DROP TABLE IF EXISTS `gallery_meta_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gallery_meta_translations` (
  `lang_code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `gallery_meta_id` bigint unsigned NOT NULL,
  `images` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`lang_code`,`gallery_meta_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gallery_meta_translations`
--

LOCK TABLES `gallery_meta_translations` WRITE;
/*!40000 ALTER TABLE `gallery_meta_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `gallery_meta_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_account_activity_logs`
--

DROP TABLE IF EXISTS `jb_account_activity_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_account_activity_logs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `action` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `reference_url` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reference_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ip_address` varchar(39) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `account_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `jb_account_activity_logs_account_id_index` (`account_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_account_activity_logs`
--

LOCK TABLES `jb_account_activity_logs` WRITE;
/*!40000 ALTER TABLE `jb_account_activity_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jb_account_activity_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_account_educations`
--

DROP TABLE IF EXISTS `jb_account_educations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_account_educations` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `school` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `account_id` bigint unsigned NOT NULL,
  `specialized` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `started_at` date NOT NULL,
  `ended_at` date DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_account_educations`
--

LOCK TABLES `jb_account_educations` WRITE;
/*!40000 ALTER TABLE `jb_account_educations` DISABLE KEYS */;
INSERT INTO `jb_account_educations` VALUES (1,'Antioch University McGregor',2,'Classical Studies','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:53:49','2025-05-04 15:53:49'),(2,'Associated Mennonite Biblical Seminary',8,'Anthropology','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:53:51','2025-05-04 15:53:51'),(3,'Gateway Technical College',9,'Anthropology','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:53:51','2025-05-04 15:53:51'),(4,'Adams State College',10,'Art History','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:53:51','2025-05-04 15:53:51'),(5,'Gateway Technical College',12,'Economics','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:53:52','2025-05-04 15:53:52'),(6,'Antioch University McGregor',13,'Culture and Technology Studies','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:53:52','2025-05-04 15:53:52'),(7,'Gateway Technical College',16,'Economics','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:53:52','2025-05-04 15:53:52'),(8,'Antioch University McGregor',17,'Culture and Technology Studies','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:53:53','2025-05-04 15:53:53'),(9,'American Institute of Health Technology',26,'Anthropology','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:53:55','2025-05-04 15:53:55'),(10,'The University of the State of Alabama',28,'Classical Studies','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:53:55','2025-05-04 15:53:55'),(11,'Associated Mennonite Biblical Seminary',34,'Anthropology','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:53:57','2025-05-04 15:53:57'),(12,'Associated Mennonite Biblical Seminary',36,'Culture and Technology Studies','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:53:57','2025-05-04 15:53:57'),(13,'Gateway Technical College',39,'Anthropology','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:53:58','2025-05-04 15:53:58'),(14,'The University of the State of Alabama',45,'Anthropology','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:53:59','2025-05-04 15:53:59'),(15,'Associated Mennonite Biblical Seminary',52,'Culture and Technology Studies','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:54:01','2025-05-04 15:54:01'),(16,'The University of the State of Alabama',54,'Culture and Technology Studies','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:54:01','2025-05-04 15:54:01'),(17,'American Institute of Health Technology',56,'Classical Studies','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:54:02','2025-05-04 15:54:02'),(18,'The University of the State of Alabama',57,'Culture and Technology Studies','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:54:02','2025-05-04 15:54:02'),(19,'Antioch University McGregor',60,'Culture and Technology Studies','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:54:03','2025-05-04 15:54:03'),(20,'Adams State College',66,'Anthropology','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:54:04','2025-05-04 15:54:04'),(21,'American Institute of Health Technology',67,'Economics','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:54:04','2025-05-04 15:54:04'),(22,'Adams State College',68,'Culture and Technology Studies','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:54:05','2025-05-04 15:54:05'),(23,'The University of the State of Alabama',69,'Anthropology','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:54:05','2025-05-04 15:54:05'),(24,'The University of the State of Alabama',70,'Classical Studies','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:54:05','2025-05-04 15:54:05'),(25,'Antioch University McGregor',78,'Art History','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:54:07','2025-05-04 15:54:07'),(26,'Antioch University McGregor',79,'Art History','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:54:07','2025-05-04 15:54:07'),(27,'Antioch University McGregor',80,'Classical Studies','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:54:07','2025-05-04 15:54:07'),(28,'Adams State College',81,'Art History','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:54:08','2025-05-04 15:54:08'),(29,'Adams State College',83,'Culture and Technology Studies','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:54:08','2025-05-04 15:54:08'),(30,'Associated Mennonite Biblical Seminary',84,'Culture and Technology Studies','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:54:08','2025-05-04 15:54:08'),(31,'American Institute of Health Technology',92,'Culture and Technology Studies','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:54:10','2025-05-04 15:54:10'),(32,'Antioch University McGregor',94,'Economics','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:54:11','2025-05-04 15:54:11'),(33,'The University of the State of Alabama',97,'Anthropology','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:54:11','2025-05-04 15:54:11'),(34,'Associated Mennonite Biblical Seminary',98,'Culture and Technology Studies','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:54:12','2025-05-04 15:54:12'),(35,'Gateway Technical College',99,'Culture and Technology Studies','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:54:12','2025-05-04 15:54:12'),(36,'Antioch University McGregor',100,'Economics','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:54:12','2025-05-04 15:54:12');
/*!40000 ALTER TABLE `jb_account_educations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_account_experiences`
--

DROP TABLE IF EXISTS `jb_account_experiences`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_account_experiences` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `company` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `account_id` bigint unsigned NOT NULL,
  `position` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `started_at` date NOT NULL,
  `ended_at` date DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_account_experiences`
--

LOCK TABLES `jb_account_experiences` WRITE;
/*!40000 ALTER TABLE `jb_account_experiences` DISABLE KEYS */;
INSERT INTO `jb_account_experiences` VALUES (1,'Party Plex',2,'Marketing Coordinator','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:53:49','2025-05-04 15:53:49'),(2,'Exploration Kids',8,'Web Designer','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:53:51','2025-05-04 15:53:51'),(3,'Darwin Travel',9,'Dog Trainer','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:53:51','2025-05-04 15:53:51'),(4,'Exploration Kids',10,'Project Manager','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:53:51','2025-05-04 15:53:51'),(5,'Exploration Kids',12,'Marketing Coordinator','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:53:52','2025-05-04 15:53:52'),(6,'GameDay Catering',13,'Project Manager','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:53:52','2025-05-04 15:53:52'),(7,'GameDay Catering',16,'Project Manager','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:53:52','2025-05-04 15:53:52'),(8,'GameDay Catering',17,'Project Manager','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:53:53','2025-05-04 15:53:53'),(9,'GameDay Catering',26,'Dog Trainer','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:53:55','2025-05-04 15:53:55'),(10,'Party Plex',28,'Dog Trainer','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:53:55','2025-05-04 15:53:55'),(11,'Darwin Travel',34,'President of Sales','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:53:57','2025-05-04 15:53:57'),(12,'Darwin Travel',36,'Marketing Coordinator','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:53:57','2025-05-04 15:53:57'),(13,'GameDay Catering',39,'Marketing Coordinator','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:53:58','2025-05-04 15:53:58'),(14,'GameDay Catering',45,'Marketing Coordinator','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:53:59','2025-05-04 15:53:59'),(15,'Darwin Travel',52,'Web Designer','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:54:01','2025-05-04 15:54:01'),(16,'Exploration Kids',54,'Web Designer','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:54:01','2025-05-04 15:54:01'),(17,'Spa Paragon',56,'Dog Trainer','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:54:02','2025-05-04 15:54:02'),(18,'GameDay Catering',57,'Project Manager','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:54:02','2025-05-04 15:54:02'),(19,'Party Plex',60,'Marketing Coordinator','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:54:03','2025-05-04 15:54:03'),(20,'Spa Paragon',66,'Web Designer','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:54:04','2025-05-04 15:54:04'),(21,'GameDay Catering',67,'Marketing Coordinator','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:54:04','2025-05-04 15:54:04'),(22,'Darwin Travel',68,'President of Sales','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:54:05','2025-05-04 15:54:05'),(23,'Exploration Kids',69,'Project Manager','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:54:05','2025-05-04 15:54:05'),(24,'Spa Paragon',70,'Project Manager','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:54:05','2025-05-04 15:54:05'),(25,'Darwin Travel',78,'Project Manager','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:54:07','2025-05-04 15:54:07'),(26,'Party Plex',79,'Web Designer','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:54:07','2025-05-04 15:54:07'),(27,'Darwin Travel',80,'Marketing Coordinator','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:54:07','2025-05-04 15:54:07'),(28,'Darwin Travel',81,'President of Sales','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:54:08','2025-05-04 15:54:08'),(29,'Darwin Travel',83,'Project Manager','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:54:08','2025-05-04 15:54:08'),(30,'Spa Paragon',84,'President of Sales','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:54:08','2025-05-04 15:54:08'),(31,'Darwin Travel',92,'Project Manager','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:54:10','2025-05-04 15:54:10'),(32,'Darwin Travel',94,'Project Manager','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:54:11','2025-05-04 15:54:11'),(33,'Darwin Travel',97,'President of Sales','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:54:11','2025-05-04 15:54:11'),(34,'Darwin Travel',98,'President of Sales','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:54:12','2025-05-04 15:54:12'),(35,'GameDay Catering',99,'Web Designer','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:54:12','2025-05-04 15:54:12'),(36,'Darwin Travel',100,'Project Manager','2025-05-04','2025-05-04','There are many variations of passages of available, but the majority alteration in some form.\n                As a highly skilled and successful product development and design specialist with more than 4 Years of\n                My experience','2025-05-04 15:54:12','2025-05-04 15:54:12');
/*!40000 ALTER TABLE `jb_account_experiences` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_account_favorite_skills`
--

DROP TABLE IF EXISTS `jb_account_favorite_skills`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_account_favorite_skills` (
  `skill_id` bigint unsigned NOT NULL,
  `account_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`skill_id`,`account_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_account_favorite_skills`
--

LOCK TABLES `jb_account_favorite_skills` WRITE;
/*!40000 ALTER TABLE `jb_account_favorite_skills` DISABLE KEYS */;
/*!40000 ALTER TABLE `jb_account_favorite_skills` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_account_favorite_tags`
--

DROP TABLE IF EXISTS `jb_account_favorite_tags`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_account_favorite_tags` (
  `tag_id` bigint unsigned NOT NULL,
  `account_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`tag_id`,`account_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_account_favorite_tags`
--

LOCK TABLES `jb_account_favorite_tags` WRITE;
/*!40000 ALTER TABLE `jb_account_favorite_tags` DISABLE KEYS */;
/*!40000 ALTER TABLE `jb_account_favorite_tags` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_account_languages`
--

DROP TABLE IF EXISTS `jb_account_languages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_account_languages` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `account_id` bigint unsigned NOT NULL,
  `language_level_id` bigint unsigned NOT NULL,
  `language` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_native` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_account_languages`
--

LOCK TABLES `jb_account_languages` WRITE;
/*!40000 ALTER TABLE `jb_account_languages` DISABLE KEYS */;
/*!40000 ALTER TABLE `jb_account_languages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_account_packages`
--

DROP TABLE IF EXISTS `jb_account_packages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_account_packages` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `account_id` bigint unsigned NOT NULL,
  `package_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_account_packages`
--

LOCK TABLES `jb_account_packages` WRITE;
/*!40000 ALTER TABLE `jb_account_packages` DISABLE KEYS */;
/*!40000 ALTER TABLE `jb_account_packages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_account_password_resets`
--

DROP TABLE IF EXISTS `jb_account_password_resets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_account_password_resets` (
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  KEY `jb_account_password_resets_email_index` (`email`),
  KEY `jb_account_password_resets_token_index` (`token`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_account_password_resets`
--

LOCK TABLES `jb_account_password_resets` WRITE;
/*!40000 ALTER TABLE `jb_account_password_resets` DISABLE KEYS */;
/*!40000 ALTER TABLE `jb_account_password_resets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_accounts`
--

DROP TABLE IF EXISTS `jb_accounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_accounts` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `unique_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `first_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `gender` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `avatar_id` bigint unsigned DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `phone` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `confirmed_at` datetime DEFAULT NULL,
  `email_verify_token` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'job-seeker',
  `credits` int unsigned DEFAULT NULL,
  `resume` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(250) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bio` mediumtext COLLATE utf8mb4_unicode_ci,
  `is_public_profile` tinyint unsigned NOT NULL DEFAULT '0',
  `hide_cv` tinyint(1) NOT NULL DEFAULT '0',
  `views` bigint unsigned NOT NULL DEFAULT '0',
  `is_featured` tinyint NOT NULL DEFAULT '0',
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `available_for_hiring` tinyint(1) NOT NULL DEFAULT '1',
  `country_id` bigint unsigned DEFAULT '1',
  `state_id` bigint unsigned DEFAULT NULL,
  `city_id` bigint unsigned DEFAULT NULL,
  `cover_letter` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `jb_accounts_email_unique` (`email`),
  UNIQUE KEY `jb_accounts_unique_id_unique` (`unique_id`)
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_accounts`
--

LOCK TABLES `jb_accounts` WRITE;
/*!40000 ALTER TABLE `jb_accounts` DISABLE KEYS */;
INSERT INTO `jb_accounts` VALUES (1,NULL,'Hildegard','Fadel','Software Developer',NULL,'employer@archielite.com','$2y$12$j3XiDsQzQebh746iAnnsuelznrIz3gTIWVYXxc7PR40rCYEqiSURi',186,'1991-09-24','+17042984926','2025-05-04 15:53:49',NULL,'employer',NULL,NULL,'8446 Odessa Brook\nPort Ena, NM 27869','I to do it.\' (And, as you are; secondly, because she was dozing off, and she at once without waiting for turns, quarrelling all the rest, Between yourself and me.\' \'That\'s the reason is--\' here the.',1,0,1659,1,NULL,'2025-05-04 15:53:49','2025-05-04 15:53:49',1,1,NULL,NULL,NULL),(2,NULL,'Kathryn','Heller','Creative Designer',NULL,'job_seeker@archielite.com','$2y$12$Kla7FNr93NUI9jtsl9o2guoVMe3W4AtrOcE78y.au3dPvNqWdL2Hi',185,'1996-02-17','+17409624874','2025-05-04 15:53:49',NULL,'job-seeker',NULL,'resume/01.pdf','8583 Silas Trail Suite 120\nLake Kelley, VA 49153-2271','White Rabbit put on his slate with one finger, as he found it so VERY tired of being such a tiny golden key, and Alice\'s elbow was pressed hard against it, that attempt proved a failure. Alice heard.',1,0,3655,1,NULL,'2025-05-04 15:53:49','2025-05-04 15:53:49',1,1,NULL,NULL,NULL),(3,NULL,'Sarah','Harding','Creative Designer',NULL,'sarah_harding@archielite.com','$2y$12$lT9HCovGVcq57UUzm4dIQ.xY8c.eKD6jCsjUdj2Rfku.ELZ4Z2GAy',184,'2013-09-13','+12243619746','2025-05-04 15:53:49',NULL,'employer',NULL,NULL,'822 Brannon Cape Apt. 026\nSouth Makaylaton, HI 06803','Dormouse crossed the court, without even waiting to put it right; \'not that it seemed quite natural to Alice again. \'No, I didn\'t,\' said Alice: \'allow me to sell you a present of everything I\'ve.',1,0,2884,1,NULL,'2025-05-04 15:53:49','2025-05-04 15:53:49',0,1,NULL,NULL,NULL),(4,NULL,'Steven','Jobs','Creative Designer',NULL,'steven_jobs@archielite.com','$2y$12$mpaqIqwFJPFDeSf0XPspZ.BUpbiqaCDTRverWJ7RmIorShM6joeaK',185,'1979-08-27','+14097057196','2025-05-04 15:53:50',NULL,'employer',NULL,NULL,'4243 Schimmel Light Suite 562\nLangview, AL 88728-6364','Hearts, who only bowed and smiled in reply. \'Please come back again, and Alice guessed who it was, and, as she remembered how small she was quite tired of sitting by her sister kissed her, and said.',1,0,4744,0,NULL,'2025-05-04 15:53:50','2025-05-04 15:53:50',0,1,NULL,NULL,NULL),(5,NULL,'William','Kent','Creative Designer',NULL,'william_kent@archielite.com','$2y$12$R1sX9ZDGpKD.sCl/gjKER.JnIndrR/LBwr/Rx0fcY.aYwKwnZ8876',186,'1979-01-15','+18282413922','2025-05-04 15:53:50',NULL,'employer',NULL,NULL,'177 Jaydon Land Suite 440\nWest Jordan, MN 17279-0791','Alice was only too glad to find her way through the little golden key in the night? Let me see--how IS it to be afraid of it. She went in without knocking, and hurried off at once, and ran off.',1,0,802,0,NULL,'2025-05-04 15:53:50','2025-05-04 15:53:50',1,1,NULL,NULL,NULL),(6,NULL,'Laron','Donnelly','All the time she.',NULL,'udubuque@feeney.org','$2y$12$yvR8MQxkV.mU6qYfc7mHOOjx1CYgqYPyVopF5Yue3vTVdCtrPfCBm',186,'2004-03-12','+18137793636','2025-05-04 15:53:50',NULL,'employer',NULL,NULL,'2149 Douglas River Apt. 687\nEmmanuelleberg, VA 69480','I want to be?\' it asked. \'Oh, I\'m not looking for it, you know.\' \'I don\'t know much,\' said the Cat. \'I said pig,\' replied Alice; \'and I wish you wouldn\'t have come here.\' Alice didn\'t think that.',1,0,1219,0,NULL,'2025-05-04 15:53:50','2025-05-04 15:53:50',1,1,NULL,NULL,NULL),(7,NULL,'Leilani','Schamberger','All the time she.',NULL,'johnathan.huels@wisoky.com','$2y$12$681S.BDSB/YMdNsWo4yv9um53i9VfevBHGgHwbpdjbHjcmGVDI/JK',184,'1987-07-12','+15348168565','2025-05-04 15:53:50',NULL,'employer',NULL,NULL,'34439 Carter Knolls Apt. 946\nNorth Eli, MA 22772-6919','Duchess. An invitation for the hedgehogs; and in another moment, splash! she was exactly three inches high). \'But I\'m not Ada,\' she said, \'for her hair goes in such a noise inside, no one else.',1,0,3762,1,NULL,'2025-05-04 15:53:50','2025-05-04 15:53:50',1,1,NULL,NULL,NULL),(8,NULL,'Wellington','Sporer','She drew her foot.',NULL,'torrance.hessel@yahoo.com','$2y$12$lCID.fq6jdwZAw4N5KjXPe26rqqV8uf2.zfA0FJogmh10MuLlxZQi',186,'1999-01-22','+16035964072','2025-05-04 15:53:51',NULL,'job-seeker',NULL,'resume/01.pdf','9632 Schmidt Knolls\nLake Meredithshire, MO 97747','Gryphon went on. \'Would you like to go near the right word) \'--but I shall think nothing of tumbling down stairs! How brave they\'ll all think me at home! Why, I do it again and again.\' \'You are.',1,0,714,0,NULL,'2025-05-04 15:53:51','2025-05-04 15:53:51',0,1,NULL,NULL,NULL),(9,NULL,'Otilia','Kirlin','Alice angrily. \'It.',NULL,'kovacek.maci@cruickshank.com','$2y$12$o9FSD8ww4SX3XSAnXNfeU.mYLxherzwPGhrTEWzDbfgsQHXjt9H.S',186,'2020-05-02','+14093536486','2025-05-04 15:53:51',NULL,'job-seeker',NULL,'resume/01.pdf','10670 Letha Circle Suite 057\nNew Judah, FL 93008','Alice, (she had grown to her in such a curious dream, dear, certainly: but now run in to your little boy, And beat him when he sneezes: He only does it matter to me whether you\'re nervous or not.\'.',1,0,325,1,NULL,'2025-05-04 15:53:51','2025-05-04 15:53:51',1,1,NULL,NULL,NULL),(10,NULL,'Darrel','Rogahn','PLEASE mind what.',NULL,'kunze.assunta@reilly.org','$2y$12$zbNZjbdUsS98R1IZ7dAucOvAYmxLXiqCFgzKjElsvosiKzztoQooy',185,'1994-07-11','+19514825354','2025-05-04 15:53:51',NULL,'job-seeker',NULL,'resume/01.pdf','9927 Maye Lake Suite 390\nSouth Fletcherton, OH 40714','Mock Turtle: \'crumbs would all wash off in the trial one way up as the other.\' As soon as there seemed to be afraid of them!\' \'And who are THESE?\' said the Dodo, \'the best way you go,\' said the Cat.',1,0,474,0,NULL,'2025-05-04 15:53:51','2025-05-04 15:53:51',1,1,NULL,NULL,NULL),(11,NULL,'Bernhard','Schmidt','And she\'s such a.',NULL,'jamey04@hotmail.com','$2y$12$ddRX6/brujlUR/qHX3NwROVgGDzIkjILtkg0KQMBkQNGYw6H9GAjC',185,'2001-10-04','+19138975541','2025-05-04 15:53:51',NULL,'employer',NULL,NULL,'71109 Kulas Inlet Apt. 479\nDanielview, AK 68488-7690','Dormouse, who was beginning very angrily, but the Dodo managed it.) First it marked out a new kind of sob, \'I\'ve tried every way, and then treading on her lap as if he would deny it too: but the.',1,0,3574,1,NULL,'2025-05-04 15:53:51','2025-05-04 15:53:51',1,1,NULL,NULL,NULL),(12,NULL,'Kyra','Barrows','King: \'leave out.',NULL,'zemmerich@shanahan.info','$2y$12$w5pljVDHAXyL/xNwDyf4oumtsaIPgQ2FK9IxoTUS8Y14mf2H7k1XG',184,'2024-08-04','+13365631617','2025-05-04 15:53:52',NULL,'job-seeker',NULL,'resume/01.pdf','1777 Andreanne Skyway\nJohnsstad, ID 70525','I know who I WAS when I was a dead silence instantly, and Alice looked round, eager to see that she was getting quite crowded with the words did not feel encouraged to ask his neighbour to tell him.',1,0,799,1,NULL,'2025-05-04 15:53:52','2025-05-04 15:53:52',0,1,NULL,NULL,NULL),(13,NULL,'Lucile','Herman','Pat, what\'s that.',NULL,'daisha37@sawayn.com','$2y$12$Tku96J5EurXx7zbfVfweROYwbxdrE8814S36Mml/nBDcnnBL.2fQ2',184,'1972-06-11','+16895653114','2025-05-04 15:53:52',NULL,'job-seeker',NULL,'resume/01.pdf','58529 Darien Junctions\nEast Ciara, FL 71252-5262','Queen, pointing to the other side, the puppy made another rush at Alice for protection. \'You shan\'t be beheaded!\' said Alice, (she had grown to her in an undertone to the Knave of Hearts, he stole.',1,0,2219,1,NULL,'2025-05-04 15:53:52','2025-05-04 15:53:52',0,1,NULL,NULL,NULL),(14,NULL,'Mike','Haag','Alice; \'but when.',NULL,'kurtis63@yahoo.com','$2y$12$eOt71V13D7GEsFaObwxNGO0yfD6EDhqNiudbBQuviPFcPnWK3wf0u',186,'2013-06-06','+16823594100','2025-05-04 15:53:52',NULL,'employer',NULL,NULL,'7150 Meggie Burg\nSouth Elliott, NJ 04237-6033','March.\' As she said this, she looked at her for a minute or two, and the choking of the Shark, But, when the White Rabbit, with a growl, And concluded the banquet--] \'What IS the use of this elegant.',1,0,2803,1,NULL,'2025-05-04 15:53:52','2025-05-04 15:53:52',1,1,NULL,NULL,NULL),(15,NULL,'Remington','Pollich','VERY remarkable in.',NULL,'marks.eli@halvorson.com','$2y$12$qNAG0GyxykXwlyZIYuWBkOzgoiOYaTix9j7EeONQ6RPWW.A.VVquC',185,'1990-04-23','+15017727449','2025-05-04 15:53:52',NULL,'employer',NULL,NULL,'589 Angelina Islands\nJaidentown, CT 65556-7565','Rabbit was still in sight, hurrying down it. There was not much like keeping so close to them, and then added them up, and began to repeat it, when a cry of \'The trial\'s beginning!\' was heard in the.',1,0,4673,1,NULL,'2025-05-04 15:53:52','2025-05-04 15:53:52',1,1,NULL,NULL,NULL),(16,NULL,'Betsy','Beer','Alice angrily. \'It.',NULL,'jay73@gmail.com','$2y$12$1KKwoXgaZbLMkpws6PWEfOU/d38mcsUKtEXE2exI9ln.boVTFNLYm',184,'2022-01-13','+17793183310','2025-05-04 15:53:52',NULL,'job-seeker',NULL,'resume/01.pdf','4473 Rachael Loop\nLake Horacestad, CO 13073-5977','Alice, \'and why it is you hate--C and D,\' she added in an undertone to the other: the Duchess sneezed occasionally; and as for the Dormouse,\' thought Alice; but she could remember them, all these.',1,0,1182,0,NULL,'2025-05-04 15:53:52','2025-05-04 15:53:52',0,1,NULL,NULL,NULL),(17,NULL,'Ralph','Daniel','Paris, and Paris.',NULL,'lorenza37@greenfelder.com','$2y$12$dFadDCJn4umbAXZllDBENOOfZOW483EVdjvX41.rNPnq9WylkVBOK',184,'2018-02-13','+16519245525','2025-05-04 15:53:53',NULL,'job-seeker',NULL,'resume/01.pdf','18731 Rempel Garden\nKeeblerfurt, WY 29768','Rabbit coming to look for her, and she at once set to work very diligently to write this down on one knee. \'I\'m a poor man, your Majesty,\' the Hatter said, turning to Alice, flinging the baby at her.',1,0,1070,1,NULL,'2025-05-04 15:53:53','2025-05-04 15:53:53',1,1,NULL,NULL,NULL),(18,NULL,'Destiny','Davis','March Hare said in.',NULL,'maurice.heller@parisian.org','$2y$12$9l8XPxsH4c4V3eiMF8N8Fuc3HCKJV.CxUI0.v0ANC2KFiWZ1i6nAG',185,'1980-11-14','+16782736256','2025-05-04 15:53:53',NULL,'employer',NULL,NULL,'549 Nader Mountain\nPort Carlo, ME 72863-8748','Dinah, tell me the list of the miserable Mock Turtle. \'Hold your tongue!\' said the Duchess; \'and most of \'em do.\' \'I don\'t much care where--\' said Alice. \'Oh, don\'t bother ME,\' said Alice loudly.',1,0,2998,1,NULL,'2025-05-04 15:53:53','2025-05-04 15:53:53',1,1,NULL,NULL,NULL),(19,NULL,'Sylvester','Witting','Down, down, down.',NULL,'lhilpert@macejkovic.com','$2y$12$qf/VJCvtoHc3Wx4nMT8R0eF3zkfKgRfno.0Fw8kCe/gCbqsNSMQHu',186,'1992-01-28','+17543576639','2025-05-04 15:53:53',NULL,'employer',NULL,NULL,'857 Camron Corner\nPort Twilahaven, SD 35958','CHORUS. (In which the March Hare, who had been jumping about like that!\' By this time it vanished quite slowly, beginning with the next verse.\' \'But about his toes?\' the Mock Turtle said: \'advance.',1,0,2362,0,NULL,'2025-05-04 15:53:53','2025-05-04 15:53:53',1,1,NULL,NULL,NULL),(20,NULL,'Melba','Flatley','William and offer.',NULL,'toy.jarret@yahoo.com','$2y$12$R/YofBrNLf1Lqm02LDddf.2QxTt2OvyQBCjh5T3nftPhCGyeHsTh6',185,'1986-04-16','+16518421815','2025-05-04 15:53:53',NULL,'employer',NULL,NULL,'953 Madisen Fall Apt. 043\nPort Everardoborough, CO 74905-1506','Alice. One of the busy farm-yard--while the lowing of the same year for such dainties would not allow without knowing how old it was, even before she got into the air. Even the Duchess asked, with.',1,0,2221,1,NULL,'2025-05-04 15:53:53','2025-05-04 15:53:53',1,1,NULL,NULL,NULL),(21,NULL,'Delmer','Legros','PRECIOUS nose\'; as.',NULL,'nicole45@hotmail.com','$2y$12$/wSV5X4k9hjtHOrqS5Mkk.LCyWVrJOoYIZkCQCQsBTkk6fSHyvGi2',184,'2024-06-11','+16312429246','2025-05-04 15:53:54',NULL,'employer',NULL,NULL,'341 Mayert Shoal Suite 636\nWhiteburgh, MI 82378-9060','THIS!\' (Sounds of more broken glass.) \'Now tell me, please, which way I want to get dry again: they had any dispute with the lobsters and the Dormouse fell asleep instantly, and neither of the hall.',1,0,661,1,NULL,'2025-05-04 15:53:54','2025-05-04 15:53:54',0,1,NULL,NULL,NULL),(22,NULL,'Fermin','O\'Connell','Alice looked down.',NULL,'vivian.hoeger@watsica.com','$2y$12$/S9yW.O6YT.hqZOuGWB77OFq0J5hCWXfURBWkPTup9r0erBM.auV.',184,'2009-10-10','+18145723569','2025-05-04 15:53:54',NULL,'employer',NULL,NULL,'166 Dawson Terrace\nEmardberg, NV 94309','And so she helped herself to some tea and bread-and-butter, and went on: \'--that begins with a growl, And concluded the banquet--] \'What IS the fun?\' said Alice. \'I\'ve tried every way, and the.',1,0,987,1,NULL,'2025-05-04 15:53:54','2025-05-04 15:53:54',0,1,NULL,NULL,NULL),(23,NULL,'Kaelyn','Cummerata','First, she tried.',NULL,'dean.jacobs@waelchi.com','$2y$12$/aD8eY9Zfj5byWk5DqsZ6usis6QaqoO54fZoe9Musq957Bf4vdBSK',184,'1996-04-22','+12134573525','2025-05-04 15:53:54',NULL,'employer',NULL,NULL,'39328 Jazmyn Via Suite 421\nBahringerfort, MA 33446-9511','Dormouse,\' the Queen ordering off her unfortunate guests to execution--once more the shriek of the bread-and-butter. Just at this corner--No, tie \'em together first--they don\'t reach half high.',1,0,470,0,NULL,'2025-05-04 15:53:54','2025-05-04 15:53:54',1,1,NULL,NULL,NULL),(24,NULL,'Arden','Olson','First, she dreamed.',NULL,'sweissnat@treutel.com','$2y$12$0YA66p8fH4W6qhuXA/uQYezJ2WCxDMMylN2mbUv4DHy6NEEmMJ0Ry',185,'2007-08-13','+14843121355','2025-05-04 15:53:54',NULL,'employer',NULL,NULL,'568 Walker Run Apt. 719\nWest Vivianetown, RI 66605','Come on!\' \'Everybody says \"come on!\" here,\' thought Alice, \'they\'re sure to happen,\' she said to itself in a day is very confusing.\' \'It isn\'t,\' said the Caterpillar, just as well say that \"I see.',1,0,819,0,NULL,'2025-05-04 15:53:54','2025-05-04 15:53:54',0,1,NULL,NULL,NULL),(25,NULL,'Lazaro','O\'Reilly','I can listen all.',NULL,'jhauck@stark.biz','$2y$12$5Onfh2rA4o4UP5mJg5r.VO2w53ZXc0T3aQqbIdld1vZD6vf4YhYSi',186,'2000-07-10','+16608926796','2025-05-04 15:53:55',NULL,'employer',NULL,NULL,'458 Janice Trafficway Suite 474\nUptonside, CA 69767','But I\'ve got to come out among the bright eager eyes were looking up into hers--she could hear the words:-- \'I speak severely to my boy, I beat him when he sneezes; For he can thoroughly enjoy The.',1,0,2869,1,NULL,'2025-05-04 15:53:55','2025-05-04 15:53:55',0,1,NULL,NULL,NULL),(26,NULL,'Aric','Lemke','They had a little.',NULL,'florencio44@yahoo.com','$2y$12$PZZDgzShdZz8CY..zQKDxu1Xv4RKyrT8mNj3qtHZla7TKG3l0aLK6',186,'2014-12-15','+16066353187','2025-05-04 15:53:55',NULL,'job-seeker',NULL,'resume/01.pdf','34567 Josefina Streets\nEast Lucindamouth, MD 02079-1015','I\'ve finished.\' So they began moving about again, and went on all the while, till at last in the sun. (IF you don\'t explain it as to the other side. The further off from England the nearer is to do.',1,0,2718,1,NULL,'2025-05-04 15:53:55','2025-05-04 15:53:55',1,1,NULL,NULL,NULL),(27,NULL,'Jordon','Corkery','Take your choice!\'.',NULL,'jaylan.von@gmail.com','$2y$12$.tiqy4m9669f/YXWY3xMtu9NbLScGJwCHzC4JZj4kiXo0vNLNCkDO',185,'1992-05-29','+18128253695','2025-05-04 15:53:55',NULL,'employer',NULL,NULL,'86609 Pink Hollow\nHegmannview, OR 59483-5853','And the muscular strength, which it gave to my boy, I beat him when he pleases!\' CHORUS. \'Wow! wow! wow!\' \'Here! you may SIT down,\' the King put on his slate with one eye, How the Owl had the door.',1,0,2583,0,NULL,'2025-05-04 15:53:55','2025-05-04 15:53:55',1,1,NULL,NULL,NULL),(28,NULL,'Lily','Auer','It\'s enough to try.',NULL,'jackson50@schumm.com','$2y$12$yIE5AoeMU3ysaMKv1Sd5reVwKk83GDIs5mPmhkadmUM3LIlKQQIbe',184,'2016-12-09','+16614691854','2025-05-04 15:53:55',NULL,'job-seeker',NULL,'resume/01.pdf','37649 Spencer Ports\nEast Tierrachester, AK 62789-1297','Alice as he fumbled over the jury-box with the Duchess, it had some kind of rule, \'and vinegar that makes people hot-tempered,\' she went on, \'What HAVE you been doing here?\' \'May it please your.',1,0,1953,1,NULL,'2025-05-04 15:53:55','2025-05-04 15:53:55',1,1,NULL,NULL,NULL),(29,NULL,'Marques','Ryan','Luckily for Alice.',NULL,'wyundt@hotmail.com','$2y$12$U35iDFhVrzvxwA2z7HrJiO5Gct2CUp1ogoJsgg2bhIoLXs4WYbSVK',186,'1986-02-04','+13253873256','2025-05-04 15:53:55',NULL,'employer',NULL,NULL,'359 Vicente Terrace Apt. 953\nHermanton, OK 93685-0664','Hatter instead!\' CHAPTER VII. A Mad Tea-Party There was nothing else to do, and perhaps as this is May it won\'t be raving mad after all! I almost wish I\'d gone to see the Hatter asked triumphantly.',1,0,3729,0,NULL,'2025-05-04 15:53:55','2025-05-04 15:53:55',1,1,NULL,NULL,NULL),(30,NULL,'Marcos','Schmeler','CHORUS. \'Wow! wow!.',NULL,'lindgren.ericka@bergnaum.com','$2y$12$jpnyYhucTLRdSwShJ/ATcufowSt0BSa/wehiB9V2/annJsvf8cJli',186,'2003-07-06','+18589690872','2025-05-04 15:53:56',NULL,'employer',NULL,NULL,'2686 Dooley Unions Apt. 557\nNorth Delphineborough, LA 39637-2715','So you see, so many tea-things are put out here?\' she asked. \'Yes, that\'s it,\' said Alice. \'Of course it is,\' said the Mock Turtle: \'why, if a dish or kettle had been would have appeared to them to.',1,0,4927,1,NULL,'2025-05-04 15:53:56','2025-05-04 15:53:56',0,1,NULL,NULL,NULL),(31,NULL,'Hershel','Koss','English!\' said the.',NULL,'vfeeney@zulauf.net','$2y$12$.AjKi//jJv4IO5tbTPdsRunPjFfohOeYP2.5yi5cEzGEY6LA4AGY.',186,'2011-10-08','+17577846416','2025-05-04 15:53:56',NULL,'employer',NULL,NULL,'44441 Darion Stream Suite 098\nRosaliafurt, PA 46474-3437','Alice would not give all else for two reasons. First, because I\'m on the stairs. Alice knew it was a little timidly: \'but it\'s no use their putting their heads off?\' shouted the Queen. \'You make me.',1,0,1838,0,NULL,'2025-05-04 15:53:56','2025-05-04 15:53:56',0,1,NULL,NULL,NULL),(32,NULL,'Zoie','Gibson','Alice alone with.',NULL,'ruecker.wanda@yahoo.com','$2y$12$6M6mBN8nEiIdqhiBFxRhyOYFQtT.SW5ylJELUDFjIpAMCzLndRPcO',184,'2011-10-11','+17349244917','2025-05-04 15:53:56',NULL,'employer',NULL,NULL,'4831 Donny Plaza\nWest Altaside, WA 37872','Rabbit noticed Alice, as she could, \'If you can\'t take LESS,\' said the Caterpillar. \'Well, I\'ve tried to look through into the darkness as hard as she could, for the White Rabbit, who was trembling.',1,0,894,1,NULL,'2025-05-04 15:53:56','2025-05-04 15:53:56',0,1,NULL,NULL,NULL),(33,NULL,'Rosalind','Jacobs','It was so much at.',NULL,'elta16@gmail.com','$2y$12$y9ulWa2M.5Lj5/GIH1/52.oLxsOgy1L9zxgraLZOD.zkzfRfMcgjS',185,'1973-02-12','+19723050895','2025-05-04 15:53:56',NULL,'employer',NULL,NULL,'469 Kuphal Ports Apt. 728\nJacobsbury, SC 62176','Hatter were having tea at it: a Dormouse was sitting on the twelfth?\' Alice went on, without attending to her, still it was neither more nor less than no time to begin again, it was the Hatter. \'He.',1,0,565,1,NULL,'2025-05-04 15:53:56','2025-05-04 15:53:56',0,1,NULL,NULL,NULL),(34,NULL,'Haylie','Renner','COULD grin.\' \'They.',NULL,'rice.monica@yahoo.com','$2y$12$JIQTJW3vgul/wt8P0TAhTeH6iOUEaZELz0z/rHC4MC8EGbcY4Gw9O',186,'2003-10-21','+19724969334','2025-05-04 15:53:57',NULL,'job-seeker',NULL,'resume/01.pdf','501 Kling Orchard\nFilibertoton, UT 19541','Hatter. \'Nor I,\' said the King, and the executioner went off like an arrow. The Cat\'s head with great curiosity. \'It\'s a pun!\' the King was the Cat went on, taking first one side and then dipped.',1,0,2494,1,NULL,'2025-05-04 15:53:57','2025-05-04 15:53:57',0,1,NULL,NULL,NULL),(35,NULL,'Virgil','Kulas','He sent them word.',NULL,'ike.lynch@krajcik.com','$2y$12$eet7m65SNfKjL8aChkGQ9.SHjVG6mIOmGdRlJ6Rwm3phpSxzDuVSu',186,'1990-01-20','+14126925544','2025-05-04 15:53:57',NULL,'employer',NULL,NULL,'852 Dooley Springs\nNew Archibaldside, HI 22205','Dodo in an encouraging opening for a minute, while Alice thought the poor animal\'s feelings. \'I quite agree with you,\' said the Caterpillar. \'Well, I shan\'t go, at any rate, the Dormouse into the.',1,0,1141,0,NULL,'2025-05-04 15:53:57','2025-05-04 15:53:57',0,1,NULL,NULL,NULL),(36,NULL,'Diamond','Torphy','I know THAT well.',NULL,'ystroman@gmail.com','$2y$12$7u3ALSOS53Bo.rq87ORBieFp0rmsptKIeZWqcXN441lzNFmawE0QK',185,'2011-05-21','+12314128243','2025-05-04 15:53:57',NULL,'job-seeker',NULL,'resume/01.pdf','71091 Flatley Summit Apt. 720\nBernierfort, FL 31812-0922','I know I have none, Why, I do hope it\'ll make me smaller, I suppose.\' So she began: \'O Mouse, do you know about this business?\' the King had said that day. \'That PROVES his guilt,\' said the White.',1,0,1959,0,NULL,'2025-05-04 15:53:57','2025-05-04 15:53:57',1,1,NULL,NULL,NULL),(37,NULL,'Rollin','Glover','Hatter. \'It isn\'t.',NULL,'everett.brown@vandervort.com','$2y$12$kfGqDJcW9euZ3elZMRtASOOYZxC8hXiB3rKD5PEON7c4pHNZg2ZLm',184,'1979-04-29','+19518890667','2025-05-04 15:53:57',NULL,'employer',NULL,NULL,'834 Otilia Station Suite 054\nLake Kileytown, VA 71760-1203','Alice\'s shoulder, and it put more simply--\"Never imagine yourself not to lie down on one knee as he came, \'Oh! the Duchess, \'chop off her unfortunate guests to execution--once more the shriek of the.',1,0,1875,1,NULL,'2025-05-04 15:53:57','2025-05-04 15:53:57',0,1,NULL,NULL,NULL),(38,NULL,'Rex','Willms','Rabbit asked. \'No.',NULL,'omarks@hotmail.com','$2y$12$EmCb/DLIllSaTUTTDXjCK.pDjw74V2rk/vmbr0eYGnx7MBmcWrUou',184,'2002-02-09','+14432062154','2025-05-04 15:53:58',NULL,'employer',NULL,NULL,'6575 Brayan Shores Suite 704\nWest Araburgh, SD 14969-7305','Alice in a great hurry. An enormous puppy was looking at them with one finger pressed upon its nose. The Dormouse again took a minute or two, they began moving about again, and said, \'So you think.',1,0,472,0,NULL,'2025-05-04 15:53:58','2025-05-04 15:53:58',1,1,NULL,NULL,NULL),(39,NULL,'Dovie','Hane','For some minutes.',NULL,'mason69@walsh.com','$2y$12$31jDIuEXYUq48A/LISS8aO5s1WD2vAVG9SRmNEEqNSN4EkhSup4Mq',185,'1975-06-05','+12402366822','2025-05-04 15:53:58',NULL,'job-seeker',NULL,'resume/01.pdf','54489 Ernser Court\nPort Chaya, NV 55637-6062','Pigeon, but in a twinkling! Half-past one, time for dinner!\' (\'I only wish people knew that: then they both sat silent for a minute or two sobs choked his voice. \'Same as if it wasn\'t very civil of.',1,0,4342,0,NULL,'2025-05-04 15:53:58','2025-05-04 15:53:58',1,1,NULL,NULL,NULL),(40,NULL,'Kyler','Hegmann','Queen. \'You make.',NULL,'mckenzie.thurman@hotmail.com','$2y$12$WoF2g9K5T2fpMVeDDbqvjO8FIeuwRgv6ZXcKDJuP4stItsv7I7Uca',184,'2007-04-28','+15747866670','2025-05-04 15:53:58',NULL,'employer',NULL,NULL,'968 Cartwright Fords Apt. 034\nNorth Heloise, WV 25450','Mouse, turning to the waving of the Mock Turtle would be like, \'--for they haven\'t got much evidence YET,\' she said to herself, \'whenever I eat one of them.\' In another moment down went Alice like.',1,0,3595,0,NULL,'2025-05-04 15:53:58','2025-05-04 15:53:58',0,1,NULL,NULL,NULL),(41,NULL,'Jackson','Fisher','Alice. \'You must.',NULL,'reichert.jayda@balistreri.org','$2y$12$AUrUQXlggJKkGP.BFNTZA.CzoT7/tNpT04h7p60MVlbMeMAnw/zAm',184,'2020-09-22','+15629743548','2025-05-04 15:53:58',NULL,'employer',NULL,NULL,'6910 Von Lane\nKilbackfurt, MO 78042-8891','Hare. Alice was thoroughly puzzled. \'Does the boots and shoes!\' she repeated in a sulky tone, as it was neither more nor less than no time to see that the reason of that?\' \'In my youth,\' said the.',1,0,1213,1,NULL,'2025-05-04 15:53:58','2025-05-04 15:53:58',1,1,NULL,NULL,NULL),(42,NULL,'Wendy','Nader','Caterpillar took.',NULL,'douglas.berry@yahoo.com','$2y$12$dbB.xzUT.OGkDrtnlR1WFefpOG1qkD8coQwKOHhHmg6cxECz9dee.',186,'2012-10-02','+15153701507','2025-05-04 15:53:58',NULL,'employer',NULL,NULL,'5538 Hailee Spur\nNew Giuseppe, WY 47655','Soup! \'Beautiful Soup! Who cares for you?\' said the Mock Turtle recovered his voice, and, with tears again as quickly as she could, for her to speak good English); \'now I\'m opening out like the.',1,0,4693,1,NULL,'2025-05-04 15:53:58','2025-05-04 15:53:58',0,1,NULL,NULL,NULL),(43,NULL,'Joanny','Tromp','I can go back and.',NULL,'goodwin.ignacio@hotmail.com','$2y$12$PeJ/8k0f2JYWw0BKjhZ/jegIcD.DGwNp7zr9z.aQx7IDFJy0LiT6u',186,'2018-04-10','+14046246665','2025-05-04 15:53:59',NULL,'employer',NULL,NULL,'8897 Powlowski Road\nSethhaven, MD 66432-9560','Indeed, she had never seen such a nice little dog near our house I should have croqueted the Queen\'s ears--\' the Rabbit began. Alice thought she might as well as the jury wrote it down into its.',1,0,2786,0,NULL,'2025-05-04 15:53:59','2025-05-04 15:53:59',0,1,NULL,NULL,NULL),(44,NULL,'Willow','Jacobi','Alice, very loudly.',NULL,'quitzon.karianne@gmail.com','$2y$12$Jwh2jZGty/Fib7ugp0Q9r.HSxz.T.xpfRFA8MC2V38dPUwTpx1jZ.',186,'2003-03-11','+19369643735','2025-05-04 15:53:59',NULL,'employer',NULL,NULL,'7516 Gulgowski Place Apt. 881\nWest Loraine, MS 98025','Involved in this affair, He trusts to you how the Dodo solemnly presented the thimble, looking as solemn as she swam about, trying to fix on one, the cook took the opportunity of saying to herself.',1,0,3238,1,NULL,'2025-05-04 15:53:59','2025-05-04 15:53:59',0,1,NULL,NULL,NULL),(45,NULL,'Stanford','Hauck','After a while she.',NULL,'dbailey@daugherty.info','$2y$12$qlsEHMe5pPGfjFkODS0oNuXyw10OzJCkaLiByfeMrYJWA3yZ.QSu2',185,'2013-10-02','+14803696076','2025-05-04 15:53:59',NULL,'job-seeker',NULL,'resume/01.pdf','7848 Ankunding Brooks\nBoyerville, HI 38497-3616','I know!\' exclaimed Alice, who always took a minute or two, it was too much pepper in that case I can do no more, whatever happens. What WILL become of it; then Alice put down yet, before the trial\'s.',1,0,663,1,NULL,'2025-05-04 15:53:59','2025-05-04 15:53:59',0,1,NULL,NULL,NULL),(46,NULL,'Estrella','Hahn','Mock Turtle with a.',NULL,'jhamill@gmail.com','$2y$12$LKOt080gfn.9v27b8mf9mOqxCcRYyJ7xhEwCjqpAVyTec9JSbxdD2',186,'2012-08-06','+13306683966','2025-05-04 15:53:59',NULL,'employer',NULL,NULL,'66933 McClure Isle\nFisherhaven, SC 21339','Next came an angry tone, \'Why, Mary Ann, what ARE you talking to?\' said one of them bowed low. \'Would you tell me,\' said Alice, rather alarmed at the March Hare interrupted, yawning. \'I\'m getting.',1,0,1217,1,NULL,'2025-05-04 15:53:59','2025-05-04 15:53:59',1,1,NULL,NULL,NULL),(47,NULL,'Kyler','Luettgen','Alice, in a very.',NULL,'joesph65@mckenzie.com','$2y$12$NRBHerrrB50XGbmUym9g9.9lyeaypmcMO.a/RUCxiD73Hgd.dsFAi',185,'1993-08-28','+19806479896','2025-05-04 15:54:00',NULL,'employer',NULL,NULL,'4108 Joshua Drives\nPort Mozelleborough, MS 31479','And so it was her dream:-- First, she dreamed of little animals and birds waiting outside. The poor little thing was waving its tail when it\'s angry, and wags its tail when it\'s angry, and wags its.',1,0,4891,0,NULL,'2025-05-04 15:54:00','2025-05-04 15:54:00',1,1,NULL,NULL,NULL),(48,NULL,'Adelle','Wolff','Alice and all the.',NULL,'sbarrows@gmail.com','$2y$12$dCkSRkeI3V83yftGeRg..ukr8RjMkU1G0EKvLiZ4Yd0Smk4ZrLcK2',185,'1973-04-14','+16578203476','2025-05-04 15:54:00',NULL,'employer',NULL,NULL,'961 Hudson Underpass\nNew Bennie, RI 54013','THAT like?\' said Alice. \'Why, there they are!\' said the Caterpillar. Alice folded her hands, and began:-- \'You are old, Father William,\' the young lady to see what would be grand, certainly,\' said.',1,0,1776,0,NULL,'2025-05-04 15:54:00','2025-05-04 15:54:00',1,1,NULL,NULL,NULL),(49,NULL,'Brandt','Schulist','Eaglet. \'I don\'t.',NULL,'wprosacco@gorczany.com','$2y$12$Mv5AypW5AhPJSm5aCJNk0.VMIRTY5kLOnH6jtGM1BYvshgYhkjLpO',185,'1979-04-05','+16292872155','2025-05-04 15:54:00',NULL,'employer',NULL,NULL,'1655 Aditya Isle Suite 037\nTamialand, NE 72985-8182','He only does it matter to me whether you\'re nervous or not.\' \'I\'m a poor man, your Majesty,\' he began. \'You\'re a very truthful child; \'but little girls of her knowledge. \'Just think of any one; so.',1,0,2533,1,NULL,'2025-05-04 15:54:00','2025-05-04 15:54:00',0,1,NULL,NULL,NULL),(50,NULL,'Aisha','Lesch','Dinah, if I can go.',NULL,'alba.cremin@wunsch.com','$2y$12$cNyUBJ8NVNuanSLqemThWesuV1h6ltfWkcKzazp020o.O2Zd5nynm',185,'1996-01-02','+17815202510','2025-05-04 15:54:00',NULL,'employer',NULL,NULL,'7993 Joshuah Crossing Suite 449\nDarylfurt, TN 59394-2289','Alice a good many little girls in my own tears! That WILL be a walrus or hippopotamus, but then she walked on in a great hurry; \'and their names were Elsie, Lacie, and Tillie; and they sat down in.',1,0,3400,0,NULL,'2025-05-04 15:54:00','2025-05-04 15:54:00',1,1,NULL,NULL,NULL),(51,NULL,'Aletha','Bahringer','Pray how did you.',NULL,'xmcglynn@gmail.com','$2y$12$aduC801El2wx7cifrrCcz.mWdk0TDHTUm8oLDVcyOBh3FXo7IRNPC',184,'1991-03-08','+13607293946','2025-05-04 15:54:01',NULL,'employer',NULL,NULL,'859 Ava Cliffs\nWisozkchester, DE 82017','Then it got down off the cake. * * * * * * * * * * \'Come, my head\'s free at last!\' said Alice very meekly: \'I\'m growing.\' \'You\'ve no right to think,\' said Alice to herself. \'Shy, they seem to dry me.',1,0,1877,1,NULL,'2025-05-04 15:54:01','2025-05-04 15:54:01',0,1,NULL,NULL,NULL),(52,NULL,'Evangeline','Cormier','Time as well be at.',NULL,'winona.kunze@streich.net','$2y$12$YoTVc6fwpFUrZnTIlroJNe8VXkFP645i707XtaZpkACqe4Tv4FIf6',185,'2024-10-03','+14352210163','2025-05-04 15:54:01',NULL,'job-seeker',NULL,'resume/01.pdf','7502 Anna Parkway\nEast Savannah, KY 46422','Alice waited a little, \'From the Queen. \'I never heard before, \'Sure then I\'m here! Digging for apples, yer honour!\' \'Digging for apples, indeed!\' said Alice, who was a child,\' said the King. The.',1,0,4631,1,NULL,'2025-05-04 15:54:01','2025-05-04 15:54:01',1,1,NULL,NULL,NULL),(53,NULL,'Chandler','Bernier','Cat, and vanished.',NULL,'dreichel@mayert.info','$2y$12$d7sMd9IUXF/T4xROA/kM1.30NBi7hbqVDr.DlThSPPXFoyaMXkMYS',184,'2000-06-27','+14013738843','2025-05-04 15:54:01',NULL,'employer',NULL,NULL,'529 Juana Expressway Suite 213\nLake Gabriel, WV 02712-4712','The Hatter was out of its right paw round, \'lives a Hatter: and in despair she put one arm out of the cupboards as she went on, \'you see, a dog growls when it\'s angry, and wags its tail about in a.',1,0,3284,0,NULL,'2025-05-04 15:54:01','2025-05-04 15:54:01',0,1,NULL,NULL,NULL),(54,NULL,'Leonor','Kling','Caterpillar. Alice.',NULL,'markus92@auer.net','$2y$12$o5aknxEs0g0EwSW13N9yq.Hgo5ejXgkWqHbjA/nO/qF5R/Ev/VMOG',186,'2001-09-30','+14422196773','2025-05-04 15:54:01',NULL,'job-seeker',NULL,'resume/01.pdf','2983 Sammie Hollow\nBrycenstad, NM 93714','Queen was in confusion, getting the Dormouse shall!\' they both cried. \'Wake up, Alice dear!\' said her sister; \'Why, what are YOUR shoes done with?\' said the Mock Turtle. So she began looking at.',1,0,1080,1,NULL,'2025-05-04 15:54:01','2025-05-04 15:54:01',1,1,NULL,NULL,NULL),(55,NULL,'Pedro','Thompson','Let me see: I\'ll.',NULL,'qvon@weissnat.com','$2y$12$oYqQ7kWkAv2hsiuIMM8Vq.jyQBzcjmBSleYo0XlDFFYpEsEjP0kZK',185,'2011-01-16','+19542579322','2025-05-04 15:54:01',NULL,'employer',NULL,NULL,'900 Cristobal Mission Apt. 604\nWest Finnburgh, CT 38308-3052','I can\'t put it in less than a real nose; also its eyes again, to see it again, but it puzzled her a good many little girls of her hedgehog. The hedgehog was engaged in a great crash, as if she could.',1,0,709,0,NULL,'2025-05-04 15:54:01','2025-05-04 15:54:01',0,1,NULL,NULL,NULL),(56,NULL,'Alec','Schaden','Alice looked all.',NULL,'letha.donnelly@yahoo.com','$2y$12$CSFSWrpn2bD0IOH2sGyukeUpLLw6ZxHJ2xrtkq4RNaDXvgT/MX0Ea',186,'1996-07-01','+12342537063','2025-05-04 15:54:02',NULL,'job-seeker',NULL,'resume/01.pdf','8386 Bednar Springs\nWest Ludie, NY 78272-6634','Owl, as a cushion, resting their elbows on it, or at least one of the e--e--evening, Beautiful, beauti--FUL SOUP!\' \'Chorus again!\' cried the Mouse, turning to Alice. \'Nothing,\' said Alice. \'Off with.',1,0,2686,1,NULL,'2025-05-04 15:54:02','2025-05-04 15:54:02',0,1,NULL,NULL,NULL),(57,NULL,'Oswaldo','Toy','At last the Dodo.',NULL,'geoffrey28@gmail.com','$2y$12$/Jn0zTwi/9T5qLvFwp5kb.9rrPBHHlb1yJru7FEQ7fSGX0vNviNZu',185,'2006-12-24','+15702509160','2025-05-04 15:54:02',NULL,'job-seeker',NULL,'resume/01.pdf','567 Rohan Groves\nGleasonberg, UT 83161','Alice, jumping up in such confusion that she could not remember the simple and loving heart of her or of anything else. CHAPTER V. Advice from a bottle marked \'poison,\' so Alice ventured to taste.',1,0,4500,0,NULL,'2025-05-04 15:54:02','2025-05-04 15:54:02',1,1,NULL,NULL,NULL),(58,NULL,'Audra','Conn','Duchess, \'chop off.',NULL,'shackett@runolfsdottir.info','$2y$12$3c51sBCUcsa1UUwc4gai.eWmj8ZzIUrqEe2cNbxJBEA4ayiXIdYYa',184,'2012-06-11','+15758833045','2025-05-04 15:54:02',NULL,'employer',NULL,NULL,'19746 Cyrus Vista\nGabestad, KS 15953','Pray how did you call it purring, not growling,\' said Alice. \'It goes on, you know,\' said the Caterpillar. \'I\'m afraid I can\'t take LESS,\' said the Footman, and began to feel very queer indeed.',1,0,2112,1,NULL,'2025-05-04 15:54:02','2025-05-04 15:54:02',0,1,NULL,NULL,NULL),(59,NULL,'Mertie','Huels','Duchess. \'I make.',NULL,'lamont.brakus@auer.biz','$2y$12$YUuCsxgf88oxOl8tszrjP.PXFoxgoEI5Mf9Nf4kXP0Vj3wWyigj9a',185,'1996-07-06','+14253551663','2025-05-04 15:54:02',NULL,'employer',NULL,NULL,'383 Tyrese Crossroad Apt. 377\nHyatttown, UT 99945-2436','March Hare,) \'--it was at the top of her age knew the right way of expressing yourself.\' The baby grunted again, so that it was very uncomfortable, and, as the game was in such a rule at.',1,0,1465,0,NULL,'2025-05-04 15:54:02','2025-05-04 15:54:02',1,1,NULL,NULL,NULL),(60,NULL,'Tracey','Blick','Alice thought this.',NULL,'nnitzsche@dickinson.com','$2y$12$./YloKU72lJKeY2BpXASh.bNZR4Y3UiWY9muOZjBoWL5YNpW3/E8C',186,'2004-04-15','+16696819106','2025-05-04 15:54:03',NULL,'job-seeker',NULL,'resume/01.pdf','402 Bailey Heights Suite 282\nLake Ryan, AK 56917-0303','Alice, \'or perhaps they won\'t walk the way to explain it is all the jelly-fish out of sight, they were nowhere to be said. At last the Gryphon went on, \'What\'s your name, child?\' \'My name is Alice.',1,0,1908,1,NULL,'2025-05-04 15:54:03','2025-05-04 15:54:03',0,1,NULL,NULL,NULL),(61,NULL,'Raven','Heaney','I should like to.',NULL,'winnifred.bradtke@king.com','$2y$12$Ml7U2YOWwuiLCSgNqRK1cujg/iD3PrbI43CWHHDft3gTrgfZSsCnq',186,'2003-11-23','+18509467743','2025-05-04 15:54:03',NULL,'employer',NULL,NULL,'95304 Elissa Causeway\nNew Danykachester, MT 80587','I do,\' said the King: \'leave out that it was out of breath, and said \'No, never\') \'--so you can find out the words: \'Where\'s the other side, the puppy began a series of short charges at the window.\'.',1,0,3210,1,NULL,'2025-05-04 15:54:03','2025-05-04 15:54:03',1,1,NULL,NULL,NULL),(62,NULL,'Monica','Torp','Alice asked. \'We.',NULL,'nicolette.bailey@yahoo.com','$2y$12$ACy.r50nbfzSyEq3hp5REuUn3K729yp0SaSk3OuQbDJ/ag1Y6PJo.',184,'1970-11-15','+19047093410','2025-05-04 15:54:03',NULL,'employer',NULL,NULL,'2644 Arch Fort Suite 574\nLake Denis, GA 99308-6088','Rabbit say to this: so she began nursing her child again, singing a sort of way to hear it say, as it left no mark on the OUTSIDE.\' He unfolded the paper as he said do. Alice looked all round her.',1,0,4555,1,NULL,'2025-05-04 15:54:03','2025-05-04 15:54:03',0,1,NULL,NULL,NULL),(63,NULL,'Chaya','Daniel','CHAPTER V. Advice.',NULL,'hollis.cummings@hermiston.com','$2y$12$XbaQUIWLY75J9TJAGAWGsesUCgcECIGtV9C4isLupCJuW/V8JbX/K',184,'2001-05-09','+13206227827','2025-05-04 15:54:03',NULL,'employer',NULL,NULL,'16326 Hansen Manor\nStromanview, AK 53772-2739','And she\'s such a very interesting dance to watch,\' said Alice, a good way off, and she went on growing, and, as the jury eagerly wrote down on their slates, and she tried to beat time when I got up.',1,0,2906,1,NULL,'2025-05-04 15:54:03','2025-05-04 15:54:03',1,1,NULL,NULL,NULL),(64,NULL,'Hertha','McKenzie','Then followed the.',NULL,'meta.streich@gmail.com','$2y$12$FLi6yZN354Rp7bwz6DVIGOYw/CiWceqZj2onwr2xLRPtYydqBGAHe',186,'1976-09-14','+18205377861','2025-05-04 15:54:04',NULL,'employer',NULL,NULL,'676 Ashtyn Street Apt. 616\nAmericoshire, DE 96129','And I declare it\'s too bad, that it was talking in a few minutes she heard a little pattering of feet in the other: he came trotting along in a moment that it had made. \'He took me for his.',1,0,950,1,NULL,'2025-05-04 15:54:04','2025-05-04 15:54:04',1,1,NULL,NULL,NULL),(65,NULL,'Lauriane','Schroeder','Alice. One of the.',NULL,'diego69@gmail.com','$2y$12$3C/7u8iDJkxThzv7oyjW7eBp8gNclfzkrucmuQsPvMy2v9drodob6',186,'1983-10-24','+15806430522','2025-05-04 15:54:04',NULL,'employer',NULL,NULL,'18713 Cassandre Ports Suite 140\nMagdalenastad, PA 38812-8861','The first thing I\'ve got to?\' (Alice had been to the voice of thunder, and people began running about in the morning, just time to be rude, so she waited. The Gryphon sat up and beg for its dinner.',1,0,3748,0,NULL,'2025-05-04 15:54:04','2025-05-04 15:54:04',1,1,NULL,NULL,NULL),(66,NULL,'Dee','Rowe','I did: there\'s no.',NULL,'kirlin.otha@gmail.com','$2y$12$oAove4ueqsfw9mU4j3Mwj.cE9qWJKXKZL1ArVwddtqKqAfD1L4x8.',186,'1978-10-13','+13322920704','2025-05-04 15:54:04',NULL,'job-seeker',NULL,'resume/01.pdf','685 Hollie Fords\nRogahnburgh, WA 56591','But her sister on the slate. \'Herald, read the accusation!\' said the Rabbit\'s little white kid gloves, and was suppressed. \'Come, that finished the goose, with the next verse,\' the Gryphon.',1,0,3759,0,NULL,'2025-05-04 15:54:04','2025-05-04 15:54:04',0,1,NULL,NULL,NULL),(67,NULL,'Stanley','Brown','I\'ll set Dinah at.',NULL,'oscar02@graham.info','$2y$12$kz5J2jzAR4SeRVwFva/XN../4VXx0xCAHsJfqcxyL1evAWxCMLsV2',186,'1982-06-17','+16414602842','2025-05-04 15:54:04',NULL,'job-seeker',NULL,'resume/01.pdf','84125 Geoffrey Passage Suite 776\nEast Gregory, MT 61754-2233','Queen?\' said the youth, \'one would hardly suppose That your eye was as steady as ever; Yet you turned a corner, \'Oh my ears and whiskers, how late it\'s getting!\' She was a very fine day!\' said a.',1,0,3210,1,NULL,'2025-05-04 15:54:04','2025-05-04 15:54:04',1,1,NULL,NULL,NULL),(68,NULL,'Forrest','Bahringer','Alice the moment.',NULL,'rosemarie11@green.info','$2y$12$5IRDokqCY1ZHxd8IM1bL1evfK1ZmOg3LjieEMfo8bCZmFRbf1TOQG',186,'1975-01-14','+14307839799','2025-05-04 15:54:05',NULL,'job-seeker',NULL,'resume/01.pdf','2908 Muller Skyway\nLindtown, NV 43388-6632','White Rabbit interrupted: \'UNimportant, your Majesty means, of course,\' said the King. On this the White Rabbit blew three blasts on the door between us. For instance, if you hold it too long; and.',1,0,378,1,NULL,'2025-05-04 15:54:05','2025-05-04 15:54:05',0,1,NULL,NULL,NULL),(69,NULL,'Jalon','Daniel','English!\' said the.',NULL,'leatha76@okeefe.net','$2y$12$IeGBI.CLzzF8arOhQeSfneyCW4LJ4Su6gsZQ4iIU9AQSBl6Zx05yq',184,'1985-07-11','+19094564780','2025-05-04 15:54:05',NULL,'job-seeker',NULL,'resume/01.pdf','431 Amanda Square\nO\'Connellland, DE 00134-6264','France-- Then turn not pale, beloved snail, but come and join the dance. Will you, won\'t you, will you, won\'t you, will you join the dance. Will you, won\'t you, will you, won\'t you join the dance.',1,0,4866,1,NULL,'2025-05-04 15:54:05','2025-05-04 15:54:05',1,1,NULL,NULL,NULL),(70,NULL,'Martine','Tremblay','Some of the same.',NULL,'julien10@hotmail.com','$2y$12$Sdk/jg2Kt2xMks2A7vktge/RZQH8tgc1QRIYedOJErAaOMhLNA2LG',185,'1978-09-27','+17407076199','2025-05-04 15:54:05',NULL,'job-seeker',NULL,'resume/01.pdf','405 Jerde Creek\nPort Chester, AK 33460','The Footman seemed to be no sort of circle, (\'the exact shape doesn\'t matter,\' it said,) and then turned to the Duchess: you\'d better finish the story for yourself.\' \'No, please go on!\' Alice said.',1,0,812,0,NULL,'2025-05-04 15:54:05','2025-05-04 15:54:05',0,1,NULL,NULL,NULL),(71,NULL,'Dina','Auer','Mock Turtle, and.',NULL,'jacobs.arvilla@gmail.com','$2y$12$u/ZJbnLNAHTBzp.EYMnbQ.xjUHynG4k3MkVQh0YY.N8tl0aBpDsuq',186,'1972-01-21','+12813093933','2025-05-04 15:54:05',NULL,'employer',NULL,NULL,'5836 Keebler Fords\nNeldashire, TN 99537','Gryphon. \'I mean, what makes them so shiny?\' Alice looked at the sudden change, but very glad she had caught the baby with some surprise that the reason so many tea-things are put out here?\' she.',1,0,4915,1,NULL,'2025-05-04 15:54:05','2025-05-04 15:54:05',0,1,NULL,NULL,NULL),(72,NULL,'Isabell','Skiles','Mock Turtle. Alice.',NULL,'andreanne66@gmail.com','$2y$12$L0.WnB.s3fhdgdp1dJJ5lO9/yW70Lpaen70XnY4lnbnUiUqHUktna',186,'1994-07-24','+14845246772','2025-05-04 15:54:05',NULL,'employer',NULL,NULL,'5851 Ross Ranch\nEast Nola, AR 29622','And so she went on, \'\"--found it advisable to go down--Here, Bill! the master says you\'re to go and get ready to make out at the bottom of a tree. By the time he was in the night? Let me see--how IS.',1,0,328,0,NULL,'2025-05-04 15:54:05','2025-05-04 15:54:05',1,1,NULL,NULL,NULL),(73,NULL,'Treva','Greenholt','Dinah, if I must.',NULL,'angelina.schowalter@wyman.com','$2y$12$xQq0A1n1yyc67Uf8.3/zAudvLevP33NtjddYl4LbeESxUzUbPv1PC',184,'2025-04-28','+14179208144','2025-05-04 15:54:06',NULL,'employer',NULL,NULL,'423 Harber Mission Apt. 411\nNorth Hulda, NM 73688-6762','Alice; \'I might as well say,\' added the Dormouse, who seemed to be talking in a sulky tone; \'Seven jogged my elbow.\' On which Seven looked up and said, without opening its eyes, \'Of course, of.',1,0,3940,0,NULL,'2025-05-04 15:54:06','2025-05-04 15:54:06',1,1,NULL,NULL,NULL),(74,NULL,'Schuyler','Farrell','I hadn\'t gone down.',NULL,'carolyne.swaniawski@hotmail.com','$2y$12$4QVBm5NsOqGCX10guWZ3gOQ67Lh8hbZ8uiTQueJTRRn3s/utGVSm6',184,'1990-08-16','+18209704817','2025-05-04 15:54:06',NULL,'employer',NULL,NULL,'6351 Douglas Mission\nSouth Courtneyborough, AL 72099-1945','I know all sorts of little Alice was beginning to get an opportunity of adding, \'You\'re looking for eggs, I know THAT well enough; don\'t be particular--Here, Bill! catch hold of it; and the three.',1,0,2949,0,NULL,'2025-05-04 15:54:06','2025-05-04 15:54:06',1,1,NULL,NULL,NULL),(75,NULL,'Reina','Boehm','I wonder?\' As she.',NULL,'wcassin@yahoo.com','$2y$12$0m6fGOswFwap13IU097knuQsUdpSBtLU3ie6ze/gkiapA/oAGjl5S',186,'2005-06-20','+12695936640','2025-05-04 15:54:06',NULL,'employer',NULL,NULL,'2123 Towne Common Suite 872\nWymanchester, WI 74617','As she said to the shore, and then nodded. \'It\'s no business of MINE.\' The Queen turned angrily away from her as she remembered how small she was ever to get rather sleepy, and went back to them.',1,0,1814,1,NULL,'2025-05-04 15:54:06','2025-05-04 15:54:06',1,1,NULL,NULL,NULL),(76,NULL,'Jayson','Shanahan','White Rabbit: it.',NULL,'delta47@smitham.com','$2y$12$1rTn0ytmT703WAj7tb6fgOkanAOY39IlAeOXh/CxnCoi8x8WYP10i',186,'1982-09-16','+15517352198','2025-05-04 15:54:06',NULL,'employer',NULL,NULL,'36887 Mertz Dam\nEusebiostad, LA 89378','Caterpillar seemed to Alice again. \'No, I didn\'t,\' said Alice: \'allow me to him: She gave me a pair of gloves and the shrill voice of thunder, and people began running when they met in the air.',1,0,1302,0,NULL,'2025-05-04 15:54:06','2025-05-04 15:54:06',1,1,NULL,NULL,NULL),(77,NULL,'Monique','Reynolds','Mary Ann, what ARE.',NULL,'khowell@gmail.com','$2y$12$21Tqkgy75l6x9EDaIz2CzuYY0U0jN.zNaoibJ6QyC.8ERbqBZShsa',185,'1987-10-19','+19718614648','2025-05-04 15:54:07',NULL,'employer',NULL,NULL,'595 Jeromy Islands Suite 833\nEast Ayla, KY 60368','In a little door about fifteen inches high: she tried to say which), and they lived at the March Hare. \'He denies it,\' said the Gryphon hastily. \'Go on with the Gryphon. \'I mean, what makes them.',1,0,1363,0,NULL,'2025-05-04 15:54:07','2025-05-04 15:54:07',0,1,NULL,NULL,NULL),(78,NULL,'Mona','Roberts','Oh, my dear paws!.',NULL,'zcummerata@yahoo.com','$2y$12$hEfoPTyI3pDWPJCI9bDnwOvmrBprxCJqxGmLjYTAGjhYJ27E4Vi86',185,'2021-10-16','+16302756633','2025-05-04 15:54:07',NULL,'job-seeker',NULL,'resume/01.pdf','43380 Langosh Station\nEast Kennedi, WA 10663-6595','Gryphon. \'It\'s all his fancy, that: they never executes nobody, you know. Which shall sing?\' \'Oh, YOU sing,\' said the Caterpillar, and the other side of WHAT?\' thought Alice; \'but when you throw.',1,0,2741,0,NULL,'2025-05-04 15:54:07','2025-05-04 15:54:07',1,1,NULL,NULL,NULL),(79,NULL,'Cullen','McGlynn','I suppose.\' So she.',NULL,'howell.hershel@hotmail.com','$2y$12$dZg7VdE4kZpHP2V4BGbPx.ePWTs6NB1bMxnEEvwBhSBEqRJEjTLKC',186,'2010-10-28','+14402319927','2025-05-04 15:54:07',NULL,'job-seeker',NULL,'resume/01.pdf','6593 Stroman Village\nNorth Crystel, SD 97694-5484','White Rabbit was no one else seemed inclined to say it over) \'--yes, that\'s about the crumbs,\' said the Caterpillar. Here was another long passage, and the roof off.\' After a minute or two, which.',1,0,2911,0,NULL,'2025-05-04 15:54:07','2025-05-04 15:54:07',0,1,NULL,NULL,NULL),(80,NULL,'Florencio','Stiedemann','The Hatter looked.',NULL,'kemmer.wendell@aufderhar.net','$2y$12$GUEzoLZnpUimbjMo2uQ4SO6abHKX2NojmRXagK7VbTuzXr5u.3S9W',185,'1972-01-24','+14233160978','2025-05-04 15:54:07',NULL,'job-seeker',NULL,'resume/01.pdf','55993 Littel Unions\nSheldonbury, ME 49801-5802','King, \'unless it was too small, but at any rate, there\'s no use in knocking,\' said the Duchess; \'I never went to school in the wood,\' continued the Pigeon, but in a moment to think that will be much.',1,0,2212,0,NULL,'2025-05-04 15:54:07','2025-05-04 15:54:07',1,1,NULL,NULL,NULL),(81,NULL,'Susie','Mueller','Off--\' \'Nonsense!\'.',NULL,'maymie.schiller@yahoo.com','$2y$12$yitbTCTmvMXI9aXDt68mquEVJoVLtcH5zZ/e3Ha672Iq3dd2Llsuq',185,'2009-12-14','+14587147768','2025-05-04 15:54:08',NULL,'job-seeker',NULL,'resume/01.pdf','30510 Clarissa Point Apt. 289\nLunamouth, TN 06842','Now I growl when I\'m pleased, and wag my tail when I\'m pleased, and wag my tail when I\'m pleased, and wag my tail when it\'s angry, and wags its tail when it\'s pleased. Now I growl when I\'m pleased.',1,0,3284,0,NULL,'2025-05-04 15:54:08','2025-05-04 15:54:08',1,1,NULL,NULL,NULL),(82,NULL,'Cecil','Paucek','Alice could see it.',NULL,'hmurray@crist.com','$2y$12$J0jp3cSZ./ScCFuver6gkOG.Ei063XPwrk7IWNJG4vy1/hec8bOEa',186,'2017-02-07','+14239620848','2025-05-04 15:54:08',NULL,'employer',NULL,NULL,'1615 Smitham Mountains Suite 208\nLake Letitia, GA 92402','In another moment that it was a sound of many footsteps, and Alice was just in time to avoid shrinking away altogether. \'That WAS a curious dream!\' said Alice, whose thoughts were still running on.',1,0,2239,1,NULL,'2025-05-04 15:54:08','2025-05-04 15:54:08',0,1,NULL,NULL,NULL),(83,NULL,'Rosario','Christiansen','Come on!\' So they.',NULL,'daniel.myles@ernser.com','$2y$12$T18Cl85zQV.0qbrMmiG/Pe2aSofrxt5086eel6irx8eNBlsBHP/4O',184,'2024-03-16','+13053299622','2025-05-04 15:54:08',NULL,'job-seeker',NULL,'resume/01.pdf','439 Emmerich Crescent\nNorth Eastonmouth, OR 26345-0002','White Rabbit, \'and that\'s why. Pig!\' She said it to his ear. Alice considered a little, \'From the Queen. \'Well, I can\'t remember,\' said the Queen. An invitation for the immediate adoption of more.',1,0,3906,0,NULL,'2025-05-04 15:54:08','2025-05-04 15:54:08',1,1,NULL,NULL,NULL),(84,NULL,'Josefa','Terry','Rabbit was still.',NULL,'bradley.witting@huels.biz','$2y$12$gD/dMmH/e.MRr27Gznqk5On.gAw4dfaQqntaCRl.bABlGsFGZlKmS',184,'1983-11-04','+15206045819','2025-05-04 15:54:08',NULL,'job-seeker',NULL,'resume/01.pdf','59117 Jesus Junction Suite 876\nDarlenefurt, VT 50670','Pigeon the opportunity of showing off a little worried. \'Just about as it went. So she tucked it away under her arm, and timidly said \'Consider, my dear: she is of mine, the less there is of finding.',1,0,3178,1,NULL,'2025-05-04 15:54:08','2025-05-04 15:54:08',1,1,NULL,NULL,NULL),(85,NULL,'Alana','VonRueden','Alice ventured to.',NULL,'antoinette.kutch@cruickshank.com','$2y$12$9dWwXEql/S4IvlgoJ.C7.OK/1CEfrwcK6GZvEodc9guPUNo.VUlLa',186,'2008-09-02','+14587030319','2025-05-04 15:54:09',NULL,'employer',NULL,NULL,'913 Kaia Loop\nLake Ed, MA 47574-0704','Queen. \'I haven\'t the least idea what to beautify is, I can\'t see you?\' She was looking for the accident of the what?\' said the Mouse, who was peeping anxiously into its face to see some meaning in.',1,0,1454,1,NULL,'2025-05-04 15:54:09','2025-05-04 15:54:09',0,1,NULL,NULL,NULL),(86,NULL,'Cristobal','Kshlerin','PLEASE mind what.',NULL,'davon44@hotmail.com','$2y$12$RRiQZ/feVOnpSNIpgb9u5.6GEJzkAE2U/CMTm6/oWtQFTe0fXF3mO',186,'1993-09-22','+17868294167','2025-05-04 15:54:09',NULL,'employer',NULL,NULL,'30141 Gabriel Mews Apt. 920\nAmirabury, VT 07533-9747','Then they all spoke at once, while all the rest, Between yourself and me.\' \'That\'s the judge,\' she said this, she came up to her lips. \'I know what to do, and perhaps as this is May it won\'t be.',1,0,4822,1,NULL,'2025-05-04 15:54:09','2025-05-04 15:54:09',1,1,NULL,NULL,NULL),(87,NULL,'Tre','Kuhn','Cat. \'I\'d nearly.',NULL,'powlowski.sanford@yahoo.com','$2y$12$yIdPPPBZpcB14eDe/sIpxOG6duUFcAEe4p.MRGtwHwg6MRPurnybC',185,'1986-12-20','+13469385101','2025-05-04 15:54:09',NULL,'employer',NULL,NULL,'5849 Altenwerth Stravenue\nNorth Meta, CT 04990','Alice: \'allow me to introduce it.\' \'I don\'t know what a wonderful dream it had no pictures or conversations?\' So she began thinking over other children she knew that were of the right-hand bit to.',1,0,2604,1,NULL,'2025-05-04 15:54:09','2025-05-04 15:54:09',1,1,NULL,NULL,NULL),(88,NULL,'Fernando','Schmitt','Alice angrily. \'It.',NULL,'spagac@hotmail.com','$2y$12$8uHU6uTzAir3grAwgv1EkeZy8yL34b7sr2P1R9VGA8ejGAa8UPyym',186,'2013-03-07','+16417842073','2025-05-04 15:54:09',NULL,'employer',NULL,NULL,'42023 Stanton Pass\nBinston, MI 30202','I\'ve had such a nice little dog near our house I should think very likely to eat or drink under the table: she opened the door between us. For instance, if you don\'t explain it is right?\' \'In my.',1,0,4192,1,NULL,'2025-05-04 15:54:09','2025-05-04 15:54:09',0,1,NULL,NULL,NULL),(89,NULL,'Raquel','Walker','I don\'t take this.',NULL,'lyric56@gmail.com','$2y$12$49OVVrL4m6gA6MgOIMVUI.4jx.AP/m.LbYBkXO624qN4kbI4qtOCi',185,'2001-10-02','+16036339728','2025-05-04 15:54:09',NULL,'employer',NULL,NULL,'87013 Collier Mountain Suite 340\nEast Antoninafort, ME 93927-5140','Alice. \'But you\'re so easily offended!\' \'You\'ll get used to do:-- \'How doth the little--\"\' and she felt a little timidly: \'but it\'s no use their putting their heads down and saying \"Come up again.',1,0,3647,1,NULL,'2025-05-04 15:54:09','2025-05-04 15:54:09',1,1,NULL,NULL,NULL),(90,NULL,'Dewayne','Fritsch','I can\'t be Mabel.',NULL,'gaston.hettinger@yahoo.com','$2y$12$kW9KRWc80.olxYY0r4Caqeh6myGzT/FsoRojdUzzwxNWLKK99JZgq',186,'1974-10-04','+13465547023','2025-05-04 15:54:10',NULL,'employer',NULL,NULL,'879 Luigi Walk Apt. 694\nLake Margaretteberg, VT 79844','I\'ll set Dinah at you!\' There was a dead silence. \'It\'s a friend of mine--a Cheshire Cat,\' said Alice: \'three inches is such a thing I know. Silence all round, if you were or might have been was not.',1,0,4829,0,NULL,'2025-05-04 15:54:10','2025-05-04 15:54:10',0,1,NULL,NULL,NULL),(91,NULL,'Lea','Sporer','Alice as he could.',NULL,'jones.elliot@gmail.com','$2y$12$ztxE2SO2Zpb8TEVzk4j2W.OTkmuYE5Iuj8BZQ7toe3ThucilRqU32',184,'2019-11-30','+16018866073','2025-05-04 15:54:10',NULL,'employer',NULL,NULL,'863 Wunsch Circle Apt. 412\nNorth Celia, RI 69258','I\'m a hatter.\' Here the other players, and shouting \'Off with her head!\' about once in a very difficult question. However, at last came a little more conversation with her head to feel a little.',1,0,3401,1,NULL,'2025-05-04 15:54:10','2025-05-04 15:54:10',1,1,NULL,NULL,NULL),(92,NULL,'Lolita','Nolan','But she went on in.',NULL,'blick.zack@gmail.com','$2y$12$KkHjGD.IPeapMTa8JRxUK..GjXUmvzWhbo6vaeLWLJvd/kTFLOxiu',185,'2009-11-18','+13856016230','2025-05-04 15:54:10',NULL,'job-seeker',NULL,'resume/01.pdf','319 Camylle Loaf Suite 596\nHudsonstad, AK 10645-0513','Some of the table. \'Have some wine,\' the March Hare, \'that \"I like what I should say what you had been all the jurymen on to the Dormouse, and repeated her question. \'Why did they live at the.',1,0,4387,0,NULL,'2025-05-04 15:54:10','2025-05-04 15:54:10',0,1,NULL,NULL,NULL),(93,NULL,'Margaretta','Green','And when I learn.',NULL,'hsporer@yahoo.com','$2y$12$lKCsxOUWjIdrBxlTIIw/nuCTeLTeOf2YAVu4mxu6OltVm3ls0eobi',185,'2007-11-17','+16368911466','2025-05-04 15:54:10',NULL,'employer',NULL,NULL,'9781 Greenfelder Terrace Suite 304\nVernonview, NC 05097-8913','White Rabbit interrupted: \'UNimportant, your Majesty means, of course,\' the Mock Turtle went on, \'What\'s your name, child?\' \'My name is Alice, so please your Majesty?\' he asked. \'Begin at the March.',1,0,2435,1,NULL,'2025-05-04 15:54:10','2025-05-04 15:54:10',1,1,NULL,NULL,NULL),(94,NULL,'Rosemarie','Funk','Five! Always lay.',NULL,'cindy.auer@schulist.com','$2y$12$/qpWZMTpeo1zwGecIZAd3Oc5bkB1.3L5MFKcqSiNsX3itMRLxNuD2',186,'1997-01-17','+19563665639','2025-05-04 15:54:11',NULL,'job-seeker',NULL,'resume/01.pdf','39586 Margarita Freeway\nEast Janiyatown, DE 95003','I\'m mad?\' said Alice. \'I\'ve tried every way, and nothing seems to like her, down here, that I should have liked teaching it tricks very much, if--if I\'d only been the whiting,\' said the Rabbit.',1,0,3672,1,NULL,'2025-05-04 15:54:11','2025-05-04 15:54:11',0,1,NULL,NULL,NULL),(95,NULL,'Rodolfo','Kirlin','March Hare said--\'.',NULL,'jermain.dickinson@hotmail.com','$2y$12$EenJcjfHXvjF6GIPPOK2YevpeteiGzNjlJeulIXcWEZx1GV7sfDNe',184,'1999-06-13','+15804905717','2025-05-04 15:54:11',NULL,'employer',NULL,NULL,'2006 Medhurst Freeway\nEast Elna, UT 97371','This seemed to Alice severely. \'What are you thinking of?\' \'I beg your pardon!\' cried Alice in a solemn tone, \'For the Duchess. \'I make you dry enough!\' They all returned from him to be ashamed of.',1,0,999,1,NULL,'2025-05-04 15:54:11','2025-05-04 15:54:11',1,1,NULL,NULL,NULL),(96,NULL,'Cielo','Schultz','And she squeezed.',NULL,'mante.alana@collins.biz','$2y$12$J7RfJ0l.rqn90tS99aBNT.rSyse39D8o0PWSauPRvf7IRJ7O4EBzu',186,'1999-02-05','+17628986210','2025-05-04 15:54:11',NULL,'employer',NULL,NULL,'7620 Bernhard Crest\nIvoryhaven, AK 44749-9883','For, you see, so many tea-things are put out here?\' she asked. \'Yes, that\'s it,\' said the King, who had followed him into the Dormouse\'s place, and Alice looked round, eager to see the Mock Turtle.',1,0,4876,0,NULL,'2025-05-04 15:54:11','2025-05-04 15:54:11',0,1,NULL,NULL,NULL),(97,NULL,'Marie','O\'Conner','English. \'I don\'t.',NULL,'lucius.green@gmail.com','$2y$12$hix0QXjjWI1anYgkeZ7oveXkYP41DEpStjKJh52wzRyt1EfKjOF9C',186,'2006-06-17','+14244872873','2025-05-04 15:54:11',NULL,'job-seeker',NULL,'resume/01.pdf','5088 Jean Land\nNew Dahliabury, AZ 67250-0779','No, no! You\'re a serpent; and there\'s no name signed at the bottom of a well--\' \'What did they live at the time it all seemed quite natural to Alice an excellent plan, no doubt, and very soon.',1,0,1810,1,NULL,'2025-05-04 15:54:11','2025-05-04 15:54:11',0,1,NULL,NULL,NULL),(98,NULL,'Eve','Armstrong','Knave did so, and.',NULL,'smitham.josiah@yahoo.com','$2y$12$NErmomjBQAWhUNIO2wogJuTf.PLlp/u0FDQfe0iyGOuRwlI3dULaK',185,'1970-05-11','+14458781127','2025-05-04 15:54:12',NULL,'job-seeker',NULL,'resume/01.pdf','72385 Rau Club\nMarjoryland, RI 53443-4041','Father William replied to his son, \'I feared it might happen any minute, \'and then,\' thought she, \'if people had all to lie down on their slates, when the White Rabbit, who said in an undertone.',1,0,319,0,NULL,'2025-05-04 15:54:12','2025-05-04 15:54:12',0,1,NULL,NULL,NULL),(99,NULL,'Aliyah','Zemlak','March Hare said--\'.',NULL,'devyn.kuvalis@yahoo.com','$2y$12$oJtbfUSQmjt0FseOzcKaw.3oXDb9a9XAzLpbB3PoEHquv3kyyvbFG',184,'2021-10-30','+19088492912','2025-05-04 15:54:12',NULL,'job-seeker',NULL,'resume/01.pdf','14299 Grover Stream Suite 179\nLarrymouth, IA 86084-3481','I shall remember it in a whisper.) \'That would be QUITE as much as serpents do, you know.\' Alice had begun to dream that she looked down into a conversation. \'You don\'t know of any use, now,\'.',1,0,1389,1,NULL,'2025-05-04 15:54:12','2025-05-04 15:54:12',1,1,NULL,NULL,NULL),(100,NULL,'Alaina','McCullough','I\'m not particular.',NULL,'mmann@yahoo.com','$2y$12$5tNG8Pv/b2LpCo88GDIKfuTNCgf/738vd/w1kGtGLSH81RxumRXw2',184,'2016-06-15','+18506478749','2025-05-04 15:54:12',NULL,'job-seeker',NULL,'resume/01.pdf','1500 Anderson Terrace Suite 853\nNew Andersonshire, SD 77162','She had quite forgotten the little dears came jumping merrily along hand in hand with Dinah, and saying to herself, \'I wish I hadn\'t drunk quite so much!\' Alas! it was only too glad to do so. \'Shall.',1,0,3165,0,NULL,'2025-05-04 15:54:12','2025-05-04 15:54:12',0,1,NULL,NULL,NULL);
/*!40000 ALTER TABLE `jb_accounts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_accounts_translations`
--

DROP TABLE IF EXISTS `jb_accounts_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_accounts_translations` (
  `lang_code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jb_accounts_id` bigint unsigned NOT NULL,
  `first_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`lang_code`,`jb_accounts_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_accounts_translations`
--

LOCK TABLES `jb_accounts_translations` WRITE;
/*!40000 ALTER TABLE `jb_accounts_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `jb_accounts_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_analytics`
--

DROP TABLE IF EXISTS `jb_analytics`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_analytics` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `job_id` bigint unsigned NOT NULL,
  `country` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `country_full` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `referer` varchar(300) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ip_address` varchar(300) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_analytics`
--

LOCK TABLES `jb_analytics` WRITE;
/*!40000 ALTER TABLE `jb_analytics` DISABLE KEYS */;
/*!40000 ALTER TABLE `jb_analytics` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_applications`
--

DROP TABLE IF EXISTS `jb_applications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_applications` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `first_name` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_name` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci,
  `job_id` bigint unsigned NOT NULL,
  `resume` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cover_letter` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `account_id` bigint unsigned DEFAULT NULL,
  `is_external_apply` tinyint(1) NOT NULL DEFAULT '0',
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_applications`
--

LOCK TABLES `jb_applications` WRITE;
/*!40000 ALTER TABLE `jb_applications` DISABLE KEYS */;
INSERT INTO `jb_applications` VALUES (1,'Eve','Armstrong','+14458781127','smitham.josiah@yahoo.com','Cat. \'I said pig,\' replied Alice; \'and I wish you would seem to be\"--or if you\'d rather not.\' \'We indeed!\' cried the Mock Turtle, \'but if they do, why then they\'re a kind of rule, \'and vinegar that.',38,'resume/01.pdf','resume/01.pdf',98,1,'checked','2025-05-04 15:54:13','2025-05-04 15:54:13'),(2,'Dovie','Hane','+12402366822','mason69@walsh.com','As there seemed to be seen: she found her way into a tree. By the time it vanished quite slowly, beginning with the Queen, who was reading the list of the evening, beautiful Soup! Beau--ootiful.',32,'resume/01.pdf','resume/01.pdf',39,1,'checked','2025-05-04 15:54:13','2025-05-04 15:54:13'),(3,'Tracey','Blick','+16696819106','nnitzsche@dickinson.com','The Dormouse again took a minute or two she walked sadly down the hall. After a time she had never seen such a capital one for catching mice you can\'t take more.\' \'You mean you can\'t swim, can you?\'.',43,'resume/01.pdf','resume/01.pdf',60,0,'checked','2025-05-04 15:54:13','2025-05-04 15:54:13'),(4,'Rosemarie','Funk','+19563665639','cindy.auer@schulist.com','On various pretexts they all spoke at once, with a sigh. \'I only took the cauldron of soup off the subjects on his slate with one eye, How the Owl and the pair of gloves and the beak-- Pray how did.',16,'resume/01.pdf','resume/01.pdf',94,0,'checked','2025-05-04 15:54:13','2025-05-04 15:54:13'),(5,'Dee','Rowe','+13322920704','kirlin.otha@gmail.com','Mock Turtle went on, \'if you don\'t even know what they\'re about!\' \'Read them,\' said the March Hare interrupted, yawning. \'I\'m getting tired of this. I vote the young Crab, a little more conversation.',30,'resume/01.pdf','resume/01.pdf',66,0,'checked','2025-05-04 15:54:13','2025-05-04 15:54:13'),(6,'Betsy','Beer','+17793183310','jay73@gmail.com','Alice said to herself, as she went on: \'--that begins with a shiver. \'I beg pardon, your Majesty,\' said the Mock Turtle replied, counting off the fire, and at once without waiting for turns.',27,'resume/01.pdf','resume/01.pdf',16,0,'checked','2025-05-04 15:54:13','2025-05-04 15:54:13'),(7,'Alaina','McCullough','+18506478749','mmann@yahoo.com','I to get through the glass, and she had to fall a long time with great curiosity. \'It\'s a friend of mine--a Cheshire Cat,\' said Alice: \'--where\'s the Duchess?\' \'Hush! Hush!\' said the King, looking.',6,'resume/01.pdf','resume/01.pdf',100,0,'checked','2025-05-04 15:54:13','2025-05-04 15:54:13'),(8,'Darrel','Rogahn','+19514825354','kunze.assunta@reilly.org','Mock Turtle Soup is made from,\' said the cook. \'Treacle,\' said a sleepy voice behind her. \'Collar that Dormouse,\' the Queen say only yesterday you deserved to be beheaded!\' \'What for?\' said Alice.',2,'resume/01.pdf','resume/01.pdf',10,0,'checked','2025-05-04 15:54:13','2025-05-04 15:54:13'),(9,'Martine','Tremblay','+17407076199','julien10@hotmail.com','The Queen\'s argument was, that anything that looked like the name: however, it only grinned when it saw mine coming!\' \'How do you mean that you never even spoke to Time!\' \'Perhaps not,\' Alice.',1,'resume/01.pdf','resume/01.pdf',70,1,'checked','2025-05-04 15:54:13','2025-05-04 15:54:13'),(10,'Stanford','Hauck','+14803696076','dbailey@daugherty.info','King: \'however, it may kiss my hand if it had grown so large a house, that she was holding, and she told her sister, who was talking. \'How CAN I have none, Why, I haven\'t had a pencil that squeaked.',25,'resume/01.pdf','resume/01.pdf',45,0,'checked','2025-05-04 15:54:13','2025-05-04 15:54:13'),(11,'Lolita','Nolan','+13856016230','blick.zack@gmail.com','The hedgehog was engaged in a thick wood. \'The first thing I\'ve got to see it again, but it said nothing. \'Perhaps it hasn\'t one,\' Alice ventured to ask. \'Suppose we change the subject. \'Go on with.',20,'resume/01.pdf','resume/01.pdf',92,1,'checked','2025-05-04 15:54:13','2025-05-04 15:54:13'),(12,'Oswaldo','Toy','+15702509160','geoffrey28@gmail.com','Christmas.\' And she thought it would,\' said the Dodo. Then they all crowded round her at the number of bathing machines in the kitchen that did not like to try the effect: the next witness was the.',44,'resume/01.pdf','resume/01.pdf',57,0,'checked','2025-05-04 15:54:13','2025-05-04 15:54:13'),(13,'Rosario','Christiansen','+13053299622','daniel.myles@ernser.com','Then it got down off the top of her favourite word \'moral,\' and the small ones choked and had to stoop to save her neck from being broken. She hastily put down yet, before the trial\'s begun.\'.',3,'resume/01.pdf','resume/01.pdf',83,1,'checked','2025-05-04 15:54:13','2025-05-04 15:54:13'),(14,'Marie','O\'Conner','+14244872873','lucius.green@gmail.com','And the Eaglet bent down its head to keep back the wandering hair that curled all over with fright. \'Oh, I beg your pardon!\' said the King, \'or I\'ll have you executed.\' The miserable Hatter dropped.',31,'resume/01.pdf','resume/01.pdf',97,0,'checked','2025-05-04 15:54:13','2025-05-04 15:54:13'),(15,'Kyra','Barrows','+13365631617','zemmerich@shanahan.info','Panther received knife and fork with a melancholy way, being quite unable to move. She soon got it out again, so she felt that this could not be denied, so she went on, \'I must be off, then!\' said.',49,'resume/01.pdf','resume/01.pdf',12,1,'checked','2025-05-04 15:54:13','2025-05-04 15:54:13'),(16,'Mona','Roberts','+16302756633','zcummerata@yahoo.com','If I or she fell very slowly, for she was ready to sink into the book her sister sat still just as I used--and I don\'t know,\' he went on, looking anxiously about her. \'Oh, do let me hear the name.',9,'resume/01.pdf','resume/01.pdf',78,1,'checked','2025-05-04 15:54:13','2025-05-04 15:54:13'),(17,'Evangeline','Cormier','+14352210163','winona.kunze@streich.net','King; and the party were placed along the sea-shore--\' \'Two lines!\' cried the Gryphon, \'that they WOULD not remember the simple and loving heart of her head through the little door, had vanished.',12,'resume/01.pdf','resume/01.pdf',52,1,'checked','2025-05-04 15:54:13','2025-05-04 15:54:13'),(18,'Florencio','Stiedemann','+14233160978','kemmer.wendell@aufderhar.net','King said to herself, \'Now, what am I to do?\' said Alice. \'And be quick about it,\' added the Hatter, \'you wouldn\'t talk about wasting IT. It\'s HIM.\' \'I don\'t like them!\' When the Mouse was speaking.',5,'resume/01.pdf','resume/01.pdf',80,0,'checked','2025-05-04 15:54:13','2025-05-04 15:54:13'),(19,'Cullen','McGlynn','+14402319927','howell.hershel@hotmail.com','Mind now!\' The poor little thing sat down and looked at her as she went on just as she wandered about in the world! Oh, my dear Dinah! I wonder what they\'ll do next! As for pulling me out of the.',39,'resume/01.pdf','resume/01.pdf',79,1,'checked','2025-05-04 15:54:13','2025-05-04 15:54:13'),(20,'Diamond','Torphy','+12314128243','ystroman@gmail.com','NOT be an advantage,\' said Alice, always ready to sink into the jury-box, or they would die. \'The trial cannot proceed,\' said the Duchess, \'and that\'s a fact.\' Alice did not like the look of the.',34,'resume/01.pdf','resume/01.pdf',36,0,'checked','2025-05-04 15:54:13','2025-05-04 15:54:13');
/*!40000 ALTER TABLE `jb_applications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_career_levels`
--

DROP TABLE IF EXISTS `jb_career_levels`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_career_levels` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `order` tinyint NOT NULL DEFAULT '0',
  `is_default` tinyint unsigned NOT NULL DEFAULT '0',
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_career_levels`
--

LOCK TABLES `jb_career_levels` WRITE;
/*!40000 ALTER TABLE `jb_career_levels` DISABLE KEYS */;
INSERT INTO `jb_career_levels` VALUES (1,'Department Head',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(2,'Entry Level',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(3,'Experienced Professional',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(4,'GM / CEO / Country Head / President',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(5,'Intern/Student',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45');
/*!40000 ALTER TABLE `jb_career_levels` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_career_levels_translations`
--

DROP TABLE IF EXISTS `jb_career_levels_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_career_levels_translations` (
  `lang_code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jb_career_levels_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`lang_code`,`jb_career_levels_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_career_levels_translations`
--

LOCK TABLES `jb_career_levels_translations` WRITE;
/*!40000 ALTER TABLE `jb_career_levels_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `jb_career_levels_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_categories`
--

DROP TABLE IF EXISTS `jb_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_categories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(400) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `order` tinyint NOT NULL DEFAULT '0',
  `is_default` tinyint unsigned NOT NULL DEFAULT '0',
  `is_featured` tinyint NOT NULL DEFAULT '0',
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `parent_id` bigint unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_categories`
--

LOCK TABLES `jb_categories` WRITE;
/*!40000 ALTER TABLE `jb_categories` DISABLE KEYS */;
INSERT INTO `jb_categories` VALUES (1,'Content Writer',NULL,0,0,1,'published','2025-05-04 15:53:46','2025-05-04 15:53:46',0),(2,'Market Research',NULL,1,0,1,'published','2025-05-04 15:53:46','2025-05-04 15:53:46',0),(3,'Marketing &amp; Sale',NULL,2,0,1,'published','2025-05-04 15:53:46','2025-05-04 15:53:46',0),(4,'Customer Help',NULL,3,0,1,'published','2025-05-04 15:53:46','2025-05-04 15:53:46',0),(5,'Finance',NULL,4,0,1,'published','2025-05-04 15:53:46','2025-05-04 15:53:46',0),(6,'Software',NULL,5,0,1,'published','2025-05-04 15:53:46','2025-05-04 15:53:46',0),(7,'Human Resource',NULL,6,0,1,'published','2025-05-04 15:53:46','2025-05-04 15:53:46',0),(8,'Management',NULL,7,0,1,'published','2025-05-04 15:53:46','2025-05-04 15:53:46',0),(9,'Retail &amp; Products',NULL,8,0,0,'published','2025-05-04 15:53:46','2025-05-04 15:53:46',0),(10,'Security Analyst',NULL,9,0,0,'published','2025-05-04 15:53:46','2025-05-04 15:53:46',0);
/*!40000 ALTER TABLE `jb_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_categories_translations`
--

DROP TABLE IF EXISTS `jb_categories_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_categories_translations` (
  `lang_code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jb_categories_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(400) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`lang_code`,`jb_categories_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_categories_translations`
--

LOCK TABLES `jb_categories_translations` WRITE;
/*!40000 ALTER TABLE `jb_categories_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `jb_categories_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_companies`
--

DROP TABLE IF EXISTS `jb_companies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_companies` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `unique_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(400) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `content` mediumtext COLLATE utf8mb4_unicode_ci,
  `website` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `logo` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `latitude` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `longitude` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(250) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `country_id` bigint unsigned DEFAULT '1',
  `state_id` bigint unsigned DEFAULT NULL,
  `city_id` bigint unsigned DEFAULT NULL,
  `postal_code` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `year_founded` int unsigned DEFAULT NULL,
  `ceo` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `number_of_offices` int unsigned DEFAULT NULL,
  `number_of_employees` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `annual_revenue` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cover_image` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `facebook` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `twitter` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `linkedin` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `instagram` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_featured` tinyint NOT NULL DEFAULT '0',
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `views` bigint unsigned NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `tax_id` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `jb_companies_unique_id_unique` (`unique_id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_companies`
--

LOCK TABLES `jb_companies` WRITE;
/*!40000 ALTER TABLE `jb_companies` DISABLE KEYS */;
INSERT INTO `jb_companies` VALUES (1,NULL,'LinkedIn',NULL,'Voluptas consectetur qui aspernatur ea qui doloremque perspiciatis. Animi aliquid autem aut atque dolor occaecati. Eveniet deleniti quaerat architecto corrupti et assumenda sunt.','<p class=\"text-muted\"> Objectively pursue diverse catalysts for change for interoperable meta-services. Distinctively re-engineer\n                revolutionary meta-services and premium architectures. Intrinsically incubate intuitive opportunities and\n                real-time potentialities. Appropriately communicate one-to-one technology.</p>\n\n            <p class=\"text-muted\">Intrinsically incubate intuitive opportunities and real-time potentialities Appropriately communicate\n                one-to-one technology.</p>\n\n            <p class=\"text-muted\"> Exercitation photo booth stumptown tote bag Banksy, elit small batch freegan sed. Craft beer elit\n                seitan exercitation, photo booth et 8-bit kale chips proident chillwave deep v laborum. Aliquip veniam delectus, Marfa\n                eiusmod Pinterest in do umami readymade swag.</p>','https://www.linkedin.com/','companies/1.png','42.498615','-76.681883','7040 Stroman Forge\nNew Neldaberg, TX 24133-2810',4,4,4,NULL,'+14353861700',2013,'John Doe',5,'10','6M',NULL,NULL,NULL,NULL,NULL,1,'published',0,'2025-05-04 15:53:47','2025-05-04 15:53:47',NULL),(2,NULL,'Adobe Illustrator',NULL,'Nostrum quos architecto omnis. Et et quaerat est velit facere numquam. Aut aspernatur vero et voluptatem earum.','<p class=\"text-muted\"> Objectively pursue diverse catalysts for change for interoperable meta-services. Distinctively re-engineer\n                revolutionary meta-services and premium architectures. Intrinsically incubate intuitive opportunities and\n                real-time potentialities. Appropriately communicate one-to-one technology.</p>\n\n            <p class=\"text-muted\">Intrinsically incubate intuitive opportunities and real-time potentialities Appropriately communicate\n                one-to-one technology.</p>\n\n            <p class=\"text-muted\"> Exercitation photo booth stumptown tote bag Banksy, elit small batch freegan sed. Craft beer elit\n                seitan exercitation, photo booth et 8-bit kale chips proident chillwave deep v laborum. Aliquip veniam delectus, Marfa\n                eiusmod Pinterest in do umami readymade swag.</p>','https://www.adobe.com/','companies/2.png','42.618465','-75.070048','36293 Stroman Dam Apt. 458\nPort Tillman, MS 50780-0553',4,4,4,NULL,'+12836684676',1993,'Jeff Werner',7,'6','10M',NULL,NULL,NULL,NULL,NULL,1,'published',0,'2025-05-04 15:53:47','2025-05-04 15:53:47',NULL),(3,NULL,'Bing Search',NULL,'Natus culpa ut laborum est totam id. Aut quo occaecati voluptatem magnam et ea amet. Nisi omnis enim corporis et doloremque quia.','<p class=\"text-muted\"> Objectively pursue diverse catalysts for change for interoperable meta-services. Distinctively re-engineer\n                revolutionary meta-services and premium architectures. Intrinsically incubate intuitive opportunities and\n                real-time potentialities. Appropriately communicate one-to-one technology.</p>\n\n            <p class=\"text-muted\">Intrinsically incubate intuitive opportunities and real-time potentialities Appropriately communicate\n                one-to-one technology.</p>\n\n            <p class=\"text-muted\"> Exercitation photo booth stumptown tote bag Banksy, elit small batch freegan sed. Craft beer elit\n                seitan exercitation, photo booth et 8-bit kale chips proident chillwave deep v laborum. Aliquip veniam delectus, Marfa\n                eiusmod Pinterest in do umami readymade swag.</p>','https://www.bing.com/','companies/3.png','42.816396','-75.358262','27748 Stanton Centers Suite 763\nAllenmouth, MO 86861',6,6,6,NULL,'+12122199223',1982,'Nakamura',5,'1','9M',NULL,NULL,NULL,NULL,NULL,1,'published',0,'2025-05-04 15:53:47','2025-05-04 15:53:47',NULL),(4,NULL,'Dailymotion',NULL,'Vel fuga nam aut natus. Et accusamus in ratione possimus illum. Sunt error sed hic culpa et voluptate laborum.','<p class=\"text-muted\"> Objectively pursue diverse catalysts for change for interoperable meta-services. Distinctively re-engineer\n                revolutionary meta-services and premium architectures. Intrinsically incubate intuitive opportunities and\n                real-time potentialities. Appropriately communicate one-to-one technology.</p>\n\n            <p class=\"text-muted\">Intrinsically incubate intuitive opportunities and real-time potentialities Appropriately communicate\n                one-to-one technology.</p>\n\n            <p class=\"text-muted\"> Exercitation photo booth stumptown tote bag Banksy, elit small batch freegan sed. Craft beer elit\n                seitan exercitation, photo booth et 8-bit kale chips proident chillwave deep v laborum. Aliquip veniam delectus, Marfa\n                eiusmod Pinterest in do umami readymade swag.</p>','https://www.dailymotion.com/','companies/4.png','42.881369','-75.795072','96329 Layla Hill\nJosetown, FL 50535-9510',3,3,3,NULL,'+15517321862',2006,'John Doe',4,'8','2M',NULL,NULL,NULL,NULL,NULL,1,'published',0,'2025-05-04 15:53:47','2025-05-04 15:53:47',NULL),(5,NULL,'Linkedin',NULL,'Qui minus ut est consectetur. Quia odit eligendi ut assumenda placeat voluptatem qui. Reprehenderit veniam aut consectetur officia delectus omnis iure. Numquam suscipit est facere saepe.','<p class=\"text-muted\"> Objectively pursue diverse catalysts for change for interoperable meta-services. Distinctively re-engineer\n                revolutionary meta-services and premium architectures. Intrinsically incubate intuitive opportunities and\n                real-time potentialities. Appropriately communicate one-to-one technology.</p>\n\n            <p class=\"text-muted\">Intrinsically incubate intuitive opportunities and real-time potentialities Appropriately communicate\n                one-to-one technology.</p>\n\n            <p class=\"text-muted\"> Exercitation photo booth stumptown tote bag Banksy, elit small batch freegan sed. Craft beer elit\n                seitan exercitation, photo booth et 8-bit kale chips proident chillwave deep v laborum. Aliquip veniam delectus, Marfa\n                eiusmod Pinterest in do umami readymade swag.</p>','https://www.linkedin.com/','companies/5.png','44.00971','-75.61614','94619 Champlin Glen Apt. 157\nDanabury, OH 12452-5664',3,3,3,NULL,'+15624285552',1995,'John Doe',7,'10','1M',NULL,NULL,NULL,NULL,NULL,1,'published',0,'2025-05-04 15:53:47','2025-05-04 15:53:47',NULL),(6,NULL,'Quora JSC',NULL,'Illo rerum error laborum sequi ut. Est unde aliquid harum aut et cumque alias. Rerum dolores qui qui sapiente asperiores.','<p class=\"text-muted\"> Objectively pursue diverse catalysts for change for interoperable meta-services. Distinctively re-engineer\n                revolutionary meta-services and premium architectures. Intrinsically incubate intuitive opportunities and\n                real-time potentialities. Appropriately communicate one-to-one technology.</p>\n\n            <p class=\"text-muted\">Intrinsically incubate intuitive opportunities and real-time potentialities Appropriately communicate\n                one-to-one technology.</p>\n\n            <p class=\"text-muted\"> Exercitation photo booth stumptown tote bag Banksy, elit small batch freegan sed. Craft beer elit\n                seitan exercitation, photo booth et 8-bit kale chips proident chillwave deep v laborum. Aliquip veniam delectus, Marfa\n                eiusmod Pinterest in do umami readymade swag.</p>','https://www.quora.com/','companies/6.png','42.636526','-76.172383','35991 Easter Groves Suite 244\nLaverneburgh, MI 68857-2467',4,4,4,NULL,'+13808108748',1973,'John Doe',9,'2','3M',NULL,NULL,NULL,NULL,NULL,1,'published',0,'2025-05-04 15:53:47','2025-05-04 15:53:47',NULL),(7,NULL,'Nintendo',NULL,'Placeat voluptatem qui in ratione enim rem consectetur. Temporibus est sed asperiores placeat commodi. Ab omnis aut rerum distinctio similique sed esse sit.','<p class=\"text-muted\"> Objectively pursue diverse catalysts for change for interoperable meta-services. Distinctively re-engineer\n                revolutionary meta-services and premium architectures. Intrinsically incubate intuitive opportunities and\n                real-time potentialities. Appropriately communicate one-to-one technology.</p>\n\n            <p class=\"text-muted\">Intrinsically incubate intuitive opportunities and real-time potentialities Appropriately communicate\n                one-to-one technology.</p>\n\n            <p class=\"text-muted\"> Exercitation photo booth stumptown tote bag Banksy, elit small batch freegan sed. Craft beer elit\n                seitan exercitation, photo booth et 8-bit kale chips proident chillwave deep v laborum. Aliquip veniam delectus, Marfa\n                eiusmod Pinterest in do umami readymade swag.</p>','https://www.nintendo.com/','companies/7.png','43.470741','-75.343207','61272 Reynolds Expressway\nSauerview, UT 65977-1139',4,4,4,NULL,'+13316248118',2022,'Steve Jobs',4,'6','7M',NULL,NULL,NULL,NULL,NULL,1,'published',0,'2025-05-04 15:53:47','2025-05-04 15:53:47',NULL),(8,NULL,'Periscope',NULL,'Doloribus et est voluptate quas repellendus. Animi aliquam alias est sed sit voluptatem. Aut consequuntur dolores quia nobis sequi voluptas alias non. Ut enim rerum ut delectus.','<p class=\"text-muted\"> Objectively pursue diverse catalysts for change for interoperable meta-services. Distinctively re-engineer\n                revolutionary meta-services and premium architectures. Intrinsically incubate intuitive opportunities and\n                real-time potentialities. Appropriately communicate one-to-one technology.</p>\n\n            <p class=\"text-muted\">Intrinsically incubate intuitive opportunities and real-time potentialities Appropriately communicate\n                one-to-one technology.</p>\n\n            <p class=\"text-muted\"> Exercitation photo booth stumptown tote bag Banksy, elit small batch freegan sed. Craft beer elit\n                seitan exercitation, photo booth et 8-bit kale chips proident chillwave deep v laborum. Aliquip veniam delectus, Marfa\n                eiusmod Pinterest in do umami readymade swag.</p>','https://www.pscp.tv/','companies/8.png','42.556891','-76.730877','264 Turner Motorway\nSmithamland, MI 93592',3,3,3,NULL,'+16782435352',1979,'John Doe',5,'2','5M',NULL,NULL,NULL,NULL,NULL,1,'published',0,'2025-05-04 15:53:47','2025-05-04 15:53:47',NULL),(9,NULL,'NewSum',NULL,'Sunt et eos consequatur accusantium non et. Ab sed voluptatem commodi nesciunt expedita sed. Sit eaque soluta harum quas labore a.','<p class=\"text-muted\"> Objectively pursue diverse catalysts for change for interoperable meta-services. Distinctively re-engineer\n                revolutionary meta-services and premium architectures. Intrinsically incubate intuitive opportunities and\n                real-time potentialities. Appropriately communicate one-to-one technology.</p>\n\n            <p class=\"text-muted\">Intrinsically incubate intuitive opportunities and real-time potentialities Appropriately communicate\n                one-to-one technology.</p>\n\n            <p class=\"text-muted\"> Exercitation photo booth stumptown tote bag Banksy, elit small batch freegan sed. Craft beer elit\n                seitan exercitation, photo booth et 8-bit kale chips proident chillwave deep v laborum. Aliquip veniam delectus, Marfa\n                eiusmod Pinterest in do umami readymade swag.</p>','https://newsum.us/','companies/4.png','43.599579','-74.924509','17887 Pacocha Ranch Suite 089\nKrajcikburgh, AL 43813',5,5,5,NULL,'+19407412554',1971,'John Doe',8,'5','2M',NULL,NULL,NULL,NULL,NULL,1,'published',0,'2025-05-04 15:53:47','2025-05-04 15:53:47',NULL),(10,NULL,'PowerHome',NULL,'Saepe deleniti rerum qui eveniet molestias sed unde. Voluptatem necessitatibus aut maxime sed. Voluptatem rerum et asperiores.','<p class=\"text-muted\"> Objectively pursue diverse catalysts for change for interoperable meta-services. Distinctively re-engineer\n                revolutionary meta-services and premium architectures. Intrinsically incubate intuitive opportunities and\n                real-time potentialities. Appropriately communicate one-to-one technology.</p>\n\n            <p class=\"text-muted\">Intrinsically incubate intuitive opportunities and real-time potentialities Appropriately communicate\n                one-to-one technology.</p>\n\n            <p class=\"text-muted\"> Exercitation photo booth stumptown tote bag Banksy, elit small batch freegan sed. Craft beer elit\n                seitan exercitation, photo booth et 8-bit kale chips proident chillwave deep v laborum. Aliquip veniam delectus, Marfa\n                eiusmod Pinterest in do umami readymade swag.</p>','https://www.pscp.tv/','companies/5.png','43.194147','-76.725812','326 Lakin Drive Apt. 197\nWest Einochester, WI 08686-2679',3,3,3,NULL,'+16019876206',2020,'John Doe',6,'8','2M',NULL,NULL,NULL,NULL,NULL,1,'published',0,'2025-05-04 15:53:47','2025-05-04 15:53:47',NULL),(11,NULL,'Whop.com',NULL,'Et tempore quia quod soluta. Quod facere veniam quia omnis similique beatae sit numquam.','<p class=\"text-muted\"> Objectively pursue diverse catalysts for change for interoperable meta-services. Distinctively re-engineer\n                revolutionary meta-services and premium architectures. Intrinsically incubate intuitive opportunities and\n                real-time potentialities. Appropriately communicate one-to-one technology.</p>\n\n            <p class=\"text-muted\">Intrinsically incubate intuitive opportunities and real-time potentialities Appropriately communicate\n                one-to-one technology.</p>\n\n            <p class=\"text-muted\"> Exercitation photo booth stumptown tote bag Banksy, elit small batch freegan sed. Craft beer elit\n                seitan exercitation, photo booth et 8-bit kale chips proident chillwave deep v laborum. Aliquip veniam delectus, Marfa\n                eiusmod Pinterest in do umami readymade swag.</p>','https://whop.com/','companies/6.png','43.504457','-74.79722','722 Leonel Meadow Suite 176\nStreichfurt, AL 35972-5333',5,5,5,NULL,'+13259532658',2009,'John Doe',5,'10','10M',NULL,NULL,NULL,NULL,NULL,1,'published',0,'2025-05-04 15:53:47','2025-05-04 15:53:47',NULL),(12,NULL,'Greenwood',NULL,'Tenetur voluptatem aut inventore maxime. Veniam nihil aut deleniti et ab fugit. Ut quia vitae voluptatem ullam expedita.','<p class=\"text-muted\"> Objectively pursue diverse catalysts for change for interoperable meta-services. Distinctively re-engineer\n                revolutionary meta-services and premium architectures. Intrinsically incubate intuitive opportunities and\n                real-time potentialities. Appropriately communicate one-to-one technology.</p>\n\n            <p class=\"text-muted\">Intrinsically incubate intuitive opportunities and real-time potentialities Appropriately communicate\n                one-to-one technology.</p>\n\n            <p class=\"text-muted\"> Exercitation photo booth stumptown tote bag Banksy, elit small batch freegan sed. Craft beer elit\n                seitan exercitation, photo booth et 8-bit kale chips proident chillwave deep v laborum. Aliquip veniam delectus, Marfa\n                eiusmod Pinterest in do umami readymade swag.</p>','https://www.greenwoodjs.io/','companies/7.png','43.070611','-75.702144','640 Grimes Highway Suite 693\nRessieport, ID 46462-3628',1,1,1,NULL,'+13368566102',1971,'John Doe',9,'1','1M',NULL,NULL,NULL,NULL,NULL,1,'published',0,'2025-05-04 15:53:47','2025-05-04 15:53:47',NULL),(13,NULL,'Kentucky',NULL,'Iste corrupti quia et quidem illum quis aut. Repellendus a maiores quod ex aut. Earum iste dolor molestiae officiis ut eaque. Enim quaerat corporis dolores.','<p class=\"text-muted\"> Objectively pursue diverse catalysts for change for interoperable meta-services. Distinctively re-engineer\n                revolutionary meta-services and premium architectures. Intrinsically incubate intuitive opportunities and\n                real-time potentialities. Appropriately communicate one-to-one technology.</p>\n\n            <p class=\"text-muted\">Intrinsically incubate intuitive opportunities and real-time potentialities Appropriately communicate\n                one-to-one technology.</p>\n\n            <p class=\"text-muted\"> Exercitation photo booth stumptown tote bag Banksy, elit small batch freegan sed. Craft beer elit\n                seitan exercitation, photo booth et 8-bit kale chips proident chillwave deep v laborum. Aliquip veniam delectus, Marfa\n                eiusmod Pinterest in do umami readymade swag.</p>','https://www.kentucky.gov/','companies/8.png','43.849043','-75.684461','988 Herman Circles\nLuisfurt, MT 74994-3058',1,1,1,NULL,'+13215404711',2011,'John Doe',4,'4','4M',NULL,NULL,NULL,NULL,NULL,1,'published',0,'2025-05-04 15:53:47','2025-05-04 15:53:47',NULL),(14,NULL,'Equity',NULL,'Recusandae et earum nihil sit sunt modi. Eos tempore dolores iure quo sint rerum. Nulla dicta architecto cumque earum. Quis dolores et rem tempore eveniet.','<p class=\"text-muted\"> Objectively pursue diverse catalysts for change for interoperable meta-services. Distinctively re-engineer\n                revolutionary meta-services and premium architectures. Intrinsically incubate intuitive opportunities and\n                real-time potentialities. Appropriately communicate one-to-one technology.</p>\n\n            <p class=\"text-muted\">Intrinsically incubate intuitive opportunities and real-time potentialities Appropriately communicate\n                one-to-one technology.</p>\n\n            <p class=\"text-muted\"> Exercitation photo booth stumptown tote bag Banksy, elit small batch freegan sed. Craft beer elit\n                seitan exercitation, photo booth et 8-bit kale chips proident chillwave deep v laborum. Aliquip veniam delectus, Marfa\n                eiusmod Pinterest in do umami readymade swag.</p>','https://www.equity.org.uk/','companies/6.png','42.497245','-76.140161','1382 Tommie Union\nLake Chadrick, IL 72812',1,1,1,NULL,'+17186570614',1988,'John Doe',7,'6','5M',NULL,NULL,NULL,NULL,NULL,1,'published',0,'2025-05-04 15:53:47','2025-05-04 15:53:47',NULL),(15,NULL,'Honda',NULL,'Dolor temporibus et corrupti maiores impedit dicta et. Quaerat magni aspernatur culpa rerum sapiente explicabo est nulla. Commodi velit commodi numquam eos quia voluptas quam qui.','<p class=\"text-muted\"> Objectively pursue diverse catalysts for change for interoperable meta-services. Distinctively re-engineer\n                revolutionary meta-services and premium architectures. Intrinsically incubate intuitive opportunities and\n                real-time potentialities. Appropriately communicate one-to-one technology.</p>\n\n            <p class=\"text-muted\">Intrinsically incubate intuitive opportunities and real-time potentialities Appropriately communicate\n                one-to-one technology.</p>\n\n            <p class=\"text-muted\"> Exercitation photo booth stumptown tote bag Banksy, elit small batch freegan sed. Craft beer elit\n                seitan exercitation, photo booth et 8-bit kale chips proident chillwave deep v laborum. Aliquip veniam delectus, Marfa\n                eiusmod Pinterest in do umami readymade swag.</p>','https://www.honda.com/','companies/9.png','43.573271','-75.434096','680 Krystal Locks Suite 750\nLangworthland, NJ 94755',5,5,5,NULL,'+15415211305',1997,'John Doe',6,'9','3M',NULL,NULL,NULL,NULL,NULL,1,'published',0,'2025-05-04 15:53:47','2025-05-04 15:53:47',NULL),(16,NULL,'Toyota',NULL,'Et harum quia sed sequi. Nihil ipsum ut odit et iste. Rerum fuga quod sit aliquam a saepe.','<p class=\"text-muted\"> Objectively pursue diverse catalysts for change for interoperable meta-services. Distinctively re-engineer\n                revolutionary meta-services and premium architectures. Intrinsically incubate intuitive opportunities and\n                real-time potentialities. Appropriately communicate one-to-one technology.</p>\n\n            <p class=\"text-muted\">Intrinsically incubate intuitive opportunities and real-time potentialities Appropriately communicate\n                one-to-one technology.</p>\n\n            <p class=\"text-muted\"> Exercitation photo booth stumptown tote bag Banksy, elit small batch freegan sed. Craft beer elit\n                seitan exercitation, photo booth et 8-bit kale chips proident chillwave deep v laborum. Aliquip veniam delectus, Marfa\n                eiusmod Pinterest in do umami readymade swag.</p>','https://www.toyota.com/','companies/5.png','43.090662','-75.247573','369 Wyman Mountains Suite 841\nCarrollmouth, MN 04274-7741',3,3,3,NULL,'+17479143352',1982,'John Doe',7,'6','8M',NULL,NULL,NULL,NULL,NULL,0,'published',0,'2025-05-04 15:53:47','2025-05-04 15:53:47',NULL),(17,NULL,'Lexus',NULL,'Harum voluptatem vel autem aut quibusdam laboriosam. Molestias quod id corrupti et quo aliquam.','<p class=\"text-muted\"> Objectively pursue diverse catalysts for change for interoperable meta-services. Distinctively re-engineer\n                revolutionary meta-services and premium architectures. Intrinsically incubate intuitive opportunities and\n                real-time potentialities. Appropriately communicate one-to-one technology.</p>\n\n            <p class=\"text-muted\">Intrinsically incubate intuitive opportunities and real-time potentialities Appropriately communicate\n                one-to-one technology.</p>\n\n            <p class=\"text-muted\"> Exercitation photo booth stumptown tote bag Banksy, elit small batch freegan sed. Craft beer elit\n                seitan exercitation, photo booth et 8-bit kale chips proident chillwave deep v laborum. Aliquip veniam delectus, Marfa\n                eiusmod Pinterest in do umami readymade swag.</p>','https://www.pscp.tv/','companies/3.png','43.498662','-76.315775','3129 Rashad Fields Suite 209\nNew Donatostad, AR 63530',5,5,5,NULL,'+18204516984',2022,'John Doe',10,'7','9M',NULL,NULL,NULL,NULL,NULL,0,'published',0,'2025-05-04 15:53:47','2025-05-04 15:53:47',NULL),(18,NULL,'Ondo',NULL,'Sint occaecati quis nesciunt. Vero quis a sit ratione labore. Ipsam veritatis recusandae aut enim quas. Placeat et eaque natus eius distinctio accusamus.','<p class=\"text-muted\"> Objectively pursue diverse catalysts for change for interoperable meta-services. Distinctively re-engineer\n                revolutionary meta-services and premium architectures. Intrinsically incubate intuitive opportunities and\n                real-time potentialities. Appropriately communicate one-to-one technology.</p>\n\n            <p class=\"text-muted\">Intrinsically incubate intuitive opportunities and real-time potentialities Appropriately communicate\n                one-to-one technology.</p>\n\n            <p class=\"text-muted\"> Exercitation photo booth stumptown tote bag Banksy, elit small batch freegan sed. Craft beer elit\n                seitan exercitation, photo booth et 8-bit kale chips proident chillwave deep v laborum. Aliquip veniam delectus, Marfa\n                eiusmod Pinterest in do umami readymade swag.</p>','https://ondo.mn/','companies/6.png','43.208636','-75.946272','123 Cordelia Harbor\nClementineside, KS 99639-0634',5,5,5,NULL,'+17818852781',1984,'John Doe',7,'5','7M',NULL,NULL,NULL,NULL,NULL,0,'published',0,'2025-05-04 15:53:47','2025-05-04 15:53:47',NULL),(19,NULL,'Square',NULL,'Occaecati dolorum ipsa ut qui laudantium ex aperiam. Qui facere quibusdam deserunt iste. Dolores odio est aliquid assumenda officia velit iusto aliquam. Consequuntur quos natus optio omnis voluptas.','<p class=\"text-muted\"> Objectively pursue diverse catalysts for change for interoperable meta-services. Distinctively re-engineer\n                revolutionary meta-services and premium architectures. Intrinsically incubate intuitive opportunities and\n                real-time potentialities. Appropriately communicate one-to-one technology.</p>\n\n            <p class=\"text-muted\">Intrinsically incubate intuitive opportunities and real-time potentialities Appropriately communicate\n                one-to-one technology.</p>\n\n            <p class=\"text-muted\"> Exercitation photo booth stumptown tote bag Banksy, elit small batch freegan sed. Craft beer elit\n                seitan exercitation, photo booth et 8-bit kale chips proident chillwave deep v laborum. Aliquip veniam delectus, Marfa\n                eiusmod Pinterest in do umami readymade swag.</p>','https://squareup.com/','companies/2.png','43.273491','-76.012414','965 Sarai Junctions\nEast Kevenbury, DE 08494-1122',6,6,6,NULL,'+19312139098',2007,'John Doe',7,'7','8M',NULL,NULL,NULL,NULL,NULL,0,'published',0,'2025-05-04 15:53:47','2025-05-04 15:53:47',NULL),(20,NULL,'Visa',NULL,'Minima quis aut deserunt enim omnis rem quisquam. Veniam nobis nesciunt dolorem voluptas. Et enim ut excepturi.','<p class=\"text-muted\"> Objectively pursue diverse catalysts for change for interoperable meta-services. Distinctively re-engineer\n                revolutionary meta-services and premium architectures. Intrinsically incubate intuitive opportunities and\n                real-time potentialities. Appropriately communicate one-to-one technology.</p>\n\n            <p class=\"text-muted\">Intrinsically incubate intuitive opportunities and real-time potentialities Appropriately communicate\n                one-to-one technology.</p>\n\n            <p class=\"text-muted\"> Exercitation photo booth stumptown tote bag Banksy, elit small batch freegan sed. Craft beer elit\n                seitan exercitation, photo booth et 8-bit kale chips proident chillwave deep v laborum. Aliquip veniam delectus, Marfa\n                eiusmod Pinterest in do umami readymade swag.</p>','https://visa.com/','companies/8.png','43.27116','-76.066092','98995 Leslie Locks\nWest Jillianhaven, IL 55314-0778',6,6,6,NULL,'+19205448371',2005,'John Doe',8,'3','6M',NULL,NULL,NULL,NULL,NULL,0,'published',0,'2025-05-04 15:53:47','2025-05-04 15:53:47',NULL);
/*!40000 ALTER TABLE `jb_companies` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_companies_accounts`
--

DROP TABLE IF EXISTS `jb_companies_accounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_companies_accounts` (
  `company_id` bigint unsigned NOT NULL,
  `account_id` bigint unsigned NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_companies_accounts`
--

LOCK TABLES `jb_companies_accounts` WRITE;
/*!40000 ALTER TABLE `jb_companies_accounts` DISABLE KEYS */;
INSERT INTO `jb_companies_accounts` VALUES (1,1),(1,4),(2,1),(2,4),(3,1),(3,4),(4,1),(4,4),(5,1),(5,4),(6,1),(6,4),(7,1),(7,4),(8,1),(8,4),(9,1),(9,4),(10,1),(10,4),(11,1),(11,4),(12,1),(12,4),(13,1),(13,4),(14,1),(14,4),(15,1),(15,4),(16,1),(16,4),(17,1),(17,4),(18,1),(18,4),(19,1),(19,4),(20,1),(20,4);
/*!40000 ALTER TABLE `jb_companies_accounts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_companies_translations`
--

DROP TABLE IF EXISTS `jb_companies_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_companies_translations` (
  `lang_code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jb_companies_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(400) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `content` longtext COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`lang_code`,`jb_companies_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_companies_translations`
--

LOCK TABLES `jb_companies_translations` WRITE;
/*!40000 ALTER TABLE `jb_companies_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `jb_companies_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_coupons`
--

DROP TABLE IF EXISTS `jb_coupons`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_coupons` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` decimal(8,2) NOT NULL,
  `quantity` int DEFAULT NULL,
  `total_used` int unsigned NOT NULL DEFAULT '0',
  `expires_date` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `jb_coupons_code_unique` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_coupons`
--

LOCK TABLES `jb_coupons` WRITE;
/*!40000 ALTER TABLE `jb_coupons` DISABLE KEYS */;
/*!40000 ALTER TABLE `jb_coupons` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_currencies`
--

DROP TABLE IF EXISTS `jb_currencies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_currencies` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `symbol` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_prefix_symbol` tinyint unsigned NOT NULL DEFAULT '0',
  `decimals` tinyint unsigned NOT NULL DEFAULT '0',
  `order` int unsigned NOT NULL DEFAULT '0',
  `is_default` tinyint NOT NULL DEFAULT '0',
  `exchange_rate` double NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_currencies`
--

LOCK TABLES `jb_currencies` WRITE;
/*!40000 ALTER TABLE `jb_currencies` DISABLE KEYS */;
INSERT INTO `jb_currencies` VALUES (1,'USD','$',1,2,0,1,1,'2025-05-04 15:53:48','2025-05-04 15:53:48'),(2,'EUR','€',0,2,1,0,0.91,'2025-05-04 15:53:48','2025-05-04 15:53:48'),(3,'VND','₫',0,0,2,0,23717.5,'2025-05-04 15:53:48','2025-05-04 15:53:48');
/*!40000 ALTER TABLE `jb_currencies` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_custom_field_options`
--

DROP TABLE IF EXISTS `jb_custom_field_options`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_custom_field_options` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `custom_field_id` bigint unsigned NOT NULL,
  `label` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `value` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `order` int NOT NULL DEFAULT '999',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_custom_field_options`
--

LOCK TABLES `jb_custom_field_options` WRITE;
/*!40000 ALTER TABLE `jb_custom_field_options` DISABLE KEYS */;
/*!40000 ALTER TABLE `jb_custom_field_options` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_custom_field_options_translations`
--

DROP TABLE IF EXISTS `jb_custom_field_options_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_custom_field_options_translations` (
  `lang_code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jb_custom_field_options_id` bigint unsigned NOT NULL,
  `label` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `value` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`lang_code`,`jb_custom_field_options_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_custom_field_options_translations`
--

LOCK TABLES `jb_custom_field_options_translations` WRITE;
/*!40000 ALTER TABLE `jb_custom_field_options_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `jb_custom_field_options_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_custom_field_values`
--

DROP TABLE IF EXISTS `jb_custom_field_values`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_custom_field_values` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `value` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reference_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reference_id` bigint unsigned NOT NULL,
  `custom_field_id` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `jb_custom_field_values_reference_type_reference_id_index` (`reference_type`,`reference_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_custom_field_values`
--

LOCK TABLES `jb_custom_field_values` WRITE;
/*!40000 ALTER TABLE `jb_custom_field_values` DISABLE KEYS */;
/*!40000 ALTER TABLE `jb_custom_field_values` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_custom_field_values_translations`
--

DROP TABLE IF EXISTS `jb_custom_field_values_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_custom_field_values_translations` (
  `lang_code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jb_custom_field_values_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `value` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`lang_code`,`jb_custom_field_values_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_custom_field_values_translations`
--

LOCK TABLES `jb_custom_field_values_translations` WRITE;
/*!40000 ALTER TABLE `jb_custom_field_values_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `jb_custom_field_values_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_custom_fields`
--

DROP TABLE IF EXISTS `jb_custom_fields`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_custom_fields` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `order` int NOT NULL DEFAULT '999',
  `is_global` tinyint(1) NOT NULL DEFAULT '0',
  `authorable_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `authorable_id` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `jb_custom_fields_authorable_type_authorable_id_index` (`authorable_type`,`authorable_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_custom_fields`
--

LOCK TABLES `jb_custom_fields` WRITE;
/*!40000 ALTER TABLE `jb_custom_fields` DISABLE KEYS */;
/*!40000 ALTER TABLE `jb_custom_fields` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_custom_fields_translations`
--

DROP TABLE IF EXISTS `jb_custom_fields_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_custom_fields_translations` (
  `lang_code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jb_custom_fields_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`lang_code`,`jb_custom_fields_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_custom_fields_translations`
--

LOCK TABLES `jb_custom_fields_translations` WRITE;
/*!40000 ALTER TABLE `jb_custom_fields_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `jb_custom_fields_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_degree_levels`
--

DROP TABLE IF EXISTS `jb_degree_levels`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_degree_levels` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `order` tinyint NOT NULL DEFAULT '0',
  `is_default` tinyint unsigned NOT NULL DEFAULT '0',
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_degree_levels`
--

LOCK TABLES `jb_degree_levels` WRITE;
/*!40000 ALTER TABLE `jb_degree_levels` DISABLE KEYS */;
INSERT INTO `jb_degree_levels` VALUES (1,'Non-Matriculation',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(2,'Matriculation/O-Level',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(3,'Intermediate/A-Level',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(4,'Bachelors',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(5,'Masters',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(6,'MPhil/MS',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(7,'PHD/Doctorate',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(8,'Certification',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(9,'Diploma',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(10,'Short Course',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45');
/*!40000 ALTER TABLE `jb_degree_levels` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_degree_levels_translations`
--

DROP TABLE IF EXISTS `jb_degree_levels_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_degree_levels_translations` (
  `lang_code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jb_degree_levels_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`lang_code`,`jb_degree_levels_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_degree_levels_translations`
--

LOCK TABLES `jb_degree_levels_translations` WRITE;
/*!40000 ALTER TABLE `jb_degree_levels_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `jb_degree_levels_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_degree_types`
--

DROP TABLE IF EXISTS `jb_degree_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_degree_types` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `degree_level_id` bigint unsigned NOT NULL,
  `order` tinyint NOT NULL DEFAULT '0',
  `is_default` tinyint unsigned NOT NULL DEFAULT '0',
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_degree_types`
--

LOCK TABLES `jb_degree_types` WRITE;
/*!40000 ALTER TABLE `jb_degree_types` DISABLE KEYS */;
INSERT INTO `jb_degree_types` VALUES (1,'Matric in Arts',2,0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(2,'Matric in Science',2,0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(3,'O-Levels',2,0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(4,'A-Levels',3,0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(5,'Faculty of Arts',3,0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(6,'Faculty of Science (Pre-medical)',3,0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(7,'Faculty of Science (Pre-Engineering)',3,0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(8,'Intermediate in Computer Science',3,0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(9,'Intermediate in Commerce',3,0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(10,'Intermediate in General Science',3,0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(11,'Bachelors in Arts',4,0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(12,'Bachelors in Architecture',4,0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(13,'Bachelors in Business Administration',4,0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(14,'Bachelors in Commerce',4,0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(15,'Bachelors of Dental Surgery',4,0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(16,'Bachelors of Education',4,0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(17,'Bachelors in Engineering',4,0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(18,'Bachelors in Pharmacy',4,0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(19,'Bachelors in Science',4,0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(20,'Bachelors of Science in Nursing (Registered Nursing)',4,0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(21,'Bachelors in Law',4,0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(22,'Bachelors in Technology',4,0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(23,'BCS/BS',4,0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(24,'Doctor of Veterinary Medicine',4,0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(25,'MBBS',4,0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(26,'Post Registered Nursing B.S.',4,0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(27,'Masters in Arts',5,0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(28,'Masters in Business Administration',5,0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(29,'Masters in Commerce',5,0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(30,'Masters of Education',5,0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(31,'Masters in Law',5,0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(32,'Masters in Science',5,0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(33,'Executive Masters in Business Administration',5,0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45');
/*!40000 ALTER TABLE `jb_degree_types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_degree_types_translations`
--

DROP TABLE IF EXISTS `jb_degree_types_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_degree_types_translations` (
  `lang_code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jb_degree_types_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`lang_code`,`jb_degree_types_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_degree_types_translations`
--

LOCK TABLES `jb_degree_types_translations` WRITE;
/*!40000 ALTER TABLE `jb_degree_types_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `jb_degree_types_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_functional_areas`
--

DROP TABLE IF EXISTS `jb_functional_areas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_functional_areas` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `order` tinyint NOT NULL DEFAULT '0',
  `is_default` tinyint unsigned NOT NULL DEFAULT '0',
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=157 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_functional_areas`
--

LOCK TABLES `jb_functional_areas` WRITE;
/*!40000 ALTER TABLE `jb_functional_areas` DISABLE KEYS */;
INSERT INTO `jb_functional_areas` VALUES (1,'Accountant',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(2,'Accounts, Finance &amp; Financial Services',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(3,'Admin',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(4,'Admin Operation',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(5,'Administration',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(6,'Administration Clerical',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(7,'Advertising',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(8,'Advertising',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(9,'Advertisement',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(10,'Architects &amp; Construction',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(11,'Architecture',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(12,'Bank Operation',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(13,'Business Development',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(14,'Business Management',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(15,'Business Systems Analyst',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(16,'Clerical',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(17,'Client Services &amp; Customer Support',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(18,'Computer Hardware',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(19,'Computer Networking',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(20,'Consultant',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(21,'Content Writer',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(22,'Corporate Affairs',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(23,'Creative Design',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(24,'Creative Writer',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(25,'Customer Support',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(26,'Data Entry',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(27,'Data Entry Operator',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(28,'Database Administration (DBA)',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(29,'Development',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(30,'Distribution &amp; Logistics',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(31,'Education &amp; Training',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(32,'Electronics Technician',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(33,'Engineering',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(34,'Engineering Construction',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(35,'Executive Management',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(36,'Executive Secretary',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(37,'Field Operations',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(38,'Front Desk Clerk',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(39,'Front Desk Officer',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(40,'Graphic Design',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(41,'Hardware',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(42,'Health &amp; Medicine',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(43,'Health &amp; Safety',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(44,'Health Care',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(45,'Health Related',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(46,'Hotel Management',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(47,'Hotel/Restaurant Management',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(48,'HR',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(49,'Human Resources',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(50,'Import &amp; Export',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(51,'Industrial Production',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(52,'Installation &amp; Repair',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(53,'Interior Designers &amp; Architects',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(54,'Intern',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(55,'Internship',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(56,'Investment Operations',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(57,'IT Security',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(58,'IT Systems Analyst',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(59,'Legal &amp; Corporate Affairs',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(60,'Legal Affairs',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(61,'Legal Research',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(62,'Logistics &amp; Warehousing',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(63,'Maintenance/Repair',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(64,'Management Consulting',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(65,'Management Information System (MIS)',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(66,'Managerial',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(67,'Manufacturing',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(68,'Manufacturing &amp; Operations',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(69,'Marketing',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(70,'Marketing',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(71,'Media - Print &amp; Electronic',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(72,'Media &amp; Advertising',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(73,'Medical',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(74,'Medicine',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(75,'Merchandising',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(76,'Merchandising &amp; Product Management',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(77,'Monitoring &amp; Evaluation (M&amp;E)',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(78,'Network Administration',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(79,'Network Operation',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(80,'Online Advertising',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(81,'Online Marketing',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(82,'Operations',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(83,'Planning',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(84,'Planning &amp; Development',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(85,'PR',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(86,'Print Media',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(87,'Printing',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(88,'Procurement',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(89,'Product Developer',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(90,'Product Development',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(91,'Product Development',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(92,'Product Management',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(93,'Production',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(94,'Production &amp; Quality Control',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(95,'Project Management',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(96,'Project Management Consultant',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(97,'Public Relations',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(98,'QA',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(99,'QC',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(100,'Qualitative Research',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(101,'Quality Assurance (QA)',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(102,'Quality Control',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(103,'Quality Inspection',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(104,'Recruiting',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(105,'Recruitment',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(106,'Repair &amp; Overhaul',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(107,'Research &amp; Development (R&amp;D)',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(108,'Research &amp; Evaluation',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(109,'Research &amp; Fellowships',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(110,'Researcher',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(111,'Restaurant Management',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(112,'Retail',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(113,'Retail &amp; Wholesale',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(114,'Retail Buyer',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(115,'Retail Buying',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(116,'Retail Merchandising',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(117,'Safety &amp; Environment',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(118,'Sales',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(119,'Sales &amp; Business Development',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(120,'Sales Support',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(121,'Search Engine Optimization (SEO)',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(122,'Secretarial, Clerical &amp; Front Office',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(123,'Security',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(124,'Security &amp; Environment',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(125,'Security Guard',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(126,'SEM',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(127,'SMO',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(128,'Software &amp; Web Development',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(129,'Software Engineer',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(130,'Software Testing',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(131,'Stores &amp; Warehousing',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(132,'Supply Chain',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(133,'Supply Chain Management',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(134,'Systems Analyst',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(135,'Teachers/Education, Training &amp; Development',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(136,'Technical Writer',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(137,'Tele Sale Representative',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(138,'Telemarketing',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(139,'Training &amp; Development',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(140,'Transportation &amp; Warehousing',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(141,'TSR',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(142,'Typing',0,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(143,'Warehousing',0,0,'published','2025-05-04 15:53:46','2025-05-04 15:53:46'),(144,'Web Developer',0,0,'published','2025-05-04 15:53:46','2025-05-04 15:53:46'),(145,'Web Marketing',0,0,'published','2025-05-04 15:53:46','2025-05-04 15:53:46'),(146,'Writer',0,0,'published','2025-05-04 15:53:46','2025-05-04 15:53:46'),(147,'PR',0,0,'published','2025-05-04 15:53:46','2025-05-04 15:53:46'),(148,'QA',0,0,'published','2025-05-04 15:53:46','2025-05-04 15:53:46'),(149,'QC',0,0,'published','2025-05-04 15:53:46','2025-05-04 15:53:46'),(150,'SEM',0,0,'published','2025-05-04 15:53:46','2025-05-04 15:53:46'),(151,'SMO',0,0,'published','2025-05-04 15:53:46','2025-05-04 15:53:46'),(152,'TSR',0,0,'published','2025-05-04 15:53:46','2025-05-04 15:53:46'),(153,'HR',0,0,'published','2025-05-04 15:53:46','2025-05-04 15:53:46'),(154,'QA',0,0,'published','2025-05-04 15:53:46','2025-05-04 15:53:46'),(155,'QC',0,0,'published','2025-05-04 15:53:46','2025-05-04 15:53:46'),(156,'SEM',0,0,'published','2025-05-04 15:53:46','2025-05-04 15:53:46');
/*!40000 ALTER TABLE `jb_functional_areas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_functional_areas_translations`
--

DROP TABLE IF EXISTS `jb_functional_areas_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_functional_areas_translations` (
  `lang_code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jb_functional_areas_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`lang_code`,`jb_functional_areas_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_functional_areas_translations`
--

LOCK TABLES `jb_functional_areas_translations` WRITE;
/*!40000 ALTER TABLE `jb_functional_areas_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `jb_functional_areas_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_invoice_items`
--

DROP TABLE IF EXISTS `jb_invoice_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_invoice_items` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `invoice_id` bigint unsigned NOT NULL,
  `reference_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reference_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(400) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty` int unsigned NOT NULL,
  `sub_total` decimal(15,2) unsigned NOT NULL,
  `tax_amount` decimal(15,2) unsigned NOT NULL DEFAULT '0.00',
  `discount_amount` decimal(15,2) unsigned NOT NULL DEFAULT '0.00',
  `amount` decimal(15,2) unsigned NOT NULL,
  `metadata` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `jb_invoice_items_reference_type_reference_id_index` (`reference_type`,`reference_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_invoice_items`
--

LOCK TABLES `jb_invoice_items` WRITE;
/*!40000 ALTER TABLE `jb_invoice_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `jb_invoice_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_invoices`
--

DROP TABLE IF EXISTS `jb_invoices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_invoices` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `reference_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reference_id` bigint unsigned NOT NULL,
  `code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `company_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `company_logo` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `customer_email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_phone` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `customer_address` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tax_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sub_total` decimal(15,2) unsigned NOT NULL,
  `tax_amount` decimal(15,2) unsigned NOT NULL DEFAULT '0.00',
  `shipping_amount` decimal(15,2) unsigned NOT NULL DEFAULT '0.00',
  `discount_amount` decimal(15,2) unsigned NOT NULL DEFAULT '0.00',
  `coupon_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `amount` decimal(15,2) unsigned NOT NULL,
  `payment_id` int unsigned DEFAULT NULL,
  `status` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `paid_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `jb_invoices_code_unique` (`code`),
  KEY `jb_invoices_reference_type_reference_id_index` (`reference_type`,`reference_id`),
  KEY `jb_invoices_payment_id_index` (`payment_id`),
  KEY `jb_invoices_status_index` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_invoices`
--

LOCK TABLES `jb_invoices` WRITE;
/*!40000 ALTER TABLE `jb_invoices` DISABLE KEYS */;
/*!40000 ALTER TABLE `jb_invoices` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_job_experiences`
--

DROP TABLE IF EXISTS `jb_job_experiences`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_job_experiences` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `order` tinyint NOT NULL DEFAULT '0',
  `is_default` tinyint unsigned NOT NULL DEFAULT '0',
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_job_experiences`
--

LOCK TABLES `jb_job_experiences` WRITE;
/*!40000 ALTER TABLE `jb_job_experiences` DISABLE KEYS */;
INSERT INTO `jb_job_experiences` VALUES (1,'Fresh',0,0,'published','2025-05-04 15:53:46','2025-05-04 15:53:46'),(2,'Less Than 1 Year',1,0,'published','2025-05-04 15:53:46','2025-05-04 15:53:46'),(3,'1 Year',2,0,'published','2025-05-04 15:53:46','2025-05-04 15:53:46'),(4,'2 Year',3,0,'published','2025-05-04 15:53:46','2025-05-04 15:53:46'),(5,'3 Year',4,0,'published','2025-05-04 15:53:46','2025-05-04 15:53:46'),(6,'4 Year',5,0,'published','2025-05-04 15:53:46','2025-05-04 15:53:46'),(7,'5 Year',6,0,'published','2025-05-04 15:53:46','2025-05-04 15:53:46'),(8,'6 Year',7,0,'published','2025-05-04 15:53:46','2025-05-04 15:53:46'),(9,'7 Year',8,0,'published','2025-05-04 15:53:46','2025-05-04 15:53:46'),(10,'8 Year',9,0,'published','2025-05-04 15:53:46','2025-05-04 15:53:46'),(11,'9 Year',10,0,'published','2025-05-04 15:53:46','2025-05-04 15:53:46'),(12,'10 Year',11,0,'published','2025-05-04 15:53:46','2025-05-04 15:53:46');
/*!40000 ALTER TABLE `jb_job_experiences` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_job_experiences_translations`
--

DROP TABLE IF EXISTS `jb_job_experiences_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_job_experiences_translations` (
  `lang_code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jb_job_experiences_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`lang_code`,`jb_job_experiences_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_job_experiences_translations`
--

LOCK TABLES `jb_job_experiences_translations` WRITE;
/*!40000 ALTER TABLE `jb_job_experiences_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `jb_job_experiences_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_job_shifts`
--

DROP TABLE IF EXISTS `jb_job_shifts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_job_shifts` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `order` tinyint NOT NULL DEFAULT '0',
  `is_default` tinyint unsigned NOT NULL DEFAULT '0',
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_job_shifts`
--

LOCK TABLES `jb_job_shifts` WRITE;
/*!40000 ALTER TABLE `jb_job_shifts` DISABLE KEYS */;
INSERT INTO `jb_job_shifts` VALUES (1,'First Shift (Day)',0,0,'published','2025-05-04 15:53:46','2025-05-04 15:53:46'),(2,'Second Shift (Afternoon)',0,0,'published','2025-05-04 15:53:46','2025-05-04 15:53:46'),(3,'Third Shift (Night)',0,0,'published','2025-05-04 15:53:46','2025-05-04 15:53:46'),(4,'Rotating',0,0,'published','2025-05-04 15:53:46','2025-05-04 15:53:46');
/*!40000 ALTER TABLE `jb_job_shifts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_job_shifts_translations`
--

DROP TABLE IF EXISTS `jb_job_shifts_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_job_shifts_translations` (
  `lang_code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jb_job_shifts_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`lang_code`,`jb_job_shifts_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_job_shifts_translations`
--

LOCK TABLES `jb_job_shifts_translations` WRITE;
/*!40000 ALTER TABLE `jb_job_shifts_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `jb_job_shifts_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_job_skills`
--

DROP TABLE IF EXISTS `jb_job_skills`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_job_skills` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `order` tinyint NOT NULL DEFAULT '0',
  `is_default` tinyint unsigned NOT NULL DEFAULT '0',
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_job_skills`
--

LOCK TABLES `jb_job_skills` WRITE;
/*!40000 ALTER TABLE `jb_job_skills` DISABLE KEYS */;
INSERT INTO `jb_job_skills` VALUES (1,'JavaScript',0,0,'published','2025-05-04 15:53:46','2025-05-04 15:53:46'),(2,'PHP',0,0,'published','2025-05-04 15:53:46','2025-05-04 15:53:46'),(3,'Python',0,0,'published','2025-05-04 15:53:46','2025-05-04 15:53:46'),(4,'Laravel',0,0,'published','2025-05-04 15:53:46','2025-05-04 15:53:46'),(5,'CakePHP',0,0,'published','2025-05-04 15:53:46','2025-05-04 15:53:46'),(6,'WordPress',0,0,'published','2025-05-04 15:53:46','2025-05-04 15:53:46'),(7,'Flutter',0,0,'published','2025-05-04 15:53:46','2025-05-04 15:53:46'),(8,'FilamentPHP',0,0,'published','2025-05-04 15:53:46','2025-05-04 15:53:46'),(9,'React.js',0,0,'published','2025-05-04 15:53:46','2025-05-04 15:53:46');
/*!40000 ALTER TABLE `jb_job_skills` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_job_skills_translations`
--

DROP TABLE IF EXISTS `jb_job_skills_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_job_skills_translations` (
  `lang_code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jb_job_skills_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`lang_code`,`jb_job_skills_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_job_skills_translations`
--

LOCK TABLES `jb_job_skills_translations` WRITE;
/*!40000 ALTER TABLE `jb_job_skills_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `jb_job_skills_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_job_types`
--

DROP TABLE IF EXISTS `jb_job_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_job_types` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `order` tinyint NOT NULL DEFAULT '0',
  `is_default` tinyint unsigned NOT NULL DEFAULT '0',
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_job_types`
--

LOCK TABLES `jb_job_types` WRITE;
/*!40000 ALTER TABLE `jb_job_types` DISABLE KEYS */;
INSERT INTO `jb_job_types` VALUES (1,'Contract',0,0,'published','2025-05-04 15:53:46','2025-05-04 15:53:46'),(2,'Freelance',0,0,'published','2025-05-04 15:53:46','2025-05-04 15:53:46'),(3,'Full Time',0,1,'published','2025-05-04 15:53:46','2025-05-04 15:53:46'),(4,'Internship',0,0,'published','2025-05-04 15:53:46','2025-05-04 15:53:46'),(5,'Part Time',0,0,'published','2025-05-04 15:53:46','2025-05-04 15:53:46');
/*!40000 ALTER TABLE `jb_job_types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_job_types_translations`
--

DROP TABLE IF EXISTS `jb_job_types_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_job_types_translations` (
  `lang_code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jb_job_types_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`lang_code`,`jb_job_types_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_job_types_translations`
--

LOCK TABLES `jb_job_types_translations` WRITE;
/*!40000 ALTER TABLE `jb_job_types_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `jb_job_types_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_jobs`
--

DROP TABLE IF EXISTS `jb_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `unique_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `content` text COLLATE utf8mb4_unicode_ci,
  `apply_url` text COLLATE utf8mb4_unicode_ci,
  `company_id` bigint unsigned DEFAULT NULL,
  `address` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `country_id` bigint unsigned DEFAULT '1',
  `state_id` bigint unsigned DEFAULT NULL,
  `city_id` bigint unsigned DEFAULT NULL,
  `is_freelance` tinyint unsigned NOT NULL DEFAULT '0',
  `career_level_id` bigint unsigned DEFAULT NULL,
  `salary_from` decimal(15,2) unsigned DEFAULT NULL,
  `salary_to` decimal(15,2) unsigned DEFAULT NULL,
  `salary_range` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'hour',
  `currency_id` bigint unsigned DEFAULT NULL,
  `degree_level_id` bigint unsigned DEFAULT NULL,
  `job_shift_id` bigint unsigned DEFAULT NULL,
  `job_experience_id` bigint unsigned DEFAULT NULL,
  `functional_area_id` bigint unsigned DEFAULT NULL,
  `hide_salary` tinyint(1) NOT NULL DEFAULT '0',
  `number_of_positions` int unsigned NOT NULL DEFAULT '1',
  `expire_date` date DEFAULT NULL,
  `author_id` bigint unsigned DEFAULT NULL,
  `author_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Botble\\ACL\\Models\\User',
  `views` int unsigned NOT NULL DEFAULT '0',
  `number_of_applied` int unsigned NOT NULL DEFAULT '0',
  `hide_company` tinyint(1) NOT NULL DEFAULT '0',
  `latitude` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `longitude` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `auto_renew` tinyint(1) NOT NULL DEFAULT '0',
  `external_apply_clicks` int unsigned NOT NULL DEFAULT '0',
  `never_expired` tinyint(1) NOT NULL DEFAULT '0',
  `is_featured` tinyint NOT NULL DEFAULT '0',
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `moderation_status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `employer_colleagues` text COLLATE utf8mb4_unicode_ci,
  `start_date` date DEFAULT NULL,
  `application_closing_date` date DEFAULT NULL,
  `zip_code` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `jb_jobs_unique_id_unique` (`unique_id`)
) ENGINE=InnoDB AUTO_INCREMENT=52 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_jobs`
--

LOCK TABLES `jb_jobs` WRITE;
/*!40000 ALTER TABLE `jb_jobs` DISABLE KEYS */;
INSERT INTO `jb_jobs` VALUES (1,NULL,'UI / UX Designer full-time','Natus quas harum sit est. Quo natus fugit vero quo. Eos et sit nam vero natus sint. Corporis alias in consequuntur itaque.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',2,NULL,4,4,4,1,1,1300.00,2100.00,'yearly',1,4,1,2,136,0,8,'2025-06-07',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'42.618465','-75.070048',0,0,1,0,'published','approved','2025-03-31 02:38:22','2025-05-04 15:53:47',NULL,NULL,'2025-06-17',NULL),(2,NULL,'Full Stack Engineer','Dignissimos quia hic recusandae quasi itaque provident. Atque debitis est qui accusamus et iste provident nemo.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','https://google.com',20,NULL,6,6,6,1,4,700.00,2200.00,'yearly',0,7,3,1,1,0,3,'2025-05-11',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'43.27116','-76.066092',0,0,0,1,'published','approved','2025-03-29 00:38:38','2025-05-04 15:53:47',NULL,NULL,'2025-05-21',NULL),(3,NULL,'Java Software Engineer','Quisquam dolores est illum deleniti est fuga. Saepe molestiae quam mollitia quo eos ut. Dolor excepturi voluptatem veniam sit voluptas consequatur voluptatum. Sunt expedita dolore amet id.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',20,NULL,6,6,6,1,3,700.00,1500.00,'yearly',1,6,4,2,19,0,4,'2025-06-22',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'43.27116','-76.066092',0,0,1,0,'published','approved','2025-05-02 16:29:33','2025-05-04 15:53:47',NULL,NULL,'2025-05-12',NULL),(4,NULL,'Digital Marketing Manager','Dicta quos voluptatem praesentium asperiores. Et quisquam dolor quis ipsum molestiae facere. Ad molestiae omnis alias et doloribus.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',15,NULL,5,5,5,1,3,600.00,1300.00,'weekly',1,10,4,3,91,0,8,'2025-06-05',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'43.573271','-75.434096',0,0,1,1,'published','approved','2025-04-09 18:26:55','2025-05-04 15:53:47',NULL,NULL,'2025-05-19',NULL),(5,NULL,'Frontend Developer','Iure minima sed iusto inventore. Nemo consequatur ullam aut eligendi sunt ea dignissimos. Doloremque quas dicta voluptas placeat.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',6,NULL,4,4,4,0,2,1500.00,2100.00,'monthly',0,7,2,3,117,0,4,'2025-06-28',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'42.636526','-76.172383',0,0,0,1,'published','approved','2025-04-26 03:07:00','2025-05-04 15:53:47',NULL,NULL,'2025-06-04',NULL),(6,NULL,'React Native Web Developer','Sit iure rem recusandae a sunt autem ut. Est aut nobis ut placeat labore minima. Vitae accusamus ad libero dolor fugit.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',3,NULL,6,6,6,0,5,700.00,1400.00,'hourly',0,5,3,2,49,0,6,'2025-06-26',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'42.816396','-75.358262',0,0,1,1,'published','approved','2025-03-10 18:59:23','2025-05-04 15:53:47',NULL,NULL,'2025-05-14',NULL),(7,NULL,'Senior System Engineer','Pariatur ratione debitis beatae laboriosam. Atque at repellat nam ipsum esse velit aut. Est qui repellendus dolorem aspernatur deleniti omnis.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',12,NULL,1,1,1,0,5,1400.00,2000.00,'weekly',1,7,1,3,43,0,7,'2025-05-30',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'43.070611','-75.702144',0,0,1,1,'published','approved','2025-04-26 06:02:14','2025-05-04 15:53:47',NULL,NULL,'2025-05-17',NULL),(8,NULL,'Products Manager','Beatae rerum sunt voluptates fuga. Dolores veritatis et recusandae omnis est. Est perspiciatis a nisi voluptatem.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',20,NULL,6,6,6,0,3,1000.00,1800.00,'monthly',0,9,1,3,119,0,4,'2025-06-24',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'43.27116','-76.066092',0,0,0,0,'published','approved','2025-04-17 07:18:22','2025-05-04 15:53:47',NULL,NULL,'2025-06-01',NULL),(9,NULL,'Lead Quality Control QA','Voluptate est et ad reprehenderit voluptatem animi. Et dolore non numquam facilis aliquam. Quis velit alias cumque cum aut.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',20,NULL,6,6,6,1,2,900.00,2000.00,'weekly',1,7,2,3,85,0,6,'2025-06-05',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'43.27116','-76.066092',0,0,1,0,'published','approved','2025-04-14 15:36:00','2025-05-04 15:53:47',NULL,NULL,'2025-06-05',NULL),(10,NULL,'Principal Designer, Design Systems','Amet saepe earum quos quia sed. Quis sit rerum magni voluptatem.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',8,NULL,3,3,3,0,1,900.00,2400.00,'daily',0,9,3,2,109,0,8,'2025-06-21',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'42.556891','-76.730877',0,0,0,0,'published','approved','2025-04-14 07:31:05','2025-05-04 15:53:47',NULL,NULL,'2025-06-05',NULL),(11,NULL,'DevOps Architect','Iusto excepturi dolore dolor laborum sint voluptate quos. Ea voluptatem et et omnis non consequatur. Quis quas aut deleniti.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',13,NULL,1,1,1,1,2,1000.00,1600.00,'daily',0,7,1,5,122,0,4,'2025-05-26',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'43.849043','-75.684461',0,0,0,1,'published','approved','2025-03-08 19:25:51','2025-05-04 15:53:47',NULL,NULL,'2025-05-21',NULL),(12,NULL,'Senior Software Engineer, npm CLI','Molestias porro in eaque ea quos. Vitae qui ea libero modi in atque ullam. Ducimus et quis ea ea et veritatis. Ut aut rerum et et in ad.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',4,NULL,3,3,3,1,3,900.00,1700.00,'weekly',1,7,1,4,106,0,4,'2025-06-23',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'42.881369','-75.795072',0,0,0,0,'published','approved','2025-04-28 06:59:15','2025-05-04 15:53:47',NULL,NULL,'2025-05-13',NULL),(13,NULL,'Senior Systems Engineer','Cupiditate laboriosam eveniet rem quia hic laudantium. Possimus distinctio quia quod perspiciatis aperiam. Officia reprehenderit facilis amet sint earum et et repellat.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',1,NULL,4,4,4,0,5,700.00,2100.00,'hourly',1,10,2,4,77,0,9,'2025-05-14',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'42.498615','-76.681883',0,0,1,1,'published','approved','2025-03-06 03:52:05','2025-05-04 15:53:47',NULL,NULL,'2025-05-15',NULL),(14,NULL,'Software Engineer Actions Platform','Enim pariatur minus accusantium sed eos vel. Dicta atque consectetur unde. Aperiam optio quibusdam et ut.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',16,NULL,3,3,3,0,4,700.00,1200.00,'daily',1,6,4,1,8,0,2,'2025-06-01',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'43.090662','-75.247573',0,0,1,0,'published','approved','2025-04-04 10:10:34','2025-05-04 15:53:47',NULL,NULL,'2025-05-18',NULL),(15,NULL,'Staff Engineering Manager, Actions','Quo esse et ab tenetur. Perferendis temporibus quo in esse dolorem porro eveniet. Vero voluptatum vel mollitia. Aliquid sed ut ea enim.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',14,NULL,1,1,1,1,2,800.00,1800.00,'daily',0,2,4,2,59,0,3,'2025-06-24',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'42.497245','-76.140161',0,0,1,0,'published','approved','2025-04-26 17:55:43','2025-05-04 15:53:47',NULL,NULL,'2025-06-08',NULL),(16,NULL,'Staff Engineering Manager: Actions Runtime','Omnis incidunt optio at id reiciendis labore. Laborum quia voluptatem molestias ut exercitationem vel. Amet numquam consequatur non non. Porro expedita facilis earum sunt ducimus laborum dignissimos.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',1,NULL,4,4,4,1,1,1100.00,2100.00,'yearly',1,3,4,5,63,0,7,'2025-05-15',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'42.498615','-76.681883',0,0,0,1,'published','approved','2025-04-27 04:22:23','2025-05-04 15:53:47',NULL,NULL,'2025-07-01',NULL),(17,NULL,'Staff Engineering Manager, Packages','Totam error sed nam eum. Et nisi aut quibusdam sequi. Voluptatum ut assumenda et eum earum id. At sint itaque dolores voluptatibus voluptatem. Natus et aperiam ea non provident.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',12,NULL,1,1,1,0,2,500.00,1700.00,'hourly',1,3,2,3,11,0,6,'2025-06-03',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'43.070611','-75.702144',0,0,1,0,'published','approved','2025-04-11 20:17:00','2025-05-04 15:53:47',NULL,NULL,'2025-06-19',NULL),(18,NULL,'Staff Software Engineer','Aperiam impedit doloribus deserunt id doloribus minus qui. Nihil minus aut eius occaecati qui quo. Autem rerum illo praesentium et inventore voluptate sequi. Quis doloremque quod rerum at velit.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',16,NULL,3,3,3,0,1,700.00,1900.00,'hourly',1,1,1,5,5,0,9,'2025-06-02',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'43.090662','-75.247573',0,0,1,1,'published','approved','2025-04-11 20:32:54','2025-05-04 15:53:47',NULL,NULL,'2025-05-31',NULL),(19,NULL,'Systems Software Engineer','Ipsum commodi quaerat dolorem blanditiis. Sapiente ut harum illo quas qui perspiciatis. Similique molestiae autem hic itaque. Eum ut maiores sit consequuntur sunt. Sed et quia et molestiae similique.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',15,NULL,5,5,5,0,1,800.00,1400.00,'yearly',0,8,4,4,70,0,7,'2025-05-12',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'43.573271','-75.434096',0,0,0,1,'published','approved','2025-04-05 08:29:37','2025-05-04 15:53:48',NULL,NULL,'2025-05-21',NULL),(20,NULL,'Senior Compensation Analyst','Qui consectetur omnis dolorem debitis temporibus ut corrupti. Facere voluptatem esse tempora consequuntur accusamus qui. In id ut eius totam animi sed vel.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',15,NULL,5,5,5,1,2,900.00,1800.00,'daily',0,10,2,5,2,0,4,'2025-06-24',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'43.573271','-75.434096',0,0,0,0,'published','approved','2025-03-28 13:44:01','2025-05-04 15:53:48',NULL,NULL,'2025-06-06',NULL),(21,NULL,'Senior Accessibility Program Manager','Blanditiis reprehenderit odit voluptatum. Ea sed consequatur et. Quaerat autem illum voluptates ut enim odio ex.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',10,NULL,3,3,3,1,3,600.00,1500.00,'yearly',0,5,3,3,2,0,8,'2025-05-12',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'43.194147','-76.725812',0,0,1,1,'published','approved','2025-03-20 17:22:30','2025-05-04 15:53:48',NULL,NULL,'2025-05-27',NULL),(22,NULL,'Analyst Relations Manager, Application Security','Ut beatae quasi dolores occaecati facere nulla. Assumenda est et eaque nostrum voluptas sed. Fuga sed sed dolorem velit corporis.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',13,NULL,1,1,1,1,4,1000.00,1900.00,'hourly',1,4,4,2,42,0,5,'2025-06-09',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'43.849043','-75.684461',0,0,0,0,'published','approved','2025-04-24 20:25:48','2025-05-04 15:53:48',NULL,NULL,'2025-06-26',NULL),(23,NULL,'Senior Enterprise Advocate, EMEA','Est fuga alias asperiores omnis vitae temporibus. Et fugit fugiat maxime quis. Est odio est necessitatibus voluptas qui. Corporis qui nostrum odio eaque doloremque vero laboriosam.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',14,NULL,1,1,1,0,5,1400.00,2800.00,'monthly',1,6,3,1,70,0,10,'2025-05-15',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'42.497245','-76.140161',0,0,0,0,'published','approved','2025-03-20 21:19:20','2025-05-04 15:53:48',NULL,NULL,'2025-05-15',NULL),(24,NULL,'Deal Desk Manager','Doloremque fugit cum saepe occaecati impedit consequatur. Esse sunt ut ut rerum accusantium numquam. Omnis praesentium deserunt laborum sed dolor illo porro. Sequi a odit ut consequatur quo dolore.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',17,NULL,5,5,5,1,2,1100.00,1700.00,'monthly',0,8,2,1,42,0,9,'2025-06-23',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'43.498662','-76.315775',0,0,0,0,'published','approved','2025-04-12 07:55:59','2025-05-04 15:53:48',NULL,NULL,'2025-05-28',NULL),(25,NULL,'Director, Revenue Compensation','Quo quia corrupti autem praesentium dolorem excepturi ut. Labore esse est expedita numquam. Dolorum sit fugit delectus minus illum quas inventore.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',8,NULL,3,3,3,1,1,1500.00,2500.00,'hourly',1,9,3,5,38,0,8,'2025-05-23',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'42.556891','-76.730877',0,0,0,1,'published','approved','2025-04-22 16:21:30','2025-05-04 15:53:48',NULL,NULL,'2025-05-19',NULL),(26,NULL,'Program Manager','Et unde rerum amet quis nulla earum aut. Commodi enim est perferendis ad rerum non aut. Qui quia architecto dolores eos voluptas fugit.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',9,NULL,5,5,5,0,2,700.00,2000.00,'daily',1,7,4,5,131,0,3,'2025-07-04',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'43.599579','-74.924509',0,0,1,0,'published','approved','2025-04-02 14:27:32','2025-05-04 15:53:48',NULL,NULL,'2025-05-24',NULL),(27,NULL,'Sr. Manager, Deal Desk - INTL','Doloribus nemo repudiandae quod aut dolorem. Nulla vero cumque consequatur laboriosam harum. Voluptatem esse aliquam molestiae enim officia error provident. Tempora ea et et et animi qui earum.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',3,NULL,6,6,6,1,1,1000.00,2000.00,'yearly',1,9,1,4,76,0,7,'2025-07-02',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'42.816396','-75.358262',0,0,0,0,'published','approved','2025-04-14 08:16:17','2025-05-04 15:53:48',NULL,NULL,'2025-06-29',NULL),(28,NULL,'Senior Director, Product Management, Actions Runners and Compute Services','Ut rerum et veniam quos accusantium. Laudantium atque autem at recusandae enim ducimus sunt. Culpa labore animi dicta ut consequatur.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',1,NULL,4,4,4,1,3,1500.00,2300.00,'monthly',0,6,1,1,62,0,5,'2025-05-15',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'42.498615','-76.681883',0,0,0,0,'published','approved','2025-05-02 06:04:48','2025-05-04 15:53:48',NULL,NULL,'2025-05-31',NULL),(29,NULL,'Alliances Director','Ab omnis eos officiis ad. Sit quos consectetur vitae possimus sed. Illum modi ex molestias cupiditate quidem temporibus quia assumenda.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',11,NULL,5,5,5,1,2,1100.00,2200.00,'hourly',0,8,4,5,3,0,9,'2025-05-23',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'43.504457','-74.79722',0,0,1,0,'published','approved','2025-03-31 15:58:33','2025-05-04 15:53:48',NULL,NULL,'2025-06-24',NULL),(30,NULL,'Corporate Sales Representative','Vel sit ea ut voluptas nam. Officia est occaecati et hic deserunt nulla in. Iste est laudantium odit iure reiciendis. Corrupti ut libero a dolor suscipit sapiente in.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',4,NULL,3,3,3,0,1,1400.00,2800.00,'monthly',0,10,2,4,58,0,5,'2025-06-21',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'42.881369','-75.795072',0,0,0,0,'published','approved','2025-03-25 11:47:51','2025-05-04 15:53:48',NULL,NULL,'2025-06-02',NULL),(31,NULL,'Country Leader','Qui labore perferendis aperiam maiores sed sint. Suscipit dolorem ipsam labore autem quisquam. Iure reprehenderit totam et adipisci. Quia repellat sint ipsam sapiente sequi.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',16,NULL,3,3,3,1,3,800.00,2200.00,'monthly',1,5,2,3,54,0,7,'2025-05-29',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'43.090662','-75.247573',0,0,1,0,'published','approved','2025-04-04 01:57:10','2025-05-04 15:53:48',NULL,NULL,'2025-06-27',NULL),(32,NULL,'Customer Success Architect','Accusamus illo rerum id aut enim officia. Vero nemo ex et est et consequuntur. Delectus dolorem laborum sit et sed cupiditate et deleniti.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',12,NULL,1,1,1,1,5,1400.00,2800.00,'monthly',0,7,3,1,63,0,4,'2025-05-11',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'43.070611','-75.702144',0,0,1,1,'published','approved','2025-04-06 17:57:48','2025-05-04 15:53:48',NULL,NULL,'2025-06-29',NULL),(33,NULL,'DevOps Account Executive - US Public Sector','Rem id perspiciatis ratione in. Possimus praesentium est dolorum vero quibusdam accusamus aut. Illo id ipsam minus dolorum reprehenderit.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',3,NULL,6,6,6,1,1,600.00,1400.00,'monthly',1,10,2,5,118,0,7,'2025-05-24',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'42.816396','-75.358262',0,0,0,0,'published','approved','2025-03-11 02:18:17','2025-05-04 15:53:48',NULL,NULL,'2025-05-27',NULL),(34,NULL,'Enterprise Account Executive','Sed quod ab quaerat perferendis. Est libero ut et maiores provident est odio voluptatum. Nostrum libero quia et animi aut laudantium quae. Quasi atque unde nisi eligendi in deserunt.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',12,NULL,1,1,1,0,1,700.00,1700.00,'monthly',0,6,1,5,25,0,10,'2025-05-15',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'43.070611','-75.702144',0,0,1,0,'published','approved','2025-04-04 07:04:13','2025-05-04 15:53:48',NULL,NULL,'2025-05-23',NULL),(35,NULL,'Senior Engineering Manager, Product Security Engineering - Paved Paths','Et enim delectus debitis eos facere eveniet impedit. Sint laboriosam excepturi enim enim facilis doloremque repudiandae. Nihil dolore sit molestias rerum asperiores.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',6,NULL,4,4,4,1,3,800.00,2300.00,'weekly',0,9,3,2,137,0,9,'2025-06-07',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'42.636526','-76.172383',0,0,1,0,'published','approved','2025-03-27 20:56:06','2025-05-04 15:53:48',NULL,NULL,'2025-05-13',NULL),(36,NULL,'Customer Reliability Engineer III','Aliquam alias tempore quibusdam. Modi expedita voluptate nam. Animi minima aliquam nam et nulla magni.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',6,NULL,4,4,4,1,2,1100.00,2000.00,'daily',0,8,3,2,55,0,9,'2025-06-04',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'42.636526','-76.172383',0,0,1,1,'published','approved','2025-04-12 07:20:02','2025-05-04 15:53:48',NULL,NULL,'2025-06-16',NULL),(37,NULL,'Support Engineer (Enterprise Support Japanese)','Maiores architecto debitis qui eum temporibus quisquam qui. Magnam velit est iste. Vitae repellat quis quas nobis qui et.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',6,NULL,4,4,4,1,1,900.00,1800.00,'hourly',0,5,3,1,115,0,5,'2025-06-27',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'42.636526','-76.172383',0,0,1,0,'published','approved','2025-03-05 05:13:45','2025-05-04 15:53:48',NULL,NULL,'2025-05-26',NULL),(38,NULL,'Technical Partner Manager','Tempora et pariatur vitae. Consectetur eveniet rerum eius sequi repellendus a modi. Voluptatem dignissimos qui quod maiores assumenda quis rerum et. Aut ea dolores non ratione expedita labore.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',6,NULL,4,4,4,1,3,1200.00,2000.00,'monthly',0,9,1,2,29,0,10,'2025-06-04',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'42.636526','-76.172383',0,0,1,1,'published','approved','2025-03-30 01:04:16','2025-05-04 15:53:48',NULL,NULL,'2025-06-21',NULL),(39,NULL,'Sr Manager, Inside Account Management','Est ut accusamus saepe. Et aut aspernatur qui. Illum earum atque necessitatibus est consequatur corrupti quaerat incidunt. Necessitatibus eum natus autem quidem.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',8,NULL,3,3,3,1,1,1200.00,2200.00,'daily',1,5,3,3,109,0,9,'2025-05-12',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'42.556891','-76.730877',0,0,0,1,'published','approved','2025-04-28 15:27:01','2025-05-04 15:53:48',NULL,NULL,'2025-05-25',NULL),(40,NULL,'Services Sales Representative','Culpa saepe iste iure repellendus voluptatem quaerat veritatis. Velit mollitia at quo consequatur ab fuga. Vitae officiis sed ea. Eos quod in ut error quas corrupti tempora.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',17,NULL,5,5,5,0,1,600.00,1600.00,'monthly',0,7,2,5,53,0,6,'2025-05-25',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'43.498662','-76.315775',0,0,0,1,'published','approved','2025-04-13 17:46:05','2025-05-04 15:53:48',NULL,NULL,'2025-07-03',NULL),(41,NULL,'Services Delivery Manager','Eum repellat excepturi consequatur maxime reprehenderit eius. Aliquam est sequi magnam ratione. Qui earum porro eaque. Sunt quasi delectus nisi et.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',5,NULL,3,3,3,0,5,700.00,1900.00,'hourly',0,3,3,2,153,0,6,'2025-07-01',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'44.00971','-75.61614',0,0,1,0,'published','approved','2025-03-27 03:22:34','2025-05-04 15:53:48',NULL,NULL,'2025-06-29',NULL),(42,NULL,'Senior Solutions Engineer','Tempora rerum animi ad et veritatis ratione. Rerum saepe consequatur ad asperiores molestias consequatur.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',9,NULL,5,5,5,0,4,500.00,1700.00,'monthly',1,6,4,5,3,0,7,'2025-06-30',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'43.599579','-74.924509',0,0,1,1,'published','approved','2025-03-11 01:39:52','2025-05-04 15:53:48',NULL,NULL,'2025-06-21',NULL),(43,NULL,'Senior Service Delivery Engineer','Et porro ex adipisci eius omnis ullam. Distinctio in ut commodi aut facilis reiciendis. Veritatis qui odit est voluptas ipsa.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',5,NULL,3,3,3,0,4,1100.00,2300.00,'weekly',1,3,4,3,61,0,4,'2025-06-12',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'44.00971','-75.61614',0,0,1,0,'published','approved','2025-04-02 01:27:58','2025-05-04 15:53:48',NULL,NULL,'2025-06-12',NULL),(44,NULL,'Senior Director, Global Sales Development','Provident amet quam enim quo minus omnis nemo. Cum voluptas quo et. Atque recusandae repellat enim sit. Laboriosam consequatur quibusdam omnis quam ut laborum non.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',5,NULL,3,3,3,1,1,1300.00,2500.00,'weekly',0,9,2,5,56,0,9,'2025-05-11',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'44.00971','-75.61614',0,0,1,1,'published','approved','2025-04-27 21:13:48','2025-05-04 15:53:48',NULL,NULL,'2025-05-28',NULL),(45,NULL,'Partner Program Manager','Nulla ipsum nulla veniam aut non quisquam. Quisquam in minus voluptatem quia quia. Velit similique repellendus sit voluptatem rem non eligendi.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',3,NULL,6,6,6,0,3,1100.00,1600.00,'monthly',1,6,4,2,112,0,2,'2025-05-10',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'42.816396','-75.358262',0,0,1,1,'published','approved','2025-03-07 05:07:17','2025-05-04 15:53:48',NULL,NULL,'2025-06-21',NULL),(46,NULL,'Principal Cloud Solutions Engineer','Perferendis aperiam laborum tenetur facilis corporis et rem. Ipsa atque neque quas nemo. Porro sapiente itaque aut neque dolores sit voluptates. Qui enim sapiente minus.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',16,NULL,3,3,3,1,4,1400.00,2700.00,'hourly',0,7,3,4,133,0,3,'2025-06-12',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'43.090662','-75.247573',0,0,1,1,'published','approved','2025-03-13 20:50:17','2025-05-04 15:53:48',NULL,NULL,'2025-06-13',NULL),(47,NULL,'Senior Cloud Solutions Engineer','Itaque non maiores laboriosam ipsum tenetur. Velit dolor facere eligendi dicta minus.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',17,NULL,5,5,5,0,4,700.00,2200.00,'weekly',1,9,4,4,102,0,10,'2025-06-23',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'43.498662','-76.315775',0,0,1,1,'published','approved','2025-03-10 00:51:21','2025-05-04 15:53:48',NULL,NULL,'2025-05-19',NULL),(48,NULL,'Senior Customer Success Manager','Aut et eum soluta et quisquam soluta dolores. Quas id recusandae tenetur repellat deserunt. Natus sed odio provident doloremque. Autem ut dolor placeat et ut.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',6,NULL,4,4,4,0,1,1000.00,2300.00,'yearly',0,7,2,5,91,0,9,'2025-06-25',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'42.636526','-76.172383',0,0,0,0,'published','approved','2025-03-14 11:14:30','2025-05-04 15:53:48',NULL,NULL,'2025-05-16',NULL),(49,NULL,'Inside Account Manager','Et consequatur totam enim voluptatibus. Adipisci iste dolorem debitis ut nulla reiciendis mollitia sit. Alias debitis sint assumenda exercitationem.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',1,NULL,4,4,4,1,5,1300.00,2200.00,'yearly',0,8,3,4,49,0,3,'2025-06-06',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'42.498615','-76.681883',0,0,1,1,'published','approved','2025-03-08 20:32:10','2025-05-04 15:53:48',NULL,NULL,'2025-06-03',NULL),(50,NULL,'UX Jobs Board','Rerum itaque sint qui sed perferendis voluptatum. Nostrum quia fugiat quos inventore velit qui officia. Sed modi maxime quisquam.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',6,NULL,4,4,4,0,3,1200.00,2700.00,'daily',0,8,4,1,115,0,5,'2025-05-25',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'42.636526','-76.172383',0,0,1,1,'published','approved','2025-04-08 20:40:44','2025-05-04 15:53:48',NULL,NULL,'2025-05-24',NULL),(51,NULL,'Senior Laravel Developer (TALL Stack)','Est eum repellendus sed quae enim. Pariatur ipsa consequatur dolores tenetur neque incidunt dolor. Sed amet ipsum velit qui. Quia officia vitae iure modi.','<h5>Responsibilities</h5>\n                <div>\n                    <p>As a Product Designer, you will work within a Product Delivery Team fused with UX, engineering, product and data talent.</p>\n                    <ul>\n                        <li>Have sound knowledge of commercial activities.</li>\n                        <li>Build next-generation web applications with a focus on the client side</li>\n                        <li>Work on multiple projects at once, and consistently meet draft deadlines</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Revise the work of previous designers to create a unified aesthetic for our brand materials</li>\n                    </ul>\n                </div>\n                <h5>Qualification </h5>\n                <div>\n                    <ul>\n                        <li>B.C.A / M.C.A under National University course complete.</li>\n                        <li>3 or more years of professional design experience</li>\n                        <li>have already graduated or are currently in any year of study</li>\n                        <li>Advanced degree or equivalent experience in graphic and web design</li>\n                    </ul>\n                </div>','',5,NULL,3,3,3,0,5,1100.00,1700.00,'hourly',1,2,1,2,90,0,8,'2025-05-23',1,'Botble\\JobBoard\\Models\\Account',0,0,0,'44.00971','-75.61614',0,0,0,0,'published','approved','2025-03-15 16:16:48','2025-05-04 15:53:48',NULL,NULL,'2025-05-11',NULL);
/*!40000 ALTER TABLE `jb_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_jobs_categories`
--

DROP TABLE IF EXISTS `jb_jobs_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_jobs_categories` (
  `job_id` bigint unsigned NOT NULL,
  `category_id` bigint unsigned NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_jobs_categories`
--

LOCK TABLES `jb_jobs_categories` WRITE;
/*!40000 ALTER TABLE `jb_jobs_categories` DISABLE KEYS */;
INSERT INTO `jb_jobs_categories` VALUES (1,1),(1,4),(1,6),(2,1),(2,4),(2,6),(3,1),(3,3),(3,7),(4,1),(4,2),(4,9),(5,1),(5,2),(5,8),(6,1),(6,2),(6,7),(7,1),(7,3),(7,6),(8,1),(8,2),(8,6),(9,1),(9,3),(9,9),(10,1),(10,4),(10,10),(11,1),(11,5),(11,7),(12,1),(12,4),(12,6),(13,1),(13,2),(13,9),(14,1),(14,2),(14,8),(15,1),(15,2),(15,9),(16,1),(16,5),(16,8),(17,1),(17,3),(17,6),(18,1),(18,2),(18,10),(19,1),(19,2),(19,6),(20,1),(20,4),(20,10),(21,1),(21,2),(21,7),(22,1),(22,5),(22,8),(23,1),(23,3),(23,7),(24,1),(24,5),(24,9),(25,1),(25,2),(25,7),(26,1),(26,3),(26,8),(27,1),(27,2),(27,9),(28,1),(28,2),(28,6),(29,1),(29,5),(29,9),(30,1),(30,2),(30,7),(31,1),(31,2),(31,7),(32,1),(32,5),(32,10),(33,1),(33,5),(33,6),(34,1),(34,2),(34,6),(35,1),(35,3),(35,6),(36,1),(36,2),(36,8),(37,1),(37,2),(37,9),(38,1),(38,4),(38,9),(39,1),(39,3),(39,7),(40,1),(40,5),(40,9),(41,1),(41,3),(41,8),(42,1),(42,3),(42,8),(43,1),(43,4),(43,6),(44,1),(44,5),(44,7),(45,1),(45,4),(45,8),(46,1),(46,5),(46,6),(47,1),(47,5),(47,9),(48,1),(48,5),(48,10),(49,1),(49,2),(49,9),(50,1),(50,2),(50,6),(51,1),(51,5),(51,8);
/*!40000 ALTER TABLE `jb_jobs_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_jobs_skills`
--

DROP TABLE IF EXISTS `jb_jobs_skills`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_jobs_skills` (
  `job_id` bigint unsigned NOT NULL,
  `job_skill_id` bigint unsigned NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_jobs_skills`
--

LOCK TABLES `jb_jobs_skills` WRITE;
/*!40000 ALTER TABLE `jb_jobs_skills` DISABLE KEYS */;
INSERT INTO `jb_jobs_skills` VALUES (1,7),(2,3),(3,7),(4,2),(5,7),(6,5),(7,1),(8,6),(9,1),(10,7),(11,5),(12,7),(13,6),(14,3),(15,8),(16,9),(17,3),(18,2),(19,7),(20,4),(21,7),(22,2),(23,1),(24,6),(25,7),(26,6),(27,3),(28,2),(29,8),(30,7),(31,2),(32,7),(33,4),(34,2),(35,3),(36,7),(37,7),(38,7),(39,7),(40,7),(41,2),(42,5),(43,7),(44,2),(45,5),(46,3),(47,4),(48,4),(49,4),(50,3),(51,9);
/*!40000 ALTER TABLE `jb_jobs_skills` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_jobs_tags`
--

DROP TABLE IF EXISTS `jb_jobs_tags`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_jobs_tags` (
  `job_id` bigint unsigned NOT NULL,
  `tag_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`job_id`,`tag_id`),
  KEY `jb_jobs_tags_job_id_index` (`job_id`),
  KEY `jb_jobs_tags_tag_id_index` (`tag_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_jobs_tags`
--

LOCK TABLES `jb_jobs_tags` WRITE;
/*!40000 ALTER TABLE `jb_jobs_tags` DISABLE KEYS */;
INSERT INTO `jb_jobs_tags` VALUES (1,1),(2,1),(3,0),(4,0),(4,1),(5,0),(5,1),(6,0),(7,0),(8,0),(8,1),(9,0),(10,1),(11,0),(11,1),(12,0),(12,1),(13,0),(13,1),(14,0),(14,1),(15,1),(16,1),(17,1),(18,0),(18,1),(19,1),(20,0),(21,1),(22,1),(23,0),(23,1),(24,0),(24,1),(25,0),(26,0),(27,0),(27,1),(28,1),(29,0),(29,1),(30,0),(30,1),(31,0),(31,1),(32,0),(33,1),(34,0),(34,1),(35,0),(35,1),(36,0),(37,0),(37,1),(38,0),(39,0),(39,1),(40,0),(40,1),(41,0),(41,1),(42,0),(42,1),(43,0),(44,1),(45,0),(45,1),(46,0),(47,0),(48,1),(49,1),(50,0),(51,0);
/*!40000 ALTER TABLE `jb_jobs_tags` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_jobs_translations`
--

DROP TABLE IF EXISTS `jb_jobs_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_jobs_translations` (
  `lang_code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jb_jobs_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(400) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `content` longtext COLLATE utf8mb4_unicode_ci,
  `address` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`lang_code`,`jb_jobs_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_jobs_translations`
--

LOCK TABLES `jb_jobs_translations` WRITE;
/*!40000 ALTER TABLE `jb_jobs_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `jb_jobs_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_jobs_types`
--

DROP TABLE IF EXISTS `jb_jobs_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_jobs_types` (
  `job_id` bigint unsigned NOT NULL,
  `job_type_id` bigint unsigned NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_jobs_types`
--

LOCK TABLES `jb_jobs_types` WRITE;
/*!40000 ALTER TABLE `jb_jobs_types` DISABLE KEYS */;
INSERT INTO `jb_jobs_types` VALUES (1,3),(2,1),(3,2),(4,2),(5,3),(6,5),(7,5),(8,2),(9,1),(10,1),(11,2),(12,1),(13,5),(14,5),(15,2),(16,5),(17,2),(18,1),(19,5),(20,1),(21,5),(22,2),(23,5),(24,4),(25,5),(26,3),(27,4),(28,1),(29,4),(30,1),(31,1),(32,1),(33,1),(34,4),(35,3),(36,5),(37,2),(38,1),(39,1),(40,5),(41,2),(42,3),(43,3),(44,1),(45,4),(46,1),(47,3),(48,4),(49,4),(50,4),(51,4);
/*!40000 ALTER TABLE `jb_jobs_types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_language_levels`
--

DROP TABLE IF EXISTS `jb_language_levels`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_language_levels` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `order` tinyint NOT NULL DEFAULT '0',
  `is_default` tinyint unsigned NOT NULL DEFAULT '0',
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_language_levels`
--

LOCK TABLES `jb_language_levels` WRITE;
/*!40000 ALTER TABLE `jb_language_levels` DISABLE KEYS */;
INSERT INTO `jb_language_levels` VALUES (1,'Expert',0,0,'published','2025-05-04 15:53:47','2025-05-04 15:53:47'),(2,'Intermediate',0,0,'published','2025-05-04 15:53:47','2025-05-04 15:53:47'),(3,'Beginner',0,0,'published','2025-05-04 15:53:47','2025-05-04 15:53:47');
/*!40000 ALTER TABLE `jb_language_levels` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_language_levels_translations`
--

DROP TABLE IF EXISTS `jb_language_levels_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_language_levels_translations` (
  `lang_code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jb_language_levels_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`lang_code`,`jb_language_levels_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_language_levels_translations`
--

LOCK TABLES `jb_language_levels_translations` WRITE;
/*!40000 ALTER TABLE `jb_language_levels_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `jb_language_levels_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_major_subjects`
--

DROP TABLE IF EXISTS `jb_major_subjects`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_major_subjects` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `order` tinyint NOT NULL DEFAULT '0',
  `is_default` tinyint unsigned NOT NULL DEFAULT '0',
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_major_subjects`
--

LOCK TABLES `jb_major_subjects` WRITE;
/*!40000 ALTER TABLE `jb_major_subjects` DISABLE KEYS */;
/*!40000 ALTER TABLE `jb_major_subjects` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_packages`
--

DROP TABLE IF EXISTS `jb_packages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_packages` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` double unsigned NOT NULL,
  `currency_id` bigint unsigned NOT NULL,
  `percent_save` int unsigned DEFAULT '0',
  `number_of_listings` int unsigned NOT NULL,
  `order` tinyint NOT NULL DEFAULT '0',
  `account_limit` int unsigned DEFAULT NULL,
  `is_default` tinyint unsigned NOT NULL DEFAULT '0',
  `features` text COLLATE utf8mb4_unicode_ci,
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `description` varchar(400) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_packages`
--

LOCK TABLES `jb_packages` WRITE;
/*!40000 ALTER TABLE `jb_packages` DISABLE KEYS */;
INSERT INTO `jb_packages` VALUES (1,'Basic Package',0,1,0,1,0,1,0,'\"[[{\\\"key\\\":\\\"text\\\",\\\"value\\\":\\\"Basic listing\\\"}],[{\\\"key\\\":\\\"text\\\",\\\"value\\\":\\\"Standard support\\\"}],[{\\\"key\\\":\\\"text\\\",\\\"value\\\":\\\"No featured listing\\\"}]]\"','published','2025-05-04 15:54:12','2025-05-04 15:54:12',NULL),(2,'Standard Package',250,1,0,1,0,NULL,1,'\"[[{\\\"key\\\":\\\"text\\\",\\\"value\\\":\\\"Standard listing\\\"}],[{\\\"key\\\":\\\"text\\\",\\\"value\\\":\\\"Standard support\\\"}],[{\\\"key\\\":\\\"text\\\",\\\"value\\\":\\\"No featured listing\\\"}]]\"','published','2025-05-04 15:54:12','2025-05-04 15:54:12',NULL),(3,'Professional Package',1000,1,20,5,0,NULL,0,'\"[[{\\\"key\\\":\\\"text\\\",\\\"value\\\":\\\"Professional listing\\\"}],[{\\\"key\\\":\\\"text\\\",\\\"value\\\":\\\"Priority support\\\"}],[{\\\"key\\\":\\\"text\\\",\\\"value\\\":\\\"No featured listing\\\"}]]\"','published','2025-05-04 15:54:12','2025-05-04 15:54:12',NULL),(4,'Premium Package',5000,1,20,50,0,NULL,0,'\"[[{\\\"key\\\":\\\"text\\\",\\\"value\\\":\\\"Featured listing\\\"}],[{\\\"key\\\":\\\"text\\\",\\\"value\\\":\\\"Top of search results\\\"}],[{\\\"key\\\":\\\"text\\\",\\\"value\\\":\\\"Highlighted listing\\\"}],[{\\\"key\\\":\\\"text\\\",\\\"value\\\":\\\"Social media promotion\\\"}]]\"','published','2025-05-04 15:54:12','2025-05-04 15:54:12',NULL);
/*!40000 ALTER TABLE `jb_packages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_packages_translations`
--

DROP TABLE IF EXISTS `jb_packages_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_packages_translations` (
  `lang_code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jb_packages_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(400) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `features` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`lang_code`,`jb_packages_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_packages_translations`
--

LOCK TABLES `jb_packages_translations` WRITE;
/*!40000 ALTER TABLE `jb_packages_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `jb_packages_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_reviews`
--

DROP TABLE IF EXISTS `jb_reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_reviews` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `reviewable_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reviewable_id` bigint unsigned NOT NULL,
  `created_by_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_by_id` bigint unsigned NOT NULL,
  `star` double NOT NULL,
  `review` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `reviews_unique` (`reviewable_id`,`reviewable_type`,`created_by_id`,`created_by_type`),
  KEY `jb_reviews_reviewable_type_reviewable_id_index` (`reviewable_type`,`reviewable_id`),
  KEY `jb_reviews_created_by_type_created_by_id_index` (`created_by_type`,`created_by_id`),
  KEY `jb_reviews_reviewable_id_reviewable_type_status_index` (`reviewable_id`,`reviewable_type`,`status`)
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_reviews`
--

LOCK TABLES `jb_reviews` WRITE;
/*!40000 ALTER TABLE `jb_reviews` DISABLE KEYS */;
INSERT INTO `jb_reviews` VALUES (1,'Botble\\JobBoard\\Models\\Company',7,'Botble\\JobBoard\\Models\\Account',94,4,'Cool template. Excellent code quality. The support responds very quickly, which is very rare on themeforest and codecanyon.net, I buy a lot of templates, and everyone will have a response from technical support for two or three days. Thanks to tech support. I recommend to buy.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(2,'Botble\\JobBoard\\Models\\Account',87,'Botble\\JobBoard\\Models\\Company',9,3,'As a developer I reviewed this script. This is really awesome ecommerce script. I have convinced when I noticed that it\'s built on fully WordPress concept.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(3,'Botble\\JobBoard\\Models\\Account',73,'Botble\\JobBoard\\Models\\Company',13,4,'As a developer I reviewed this script. This is really awesome ecommerce script. I have convinced when I noticed that it\'s built on fully WordPress concept.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(4,'Botble\\JobBoard\\Models\\Company',19,'Botble\\JobBoard\\Models\\Account',12,3,'It\'s not my first experience here on Codecanyon and I can honestly tell you all that Botble puts a LOT of effort into the support. They answer so fast, they helped me tons of times. REALLY by far THE BEST EXPERIENCE on Codecanyon. Those guys at Botble are so good that they deserve 5 stars. I recommend them, I trust them and I can\'t wait to see what they will sell in a near future. Thank you Botble :)','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(5,'Botble\\JobBoard\\Models\\Account',19,'Botble\\JobBoard\\Models\\Company',12,4,'The best store template! Excellent coding! Very good support! Thank you so much for all the help, I really appreciated.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(6,'Botble\\JobBoard\\Models\\Company',8,'Botble\\JobBoard\\Models\\Account',91,4,'Customer Support are grade (A*), however the code is a way too over engineered for it\'s purpose.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(7,'Botble\\JobBoard\\Models\\Account',35,'Botble\\JobBoard\\Models\\Company',6,4,'The best ecommerce CMS! Excellent coding! best support service! Thank you so much..... I really like your hard work.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(8,'Botble\\JobBoard\\Models\\Account',22,'Botble\\JobBoard\\Models\\Company',8,2,'Perfect +++++++++ i love it really also i get to fast ticket answers... Thanks Lot BOTBLE Teams','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(9,'Botble\\JobBoard\\Models\\Account',72,'Botble\\JobBoard\\Models\\Company',12,5,'Best ecommerce CMS online store!','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(10,'Botble\\JobBoard\\Models\\Account',100,'Botble\\JobBoard\\Models\\Company',18,3,'The code is good, in general, if you like it, can you give it 5 stars?','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(11,'Botble\\JobBoard\\Models\\Company',15,'Botble\\JobBoard\\Models\\Account',14,1,'The best store template! Excellent coding! Very good support! Thank you so much for all the help, I really appreciated.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(12,'Botble\\JobBoard\\Models\\Account',35,'Botble\\JobBoard\\Models\\Company',11,4,'Best ecommerce CMS online store!','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(13,'Botble\\JobBoard\\Models\\Account',34,'Botble\\JobBoard\\Models\\Company',10,2,'Ok good product. I have some issues in customizations. But its not correct to blame the developer. The product is good. Good luck for your business.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(14,'Botble\\JobBoard\\Models\\Account',95,'Botble\\JobBoard\\Models\\Company',15,2,'It\'s not my first experience here on Codecanyon and I can honestly tell you all that Botble puts a LOT of effort into the support. They answer so fast, they helped me tons of times. REALLY by far THE BEST EXPERIENCE on Codecanyon. Those guys at Botble are so good that they deserve 5 stars. I recommend them, I trust them and I can\'t wait to see what they will sell in a near future. Thank you Botble :)','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(15,'Botble\\JobBoard\\Models\\Company',7,'Botble\\JobBoard\\Models\\Account',88,3,'The script is the best of its class, fast, easy to implement and work with , and the most important thing is the great support team , Recommend with no doubt.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(16,'Botble\\JobBoard\\Models\\Company',10,'Botble\\JobBoard\\Models\\Account',13,3,'Cool template. Excellent code quality. The support responds very quickly, which is very rare on themeforest and codecanyon.net, I buy a lot of templates, and everyone will have a response from technical support for two or three days. Thanks to tech support. I recommend to buy.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(17,'Botble\\JobBoard\\Models\\Account',25,'Botble\\JobBoard\\Models\\Company',16,5,'Very enthusiastic support! Excellent code is written. It\'s a true pleasure working with.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(18,'Botble\\JobBoard\\Models\\Company',3,'Botble\\JobBoard\\Models\\Account',7,4,'Good app, good backup service and support. Good documentation.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(19,'Botble\\JobBoard\\Models\\Company',7,'Botble\\JobBoard\\Models\\Account',72,1,'I Love this Script. I also found how to add other fees. Now I just wait the BIG update for the Marketplace with the Bulk Import. Just do not forget to make it to be Multi-language for us the Botble Fans.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(20,'Botble\\JobBoard\\Models\\Account',60,'Botble\\JobBoard\\Models\\Company',19,1,'The script is the best of its class, fast, easy to implement and work with , and the most important thing is the great support team , Recommend with no doubt.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(21,'Botble\\JobBoard\\Models\\Account',67,'Botble\\JobBoard\\Models\\Company',5,1,'The script is the best of its class, fast, easy to implement and work with , and the most important thing is the great support team , Recommend with no doubt.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(22,'Botble\\JobBoard\\Models\\Account',13,'Botble\\JobBoard\\Models\\Company',19,2,'We have received brilliant service support and will be expanding the features with the developer. Nice product!','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(23,'Botble\\JobBoard\\Models\\Company',20,'Botble\\JobBoard\\Models\\Account',11,2,'The best ecommerce CMS! Excellent coding! best support service! Thank you so much..... I really like your hard work.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(24,'Botble\\JobBoard\\Models\\Company',8,'Botble\\JobBoard\\Models\\Account',19,2,'Second or third time that I buy a Botble product, happy with the products and support. You guys do a good job :)','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(25,'Botble\\JobBoard\\Models\\Company',12,'Botble\\JobBoard\\Models\\Account',37,5,'Best ecommerce CMS online store!','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(26,'Botble\\JobBoard\\Models\\Company',15,'Botble\\JobBoard\\Models\\Account',1,2,'Great E-commerce system. And much more : Wonderful Customer Support.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(27,'Botble\\JobBoard\\Models\\Company',19,'Botble\\JobBoard\\Models\\Account',41,5,'Solution is too robust for our purpose so we didn\'t use it at the end. But I appreciate customer support during initial configuration.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(28,'Botble\\JobBoard\\Models\\Company',10,'Botble\\JobBoard\\Models\\Account',17,4,'Good app, good backup service and support. Good documentation.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(29,'Botble\\JobBoard\\Models\\Company',2,'Botble\\JobBoard\\Models\\Account',22,3,'Clean & perfect source code','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(30,'Botble\\JobBoard\\Models\\Account',87,'Botble\\JobBoard\\Models\\Company',11,2,'These guys are amazing! Responses immediately, amazing support and help... I immediately feel at ease after Purchasing..','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(31,'Botble\\JobBoard\\Models\\Company',10,'Botble\\JobBoard\\Models\\Account',55,4,'Solution is too robust for our purpose so we didn\'t use it at the end. But I appreciate customer support during initial configuration.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(32,'Botble\\JobBoard\\Models\\Account',77,'Botble\\JobBoard\\Models\\Company',3,4,'Customer Support are grade (A*), however the code is a way too over engineered for it\'s purpose.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(33,'Botble\\JobBoard\\Models\\Account',86,'Botble\\JobBoard\\Models\\Company',6,5,'It\'s not my first experience here on Codecanyon and I can honestly tell you all that Botble puts a LOT of effort into the support. They answer so fast, they helped me tons of times. REALLY by far THE BEST EXPERIENCE on Codecanyon. Those guys at Botble are so good that they deserve 5 stars. I recommend them, I trust them and I can\'t wait to see what they will sell in a near future. Thank you Botble :)','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(34,'Botble\\JobBoard\\Models\\Company',7,'Botble\\JobBoard\\Models\\Account',90,1,'The code is good, in general, if you like it, can you give it 5 stars?','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(35,'Botble\\JobBoard\\Models\\Company',12,'Botble\\JobBoard\\Models\\Account',42,1,'It\'s not my first experience here on Codecanyon and I can honestly tell you all that Botble puts a LOT of effort into the support. They answer so fast, they helped me tons of times. REALLY by far THE BEST EXPERIENCE on Codecanyon. Those guys at Botble are so good that they deserve 5 stars. I recommend them, I trust them and I can\'t wait to see what they will sell in a near future. Thank you Botble :)','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(36,'Botble\\JobBoard\\Models\\Company',8,'Botble\\JobBoard\\Models\\Account',17,5,'The best ecommerce CMS! Excellent coding! best support service! Thank you so much..... I really like your hard work.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(37,'Botble\\JobBoard\\Models\\Company',7,'Botble\\JobBoard\\Models\\Account',65,4,'Good app, good backup service and support. Good documentation.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(38,'Botble\\JobBoard\\Models\\Company',4,'Botble\\JobBoard\\Models\\Account',13,2,'Very enthusiastic support! Excellent code is written. It\'s a true pleasure working with.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(39,'Botble\\JobBoard\\Models\\Company',6,'Botble\\JobBoard\\Models\\Account',22,1,'I Love this Script. I also found how to add other fees. Now I just wait the BIG update for the Marketplace with the Bulk Import. Just do not forget to make it to be Multi-language for us the Botble Fans.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(40,'Botble\\JobBoard\\Models\\Company',20,'Botble\\JobBoard\\Models\\Account',12,3,'We have received brilliant service support and will be expanding the features with the developer. Nice product!','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(41,'Botble\\JobBoard\\Models\\Company',3,'Botble\\JobBoard\\Models\\Account',69,2,'Second or third time that I buy a Botble product, happy with the products and support. You guys do a good job :)','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(42,'Botble\\JobBoard\\Models\\Account',14,'Botble\\JobBoard\\Models\\Company',5,5,'These guys are amazing! Responses immediately, amazing support and help... I immediately feel at ease after Purchasing..','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(43,'Botble\\JobBoard\\Models\\Company',15,'Botble\\JobBoard\\Models\\Account',98,1,'Great system, great support, good job Botble. I\'m looking forward to more great functional plugins.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(44,'Botble\\JobBoard\\Models\\Account',21,'Botble\\JobBoard\\Models\\Company',13,3,'Great system, great support, good job Botble. I\'m looking forward to more great functional plugins.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(45,'Botble\\JobBoard\\Models\\Company',15,'Botble\\JobBoard\\Models\\Account',31,1,'Great E-commerce system. And much more : Wonderful Customer Support.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(46,'Botble\\JobBoard\\Models\\Company',6,'Botble\\JobBoard\\Models\\Account',40,2,'Ok good product. I have some issues in customizations. But its not correct to blame the developer. The product is good. Good luck for your business.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(47,'Botble\\JobBoard\\Models\\Account',36,'Botble\\JobBoard\\Models\\Company',12,4,'Perfect +++++++++ i love it really also i get to fast ticket answers... Thanks Lot BOTBLE Teams','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(48,'Botble\\JobBoard\\Models\\Account',55,'Botble\\JobBoard\\Models\\Company',14,4,'These guys are amazing! Responses immediately, amazing support and help... I immediately feel at ease after Purchasing..','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(49,'Botble\\JobBoard\\Models\\Account',5,'Botble\\JobBoard\\Models\\Company',11,3,'We have received brilliant service support and will be expanding the features with the developer. Nice product!','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(50,'Botble\\JobBoard\\Models\\Company',20,'Botble\\JobBoard\\Models\\Account',48,3,'Customer Support are grade (A*), however the code is a way too over engineered for it\'s purpose.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(51,'Botble\\JobBoard\\Models\\Account',50,'Botble\\JobBoard\\Models\\Company',16,1,'These guys are amazing! Responses immediately, amazing support and help... I immediately feel at ease after Purchasing..','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(52,'Botble\\JobBoard\\Models\\Company',12,'Botble\\JobBoard\\Models\\Account',41,5,'Cool template. Excellent code quality. The support responds very quickly, which is very rare on themeforest and codecanyon.net, I buy a lot of templates, and everyone will have a response from technical support for two or three days. Thanks to tech support. I recommend to buy.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(53,'Botble\\JobBoard\\Models\\Account',38,'Botble\\JobBoard\\Models\\Company',15,5,'Solution is too robust for our purpose so we didn\'t use it at the end. But I appreciate customer support during initial configuration.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(54,'Botble\\JobBoard\\Models\\Account',74,'Botble\\JobBoard\\Models\\Company',1,3,'Great system, great support, good job Botble. I\'m looking forward to more great functional plugins.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(55,'Botble\\JobBoard\\Models\\Company',5,'Botble\\JobBoard\\Models\\Account',77,4,'Perfect +++++++++ i love it really also i get to fast ticket answers... Thanks Lot BOTBLE Teams','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(56,'Botble\\JobBoard\\Models\\Company',10,'Botble\\JobBoard\\Models\\Account',85,3,'This web app is really good in design, code quality & features. Besides, the customer support provided by the Botble team was really fast & helpful. You guys are awesome!','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(57,'Botble\\JobBoard\\Models\\Account',19,'Botble\\JobBoard\\Models\\Company',4,1,'Great system, great support, good job Botble. I\'m looking forward to more great functional plugins.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(58,'Botble\\JobBoard\\Models\\Company',1,'Botble\\JobBoard\\Models\\Account',86,5,'As a developer I reviewed this script. This is really awesome ecommerce script. I have convinced when I noticed that it\'s built on fully WordPress concept.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(59,'Botble\\JobBoard\\Models\\Account',22,'Botble\\JobBoard\\Models\\Company',7,1,'Solution is too robust for our purpose so we didn\'t use it at the end. But I appreciate customer support during initial configuration.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(60,'Botble\\JobBoard\\Models\\Company',19,'Botble\\JobBoard\\Models\\Account',69,3,'Good app, good backup service and support. Good documentation.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(61,'Botble\\JobBoard\\Models\\Company',1,'Botble\\JobBoard\\Models\\Account',67,5,'Second or third time that I buy a Botble product, happy with the products and support. You guys do a good job :)','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(62,'Botble\\JobBoard\\Models\\Account',58,'Botble\\JobBoard\\Models\\Company',8,4,'Customer Support are grade (A*), however the code is a way too over engineered for it\'s purpose.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(63,'Botble\\JobBoard\\Models\\Account',77,'Botble\\JobBoard\\Models\\Company',6,1,'Those guys now what they are doing, the release such a good product that it\'s a pleasure to work with ! Even when I was stuck on the project, I created a ticket and the next day it was replied by the team. GOOD JOB guys. I love working with them :)','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(64,'Botble\\JobBoard\\Models\\Account',49,'Botble\\JobBoard\\Models\\Company',13,4,'Best ecommerce CMS online store!','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(65,'Botble\\JobBoard\\Models\\Account',82,'Botble\\JobBoard\\Models\\Company',3,4,'I Love this Script. I also found how to add other fees. Now I just wait the BIG update for the Marketplace with the Bulk Import. Just do not forget to make it to be Multi-language for us the Botble Fans.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(66,'Botble\\JobBoard\\Models\\Company',13,'Botble\\JobBoard\\Models\\Account',6,5,'I Love this Script. I also found how to add other fees. Now I just wait the BIG update for the Marketplace with the Bulk Import. Just do not forget to make it to be Multi-language for us the Botble Fans.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(67,'Botble\\JobBoard\\Models\\Company',16,'Botble\\JobBoard\\Models\\Account',88,3,'I Love this Script. I also found how to add other fees. Now I just wait the BIG update for the Marketplace with the Bulk Import. Just do not forget to make it to be Multi-language for us the Botble Fans.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(68,'Botble\\JobBoard\\Models\\Account',45,'Botble\\JobBoard\\Models\\Company',17,5,'Good app, good backup service and support. Good documentation.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(69,'Botble\\JobBoard\\Models\\Account',28,'Botble\\JobBoard\\Models\\Company',12,5,'As a developer I reviewed this script. This is really awesome ecommerce script. I have convinced when I noticed that it\'s built on fully WordPress concept.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(70,'Botble\\JobBoard\\Models\\Account',49,'Botble\\JobBoard\\Models\\Company',15,4,'Amazing code, amazing support. Overall, im really confident in Botble and im happy I made the right choice! Thank you so much guys for coding this masterpiece','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(71,'Botble\\JobBoard\\Models\\Account',97,'Botble\\JobBoard\\Models\\Company',16,2,'This script is well coded and is super fast. The support is pretty quick. Very patient and helpful team. I strongly recommend it and they deserve more than 5 stars.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(72,'Botble\\JobBoard\\Models\\Company',12,'Botble\\JobBoard\\Models\\Account',84,2,'Very enthusiastic support! Excellent code is written. It\'s a true pleasure working with.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(73,'Botble\\JobBoard\\Models\\Company',16,'Botble\\JobBoard\\Models\\Account',57,3,'The best store template! Excellent coding! Very good support! Thank you so much for all the help, I really appreciated.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(74,'Botble\\JobBoard\\Models\\Account',39,'Botble\\JobBoard\\Models\\Company',10,1,'Great system, great support, good job Botble. I\'m looking forward to more great functional plugins.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(75,'Botble\\JobBoard\\Models\\Account',98,'Botble\\JobBoard\\Models\\Company',14,4,'Amazing code, amazing support. Overall, im really confident in Botble and im happy I made the right choice! Thank you so much guys for coding this masterpiece','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(76,'Botble\\JobBoard\\Models\\Account',94,'Botble\\JobBoard\\Models\\Company',8,3,'This script is well coded and is super fast. The support is pretty quick. Very patient and helpful team. I strongly recommend it and they deserve more than 5 stars.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(77,'Botble\\JobBoard\\Models\\Company',2,'Botble\\JobBoard\\Models\\Account',31,5,'Cool template. Excellent code quality. The support responds very quickly, which is very rare on themeforest and codecanyon.net, I buy a lot of templates, and everyone will have a response from technical support for two or three days. Thanks to tech support. I recommend to buy.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(78,'Botble\\JobBoard\\Models\\Account',80,'Botble\\JobBoard\\Models\\Company',20,2,'I Love this Script. I also found how to add other fees. Now I just wait the BIG update for the Marketplace with the Bulk Import. Just do not forget to make it to be Multi-language for us the Botble Fans.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(80,'Botble\\JobBoard\\Models\\Account',53,'Botble\\JobBoard\\Models\\Company',6,3,'Ok good product. I have some issues in customizations. But its not correct to blame the developer. The product is good. Good luck for your business.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(81,'Botble\\JobBoard\\Models\\Company',13,'Botble\\JobBoard\\Models\\Account',12,5,'Clean & perfect source code','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(82,'Botble\\JobBoard\\Models\\Account',61,'Botble\\JobBoard\\Models\\Company',13,5,'Second or third time that I buy a Botble product, happy with the products and support. You guys do a good job :)','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(83,'Botble\\JobBoard\\Models\\Company',7,'Botble\\JobBoard\\Models\\Account',53,3,'As a developer I reviewed this script. This is really awesome ecommerce script. I have convinced when I noticed that it\'s built on fully WordPress concept.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(84,'Botble\\JobBoard\\Models\\Company',2,'Botble\\JobBoard\\Models\\Account',60,4,'Those guys now what they are doing, the release such a good product that it\'s a pleasure to work with ! Even when I was stuck on the project, I created a ticket and the next day it was replied by the team. GOOD JOB guys. I love working with them :)','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(85,'Botble\\JobBoard\\Models\\Account',95,'Botble\\JobBoard\\Models\\Company',14,2,'Clean & perfect source code','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(86,'Botble\\JobBoard\\Models\\Company',19,'Botble\\JobBoard\\Models\\Account',32,2,'It\'s not my first experience here on Codecanyon and I can honestly tell you all that Botble puts a LOT of effort into the support. They answer so fast, they helped me tons of times. REALLY by far THE BEST EXPERIENCE on Codecanyon. Those guys at Botble are so good that they deserve 5 stars. I recommend them, I trust them and I can\'t wait to see what they will sell in a near future. Thank you Botble :)','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(87,'Botble\\JobBoard\\Models\\Account',78,'Botble\\JobBoard\\Models\\Company',18,5,'The code is good, in general, if you like it, can you give it 5 stars?','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(88,'Botble\\JobBoard\\Models\\Account',68,'Botble\\JobBoard\\Models\\Company',12,4,'It\'s not my first experience here on Codecanyon and I can honestly tell you all that Botble puts a LOT of effort into the support. They answer so fast, they helped me tons of times. REALLY by far THE BEST EXPERIENCE on Codecanyon. Those guys at Botble are so good that they deserve 5 stars. I recommend them, I trust them and I can\'t wait to see what they will sell in a near future. Thank you Botble :)','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(89,'Botble\\JobBoard\\Models\\Company',7,'Botble\\JobBoard\\Models\\Account',63,3,'Very enthusiastic support! Excellent code is written. It\'s a true pleasure working with.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(90,'Botble\\JobBoard\\Models\\Company',6,'Botble\\JobBoard\\Models\\Account',99,3,'Very enthusiastic support! Excellent code is written. It\'s a true pleasure working with.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(91,'Botble\\JobBoard\\Models\\Company',13,'Botble\\JobBoard\\Models\\Account',63,2,'Customer Support are grade (A*), however the code is a way too over engineered for it\'s purpose.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(92,'Botble\\JobBoard\\Models\\Account',8,'Botble\\JobBoard\\Models\\Company',8,2,'Good app, good backup service and support. Good documentation.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(93,'Botble\\JobBoard\\Models\\Account',71,'Botble\\JobBoard\\Models\\Company',4,1,'This web app is really good in design, code quality & features. Besides, the customer support provided by the Botble team was really fast & helpful. You guys are awesome!','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(94,'Botble\\JobBoard\\Models\\Company',20,'Botble\\JobBoard\\Models\\Account',96,5,'The code is good, in general, if you like it, can you give it 5 stars?','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(95,'Botble\\JobBoard\\Models\\Account',75,'Botble\\JobBoard\\Models\\Company',2,5,'Clean & perfect source code','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(96,'Botble\\JobBoard\\Models\\Account',35,'Botble\\JobBoard\\Models\\Company',16,5,'Amazing code, amazing support. Overall, im really confident in Botble and im happy I made the right choice! Thank you so much guys for coding this masterpiece','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(97,'Botble\\JobBoard\\Models\\Account',98,'Botble\\JobBoard\\Models\\Company',13,4,'Second or third time that I buy a Botble product, happy with the products and support. You guys do a good job :)','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(98,'Botble\\JobBoard\\Models\\Account',31,'Botble\\JobBoard\\Models\\Company',11,1,'Customer Support are grade (A*), however the code is a way too over engineered for it\'s purpose.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(99,'Botble\\JobBoard\\Models\\Company',19,'Botble\\JobBoard\\Models\\Account',62,3,'Good app, good backup service and support. Good documentation.','published','2025-05-04 15:54:12','2025-05-04 15:54:12'),(100,'Botble\\JobBoard\\Models\\Account',4,'Botble\\JobBoard\\Models\\Company',16,1,'Solution is too robust for our purpose so we didn\'t use it at the end. But I appreciate customer support during initial configuration.','published','2025-05-04 15:54:12','2025-05-04 15:54:12');
/*!40000 ALTER TABLE `jb_reviews` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_saved_jobs`
--

DROP TABLE IF EXISTS `jb_saved_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_saved_jobs` (
  `account_id` bigint unsigned NOT NULL,
  `job_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`account_id`,`job_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_saved_jobs`
--

LOCK TABLES `jb_saved_jobs` WRITE;
/*!40000 ALTER TABLE `jb_saved_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jb_saved_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_tags`
--

DROP TABLE IF EXISTS `jb_tags`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_tags` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(400) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_tags`
--

LOCK TABLES `jb_tags` WRITE;
/*!40000 ALTER TABLE `jb_tags` DISABLE KEYS */;
/*!40000 ALTER TABLE `jb_tags` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_tags_translations`
--

DROP TABLE IF EXISTS `jb_tags_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_tags_translations` (
  `lang_code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jb_tags_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`lang_code`,`jb_tags_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_tags_translations`
--

LOCK TABLES `jb_tags_translations` WRITE;
/*!40000 ALTER TABLE `jb_tags_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `jb_tags_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jb_transactions`
--

DROP TABLE IF EXISTS `jb_transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jb_transactions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `credits` int unsigned NOT NULL,
  `description` varchar(400) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `account_id` bigint unsigned DEFAULT NULL,
  `type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'add',
  `payment_id` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jb_transactions`
--

LOCK TABLES `jb_transactions` WRITE;
/*!40000 ALTER TABLE `jb_transactions` DISABLE KEYS */;
/*!40000 ALTER TABLE `jb_transactions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `language_meta`
--

DROP TABLE IF EXISTS `language_meta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `language_meta` (
  `lang_meta_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `lang_meta_code` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `lang_meta_origin` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reference_id` bigint unsigned NOT NULL,
  `reference_type` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`lang_meta_id`),
  KEY `language_meta_reference_id_index` (`reference_id`),
  KEY `meta_code_index` (`lang_meta_code`),
  KEY `meta_origin_index` (`lang_meta_origin`),
  KEY `meta_reference_type_index` (`reference_type`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `language_meta`
--

LOCK TABLES `language_meta` WRITE;
/*!40000 ALTER TABLE `language_meta` DISABLE KEYS */;
INSERT INTO `language_meta` VALUES (1,'en_US','197351224d312e5256219d7eaf36727e',1,'Botble\\Menu\\Models\\MenuLocation'),(2,'en_US','e051722f3fb63c12f8d06144d4b123bd',1,'Botble\\Menu\\Models\\Menu'),(3,'en_US','faf747518e15ad328622946b34df6599',2,'Botble\\Menu\\Models\\Menu'),(4,'en_US','76d4c34cd2a742647fac37daa5f93047',3,'Botble\\Menu\\Models\\Menu'),(5,'en_US','25dead0e985d0d6f1b99ce948b32515b',4,'Botble\\Menu\\Models\\Menu'),(6,'en_US','9a4a5e122488eb32cbb5ad718f9a5cbd',5,'Botble\\Menu\\Models\\Menu');
/*!40000 ALTER TABLE `language_meta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `languages`
--

DROP TABLE IF EXISTS `languages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `languages` (
  `lang_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `lang_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `lang_locale` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `lang_code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `lang_flag` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `lang_is_default` tinyint unsigned NOT NULL DEFAULT '0',
  `lang_order` int NOT NULL DEFAULT '0',
  `lang_is_rtl` tinyint unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`lang_id`),
  KEY `lang_locale_index` (`lang_locale`),
  KEY `lang_code_index` (`lang_code`),
  KEY `lang_is_default_index` (`lang_is_default`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `languages`
--

LOCK TABLES `languages` WRITE;
/*!40000 ALTER TABLE `languages` DISABLE KEYS */;
INSERT INTO `languages` VALUES (1,'English','en','en_US','us',1,0,0);
/*!40000 ALTER TABLE `languages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `media_files`
--

DROP TABLE IF EXISTS `media_files`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `media_files` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `alt` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `folder_id` bigint unsigned NOT NULL DEFAULT '0',
  `mime_type` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `size` int NOT NULL,
  `url` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `visibility` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'public',
  PRIMARY KEY (`id`),
  KEY `media_files_user_id_index` (`user_id`),
  KEY `media_files_index` (`folder_id`,`user_id`,`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=202 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `media_files`
--

LOCK TABLES `media_files` WRITE;
/*!40000 ALTER TABLE `media_files` DISABLE KEYS */;
INSERT INTO `media_files` VALUES (41,0,'acer','acer',3,'image/png',285,'our-partners/acer.png','[]','2025-05-04 15:53:41','2025-05-04 15:53:41',NULL,'public'),(42,0,'asus','asus',3,'image/png',314,'our-partners/asus.png','[]','2025-05-04 15:53:41','2025-05-04 15:53:41',NULL,'public'),(43,0,'dell','dell',3,'image/png',296,'our-partners/dell.png','[]','2025-05-04 15:53:41','2025-05-04 15:53:41',NULL,'public'),(44,0,'microsoft','microsoft',3,'image/png',287,'our-partners/microsoft.png','[]','2025-05-04 15:53:41','2025-05-04 15:53:41',NULL,'public'),(45,0,'nokia','nokia',3,'image/png',308,'our-partners/nokia.png','[]','2025-05-04 15:53:41','2025-05-04 15:53:41',NULL,'public'),(46,0,'1','1',4,'image/jpeg',9803,'news/1.jpg','[]','2025-05-04 15:53:41','2025-05-04 15:53:41',NULL,'public'),(47,0,'10','10',4,'image/jpeg',9803,'news/10.jpg','[]','2025-05-04 15:53:41','2025-05-04 15:53:41',NULL,'public'),(48,0,'11','11',4,'image/jpeg',9803,'news/11.jpg','[]','2025-05-04 15:53:41','2025-05-04 15:53:41',NULL,'public'),(49,0,'12','12',4,'image/jpeg',9803,'news/12.jpg','[]','2025-05-04 15:53:41','2025-05-04 15:53:41',NULL,'public'),(50,0,'13','13',4,'image/jpeg',9803,'news/13.jpg','[]','2025-05-04 15:53:41','2025-05-04 15:53:41',NULL,'public'),(51,0,'14','14',4,'image/jpeg',9803,'news/14.jpg','[]','2025-05-04 15:53:41','2025-05-04 15:53:41',NULL,'public'),(52,0,'15','15',4,'image/jpeg',9803,'news/15.jpg','[]','2025-05-04 15:53:41','2025-05-04 15:53:41',NULL,'public'),(53,0,'16','16',4,'image/jpeg',9803,'news/16.jpg','[]','2025-05-04 15:53:41','2025-05-04 15:53:41',NULL,'public'),(54,0,'2','2',4,'image/jpeg',9803,'news/2.jpg','[]','2025-05-04 15:53:41','2025-05-04 15:53:41',NULL,'public'),(55,0,'3','3',4,'image/jpeg',9803,'news/3.jpg','[]','2025-05-04 15:53:42','2025-05-04 15:53:42',NULL,'public'),(56,0,'4','4',4,'image/jpeg',9803,'news/4.jpg','[]','2025-05-04 15:53:42','2025-05-04 15:53:42',NULL,'public'),(57,0,'5','5',4,'image/jpeg',9803,'news/5.jpg','[]','2025-05-04 15:53:42','2025-05-04 15:53:42',NULL,'public'),(58,0,'6','6',4,'image/jpeg',9803,'news/6.jpg','[]','2025-05-04 15:53:42','2025-05-04 15:53:42',NULL,'public'),(59,0,'7','7',4,'image/jpeg',9803,'news/7.jpg','[]','2025-05-04 15:53:42','2025-05-04 15:53:42',NULL,'public'),(60,0,'8','8',4,'image/jpeg',9803,'news/8.jpg','[]','2025-05-04 15:53:42','2025-05-04 15:53:42',NULL,'public'),(61,0,'9','9',4,'image/jpeg',9803,'news/9.jpg','[]','2025-05-04 15:53:42','2025-05-04 15:53:42',NULL,'public'),(62,0,'cover-image1','cover-image1',4,'image/png',9803,'news/cover-image1.png','[]','2025-05-04 15:53:42','2025-05-04 15:53:42',NULL,'public'),(63,0,'cover-image2','cover-image2',4,'image/png',9803,'news/cover-image2.png','[]','2025-05-04 15:53:42','2025-05-04 15:53:42',NULL,'public'),(64,0,'cover-image3','cover-image3',4,'image/png',9803,'news/cover-image3.png','[]','2025-05-04 15:53:42','2025-05-04 15:53:42',NULL,'public'),(65,0,'img-news1','img-news1',4,'image/png',9803,'news/img-news1.png','[]','2025-05-04 15:53:42','2025-05-04 15:53:42',NULL,'public'),(66,0,'img-news2','img-news2',4,'image/png',9803,'news/img-news2.png','[]','2025-05-04 15:53:42','2025-05-04 15:53:42',NULL,'public'),(67,0,'img-news3','img-news3',4,'image/png',9803,'news/img-news3.png','[]','2025-05-04 15:53:42','2025-05-04 15:53:42',NULL,'public'),(68,0,'1','1',5,'image/jpeg',6977,'galleries/1.jpg','[]','2025-05-04 15:53:42','2025-05-04 15:53:42',NULL,'public'),(69,0,'10','10',5,'image/jpeg',9803,'galleries/10.jpg','[]','2025-05-04 15:53:42','2025-05-04 15:53:42',NULL,'public'),(70,0,'2','2',5,'image/jpeg',6977,'galleries/2.jpg','[]','2025-05-04 15:53:42','2025-05-04 15:53:42',NULL,'public'),(71,0,'3','3',5,'image/jpeg',6977,'galleries/3.jpg','[]','2025-05-04 15:53:42','2025-05-04 15:53:42',NULL,'public'),(72,0,'4','4',5,'image/jpeg',6977,'galleries/4.jpg','[]','2025-05-04 15:53:42','2025-05-04 15:53:42',NULL,'public'),(73,0,'5','5',5,'image/jpeg',6977,'galleries/5.jpg','[]','2025-05-04 15:53:42','2025-05-04 15:53:42',NULL,'public'),(74,0,'6','6',5,'image/jpeg',6977,'galleries/6.jpg','[]','2025-05-04 15:53:42','2025-05-04 15:53:42',NULL,'public'),(75,0,'7','7',5,'image/jpeg',6977,'galleries/7.jpg','[]','2025-05-04 15:53:42','2025-05-04 15:53:42',NULL,'public'),(76,0,'8','8',5,'image/jpeg',9803,'galleries/8.jpg','[]','2025-05-04 15:53:42','2025-05-04 15:53:42',NULL,'public'),(77,0,'9','9',5,'image/jpeg',9803,'galleries/9.jpg','[]','2025-05-04 15:53:42','2025-05-04 15:53:42',NULL,'public'),(78,0,'widget-banner','widget-banner',6,'image/png',11079,'widgets/widget-banner.png','[]','2025-05-04 15:53:43','2025-05-04 15:53:43',NULL,'public'),(79,0,'404','404',7,'image/png',10947,'general/404.png','[]','2025-05-04 15:53:43','2025-05-04 15:53:43',NULL,'public'),(80,0,'android','android',7,'image/png',477,'general/android.png','[]','2025-05-04 15:53:43','2025-05-04 15:53:43',NULL,'public'),(81,0,'app-store','app-store',7,'image/png',477,'general/app-store.png','[]','2025-05-04 15:53:43','2025-05-04 15:53:43',NULL,'public'),(82,0,'content','content',7,'image/png',1705,'general/content.png','[]','2025-05-04 15:53:43','2025-05-04 15:53:43',NULL,'public'),(83,0,'cover-image','cover-image',7,'image/png',8992,'general/cover-image.png','[]','2025-05-04 15:53:43','2025-05-04 15:53:43',NULL,'public'),(84,0,'customer','customer',7,'image/png',2794,'general/customer.png','[]','2025-05-04 15:53:43','2025-05-04 15:53:43',NULL,'public'),(85,0,'favicon','favicon',7,'image/png',709,'general/favicon.png','[]','2025-05-04 15:53:43','2025-05-04 15:53:43',NULL,'public'),(86,0,'finance','finance',7,'image/png',2483,'general/finance.png','[]','2025-05-04 15:53:43','2025-05-04 15:53:43',NULL,'public'),(87,0,'human','human',7,'image/png',2401,'general/human.png','[]','2025-05-04 15:53:43','2025-05-04 15:53:43',NULL,'public'),(88,0,'img-about2','img-about2',7,'image/png',36911,'general/img-about2.png','[]','2025-05-04 15:53:43','2025-05-04 15:53:43',NULL,'public'),(89,0,'lightning','lightning',7,'image/png',2768,'general/lightning.png','[]','2025-05-04 15:53:43','2025-05-04 15:53:43',NULL,'public'),(90,0,'logo-company','logo-company',7,'image/png',3164,'general/logo-company.png','[]','2025-05-04 15:53:43','2025-05-04 15:53:43',NULL,'public'),(91,0,'logo-light','logo-light',7,'image/png',2290,'general/logo-light.png','[]','2025-05-04 15:53:43','2025-05-04 15:53:43',NULL,'public'),(92,0,'logo','logo',7,'image/png',2516,'general/logo.png','[]','2025-05-04 15:53:43','2025-05-04 15:53:43',NULL,'public'),(93,0,'management','management',7,'image/png',1967,'general/management.png','[]','2025-05-04 15:53:43','2025-05-04 15:53:43',NULL,'public'),(94,0,'marketing','marketing',7,'image/png',2202,'general/marketing.png','[]','2025-05-04 15:53:43','2025-05-04 15:53:43',NULL,'public'),(95,0,'newsletter-background-image','newsletter-background-image',7,'image/png',9830,'general/newsletter-background-image.png','[]','2025-05-04 15:53:43','2025-05-04 15:53:43',NULL,'public'),(96,0,'newsletter-image-left','newsletter-image-left',7,'image/png',4177,'general/newsletter-image-left.png','[]','2025-05-04 15:53:43','2025-05-04 15:53:43',NULL,'public'),(97,0,'newsletter-image-right','newsletter-image-right',7,'image/png',2886,'general/newsletter-image-right.png','[]','2025-05-04 15:53:43','2025-05-04 15:53:43',NULL,'public'),(98,0,'research','research',7,'image/png',3200,'general/research.png','[]','2025-05-04 15:53:43','2025-05-04 15:53:43',NULL,'public'),(99,0,'retail','retail',7,'image/png',2827,'general/retail.png','[]','2025-05-04 15:53:43','2025-05-04 15:53:43',NULL,'public'),(100,0,'security','security',7,'image/png',2952,'general/security.png','[]','2025-05-04 15:53:43','2025-05-04 15:53:43',NULL,'public'),(101,0,'img-1','img-1',8,'image/png',2377,'authentication/img-1.png','[]','2025-05-04 15:53:43','2025-05-04 15:53:43',NULL,'public'),(102,0,'img-2','img-2',8,'image/png',5009,'authentication/img-2.png','[]','2025-05-04 15:53:43','2025-05-04 15:53:43',NULL,'public'),(103,0,'background-cover-candidate','background-cover-candidate',9,'image/png',436821,'pages/background-cover-candidate.png','[]','2025-05-04 15:53:43','2025-05-04 15:53:43',NULL,'public'),(104,0,'background_breadcrumb','background_breadcrumb',9,'image/png',6111,'pages/background-breadcrumb.png','[]','2025-05-04 15:53:43','2025-05-04 15:53:43',NULL,'public'),(105,0,'banner-section-search-box','banner-section-search-box',9,'image/png',20501,'pages/banner-section-search-box.png','[]','2025-05-04 15:53:43','2025-05-04 15:53:43',NULL,'public'),(106,0,'banner1','banner1',9,'image/png',7381,'pages/banner1.png','[]','2025-05-04 15:53:43','2025-05-04 15:53:43',NULL,'public'),(107,0,'banner2','banner2',9,'image/png',4920,'pages/banner2.png','[]','2025-05-04 15:53:43','2025-05-04 15:53:43',NULL,'public'),(108,0,'banner3','banner3',9,'image/png',2472,'pages/banner3.png','[]','2025-05-04 15:53:43','2025-05-04 15:53:43',NULL,'public'),(109,0,'banner4','banner4',9,'image/png',1952,'pages/banner4.png','[]','2025-05-04 15:53:44','2025-05-04 15:53:44',NULL,'public'),(110,0,'banner5','banner5',9,'image/png',1545,'pages/banner5.png','[]','2025-05-04 15:53:44','2025-05-04 15:53:44',NULL,'public'),(111,0,'banner6','banner6',9,'image/png',1609,'pages/banner6.png','[]','2025-05-04 15:53:44','2025-05-04 15:53:44',NULL,'public'),(112,0,'bg-breadcrumb','bg-breadcrumb',9,'image/png',14250,'pages/bg-breadcrumb.png','[]','2025-05-04 15:53:44','2025-05-04 15:53:44',NULL,'public'),(113,0,'bg-cat','bg-cat',9,'image/png',60674,'pages/bg-cat.png','[]','2025-05-04 15:53:44','2025-05-04 15:53:44',NULL,'public'),(114,0,'bg-left-hiring','bg-left-hiring',9,'image/png',1631,'pages/bg-left-hiring.png','[]','2025-05-04 15:53:44','2025-05-04 15:53:44',NULL,'public'),(115,0,'bg-newsletter','bg-newsletter',9,'image/png',4587,'pages/bg-newsletter.png','[]','2025-05-04 15:53:44','2025-05-04 15:53:44',NULL,'public'),(116,0,'bg-right-hiring','bg-right-hiring',9,'image/png',3074,'pages/bg-right-hiring.png','[]','2025-05-04 15:53:44','2025-05-04 15:53:44',NULL,'public'),(117,0,'controlcard','controlcard',9,'image/png',7404,'pages/controlcard.png','[]','2025-05-04 15:53:44','2025-05-04 15:53:44',NULL,'public'),(118,0,'home-page-4-banner','home-page-4-banner',9,'image/png',7596,'pages/home-page-4-banner.png','[]','2025-05-04 15:53:44','2025-05-04 15:53:44',NULL,'public'),(119,0,'icon-bottom-banner','icon-bottom-banner',9,'image/png',304,'pages/icon-bottom-banner.png','[]','2025-05-04 15:53:44','2025-05-04 15:53:44',NULL,'public'),(120,0,'icon-top-banner','icon-top-banner',9,'image/png',414,'pages/icon-top-banner.png','[]','2025-05-04 15:53:44','2025-05-04 15:53:44',NULL,'public'),(121,0,'img-banner','img-banner',9,'image/png',10542,'pages/img-banner.png','[]','2025-05-04 15:53:44','2025-05-04 15:53:44',NULL,'public'),(122,0,'img-chart','img-chart',9,'image/png',7549,'pages/img-chart.png','[]','2025-05-04 15:53:44','2025-05-04 15:53:44',NULL,'public'),(123,0,'img-job-search','img-job-search',9,'image/png',35569,'pages/img-job-search.png','[]','2025-05-04 15:53:44','2025-05-04 15:53:44',NULL,'public'),(124,0,'img-profile','img-profile',9,'image/png',9177,'pages/img-profile.png','[]','2025-05-04 15:53:45','2025-05-04 15:53:45',NULL,'public'),(125,0,'img-single','img-single',9,'image/png',13060,'pages/img-single.png','[]','2025-05-04 15:53:45','2025-05-04 15:53:45',NULL,'public'),(126,0,'img1','img1',9,'image/png',10246,'pages/img1.png','[]','2025-05-04 15:53:45','2025-05-04 15:53:45',NULL,'public'),(127,0,'job-tools','job-tools',9,'image/png',2216,'pages/job-tools.png','[]','2025-05-04 15:53:45','2025-05-04 15:53:45',NULL,'public'),(128,0,'left-job-head','left-job-head',9,'image/png',14956,'pages/left-job-head.png','[]','2025-05-04 15:53:45','2025-05-04 15:53:45',NULL,'public'),(129,0,'newsletter-left','newsletter-left',9,'image/png',4177,'pages/newsletter-left.png','[]','2025-05-04 15:53:45','2025-05-04 15:53:45',NULL,'public'),(130,0,'newsletter-right','newsletter-right',9,'image/png',2886,'pages/newsletter-right.png','[]','2025-05-04 15:53:45','2025-05-04 15:53:45',NULL,'public'),(131,0,'planning-job','planning-job',9,'image/png',1623,'pages/planning-job.png','[]','2025-05-04 15:53:45','2025-05-04 15:53:45',NULL,'public'),(132,0,'right-job-head','right-job-head',9,'image/png',10955,'pages/right-job-head.png','[]','2025-05-04 15:53:45','2025-05-04 15:53:45',NULL,'public'),(133,0,'facebook','facebook',10,'image/png',796,'socials/facebook.png','[]','2025-05-04 15:53:45','2025-05-04 15:53:45',NULL,'public'),(134,0,'linkedin','linkedin',10,'image/png',802,'socials/linkedin.png','[]','2025-05-04 15:53:45','2025-05-04 15:53:45',NULL,'public'),(135,0,'twitter','twitter',10,'image/png',1025,'socials/twitter.png','[]','2025-05-04 15:53:45','2025-05-04 15:53:45',NULL,'public'),(136,0,'location1','location1',11,'image/png',5149,'locations/location1.png','[]','2025-05-04 15:53:45','2025-05-04 15:53:45',NULL,'public'),(137,0,'location2','location2',11,'image/png',5921,'locations/location2.png','[]','2025-05-04 15:53:45','2025-05-04 15:53:45',NULL,'public'),(138,0,'location3','location3',11,'image/png',5276,'locations/location3.png','[]','2025-05-04 15:53:45','2025-05-04 15:53:45',NULL,'public'),(139,0,'location4','location4',11,'image/png',5259,'locations/location4.png','[]','2025-05-04 15:53:45','2025-05-04 15:53:45',NULL,'public'),(140,0,'location5','location5',11,'image/png',5140,'locations/location5.png','[]','2025-05-04 15:53:45','2025-05-04 15:53:45',NULL,'public'),(141,0,'location6','location6',11,'image/png',4891,'locations/location6.png','[]','2025-05-04 15:53:45','2025-05-04 15:53:45',NULL,'public'),(142,0,'1','1',12,'image/png',407,'job-categories/1.png','[]','2025-05-04 15:53:46','2025-05-04 15:53:46',NULL,'public'),(143,0,'10','10',12,'image/png',407,'job-categories/10.png','[]','2025-05-04 15:53:46','2025-05-04 15:53:46',NULL,'public'),(144,0,'11','11',12,'image/png',407,'job-categories/11.png','[]','2025-05-04 15:53:46','2025-05-04 15:53:46',NULL,'public'),(145,0,'12','12',12,'image/png',407,'job-categories/12.png','[]','2025-05-04 15:53:46','2025-05-04 15:53:46',NULL,'public'),(146,0,'13','13',12,'image/png',407,'job-categories/13.png','[]','2025-05-04 15:53:46','2025-05-04 15:53:46',NULL,'public'),(147,0,'14','14',12,'image/png',407,'job-categories/14.png','[]','2025-05-04 15:53:46','2025-05-04 15:53:46',NULL,'public'),(148,0,'15','15',12,'image/png',407,'job-categories/15.png','[]','2025-05-04 15:53:46','2025-05-04 15:53:46',NULL,'public'),(149,0,'16','16',12,'image/png',407,'job-categories/16.png','[]','2025-05-04 15:53:46','2025-05-04 15:53:46',NULL,'public'),(150,0,'17','17',12,'image/png',407,'job-categories/17.png','[]','2025-05-04 15:53:46','2025-05-04 15:53:46',NULL,'public'),(151,0,'18','18',12,'image/png',407,'job-categories/18.png','[]','2025-05-04 15:53:46','2025-05-04 15:53:46',NULL,'public'),(152,0,'19','19',12,'image/png',407,'job-categories/19.png','[]','2025-05-04 15:53:46','2025-05-04 15:53:46',NULL,'public'),(153,0,'2','2',12,'image/png',407,'job-categories/2.png','[]','2025-05-04 15:53:46','2025-05-04 15:53:46',NULL,'public'),(154,0,'3','3',12,'image/png',407,'job-categories/3.png','[]','2025-05-04 15:53:46','2025-05-04 15:53:46',NULL,'public'),(155,0,'4','4',12,'image/png',407,'job-categories/4.png','[]','2025-05-04 15:53:46','2025-05-04 15:53:46',NULL,'public'),(156,0,'5','5',12,'image/png',407,'job-categories/5.png','[]','2025-05-04 15:53:46','2025-05-04 15:53:46',NULL,'public'),(157,0,'6','6',12,'image/png',407,'job-categories/6.png','[]','2025-05-04 15:53:46','2025-05-04 15:53:46',NULL,'public'),(158,0,'7','7',12,'image/png',407,'job-categories/7.png','[]','2025-05-04 15:53:46','2025-05-04 15:53:46',NULL,'public'),(159,0,'8','8',12,'image/png',407,'job-categories/8.png','[]','2025-05-04 15:53:46','2025-05-04 15:53:46',NULL,'public'),(160,0,'9','9',12,'image/png',407,'job-categories/9.png','[]','2025-05-04 15:53:46','2025-05-04 15:53:46',NULL,'public'),(161,0,'img-cover-1','img-cover-1',12,'image/png',33918,'job-categories/img-cover-1.png','[]','2025-05-04 15:53:46','2025-05-04 15:53:46',NULL,'public'),(162,0,'img-cover-2','img-cover-2',12,'image/png',33918,'job-categories/img-cover-2.png','[]','2025-05-04 15:53:46','2025-05-04 15:53:46',NULL,'public'),(163,0,'img-cover-3','img-cover-3',12,'image/png',33918,'job-categories/img-cover-3.png','[]','2025-05-04 15:53:46','2025-05-04 15:53:46',NULL,'public'),(164,0,'1','1',13,'image/png',598,'companies/1.png','[]','2025-05-04 15:53:46','2025-05-04 15:53:46',NULL,'public'),(165,0,'2','2',13,'image/png',598,'companies/2.png','[]','2025-05-04 15:53:46','2025-05-04 15:53:46',NULL,'public'),(166,0,'3','3',13,'image/png',598,'companies/3.png','[]','2025-05-04 15:53:46','2025-05-04 15:53:46',NULL,'public'),(167,0,'4','4',13,'image/png',598,'companies/4.png','[]','2025-05-04 15:53:46','2025-05-04 15:53:46',NULL,'public'),(168,0,'5','5',13,'image/png',598,'companies/5.png','[]','2025-05-04 15:53:46','2025-05-04 15:53:46',NULL,'public'),(169,0,'6','6',13,'image/png',598,'companies/6.png','[]','2025-05-04 15:53:47','2025-05-04 15:53:47',NULL,'public'),(170,0,'7','7',13,'image/png',598,'companies/7.png','[]','2025-05-04 15:53:47','2025-05-04 15:53:47',NULL,'public'),(171,0,'8','8',13,'image/png',598,'companies/8.png','[]','2025-05-04 15:53:47','2025-05-04 15:53:47',NULL,'public'),(172,0,'9','9',13,'image/png',598,'companies/9.png','[]','2025-05-04 15:53:47','2025-05-04 15:53:47',NULL,'public'),(173,0,'company-cover-image','company-cover-image',13,'image/png',8992,'companies/company-cover-image.png','[]','2025-05-04 15:53:47','2025-05-04 15:53:47',NULL,'public'),(174,0,'img1','img1',14,'image/png',5706,'jobs/img1.png','[]','2025-05-04 15:53:47','2025-05-04 15:53:47',NULL,'public'),(175,0,'img2','img2',14,'image/png',5706,'jobs/img2.png','[]','2025-05-04 15:53:47','2025-05-04 15:53:47',NULL,'public'),(176,0,'img3','img3',14,'image/png',5706,'jobs/img3.png','[]','2025-05-04 15:53:47','2025-05-04 15:53:47',NULL,'public'),(177,0,'img4','img4',14,'image/png',5706,'jobs/img4.png','[]','2025-05-04 15:53:47','2025-05-04 15:53:47',NULL,'public'),(178,0,'img5','img5',14,'image/png',5706,'jobs/img5.png','[]','2025-05-04 15:53:47','2025-05-04 15:53:47',NULL,'public'),(179,0,'img6','img6',14,'image/png',5706,'jobs/img6.png','[]','2025-05-04 15:53:47','2025-05-04 15:53:47',NULL,'public'),(180,0,'img7','img7',14,'image/png',5706,'jobs/img7.png','[]','2025-05-04 15:53:47','2025-05-04 15:53:47',NULL,'public'),(181,0,'img8','img8',14,'image/png',5706,'jobs/img8.png','[]','2025-05-04 15:53:47','2025-05-04 15:53:47',NULL,'public'),(182,0,'img9','img9',14,'image/png',5706,'jobs/img9.png','[]','2025-05-04 15:53:47','2025-05-04 15:53:47',NULL,'public'),(183,0,'01','01',15,'application/pdf',43496,'resume/01.pdf','[]','2025-05-04 15:53:48','2025-05-04 15:53:48',NULL,'public'),(184,0,'1','1',16,'image/png',3030,'avatars/1.png','[]','2025-05-04 15:53:48','2025-05-04 15:53:48',NULL,'public'),(185,0,'2','2',16,'image/png',2754,'avatars/2.png','[]','2025-05-04 15:53:48','2025-05-04 15:53:48',NULL,'public'),(186,0,'3','3',16,'image/png',2703,'avatars/3.png','[]','2025-05-04 15:53:48','2025-05-04 15:53:48',NULL,'public'),(187,0,'1','1',17,'image/png',395380,'covers/1.png','[]','2025-05-04 15:53:48','2025-05-04 15:53:48',NULL,'public'),(188,0,'2','2',17,'image/png',1308067,'covers/2.png','[]','2025-05-04 15:53:49','2025-05-04 15:53:49',NULL,'public'),(189,0,'3','3',17,'image/png',301502,'covers/3.png','[]','2025-05-04 15:53:49','2025-05-04 15:53:49',NULL,'public'),(190,0,'1','1',18,'image/png',4294,'teams/1.png','[]','2025-05-04 15:54:12','2025-05-04 15:54:12',NULL,'public'),(191,0,'2','2',18,'image/png',4294,'teams/2.png','[]','2025-05-04 15:54:12','2025-05-04 15:54:12',NULL,'public'),(192,0,'3','3',18,'image/png',4294,'teams/3.png','[]','2025-05-04 15:54:12','2025-05-04 15:54:12',NULL,'public'),(193,0,'4','4',18,'image/png',4294,'teams/4.png','[]','2025-05-04 15:54:12','2025-05-04 15:54:12',NULL,'public'),(194,0,'5','5',18,'image/png',4294,'teams/5.png','[]','2025-05-04 15:54:12','2025-05-04 15:54:12',NULL,'public'),(195,0,'6','6',18,'image/png',4294,'teams/6.png','[]','2025-05-04 15:54:12','2025-05-04 15:54:12',NULL,'public'),(196,0,'7','7',18,'image/png',4294,'teams/7.png','[]','2025-05-04 15:54:12','2025-05-04 15:54:12',NULL,'public'),(197,0,'8','8',18,'image/png',4294,'teams/8.png','[]','2025-05-04 15:54:12','2025-05-04 15:54:12',NULL,'public'),(198,0,'1','1',19,'image/png',3943,'testimonials/1.png','[]','2025-05-04 15:54:12','2025-05-04 15:54:12',NULL,'public'),(199,0,'2','2',19,'image/png',3943,'testimonials/2.png','[]','2025-05-04 15:54:12','2025-05-04 15:54:12',NULL,'public'),(200,0,'3','3',19,'image/png',3943,'testimonials/3.png','[]','2025-05-04 15:54:12','2025-05-04 15:54:12',NULL,'public'),(201,0,'4','4',19,'image/png',3943,'testimonials/4.png','[]','2025-05-04 15:54:12','2025-05-04 15:54:12',NULL,'public');
/*!40000 ALTER TABLE `media_files` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `media_folders`
--

DROP TABLE IF EXISTS `media_folders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `media_folders` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `color` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `slug` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parent_id` bigint unsigned NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `media_folders_user_id_index` (`user_id`),
  KEY `media_folders_index` (`parent_id`,`user_id`,`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `media_folders`
--

LOCK TABLES `media_folders` WRITE;
/*!40000 ALTER TABLE `media_folders` DISABLE KEYS */;
INSERT INTO `media_folders` VALUES (3,0,'our-partners',NULL,'our-partners',0,'2025-05-04 15:53:41','2025-05-04 15:53:41',NULL),(4,0,'news',NULL,'news',0,'2025-05-04 15:53:41','2025-05-04 15:53:41',NULL),(5,0,'galleries',NULL,'galleries',0,'2025-05-04 15:53:42','2025-05-04 15:53:42',NULL),(6,0,'widgets',NULL,'widgets',0,'2025-05-04 15:53:43','2025-05-04 15:53:43',NULL),(7,0,'general',NULL,'general',0,'2025-05-04 15:53:43','2025-05-04 15:53:43',NULL),(8,0,'authentication',NULL,'authentication',0,'2025-05-04 15:53:43','2025-05-04 15:53:43',NULL),(9,0,'pages',NULL,'pages',0,'2025-05-04 15:53:43','2025-05-04 15:53:43',NULL),(10,0,'socials',NULL,'socials',0,'2025-05-04 15:53:45','2025-05-04 15:53:45',NULL),(11,0,'locations',NULL,'locations',0,'2025-05-04 15:53:45','2025-05-04 15:53:45',NULL),(12,0,'job-categories',NULL,'job-categories',0,'2025-05-04 15:53:46','2025-05-04 15:53:46',NULL),(13,0,'companies',NULL,'companies',0,'2025-05-04 15:53:46','2025-05-04 15:53:46',NULL),(14,0,'jobs',NULL,'jobs',0,'2025-05-04 15:53:47','2025-05-04 15:53:47',NULL),(15,0,'resume',NULL,'resume',0,'2025-05-04 15:53:48','2025-05-04 15:53:48',NULL),(16,0,'avatars',NULL,'avatars',0,'2025-05-04 15:53:48','2025-05-04 15:53:48',NULL),(17,0,'covers',NULL,'covers',0,'2025-05-04 15:53:48','2025-05-04 15:53:48',NULL),(18,0,'teams',NULL,'teams',0,'2025-05-04 15:54:12','2025-05-04 15:54:12',NULL),(19,0,'testimonials',NULL,'testimonials',0,'2025-05-04 15:54:12','2025-05-04 15:54:12',NULL);
/*!40000 ALTER TABLE `media_folders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `media_settings`
--

DROP TABLE IF EXISTS `media_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `media_settings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `key` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text COLLATE utf8mb4_unicode_ci,
  `media_id` bigint unsigned DEFAULT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `media_settings`
--

LOCK TABLES `media_settings` WRITE;
/*!40000 ALTER TABLE `media_settings` DISABLE KEYS */;
/*!40000 ALTER TABLE `media_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu_locations`
--

DROP TABLE IF EXISTS `menu_locations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menu_locations` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `menu_id` bigint unsigned NOT NULL,
  `location` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `menu_locations_menu_id_created_at_index` (`menu_id`,`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu_locations`
--

LOCK TABLES `menu_locations` WRITE;
/*!40000 ALTER TABLE `menu_locations` DISABLE KEYS */;
INSERT INTO `menu_locations` VALUES (1,1,'main-menu','2025-05-04 15:54:13','2025-05-04 15:54:13');
/*!40000 ALTER TABLE `menu_locations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu_nodes`
--

DROP TABLE IF EXISTS `menu_nodes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menu_nodes` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `menu_id` bigint unsigned NOT NULL,
  `parent_id` bigint unsigned NOT NULL DEFAULT '0',
  `reference_id` bigint unsigned DEFAULT NULL,
  `reference_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `url` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `icon_font` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `position` tinyint unsigned NOT NULL DEFAULT '0',
  `title` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `css_class` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `target` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '_self',
  `has_child` tinyint unsigned NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `menu_nodes_menu_id_index` (`menu_id`),
  KEY `menu_nodes_parent_id_index` (`parent_id`),
  KEY `reference_id` (`reference_id`),
  KEY `reference_type` (`reference_type`)
) ENGINE=InnoDB AUTO_INCREMENT=45 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu_nodes`
--

LOCK TABLES `menu_nodes` WRITE;
/*!40000 ALTER TABLE `menu_nodes` DISABLE KEYS */;
INSERT INTO `menu_nodes` VALUES (1,1,0,NULL,NULL,'/',NULL,0,'Home',NULL,'_self',1,'2025-05-04 15:54:13','2025-05-04 15:54:13'),(2,1,1,1,'Botble\\Page\\Models\\Page','/homepage-1','fi fi-rr-home',1,'Home 1',NULL,'_self',0,'2025-05-04 15:54:13','2025-05-04 15:54:13'),(3,1,1,2,'Botble\\Page\\Models\\Page','/homepage-2','fi fi-rr-home',2,'Home 2',NULL,'_self',0,'2025-05-04 15:54:13','2025-05-04 15:54:13'),(4,1,1,3,'Botble\\Page\\Models\\Page','/homepage-3','fi fi-rr-home',3,'Home 3',NULL,'_self',0,'2025-05-04 15:54:13','2025-05-04 15:54:13'),(5,1,1,4,'Botble\\Page\\Models\\Page','/homepage-4','fi fi-rr-home',4,'Home 4',NULL,'_self',0,'2025-05-04 15:54:13','2025-05-04 15:54:13'),(6,1,1,5,'Botble\\Page\\Models\\Page','/homepage-5','fi fi-rr-home',5,'Home 5',NULL,'_self',0,'2025-05-04 15:54:13','2025-05-04 15:54:13'),(7,1,1,6,'Botble\\Page\\Models\\Page','/homepage-6','fi fi-rr-home',6,'Home 6',NULL,'_self',0,'2025-05-04 15:54:13','2025-05-04 15:54:13'),(8,1,0,8,'Botble\\Page\\Models\\Page','/companies',NULL,0,'Find a Job',NULL,'_self',1,'2025-05-04 15:54:13','2025-05-04 15:54:13'),(9,1,8,NULL,NULL,'/jobs?layout=grid','fi fi-rr-briefcase',0,'Jobs Grid',NULL,'_self',0,'2025-05-04 15:54:13','2025-05-04 15:54:13'),(10,1,8,NULL,NULL,'/jobs','fi fi-rr-briefcase',0,'Jobs List',NULL,'_self',0,'2025-05-04 15:54:13','2025-05-04 15:54:13'),(11,1,8,NULL,NULL,'','fi fi-rr-briefcase',0,'Job Details',NULL,'_self',0,'2025-05-04 15:54:13','2025-05-04 15:54:13'),(12,1,8,NULL,NULL,'','fi fi-rr-briefcase',0,'Job External',NULL,'_self',0,'2025-05-04 15:54:13','2025-05-04 15:54:13'),(13,1,8,NULL,NULL,'','fi fi-rr-briefcase',0,'Job Hide Company',NULL,'_self',0,'2025-05-04 15:54:13','2025-05-04 15:54:13'),(14,1,0,8,'Botble\\Page\\Models\\Page','/companies',NULL,0,'Companies',NULL,'_self',1,'2025-05-04 15:54:13','2025-05-04 15:54:13'),(15,1,14,8,'Botble\\Page\\Models\\Page','/companies','fi fi-rr-briefcase',0,'Companies',NULL,'_self',0,'2025-05-04 15:54:13','2025-05-04 15:54:13'),(16,1,14,NULL,NULL,'','fi fi-rr-info',0,'Company Details',NULL,'_self',0,'2025-05-04 15:54:13','2025-05-04 15:54:13'),(17,1,0,9,'Botble\\Page\\Models\\Page','/candidates',NULL,0,'Candidates',NULL,'_self',1,'2025-05-04 15:54:13','2025-05-04 15:54:13'),(18,1,17,9,'Botble\\Page\\Models\\Page','/candidates','fi fi-rr-user',0,'Candidates Grid',NULL,'_self',0,'2025-05-04 15:54:13','2025-05-04 15:54:13'),(19,1,17,NULL,NULL,'','fi fi-rr-info',0,'Candidate Details',NULL,'_self',0,'2025-05-04 15:54:13','2025-05-04 15:54:13'),(20,1,0,NULL,NULL,'#',NULL,0,'Pages',NULL,'_self',1,'2025-05-04 15:54:13','2025-05-04 15:54:13'),(21,1,20,10,'Botble\\Page\\Models\\Page','/about-us','fi fi-rr-star',0,'About Us',NULL,'_self',0,'2025-05-04 15:54:13','2025-05-04 15:54:13'),(22,1,20,11,'Botble\\Page\\Models\\Page','/pricing-plan','fi fi-rr-database',0,'Pricing Plan',NULL,'_self',0,'2025-05-04 15:54:13','2025-05-04 15:54:13'),(23,1,20,10,'Botble\\Page\\Models\\Page','/about-us','fi fi-rr-paper-plane',0,'Contact Us',NULL,'_self',0,'2025-05-04 15:54:13','2025-05-04 15:54:13'),(24,1,20,NULL,NULL,'/register','fi fi-rr-user-add',0,'Register',NULL,'_self',0,'2025-05-04 15:54:13','2025-05-04 15:54:13'),(25,1,20,NULL,NULL,'/login','fi fi-rr-fingerprint',0,'Sign in',NULL,'_self',0,'2025-05-04 15:54:13','2025-05-04 15:54:13'),(26,1,20,NULL,NULL,'/password/request','fi fi-rr-settings',0,'Reset Password',NULL,'_self',0,'2025-05-04 15:54:13','2025-05-04 15:54:13'),(27,1,0,13,'Botble\\Page\\Models\\Page','/blog',NULL,0,'Blog',NULL,'_self',1,'2025-05-04 15:54:13','2025-05-04 15:54:13'),(28,1,27,13,'Botble\\Page\\Models\\Page','/blog','fi fi-rr-edit',0,'Blog Grid',NULL,'_self',0,'2025-05-04 15:54:13','2025-05-04 15:54:13'),(29,1,27,NULL,NULL,'','fi fi-rr-document-signed',0,'Blog Single',NULL,'_self',0,'2025-05-04 15:54:13','2025-05-04 15:54:13'),(30,2,0,10,'Botble\\Page\\Models\\Page','/about-us',NULL,0,'About Us',NULL,'_self',0,'2025-05-04 15:54:13','2025-05-04 15:54:13'),(31,2,0,NULL,NULL,'#',NULL,0,'Our Team',NULL,'_self',0,'2025-05-04 15:54:13','2025-05-04 15:54:13'),(32,2,0,NULL,NULL,'#',NULL,0,'Products',NULL,'_self',0,'2025-05-04 15:54:13','2025-05-04 15:54:13'),(33,2,0,12,'Botble\\Page\\Models\\Page','/contact',NULL,0,'Contact',NULL,'_self',0,'2025-05-04 15:54:13','2025-05-04 15:54:13'),(34,3,0,10,'Botble\\Page\\Models\\Page','/about-us',NULL,0,'Feature',NULL,'_self',0,'2025-05-04 15:54:13','2025-05-04 15:54:13'),(35,3,0,11,'Botble\\Page\\Models\\Page','/pricing-plan',NULL,0,'Pricing',NULL,'_self',0,'2025-05-04 15:54:13','2025-05-04 15:54:13'),(36,3,0,NULL,NULL,'#',NULL,0,'Credit',NULL,'_self',0,'2025-05-04 15:54:13','2025-05-04 15:54:13'),(37,3,0,15,'Botble\\Page\\Models\\Page','/faqs',NULL,0,'FAQ',NULL,'_self',0,'2025-05-04 15:54:13','2025-05-04 15:54:13'),(38,4,0,NULL,NULL,'#',NULL,0,'iOS',NULL,'_self',0,'2025-05-04 15:54:13','2025-05-04 15:54:13'),(39,4,0,NULL,NULL,'#',NULL,0,'Android',NULL,'_self',0,'2025-05-04 15:54:13','2025-05-04 15:54:13'),(40,4,0,NULL,NULL,'#',NULL,0,'Microsoft',NULL,'_self',0,'2025-05-04 15:54:13','2025-05-04 15:54:13'),(41,4,0,NULL,NULL,'#',NULL,0,'Desktop',NULL,'_self',0,'2025-05-04 15:54:13','2025-05-04 15:54:13'),(42,5,0,14,'Botble\\Page\\Models\\Page','/cookie-policy',NULL,0,'Cookie Policy',NULL,'_self',0,'2025-05-04 15:54:13','2025-05-04 15:54:13'),(43,5,0,17,'Botble\\Page\\Models\\Page','/terms',NULL,0,'Terms',NULL,'_self',0,'2025-05-04 15:54:13','2025-05-04 15:54:13'),(44,5,0,15,'Botble\\Page\\Models\\Page','/faqs',NULL,0,'FAQ',NULL,'_self',0,'2025-05-04 15:54:13','2025-05-04 15:54:13');
/*!40000 ALTER TABLE `menu_nodes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menus`
--

DROP TABLE IF EXISTS `menus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menus` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `menus_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menus`
--

LOCK TABLES `menus` WRITE;
/*!40000 ALTER TABLE `menus` DISABLE KEYS */;
INSERT INTO `menus` VALUES (1,'Main menu','main-menu','published','2025-05-04 15:54:13','2025-05-04 15:54:13'),(2,'Resources','resources','published','2025-05-04 15:54:13','2025-05-04 15:54:13'),(3,'Community','community','published','2025-05-04 15:54:13','2025-05-04 15:54:13'),(4,'Quick links','quick-links','published','2025-05-04 15:54:13','2025-05-04 15:54:13'),(5,'More','more','published','2025-05-04 15:54:13','2025-05-04 15:54:13');
/*!40000 ALTER TABLE `menus` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `meta_boxes`
--

DROP TABLE IF EXISTS `meta_boxes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `meta_boxes` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `meta_key` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `meta_value` text COLLATE utf8mb4_unicode_ci,
  `reference_id` bigint unsigned NOT NULL,
  `reference_type` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `meta_boxes_reference_id_index` (`reference_id`)
) ENGINE=InnoDB AUTO_INCREMENT=197 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `meta_boxes`
--

LOCK TABLES `meta_boxes` WRITE;
/*!40000 ALTER TABLE `meta_boxes` DISABLE KEYS */;
INSERT INTO `meta_boxes` VALUES (1,'background_breadcrumb','[\"pages\\/background-breadcrumb.png\"]',10,'Botble\\Page\\Models\\Page','2025-05-04 15:53:41','2025-05-04 15:53:41'),(2,'background_breadcrumb','[\"pages\\/background-breadcrumb.png\"]',12,'Botble\\Page\\Models\\Page','2025-05-04 15:53:41','2025-05-04 15:53:41'),(3,'cover_image','[\"news\\/cover-image1.png\"]',1,'Botble\\Blog\\Models\\Post','2025-05-04 15:53:42','2025-05-04 15:53:42'),(4,'cover_image','[\"news\\/cover-image2.png\"]',2,'Botble\\Blog\\Models\\Post','2025-05-04 15:53:42','2025-05-04 15:53:42'),(5,'cover_image','[\"news\\/cover-image3.png\"]',3,'Botble\\Blog\\Models\\Post','2025-05-04 15:53:42','2025-05-04 15:53:42'),(6,'icon_image','[\"general\\/content.png\"]',1,'Botble\\JobBoard\\Models\\Category','2025-05-04 15:53:46','2025-05-04 15:53:46'),(7,'job_category_image','[\"job-categories\\/img-cover-3.png\"]',1,'Botble\\JobBoard\\Models\\Category','2025-05-04 15:53:46','2025-05-04 15:53:46'),(8,'icon_image','[\"general\\/research.png\"]',2,'Botble\\JobBoard\\Models\\Category','2025-05-04 15:53:46','2025-05-04 15:53:46'),(9,'job_category_image','[\"job-categories\\/img-cover-3.png\"]',2,'Botble\\JobBoard\\Models\\Category','2025-05-04 15:53:46','2025-05-04 15:53:46'),(10,'icon_image','[\"general\\/marketing.png\"]',3,'Botble\\JobBoard\\Models\\Category','2025-05-04 15:53:46','2025-05-04 15:53:46'),(11,'job_category_image','[\"job-categories\\/img-cover-2.png\"]',3,'Botble\\JobBoard\\Models\\Category','2025-05-04 15:53:46','2025-05-04 15:53:46'),(12,'icon_image','[\"general\\/customer.png\"]',4,'Botble\\JobBoard\\Models\\Category','2025-05-04 15:53:46','2025-05-04 15:53:46'),(13,'job_category_image','[\"job-categories\\/img-cover-1.png\"]',4,'Botble\\JobBoard\\Models\\Category','2025-05-04 15:53:46','2025-05-04 15:53:46'),(14,'icon_image','[\"general\\/finance.png\"]',5,'Botble\\JobBoard\\Models\\Category','2025-05-04 15:53:46','2025-05-04 15:53:46'),(15,'job_category_image','[\"job-categories\\/img-cover-3.png\"]',5,'Botble\\JobBoard\\Models\\Category','2025-05-04 15:53:46','2025-05-04 15:53:46'),(16,'icon_image','[\"general\\/lightning.png\"]',6,'Botble\\JobBoard\\Models\\Category','2025-05-04 15:53:46','2025-05-04 15:53:46'),(17,'job_category_image','[\"job-categories\\/img-cover-2.png\"]',6,'Botble\\JobBoard\\Models\\Category','2025-05-04 15:53:46','2025-05-04 15:53:46'),(18,'icon_image','[\"general\\/human.png\"]',7,'Botble\\JobBoard\\Models\\Category','2025-05-04 15:53:46','2025-05-04 15:53:46'),(19,'job_category_image','[\"job-categories\\/img-cover-1.png\"]',7,'Botble\\JobBoard\\Models\\Category','2025-05-04 15:53:46','2025-05-04 15:53:46'),(20,'icon_image','[\"general\\/management.png\"]',8,'Botble\\JobBoard\\Models\\Category','2025-05-04 15:53:46','2025-05-04 15:53:46'),(21,'job_category_image','[\"job-categories\\/img-cover-1.png\"]',8,'Botble\\JobBoard\\Models\\Category','2025-05-04 15:53:46','2025-05-04 15:53:46'),(22,'icon_image','[\"general\\/retail.png\"]',9,'Botble\\JobBoard\\Models\\Category','2025-05-04 15:53:46','2025-05-04 15:53:46'),(23,'job_category_image','[\"job-categories\\/img-cover-1.png\"]',9,'Botble\\JobBoard\\Models\\Category','2025-05-04 15:53:46','2025-05-04 15:53:46'),(24,'icon_image','[\"general\\/security.png\"]',10,'Botble\\JobBoard\\Models\\Category','2025-05-04 15:53:46','2025-05-04 15:53:46'),(25,'job_category_image','[\"job-categories\\/img-cover-1.png\"]',10,'Botble\\JobBoard\\Models\\Category','2025-05-04 15:53:46','2025-05-04 15:53:46'),(26,'cover_image','[\"companies\\/company-cover-image.png\"]',1,'Botble\\JobBoard\\Models\\Company','2025-05-04 15:53:47','2025-05-04 15:53:47'),(27,'cover_image','[\"companies\\/company-cover-image.png\"]',2,'Botble\\JobBoard\\Models\\Company','2025-05-04 15:53:47','2025-05-04 15:53:47'),(28,'cover_image','[\"companies\\/company-cover-image.png\"]',3,'Botble\\JobBoard\\Models\\Company','2025-05-04 15:53:47','2025-05-04 15:53:47'),(29,'cover_image','[\"companies\\/company-cover-image.png\"]',4,'Botble\\JobBoard\\Models\\Company','2025-05-04 15:53:47','2025-05-04 15:53:47'),(30,'cover_image','[\"companies\\/company-cover-image.png\"]',5,'Botble\\JobBoard\\Models\\Company','2025-05-04 15:53:47','2025-05-04 15:53:47'),(31,'cover_image','[\"companies\\/company-cover-image.png\"]',6,'Botble\\JobBoard\\Models\\Company','2025-05-04 15:53:47','2025-05-04 15:53:47'),(32,'cover_image','[\"companies\\/company-cover-image.png\"]',7,'Botble\\JobBoard\\Models\\Company','2025-05-04 15:53:47','2025-05-04 15:53:47'),(33,'cover_image','[\"companies\\/company-cover-image.png\"]',8,'Botble\\JobBoard\\Models\\Company','2025-05-04 15:53:47','2025-05-04 15:53:47'),(34,'cover_image','[\"companies\\/company-cover-image.png\"]',9,'Botble\\JobBoard\\Models\\Company','2025-05-04 15:53:47','2025-05-04 15:53:47'),(35,'cover_image','[\"companies\\/company-cover-image.png\"]',10,'Botble\\JobBoard\\Models\\Company','2025-05-04 15:53:47','2025-05-04 15:53:47'),(36,'cover_image','[\"companies\\/company-cover-image.png\"]',11,'Botble\\JobBoard\\Models\\Company','2025-05-04 15:53:47','2025-05-04 15:53:47'),(37,'cover_image','[\"companies\\/company-cover-image.png\"]',12,'Botble\\JobBoard\\Models\\Company','2025-05-04 15:53:47','2025-05-04 15:53:47'),(38,'cover_image','[\"companies\\/company-cover-image.png\"]',13,'Botble\\JobBoard\\Models\\Company','2025-05-04 15:53:47','2025-05-04 15:53:47'),(39,'cover_image','[\"companies\\/company-cover-image.png\"]',14,'Botble\\JobBoard\\Models\\Company','2025-05-04 15:53:47','2025-05-04 15:53:47'),(40,'cover_image','[\"companies\\/company-cover-image.png\"]',15,'Botble\\JobBoard\\Models\\Company','2025-05-04 15:53:47','2025-05-04 15:53:47'),(41,'cover_image','[\"companies\\/company-cover-image.png\"]',16,'Botble\\JobBoard\\Models\\Company','2025-05-04 15:53:47','2025-05-04 15:53:47'),(42,'cover_image','[\"companies\\/company-cover-image.png\"]',17,'Botble\\JobBoard\\Models\\Company','2025-05-04 15:53:47','2025-05-04 15:53:47'),(43,'cover_image','[\"companies\\/company-cover-image.png\"]',18,'Botble\\JobBoard\\Models\\Company','2025-05-04 15:53:47','2025-05-04 15:53:47'),(44,'cover_image','[\"companies\\/company-cover-image.png\"]',19,'Botble\\JobBoard\\Models\\Company','2025-05-04 15:53:47','2025-05-04 15:53:47'),(45,'cover_image','[\"companies\\/company-cover-image.png\"]',20,'Botble\\JobBoard\\Models\\Company','2025-05-04 15:53:47','2025-05-04 15:53:47'),(46,'featured_image','[\"jobs\\/img1.png\"]',1,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:47','2025-05-04 15:53:47'),(47,'featured_image','[\"jobs\\/img2.png\"]',2,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:47','2025-05-04 15:53:47'),(48,'featured_image','[\"jobs\\/img3.png\"]',3,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:47','2025-05-04 15:53:47'),(49,'featured_image','[\"jobs\\/img4.png\"]',4,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:47','2025-05-04 15:53:47'),(50,'featured_image','[\"jobs\\/img5.png\"]',5,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:47','2025-05-04 15:53:47'),(51,'featured_image','[\"jobs\\/img6.png\"]',6,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:47','2025-05-04 15:53:47'),(52,'featured_image','[\"jobs\\/img7.png\"]',7,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:47','2025-05-04 15:53:47'),(53,'featured_image','[\"jobs\\/img8.png\"]',8,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:47','2025-05-04 15:53:47'),(54,'featured_image','[\"jobs\\/img9.png\"]',9,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:47','2025-05-04 15:53:47'),(55,'featured_image','[\"jobs\\/img9.png\"]',10,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:47','2025-05-04 15:53:47'),(56,'featured_image','[\"jobs\\/img6.png\"]',11,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:47','2025-05-04 15:53:47'),(57,'featured_image','[\"jobs\\/img7.png\"]',12,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:47','2025-05-04 15:53:47'),(58,'featured_image','[\"jobs\\/img6.png\"]',13,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:47','2025-05-04 15:53:47'),(59,'featured_image','[\"jobs\\/img9.png\"]',14,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:47','2025-05-04 15:53:47'),(60,'featured_image','[\"jobs\\/img8.png\"]',15,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:47','2025-05-04 15:53:47'),(61,'featured_image','[\"jobs\\/img8.png\"]',16,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:47','2025-05-04 15:53:47'),(62,'featured_image','[\"jobs\\/img8.png\"]',17,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:47','2025-05-04 15:53:47'),(63,'featured_image','[\"jobs\\/img1.png\"]',18,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:48','2025-05-04 15:53:48'),(64,'featured_image','[\"jobs\\/img4.png\"]',19,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:48','2025-05-04 15:53:48'),(65,'featured_image','[\"jobs\\/img5.png\"]',20,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:48','2025-05-04 15:53:48'),(66,'featured_image','[\"jobs\\/img1.png\"]',21,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:48','2025-05-04 15:53:48'),(67,'featured_image','[\"jobs\\/img1.png\"]',22,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:48','2025-05-04 15:53:48'),(68,'featured_image','[\"jobs\\/img2.png\"]',23,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:48','2025-05-04 15:53:48'),(69,'featured_image','[\"jobs\\/img9.png\"]',24,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:48','2025-05-04 15:53:48'),(70,'featured_image','[\"jobs\\/img6.png\"]',25,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:48','2025-05-04 15:53:48'),(71,'featured_image','[\"jobs\\/img5.png\"]',26,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:48','2025-05-04 15:53:48'),(72,'featured_image','[\"jobs\\/img2.png\"]',27,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:48','2025-05-04 15:53:48'),(73,'featured_image','[\"jobs\\/img9.png\"]',28,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:48','2025-05-04 15:53:48'),(74,'featured_image','[\"jobs\\/img6.png\"]',29,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:48','2025-05-04 15:53:48'),(75,'featured_image','[\"jobs\\/img4.png\"]',30,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:48','2025-05-04 15:53:48'),(76,'featured_image','[\"jobs\\/img7.png\"]',31,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:48','2025-05-04 15:53:48'),(77,'featured_image','[\"jobs\\/img7.png\"]',32,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:48','2025-05-04 15:53:48'),(78,'featured_image','[\"jobs\\/img7.png\"]',33,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:48','2025-05-04 15:53:48'),(79,'featured_image','[\"jobs\\/img3.png\"]',34,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:48','2025-05-04 15:53:48'),(80,'featured_image','[\"jobs\\/img2.png\"]',35,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:48','2025-05-04 15:53:48'),(81,'featured_image','[\"jobs\\/img6.png\"]',36,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:48','2025-05-04 15:53:48'),(82,'featured_image','[\"jobs\\/img7.png\"]',37,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:48','2025-05-04 15:53:48'),(83,'featured_image','[\"jobs\\/img7.png\"]',38,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:48','2025-05-04 15:53:48'),(84,'featured_image','[\"jobs\\/img4.png\"]',39,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:48','2025-05-04 15:53:48'),(85,'featured_image','[\"jobs\\/img9.png\"]',40,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:48','2025-05-04 15:53:48'),(86,'featured_image','[\"jobs\\/img5.png\"]',41,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:48','2025-05-04 15:53:48'),(87,'featured_image','[\"jobs\\/img2.png\"]',42,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:48','2025-05-04 15:53:48'),(88,'featured_image','[\"jobs\\/img9.png\"]',43,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:48','2025-05-04 15:53:48'),(89,'featured_image','[\"jobs\\/img2.png\"]',44,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:48','2025-05-04 15:53:48'),(90,'featured_image','[\"jobs\\/img8.png\"]',45,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:48','2025-05-04 15:53:48'),(91,'featured_image','[\"jobs\\/img7.png\"]',46,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:48','2025-05-04 15:53:48'),(92,'featured_image','[\"jobs\\/img7.png\"]',47,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:48','2025-05-04 15:53:48'),(93,'featured_image','[\"jobs\\/img3.png\"]',48,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:48','2025-05-04 15:53:48'),(94,'featured_image','[\"jobs\\/img1.png\"]',49,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:48','2025-05-04 15:53:48'),(95,'featured_image','[\"jobs\\/img3.png\"]',50,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:48','2025-05-04 15:53:48'),(96,'featured_image','[\"jobs\\/img8.png\"]',51,'Botble\\JobBoard\\Models\\Job','2025-05-04 15:53:48','2025-05-04 15:53:48'),(97,'cover_image','[\"covers\\/1.png\"]',1,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:53:49','2025-05-04 15:53:49'),(98,'cover_image','[\"covers\\/1.png\"]',2,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:53:49','2025-05-04 15:53:49'),(99,'cover_image','[\"covers\\/2.png\"]',3,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:53:49','2025-05-04 15:53:49'),(100,'cover_image','[\"covers\\/3.png\"]',4,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:53:50','2025-05-04 15:53:50'),(101,'cover_image','[\"covers\\/3.png\"]',5,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:53:50','2025-05-04 15:53:50'),(102,'cover_image','[\"covers\\/3.png\"]',6,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:53:50','2025-05-04 15:53:50'),(103,'cover_image','[\"covers\\/1.png\"]',7,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:53:50','2025-05-04 15:53:50'),(104,'cover_image','[\"covers\\/2.png\"]',8,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:53:51','2025-05-04 15:53:51'),(105,'cover_image','[\"covers\\/3.png\"]',9,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:53:51','2025-05-04 15:53:51'),(106,'cover_image','[\"covers\\/2.png\"]',10,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:53:51','2025-05-04 15:53:51'),(107,'cover_image','[\"covers\\/1.png\"]',11,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:53:51','2025-05-04 15:53:51'),(108,'cover_image','[\"covers\\/3.png\"]',12,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:53:52','2025-05-04 15:53:52'),(109,'cover_image','[\"covers\\/3.png\"]',13,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:53:52','2025-05-04 15:53:52'),(110,'cover_image','[\"covers\\/3.png\"]',14,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:53:52','2025-05-04 15:53:52'),(111,'cover_image','[\"covers\\/3.png\"]',15,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:53:52','2025-05-04 15:53:52'),(112,'cover_image','[\"covers\\/1.png\"]',16,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:53:52','2025-05-04 15:53:52'),(113,'cover_image','[\"covers\\/1.png\"]',17,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:53:53','2025-05-04 15:53:53'),(114,'cover_image','[\"covers\\/3.png\"]',18,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:53:53','2025-05-04 15:53:53'),(115,'cover_image','[\"covers\\/1.png\"]',19,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:53:53','2025-05-04 15:53:53'),(116,'cover_image','[\"covers\\/3.png\"]',20,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:53:53','2025-05-04 15:53:53'),(117,'cover_image','[\"covers\\/3.png\"]',21,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:53:54','2025-05-04 15:53:54'),(118,'cover_image','[\"covers\\/1.png\"]',22,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:53:54','2025-05-04 15:53:54'),(119,'cover_image','[\"covers\\/2.png\"]',23,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:53:54','2025-05-04 15:53:54'),(120,'cover_image','[\"covers\\/3.png\"]',24,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:53:54','2025-05-04 15:53:54'),(121,'cover_image','[\"covers\\/3.png\"]',25,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:53:55','2025-05-04 15:53:55'),(122,'cover_image','[\"covers\\/1.png\"]',26,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:53:55','2025-05-04 15:53:55'),(123,'cover_image','[\"covers\\/3.png\"]',27,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:53:55','2025-05-04 15:53:55'),(124,'cover_image','[\"covers\\/2.png\"]',28,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:53:55','2025-05-04 15:53:55'),(125,'cover_image','[\"covers\\/2.png\"]',29,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:53:55','2025-05-04 15:53:55'),(126,'cover_image','[\"covers\\/2.png\"]',30,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:53:56','2025-05-04 15:53:56'),(127,'cover_image','[\"covers\\/1.png\"]',31,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:53:56','2025-05-04 15:53:56'),(128,'cover_image','[\"covers\\/2.png\"]',32,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:53:56','2025-05-04 15:53:56'),(129,'cover_image','[\"covers\\/2.png\"]',33,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:53:56','2025-05-04 15:53:56'),(130,'cover_image','[\"covers\\/2.png\"]',34,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:53:57','2025-05-04 15:53:57'),(131,'cover_image','[\"covers\\/3.png\"]',35,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:53:57','2025-05-04 15:53:57'),(132,'cover_image','[\"covers\\/2.png\"]',36,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:53:57','2025-05-04 15:53:57'),(133,'cover_image','[\"covers\\/2.png\"]',37,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:53:57','2025-05-04 15:53:57'),(134,'cover_image','[\"covers\\/1.png\"]',38,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:53:58','2025-05-04 15:53:58'),(135,'cover_image','[\"covers\\/2.png\"]',39,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:53:58','2025-05-04 15:53:58'),(136,'cover_image','[\"covers\\/2.png\"]',40,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:53:58','2025-05-04 15:53:58'),(137,'cover_image','[\"covers\\/1.png\"]',41,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:53:58','2025-05-04 15:53:58'),(138,'cover_image','[\"covers\\/3.png\"]',42,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:53:58','2025-05-04 15:53:58'),(139,'cover_image','[\"covers\\/1.png\"]',43,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:53:59','2025-05-04 15:53:59'),(140,'cover_image','[\"covers\\/3.png\"]',44,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:53:59','2025-05-04 15:53:59'),(141,'cover_image','[\"covers\\/2.png\"]',45,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:53:59','2025-05-04 15:53:59'),(142,'cover_image','[\"covers\\/2.png\"]',46,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:53:59','2025-05-04 15:53:59'),(143,'cover_image','[\"covers\\/1.png\"]',47,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:00','2025-05-04 15:54:00'),(144,'cover_image','[\"covers\\/1.png\"]',48,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:00','2025-05-04 15:54:00'),(145,'cover_image','[\"covers\\/3.png\"]',49,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:00','2025-05-04 15:54:00'),(146,'cover_image','[\"covers\\/2.png\"]',50,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:00','2025-05-04 15:54:00'),(147,'cover_image','[\"covers\\/3.png\"]',51,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:01','2025-05-04 15:54:01'),(148,'cover_image','[\"covers\\/3.png\"]',52,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:01','2025-05-04 15:54:01'),(149,'cover_image','[\"covers\\/1.png\"]',53,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:01','2025-05-04 15:54:01'),(150,'cover_image','[\"covers\\/2.png\"]',54,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:01','2025-05-04 15:54:01'),(151,'cover_image','[\"covers\\/3.png\"]',55,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:01','2025-05-04 15:54:01'),(152,'cover_image','[\"covers\\/1.png\"]',56,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:02','2025-05-04 15:54:02'),(153,'cover_image','[\"covers\\/2.png\"]',57,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:02','2025-05-04 15:54:02'),(154,'cover_image','[\"covers\\/1.png\"]',58,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:02','2025-05-04 15:54:02'),(155,'cover_image','[\"covers\\/1.png\"]',59,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:02','2025-05-04 15:54:02'),(156,'cover_image','[\"covers\\/1.png\"]',60,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:03','2025-05-04 15:54:03'),(157,'cover_image','[\"covers\\/3.png\"]',61,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:03','2025-05-04 15:54:03'),(158,'cover_image','[\"covers\\/2.png\"]',62,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:03','2025-05-04 15:54:03'),(159,'cover_image','[\"covers\\/2.png\"]',63,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:03','2025-05-04 15:54:03'),(160,'cover_image','[\"covers\\/2.png\"]',64,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:04','2025-05-04 15:54:04'),(161,'cover_image','[\"covers\\/2.png\"]',65,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:04','2025-05-04 15:54:04'),(162,'cover_image','[\"covers\\/1.png\"]',66,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:04','2025-05-04 15:54:04'),(163,'cover_image','[\"covers\\/2.png\"]',67,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:04','2025-05-04 15:54:04'),(164,'cover_image','[\"covers\\/1.png\"]',68,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:05','2025-05-04 15:54:05'),(165,'cover_image','[\"covers\\/3.png\"]',69,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:05','2025-05-04 15:54:05'),(166,'cover_image','[\"covers\\/3.png\"]',70,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:05','2025-05-04 15:54:05'),(167,'cover_image','[\"covers\\/3.png\"]',71,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:05','2025-05-04 15:54:05'),(168,'cover_image','[\"covers\\/1.png\"]',72,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:05','2025-05-04 15:54:05'),(169,'cover_image','[\"covers\\/2.png\"]',73,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:06','2025-05-04 15:54:06'),(170,'cover_image','[\"covers\\/2.png\"]',74,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:06','2025-05-04 15:54:06'),(171,'cover_image','[\"covers\\/1.png\"]',75,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:06','2025-05-04 15:54:06'),(172,'cover_image','[\"covers\\/3.png\"]',76,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:06','2025-05-04 15:54:06'),(173,'cover_image','[\"covers\\/2.png\"]',77,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:07','2025-05-04 15:54:07'),(174,'cover_image','[\"covers\\/2.png\"]',78,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:07','2025-05-04 15:54:07'),(175,'cover_image','[\"covers\\/3.png\"]',79,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:07','2025-05-04 15:54:07'),(176,'cover_image','[\"covers\\/3.png\"]',80,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:07','2025-05-04 15:54:07'),(177,'cover_image','[\"covers\\/2.png\"]',81,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:08','2025-05-04 15:54:08'),(178,'cover_image','[\"covers\\/1.png\"]',82,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:08','2025-05-04 15:54:08'),(179,'cover_image','[\"covers\\/1.png\"]',83,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:08','2025-05-04 15:54:08'),(180,'cover_image','[\"covers\\/1.png\"]',84,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:08','2025-05-04 15:54:08'),(181,'cover_image','[\"covers\\/1.png\"]',85,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:09','2025-05-04 15:54:09'),(182,'cover_image','[\"covers\\/3.png\"]',86,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:09','2025-05-04 15:54:09'),(183,'cover_image','[\"covers\\/2.png\"]',87,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:09','2025-05-04 15:54:09'),(184,'cover_image','[\"covers\\/2.png\"]',88,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:09','2025-05-04 15:54:09'),(185,'cover_image','[\"covers\\/1.png\"]',89,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:09','2025-05-04 15:54:09'),(186,'cover_image','[\"covers\\/2.png\"]',90,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:10','2025-05-04 15:54:10'),(187,'cover_image','[\"covers\\/3.png\"]',91,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:10','2025-05-04 15:54:10'),(188,'cover_image','[\"covers\\/1.png\"]',92,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:10','2025-05-04 15:54:10'),(189,'cover_image','[\"covers\\/3.png\"]',93,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:10','2025-05-04 15:54:10'),(190,'cover_image','[\"covers\\/3.png\"]',94,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:11','2025-05-04 15:54:11'),(191,'cover_image','[\"covers\\/1.png\"]',95,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:11','2025-05-04 15:54:11'),(192,'cover_image','[\"covers\\/3.png\"]',96,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:11','2025-05-04 15:54:11'),(193,'cover_image','[\"covers\\/3.png\"]',97,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:11','2025-05-04 15:54:11'),(194,'cover_image','[\"covers\\/3.png\"]',98,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:12','2025-05-04 15:54:12'),(195,'cover_image','[\"covers\\/3.png\"]',99,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:12','2025-05-04 15:54:12'),(196,'cover_image','[\"covers\\/2.png\"]',100,'Botble\\JobBoard\\Models\\Account','2025-05-04 15:54:12','2025-05-04 15:54:12');
/*!40000 ALTER TABLE `meta_boxes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=145 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'0001_01_01_000001_create_cache_table',1),(2,'2013_04_09_032329_create_base_tables',1),(3,'2013_04_09_062329_create_revisions_table',1),(4,'2014_10_12_000000_create_users_table',1),(5,'2014_10_12_100000_create_password_reset_tokens_table',1),(6,'2016_06_10_230148_create_acl_tables',1),(7,'2016_06_14_230857_create_menus_table',1),(8,'2016_06_28_221418_create_pages_table',1),(9,'2016_10_05_074239_create_setting_table',1),(10,'2016_11_28_032840_create_dashboard_widget_tables',1),(11,'2016_12_16_084601_create_widgets_table',1),(12,'2017_05_09_070343_create_media_tables',1),(13,'2017_11_03_070450_create_slug_table',1),(14,'2019_01_05_053554_create_jobs_table',1),(15,'2019_08_19_000000_create_failed_jobs_table',1),(16,'2019_12_14_000001_create_personal_access_tokens_table',1),(17,'2022_04_20_100851_add_index_to_media_table',1),(18,'2022_04_20_101046_add_index_to_menu_table',1),(19,'2022_07_10_034813_move_lang_folder_to_root',1),(20,'2022_08_04_051940_add_missing_column_expires_at',1),(21,'2022_09_01_000001_create_admin_notifications_tables',1),(22,'2022_10_14_024629_drop_column_is_featured',1),(23,'2022_11_18_063357_add_missing_timestamp_in_table_settings',1),(24,'2022_12_02_093615_update_slug_index_columns',1),(25,'2023_01_30_024431_add_alt_to_media_table',1),(26,'2023_02_16_042611_drop_table_password_resets',1),(27,'2023_04_10_103353_fix_social_links',1),(28,'2023_04_23_005903_add_column_permissions_to_admin_notifications',1),(29,'2023_05_10_075124_drop_column_id_in_role_users_table',1),(30,'2023_07_19_152743_migrate_old_city_state_image',1),(31,'2023_08_21_090810_make_page_content_nullable',1),(32,'2023_09_14_021936_update_index_for_slugs_table',1),(33,'2023_12_07_095130_add_color_column_to_media_folders_table',1),(34,'2023_12_17_162208_make_sure_column_color_in_media_folders_nullable',1),(35,'2023_12_20_034718_update_invoice_amount',1),(36,'2024_04_04_110758_update_value_column_in_user_meta_table',1),(37,'2024_05_12_091229_add_column_visibility_to_table_media_files',1),(38,'2024_07_07_091316_fix_column_url_in_menu_nodes_table',1),(39,'2024_07_12_100000_change_random_hash_for_media',1),(40,'2024_09_30_024515_create_sessions_table',1),(41,'2020_11_18_150916_ads_create_ads_table',2),(42,'2021_12_02_035301_add_ads_translations_table',2),(43,'2023_04_17_062645_add_open_in_new_tab',2),(44,'2023_11_07_023805_add_tablet_mobile_image',2),(45,'2024_04_01_043317_add_google_adsense_slot_id_to_ads_table',2),(46,'2024_04_27_100730_improve_analytics_setting',3),(47,'2015_06_29_025744_create_audit_history',4),(48,'2023_11_14_033417_change_request_column_in_table_audit_histories',4),(49,'2025_04_03_000001_add_user_type_to_audit_histories_table',4),(50,'2015_06_18_033822_create_blog_table',5),(51,'2021_02_16_092633_remove_default_value_for_author_type',5),(52,'2021_12_03_030600_create_blog_translations',5),(53,'2022_04_19_113923_add_index_to_table_posts',5),(54,'2023_08_29_074620_make_column_author_id_nullable',5),(55,'2024_07_30_091615_fix_order_column_in_categories_table',5),(56,'2025_01_06_033807_add_default_value_for_categories_author_type',5),(57,'2016_06_17_091537_create_contacts_table',6),(58,'2023_11_10_080225_migrate_contact_blacklist_email_domains_to_core',6),(59,'2024_03_20_080001_migrate_change_attribute_email_to_nullable_form_contacts_table',6),(60,'2024_03_25_000001_update_captcha_settings_for_contact',6),(61,'2024_04_19_063914_create_custom_fields_table',6),(62,'2018_07_09_221238_create_faq_table',7),(63,'2021_12_03_082134_create_faq_translations',7),(64,'2023_11_17_063408_add_description_column_to_faq_categories_table',7),(65,'2016_10_13_150201_create_galleries_table',8),(66,'2021_12_03_082953_create_gallery_translations',8),(67,'2022_04_30_034048_create_gallery_meta_translations_table',8),(68,'2023_08_29_075308_make_column_user_id_nullable',8),(69,'2022_06_20_093259_create_job_board_tables',9),(70,'2022_09_12_061845_update_table_activity_logs',9),(71,'2022_09_13_042407_create_table_jb_jobs_types',9),(72,'2022_09_15_030017_update_jb_jobs_table',9),(73,'2022_09_15_094840_add_job_employer_colleagues',9),(74,'2022_09_27_000001_create_jb_invoices_tables',9),(75,'2022_09_30_144924_update_jobs_table',9),(76,'2022_10_04_085631_add_company_logo_to_jb_invoices',9),(77,'2022_10_10_030606_create_reviews_table',9),(78,'2022_11_09_065056_add_missing_jobs_page',9),(79,'2022_11_10_065056_add_columns_to_accounts',9),(80,'2022_11_16_034756_add_column_cover_letter_to_accounts',9),(81,'2022_11_29_304756_create_jb_account_favorite_skills_table',9),(82,'2022_11_29_304757_create_jb_account_favorite_tags',9),(83,'2022_12_26_304758_create_table_jb_experiences',9),(84,'2022_12_26_304759_create_table_jb_education',9),(85,'2023_01_31_023233_create_jb_custom_fields_table',9),(86,'2023_02_06_024257_add_package_translations',9),(87,'2023_02_08_062457_add_custom_fields_translation_table',9),(88,'2023_04_03_126927_add_parent_id_to_jb_categories_table',9),(89,'2023_05_04_000001_add_hide_cv_to_jb_accounts_table',9),(90,'2023_05_09_062031_unique_reviews_table',9),(91,'2023_05_13_180010_make_jb_reviews_table_morphable',9),(92,'2023_05_16_113126_fix_account_confirmed_at',9),(93,'2023_07_03_135746_add_zip_code_to_jb_jobs_table',9),(94,'2023_07_06_022808_create_jb_coupons_table',9),(95,'2023_07_14_045213_add_coupon_code_column_to_jb_invoices_table',9),(96,'2024_01_31_022842_add_description_to_jb_packages_table',9),(97,'2024_02_01_080657_add_tax_id_column_to_jb_companies_table',9),(98,'2024_05_02_030658_add_field_unique_id_to_jb_accounts_and_jb_companies_table',9),(99,'2024_07_22_122219_create_jb_account_languages_table',9),(100,'2024_09_06_070120_update_jb_packages_table',9),(101,'2024_09_23_075542_add_accounts_translations',9),(102,'2024_10_28_062842_add_unique_field_to_jb_jobs_table',9),(103,'2025_01_07_020057_create_jb_companies_translations',9),(104,'2025_01_14_035040_add_features_to_packages_translations',9),(105,'2025_01_25_081129_add_address_to_jobs_translations',9),(106,'2025_02_03_035948_update_field_apply_url_of_jb_jobs_table',9),(107,'2016_10_03_032336_create_languages_table',10),(108,'2023_09_14_022423_add_index_for_language_table',10),(109,'2021_10_25_021023_fix-priority-load-for-language-advanced',11),(110,'2021_12_03_075608_create_page_translations',11),(111,'2023_07_06_011444_create_slug_translations_table',11),(112,'2019_11_18_061011_create_country_table',12),(113,'2021_12_03_084118_create_location_translations',12),(114,'2021_12_03_094518_migrate_old_location_data',12),(115,'2021_12_10_034440_switch_plugin_location_to_use_language_advanced',12),(116,'2022_01_16_085908_improve_plugin_location',12),(117,'2022_08_04_052122_delete_location_backup_tables',12),(118,'2023_04_23_061847_increase_state_translations_abbreviation_column',12),(119,'2023_07_26_041451_add_more_columns_to_location_table',12),(120,'2023_07_27_041451_add_more_columns_to_location_translation_table',12),(121,'2023_08_15_073307_drop_unique_in_states_cities_translations',12),(122,'2023_10_21_065016_make_state_id_in_table_cities_nullable',12),(123,'2024_08_17_094600_add_image_into_countries',12),(124,'2025_01_08_093652_add_zip_code_to_cities',12),(125,'2017_10_24_154832_create_newsletter_table',13),(126,'2024_03_25_000001_update_captcha_settings_for_newsletter',13),(127,'2017_05_18_080441_create_payment_tables',14),(128,'2021_03_27_144913_add_customer_type_into_table_payments',14),(129,'2021_05_24_034720_make_column_currency_nullable',14),(130,'2021_08_09_161302_add_metadata_column_to_payments_table',14),(131,'2021_10_19_020859_update_metadata_field',14),(132,'2022_06_28_151901_activate_paypal_stripe_plugin',14),(133,'2022_07_07_153354_update_charge_id_in_table_payments',14),(134,'2024_07_04_083133_create_payment_logs_table',14),(135,'2025_04_12_000003_add_payment_fee_to_payments_table',14),(136,'2025_05_22_000001_add_payment_fee_type_to_settings_table',14),(137,'2025_04_08_040931_create_social_logins_table',15),(138,'2022_11_02_092723_team_create_team_table',16),(139,'2023_08_11_094574_update_team_table',16),(140,'2023_11_30_085354_add_missing_description_to_team',16),(141,'2018_07_09_214610_create_testimonial_table',17),(142,'2021_12_03_083642_create_testimonials_translations',17),(143,'2016_10_07_193005_create_translations_table',18),(144,'2023_12_12_105220_drop_translations_table',18);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `newsletters`
--

DROP TABLE IF EXISTS `newsletters`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `newsletters` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `email` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'subscribed',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `newsletters`
--

LOCK TABLES `newsletters` WRITE;
/*!40000 ALTER TABLE `newsletters` DISABLE KEYS */;
/*!40000 ALTER TABLE `newsletters` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pages`
--

DROP TABLE IF EXISTS `pages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pages` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` longtext COLLATE utf8mb4_unicode_ci,
  `user_id` bigint unsigned DEFAULT NULL,
  `image` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `template` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(400) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `pages_user_id_index` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pages`
--

LOCK TABLES `pages` WRITE;
/*!40000 ALTER TABLE `pages` DISABLE KEYS */;
INSERT INTO `pages` VALUES (1,'Homepage 1','<div>[search-box title=\"The Easiest Way to Get Your New Job\" highlight_text=\"Easiest Way\" description=\"Each month, more than 3 million job seekers turn to website in their search for work, making over 140,000 applications every single day\" banner_image_1=\"pages/banner1.png\" icon_top_banner=\"pages/icon-top-banner.png\" banner_image_2=\"pages/banner2.png\" icon_bottom_banner=\"pages/icon-bottom-banner.png\" style=\"style-1\" trending_keywords=\"Design,Development,Manager,Senior\"][/search-box]</div><div>[featured-job-categories title=\"Browse by category\" subtitle=\"Find the job that’s perfect for you. about 800+ new jobs everyday\"][/featured-job-categories]</div><div>[apply-banner subtitle=\"Let’s Work Together &lt;br\\&gt;&amp; Explore Opportunities\" highlight_sub_title_text=\"Work, Explore\" title_1=\"We are\" title_2=\"HIRING\" button_apply_text=\"Apply\" button_apply_link=\"#\" apply_image_left=\"pages/bg-left-hiring.png\" apply_image_right=\"pages/bg-right-hiring.png\"][/apply-banner]</div><div>[job-of-the-day title=\"Jobs of the day\" subtitle=\"Search and connect with the right candidates faster.\" job_categories=\"4,9,1,3,5,7\" style=\"style-1\"][/job-of-the-day]</div><div>[job-grid title=\"Find The One That’s Right For You\" high_light_title_text=\"Right\" subtitle=\"Millions Of Jobs.\" description=\"Search all the open positions on the web. Get your own personalized salary estimate. Read reviews on over 600,000 companies worldwide. The right job is out there.\" image_job_1=\"pages/img-chart.png\" image_job_2=\"pages/controlcard.png\" image=\"pages/img1.png\" button_text=\"Search jobs\" button_url=\"#\" link_text=\"Learn more\" link_text_url=\"#\"][/job-grid]</div><div>[top-companies title=\"Top Recruiters\" description=\"Discover your next career move, freelance gig, or internship\"][/top-companies]</div><div>[job-by-location title=\"Jobs by Location\" description=\"Find your favourite jobs and get the benefits of yourself\" city=\"1,2,3,4,5,6\"][/job-by-location]</div><div>[news-and-blogs title=\"News and Blog\" subtitle=\"Get the latest news, updates and tips\"][/news-and-blogs]</div>',1,NULL,'homepage',NULL,'published','2025-05-04 15:53:41','2025-05-04 15:53:41'),(2,'Homepage 2','<div>[search-box subtitle=\"We have 150,000+ live jobs\" title=\"The #1 Job Board for Hiring or Find your next job\" highlight_text=\"Job Board for\" description=\"Each month, more than 3 million job seekers turn to website in their search for work, making over 140,000 applications every single day\" counter_title_1=\"Daily Jobs Posted\" counter_number_1=\"265\" counter_title_2=\"Recruiters\" counter_number_2=\"17\" counter_title_3=\"Freelancers\" counter_number_3=\"15\" counter_title_4=\"Blog Tips\" counter_number_4=\"28\" background_image=\"pages/banner-section-search-box.png\" style=\"style-2\" trending_keywords=\"Design,Development,Manager,Senior\"][/search-box]</div><div>[job-of-the-day title=\"Jobs of the day\" subtitle=\"Search and connect with the right candidates faster.\" job_categories=\"1,2,5,4,7,8\" style=\"style-2\"][/job-of-the-day]</div><div>[popular-category title=\"Popular category\" subtitle=\"Search and connect with the right candidates faster.\"][/popular-category]</div><div>[job-by-location title=\"Jobs by Location\" description=\"Find your favourite jobs and get the benefits of yourself\" city=\"12,46,69,111,121,116,62\" style=\"style-2\"][/job-by-location]</div><div>[counter-section counter_title_1=\"Completed Cases\" counter_description_1=\"We always provide people a complete solution upon focused of any business\" counter_number_1=\"1000\" counter_title_2=\"Our Office\" counter_description_2=\"We always provide people a complete solution upon focused of any business\" counter_number_2=\"1\" counter_title_3=\"Skilled People\" counter_description_3=\"We always provide people a complete solution upon focused of any business\" counter_number_3=\"6\" counter_title_4=\"Happy Clients\" counter_description_4=\"We always provide people a complete solution upon focused of any business\" counter_number_4=\"2\"][/counter-section]</div><div>[top-companies title=\"Top Recruiters\" description=\"Discover your next career move, freelance gig, or internship\" style=\"style-2\"][/top-companies]</div><div>[advertisement-banner first_title=\"Job Tools Services\" first_description=\"Lorem ipsum dolor sit amet, consectetur adipiscing elit. Aliquam laoreet rutrum quam, id faucibus erat interdum a. Curabitur eget tortor a nulla interdum semper.\" load_more_first_content_text=\"Find Out More\" load_more_link_first_content=\"#\" image_of_first_content=\"pages/job-tools.png\" second_title=\"Planning a Job?\" second_description=\"Lorem ipsum dolor sit amet, consectetur adipiscing elit. Aliquam laoreet rutrum quam, id faucibus erat interdum a. Curabitur eget tortor a nulla interdum semper.\" load_more_second_content_text=\"Find Out More\" load_more_link_second_content=\"#\" image_of_second_content=\"pages/planning-job.png\"][/advertisement-banner]</div><div>[news-and-blogs title=\"News and Blog\" subtitle=\"Get the latest news, updates and tips\" button_text=\"Load More Posts\" button_link=\"#\" style=\"style-2\"][/news-and-blogs]</div>',1,NULL,'homepage',NULL,'published','2025-05-04 15:53:41','2025-05-04 15:53:41'),(3,'Homepage 3','<div>[search-box title=\"The #1 Job Board for Hiring or Find your next job\" highlight_text=\"Job Board for\" description=\"Each month, more than 3 million job seekers turn to website in their search for work, making over 140,000 applications every single day\" style=\"style-3\" trending_keywords=\"Design,Development,Manager,Senior\"][/search-box]</div><div>[job-of-the-day title=\"Jobs of the day\" subtitle=\"Search and connect with the right candidates faster.\" job_categories=\"1,2,5,4,7,8\" style=\"style-3\"][/job-of-the-day]</div><div>[top-candidates title=\"Top Candidates\" description=\"Jobs is a curated job board of the best jobs for developers, designers and marketers in the tech industry.\" limit=\"8\" style=\"style-3\"][/top-candidates]</div><div>[top-companies title=\"Top Recruiters\" description=\"Discover your next career move, freelance gig, or internship\" style=\"style-3\"][/top-companies]</div><div>[apply-banner subtitle=\"Let’s Work Together &lt;br\\&gt;&amp; Explore Opportunities\" highlight_sub_title_text=\"Work, Explore\" title_1=\"We are\" title_2=\"HIRING\" button_apply_text=\"Apply\" button_apply_link=\"#\" apply_image_left=\"pages/bg-left-hiring.png\" apply_image_right=\"pages/bg-right-hiring.png\" style=\"style-3\"][/apply-banner]</div><div>[our-partners title=\"Trusted by\" name_1=\"Asus\" url_1=\"https://www.asus.com\" image_1=\"our-partners/asus.png\" name_2=\"Dell\" url_2=\"https://www.dell.com\" image_2=\"our-partners/dell.png\" name_3=\"Microsoft\" url_3=\"https://www.microsoft.com\" image_3=\"our-partners/microsoft.png\" name_4=\"Acer\" url_4=\"https://www.acer.com\" image_4=\"our-partners/acer.png\" name_5=\"Nokia\" url_5=\"https://www.nokia.com\" image_5=\"our-partners/nokia.png\"][/our-partners]</div><div>[news-and-blogs title=\"News and Blog\" subtitle=\"Get the latest news, updates and tips\" button_text=\"Load More Posts\" button_link=\"#\" style=\"style-3\"][/news-and-blogs]</div>',1,NULL,'homepage',NULL,'published','2025-05-04 15:53:41','2025-05-04 15:53:41'),(4,'Homepage 4','<div>[search-box title=\"Get The Right Job You Deserve\" highlight_text=\"Right Job\" banner_image_1=\"pages/home-page-4-banner.png\" style=\"style-1\" trending_keywords=\"Designer, Web, IOS, Developer, PHP, Senior, Engineer\" background_color=\"#000\"][/search-box]</div><div>[job-of-the-day title=\"Latest Jobs Post\" subtitle=\"Explore the different types of available jobs to apply discover which is right for you.\" job_categories=\"1,2,3,4,5,6,8,7\" style=\"style-3\"][/job-of-the-day]</div><div>[featured-job-categories title=\"Browse by category\" subtitle=\"Find the job that’s perfect for you. about 800+ new jobs everyday\" limit_category=\"10\" background_image=\"pages/bg-cat.png\" style=\"style-2\"][/featured-job-categories]</div><div>[[testimonials title=\"See Some Words\" description=\"Thousands of employee get their ideal jobs and feed back to us!\" style=\"style-2\"][/testimonials]</div><div>[our-partners title=\"Trusted by\" name_1=\"Asus\" url_1=\"https://www.asus.com\" image_1=\"our-partners/asus.png\" name_2=\"Dell\" url_2=\"https://www.dell.com\" image_2=\"our-partners/dell.png\" name_3=\"Microsoft\" url_3=\"https://www.microsoft.com\" image_3=\"our-partners/microsoft.png\" name_4=\"Acer\" url_4=\"https://www.acer.com\" image_4=\"our-partners/acer.png\" name_5=\"Nokia\" url_5=\"https://www.nokia.com\" image_5=\"our-partners/nokia.png\"][/our-partners]</div><div>[popular-category title=\"Popular category\" subtitle=\"Search and connect with the right candidates faster.\"][/popular-category]</div><div>[job-by-location title=\"Jobs by Location\" description=\"Find your favourite jobs and get the benefits of yourself\" city=\"12,46,69,111,121,116,62\" style=\"style-2\"][/job-by-location]</div><div>[news-and-blogs title=\"News and Blog\" subtitle=\"Get the latest news, updates and tips\" button_text=\"Load More Posts\" button_link=\"#\"][/news-and-blogs]</div>',1,NULL,'homepage',NULL,'published','2025-05-04 15:53:41','2025-05-04 15:53:41'),(5,'Homepage 5','<div>[search-box title=\"Find Jobs, &#x3C;br&#x3E; Hire Creatives\" description=\"Each month, more than 3 million job seekers turn to website in their search for work, making over 140,000 applications every single day\" banner_image_1=\"pages/banner1.png\" banner_image_2=\"pages/banner2.png\" banner_image_3=\"pages/banner3.png\" banner_image_4=\"pages/banner4.png\" banner_image_5=\"pages/banner5.png\" banner_image_6=\"pages/banner6.png\" style=\"style-5\"][/search-box]</div><div>[counter-section counter_title_1=\"Completed Cases\" counter_description_1=\"We always provide people a complete solution upon focused of any business\" counter_number_1=\"1000\" counter_title_2=\"Our Office\" counter_description_2=\"We always provide people a complete solution upon focused of any business\" counter_number_2=\"1\" counter_title_3=\"Skilled People\" counter_description_3=\"We always provide people a complete solution upon focused of any business\" counter_number_3=\"6\" counter_title_4=\"Happy Clients\" counter_description_4=\"We always provide people a complete solution upon focused of any business\" counter_number_4=\"2\"][/counter-section]</div><div>[popular-category title=\"Explore the Marketplace\" subtitle=\"Search and connect with the right candidates faster. Tell us what you’ve looking for and we’ll get to work for you.\" style=\"style-5\"][/popular-category]</div><div>[job-of-the-day title=\"Latest Jobs Post\" subtitle=\"Explore the different types of available jobs to apply &#x3C;br&#x3E; discover which is right for you.\" job_categories=\"1,2,5,4,7,8\" style=\"style-2\"][/job-of-the-day]</div><div>[job-grid style=\"style-2\" title=\"Create Your Personal Account Profile\" subtitle=\"Create Profile\" description=\"Work Profile is a personality assessment that measures an individual\'s work personality through their workplace traits, social and emotional traits; as well as the values and aspirations that drive them forward.\" image=\"pages/img-profile.png\" button_text=\"Create Profile\" button_url=\"/register\"][/job-grid]</div><div>[how-it-works title=\"How It Works\" description=\"Just via some simple steps, you will find your ideal candidates you’r looking for!\" step_label_1=\"Register an &#x3C;br&#x3E; account to start\" step_help_1=\"Lorem ipsum dolor sit amet, consectetur adipisicing elit, sed do\" step_label_2=\"Explore over &#x3C;br&#x3E; thousands of resumes\" step_help_2=\"Lorem ipsum dolor sit amet, consectetur adipisicing elit, sed do\" step_label_3=\"Find the most &#x3C;br&#x3E; suitable candidate\" step_help_3=\"Lorem ipsum dolor sit amet, consectetur adipisicing elit, sed do\" button_label=\"Get Started\" button_url=\"#\"][/how-it-works]</div><div>[top-candidates title=\"Top Candidates\" description=\"Jobs is a curated job board of the best jobs for developers, designers &#x3C;br&#x3E; and marketers in the tech industry.\" limit=\"8\" style=\"style-5\"][/top-candidates]</div><div>[news-and-blogs title=\"News and Blog\" subtitle=\"Get the latest news, updates and tips\" button_text=\"Load More Posts\" button_link=\"#\" style=\"style-2\"][/news-and-blogs]</div>',1,NULL,'homepage',NULL,'published','2025-05-04 15:53:41','2025-05-04 15:53:41'),(6,'Homepage 6','<div>[search-box title=\"There Are 102,256 Postings Here For you!\" highlight_text=\"102,256\" description=\"Find Jobs, Employment & Career Opportunities\" style=\"style-4\" trending_keywords=\"Design,Development,Manager,Senior,,\" background_color=\"#000\"][/search-box]</div><div>[gallery image_1=\"galleries/1.jpg\" image_2=\"galleries/2.jpg\" image_3=\"galleries/3.jpg\" image_4=\"galleries/4.jpg\" image_5=\"galleries/5.jpg\"][/gallery]</div><div>[featured-job-categories title=\"Browse by category\" subtitle=\"Find the job that’s perfect for you. about 800+ new jobs everyday\"][/featured-job-categories]</div><div>[job-grid style=\"style-2\" title=\"Create Your Personal Account Profile\" subtitle=\"Create Profile\" description=\"Work Profile is a personality assessment that measures an individual\'s work personality through their workplace traits, social and emotional traits; as well as the values and aspirations that drive them forward.\" image=\"pages/img-profile.png\" button_text=\"Create Profile\" button_url=\"/register\"][/job-grid]</div><div>[job-of-the-day title=\"Latest Jobs Post\" subtitle=\"Explore the different types of available jobs to apply discover which is right for you.\" job_categories=\"1,2,3,4,5,6\" style=\"style-2\"][/job-of-the-day]</div><div>[job-search-banner title=\"Job search for people passionate about startup\" background_image=\"pages/img-job-search.png\" checkbox_title_1=\"Create an account\" checkbox_description_1=\"Lorem ipsum dolor sit amet, consectetur adipiscing elit. Donec nec justo a quam varius maximus. Maecenas sodales tortor quis tincidunt commodo.\" checkbox_title_2=\"Search for Jobs\" checkbox_description_2=\"Lorem ipsum dolor sit amet, consectetur adipiscing elit. Donec nec justo a quam varius maximus. Maecenas sodales tortor quis tincidunt commodo.\" checkbox_title_3=\"Save & Apply\" checkbox_description_3=\"Lorem ipsum dolor sit amet, consectetur adipiscing elit. Donec nec justo a quam varius maximus. Maecenas sodales tortor quis tincidunt commodo.\"][/job-search-banner]</div>',1,NULL,'homepage',NULL,'published','2025-05-04 15:53:41','2025-05-04 15:53:41'),(7,'Jobs','<div>[search-box title=\"The official IT Jobs site\" highlight_text=\"IT Jobs\" description=\"“JobBox is our first stop whenever we\'re hiring a PHP role. We\'ve hired 10 PHP developers in the last few years, all thanks to JobBox.” — Andrew Hall, Elite JSC.\" banner_image_1=\"pages/left-job-head.png\" banner_image_2=\"pages/right-job-head.png\" style=\"style-3\" background_color=\"#000\"][/search-box]</div><div>[job-list max_salary_range=\"10000\"][/job-list]</div>',1,NULL,'default',NULL,'published','2025-05-04 15:53:41','2025-05-04 15:53:41'),(8,'Companies','<div>[job-companies title=\"Browse Companies\" subtitle=\"Lorem ipsum dolor sit amet consectetur adipisicing elit. Vero repellendus magni, atque delectus molestias quis?\"][/job-companies]</div>',1,NULL,'default',NULL,'published','2025-05-04 15:53:41','2025-05-04 15:53:41'),(9,'Candidates','<div>[job-candidates title=\"Browse Candidates\" description=\"Lorem ipsum dolor sit amet consectetur adipisicing elit. Vero repellendus magni, atque &#x3C;br&#x3E; delectus molestias quis?\" number_per_page=\"9\" style=\"grid\"][/job-candidates]</div><div>[news-and-blogs title=\"News and Blog\" subtitle=\"Get the latest news, updates and tips\" style=\"style-2\"][/news-and-blogs]</div>',1,NULL,'default',NULL,'published','2025-05-04 15:53:41','2025-05-04 15:53:41'),(10,'About us','<div>[company-about title=\"About Our Company\" description=\"Lorem ipsum dolor sit amet, consectetur adipiscing elit. Quisque ligula ante, dictum non aliquet eu, dapibus ac quam. Morbi vel ante viverra orci tincidunt tempor eu id ipsum. Sed consectetur, risus a blandit tempor, velit magna pellentesque risus, at congue tellus dui quis nisl.\" title_box=\"What we can do?\" image=\"general/img-about2.png\" description_box=\"Aenean sollicituin, lorem quis bibendum auctor nisi elit consequat ipsum sagittis sem nibh id elit. Duis sed odio sit amet nibh vulputate cursus a sit amet maurisorbi accumsan ipsum velit. Nam nec tellus a odio tincidunt auctora ornare odio. Aenean sollicituin, lorem quis bibendum auctor nisi elit consequat ipsum sagittis sem nibh id elit. Duis sed odio sit amet nibh vulputate cursus a sit amet maurisorbi accumsan ipsum velit. Nam nec tellus a odio tincidunt auctora ornare odio. Class aptent taciti sociosqu ad litora torquent per conubia nostra, per inceptos himenaeos. Duis non nisi purus. Integer sit nostra, per inceptos himenaeos. Class aptent taciti sociosqu ad litora torquent per conubia nostra, per inceptos himenaeos. Duis non nisi purus. Integer sit nostra, per inceptos himenaeos.\" url=\"/\" text_button_box=\"Read more\"][/company-about]</div><div>[team title=\"About Our Company\" sub_title=\"OUR COMPANY\" description=\"Lorem ipsum dolor sit amet, consectetur adipiscing elit. Quisque ligula ante, dictum non aliquet eu, dapibus ac quam. Morbi vel ante viverra orci tincidunt tempor eu id ipsum. Sed consectetur, risus a blandit tempor, velit magna pellentesque risus, at congue tellus dui quis nisl.\" number_of_people=\"8\"][/team]</div><div>[news-and-blogs title=\"News and Blog\" subtitle=\"Get the latest news, updates and tips\" button_text=\"View More\" button_link=\"/blog\" style=\"style-2\"][/news-and-blogs]</div><div>[testimonials title=\"Our Happy Customer\" description=\"When it comes to choosing the right web hosting provider, we know how easy it is to get overwhelmed with the number.\"][/testimonials]</div>',1,NULL,'page-detail','Get the latest news, updates and tips','published','2025-05-04 15:53:41','2025-05-04 15:53:41'),(11,'Pricing Plan','<div>[pricing-table title=\"Pricing Table\" subtitle=\"Choose The Best Plan That’s For You\" number_of_package=\"3\"][/pricing-table]</div><div>[faq title=\"Frequently Asked Questions\" subtitle=\"Aliquam a augue suscipit, luctus neque purus ipsum neque dolor primis a libero tempus, blandit and cursus varius and magnis sapien\" number_of_faq=\"4\"][/faq]</div><div>[testimonials title=\"Our Happy Customer\" subtitle=\"When it comes to choosing the right web hosting provider, we know how easy it is to get overwhelmed with the number.\"][/testimonials]</div>',1,NULL,'default',NULL,'published','2025-05-04 15:53:41','2025-05-04 15:53:41'),(12,'Contact','<div>[company-information company_name=\"Jobbox Company\" logo_company=\"general/logo-company.png\" company_address=\"205 North Michigan Avenue, Suite 810 Chicago, 60601, US\" company_phone=\"0543213336\" company_email=\"contact@jobbox.com\" branch_company_name_0=\"London\" branch_company_address_0=\"2118 Thornridge Cir. Syracuse, Connecticut 35624\" branch_company_name_1=\"New York\" branch_company_address_1=\"4517 Washington Ave. Manchester, Kentucky 39495\" branch_company_name_2=\"Chicago\" branch_company_address_2=\"3891 Ranchview Dr. Richardson, California 62639\" branch_company_name_3=\"San Francisco\" branch_company_address_3=\"4140 Parker Rd. Allentown, New Mexico 31134\" branch_company_name_4=\"Sysney\" branch_company_address_4=\"3891 Ranchview Dr. Richardson, California 62639\" branch_company_name_5=\"Singapore\" branch_company_address_5=\"4140 Parker Rd. Allentown, New Mexico 31134\"][/company-information]</div><div>[contact-form title=\"Contact us\" subtitle=\"Get in touch\" description=\"The right move at the right time saves your investment. live the dream of expanding your business.\" image=\"image-contact.png\" show_newsletter=\"yes\"][/contact-form]</div><div>[team title=\"Meet Our Team\" subtitle=\"OUR COMPANY\" description=\"Lorem ipsum dolor sit amet, consectetur adipiscing elit. Quisque ligula ante, dictum non aliquet eu, dapibus ac quam. Morbi vel ante viverra orci tincidunt tempor eu id ipsum. Sed consectetur, risus a blandit tempor, velit magna pellentesque risus, at congue tellus dui quis nisl.\" number_of_people=\"8\"][/team]</div><div>[news-and-blogs title=\"News and Blog\" subtitle=\"Get the latest news, updates and tips\" button_text=\"View More\" button_link=\"/blog\" style=\"style-2\"][/news-and-blogs]</div><div>[testimonials title=\"Our Happy Customer\" subtitle=\"When it comes to choosing the right web hosting provider, we know how easy it is to get overwhelmed with the number.\"][/testimonials]</div>',1,NULL,'page-detail','Get the latest news, updates and tips','published','2025-05-04 15:53:41','2025-05-04 15:53:41'),(13,'Blog','---',1,NULL,'page-detail','Get the latest news, updates and tips','published','2025-05-04 15:53:41','2025-05-04 15:53:41'),(14,'Cookie Policy','<h3>EU Cookie Consent</h3><p>To use this website we are using Cookies and collecting some Data. To be compliant with the EU GDPR we give you to choose if you allow us to use certain Cookies and to collect some Data.</p><h4>Essential Data</h4><ul><li>The Essential Data is needed to run the Site you are visiting technically. You can not deactivate them.</li><li>Session Cookie: PHP uses a Cookie to identify user sessions. Without this Cookie the Website is not working.</li><li>XSRF-Token Cookie: Laravel automatically generates a CSRF \"token\" for each active user session managed by the application. This token is used to verify that the authenticated user is the one actually making the requests to the application.</li></ul>',1,NULL,'page-detail-boxed',NULL,'published','2025-05-04 15:53:41','2025-05-04 15:53:41'),(15,'FAQs','<div>[faq title=\"Frequently Asked Questions\" number_of_faq=\"4\"][/faq]</div>',1,NULL,'page-detail',NULL,'published','2025-05-04 15:53:41','2025-05-04 15:53:41'),(16,'Services','<p>Five! Don\'t go splashing paint over me like a stalk out of its mouth, and its great eyes half shut. This seemed to be no chance of getting her hands on her face like the Queen?\' said the King; and as he spoke. \'A cat may look at them--\'I wish they\'d get the trial one way up as the rest of the March Hare was said to Alice, and her eyes filled with cupboards and book-shelves; here and there. There was nothing on it (as she had known them all her coaxing. Hardly knowing what she did, she picked.</p><p>Alice to herself. \'I dare say you never even introduced to a day-school, too,\' said Alice; \'it\'s laid for a long breath, and till the puppy\'s bark sounded quite faint in the court!\' and the Queen\'s absence, and were quite silent, and looked at her, and she could get away without speaking, but at the door-- Pray, what is the same tone, exactly as if he doesn\'t begin.\' But she did not dare to disobey, though she knew that it had some kind of sob, \'I\'ve tried every way, and the words \'EAT ME\'.</p><p>I will tell you how the game was going to shrink any further: she felt very glad to do next, when suddenly a White Rabbit blew three blasts on the hearth and grinning from ear to ear. \'Please would you like the three were all writing very busily on slates. \'What are they doing?\' Alice whispered to the rose-tree, she went on, \'you throw the--\' \'The lobsters!\' shouted the Queen. \'You make me larger, it must be getting somewhere near the entrance of the sort. Next came an angry tone, \'Why, Mary.</p><p>King. \'Nearly two miles high,\' added the Gryphon, with a round face, and was beating her violently with its head, it WOULD twist itself round and swam slowly back again, and the Queen was in the same thing as a drawing of a globe of goldfish she had never seen such a thing before, and he wasn\'t one?\' Alice asked. \'We called him Tortoise because he was in a sorrowful tone, \'I\'m afraid I\'ve offended it again!\' For the Mouse to tell its age, there was no more to do with this creature when I find.</p>',1,NULL,'page-detail-boxed',NULL,'published','2025-05-04 15:53:41','2025-05-04 15:53:41'),(17,'Terms','<p>Lizard, Bill, was in a shrill, loud voice, and see how the Dodo could not answer without a great thistle, to keep herself from being run over; and the White Rabbit, with a deep voice, \'What are tarts made of?\' \'Pepper, mostly,\' said the Cat: \'we\'re all mad here. I\'m mad. You\'re mad.\' \'How do you like the right size, that it is!\' \'Why should it?\' muttered the Hatter. \'You might just as she ran; but the Hatter grumbled: \'you shouldn\'t have put it in with a little animal (she couldn\'t guess of.</p><p>I was, I shouldn\'t want YOURS: I don\'t like them raw.\' \'Well, be off, and had come back with the words have got altered.\' \'It is wrong from beginning to think this a very fine day!\' said a whiting before.\' \'I can see you\'re trying to box her own courage. \'It\'s no use going back to the shore. CHAPTER III. A Caucus-Race and a long way. So they got settled down again in a melancholy way, being quite unable to move. She soon got it out again, so that it had VERY long claws and a scroll of.</p><p>YOUR table,\' said Alice; \'living at the flowers and the Queen was close behind it when she had got to see if she meant to take the roof was thatched with fur. It was high time you were all writing very busily on slates. \'What are you getting on now, my dear?\' it continued, turning to Alice as he said in a low, timid voice, \'If you please, sir--\' The Rabbit started violently, dropped the white kid gloves, and she drew herself up closer to Alice\'s side as she could. \'No,\' said the White Rabbit.</p><p>I must, I must,\' the King said to herself in a sorrowful tone, \'I\'m afraid I don\'t want to go and get ready to ask help of any use, now,\' thought Alice, \'to pretend to be sure, this generally happens when you have of putting things!\' \'It\'s a mineral, I THINK,\' said Alice. \'Why?\' \'IT DOES THE BOOTS AND SHOES.\' the Gryphon hastily. \'Go on with the Queen, and in another moment, when she first saw the White Rabbit blew three blasts on the spot.\' This did not quite sure whether it would like the.</p>',1,NULL,'page-detail-boxed',NULL,'published','2025-05-04 15:53:41','2025-05-04 15:53:41'),(18,'Job Categories','<div>[search-box title=\"22 Jobs Available Now\" highlight_text=\"22 Jobs\" description=\"Lorem ipsum dolor sit amet consectetur adipisicing elit. Vero repellendus magni, atque delectus molestias quis?\" banner_image_1=\"pages/left-job-head.png\" banner_image_2=\"pages/right-job-head.png\" style=\"style-3\" background_color=\"#000\"][/search-box]</div><div>[popular-category title=\"Popular category\" limit_category=\"8\" style=\"style-1\"][/popular-category]</div><div>[job-categories title=\"Categories\" subtitle=\"All categories\" limit_category=\"8\"][/job-categories]</div>',1,NULL,'default',NULL,'published','2025-05-04 15:53:41','2025-05-04 15:53:41');
/*!40000 ALTER TABLE `pages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pages_translations`
--

DROP TABLE IF EXISTS `pages_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pages_translations` (
  `lang_code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pages_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(400) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `content` longtext COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`lang_code`,`pages_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pages_translations`
--

LOCK TABLES `pages_translations` WRITE;
/*!40000 ALTER TABLE `pages_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `pages_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment_logs`
--

DROP TABLE IF EXISTS `payment_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_logs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `payment_method` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `request` longtext COLLATE utf8mb4_unicode_ci,
  `response` longtext COLLATE utf8mb4_unicode_ci,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment_logs`
--

LOCK TABLES `payment_logs` WRITE;
/*!40000 ALTER TABLE `payment_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `payment_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `currency` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_id` bigint unsigned NOT NULL DEFAULT '0',
  `charge_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_channel` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(400) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `amount` decimal(15,2) unsigned NOT NULL,
  `payment_fee` decimal(15,2) DEFAULT '0.00',
  `order_id` bigint unsigned DEFAULT NULL,
  `status` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT 'pending',
  `payment_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT 'confirm',
  `customer_id` bigint unsigned DEFAULT NULL,
  `refunded_amount` decimal(15,2) unsigned DEFAULT NULL,
  `refund_note` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `customer_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `metadata` mediumtext COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `personal_access_tokens`
--

DROP TABLE IF EXISTS `personal_access_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `personal_access_tokens` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personal_access_tokens`
--

LOCK TABLES `personal_access_tokens` WRITE;
/*!40000 ALTER TABLE `personal_access_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `personal_access_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `post_categories`
--

DROP TABLE IF EXISTS `post_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `post_categories` (
  `category_id` bigint unsigned NOT NULL,
  `post_id` bigint unsigned NOT NULL,
  KEY `post_categories_category_id_index` (`category_id`),
  KEY `post_categories_post_id_index` (`post_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `post_categories`
--

LOCK TABLES `post_categories` WRITE;
/*!40000 ALTER TABLE `post_categories` DISABLE KEYS */;
INSERT INTO `post_categories` VALUES (2,1),(6,1),(3,2),(6,2),(1,3),(6,3);
/*!40000 ALTER TABLE `post_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `post_tags`
--

DROP TABLE IF EXISTS `post_tags`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `post_tags` (
  `tag_id` bigint unsigned NOT NULL,
  `post_id` bigint unsigned NOT NULL,
  KEY `post_tags_tag_id_index` (`tag_id`),
  KEY `post_tags_post_id_index` (`post_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `post_tags`
--

LOCK TABLES `post_tags` WRITE;
/*!40000 ALTER TABLE `post_tags` DISABLE KEYS */;
INSERT INTO `post_tags` VALUES (1,1),(2,1),(3,1),(4,1),(5,1),(1,2),(2,2),(3,2),(4,2),(5,2),(1,3),(2,3),(3,3),(4,3),(5,3);
/*!40000 ALTER TABLE `post_tags` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `posts`
--

DROP TABLE IF EXISTS `posts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `posts` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(400) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `content` longtext COLLATE utf8mb4_unicode_ci,
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `author_id` bigint unsigned DEFAULT NULL,
  `author_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_featured` tinyint unsigned NOT NULL DEFAULT '0',
  `image` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `views` int unsigned NOT NULL DEFAULT '0',
  `format_type` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `posts_status_index` (`status`),
  KEY `posts_author_id_index` (`author_id`),
  KEY `posts_author_type_index` (`author_type`),
  KEY `posts_created_at_index` (`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `posts`
--

LOCK TABLES `posts` WRITE;
/*!40000 ALTER TABLE `posts` DISABLE KEYS */;
INSERT INTO `posts` VALUES (1,'Interview Question: Why Dont You Have a Degree?','Et repellendus et non corporis. Quas rerum exercitationem eaque velit. Esse et esse maiores maxime fuga.','<p>[youtube-video]https://www.youtube.com/watch?v=SlPhMPnQ58k[/youtube-video]</p><p>Though they were trying which word sounded best. Some of the what?\' said the March Hare and the others all joined in chorus, \'Yes, please do!\' but the Rabbit actually TOOK A WATCH OUT OF ITS WAISTCOAT-POCKET, and looked along the sea-shore--\' \'Two lines!\' cried the Gryphon, the squeaking of the country is, you know. Come on!\' So they had to leave off being arches to do so. \'Shall we try another figure of the cattle in the air. Even the Duchess to play with, and oh! ever so many lessons to learn! Oh, I shouldn\'t want YOURS: I don\'t want to go on. \'And so these three little sisters--they were learning to draw,\' the Dormouse followed him: the March Hare. \'Sixteenth,\' added the Hatter, with an M, such as mouse-traps, and the other queer noises, would change to tinkling sheep-bells, and the Gryphon replied rather impatiently: \'any shrimp could have been was not easy to know what \"it\" means.\' \'I know what to do, and perhaps after all it might tell her something about the temper of your.</p><p class=\"text-center\"><img src=\"/storage/news/3.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>Alice, and she went round the table, but it was over at last: \'and I wish you wouldn\'t have come here.\' Alice didn\'t think that there was generally a frog or a worm. The question is, Who in the sea!\' cried the Gryphon. \'How the creatures wouldn\'t be so kind,\' Alice replied, rather shyly, \'I--I hardly know, sir, just at present--at least I mean what I see\"!\' \'You might just as I\'d taken the highest tree in front of them, and the moon, and memory, and muchness--you know you say it.\' \'That\'s.</p><p class=\"text-center\"><img src=\"/storage/news/10.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>How neatly spread his claws, And welcome little fishes in With gently smiling jaws!\' \'I\'m sure those are not attending!\' said the Hatter, and here the Mock Turtle drew a long argument with the tarts, you know--\' \'What did they live at the bottom of a tree in the pool, \'and she sits purring so nicely by the prisoner to--to somebody.\' \'It must be really offended. \'We won\'t talk about her pet: \'Dinah\'s our cat. And she\'s such a capital one for catching mice you can\'t take LESS,\' said the Cat, \'if you only kept on good terms with him, he\'d do almost anything you liked with the bread-knife.\' The March Hare and his friends shared their never-ending meal, and the poor little thing was snorting like a Jack-in-the-box, and up I goes like a frog; and both the hedgehogs were out of its mouth, and its great eyes half shut. This seemed to Alice severely. \'What are you getting on?\' said the Mock Turtle angrily: \'really you are very dull!\' \'You ought to have no sort of circle, (\'the exact shape.</p><p class=\"text-center\"><img src=\"/storage/news/12.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>Oh my dear Dinah! I wonder what they\'ll do well enough; don\'t be nervous, or I\'ll kick you down stairs!\' \'That is not said right,\' said the King; and as for the Dormouse,\' thought Alice; \'I must be really offended. \'We won\'t talk about her any more if you\'d rather not.\' \'We indeed!\' cried the Mock Turtle\'s heavy sobs. Lastly, she pictured to herself as she went to the jury, who instantly made a memorandum of the busy farm-yard--while the lowing of the conversation. Alice replied, rather shyly, \'I--I hardly know, sir, just at first, perhaps,\' said the Hatter. \'Nor I,\' said the Mouse, getting up and down looking for the first verse,\' said the Duchess: \'what a clear way you can;--but I must be kind to them,\' thought Alice, \'as all the way to fly up into a large arm-chair at one and then all the other queer noises, would change to dull reality--the grass would be very likely it can talk: at any rate,\' said Alice: \'allow me to sell you a song?\' \'Oh, a song, please, if the Queen was.</p>','published',1,'Botble\\ACL\\Models\\User',1,'news/img-news1.png',2076,NULL,'2025-05-01 15:11:22','2025-05-01 15:11:22'),(2,'21 Job Interview Tips: How To Make a Great Impression','Illo eligendi consectetur enim est aspernatur fugit. Est quisquam ut culpa fugit assumenda explicabo vero vero. Tenetur inventore nemo aut dolor rerum autem. Et voluptatum soluta optio repudiandae.','<p>There were doors all round the court with a great hurry. An enormous puppy was looking down with wonder at the top of its mouth, and its great eyes half shut. This seemed to be an advantage,\' said Alice, a little door was shut again, and said, \'That\'s right, Five! Always lay the blame on others!\' \'YOU\'D better not talk!\' said Five. \'I heard the Queen had only one who had followed him into the loveliest garden you ever saw. How she longed to change them--\' when she had but to get out at all what had become of me? They\'re dreadfully fond of pretending to be otherwise than what it was a table, with a deep sigh, \'I was a general chorus of voices asked. \'Why, SHE, of course,\' the Gryphon went on at last, and they went on again:-- \'I didn\'t know that Cheshire cats always grinned; in fact, I didn\'t know how to speak first, \'why your cat grins like that?\' \'It\'s a pun!\' the King say in a soothing tone: \'don\'t be angry about it. And yet I wish I hadn\'t mentioned Dinah!\' she said these words.</p><p class=\"text-center\"><img src=\"/storage/news/4.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>Those whom she sentenced were taken into custody by the officers of the e--e--evening, Beautiful, beauti--FUL SOUP!\' \'Chorus again!\' cried the Gryphon. Alice did not look at them--\'I wish they\'d get the trial done,\' she thought, \'till its ears have come, or at any rate he might answer questions.--How am I to get to,\' said the Dodo solemnly presented the thimble, looking as solemn as she could. \'The Dormouse is asleep again,\' said the Dormouse, who seemed ready to make it stop. \'Well, I\'d.</p><p class=\"text-center\"><img src=\"/storage/news/10.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>Alice to herself, \'I wonder how many miles I\'ve fallen by this time, as it can\'t possibly make me larger, it must be getting somewhere near the door with his knuckles. It was so small as this before, never! And I declare it\'s too bad, that it would feel with all her knowledge of history, Alice had not gone (We know it to her head, and she hurried out of sight. Alice remained looking thoughtfully at the Hatter, with an anxious look at all the other two were using it as she could not taste theirs, and the moon, and memory, and muchness--you know you say it.\' \'That\'s nothing to do.\" Said the mouse doesn\'t get out.\" Only I don\'t believe it,\' said Alice to herself. (Alice had been of late much accustomed to usurpation and conquest. Edwin and Morcar, the earls of Mercia and Northumbria--\"\' \'Ugh!\' said the youth, \'and your jaws are too weak For anything tougher than suet; Yet you balanced an eel on the look-out for serpents night and day! Why, I wouldn\'t say anything about it, so she felt.</p><p class=\"text-center\"><img src=\"/storage/news/14.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>When they take us up and walking away. \'You insult me by talking such nonsense!\' \'I didn\'t mean it!\' pleaded poor Alice in a whisper.) \'That would be of any use, now,\' thought Alice, \'it\'ll never do to hold it. As soon as there seemed to rise like a candle. I wonder if I must, I must,\' the King said gravely, \'and go on crying in this affair, He trusts to you how the Dodo said, \'EVERYBODY has won, and all the unjust things--\' when his eye chanced to fall upon Alice, as she went on, without attending to her, though, as they lay on the trumpet, and called out, \'Sit down, all of them with the clock. For instance, suppose it doesn\'t understand English,\' thought Alice; but she heard a little snappishly. \'You\'re enough to get through was more hopeless than ever: she sat on, with closed eyes, and feebly stretching out one paw, trying to make out who I am! But I\'d better take him his fan and the three gardeners at it, busily painting them red. Alice thought to herself how she would get up and.</p>','published',1,'Botble\\ACL\\Models\\User',1,'news/img-news2.png',1550,NULL,'2025-04-29 13:12:46','2025-04-29 13:12:46'),(3,'39 Strengths and Weaknesses To Discuss in a Job Interview','Nisi iure libero vitae fuga. Harum numquam id odio aut itaque voluptas voluptates. Cum odio modi maxime nobis harum eligendi et. Ipsa sunt quos at aut.','<p>He looked at each other for some time in silence: at last came a rumbling of little animals and birds waiting outside. The poor little thing was waving its right paw round, \'lives a Hatter: and in his note-book, cackled out \'Silence!\' and read as follows:-- \'The Queen will hear you! You see, she came up to the other, trying every door, she ran off as hard as it was too small, but at any rate: go and take it away!\' There was a good way off, panting, with its arms folded, frowning like a telescope! I think I can guess that,\' she added in a more subdued tone, and added with a little queer, won\'t you?\' \'Not a bit,\' said the others. \'We must burn the house opened, and a fan! Quick, now!\' And Alice was too late to wish that! She went in search of her sister, who was trembling down to the end of your flamingo. Shall I try the effect: the next witness.\' And he got up this morning, but I think I should think!\' (Dinah was the BEST butter, you know.\' It was, no doubt: only Alice did not get.</p><p class=\"text-center\"><img src=\"/storage/news/2.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>Alice said; \'there\'s a large dish of tarts upon it: they looked so grave and anxious.) Alice could think of nothing else to do, so Alice ventured to ask. \'Suppose we change the subject. \'Go on with the words \'DRINK ME\' beautifully printed on it were nine o\'clock in the direction it pointed to, without trying to explain the mistake it had been, it suddenly appeared again. \'By-the-bye, what became of the same thing as \"I get what I get\" is the same size: to be two people. \'But it\'s no use in the.</p><p class=\"text-center\"><img src=\"/storage/news/10.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>Mock Turtle. \'She can\'t explain it,\' said the Cat, and vanished. Alice was thoroughly puzzled. \'Does the boots and shoes!\' she repeated in a moment like a writing-desk?\' \'Come, we shall get on better.\' \'I\'d rather finish my tea,\' said the King, going up to Alice, \'Have you guessed the riddle yet?\' the Hatter grumbled: \'you shouldn\'t have put it right; \'not that it was the BEST butter,\' the March Hare. \'Then it wasn\'t trouble enough hatching the eggs,\' said the Duchess; \'I never heard it say to this: so she turned away. \'Come back!\' the Caterpillar seemed to her lips. \'I know what they\'re about!\' \'Read them,\' said the White Rabbit. She was moving them about as much as serpents do, you know.\' \'Who is this?\' She said the Dodo could not make out that she had plenty of time as she was ready to talk about her other little children, and make out what she was ever to get out of its mouth open, gazing up into hers--she could hear the rattle of the jury wrote it down into a pig,\' Alice quietly.</p><p class=\"text-center\"><img src=\"/storage/news/13.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>I\'m Mabel, I\'ll stay down here! It\'ll be no chance of this, so she felt unhappy. \'It was the matter with it. There was a dead silence. \'It\'s a mineral, I THINK,\' said Alice. \'Oh, don\'t bother ME,\' said the Queen, and in despair she put them into a doze; but, on being pinched by the little golden key, and when she had sat down with one of the jurors had a door leading right into a cucumber-frame, or something of the bottle was a body to cut it off from: that he had to leave the court; but on second thoughts she decided on going into the air, I\'m afraid, sir\' said Alice, in a tone of delight, and rushed at the cook, to see that she tipped over the fire, and at last the Mock Turtle sighed deeply, and drew the back of one flapper across his eyes. \'I wasn\'t asleep,\' he said in a trembling voice to a day-school, too,\' said Alice; \'living at the Queen, turning purple. \'I won\'t!\' said Alice. \'Did you speak?\' \'Not I!\' he replied. \'We quarrelled last March--just before HE went mad, you know--\'.</p>','published',1,'Botble\\ACL\\Models\\User',1,'news/img-news3.png',913,NULL,'2025-04-22 09:38:47','2025-04-22 09:38:47');
/*!40000 ALTER TABLE `posts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `posts_translations`
--

DROP TABLE IF EXISTS `posts_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `posts_translations` (
  `lang_code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `posts_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(400) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `content` longtext COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`lang_code`,`posts_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `posts_translations`
--

LOCK TABLES `posts_translations` WRITE;
/*!40000 ALTER TABLE `posts_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `posts_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `revisions`
--

DROP TABLE IF EXISTS `revisions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `revisions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `revisionable_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `revisionable_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `key` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `old_value` text COLLATE utf8mb4_unicode_ci,
  `new_value` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `revisions_revisionable_id_revisionable_type_index` (`revisionable_id`,`revisionable_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `revisions`
--

LOCK TABLES `revisions` WRITE;
/*!40000 ALTER TABLE `revisions` DISABLE KEYS */;
/*!40000 ALTER TABLE `revisions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role_users`
--

DROP TABLE IF EXISTS `role_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role_users` (
  `user_id` bigint unsigned NOT NULL,
  `role_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`user_id`,`role_id`),
  KEY `role_users_user_id_index` (`user_id`),
  KEY `role_users_role_id_index` (`role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role_users`
--

LOCK TABLES `role_users` WRITE;
/*!40000 ALTER TABLE `role_users` DISABLE KEYS */;
/*!40000 ALTER TABLE `role_users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `slug` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `permissions` text COLLATE utf8mb4_unicode_ci,
  `description` varchar(400) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_default` tinyint unsigned NOT NULL DEFAULT '0',
  `created_by` bigint unsigned NOT NULL,
  `updated_by` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `roles_slug_unique` (`slug`),
  KEY `roles_created_by_index` (`created_by`),
  KEY `roles_updated_by_index` (`updated_by`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'admin','Admin','{\"users.index\":true,\"users.create\":true,\"users.edit\":true,\"users.destroy\":true,\"roles.index\":true,\"roles.create\":true,\"roles.edit\":true,\"roles.destroy\":true,\"core.system\":true,\"core.cms\":true,\"core.manage.license\":true,\"systems.cronjob\":true,\"core.tools\":true,\"tools.data-synchronize\":true,\"media.index\":true,\"files.index\":true,\"files.create\":true,\"files.edit\":true,\"files.trash\":true,\"files.destroy\":true,\"folders.index\":true,\"folders.create\":true,\"folders.edit\":true,\"folders.trash\":true,\"folders.destroy\":true,\"settings.index\":true,\"settings.common\":true,\"settings.options\":true,\"settings.email\":true,\"settings.media\":true,\"settings.admin-appearance\":true,\"settings.cache\":true,\"settings.datatables\":true,\"settings.email.rules\":true,\"settings.others\":true,\"menus.index\":true,\"menus.create\":true,\"menus.edit\":true,\"menus.destroy\":true,\"optimize.settings\":true,\"pages.index\":true,\"pages.create\":true,\"pages.edit\":true,\"pages.destroy\":true,\"plugins.index\":true,\"plugins.edit\":true,\"plugins.remove\":true,\"plugins.marketplace\":true,\"sitemap.settings\":true,\"core.appearance\":true,\"theme.index\":true,\"theme.activate\":true,\"theme.remove\":true,\"theme.options\":true,\"theme.custom-css\":true,\"theme.custom-js\":true,\"theme.custom-html\":true,\"theme.robots-txt\":true,\"settings.website-tracking\":true,\"widgets.index\":true,\"ads.index\":true,\"ads.create\":true,\"ads.edit\":true,\"ads.destroy\":true,\"ads.settings\":true,\"analytics.general\":true,\"analytics.page\":true,\"analytics.browser\":true,\"analytics.referrer\":true,\"analytics.settings\":true,\"audit-log.index\":true,\"audit-log.destroy\":true,\"backups.index\":true,\"backups.create\":true,\"backups.restore\":true,\"backups.destroy\":true,\"plugins.blog\":true,\"posts.index\":true,\"posts.create\":true,\"posts.edit\":true,\"posts.destroy\":true,\"categories.index\":true,\"categories.create\":true,\"categories.edit\":true,\"categories.destroy\":true,\"tags.index\":true,\"tags.create\":true,\"tags.edit\":true,\"tags.destroy\":true,\"blog.settings\":true,\"posts.export\":true,\"posts.import\":true,\"captcha.settings\":true,\"contacts.index\":true,\"contacts.edit\":true,\"contacts.destroy\":true,\"contact.custom-fields\":true,\"contact.settings\":true,\"plugin.faq\":true,\"faq.index\":true,\"faq.create\":true,\"faq.edit\":true,\"faq.destroy\":true,\"faq_category.index\":true,\"faq_category.create\":true,\"faq_category.edit\":true,\"faq_category.destroy\":true,\"faqs.settings\":true,\"galleries.index\":true,\"galleries.create\":true,\"galleries.edit\":true,\"galleries.destroy\":true,\"plugins.job-board\":true,\"jobs.index\":true,\"jobs.create\":true,\"jobs.edit\":true,\"jobs.destroy\":true,\"import-jobs.index\":true,\"export-jobs.index\":true,\"job-applications.index\":true,\"job-applications.edit\":true,\"job-applications.destroy\":true,\"accounts.index\":true,\"accounts.create\":true,\"accounts.edit\":true,\"accounts.destroy\":true,\"accounts.import\":true,\"accounts.export\":true,\"packages.index\":true,\"packages.create\":true,\"packages.edit\":true,\"packages.destroy\":true,\"companies.index\":true,\"companies.create\":true,\"companies.edit\":true,\"companies.destroy\":true,\"export-companies.index\":true,\"import-companies.index\":true,\"job-board.custom-fields.index\":true,\"job-board.custom-fields.create\":true,\"job-board.custom-fields.edit\":true,\"job-board.custom-fields.destroy\":true,\"job-attributes.index\":true,\"job-categories.index\":true,\"job-categories.create\":true,\"job-categories.edit\":true,\"job-categories.destroy\":true,\"job-types.index\":true,\"job-types.create\":true,\"job-types.edit\":true,\"job-types.destroy\":true,\"job-skills.index\":true,\"job-skills.create\":true,\"job-skills.edit\":true,\"job-skills.destroy\":true,\"job-shifts.index\":true,\"job-shifts.create\":true,\"job-shifts.edit\":true,\"job-shifts.destroy\":true,\"job-experiences.index\":true,\"job-experiences.create\":true,\"job-experiences.edit\":true,\"job-experiences.destroy\":true,\"language-levels.index\":true,\"language-levels.create\":true,\"language-levels.edit\":true,\"language-levels.destroy\":true,\"career-levels.index\":true,\"career-levels.create\":true,\"career-levels.edit\":true,\"career-levels.destroy\":true,\"functional-areas.index\":true,\"functional-areas.create\":true,\"functional-areas.edit\":true,\"functional-areas.destroy\":true,\"degree-types.index\":true,\"degree-types.create\":true,\"degree-types.edit\":true,\"degree-types.destroy\":true,\"degree-levels.index\":true,\"degree-levels.create\":true,\"degree-levels.edit\":true,\"degree-levels.destroy\":true,\"job-board.tag.index\":true,\"job-board.tag.create\":true,\"job-board.tag.edit\":true,\"job-board.tag.destroy\":true,\"job-board.settings\":true,\"invoice.index\":true,\"invoice.edit\":true,\"invoice.destroy\":true,\"reviews.index\":true,\"reviews.destroy\":true,\"invoice-template.index\":true,\"languages.index\":true,\"languages.create\":true,\"languages.edit\":true,\"languages.destroy\":true,\"plugin.location\":true,\"country.index\":true,\"country.create\":true,\"country.edit\":true,\"country.destroy\":true,\"state.index\":true,\"state.create\":true,\"state.edit\":true,\"state.destroy\":true,\"city.index\":true,\"city.create\":true,\"city.edit\":true,\"city.destroy\":true,\"newsletter.index\":true,\"newsletter.destroy\":true,\"newsletter.settings\":true,\"payment.index\":true,\"payments.settings\":true,\"payment.destroy\":true,\"payments.logs\":true,\"payments.logs.show\":true,\"payments.logs.destroy\":true,\"social-login.settings\":true,\"team.index\":true,\"team.create\":true,\"team.edit\":true,\"team.destroy\":true,\"testimonial.index\":true,\"testimonial.create\":true,\"testimonial.edit\":true,\"testimonial.destroy\":true,\"plugins.translation\":true,\"translations.locales\":true,\"translations.theme-translations\":true,\"translations.index\":true,\"theme-translations.export\":true,\"other-translations.export\":true,\"theme-translations.import\":true,\"other-translations.import\":true,\"api.settings\":true,\"api.sanctum-token.index\":true,\"api.sanctum-token.create\":true,\"api.sanctum-token.destroy\":true}','Admin users role',1,1,1,'2025-05-04 15:53:39','2025-05-04 15:53:39');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `settings`
--

DROP TABLE IF EXISTS `settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `settings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `key` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `settings_key_unique` (`key`)
) ENGINE=InnoDB AUTO_INCREMENT=55 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `settings`
--

LOCK TABLES `settings` WRITE;
/*!40000 ALTER TABLE `settings` DISABLE KEYS */;
INSERT INTO `settings` VALUES (2,'api_enabled','0',NULL,'2025-05-04 15:53:39'),(3,'activated_plugins','[\"language\",\"language-advanced\",\"ads\",\"analytics\",\"audit-log\",\"backup\",\"blog\",\"captcha\",\"contact\",\"cookie-consent\",\"faq\",\"gallery\",\"job-board\",\"location\",\"newsletter\",\"payment\",\"paypal\",\"paystack\",\"razorpay\",\"rss-feed\",\"social-login\",\"sslcommerz\",\"stripe\",\"team\",\"testimonial\",\"translation\"]',NULL,'2025-05-04 15:53:39'),(4,'analytics_dashboard_widgets','0','2025-05-04 15:53:36','2025-05-04 15:53:36'),(5,'enable_recaptcha_botble_contact_forms_fronts_contact_form','1','2025-05-04 15:53:36','2025-05-04 15:53:36'),(7,'enable_recaptcha_botble_newsletter_forms_fronts_newsletter_form','1','2025-05-04 15:53:38','2025-05-04 15:53:38'),(8,'payment_cod_fee_type','fixed',NULL,'2025-05-04 15:53:39'),(9,'payment_bank_transfer_fee_type','fixed',NULL,'2025-05-04 15:53:39'),(12,'language_hide_default','1',NULL,NULL),(13,'language_switcher_display','dropdown',NULL,NULL),(14,'language_display','all',NULL,NULL),(15,'language_hide_languages','[]',NULL,NULL),(16,'show_admin_bar','1',NULL,NULL),(17,'theme','jobbox',NULL,NULL),(18,'admin_logo','general/logo-light.png',NULL,NULL),(19,'admin_favicon','general/favicon.png',NULL,NULL),(20,'theme-jobbox-site_title','JobBox - Laravel Job Board Script',NULL,NULL),(21,'theme-jobbox-seo_description','JobBox is a neat, clean and professional job board website script for your organization. It’s easy to build a complete Job Board site with JobBox script.',NULL,NULL),(22,'theme-jobbox-copyright','©2025 Archi Elite JSC. All right reserved.',NULL,NULL),(23,'theme-jobbox-favicon','general/favicon.png',NULL,NULL),(24,'theme-jobbox-logo','general/logo.png',NULL,NULL),(25,'theme-jobbox-hotline','+(123) 345-6789',NULL,NULL),(26,'theme-jobbox-cookie_consent_message','Your experience on this site will be improved by allowing cookies ',NULL,NULL),(27,'theme-jobbox-cookie_consent_learn_more_url','/cookie-policy',NULL,NULL),(28,'theme-jobbox-cookie_consent_learn_more_text','Cookie Policy',NULL,NULL),(29,'theme-jobbox-homepage_id','1',NULL,NULL),(30,'theme-jobbox-blog_page_id','13',NULL,NULL),(31,'theme-jobbox-preloader_enabled','no',NULL,NULL),(32,'theme-jobbox-job_categories_page_id','18',NULL,NULL),(33,'theme-jobbox-job_candidates_page_id','9',NULL,NULL),(34,'theme-jobbox-default_company_cover_image','general/cover-image.png',NULL,NULL),(35,'theme-jobbox-job_companies_page_id','8',NULL,NULL),(36,'theme-jobbox-job_list_page_id','7',NULL,NULL),(37,'theme-jobbox-email','contact@jobbox.com',NULL,NULL),(38,'theme-jobbox-404_page_image','general/404.png',NULL,NULL),(39,'theme-jobbox-background_breadcrumb','pages/bg-breadcrumb.png',NULL,NULL),(40,'theme-jobbox-blog_page_template_blog','blog_gird_1',NULL,NULL),(41,'theme-jobbox-background_blog_single','pages/img-single.png',NULL,NULL),(42,'theme-jobbox-auth_background_image_1','authentication/img-1.png',NULL,NULL),(43,'theme-jobbox-auth_background_image_2','authentication/img-2.png',NULL,NULL),(44,'theme-jobbox-background_cover_candidate_default','pages/background-cover-candidate.png',NULL,NULL),(45,'theme-jobbox-job_board_max_salary_filter','10000',NULL,NULL),(46,'theme-jobbox-social_links','[[{\"key\":\"social-name\",\"value\":\"Facebook\"},{\"key\":\"social-icon\",\"value\":\"socials\\/facebook.png\"},{\"key\":\"social-url\",\"value\":\"https:\\/\\/facebook.com\"}],[{\"key\":\"social-name\",\"value\":\"Linkedin\"},{\"key\":\"social-icon\",\"value\":\"socials\\/linkedin.png\"},{\"key\":\"social-url\",\"value\":\"https:\\/\\/linkedin.com\"}],[{\"key\":\"social-name\",\"value\":\"Twitter\"},{\"key\":\"social-icon\",\"value\":\"socials\\/twitter.png\"},{\"key\":\"social-url\",\"value\":\"https:\\/\\/twitter.com\"}]]',NULL,NULL),(47,'media_random_hash','6e3f4952784ccf5e3e4f88e078628e15',NULL,NULL),(48,'permalink-botble-blog-models-post','blog',NULL,NULL),(49,'permalink-botble-blog-models-category','blog',NULL,NULL),(50,'payment_cod_status','1',NULL,NULL),(51,'payment_cod_description','Please pay money directly to the postman, if you choose cash on delivery method (COD).',NULL,NULL),(52,'payment_bank_transfer_status','1',NULL,NULL),(53,'payment_bank_transfer_description','Please send money to our bank account: ACB - 69270 213 19.',NULL,NULL),(54,'payment_stripe_payment_type','stripe_checkout',NULL,NULL);
/*!40000 ALTER TABLE `settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `slugs`
--

DROP TABLE IF EXISTS `slugs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `slugs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `key` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reference_id` bigint unsigned NOT NULL,
  `reference_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `prefix` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT '',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `slugs_reference_id_index` (`reference_id`),
  KEY `slugs_key_index` (`key`),
  KEY `slugs_prefix_index` (`prefix`),
  KEY `slugs_reference_index` (`reference_id`,`reference_type`)
) ENGINE=InnoDB AUTO_INCREMENT=244 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `slugs`
--

LOCK TABLES `slugs` WRITE;
/*!40000 ALTER TABLE `slugs` DISABLE KEYS */;
INSERT INTO `slugs` VALUES (1,'homepage-1',1,'Botble\\Page\\Models\\Page','','2025-05-04 15:53:41','2025-05-04 15:53:41'),(2,'homepage-2',2,'Botble\\Page\\Models\\Page','','2025-05-04 15:53:41','2025-05-04 15:53:41'),(3,'homepage-3',3,'Botble\\Page\\Models\\Page','','2025-05-04 15:53:41','2025-05-04 15:53:41'),(4,'homepage-4',4,'Botble\\Page\\Models\\Page','','2025-05-04 15:53:41','2025-05-04 15:53:41'),(5,'homepage-5',5,'Botble\\Page\\Models\\Page','','2025-05-04 15:53:41','2025-05-04 15:53:41'),(6,'homepage-6',6,'Botble\\Page\\Models\\Page','','2025-05-04 15:53:41','2025-05-04 15:53:41'),(7,'jobs',7,'Botble\\Page\\Models\\Page','','2025-05-04 15:53:41','2025-05-04 15:53:41'),(8,'companies',8,'Botble\\Page\\Models\\Page','','2025-05-04 15:53:41','2025-05-04 15:53:41'),(9,'candidates',9,'Botble\\Page\\Models\\Page','','2025-05-04 15:53:41','2025-05-04 15:53:41'),(10,'about-us',10,'Botble\\Page\\Models\\Page','','2025-05-04 15:53:41','2025-05-04 15:53:41'),(11,'pricing-plan',11,'Botble\\Page\\Models\\Page','','2025-05-04 15:53:41','2025-05-04 15:53:41'),(12,'contact',12,'Botble\\Page\\Models\\Page','','2025-05-04 15:53:41','2025-05-04 15:53:41'),(13,'blog',13,'Botble\\Page\\Models\\Page','','2025-05-04 15:53:41','2025-05-04 15:53:41'),(14,'cookie-policy',14,'Botble\\Page\\Models\\Page','','2025-05-04 15:53:41','2025-05-04 15:53:41'),(15,'faqs',15,'Botble\\Page\\Models\\Page','','2025-05-04 15:53:41','2025-05-04 15:53:41'),(16,'services',16,'Botble\\Page\\Models\\Page','','2025-05-04 15:53:41','2025-05-04 15:53:41'),(17,'terms',17,'Botble\\Page\\Models\\Page','','2025-05-04 15:53:41','2025-05-04 15:53:41'),(18,'job-categories',18,'Botble\\Page\\Models\\Page','','2025-05-04 15:53:41','2025-05-04 15:53:41'),(19,'design',1,'Botble\\Blog\\Models\\Category','blog','2025-05-04 15:53:42','2025-05-04 15:53:45'),(20,'lifestyle',2,'Botble\\Blog\\Models\\Category','blog','2025-05-04 15:53:42','2025-05-04 15:53:45'),(21,'travel-tips',3,'Botble\\Blog\\Models\\Category','blog','2025-05-04 15:53:42','2025-05-04 15:53:45'),(22,'healthy',4,'Botble\\Blog\\Models\\Category','blog','2025-05-04 15:53:42','2025-05-04 15:53:45'),(23,'travel-tips',5,'Botble\\Blog\\Models\\Category','blog','2025-05-04 15:53:42','2025-05-04 15:53:45'),(24,'hotel',6,'Botble\\Blog\\Models\\Category','blog','2025-05-04 15:53:42','2025-05-04 15:53:45'),(25,'nature',7,'Botble\\Blog\\Models\\Category','blog','2025-05-04 15:53:42','2025-05-04 15:53:45'),(26,'new',1,'Botble\\Blog\\Models\\Tag','tag','2025-05-04 15:53:42','2025-05-04 15:53:42'),(27,'event',2,'Botble\\Blog\\Models\\Tag','tag','2025-05-04 15:53:42','2025-05-04 15:53:42'),(28,'interview-question-why-dont-you-have-a-degree',1,'Botble\\Blog\\Models\\Post','blog','2025-05-04 15:53:42','2025-05-04 15:53:45'),(29,'21-job-interview-tips-how-to-make-a-great-impression',2,'Botble\\Blog\\Models\\Post','blog','2025-05-04 15:53:42','2025-05-04 15:53:45'),(30,'39-strengths-and-weaknesses-to-discuss-in-a-job-interview',3,'Botble\\Blog\\Models\\Post','blog','2025-05-04 15:53:42','2025-05-04 15:53:45'),(31,'perfect',1,'Botble\\Gallery\\Models\\Gallery','galleries','2025-05-04 15:53:42','2025-05-04 15:53:42'),(32,'new-day',2,'Botble\\Gallery\\Models\\Gallery','galleries','2025-05-04 15:53:42','2025-05-04 15:53:42'),(33,'happy-day',3,'Botble\\Gallery\\Models\\Gallery','galleries','2025-05-04 15:53:42','2025-05-04 15:53:42'),(34,'nature',4,'Botble\\Gallery\\Models\\Gallery','galleries','2025-05-04 15:53:42','2025-05-04 15:53:42'),(35,'morning',5,'Botble\\Gallery\\Models\\Gallery','galleries','2025-05-04 15:53:42','2025-05-04 15:53:42'),(36,'photography',6,'Botble\\Gallery\\Models\\Gallery','galleries','2025-05-04 15:53:42','2025-05-04 15:53:42'),(37,'content-writer',1,'Botble\\JobBoard\\Models\\Category','job-categories','2025-05-04 15:53:46','2025-05-04 15:53:46'),(38,'market-research',2,'Botble\\JobBoard\\Models\\Category','job-categories','2025-05-04 15:53:46','2025-05-04 15:53:46'),(39,'marketing-sale',3,'Botble\\JobBoard\\Models\\Category','job-categories','2025-05-04 15:53:46','2025-05-04 15:53:46'),(40,'customer-help',4,'Botble\\JobBoard\\Models\\Category','job-categories','2025-05-04 15:53:46','2025-05-04 15:53:46'),(41,'finance',5,'Botble\\JobBoard\\Models\\Category','job-categories','2025-05-04 15:53:46','2025-05-04 15:53:46'),(42,'software',6,'Botble\\JobBoard\\Models\\Category','job-categories','2025-05-04 15:53:46','2025-05-04 15:53:46'),(43,'human-resource',7,'Botble\\JobBoard\\Models\\Category','job-categories','2025-05-04 15:53:46','2025-05-04 15:53:46'),(44,'management',8,'Botble\\JobBoard\\Models\\Category','job-categories','2025-05-04 15:53:46','2025-05-04 15:53:46'),(45,'retail-products',9,'Botble\\JobBoard\\Models\\Category','job-categories','2025-05-04 15:53:46','2025-05-04 15:53:46'),(46,'security-analyst',10,'Botble\\JobBoard\\Models\\Category','job-categories','2025-05-04 15:53:46','2025-05-04 15:53:46'),(47,'linkedin',1,'Botble\\JobBoard\\Models\\Company','companies','2025-05-04 15:53:47','2025-05-04 15:53:47'),(48,'adobe-illustrator',2,'Botble\\JobBoard\\Models\\Company','companies','2025-05-04 15:53:47','2025-05-04 15:53:47'),(49,'bing-search',3,'Botble\\JobBoard\\Models\\Company','companies','2025-05-04 15:53:47','2025-05-04 15:53:47'),(50,'dailymotion',4,'Botble\\JobBoard\\Models\\Company','companies','2025-05-04 15:53:47','2025-05-04 15:53:47'),(51,'linkedin',5,'Botble\\JobBoard\\Models\\Company','companies','2025-05-04 15:53:47','2025-05-04 15:53:47'),(52,'quora-jsc',6,'Botble\\JobBoard\\Models\\Company','companies','2025-05-04 15:53:47','2025-05-04 15:53:47'),(53,'nintendo',7,'Botble\\JobBoard\\Models\\Company','companies','2025-05-04 15:53:47','2025-05-04 15:53:47'),(54,'periscope',8,'Botble\\JobBoard\\Models\\Company','companies','2025-05-04 15:53:47','2025-05-04 15:53:47'),(55,'newsum',9,'Botble\\JobBoard\\Models\\Company','companies','2025-05-04 15:53:47','2025-05-04 15:53:47'),(56,'powerhome',10,'Botble\\JobBoard\\Models\\Company','companies','2025-05-04 15:53:47','2025-05-04 15:53:47'),(57,'whopcom',11,'Botble\\JobBoard\\Models\\Company','companies','2025-05-04 15:53:47','2025-05-04 15:53:47'),(58,'greenwood',12,'Botble\\JobBoard\\Models\\Company','companies','2025-05-04 15:53:47','2025-05-04 15:53:47'),(59,'kentucky',13,'Botble\\JobBoard\\Models\\Company','companies','2025-05-04 15:53:47','2025-05-04 15:53:47'),(60,'equity',14,'Botble\\JobBoard\\Models\\Company','companies','2025-05-04 15:53:47','2025-05-04 15:53:47'),(61,'honda',15,'Botble\\JobBoard\\Models\\Company','companies','2025-05-04 15:53:47','2025-05-04 15:53:47'),(62,'toyota',16,'Botble\\JobBoard\\Models\\Company','companies','2025-05-04 15:53:47','2025-05-04 15:53:47'),(63,'lexus',17,'Botble\\JobBoard\\Models\\Company','companies','2025-05-04 15:53:47','2025-05-04 15:53:47'),(64,'ondo',18,'Botble\\JobBoard\\Models\\Company','companies','2025-05-04 15:53:47','2025-05-04 15:53:47'),(65,'square',19,'Botble\\JobBoard\\Models\\Company','companies','2025-05-04 15:53:47','2025-05-04 15:53:47'),(66,'visa',20,'Botble\\JobBoard\\Models\\Company','companies','2025-05-04 15:53:47','2025-05-04 15:53:47'),(67,'illustrator',1,'Botble\\JobBoard\\Models\\Tag','job-tags','2025-05-04 15:53:47','2025-05-04 15:53:47'),(68,'adobe-xd',2,'Botble\\JobBoard\\Models\\Tag','job-tags','2025-05-04 15:53:47','2025-05-04 15:53:47'),(69,'figma',3,'Botble\\JobBoard\\Models\\Tag','job-tags','2025-05-04 15:53:47','2025-05-04 15:53:47'),(70,'sketch',4,'Botble\\JobBoard\\Models\\Tag','job-tags','2025-05-04 15:53:47','2025-05-04 15:53:47'),(71,'lunacy',5,'Botble\\JobBoard\\Models\\Tag','job-tags','2025-05-04 15:53:47','2025-05-04 15:53:47'),(72,'php',6,'Botble\\JobBoard\\Models\\Tag','job-tags','2025-05-04 15:53:47','2025-05-04 15:53:47'),(73,'python',7,'Botble\\JobBoard\\Models\\Tag','job-tags','2025-05-04 15:53:47','2025-05-04 15:53:47'),(74,'javascript',8,'Botble\\JobBoard\\Models\\Tag','job-tags','2025-05-04 15:53:47','2025-05-04 15:53:47'),(75,'ui-ux-designer-full-time',1,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:47','2025-05-04 15:53:47'),(76,'full-stack-engineer',2,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:47','2025-05-04 15:53:47'),(77,'java-software-engineer',3,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:47','2025-05-04 15:53:47'),(78,'digital-marketing-manager',4,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:47','2025-05-04 15:53:47'),(79,'frontend-developer',5,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:47','2025-05-04 15:53:47'),(80,'react-native-web-developer',6,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:47','2025-05-04 15:53:47'),(81,'senior-system-engineer',7,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:47','2025-05-04 15:53:47'),(82,'products-manager',8,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:47','2025-05-04 15:53:47'),(83,'lead-quality-control-qa',9,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:47','2025-05-04 15:53:47'),(84,'principal-designer-design-systems',10,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:47','2025-05-04 15:53:47'),(85,'devops-architect',11,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:47','2025-05-04 15:53:47'),(86,'senior-software-engineer-npm-cli',12,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:47','2025-05-04 15:53:47'),(87,'senior-systems-engineer',13,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:47','2025-05-04 15:53:47'),(88,'software-engineer-actions-platform',14,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:47','2025-05-04 15:53:47'),(89,'staff-engineering-manager-actions',15,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:47','2025-05-04 15:53:47'),(90,'staff-engineering-manager-actions-runtime',16,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:47','2025-05-04 15:53:47'),(91,'staff-engineering-manager-packages',17,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:47','2025-05-04 15:53:47'),(92,'staff-software-engineer',18,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:48','2025-05-04 15:53:48'),(93,'systems-software-engineer',19,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:48','2025-05-04 15:53:48'),(94,'senior-compensation-analyst',20,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:48','2025-05-04 15:53:48'),(95,'senior-accessibility-program-manager',21,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:48','2025-05-04 15:53:48'),(96,'analyst-relations-manager-application-security',22,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:48','2025-05-04 15:53:48'),(97,'senior-enterprise-advocate-emea',23,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:48','2025-05-04 15:53:48'),(98,'deal-desk-manager',24,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:48','2025-05-04 15:53:48'),(99,'director-revenue-compensation',25,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:48','2025-05-04 15:53:48'),(100,'program-manager',26,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:48','2025-05-04 15:53:48'),(101,'sr-manager-deal-desk-intl',27,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:48','2025-05-04 15:53:48'),(102,'senior-director-product-management-actions-runners-and-compute-services',28,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:48','2025-05-04 15:53:48'),(103,'alliances-director',29,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:48','2025-05-04 15:53:48'),(104,'corporate-sales-representative',30,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:48','2025-05-04 15:53:48'),(105,'country-leader',31,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:48','2025-05-04 15:53:48'),(106,'customer-success-architect',32,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:48','2025-05-04 15:53:48'),(107,'devops-account-executive-us-public-sector',33,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:48','2025-05-04 15:53:48'),(108,'enterprise-account-executive',34,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:48','2025-05-04 15:53:48'),(109,'senior-engineering-manager-product-security-engineering-paved-paths',35,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:48','2025-05-04 15:53:48'),(110,'customer-reliability-engineer-iii',36,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:48','2025-05-04 15:53:48'),(111,'support-engineer-enterprise-support-japanese',37,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:48','2025-05-04 15:53:48'),(112,'technical-partner-manager',38,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:48','2025-05-04 15:53:48'),(113,'sr-manager-inside-account-management',39,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:48','2025-05-04 15:53:48'),(114,'services-sales-representative',40,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:48','2025-05-04 15:53:48'),(115,'services-delivery-manager',41,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:48','2025-05-04 15:53:48'),(116,'senior-solutions-engineer',42,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:48','2025-05-04 15:53:48'),(117,'senior-service-delivery-engineer',43,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:48','2025-05-04 15:53:48'),(118,'senior-director-global-sales-development',44,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:48','2025-05-04 15:53:48'),(119,'partner-program-manager',45,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:48','2025-05-04 15:53:48'),(120,'principal-cloud-solutions-engineer',46,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:48','2025-05-04 15:53:48'),(121,'senior-cloud-solutions-engineer',47,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:48','2025-05-04 15:53:48'),(122,'senior-customer-success-manager',48,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:48','2025-05-04 15:53:48'),(123,'inside-account-manager',49,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:48','2025-05-04 15:53:48'),(124,'ux-jobs-board',50,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:48','2025-05-04 15:53:48'),(125,'senior-laravel-developer-tall-stack',51,'Botble\\JobBoard\\Models\\Job','jobs','2025-05-04 15:53:48','2025-05-04 15:53:48'),(126,'hildegard',1,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:53:49','2025-05-04 15:53:49'),(127,'kathryn',2,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:53:49','2025-05-04 15:53:49'),(128,'sarah',3,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:53:49','2025-05-04 15:53:49'),(129,'steven',4,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:53:50','2025-05-04 15:53:50'),(130,'william',5,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:53:50','2025-05-04 15:53:50'),(131,'laron',6,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:53:50','2025-05-04 15:53:50'),(132,'leilani',7,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:53:50','2025-05-04 15:53:50'),(133,'wellington',8,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:53:51','2025-05-04 15:53:51'),(134,'otilia',9,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:53:51','2025-05-04 15:53:51'),(135,'darrel',10,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:53:51','2025-05-04 15:53:51'),(136,'bernhard',11,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:53:51','2025-05-04 15:53:51'),(137,'kyra',12,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:53:52','2025-05-04 15:53:52'),(138,'lucile',13,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:53:52','2025-05-04 15:53:52'),(139,'mike',14,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:53:52','2025-05-04 15:53:52'),(140,'remington',15,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:53:52','2025-05-04 15:53:52'),(141,'betsy',16,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:53:52','2025-05-04 15:53:52'),(142,'ralph',17,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:53:53','2025-05-04 15:53:53'),(143,'destiny',18,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:53:53','2025-05-04 15:53:53'),(144,'sylvester',19,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:53:53','2025-05-04 15:53:53'),(145,'melba',20,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:53:53','2025-05-04 15:53:53'),(146,'delmer',21,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:53:54','2025-05-04 15:53:54'),(147,'fermin',22,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:53:54','2025-05-04 15:53:54'),(148,'kaelyn',23,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:53:54','2025-05-04 15:53:54'),(149,'arden',24,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:53:54','2025-05-04 15:53:54'),(150,'lazaro',25,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:53:55','2025-05-04 15:53:55'),(151,'aric',26,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:53:55','2025-05-04 15:53:55'),(152,'jordon',27,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:53:55','2025-05-04 15:53:55'),(153,'lily',28,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:53:55','2025-05-04 15:53:55'),(154,'marques',29,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:53:55','2025-05-04 15:53:55'),(155,'marcos',30,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:53:56','2025-05-04 15:53:56'),(156,'hershel',31,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:53:56','2025-05-04 15:53:56'),(157,'zoie',32,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:53:56','2025-05-04 15:53:56'),(158,'rosalind',33,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:53:56','2025-05-04 15:53:56'),(159,'haylie',34,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:53:57','2025-05-04 15:53:57'),(160,'virgil',35,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:53:57','2025-05-04 15:53:57'),(161,'diamond',36,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:53:57','2025-05-04 15:53:57'),(162,'rollin',37,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:53:57','2025-05-04 15:53:57'),(163,'rex',38,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:53:58','2025-05-04 15:53:58'),(164,'dovie',39,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:53:58','2025-05-04 15:53:58'),(165,'kyler',40,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:53:58','2025-05-04 15:53:58'),(166,'jackson',41,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:53:58','2025-05-04 15:53:58'),(167,'wendy',42,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:53:59','2025-05-04 15:53:59'),(168,'joanny',43,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:53:59','2025-05-04 15:53:59'),(169,'willow',44,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:53:59','2025-05-04 15:53:59'),(170,'stanford',45,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:53:59','2025-05-04 15:53:59'),(171,'estrella',46,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:53:59','2025-05-04 15:53:59'),(172,'kyler',47,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:00','2025-05-04 15:54:00'),(173,'adelle',48,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:00','2025-05-04 15:54:00'),(174,'brandt',49,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:00','2025-05-04 15:54:00'),(175,'aisha',50,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:00','2025-05-04 15:54:00'),(176,'aletha',51,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:01','2025-05-04 15:54:01'),(177,'evangeline',52,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:01','2025-05-04 15:54:01'),(178,'chandler',53,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:01','2025-05-04 15:54:01'),(179,'leonor',54,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:01','2025-05-04 15:54:01'),(180,'pedro',55,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:01','2025-05-04 15:54:01'),(181,'alec',56,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:02','2025-05-04 15:54:02'),(182,'oswaldo',57,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:02','2025-05-04 15:54:02'),(183,'audra',58,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:02','2025-05-04 15:54:02'),(184,'mertie',59,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:02','2025-05-04 15:54:02'),(185,'tracey',60,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:03','2025-05-04 15:54:03'),(186,'raven',61,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:03','2025-05-04 15:54:03'),(187,'monica',62,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:03','2025-05-04 15:54:03'),(188,'chaya',63,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:03','2025-05-04 15:54:03'),(189,'hertha',64,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:04','2025-05-04 15:54:04'),(190,'lauriane',65,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:04','2025-05-04 15:54:04'),(191,'dee',66,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:04','2025-05-04 15:54:04'),(192,'stanley',67,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:04','2025-05-04 15:54:04'),(193,'forrest',68,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:05','2025-05-04 15:54:05'),(194,'jalon',69,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:05','2025-05-04 15:54:05'),(195,'martine',70,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:05','2025-05-04 15:54:05'),(196,'dina',71,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:05','2025-05-04 15:54:05'),(197,'isabell',72,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:05','2025-05-04 15:54:05'),(198,'treva',73,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:06','2025-05-04 15:54:06'),(199,'schuyler',74,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:06','2025-05-04 15:54:06'),(200,'reina',75,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:06','2025-05-04 15:54:06'),(201,'jayson',76,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:06','2025-05-04 15:54:06'),(202,'monique',77,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:07','2025-05-04 15:54:07'),(203,'mona',78,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:07','2025-05-04 15:54:07'),(204,'cullen',79,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:07','2025-05-04 15:54:07'),(205,'florencio',80,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:07','2025-05-04 15:54:07'),(206,'susie',81,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:08','2025-05-04 15:54:08'),(207,'cecil',82,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:08','2025-05-04 15:54:08'),(208,'rosario',83,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:08','2025-05-04 15:54:08'),(209,'josefa',84,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:08','2025-05-04 15:54:08'),(210,'alana',85,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:09','2025-05-04 15:54:09'),(211,'cristobal',86,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:09','2025-05-04 15:54:09'),(212,'tre',87,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:09','2025-05-04 15:54:09'),(213,'fernando',88,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:09','2025-05-04 15:54:09'),(214,'raquel',89,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:09','2025-05-04 15:54:09'),(215,'dewayne',90,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:10','2025-05-04 15:54:10'),(216,'lea',91,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:10','2025-05-04 15:54:10'),(217,'lolita',92,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:10','2025-05-04 15:54:10'),(218,'margaretta',93,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:10','2025-05-04 15:54:10'),(219,'rosemarie',94,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:11','2025-05-04 15:54:11'),(220,'rodolfo',95,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:11','2025-05-04 15:54:11'),(221,'cielo',96,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:11','2025-05-04 15:54:11'),(222,'marie',97,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:11','2025-05-04 15:54:11'),(223,'eve',98,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:12','2025-05-04 15:54:12'),(224,'aliyah',99,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:12','2025-05-04 15:54:12'),(225,'alaina',100,'Botble\\JobBoard\\Models\\Account','candidates','2025-05-04 15:54:12','2025-05-04 15:54:12'),(226,'interview-question-why-dont-you-have-a-degree',1,'Botble\\Blog\\Models\\Post','','2025-05-04 15:54:13','2025-05-04 15:54:13'),(227,'21-job-interview-tips-how-to-make-a-great-impression',2,'Botble\\Blog\\Models\\Post','','2025-05-04 15:54:13','2025-05-04 15:54:13'),(228,'39-strengths-and-weaknesses-to-discuss-in-a-job-interview',3,'Botble\\Blog\\Models\\Post','','2025-05-04 15:54:13','2025-05-04 15:54:13'),(229,'design',1,'Botble\\Blog\\Models\\Category','','2025-05-04 15:54:13','2025-05-04 15:54:13'),(230,'lifestyle',2,'Botble\\Blog\\Models\\Category','','2025-05-04 15:54:13','2025-05-04 15:54:13'),(231,'travel-tips',3,'Botble\\Blog\\Models\\Category','','2025-05-04 15:54:13','2025-05-04 15:54:13'),(232,'healthy',4,'Botble\\Blog\\Models\\Category','','2025-05-04 15:54:13','2025-05-04 15:54:13'),(233,'travel-tips',5,'Botble\\Blog\\Models\\Category','','2025-05-04 15:54:13','2025-05-04 15:54:13'),(234,'hotel',6,'Botble\\Blog\\Models\\Category','','2025-05-04 15:54:13','2025-05-04 15:54:13'),(235,'nature',7,'Botble\\Blog\\Models\\Category','','2025-05-04 15:54:13','2025-05-04 15:54:13'),(236,'jack-persion',1,'Botble\\Team\\Models\\Team','teams','2025-05-04 15:54:13','2025-05-04 15:54:13'),(237,'tyler-men',2,'Botble\\Team\\Models\\Team','teams','2025-05-04 15:54:13','2025-05-04 15:54:13'),(238,'mohamed-salah',3,'Botble\\Team\\Models\\Team','teams','2025-05-04 15:54:13','2025-05-04 15:54:13'),(239,'xao-shin',4,'Botble\\Team\\Models\\Team','teams','2025-05-04 15:54:13','2025-05-04 15:54:13'),(240,'peter-cop',5,'Botble\\Team\\Models\\Team','teams','2025-05-04 15:54:13','2025-05-04 15:54:13'),(241,'jacob-jones',6,'Botble\\Team\\Models\\Team','teams','2025-05-04 15:54:13','2025-05-04 15:54:13'),(242,'court-henry',7,'Botble\\Team\\Models\\Team','teams','2025-05-04 15:54:13','2025-05-04 15:54:13'),(243,'theresa',8,'Botble\\Team\\Models\\Team','teams','2025-05-04 15:54:13','2025-05-04 15:54:13');
/*!40000 ALTER TABLE `slugs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `slugs_translations`
--

DROP TABLE IF EXISTS `slugs_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `slugs_translations` (
  `lang_code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slugs_id` bigint unsigned NOT NULL,
  `key` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `prefix` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT '',
  PRIMARY KEY (`lang_code`,`slugs_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `slugs_translations`
--

LOCK TABLES `slugs_translations` WRITE;
/*!40000 ALTER TABLE `slugs_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `slugs_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `social_logins`
--

DROP TABLE IF EXISTS `social_logins`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `social_logins` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `provider` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `provider_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` text COLLATE utf8mb4_unicode_ci,
  `refresh_token` text COLLATE utf8mb4_unicode_ci,
  `token_expires_at` timestamp NULL DEFAULT NULL,
  `provider_data` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `social_logins_provider_provider_id_unique` (`provider`,`provider_id`),
  KEY `social_logins_user_type_user_id_index` (`user_type`,`user_id`),
  KEY `social_logins_user_id_user_type_index` (`user_id`,`user_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `social_logins`
--

LOCK TABLES `social_logins` WRITE;
/*!40000 ALTER TABLE `social_logins` DISABLE KEYS */;
/*!40000 ALTER TABLE `social_logins` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `states`
--

DROP TABLE IF EXISTS `states`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `states` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `abbreviation` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `country_id` bigint unsigned DEFAULT NULL,
  `order` tinyint NOT NULL DEFAULT '0',
  `image` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_default` tinyint unsigned NOT NULL DEFAULT '0',
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `states_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `states`
--

LOCK TABLES `states` WRITE;
/*!40000 ALTER TABLE `states` DISABLE KEYS */;
INSERT INTO `states` VALUES (1,'France','france','FR',1,0,NULL,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(2,'England','england','EN',2,0,NULL,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(3,'New York','new-york','NY',1,0,NULL,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(4,'Holland','holland','HL',4,0,NULL,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(5,'Denmark','denmark','DN',5,0,NULL,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45'),(6,'Germany','germany','GER',1,0,NULL,0,'published','2025-05-04 15:53:45','2025-05-04 15:53:45');
/*!40000 ALTER TABLE `states` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `states_translations`
--

DROP TABLE IF EXISTS `states_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `states_translations` (
  `lang_code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `states_id` bigint unsigned NOT NULL,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `slug` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `abbreviation` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`lang_code`,`states_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `states_translations`
--

LOCK TABLES `states_translations` WRITE;
/*!40000 ALTER TABLE `states_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `states_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tags`
--

DROP TABLE IF EXISTS `tags`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tags` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `author_id` bigint unsigned DEFAULT NULL,
  `author_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(400) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tags`
--

LOCK TABLES `tags` WRITE;
/*!40000 ALTER TABLE `tags` DISABLE KEYS */;
INSERT INTO `tags` VALUES (1,'New',1,'Botble\\ACL\\Models\\User',NULL,'published','2025-05-04 15:53:42','2025-05-04 15:53:42'),(2,'Event',1,'Botble\\ACL\\Models\\User',NULL,'published','2025-05-04 15:53:42','2025-05-04 15:53:42');
/*!40000 ALTER TABLE `tags` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tags_translations`
--

DROP TABLE IF EXISTS `tags_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tags_translations` (
  `lang_code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tags_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(400) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`lang_code`,`tags_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tags_translations`
--

LOCK TABLES `tags_translations` WRITE;
/*!40000 ALTER TABLE `tags_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `tags_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `teams`
--

DROP TABLE IF EXISTS `teams`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `teams` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `photo` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `location` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `socials` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `content` longtext COLLATE utf8mb4_unicode_ci,
  `phone` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `website` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(400) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `teams`
--

LOCK TABLES `teams` WRITE;
/*!40000 ALTER TABLE `teams` DISABLE KEYS */;
INSERT INTO `teams` VALUES (1,'Jack Persion','teams/1.png','Developer Fullstack','USA','\"{\\\"facebook\\\":\\\"fb.com\\\",\\\"twitter\\\":\\\"twitter.com\\\",\\\"instagram\\\":\\\"instagram.com\\\"}\"','published','2025-05-04 15:54:12','2025-05-04 15:54:12',NULL,NULL,NULL,NULL,NULL,NULL),(2,'Tyler Men','teams/2.png','Business Analyst','Qatar','\"{\\\"facebook\\\":\\\"fb.com\\\",\\\"twitter\\\":\\\"twitter.com\\\",\\\"instagram\\\":\\\"instagram.com\\\"}\"','published','2025-05-04 15:54:12','2025-05-04 15:54:12',NULL,NULL,NULL,NULL,NULL,NULL),(3,'Mohamed Salah','teams/3.png','Developer Fullstack','India','\"{\\\"facebook\\\":\\\"fb.com\\\",\\\"twitter\\\":\\\"twitter.com\\\",\\\"instagram\\\":\\\"instagram.com\\\"}\"','published','2025-05-04 15:54:12','2025-05-04 15:54:12',NULL,NULL,NULL,NULL,NULL,NULL),(4,'Xao Shin','teams/4.png','Developer Fullstack','China','\"{\\\"facebook\\\":\\\"fb.com\\\",\\\"twitter\\\":\\\"twitter.com\\\",\\\"instagram\\\":\\\"instagram.com\\\"}\"','published','2025-05-04 15:54:12','2025-05-04 15:54:12',NULL,NULL,NULL,NULL,NULL,NULL),(5,'Peter Cop','teams/5.png','Designer','Russia','\"{\\\"facebook\\\":\\\"fb.com\\\",\\\"twitter\\\":\\\"twitter.com\\\",\\\"instagram\\\":\\\"instagram.com\\\"}\"','published','2025-05-04 15:54:12','2025-05-04 15:54:12',NULL,NULL,NULL,NULL,NULL,NULL),(6,'Jacob Jones','teams/6.png','Frontend Developer','New York, US','\"{\\\"facebook\\\":\\\"fb.com\\\",\\\"twitter\\\":\\\"twitter.com\\\",\\\"instagram\\\":\\\"instagram.com\\\"}\"','published','2025-05-04 15:54:12','2025-05-04 15:54:12',NULL,NULL,NULL,NULL,NULL,NULL),(7,'Court Henry','teams/7.png','Backend Developer','Portugal','\"{\\\"facebook\\\":\\\"fb.com\\\",\\\"twitter\\\":\\\"twitter.com\\\",\\\"instagram\\\":\\\"instagram.com\\\"}\"','published','2025-05-04 15:54:12','2025-05-04 15:54:12',NULL,NULL,NULL,NULL,NULL,NULL),(8,'Theresa','teams/8.png','Backend Developer','Thailand','\"{\\\"facebook\\\":\\\"fb.com\\\",\\\"twitter\\\":\\\"twitter.com\\\",\\\"instagram\\\":\\\"instagram.com\\\"}\"','published','2025-05-04 15:54:12','2025-05-04 15:54:12',NULL,NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `teams` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `teams_translations`
--

DROP TABLE IF EXISTS `teams_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `teams_translations` (
  `lang_code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `teams_id` int NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `location` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`lang_code`,`teams_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `teams_translations`
--

LOCK TABLES `teams_translations` WRITE;
/*!40000 ALTER TABLE `teams_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `teams_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `testimonials`
--

DROP TABLE IF EXISTS `testimonials`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `testimonials` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `company` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `testimonials`
--

LOCK TABLES `testimonials` WRITE;
/*!40000 ALTER TABLE `testimonials` DISABLE KEYS */;
INSERT INTO `testimonials` VALUES (1,'Ellis Kim','Do cats eat bats? Do cats eat bats, I wonder?\' As she said to herself; \'I should like to see what was coming. It was opened by another footman in livery came running out of breath, and said nothing.','testimonials/1.png','Digital Artist','published','2025-05-04 15:54:13','2025-05-04 15:54:13'),(2,'John Smith','Mock Turtle at last, and they repeated their arguments to her, though, as they would die. \'The trial cannot proceed,\' said the Queen. \'Never!\' said the Mock Turtle, and to wonder what Latitude or.','testimonials/2.png','Product designer','published','2025-05-04 15:54:13','2025-05-04 15:54:13'),(3,'Sayen Ahmod','Bill, was in the world am I? Ah, THAT\'S the great question certainly was, what? Alice looked down into its nest. Alice crouched down among the distant sobs of the court. \'What do you know what to do.','testimonials/3.png','Developer','published','2025-05-04 15:54:13','2025-05-04 15:54:13'),(4,'Tayla Swef','THE KING AND QUEEN OF HEARTS. Alice was not an encouraging opening for a minute, nurse! But I\'ve got to see if she had nibbled some more bread-and-butter--\' \'But what did the Dormouse went on.','testimonials/4.png','Graphic designer','published','2025-05-04 15:54:13','2025-05-04 15:54:13');
/*!40000 ALTER TABLE `testimonials` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `testimonials_translations`
--

DROP TABLE IF EXISTS `testimonials_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `testimonials_translations` (
  `lang_code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `testimonials_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `content` text COLLATE utf8mb4_unicode_ci,
  `company` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`lang_code`,`testimonials_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `testimonials_translations`
--

LOCK TABLES `testimonials_translations` WRITE;
/*!40000 ALTER TABLE `testimonials_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `testimonials_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_meta`
--

DROP TABLE IF EXISTS `user_meta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_meta` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `key` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `value` text COLLATE utf8mb4_unicode_ci,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_meta_user_id_index` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_meta`
--

LOCK TABLES `user_meta` WRITE;
/*!40000 ALTER TABLE `user_meta` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_meta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `first_name` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_name` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `username` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `avatar_id` bigint unsigned DEFAULT NULL,
  `super_user` tinyint(1) NOT NULL DEFAULT '0',
  `manage_supers` tinyint(1) NOT NULL DEFAULT '0',
  `permissions` text COLLATE utf8mb4_unicode_ci,
  `last_login` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`),
  UNIQUE KEY `users_username_unique` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'schuppe.elinor@wisoky.com',NULL,'$2y$12$a/UP.4n2I7RzHBxeOr0hFueKjL0iv76I1BvvWUyx6GfqMKlvaLMtq',NULL,'2025-05-04 15:53:39','2025-05-04 15:53:39','Ruby','Tremblay','admin',NULL,1,1,NULL,NULL);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `widgets`
--

DROP TABLE IF EXISTS `widgets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `widgets` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `widget_id` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sidebar_id` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `theme` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `position` tinyint unsigned NOT NULL DEFAULT '0',
  `data` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `widgets`
--

LOCK TABLES `widgets` WRITE;
/*!40000 ALTER TABLE `widgets` DISABLE KEYS */;
INSERT INTO `widgets` VALUES (1,'NewsletterWidget','pre_footer_sidebar','jobbox',0,'{\"id\":\"NewsletterWidget\",\"title\":\"New Things Will Always <br> Update Regularly\",\"background_image\":\"general\\/newsletter-background-image.png\",\"image_left\":\"general\\/newsletter-image-left.png\",\"image_right\":\"general\\/newsletter-image-right.png\"}','2025-05-04 15:53:43','2025-05-04 15:53:43'),(2,'SiteInformationWidget','footer_sidebar','jobbox',1,'{\"introduction\":\"JobBox is the heart of the design community and the best resource to discover and connect with designers and jobs worldwide.\",\"facebook_url\":\"#\",\"twitter_url\":\"#\",\"linkedin_url\":\"#\"}','2025-05-04 15:53:43','2025-05-04 15:53:43'),(3,'CustomMenuWidget','footer_sidebar','jobbox',2,'{\"id\":\"CustomMenuWidget\",\"name\":\"Resources\",\"menu_id\":\"resources\"}','2025-05-04 15:53:43','2025-05-04 15:53:43'),(4,'CustomMenuWidget','footer_sidebar','jobbox',3,'{\"id\":\"CustomMenuWidget\",\"name\":\"Community\",\"menu_id\":\"community\"}','2025-05-04 15:53:43','2025-05-04 15:53:43'),(5,'CustomMenuWidget','footer_sidebar','jobbox',4,'{\"id\":\"CustomMenuWidget\",\"name\":\"Quick links\",\"menu_id\":\"quick-links\"}','2025-05-04 15:53:43','2025-05-04 15:53:43'),(6,'CustomMenuWidget','footer_sidebar','jobbox',5,'{\"id\":\"CustomMenuWidget\",\"name\":\"More\",\"menu_id\":\"more\"}','2025-05-04 15:53:43','2025-05-04 15:53:43'),(7,'DownloadWidget','footer_sidebar','jobbox',6,'{\"app_store_url\":\"#\",\"app_store_image\":\"general\\/app-store.png\",\"android_app_url\":\"#\",\"google_play_image\":\"general\\/android.png\"}','2025-05-04 15:53:43','2025-05-04 15:53:43'),(8,'BlogSearchWidget','primary_sidebar','jobbox',1,'{\"id\":\"BlogSearchWidget\",\"name\":\"Search\"}','2025-05-04 15:53:43','2025-05-04 15:53:43'),(9,'BlogCategoriesWidget','primary_sidebar','jobbox',2,'{\"id\":\"BlogCategoriesWidget\",\"name\":\"Categories\"}','2025-05-04 15:53:43','2025-05-04 15:53:43'),(10,'BlogPostsWidget','primary_sidebar','jobbox',3,'{\"id\":\"BlogPostsWidget\",\"type\":\"popular\",\"name\":\"Popular Posts\"}','2025-05-04 15:53:43','2025-05-04 15:53:43'),(11,'BlogTagsWidget','primary_sidebar','jobbox',4,'{\"id\":\"BlogTagsWidget\",\"name\":\"Popular Tags\"}','2025-05-04 15:53:43','2025-05-04 15:53:43'),(12,'BlogSearchWidget','blog_sidebar','jobbox',0,'{\"id\":\"BlogSearchWidget\",\"name\":\"Blog Search\",\"description\":\"Search blog posts\"}','2025-05-04 15:53:43','2025-05-04 15:53:43'),(13,'BlogPostsWidget','blog_sidebar','jobbox',1,'{\"id\":\"BlogPostsWidget\",\"name\":\"Blog posts\",\"description\":\"Blog posts widget.\",\"type\":\"popular\",\"number_display\":5}','2025-05-04 15:53:43','2025-05-04 15:53:43'),(14,'AdsBannerWidget','blog_sidebar','jobbox',2,'{\"id\":\"AdsBannerWidget\",\"name\":\"Ads banner\",\"banner_ads\":\"widgets\\/widget-banner.png\",\"url\":\"\\/\"}','2025-05-04 15:53:43','2025-05-04 15:53:43'),(15,'GalleryWidget','blog_sidebar','jobbox',3,'{\"id\":\"GalleryWidget\",\"name\":\"Gallery\",\"title_gallery\":\"Gallery\",\"number_image\":8}','2025-05-04 15:53:43','2025-05-04 15:53:43'),(16,'AdsBannerWidget','candidate_sidebar','jobbox',0,'{\"id\":\"AdsBannerWidget\",\"name\":\"Ads banner\",\"banner_ads\":\"widgets\\/widget-banner.png\",\"url\":\"\\/\"}','2025-05-04 15:53:43','2025-05-04 15:53:43'),(17,'AdsBannerWidget','company_sidebar','jobbox',0,'{\"id\":\"AdsBannerWidget\",\"name\":\"Ads banner\",\"banner_ads\":\"widgets\\/widget-banner.png\",\"url\":\"\\/\"}','2025-05-04 15:53:43','2025-05-04 15:53:43');
/*!40000 ALTER TABLE `widgets` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-05-04 22:54:14
