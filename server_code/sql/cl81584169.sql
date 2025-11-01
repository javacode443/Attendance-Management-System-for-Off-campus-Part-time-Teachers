-- MySQL dump 10.13  Distrib 5.7.31, for Linux (x86_64)
--
-- Host: localhost    Database: cl81584169
-- ------------------------------------------------------
-- Server version	5.7.31

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `cl81584169`
--

/*!40000 DROP DATABASE IF EXISTS `cl81584169`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `cl81584169` /*!40100 DEFAULT CHARACTER SET utf8mb4 */;

USE `cl81584169`;

--
-- Table structure for table `config`
--

DROP TABLE IF EXISTS `config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `config` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) NOT NULL COMMENT '配置参数名称',
  `value` varchar(100) DEFAULT NULL COMMENT '配置参数值',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8 COMMENT='配置文件';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config`
--

LOCK TABLES `config` WRITE;
/*!40000 ALTER TABLE `config` DISABLE KEYS */;
INSERT INTO `config` VALUES (1,'swiper1','file/swiperPicture1.jpg'),(2,'swiper2','file/swiperPicture2.jpg'),(3,'swiper3','file/swiperPicture3.jpg'),(7,'APIKey','ihML0NfEM0jokUAuBD9tbYtW'),(8,'SecretKey','WK2bRUFf2uNe3oEoQXULpi8Y37aCvFdD');
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jiaoshi`
--

DROP TABLE IF EXISTS `jiaoshi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jiaoshi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `jiaoshigonghao` varchar(200) NOT NULL COMMENT '教师工号',
  `jiaoshimima` varchar(200) NOT NULL COMMENT '教师密码',
  `jiaoshixingming` varchar(200) NOT NULL COMMENT '教师姓名',
  `touxiang` longtext COMMENT '头像',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  `lianxidianhua` varchar(200) NOT NULL COMMENT '联系电话',
  `fuzebanji` varchar(200) DEFAULT NULL COMMENT '负责班级',
  PRIMARY KEY (`id`),
  UNIQUE KEY `jiaoshigonghao` (`jiaoshigonghao`)
) ENGINE=InnoDB AUTO_INCREMENT=1710060092013 DEFAULT CHARSET=utf8 COMMENT='教师';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jiaoshi`
--

LOCK TABLES `jiaoshi` WRITE;
/*!40000 ALTER TABLE `jiaoshi` DISABLE KEYS */;
INSERT INTO `jiaoshi` VALUES (31,'2024-03-10 08:38:23','教师工号1','123456','教师姓名1','file/jiaoshiTouxiang1.jpg','男','19819881111','负责班级1'),(32,'2024-03-10 08:38:23','教师工号2','123456','教师姓名2','file/jiaoshiTouxiang2.jpg','男','19819881112','负责班级2'),(33,'2024-03-10 08:38:23','教师工号3','123456','教师姓名3','file/jiaoshiTouxiang3.jpg','男','19819881113','负责班级3'),(34,'2024-03-10 08:38:23','教师工号4','123456','教师姓名4','file/jiaoshiTouxiang4.jpg','男','19819881114','负责班级4'),(35,'2024-03-10 08:38:23','教师工号5','123456','教师姓名5','file/jiaoshiTouxiang5.jpg','男','19819881115','负责班级5'),(36,'2024-03-10 08:38:23','教师工号6','123456','教师姓名6','file/jiaoshiTouxiang6.jpg','男','19819881116','负责班级6'),(1710060092012,'2024-03-10 08:41:32','2','2','体育陈老师','file/1710060082465.jpg','男','13622224445','一年级101班');
/*!40000 ALTER TABLE `jiaoshi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kaoqinbiao`
--

DROP TABLE IF EXISTS `kaoqinbiao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `kaoqinbiao` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `jiaoshigonghao` varchar(200) DEFAULT NULL COMMENT '教师工号',
  `jiaoshixingming` varchar(200) DEFAULT NULL COMMENT '教师姓名',
  `fuzebanji` varchar(200) DEFAULT NULL COMMENT '负责班级',
  `touxiang` longtext COMMENT '头像',
  `kechengmingcheng` varchar(200) DEFAULT NULL COMMENT '课程名称',
  `shangkeshijian` datetime DEFAULT NULL COMMENT '上课时间',
  `qiandaoshijian` datetime DEFAULT NULL COMMENT '签到时间',
  `qiandaozhuangtai` varchar(200) DEFAULT NULL COMMENT '签到状态',
  `sfsh` varchar(200) DEFAULT NULL COMMENT '是否审核',
  `shhf` longtext COMMENT '回复内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1710060127095 DEFAULT CHARSET=utf8 COMMENT='考勤表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kaoqinbiao`
--

LOCK TABLES `kaoqinbiao` WRITE;
/*!40000 ALTER TABLE `kaoqinbiao` DISABLE KEYS */;
INSERT INTO `kaoqinbiao` VALUES (41,'2024-03-10 08:38:23','教师工号1','教师姓名1','负责班级1','file/kaoqinbiaoTouxiang1.jpg,file/kaoqinbiaoTouxiang2.jpg,file/kaoqinbiaoTouxiang3.jpg','课程名称1','2024-03-10 16:38:23','2024-03-10 16:38:23','正常签到','是',''),(42,'2024-03-10 08:38:23','教师工号2','教师姓名2','负责班级2','file/kaoqinbiaoTouxiang2.jpg,file/kaoqinbiaoTouxiang3.jpg,file/kaoqinbiaoTouxiang4.jpg','课程名称2','2024-03-10 16:38:23','2024-03-10 16:38:23','正常签到','是',''),(43,'2024-03-10 08:38:23','教师工号3','教师姓名3','负责班级3','file/kaoqinbiaoTouxiang3.jpg,file/kaoqinbiaoTouxiang4.jpg,file/kaoqinbiaoTouxiang5.jpg','课程名称3','2024-03-10 16:38:23','2024-03-10 16:38:23','正常签到','是',''),(44,'2024-03-10 08:38:23','教师工号4','教师姓名4','负责班级4','file/kaoqinbiaoTouxiang4.jpg,file/kaoqinbiaoTouxiang5.jpg,file/kaoqinbiaoTouxiang6.jpg','课程名称4','2024-03-10 16:38:23','2024-03-10 16:38:23','正常签到','是',''),(45,'2024-03-10 08:38:23','教师工号5','教师姓名5','负责班级5','file/kaoqinbiaoTouxiang5.jpg,file/kaoqinbiaoTouxiang6.jpg,file/kaoqinbiaoTouxiang7.jpg','课程名称5','2024-03-10 16:38:23','2024-03-10 16:38:23','正常签到','是',''),(46,'2024-03-10 08:38:23','教师工号6','教师姓名6','负责班级6','file/kaoqinbiaoTouxiang6.jpg,file/kaoqinbiaoTouxiang7.jpg,file/kaoqinbiaoTouxiang8.jpg','课程名称6','2024-03-10 16:38:23','2024-03-10 16:38:23','正常签到','是',''),(1710060127094,'2024-03-10 08:42:06','2','体育陈老师','一年级101班','file/1710060082465.jpg','体育课','2024-03-10 16:44:38','2024-03-10 16:41:28','正常签到','是','审核正常签到');
/*!40000 ALTER TABLE `kaoqinbiao` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu`
--

DROP TABLE IF EXISTS `menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `menu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `menujson` longtext COMMENT '菜单',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='菜单';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu`
--

LOCK TABLES `menu` WRITE;
/*!40000 ALTER TABLE `menu` DISABLE KEYS */;
INSERT INTO `menu` VALUES (1,'2024-03-10 08:38:23','[{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-present\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"教师\",\"menuJump\":\"列表\",\"tableName\":\"jiaoshi\"}],\"fontClass\":\"icon-user1\",\"menu\":\"教师管理\",\"unicode\":\"&#xef97;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-list\",\"buttons\":[\"查看\",\"审核\",\"考勤统计\",\"首页总数\",\"首页统计\",\"删除\",\"修改\"],\"menu\":\"考勤表\",\"menuJump\":\"列表\",\"tableName\":\"kaoqinbiao\"}],\"fontClass\":\"icon-common41\",\"menu\":\"考勤表管理\",\"unicode\":\"&#xeede;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-album\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"管理员\",\"menuJump\":\"列表\",\"tableName\":\"users\"}],\"fontClass\":\"icon-common8\",\"menu\":\"管理员管理\",\"unicode\":\"&#xedb6;\"}],\"frontMenu\":[],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"roleName\":\"管理员\",\"tableName\":\"users\"},{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-list\",\"buttons\":[\"查看\",\"新增\"],\"menu\":\"考勤表\",\"menuJump\":\"列表\",\"tableName\":\"kaoqinbiao\"}],\"fontClass\":\"icon-common41\",\"menu\":\"考勤表管理\",\"unicode\":\"&#xeede;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-present\",\"buttons\":[\"查看\"],\"menu\":\"教师\",\"menuJump\":\"列表\",\"tableName\":\"jiaoshi\"}],\"fontClass\":\"icon-user1\",\"menu\":\"教师管理\",\"unicode\":\"&#xef97;\"}],\"frontMenu\":[],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"是\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"roleName\":\"教师\",\"tableName\":\"jiaoshi\"}]');
/*!40000 ALTER TABLE `menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `token`
--

DROP TABLE IF EXISTS `token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `token` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `username` varchar(100) NOT NULL COMMENT '用户名',
  `tablename` varchar(100) DEFAULT NULL COMMENT '表名',
  `role` varchar(100) DEFAULT NULL COMMENT '角色',
  `token` varchar(200) NOT NULL COMMENT '密码',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  `expiratedtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '过期时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8 COMMENT='token表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `token`
--

LOCK TABLES `token` WRITE;
/*!40000 ALTER TABLE `token` DISABLE KEYS */;
INSERT INTO `token` VALUES (1,1710060092012,'2','jiaoshi','教师','0m9lssm6qcnamju0sk1lctrm50lauyum','2024-03-10 08:41:41','2024-03-10 09:43:38'),(2,1,'admin','users','管理员','fqaxua0jzo3n8bgw4d2tys91e1yhyo5r','2024-03-10 08:42:26','2024-03-10 09:42:27');
/*!40000 ALTER TABLE `token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `username` varchar(200) NOT NULL COMMENT '用户名',
  `password` varchar(200) NOT NULL COMMENT '密码',
  `role` varchar(200) DEFAULT NULL COMMENT '角色',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='管理员';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'2024-03-10 08:38:23','admin','admin','管理员');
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

-- Dump completed on 2024-03-10 18:54:02
