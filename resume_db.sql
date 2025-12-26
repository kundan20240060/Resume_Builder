-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Dec 26, 2025 at 10:25 AM
-- Server version: 8.3.0
-- PHP Version: 8.2.18

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `resume_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
CREATE TABLE IF NOT EXISTS `categories` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `status` int DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `category_types`
--

DROP TABLE IF EXISTS `category_types`;
CREATE TABLE IF NOT EXISTS `category_types` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `status` smallint DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `category_types`
--

INSERT INTO `category_types` (`id`, `name`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Web Development', 1, '2025-11-07 10:30:57', '2025-11-07 10:30:57', NULL),
(2, 'SEO', 1, '2025-11-07 10:31:03', '2025-11-07 10:31:03', NULL),
(3, 'Marketing', 1, '2025-11-07 10:31:12', '2025-11-07 10:31:12', NULL),
(4, 'MLM', 1, '2025-11-07 10:31:27', '2025-11-07 10:31:27', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `designation_types`
--

DROP TABLE IF EXISTS `designation_types`;
CREATE TABLE IF NOT EXISTS `designation_types` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `status` smallint DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `designation_types`
--

INSERT INTO `designation_types` (`id`, `name`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Softwate Developer', 1, '2025-11-07 10:31:45', '2025-11-07 10:31:45', NULL),
(2, 'Tester', 1, '2025-11-07 10:31:51', '2025-11-07 10:31:51', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `education_types`
--

DROP TABLE IF EXISTS `education_types`;
CREATE TABLE IF NOT EXISTS `education_types` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `status` smallint DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `education_types`
--

INSERT INTO `education_types` (`id`, `name`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, '10th', 1, '2025-11-07 10:37:38', '2025-11-07 10:37:38', NULL),
(2, '12th', 1, '2025-11-07 10:37:43', '2025-11-07 10:37:43', NULL),
(3, 'BCA', 1, '2025-11-07 10:37:50', '2025-11-07 10:37:50', NULL),
(4, 'B.Tech', 1, '2025-11-07 10:37:57', '2025-11-07 10:37:57', NULL),
(5, 'MCA', 1, '2025-11-07 10:38:34', '2025-11-07 10:38:34', NULL),
(6, 'M.Tech', 1, '2025-11-07 10:38:41', '2025-11-07 10:38:41', NULL),
(7, 'Other', 1, '2025-11-07 10:38:46', '2025-11-07 10:38:46', NULL),
(8, 'BA', 1, '2025-11-07 10:50:15', '2025-11-07 10:50:15', NULL),
(9, 'B.sc', 1, '2025-11-07 10:50:29', '2025-11-07 10:50:29', NULL),
(10, 'Bcom', 1, '2025-11-07 10:50:35', '2025-11-07 10:50:35', NULL),
(11, 'MA', 1, '2025-11-07 10:50:39', '2025-11-07 10:50:39', NULL),
(12, 'M.sc', 1, '2025-11-07 10:50:49', '2025-11-07 10:50:49', NULL),
(13, 'Mcom', 1, '2025-11-07 10:50:53', '2025-11-07 10:50:53', NULL),
(14, 'BBA', 1, '2025-11-07 10:51:02', '2025-11-07 10:51:02', NULL),
(15, 'MBA', 1, '2025-11-07 10:51:10', '2025-11-07 10:51:10', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `extra_skill_types`
--

DROP TABLE IF EXISTS `extra_skill_types`;
CREATE TABLE IF NOT EXISTS `extra_skill_types` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `status` smallint DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `extra_skill_types`
--

INSERT INTO `extra_skill_types` (`id`, `name`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Typing', 1, '2025-11-07 10:34:31', '2025-11-07 10:34:31', NULL),
(2, 'Cricket', 1, '2025-11-07 10:34:41', '2025-11-07 10:34:41', NULL),
(3, 'Public Speaking', 1, '2025-11-07 10:34:51', '2025-11-07 10:34:51', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `language_types`
--

DROP TABLE IF EXISTS `language_types`;
CREATE TABLE IF NOT EXISTS `language_types` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `status` smallint DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `language_types`
--

INSERT INTO `language_types` (`id`, `name`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Hindi', 1, '2025-11-07 10:33:31', '2025-11-07 10:33:31', NULL),
(2, 'English', 1, '2025-11-07 10:33:38', '2025-11-07 10:33:38', NULL),
(3, 'Spanies', 1, '2025-11-07 10:33:49', '2025-11-07 10:33:49', NULL),
(4, 'Japanese', 1, '2025-11-07 10:34:21', '2025-11-07 10:34:21', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `plan_types`
--

DROP TABLE IF EXISTS `plan_types`;
CREATE TABLE IF NOT EXISTS `plan_types` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `status` smallint DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `plan_types`
--

INSERT INTO `plan_types` (`id`, `name`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Daily', 1, '2025-11-07 10:32:00', '2025-11-07 10:32:00', NULL),
(2, 'Weekly', 1, '2025-11-07 10:32:07', '2025-11-07 10:32:07', NULL),
(3, 'Monthly', 1, '2025-11-07 10:32:12', '2025-11-07 10:32:12', NULL),
(4, 'Yearly', 1, '2025-11-07 10:32:18', '2025-11-07 10:32:18', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `programming_skill_types`
--

DROP TABLE IF EXISTS `programming_skill_types`;
CREATE TABLE IF NOT EXISTS `programming_skill_types` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `status` smallint DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `programming_skill_types`
--

INSERT INTO `programming_skill_types` (`id`, `name`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'PHP', 1, '2025-11-07 10:32:28', '2025-11-07 10:32:28', NULL),
(2, 'Laravel', 1, '2025-11-07 10:32:33', '2025-11-07 10:32:33', NULL),
(3, 'HTML', 1, '2025-11-07 10:32:38', '2025-11-07 10:32:38', NULL),
(4, 'CSS', 1, '2025-11-07 10:32:44', '2025-11-07 10:32:44', NULL),
(5, 'Javascript', 1, '2025-11-07 10:32:51', '2025-11-07 10:32:51', NULL),
(6, 'Bootstrap', 1, '2025-11-07 10:32:58', '2025-11-07 10:32:58', NULL),
(7, 'jQuery', 1, '2025-11-07 10:33:06', '2025-11-07 10:33:06', NULL),
(8, 'Ajax', 1, '2025-11-07 10:33:11', '2025-11-07 10:33:11', NULL),
(9, 'API', 1, '2025-11-07 10:33:17', '2025-11-07 10:33:17', NULL),
(10, 'MySql', 1, '2025-11-07 10:33:24', '2025-11-07 10:33:24', NULL),
(11, 'Java', 1, '2025-11-10 07:00:54', '2025-11-10 07:00:54', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

DROP TABLE IF EXISTS `settings`;
CREATE TABLE IF NOT EXISTS `settings` (
  `id` int NOT NULL AUTO_INCREMENT,
  `is_myservice_active` int DEFAULT '1',
  `is_project_active` int DEFAULT '1',
  `is_plan_active` int DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `is_myservice_active`, `is_project_active`, `is_plan_active`) VALUES
(1, 1, 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `skill_list_types`
--

DROP TABLE IF EXISTS `skill_list_types`;
CREATE TABLE IF NOT EXISTS `skill_list_types` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `status` smallint DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `skill_list_types`
--

INSERT INTO `skill_list_types` (`id`, `name`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Programming', 1, '2025-11-07 10:39:12', '2025-11-07 10:39:12', NULL),
(2, 'Non Programming', 1, '2025-11-07 10:40:29', '2025-11-07 10:40:29', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `user_blog_posts`
--

DROP TABLE IF EXISTS `user_blog_posts`;
CREATE TABLE IF NOT EXISTS `user_blog_posts` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `post_title` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `post_description` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `post_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `file_name` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `status` smallint DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_contacts`
--

DROP TABLE IF EXISTS `user_contacts`;
CREATE TABLE IF NOT EXISTS `user_contacts` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `name` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `email` varchar(320) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `phone_no` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `status` smallint DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_contact_us`
--

DROP TABLE IF EXISTS `user_contact_us`;
CREATE TABLE IF NOT EXISTS `user_contact_us` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `message` text,
  `status` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_extra_skills`
--

DROP TABLE IF EXISTS `user_extra_skills`;
CREATE TABLE IF NOT EXISTS `user_extra_skills` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `skill_list_id` int DEFAULT NULL,
  `status` smallint DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_extra_skills`
--

INSERT INTO `user_extra_skills` (`id`, `user_id`, `skill_list_id`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 1, 1, '2025-11-10 06:33:34', '2025-11-10 06:33:34', NULL),
(2, 1, 3, 1, '2025-11-10 06:33:34', '2025-11-17 10:51:36', NULL),
(3, 1, 3, 1, '2025-11-10 06:33:34', '2025-11-10 06:33:34', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `user_languages`
--

DROP TABLE IF EXISTS `user_languages`;
CREATE TABLE IF NOT EXISTS `user_languages` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `language_id` int DEFAULT NULL,
  `user_efficiency` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `status` smallint DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_languages`
--

INSERT INTO `user_languages` (`id`, `user_id`, `language_id`, `user_efficiency`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 1, '80', 1, '2025-11-10 06:15:39', '2025-11-10 06:15:39', NULL),
(2, 1, 2, '75', 1, '2025-11-10 06:15:39', '2025-11-10 06:15:39', NULL),
(3, 1, 3, '40', 1, '2025-11-10 06:15:39', '2025-11-10 06:15:39', NULL),
(4, 1, 2, '31', 1, '2025-11-10 06:15:39', '2025-11-17 07:42:18', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `user_plan`
--

DROP TABLE IF EXISTS `user_plan`;
CREATE TABLE IF NOT EXISTS `user_plan` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `plan_type_id` int DEFAULT NULL,
  `price` float DEFAULT NULL,
  `skill_types` smallint DEFAULT NULL,
  `popularity_type` smallint DEFAULT NULL,
  `status` smallint DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_plan`
--

INSERT INTO `user_plan` (`id`, `user_id`, `plan_type_id`, `price`, `skill_types`, `popularity_type`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 1, 11, 1, 4, 1, '2025-11-10 06:34:12', '2025-11-10 06:34:12', NULL),
(2, 1, 1, 49, 1, 4, 1, '2025-11-10 06:34:12', '2025-11-17 11:25:31', NULL),
(3, 1, 3, 199, 1, 3, 1, '2025-11-10 06:34:12', '2025-11-10 06:34:12', NULL),
(4, 1, 2, 500, 2, 3, 1, '2025-11-17 11:28:04', '2025-11-17 11:28:04', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `user_profiles`
--

DROP TABLE IF EXISTS `user_profiles`;
CREATE TABLE IF NOT EXISTS `user_profiles` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `residence` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `city` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `state` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `pincode` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `file_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `designation_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `punchline` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `languages_id` int DEFAULT NULL,
  `programming_languages_id` int DEFAULT NULL,
  `programming_efficiency` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `language_efficiency` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `extra_skills_id` int DEFAULT NULL,
  `experience` int DEFAULT NULL,
  `projects_completed` int DEFAULT NULL,
  `customer_count` int DEFAULT NULL,
  `award_count` int DEFAULT NULL,
  `status` smallint DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_programming_languages`
--

DROP TABLE IF EXISTS `user_programming_languages`;
CREATE TABLE IF NOT EXISTS `user_programming_languages` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `programming_language_id` int DEFAULT NULL,
  `user_efficiency` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `status` smallint DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_programming_languages`
--

INSERT INTO `user_programming_languages` (`id`, `user_id`, `programming_language_id`, `user_efficiency`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 10, '69', 1, '2025-11-10 06:15:20', '2025-11-14 11:54:42', NULL),
(2, 1, 2, '80', 1, '2025-11-10 06:15:20', '2025-11-10 06:15:20', NULL),
(3, 1, 9, '71', 1, '2025-11-10 06:15:20', '2025-11-14 11:54:01', NULL),
(4, 1, 10, '75', 1, '2025-11-10 06:15:20', '2025-11-10 06:15:20', NULL),
(5, 1, 11, '40', 1, '2025-11-10 07:00:54', '2025-11-10 07:00:54', NULL),
(6, 1, 3, '44', 1, '2025-11-14 12:54:00', '2025-11-17 04:50:06', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `user_projects`
--

DROP TABLE IF EXISTS `user_projects`;
CREATE TABLE IF NOT EXISTS `user_projects` (
  `id` int NOT NULL AUTO_INCREMENT,
  `category_id` int DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `file_name` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `status` smallint DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_projects`
--

INSERT INTO `user_projects` (`id`, `category_id`, `user_id`, `title`, `description`, `file_name`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 1, 'Hospital Management', 'Hospital management oversees healthcare operations, staff, resources, and patient services to ensure efficient, safe, and quality medical care delivery', 'project_6911867f1ea2e.jpg', 1, '2025-11-10 06:30:23', '2025-11-10 06:32:47', NULL),
(2, 1, 1, '111Website Optimization', '111Website optimization enhances site performance, speed, user experience, and search visibility by refining design, content, code, and technical elements', 'project_691af66461971.webp', 1, '2025-11-10 06:31:01', '2025-11-17 10:18:12', NULL),
(3, 2, 1, '1Network Marketing', '1Network marketing is a business model where individuals sell products directly and earn commissions by recruiting others to join their sales network.', '', 1, '2025-11-10 06:31:33', '2025-11-17 10:20:53', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `user_qualification_details`
--

DROP TABLE IF EXISTS `user_qualification_details`;
CREATE TABLE IF NOT EXISTS `user_qualification_details` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `education_id` int DEFAULT NULL,
  `qualification_type` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `qualification_title` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `certification` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `file_name` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `status` smallint DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_qualification_details`
--

INSERT INTO `user_qualification_details` (`id`, `user_id`, `education_id`, `qualification_type`, `qualification_title`, `start_date`, `end_date`, `description`, `certification`, `file_name`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 0, 'Education', '1Batchlor of computer application', '2025-11-21', '2025-11-19', '1Bachelor of Computer Applications teaches software, programming, networking, and IT fundamentals.', '1Best Proj', NULL, 1, '2025-11-10 06:35:31', '2025-11-18 05:22:40', NULL),
(2, 1, 5, 'Education', 'fdfds', '2025-11-05', '2025-11-19', 'Master of Computer Applications (MCA) is a postgraduate degree focusing on advanced software development, system design, networking, and IT management.', 'fgfgf', NULL, 1, '2025-11-10 06:46:38', '2025-11-18 05:28:00', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `user_registrations`
--

DROP TABLE IF EXISTS `user_registrations`;
CREATE TABLE IF NOT EXISTS `user_registrations` (
  `id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `last_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `user_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `user_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `email` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `plain_password` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `token` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `mobile` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `dob` date DEFAULT NULL,
  `address` text COLLATE utf8mb4_general_ci,
  `city` varchar(80) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `state` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `pincode` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `country` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `designation` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `personal_no` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `support_no` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `office_no` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `telegram` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `skype` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `punchline` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `customer_count` int DEFAULT NULL,
  `award_count` int DEFAULT NULL,
  `linkedin` text COLLATE utf8mb4_general_ci,
  `experience` varchar(30) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `project` varchar(30) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `profile_image` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `status` smallint DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_registrations`
--

INSERT INTO `user_registrations` (`id`, `first_name`, `last_name`, `user_type`, `user_name`, `email`, `plain_password`, `password`, `token`, `mobile`, `dob`, `address`, `city`, `state`, `pincode`, `country`, `designation`, `personal_no`, `support_no`, `office_no`, `telegram`, `skype`, `punchline`, `customer_count`, `award_count`, `linkedin`, `experience`, `project`, `profile_image`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Super', 'Admin', 'admin', 'Super Admin', 'admin@gmail.com', 'admin@123', '$2y$10$RxAZseai6q1qrocCRpwBu.vv8ppbE0/sAOn7unmUnD5wMhaBi/1L6', '9a97eec5ec234a8d8ba8fd03deba967c1', '9876543210', '2025-11-12', 'Patna, Bihar', 'Patna', 'Bihar', '801503', 'India', 'Software Developer', '123456789', '5874658974', '8745985748', 'abcddsdsdsdsds', 'dsdsdsdsdsdsd', 'Groww Your Carieer', 6, 5, 'kundansss.linkedin', '2years', '5', '../../uploads/profile/6911c88143da6.jfif', 1, '2025-10-30 09:26:25', '2025-11-10 11:14:49'),
(2, 'Kundan', 'Singh', 'admin', 'Kundan Singh', 'kundan123@gmail.com', '12345678', '$2y$10$C2jx5oF6F87tpFcgiq2lwOAoi66a8s.HFHhXNdygrH1xPzqGv9rMW', '9a97eec5ec234a8d8ba8fd03deba967c', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, '2025-11-07 11:52:45', '2025-11-07 11:52:45'),
(3, 'Chandan', 'Singh', NULL, 'Chandan Singh', 'chandan123@gmail.com', '12345678', '$2y$10$F/yQLfhcEk3qjOWajCzcPuMkXIUp4Yd25jnCE4NDiWh0H5Z3l5Ocy', '825f29259215b4f7822ddc570243c06f', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, '2025-11-07 12:01:37', '2025-11-07 12:01:37');

-- --------------------------------------------------------

--
-- Table structure for table `user_reviews`
--

DROP TABLE IF EXISTS `user_reviews`;
CREATE TABLE IF NOT EXISTS `user_reviews` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `designation_id` enum('') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `review` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `rating` smallint DEFAULT NULL,
  `status` smallint DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_services`
--

DROP TABLE IF EXISTS `user_services`;
CREATE TABLE IF NOT EXISTS `user_services` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `name` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `status` smallint DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_services`
--

INSERT INTO `user_services` (`id`, `user_id`, `name`, `description`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 'Web Development', 'Web development involves designing, building, and maintaining websites using coding, frameworks, and tools to ensure functionality, performance, and user experience.', 1, '2025-11-10 06:14:52', '2025-11-10 06:14:52', NULL),
(2, 1, 'SEO', 'SEO improves website visibility by optimizing content, keywords, and structure to rank higher in search engines and attract organic traffic', 1, '2025-11-10 06:14:52', '2025-11-14 12:45:51', NULL),
(3, 1, 'Web Hosting', 'Web hosting provides storage and access for websites on internet servers, enabling users to view content online anytime, anywhere.', 1, '2025-11-10 06:14:52', '2025-11-10 06:14:52', NULL),
(4, 1, 'Domain', 'A domain is a unique web address that identifies a website, making it accessible online through browsers and search engines.', 1, '2025-11-10 06:14:52', '2025-11-10 06:14:52', NULL),
(5, 1, 'Marketing', 'Software marketing promotes digital products through strategies like advertising, content, SEO, and demos to attract users and drive sales growth.', 1, '2025-11-10 06:49:10', '2025-11-10 06:49:10', NULL),
(6, 1, 'Support', 'Support refers to assistance or help provided to individuals or systems to solve problems, improve performance, or ensure smooth functioning.', 1, '2025-11-10 06:49:10', '2025-11-10 06:49:10', NULL),
(7, 1, 'New', 'ddddddddddddddddddddddddddddd', 1, '2025-11-14 12:49:29', '2025-11-14 12:49:29', '2025-11-14 12:50:12'),
(8, 1, 'new3', 'gggggggggggggggggggggggggggggg', 1, '2025-11-14 12:49:29', '2025-11-14 12:49:29', '2025-11-14 12:50:09');

-- --------------------------------------------------------

--
-- Table structure for table `user_social_icons`
--

DROP TABLE IF EXISTS `user_social_icons`;
CREATE TABLE IF NOT EXISTS `user_social_icons` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `url` varchar(75) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `filename` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `status` smallint DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
