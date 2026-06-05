-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 10, 2026 at 03:03 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `srtet_standalone`
--

-- --------------------------------------------------------

--
-- Table structure for table `courses`
--

CREATE TABLE `courses` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='คอร์สเรียน';

--
-- Dumping data for table `courses`
--

INSERT INTO `courses` (`id`, `title`, `description`, `sort_order`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'ระบบรถไฟฟ้า ร.ฟ.ท.', 'หลักสูตรอบรมพนักงาน บริษัท รถไฟฟ้า ร.ฟ.ท. จำกัด', 1, 1, '2026-03-09 13:17:47', '2026-03-09 13:17:47');

-- --------------------------------------------------------

--
-- Table structure for table `lessons`
--

CREATE TABLE `lessons` (
  `id` int(10) UNSIGNED NOT NULL,
  `course_id` int(10) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `filename` varchar(255) NOT NULL,
  `duration` int(11) NOT NULL DEFAULT 0 COMMENT 'ความยาววีดีโอ (วินาที)',
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='บทเรียนและวีดีโอ';

--
-- Dumping data for table `lessons`
--

INSERT INTO `lessons` (`id`, `course_id`, `title`, `filename`, `duration`, `sort_order`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 1, 'บทที่ 1: รู้จักกับระบบรถไฟฟ้า', 'lesson_1.mp4', 300, 1, 1, '2026-03-09 13:17:47', '2026-03-09 13:17:47'),
(2, 1, 'บทที่ 2: ระบบความปลอดภัย', 'lesson_2.mp4', 600, 2, 1, '2026-03-09 13:17:47', '2026-03-09 13:17:47'),
(3, 1, 'บทที่ 3: การบำรุงรักษา', 'lesson_3.mp4', 600, 3, 1, '2026-03-09 13:17:47', '2026-03-09 13:17:47'),
(4, 1, 'บทที่ 4: มาตรฐานการให้บริการ', 'lesson_4.mp4', 600, 4, 1, '2026-03-09 13:17:47', '2026-03-09 13:17:47'),
(5, 1, 'บทที่ 5: การจัดการเหตุฉุกเฉิน', 'lesson_5.mp4', 600, 5, 1, '2026-03-09 13:17:47', '2026-03-09 13:17:47');

-- --------------------------------------------------------

--
-- Table structure for table `lesson_progress`
--

CREATE TABLE `lesson_progress` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `session_id` varchar(64) NOT NULL,
  `lesson_id` int(10) UNSIGNED NOT NULL,
  `last_position_seconds` int(11) NOT NULL DEFAULT 0,
  `max_watched_seconds` int(11) NOT NULL DEFAULT 0,
  `is_completed` tinyint(1) NOT NULL DEFAULT 0,
  `completed_at` datetime DEFAULT NULL,
  `updated_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Learning progress tracking';

--
-- Dumping data for table `lesson_progress`
--

INSERT INTO `lesson_progress` (`id`, `session_id`, `lesson_id`, `last_position_seconds`, `max_watched_seconds`, `is_completed`, `completed_at`, `updated_at`) VALUES
(7, '1a39cdcc50d5cecb7462cbee5d456a22f3c7a56ade6070d95d616d539042dc7e', 2, 144, 144, 0, NULL, '2026-03-04 05:12:37'),
(8, '1a39cdcc50d5cecb7462cbee5d456a22f3c7a56ade6070d95d616d539042dc7e', 1, 292, 300, 1, '2026-02-24 09:25:23', '2026-03-04 05:11:05'),
(9, '1a39cdcc50d5cecb7462cbee5d456a22f3c7a56ade6070d95d616d539042dc7e', 3, 0, 3, 0, NULL, '2026-03-04 05:12:56');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `session_id` varchar(64) NOT NULL,
  `user_agent` varchar(500) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `last_accessed_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Anonymous sessions';

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `session_id`, `user_agent`, `ip_address`, `created_at`, `last_accessed_at`) VALUES
(5, '1a39cdcc50d5cecb7462cbee5d456a22f3c7a56ade6070d95d616d539042dc7e', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '::1', '2026-02-23 07:32:46', '2026-03-09 08:58:24');

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_session_progress`
-- (See below for the actual view)
--
CREATE TABLE `v_session_progress` (
`session_id` varchar(64)
,`session_created_at` datetime
,`last_accessed_at` datetime
,`total_lessons_started` bigint(21)
,`completed_lessons` decimal(22,0)
,`overall_progress_percent` decimal(28,2)
,`total_watch_time_seconds` decimal(32,0)
);

-- --------------------------------------------------------

--
-- Structure for view `v_session_progress`
--
DROP TABLE IF EXISTS `v_session_progress`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_session_progress`  AS SELECT `lp`.`session_id` AS `session_id`, `s`.`created_at` AS `session_created_at`, `s`.`last_accessed_at` AS `last_accessed_at`, count(distinct `lp`.`lesson_id`) AS `total_lessons_started`, sum(case when `lp`.`is_completed` = 1 then 1 else 0 end) AS `completed_lessons`, round(sum(case when `lp`.`is_completed` = 1 then 1 else 0 end) * 100.0 / greatest((select count(0) from `lessons` where `lessons`.`is_active` = 1),1),2) AS `overall_progress_percent`, sum(`lp`.`max_watched_seconds`) AS `total_watch_time_seconds` FROM (`lesson_progress` `lp` join `sessions` `s` on(`s`.`session_id` = `lp`.`session_id`)) GROUP BY `lp`.`session_id`, `s`.`created_at`, `s`.`last_accessed_at` ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `courses`
--
ALTER TABLE `courses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_sort` (`sort_order`);

--
-- Indexes for table `lessons`
--
ALTER TABLE `lessons`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_course` (`course_id`),
  ADD KEY `idx_sort` (`sort_order`);

--
-- Indexes for table `lesson_progress`
--
ALTER TABLE `lesson_progress`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_session_lesson` (`session_id`,`lesson_id`),
  ADD KEY `idx_session` (`session_id`),
  ADD KEY `idx_lesson` (`lesson_id`),
  ADD KEY `idx_completed` (`is_completed`),
  ADD KEY `idx_updated_at` (`updated_at`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `session_id` (`session_id`),
  ADD KEY `idx_last_accessed` (`last_accessed_at`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `courses`
--
ALTER TABLE `courses`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `lessons`
--
ALTER TABLE `lessons`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `lesson_progress`
--
ALTER TABLE `lesson_progress`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `sessions`
--
ALTER TABLE `sessions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
