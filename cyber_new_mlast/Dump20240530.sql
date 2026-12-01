-- MySQL dump 10.13  Distrib 8.0.31, for Win64 (x86_64)
--
-- Host: localhost    Database: cyber_mlast
-- ------------------------------------------------------
-- Server version	5.7.40-log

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
-- Table structure for table `auth_group`
--

DROP TABLE IF EXISTS `auth_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group`
--

LOCK TABLES `auth_group` WRITE;
/*!40000 ALTER TABLE `auth_group` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_group_permissions`
--

DROP TABLE IF EXISTS `auth_group_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group_permissions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group_permissions`
--

LOCK TABLES `auth_group_permissions` WRITE;
/*!40000 ALTER TABLE `auth_group_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_permission`
--

DROP TABLE IF EXISTS `auth_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=61 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_permission`
--

LOCK TABLES `auth_permission` WRITE;
/*!40000 ALTER TABLE `auth_permission` DISABLE KEYS */;
INSERT INTO `auth_permission` VALUES (1,'Can add log entry',1,'add_logentry'),(2,'Can change log entry',1,'change_logentry'),(3,'Can delete log entry',1,'delete_logentry'),(4,'Can view log entry',1,'view_logentry'),(5,'Can add permission',2,'add_permission'),(6,'Can change permission',2,'change_permission'),(7,'Can delete permission',2,'delete_permission'),(8,'Can view permission',2,'view_permission'),(9,'Can add group',3,'add_group'),(10,'Can change group',3,'change_group'),(11,'Can delete group',3,'delete_group'),(12,'Can view group',3,'view_group'),(13,'Can add user',4,'add_user'),(14,'Can change user',4,'change_user'),(15,'Can delete user',4,'delete_user'),(16,'Can view user',4,'view_user'),(17,'Can add content type',5,'add_contenttype'),(18,'Can change content type',5,'change_contenttype'),(19,'Can delete content type',5,'delete_contenttype'),(20,'Can view content type',5,'view_contenttype'),(21,'Can add session',6,'add_session'),(22,'Can change session',6,'change_session'),(23,'Can delete session',6,'delete_session'),(24,'Can view session',6,'view_session'),(25,'Can add cyberbulling',7,'add_cyberbulling'),(26,'Can change cyberbulling',7,'change_cyberbulling'),(27,'Can delete cyberbulling',7,'delete_cyberbulling'),(28,'Can view cyberbulling',7,'view_cyberbulling'),(29,'Can add friend',8,'add_friend'),(30,'Can change friend',8,'change_friend'),(31,'Can delete friend',8,'delete_friend'),(32,'Can view friend',8,'view_friend'),(33,'Can add login',9,'add_login'),(34,'Can change login',9,'change_login'),(35,'Can delete login',9,'delete_login'),(36,'Can view login',9,'view_login'),(37,'Can add user',10,'add_user'),(38,'Can change user',10,'change_user'),(39,'Can delete user',10,'delete_user'),(40,'Can view user',10,'view_user'),(41,'Can add photos',11,'add_photos'),(42,'Can change photos',11,'change_photos'),(43,'Can delete photos',11,'delete_photos'),(44,'Can view photos',11,'view_photos'),(45,'Can add chat',12,'add_chat'),(46,'Can change chat',12,'change_chat'),(47,'Can delete chat',12,'delete_chat'),(48,'Can view chat',12,'view_chat'),(49,'Can add comment',13,'add_comment'),(50,'Can change comment',13,'change_comment'),(51,'Can delete comment',13,'delete_comment'),(52,'Can view comment',13,'view_comment'),(53,'Can add share',14,'add_share'),(54,'Can change share',14,'change_share'),(55,'Can delete share',14,'delete_share'),(56,'Can view share',14,'view_share'),(57,'Can add like',15,'add_like'),(58,'Can change like',15,'change_like'),(59,'Can delete like',15,'delete_like'),(60,'Can view like',15,'view_like');
/*!40000 ALTER TABLE `auth_permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user`
--

DROP TABLE IF EXISTS `auth_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user`
--

LOCK TABLES `auth_user` WRITE;
/*!40000 ALTER TABLE `auth_user` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user_groups`
--

DROP TABLE IF EXISTS `auth_user_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_groups` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`),
  CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_groups`
--

LOCK TABLES `auth_user_groups` WRITE;
/*!40000 ALTER TABLE `auth_user_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user_user_permissions`
--

DROP TABLE IF EXISTS `auth_user_user_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_user_permissions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_user_permissions`
--

LOCK TABLES `auth_user_user_permissions` WRITE;
/*!40000 ALTER TABLE `auth_user_user_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user_user_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chat`
--

DROP TABLE IF EXISTS `chat`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat` (
  `chat_id` int(11) NOT NULL AUTO_INCREMENT,
  `message` varchar(30) NOT NULL,
  `sender_id` int(11) NOT NULL,
  `rec_id` int(11) NOT NULL,
  `sendertype` varchar(30) NOT NULL,
  `rectype` varchar(30) NOT NULL,
  `date` date NOT NULL,
  `time` time(6) NOT NULL,
  PRIMARY KEY (`chat_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chat`
--

LOCK TABLES `chat` WRITE;
/*!40000 ALTER TABLE `chat` DISABLE KEYS */;
INSERT INTO `chat` VALUES (1,'hello',2,1,'suser','ruser','2024-05-28','22:32:47.111133'),(2,'haiii',2,1,'suser','ruser','2024-05-28','22:32:57.276084'),(3,'hello',1,2,'suser','ruser','2024-05-28','22:33:26.223893'),(4,'hi',5,6,'suser','ruser','2024-05-30','16:17:08.885478'),(5,'hello',6,5,'suser','ruser','2024-05-30','16:18:03.685464');
/*!40000 ALTER TABLE `chat` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `comment`
--

DROP TABLE IF EXISTS `comment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `comment` (
  `cm_id` int(11) NOT NULL AUTO_INCREMENT,
  `u_id` int(11) NOT NULL,
  `p_id` int(11) NOT NULL,
  `comment` varchar(1000) NOT NULL,
  `date` date NOT NULL,
  `time` time(6) NOT NULL,
  `status` varchar(30) NOT NULL,
  PRIMARY KEY (`cm_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comment`
--

LOCK TABLES `comment` WRITE;
/*!40000 ALTER TABLE `comment` DISABLE KEYS */;
/*!40000 ALTER TABLE `comment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `complaint`
--

DROP TABLE IF EXISTS `complaint`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `complaint` (
  `complaint_id` int(11) NOT NULL AUTO_INCREMENT,
  `complaint` varchar(45) NOT NULL,
  `reply` varchar(45) NOT NULL,
  `user_id` int(11) NOT NULL,
  `date` date NOT NULL,
  `time` time NOT NULL,
  PRIMARY KEY (`complaint_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `complaint`
--

LOCK TABLES `complaint` WRITE;
/*!40000 ALTER TABLE `complaint` DISABLE KEYS */;
/*!40000 ALTER TABLE `complaint` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cyberbulling`
--

DROP TABLE IF EXISTS `cyberbulling`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cyberbulling` (
  `c_id` int(11) NOT NULL AUTO_INCREMENT,
  `comment` varchar(1000) NOT NULL,
  `date` date NOT NULL,
  `time` time(6) NOT NULL,
  `u_id` int(11) NOT NULL,
  PRIMARY KEY (`c_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cyberbulling`
--

LOCK TABLES `cyberbulling` WRITE;
/*!40000 ALTER TABLE `cyberbulling` DISABLE KEYS */;
/*!40000 ALTER TABLE `cyberbulling` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_admin_log`
--

DROP TABLE IF EXISTS `django_admin_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) unsigned NOT NULL,
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_admin_log`
--

LOCK TABLES `django_admin_log` WRITE;
/*!40000 ALTER TABLE `django_admin_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `django_admin_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_content_type`
--

DROP TABLE IF EXISTS `django_content_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_content_type`
--

LOCK TABLES `django_content_type` WRITE;
/*!40000 ALTER TABLE `django_content_type` DISABLE KEYS */;
INSERT INTO `django_content_type` VALUES (1,'admin','logentry'),(3,'auth','group'),(2,'auth','permission'),(4,'auth','user'),(12,'chat','chat'),(13,'comment','comment'),(5,'contenttypes','contenttype'),(7,'cyberbulling','cyberbulling'),(8,'friend','friend'),(15,'like','like'),(9,'login','login'),(11,'photos','photos'),(6,'sessions','session'),(14,'share','share'),(10,'user','user');
/*!40000 ALTER TABLE `django_content_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_migrations`
--

DROP TABLE IF EXISTS `django_migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_migrations` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_migrations`
--

LOCK TABLES `django_migrations` WRITE;
/*!40000 ALTER TABLE `django_migrations` DISABLE KEYS */;
INSERT INTO `django_migrations` VALUES (1,'contenttypes','0001_initial','2024-03-01 07:34:24.018824'),(2,'auth','0001_initial','2024-03-01 07:34:33.316728'),(3,'admin','0001_initial','2024-03-01 07:34:35.651515'),(4,'admin','0002_logentry_remove_auto_add','2024-03-01 07:34:35.708598'),(5,'admin','0003_logentry_add_action_flag_choices','2024-03-01 07:34:35.748125'),(6,'contenttypes','0002_remove_content_type_name','2024-03-01 07:34:37.085474'),(7,'auth','0002_alter_permission_name_max_length','2024-03-01 07:34:37.199008'),(8,'auth','0003_alter_user_email_max_length','2024-03-01 07:34:37.371637'),(9,'auth','0004_alter_user_username_opts','2024-03-01 07:34:37.431323'),(10,'auth','0005_alter_user_last_login_null','2024-03-01 07:34:38.030119'),(11,'auth','0006_require_contenttypes_0002','2024-03-01 07:34:38.071295'),(12,'auth','0007_alter_validators_add_error_messages','2024-03-01 07:34:38.137746'),(13,'auth','0008_alter_user_username_max_length','2024-03-01 07:34:38.275100'),(14,'auth','0009_alter_user_last_name_max_length','2024-03-01 07:34:38.459414'),(15,'auth','0010_alter_group_name_max_length','2024-03-01 07:34:38.599917'),(16,'auth','0011_update_proxy_permissions','2024-03-01 07:34:38.666976'),(17,'auth','0012_alter_user_first_name_max_length','2024-03-01 07:34:38.793147'),(18,'chat','0001_initial','2024-03-01 07:34:39.318495'),(19,'comment','0001_initial','2024-03-01 07:34:39.776336'),(20,'cyberbulling','0001_initial','2024-03-01 07:34:40.187091'),(21,'friend','0001_initial','2024-03-01 07:34:40.600545'),(22,'like','0001_initial','2024-03-01 07:34:40.988060'),(23,'login','0001_initial','2024-03-01 07:34:41.375399'),(24,'user','0001_initial','2024-03-01 07:34:41.967281'),(25,'photos','0001_initial','2024-03-01 07:34:43.356970'),(26,'sessions','0001_initial','2024-03-01 07:34:43.986873'),(27,'share','0001_initial','2024-03-01 07:34:44.378820');
/*!40000 ALTER TABLE `django_migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_session`
--

DROP TABLE IF EXISTS `django_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_session`
--

LOCK TABLES `django_session` WRITE;
/*!40000 ALTER TABLE `django_session` DISABLE KEYS */;
INSERT INTO `django_session` VALUES ('29q3jrexqyj6rx85fwnkdfvzk2kxd4ot','eyJ1X2lkIjo1LCJwcGlkIjoiMiJ9:1sCeM3:e7tXeFe3e6xqC_hDIEEZWEtyTYJh_-imHWvVuirkdS0','2024-06-13 11:53:59.861007'),('6o09gh56bovkag43u94j0pq8u1lihn5z','eyJ1X2lkIjo0NX0:1sBWUC:-jEu1GV9wzN4JnBynNDtwS6y7i0L3Y4ezSQm4F27sMs','2024-06-10 09:17:44.424715'),('8s24v6npihu6ljvs6kih6wnepwatb253','eyJ1X2lkIjo4fQ:1rjCck:DnIfRVfvHO4gq6ACfCKxiW9KMTZ4kquj7K2DTy-urr0','2024-03-24 06:25:30.136646'),('b5e0g6y732nz8img7pb06ncajk98fp5r','eyJ1X2lkIjo5fQ:1rjZYe:VbA3qq27I2xs7zw55YjCQ_FIyzHpiw9ihSFyXNF0oF8','2024-03-25 06:54:48.434897'),('c9c11a0vvr4tj4gm1bjb3o7wwh8qcr6t','eyJ1X2lkIjowfQ:1rza7n:w6kvlV_kIofYNPJJ7I9hvx2gghnKHJc6H5z8qeTUDXI','2024-05-08 10:45:15.919881'),('cadcck7v6uj8gp7ea44an6lkyagu1udq','eyJ1X2lkIjo3fQ:1rfxfL:RrVvagG6VnX3JXtKi2y-OgMWiNoLqHZ-JB2NdUyo1RY','2024-03-15 07:50:47.941914'),('cvwytii0l11l1wyl3a1hhcto57zkwczt','eyJ1X2lkIjoyN30:1s5NeU:Jz0_biiQpVML5bRFg6jK_xKYCyFslMjVtpz2aJtg7Fg','2024-05-24 10:38:58.899626'),('e14k9odyq5turvsi1plo4fbnxztpio7h','eyJ1X2lkIjoyN30:1s5k4Q:JPaojmYu6YpAGXbwVVtiM0Br4eroOkzr2WPoDjHVyos','2024-05-25 10:35:14.168107'),('jp4p549k2yqmsgoyy449dx6fxl6j86k3','eyJ1X2lkIjowfQ:1rfxSK:ZX-ErG97BCsI6H1j_8P6WQNkRmBBTozf2q17oAmnqKA','2024-03-15 07:37:20.688851'),('jzh177d5uf9j4nf5kfzpgxq3ox5h52t4','eyJ1X2lkIjoxMH0:1rmcEk:Qvnu_2_uysc6mtu4yM4nrOFIHqudBzFp7cjP77pSrt8','2024-04-02 16:22:50.538379'),('k4e0pzie8ttlqwc7rnq2s1sn7wo8qubm','eyJ1X2lkIjowfQ:1s4drc:u5qitY9sFTRG-l9P1l09irYI8xgpLXIsOhnwHx0-DmU','2024-05-22 09:45:28.918028'),('o9k06yxde2bgew21t6sdmkhbzjy1eowd','Mjk4ZmJhYTVkM2JjOGRkOWRlM2IyYjYzY2VkNTU4ZTJhZjVhYWMzZTp7InVfaWQiOjJ9','2024-06-11 17:03:39.323042'),('t6i7sauvjmw1qc2ymrduvmihdkq0c5sk','eyJ1X2lkIjo3fQ:1rfzQx:t8mPDqat-y8kqUH44Iidi6y-ujKDTO3sXj35JncAOYs','2024-03-15 09:44:03.915189'),('tnxrsu6ay92952e6s7z3ip1kfyilb9m7','eyJ1X2lkIjoxN30:1s6oR2:_x2RJ690IqRd4td6SfJ7ttLHVbG_7RYdieAHMLCqFnI','2024-05-28 09:27:00.846787'),('ya9w9hqfo25ahdd0n7ps81i0jqzbnxjt','eyJ1X2lkIjo0NSwicHBpZCI6IjMifQ:1sBupE:r9mDfUwgfLN7lIw1CfRkBmrzyTIQguGCRscnjaUhiPs','2024-06-11 11:17:04.939175');
/*!40000 ALTER TABLE `django_session` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `feedback`
--

DROP TABLE IF EXISTS `feedback`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `feedback` (
  `feedback_id` int(11) NOT NULL AUTO_INCREMENT,
  `feedback` varchar(45) NOT NULL,
  `user_id` int(11) NOT NULL,
  `date` date NOT NULL,
  `time` time NOT NULL,
  PRIMARY KEY (`feedback_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `feedback`
--

LOCK TABLES `feedback` WRITE;
/*!40000 ALTER TABLE `feedback` DISABLE KEYS */;
/*!40000 ALTER TABLE `feedback` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `friend`
--

DROP TABLE IF EXISTS `friend`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `friend` (
  `f_id` int(11) NOT NULL AUTO_INCREMENT,
  `date_of_birth` date NOT NULL,
  `name` varchar(25) NOT NULL,
  `password` varchar(10) NOT NULL,
  `gender` varchar(10) NOT NULL,
  `photos` varchar(200) NOT NULL,
  `address` varchar(50) NOT NULL,
  `email` varchar(20) NOT NULL,
  `phone_no` varchar(45) NOT NULL,
  `status` varchar(20) NOT NULL,
  `request` varchar(50) NOT NULL,
  `u_id` int(11) NOT NULL,
  PRIMARY KEY (`f_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `friend`
--

LOCK TABLES `friend` WRITE;
/*!40000 ALTER TABLE `friend` DISABLE KEYS */;
INSERT INTO `friend` VALUES (1,'2024-05-28','test1','12345','male','bird.jpg','test1','aa@gmail.com','9536045662','approved','requested',1),(2,'2024-05-28','test2','12345','male','sc1.PNG','test2','test2@gmail.com','2348976552','pending','requested',2),(3,'2024-05-28','test3','22222','male','sc2.PNG','test3','test3@gmail.com','6756476543','approved','requested',3),(4,'2024-05-28','test4','4444','male','yt_thumb.jpg','test4 ad','test4@gmail.com','6578904556','pending','requested',4),(5,'2024-05-05','sara','sara','female','Screenshot 2024-02-24 173341.png','ddefcd','dfgyh@rghyh','5678431235','approved','requested',5),(6,'2024-05-05','anu','anu','female','Screenshot 2024-02-26 160904.png','house_no3','ann123@dsefr','1234567898','approved','requested',6),(7,'2024-05-06','manu','manu','male','Screenshot 2024-04-24 113625.png','ddefcd','dfgyh@rg','1278431235','pending','requested',7);
/*!40000 ALTER TABLE `friend` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `like`
--

DROP TABLE IF EXISTS `like`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `like` (
  `lk_id` int(11) NOT NULL AUTO_INCREMENT,
  `u_id` int(11) NOT NULL,
  `p_id` int(11) NOT NULL,
  `like` varchar(50) NOT NULL,
  `date` date NOT NULL,
  `time` time(6) NOT NULL,
  PRIMARY KEY (`lk_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `like`
--

LOCK TABLES `like` WRITE;
/*!40000 ALTER TABLE `like` DISABLE KEYS */;
INSERT INTO `like` VALUES (1,6,2,'1','2024-05-30','16:28:53.510148');
/*!40000 ALTER TABLE `like` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `login`
--

DROP TABLE IF EXISTS `login`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `login` (
  `login_id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(25) NOT NULL,
  `password` varchar(25) NOT NULL,
  `type` varchar(50) NOT NULL,
  `u_id` int(11) NOT NULL,
  PRIMARY KEY (`login_id`)
) ENGINE=InnoDB AUTO_INCREMENT=61 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `login`
--

LOCK TABLES `login` WRITE;
/*!40000 ALTER TABLE `login` DISABLE KEYS */;
INSERT INTO `login` VALUES (1,'admin','admin','admin',0),(54,'a','a','user',1),(55,'b','b','user',2),(56,'c','c','user',3),(57,'d','d','user',4),(58,'sara','sara','user',5),(59,'anu','anu','user',6),(60,'manu','manu','user',7);
/*!40000 ALTER TABLE `login` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `post`
--

DROP TABLE IF EXISTS `post`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `post` (
  `p_id` int(11) NOT NULL AUTO_INCREMENT,
  `image` varchar(1000) NOT NULL,
  `share1` varchar(50) NOT NULL,
  `status` varchar(25) NOT NULL,
  `com` varchar(200) NOT NULL,
  `date` date NOT NULL,
  `time` time(6) NOT NULL,
  `u_id` int(11) NOT NULL,
  `type` varchar(45) NOT NULL,
  `no_of_like` int(11) NOT NULL,
  PRIMARY KEY (`p_id`),
  KEY `photos_u_id_46acc543_fk_user_u_id` (`u_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `post`
--

LOCK TABLES `post` WRITE;
/*!40000 ALTER TABLE `post` DISABLE KEYS */;
INSERT INTO `post` VALUES (1,'1 (1)_jhjonQT_vsRpWXI_mD86xuY.jpg','shared','pending','','2024-05-28','22:34:54.750296',2,'image',0),(2,'Screenshot 2024-02-26 160738.png','shared','liked','','2024-05-30','16:28:42.118933',6,'image',1);
/*!40000 ALTER TABLE `post` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `request`
--

DROP TABLE IF EXISTS `request`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `request` (
  `request_id` int(11) NOT NULL AUTO_INCREMENT,
  `f_id` int(11) NOT NULL,
  `u_id` int(11) NOT NULL,
  `status` varchar(45) NOT NULL,
  PRIMARY KEY (`request_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `request`
--

LOCK TABLES `request` WRITE;
/*!40000 ALTER TABLE `request` DISABLE KEYS */;
INSERT INTO `request` VALUES (1,2,1,'approved'),(2,3,1,'requested'),(3,2,3,'approved'),(4,1,1,'requested'),(5,2,5,'requested'),(6,5,6,'approved'),(7,6,5,'approved'),(8,1,6,'requested'),(9,7,7,'requested'),(10,4,6,'requested');
/*!40000 ALTER TABLE `request` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `share`
--

DROP TABLE IF EXISTS `share`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `share` (
  `sh_id` int(11) NOT NULL AUTO_INCREMENT,
  `u_id` int(11) NOT NULL,
  `p_id` int(11) NOT NULL,
  `date` date NOT NULL,
  `time` time(6) NOT NULL,
  `f_id` int(11) NOT NULL,
  PRIMARY KEY (`sh_id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `share`
--

LOCK TABLES `share` WRITE;
/*!40000 ALTER TABLE `share` DISABLE KEYS */;
INSERT INTO `share` VALUES (1,6,1,'2024-05-30','16:29:40.747604',6),(2,6,1,'2024-05-30','16:32:16.851234',2),(3,6,1,'2024-05-30','16:33:57.699988',2),(4,6,1,'2024-05-30','16:34:04.781817',2),(5,6,2,'2024-05-30','16:53:25.441881',2),(6,6,2,'2024-05-30','16:56:01.420464',2),(7,6,2,'2024-05-30','17:12:39.929399',5),(8,6,2,'2024-05-30','17:12:48.494631',2);
/*!40000 ALTER TABLE `share` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `u_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(25) NOT NULL,
  `password` varchar(50) NOT NULL,
  `gender` varchar(50) NOT NULL,
  `date_of_birth` date NOT NULL,
  `images` varchar(200) NOT NULL,
  `address` varchar(200) NOT NULL,
  `email` varchar(20) NOT NULL,
  `status` varchar(50) NOT NULL,
  `phone_no` varchar(45) NOT NULL,
  PRIMARY KEY (`u_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (1,'test1','12345','male','2024-05-28','bird.jpg','test1','aa@gmail.com','approved','9536045662'),(2,'test2','12345','male','2024-05-28','sc1.PNG','test2','test2@gmail.com','approved','2348976552'),(3,'test3','22222','male','2024-05-28','sc2.PNG','test3','test3@gmail.com','approved','6756476543'),(4,'test4','4444','male','2024-05-28','yt_thumb.jpg','test4 ad','test4@gmail.com','approved','6578904556'),(5,'sara','sara','female','2024-05-05','Screenshot 2024-02-24 173341.png','ddefcd','dfgyh@rghyh','approved','5678431235'),(6,'anu','anu','female','2024-05-05','Screenshot 2024-02-26 160904.png','house_no3','ann123@dsefr','approved','1234567898'),(7,'manu','manu','male','2024-05-06','Screenshot 2024-04-24 113625.png','ddefcd','dfgyh@rg','approved','1278431235');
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

-- Dump completed on 2024-05-30 17:29:34
