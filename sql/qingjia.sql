-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: localhost    Database: qingjia
-- ------------------------------------------------------
-- Server version	8.0.44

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
-- Current Database: `qingjia`
--

/*!40000 DROP DATABASE IF EXISTS `qingjia`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `qingjia` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `qingjia`;

--
-- Table structure for table `application_status`
--

DROP TABLE IF EXISTS `application_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `application_status` (
  `id` tinyint NOT NULL AUTO_INCREMENT,
  `applicationResult` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `application_status`
--

LOCK TABLES `application_status` WRITE;
/*!40000 ALTER TABLE `application_status` DISABLE KEYS */;
INSERT INTO `application_status` VALUES (1,'待审批'),(2,'班主任审批通过'),(3,'辅导员审批通过'),(4,'审批通过'),(5,'审批未通过'),(6,'结束');
/*!40000 ALTER TABLE `application_status` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `aprove_type`
--

DROP TABLE IF EXISTS `aprove_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `aprove_type` (
  `id` int NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aprove_type`
--

LOCK TABLES `aprove_type` WRITE;
/*!40000 ALTER TABLE `aprove_type` DISABLE KEYS */;
INSERT INTO `aprove_type` VALUES (1,'同意'),(2,'不同意');
/*!40000 ALTER TABLE `aprove_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `class`
--

DROP TABLE IF EXISTS `class`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `class` (
  `id` int NOT NULL AUTO_INCREMENT,
  `num` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `gradeId` int DEFAULT NULL,
  `belongToCollegeId` int NOT NULL,
  `banZhuRenId` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `class`
--

LOCK TABLES `class` WRITE;
/*!40000 ALTER TABLE `class` DISABLE KEYS */;
INSERT INTO `class` VALUES (1,'03202003',2,3,1),(2,'03202004',2,3,1),(3,'03190401',1,3,2),(4,'03200415',2,3,3),(5,'0219401',1,2,3),(6,'02200419',2,2,2);
/*!40000 ALTER TABLE `class` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `class_view`
--

DROP TABLE IF EXISTS `class_view`;
/*!50001 DROP VIEW IF EXISTS `class_view`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `class_view` AS SELECT 
 1 AS `id`,
 1 AS `num`,
 1 AS `gradeId`,
 1 AS `belongToCollegeId`,
 1 AS `banZhuRenId`,
 1 AS `grade`,
 1 AS `collegeName`,
 1 AS `teacherName`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `college`
--

DROP TABLE IF EXISTS `college`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `college` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `num` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `tel` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `college`
--

LOCK TABLES `college` WRITE;
/*!40000 ALTER TABLE `college` DISABLE KEYS */;
INSERT INTO `college` VALUES (1,'文学传媒学院','01',NULL),(2,'理学院','02',NULL),(3,'信息工程学院','03','0718 - 8437432'),(5,'化学与环境学院','04',NULL);
/*!40000 ALTER TABLE `college` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `grade`
--

DROP TABLE IF EXISTS `grade`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `grade` (
  `id` int NOT NULL AUTO_INCREMENT,
  `grade` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `grade`
--

LOCK TABLES `grade` WRITE;
/*!40000 ALTER TABLE `grade` DISABLE KEYS */;
INSERT INTO `grade` VALUES (1,2019),(2,2020),(3,2021),(4,2022),(5,2023);
/*!40000 ALTER TABLE `grade` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `leave_application`
--

DROP TABLE IF EXISTS `leave_application`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `leave_application` (
  `id` int NOT NULL AUTO_INCREMENT,
  `studentId` int DEFAULT NULL,
  `type` tinyint DEFAULT NULL,
  `path` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `reason` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `begintime` datetime DEFAULT NULL,
  `endtime` datetime DEFAULT NULL,
  `status` tinyint DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `leave_application`
--

LOCK TABLES `leave_application` WRITE;
/*!40000 ALTER TABLE `leave_application` DISABLE KEYS */;
INSERT INTO `leave_application` VALUES (1,1,2,'学校到舞阳坝','购物','2021-06-13 11:04:30','2021-06-13 15:04:30',1),(2,1,3,'学校到土桥坝','逛街','2021-06-13 14:04:30','2021-06-13 19:04:30',1),(3,1,1,'学校到舞阳坝','购物','2021-06-15 12:29:47','2021-06-15 16:29:47',1),(4,1,2,'学校到舞阳坝','逛街','2021-06-15 12:30:07','2021-06-15 18:30:07',1),(5,1,3,'学校到舞阳坝','购物','2021-06-15 12:30:34','2021-06-15 18:30:34',1),(6,1,4,'学校到土桥坝','购物','2021-06-15 12:30:51','2021-06-15 16:30:51',3);
/*!40000 ALTER TABLE `leave_application` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `leave_application_shen_pi`
--

DROP TABLE IF EXISTS `leave_application_shen_pi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `leave_application_shen_pi` (
  `id` int NOT NULL AUTO_INCREMENT,
  `applicationId` int DEFAULT NULL,
  `teacherId` int DEFAULT NULL,
  `result` tinyint DEFAULT NULL,
  `opinion` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `leave_application_shen_pi`
--

LOCK TABLES `leave_application_shen_pi` WRITE;
/*!40000 ALTER TABLE `leave_application_shen_pi` DISABLE KEYS */;
INSERT INTO `leave_application_shen_pi` VALUES (1,2,2,1,'				同意	'),(2,1,2,1,'				同意	'),(3,2,6,1,'				同意	'),(4,1,6,1,'					同意'),(5,2,5,1,'					同意'),(6,6,2,1,'同意'),(7,5,2,1,'同意			'),(8,4,2,1,'同意'),(9,3,2,1,'同意	'),(10,6,6,2,'就是不同意			'),(11,5,6,1,'同意'),(12,4,6,1,'同意'),(13,6,2,1,'					'),(14,6,6,1,'					');
/*!40000 ALTER TABLE `leave_application_shen_pi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `leave_application_shen_pi_view`
--

DROP TABLE IF EXISTS `leave_application_shen_pi_view`;
/*!50001 DROP VIEW IF EXISTS `leave_application_shen_pi_view`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `leave_application_shen_pi_view` AS SELECT 
 1 AS `id`,
 1 AS `applicationId`,
 1 AS `teacherId`,
 1 AS `result`,
 1 AS `opinion`,
 1 AS `teacherName`,
 1 AS `aproveTypeName`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `leave_application_type`
--

DROP TABLE IF EXISTS `leave_application_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `leave_application_type` (
  `id` tinyint NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `leave_application_type`
--

LOCK TABLES `leave_application_type` WRITE;
/*!40000 ALTER TABLE `leave_application_type` DISABLE KEYS */;
INSERT INTO `leave_application_type` VALUES (1,'一天以内'),(2,'一天以外三天以内'),(3,'三天以外'),(4,'出恩施州');
/*!40000 ALTER TABLE `leave_application_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `leave_application_view`
--

DROP TABLE IF EXISTS `leave_application_view`;
/*!50001 DROP VIEW IF EXISTS `leave_application_view`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `leave_application_view` AS SELECT 
 1 AS `id`,
 1 AS `studentId`,
 1 AS `type`,
 1 AS `path`,
 1 AS `reason`,
 1 AS `begintime`,
 1 AS `endtime`,
 1 AS `status`,
 1 AS `studentName`,
 1 AS `num`,
 1 AS `typeName`,
 1 AS `statusName`,
 1 AS `classId`,
 1 AS `belongToCollegeId`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `menu`
--

DROP TABLE IF EXISTS `menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menu` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `permission` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `pid` int DEFAULT NULL,
  `pids` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `url` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=44 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu`
--

LOCK TABLES `menu` WRITE;
/*!40000 ALTER TABLE `menu` DISABLE KEYS */;
INSERT INTO `menu` VALUES (1,'基础信息','baseinfo',0,NULL,NULL),(2,'学院管理','baseinfo.college',1,NULL,NULL),(3,'查询学院','baseinfo.college.query',2,NULL,NULL),(4,'添加学院','baseinfo.college.add',2,'',NULL),(5,'修改学院','baseinfo.college.update',2,NULL,NULL),(6,'学院详情','baseinfo.college.detal',2,NULL,NULL),(7,'班级管理','baseinfo.class',1,NULL,NULL),(8,'查询班级','baseinfo.class.query',7,NULL,NULL),(9,'添加班级','baseinfo.class.add',7,NULL,NULL),(10,'修改班级','baseinfo.class.update',7,NULL,NULL),(11,'班级详情','baseinfo.class.detail',7,NULL,NULL),(12,'学生管理','baseinfo.student',1,NULL,NULL),(13,'查询学生','baseinfo.student.query',12,NULL,NULL),(14,'添加学生','baseinfo.student.add',12,NULL,NULL),(15,'修改学生','baseinfo.student.update',12,NULL,NULL),(16,'学生详情','baseinfo.student.detail',12,NULL,NULL),(17,'修改学生密码','baseinfo.student.updatepassword',12,NULL,NULL),(18,'教师管理','baseinfo.teacher',1,'',NULL),(19,'查询教师','baseinfo.teacher.qurey',18,NULL,NULL),(20,'添加教师','baseinfo.teacher.add',18,'',NULL),(21,'修改教师','baseinfo.teacher.update',18,'',NULL),(22,'教师详情','baseinfo.teacher.datail',18,'',NULL),(23,'修改教师密码','baseinfo.teacher.updatepassword',18,'',NULL),(24,'请假管理','applicaton',0,NULL,NULL),(25,'我的申请','applicaton.myapplication',24,'',NULL),(26,'请假查询','applicaton.myapplication.query',25,NULL,NULL),(27,'添加请假','applicaton.myapplication.add',25,'',NULL),(28,'修改请假','applicaton.myapplication.update',25,NULL,NULL),(29,'请假详情','applicaton.myapplication.detail',25,NULL,NULL),(30,'班主任审批','applicaton.banzhurenshenpi',24,NULL,NULL),(31,'辅导员审批','applicaton.fudaoyuanshenpi',24,NULL,NULL),(32,'院领导审批','applicaton.yuanlingdaoshenpi',24,NULL,NULL),(33,'销假处理','applicaton.xiaojia',24,NULL,NULL),(34,'系统管理','system',0,'',NULL),(35,'角色管理','system.role',34,'',NULL),(36,'查询角色','system.role.query',35,NULL,NULL),(37,'添加角色','system.role.add',35,NULL,NULL),(38,'修改角色','system.role.update',35,NULL,NULL),(39,'角色详情','system.role.detail',35,NULL,NULL),(40,'角色权限','system.role.menu',35,NULL,NULL),(41,'指定班主任','baseinfo.class.banzhuren',7,NULL,NULL),(42,'角色授权','system.role.delete',35,NULL,NULL),(43,'请假审批','applicaton.shenpi',24,NULL,NULL);
/*!40000 ALTER TABLE `menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu_type`
--

DROP TABLE IF EXISTS `menu_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menu_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu_type`
--

LOCK TABLES `menu_type` WRITE;
/*!40000 ALTER TABLE `menu_type` DISABLE KEYS */;
INSERT INTO `menu_type` VALUES (1,'模块'),(2,'菜单项'),(3,'按钮');
/*!40000 ALTER TABLE `menu_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role`
--

DROP TABLE IF EXISTS `role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `remark` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `eareType` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role`
--

LOCK TABLES `role` WRITE;
/*!40000 ALTER TABLE `role` DISABLE KEYS */;
INSERT INTO `role` VALUES (1,'student','学生角色',1),(2,'banzhuren','班主任',2),(3,'fudaoyuan','辅导员',3),(4,'lingdao','学院领导',3),(5,'system','系统管理员',4),(7,'supAdim','超级管理员',4);
/*!40000 ALTER TABLE `role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role_menu`
--

DROP TABLE IF EXISTS `role_menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role_menu` (
  `roleId` int DEFAULT NULL,
  `menuId` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role_menu`
--

LOCK TABLES `role_menu` WRITE;
/*!40000 ALTER TABLE `role_menu` DISABLE KEYS */;
INSERT INTO `role_menu` VALUES (6,1),(6,2),(6,3),(6,4),(6,5),(6,6),(6,7),(6,8),(6,9),(6,10),(6,11),(6,12),(6,13),(6,14),(6,15),(6,16),(6,17),(6,18),(6,24),(6,30),(6,31),(6,32),(6,33),(6,34),(6,35),(6,37),(7,1),(7,2),(7,3),(7,4),(7,5),(7,6),(7,7),(7,8),(7,9),(7,10),(7,11),(7,12),(7,13),(7,14),(7,15),(7,16),(7,17),(7,18),(7,24),(7,25),(7,26),(7,27),(7,28),(7,29),(7,30),(7,31),(7,32),(7,33),(7,34),(7,35),(7,36),(7,37),(7,38),(7,39),(7,40),(5,1),(5,2),(5,3),(5,4),(5,5),(5,6),(5,7),(5,8),(5,9),(5,10),(5,11),(5,41),(5,12),(5,13),(5,14),(5,15),(5,16),(5,17),(5,18),(5,19),(5,20),(5,21),(5,22),(5,23),(5,34),(5,35),(5,36),(5,37),(5,38),(5,39),(5,40),(5,42),(1,1),(1,2),(1,3),(1,6),(1,7),(1,8),(1,12),(1,13),(1,24),(1,25),(1,26),(1,27),(1,28),(1,29),(1,33),(2,1),(2,2),(2,3),(2,6),(2,7),(2,8),(2,11),(2,12),(2,13),(2,14),(2,15),(2,16),(2,17),(2,18),(2,19),(2,22),(2,24),(2,30),(2,33),(2,43),(3,1),(3,2),(3,3),(3,6),(3,7),(3,8),(3,9),(3,10),(3,11),(3,41),(3,12),(3,13),(3,14),(3,15),(3,16),(3,17),(3,18),(3,19),(3,22),(3,24),(3,31),(3,33),(3,43),(4,1),(4,2),(4,3),(4,5),(4,6),(4,7),(4,8),(4,9),(4,10),(4,11),(4,41),(4,12),(4,13),(4,14),(4,15),(4,16),(4,17),(4,18),(4,19),(4,20),(4,21),(4,22),(4,23),(4,24),(4,32),(4,33),(4,43);
/*!40000 ALTER TABLE `role_menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role_type`
--

DROP TABLE IF EXISTS `role_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role_type` (
  `id` tinyint NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role_type`
--

LOCK TABLES `role_type` WRITE;
/*!40000 ALTER TABLE `role_type` DISABLE KEYS */;
INSERT INTO `role_type` VALUES (1,'个人'),(2,'班级'),(3,'学院'),(4,'系统');
/*!40000 ALTER TABLE `role_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sex_type`
--

DROP TABLE IF EXISTS `sex_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sex_type` (
  `id` tinyint NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sex_type`
--

LOCK TABLES `sex_type` WRITE;
/*!40000 ALTER TABLE `sex_type` DISABLE KEYS */;
INSERT INTO `sex_type` VALUES (1,'男'),(2,'女'),(3,'未知');
/*!40000 ALTER TABLE `sex_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student`
--

DROP TABLE IF EXISTS `student`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `num` varchar(12) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `password` char(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `classId` int DEFAULT NULL,
  `sex` tinyint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `num` (`num`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student`
--

LOCK TABLES `student` WRITE;
/*!40000 ALTER TABLE `student` DISABLE KEYS */;
INSERT INTO `student` VALUES (1,'西门吹雪','031941501','123456',3,1),(2,'东方不败','0320041501','123456',4,1),(3,'任盈盈','021940101','123456',5,2),(4,'中原一点红','0220041902','0220041902',6,1),(5,'江小鱼','0220041903','0220041903',6,1),(17,'佛丹斯科','0220041904','0220041904',6,2),(18,'竹下登','0220041905','0220041905',6,1),(19,'奥巴马','0320041509','0220041906',4,2),(20,'特朗普','0220041907','0220041907',6,1),(21,'拜登','0220041908','0220041908',6,1),(22,'向顶天','0220041910','0220041910',6,1),(23,'张三丰','0220041911','0220041911',6,1),(24,'杨不悔','0220041912','0220041912',6,1);
/*!40000 ALTER TABLE `student` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `student_view`
--

DROP TABLE IF EXISTS `student_view`;
/*!50001 DROP VIEW IF EXISTS `student_view`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `student_view` AS SELECT 
 1 AS `id`,
 1 AS `name`,
 1 AS `num`,
 1 AS `classId`,
 1 AS `sex`,
 1 AS `classNum`,
 1 AS `sexName`,
 1 AS `belongToCollegeId`,
 1 AS `gradeId`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `teacher`
--

DROP TABLE IF EXISTS `teacher`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `teacher` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `num` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `password` char(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `collegeId` int DEFAULT NULL,
  `phone` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `teacher`
--

LOCK TABLES `teacher` WRITE;
/*!40000 ALTER TABLE `teacher` DISABLE KEYS */;
INSERT INTO `teacher` VALUES (1,'陶勇','1997012','123456',3,'18088889999'),(2,'贺刚','1997013','123456',3,NULL),(3,'陶子','2019013','123456',2,'1234567890'),(4,'西门吹雪','2021018','2021018',3,'15688889999'),(5,'花满楼','2021019','2021019',3,'13499998888'),(6,'叶孤城','2021020','2021020',3,'183333344444');
/*!40000 ALTER TABLE `teacher` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `teacher_view`
--

DROP TABLE IF EXISTS `teacher_view`;
/*!50001 DROP VIEW IF EXISTS `teacher_view`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `teacher_view` AS SELECT 
 1 AS `id`,
 1 AS `name`,
 1 AS `num`,
 1 AS `password`,
 1 AS `collegeId`,
 1 AS `phone`,
 1 AS `collegeName`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `user_role`
--

DROP TABLE IF EXISTS `user_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_role` (
  `userid` int DEFAULT NULL,
  `roleid` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_role`
--

LOCK TABLES `user_role` WRITE;
/*!40000 ALTER TABLE `user_role` DISABLE KEYS */;
INSERT INTO `user_role` VALUES (1,2),(1,3),(1,4),(1,5),(2,2),(6,3),(5,4);
/*!40000 ALTER TABLE `user_role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_token`
--

DROP TABLE IF EXISTS `user_token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_token` (
  `userId` int DEFAULT NULL,
  `userType` tinyint DEFAULT NULL,
  `token` varchar(255) DEFAULT NULL,
  `expire_time` datetime DEFAULT NULL,
  `update_time` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_token`
--

LOCK TABLES `user_token` WRITE;
/*!40000 ALTER TABLE `user_token` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'qingjia'
--

--
-- Dumping routines for database 'qingjia'
--

--
-- Current Database: `qingjia`
--

USE `qingjia`;

--
-- Final view structure for view `class_view`
--

/*!50001 DROP VIEW IF EXISTS `class_view`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY DEFINER */
/*!50001 VIEW `class_view` AS select `class`.`id` AS `id`,`class`.`num` AS `num`,`class`.`gradeId` AS `gradeId`,`class`.`belongToCollegeId` AS `belongToCollegeId`,`class`.`banZhuRenId` AS `banZhuRenId`,`grade`.`grade` AS `grade`,`college`.`name` AS `collegeName`,`teacher`.`name` AS `teacherName` from (((`class` left join `grade` on((`class`.`gradeId` = `grade`.`id`))) left join `college` on((`class`.`belongToCollegeId` = `college`.`id`))) left join `teacher` on((`class`.`banZhuRenId` = `teacher`.`id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `leave_application_shen_pi_view`
--

/*!50001 DROP VIEW IF EXISTS `leave_application_shen_pi_view`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY DEFINER */
/*!50001 VIEW `leave_application_shen_pi_view` AS select `leave_application_shen_pi`.`id` AS `id`,`leave_application_shen_pi`.`applicationId` AS `applicationId`,`leave_application_shen_pi`.`teacherId` AS `teacherId`,`leave_application_shen_pi`.`result` AS `result`,`leave_application_shen_pi`.`opinion` AS `opinion`,`teacher`.`name` AS `teacherName`,`aprove_type`.`name` AS `aproveTypeName` from ((`leave_application_shen_pi` join `aprove_type` on((`leave_application_shen_pi`.`result` = `aprove_type`.`id`))) join `teacher` on((`leave_application_shen_pi`.`teacherId` = `teacher`.`id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `leave_application_view`
--

/*!50001 DROP VIEW IF EXISTS `leave_application_view`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY DEFINER */
/*!50001 VIEW `leave_application_view` AS select `leave_application`.`id` AS `id`,`leave_application`.`studentId` AS `studentId`,`leave_application`.`type` AS `type`,`leave_application`.`path` AS `path`,`leave_application`.`reason` AS `reason`,`leave_application`.`begintime` AS `begintime`,`leave_application`.`endtime` AS `endtime`,`leave_application`.`status` AS `status`,`student`.`name` AS `studentName`,`student`.`num` AS `num`,`leave_application_type`.`name` AS `typeName`,`application_status`.`applicationResult` AS `statusName`,`student`.`classId` AS `classId`,`class`.`belongToCollegeId` AS `belongToCollegeId` from ((((`leave_application` join `student` on((`leave_application`.`studentId` = `student`.`id`))) join `leave_application_type` on((`leave_application`.`type` = `leave_application_type`.`id`))) join `application_status` on((`leave_application`.`status` = `application_status`.`id`))) join `class` on((`student`.`classId` = `class`.`id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `student_view`
--

/*!50001 DROP VIEW IF EXISTS `student_view`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY DEFINER */
/*!50001 VIEW `student_view` AS select `student`.`id` AS `id`,`student`.`name` AS `name`,`student`.`num` AS `num`,`student`.`classId` AS `classId`,`student`.`sex` AS `sex`,`class`.`num` AS `classNum`,`sex_type`.`name` AS `sexName`,`class`.`belongToCollegeId` AS `belongToCollegeId`,`class`.`gradeId` AS `gradeId` from ((`student` left join `class` on((`student`.`classId` = `class`.`id`))) join `sex_type` on((`student`.`sex` = `sex_type`.`id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `teacher_view`
--

/*!50001 DROP VIEW IF EXISTS `teacher_view`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY DEFINER */
/*!50001 VIEW `teacher_view` AS select `teacher`.`id` AS `id`,`teacher`.`name` AS `name`,`teacher`.`num` AS `num`,`teacher`.`password` AS `password`,`teacher`.`collegeId` AS `collegeId`,`teacher`.`phone` AS `phone`,`college`.`name` AS `collegeName` from (`teacher` left join `college` on((`teacher`.`collegeId` = `college`.`id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-24 12:06:23
