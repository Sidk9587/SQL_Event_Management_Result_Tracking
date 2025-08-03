CREATE DATABASE  IF NOT EXISTS `college_event_mgmt` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `college_event_mgmt`;
-- MySQL dump 10.13  Distrib 8.0.38, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: college_event_mgmt
-- ------------------------------------------------------
-- Server version	8.0.39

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
-- Temporary view structure for view `view_event_winners`
--

DROP TABLE IF EXISTS `view_event_winners`;
/*!50001 DROP VIEW IF EXISTS `view_event_winners`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `view_event_winners` AS SELECT 
 1 AS `event_name`,
 1 AS `winner_name`,
 1 AS `average_score`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `view_event_participants`
--

DROP TABLE IF EXISTS `view_event_participants`;
/*!50001 DROP VIEW IF EXISTS `view_event_participants`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `view_event_participants` AS SELECT 
 1 AS `participant_id`,
 1 AS `student_name`,
 1 AS `event_name`,
 1 AS `event_date`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `view_judge_scores`
--

DROP TABLE IF EXISTS `view_judge_scores`;
/*!50001 DROP VIEW IF EXISTS `view_judge_scores`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `view_judge_scores` AS SELECT 
 1 AS `judge_name`,
 1 AS `event_name`,
 1 AS `student_name`,
 1 AS `score`*/;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `view_event_winners`
--

/*!50001 DROP VIEW IF EXISTS `view_event_winners`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `view_event_winners` AS select `e`.`name` AS `event_name`,`s`.`name` AS `winner_name`,`r`.`average_score` AS `average_score` from (((`results` `r` join `event_participants` `ep` on((`r`.`participant_id` = `ep`.`participant_id`))) join `students` `s` on((`ep`.`student_id` = `s`.`student_id`))) join `events` `e` on((`r`.`event_id` = `e`.`event_id`))) where (`r`.`position` = 1) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `view_event_participants`
--

/*!50001 DROP VIEW IF EXISTS `view_event_participants`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `view_event_participants` AS select `ep`.`participant_id` AS `participant_id`,`s`.`name` AS `student_name`,`e`.`name` AS `event_name`,`e`.`event_date` AS `event_date` from ((`event_participants` `ep` join `students` `s` on((`ep`.`student_id` = `s`.`student_id`))) join `events` `e` on((`ep`.`event_id` = `e`.`event_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `view_judge_scores`
--

/*!50001 DROP VIEW IF EXISTS `view_judge_scores`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `view_judge_scores` AS select `j`.`name` AS `judge_name`,`e`.`name` AS `event_name`,`s`.`name` AS `student_name`,`sc`.`score` AS `score` from ((((`scores` `sc` join `judges` `j` on((`sc`.`judge_id` = `j`.`judge_id`))) join `event_participants` `ep` on((`sc`.`participant_id` = `ep`.`participant_id`))) join `students` `s` on((`ep`.`student_id` = `s`.`student_id`))) join `events` `e` on((`ep`.`event_id` = `e`.`event_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Dumping routines for database 'college_event_mgmt'
--
/*!50003 DROP PROCEDURE IF EXISTS `calculate_event_results` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `calculate_event_results`(IN input_event_id INT)
BEGIN
    -- Delete old results if they exist
    DELETE FROM results WHERE event_id = input_event_id;

    -- Insert new results
    INSERT INTO results (event_id, participant_id, average_score, position)
    SELECT 
        ep.event_id,
        ep.participant_id,
        AVG(s.score) AS average_score,
        RANK() OVER (ORDER BY AVG(s.score) DESC) AS position
    FROM 
        event_participants ep
        JOIN scores s ON ep.participant_id = s.participant_id
    WHERE 
        ep.event_id = input_event_id
    GROUP BY ep.participant_id;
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

-- Dump completed on 2025-08-04  1:29:12
