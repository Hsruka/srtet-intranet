-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 05, 2026 at 06:47 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `intranet`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin_groups`
--

CREATE TABLE `admin_groups` (
  `id` int(11) NOT NULL,
  `group_name` varchar(50) NOT NULL,
  `dept_code` varchar(20) NOT NULL,
  `page_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin_groups`
--

INSERT INTO `admin_groups` (`id`, `group_name`, `dept_code`, `page_name`) VALUES
(28, 'HRM001', 'HRM', 'index.php'),
(29, 'HRM001', 'HRM', 'staff.php'),
(30, 'HRM001', 'HRM', 'video.php'),
(31, 'HRM001', 'HRM', 'holiday.php'),
(32, 'HRM001', 'HRM', 'news_pr.php'),
(33, 'HRM001', 'HRM', 'news_media.php'),
(34, 'HRM001', 'HRM', 'news_daily.php'),
(35, 'HRM001', 'HRM', 'hcd.php'),
(125, 'CIS001', 'CIS', 'fire_registration.php'),
(126, 'CIS001', 'CIS', 'fire_location.php'),
(127, 'CIS001', 'CIS', 'fire_check.php'),
(192, 'super_admin', 'CIS', 'index.php'),
(193, 'super_admin', 'CIS', 'staff.php'),
(194, 'super_admin', 'CIS', 'video.php'),
(195, 'super_admin', 'CIS', 'holiday.php'),
(196, 'super_admin', 'CIS', 'news_pr.php'),
(197, 'super_admin', 'CIS', 'news_media.php'),
(198, 'super_admin', 'CIS', 'news_daily.php'),
(199, 'super_admin', 'CIS', 'it_manual.php'),
(200, 'super_admin', 'CIS', 'ess.php'),
(201, 'super_admin', 'CIS', 'cmms.php'),
(202, 'super_admin', 'CIS', 'sap.php'),
(203, 'super_admin', 'CIS', 'po.php'),
(204, 'super_admin', 'CIS', 'dms.php'),
(205, 'super_admin', 'CIS', 'log.php'),
(206, 'super_admin', 'CIS', 'iad.php'),
(207, 'super_admin', 'CIS', 'exd.php'),
(208, 'super_admin', 'CIS', 'pcd.php'),
(209, 'super_admin', 'CIS', 'sqd.php'),
(210, 'super_admin', 'CIS', 'hcd.php'),
(211, 'super_admin', 'CIS', 'afd.php'),
(212, 'super_admin', 'CIS', 'cbd.php'),
(213, 'super_admin', 'CIS', 'scm.php'),
(214, 'super_admin', 'CIS', 'opd.php'),
(215, 'super_admin', 'CIS', 'sod.php'),
(216, 'super_admin', 'CIS', 'cid.php'),
(217, 'super_admin', 'CIS', 'erd.php'),
(218, 'super_admin', 'CIS', 'mcd.php'),
(219, 'super_admin', 'CIS', 'meeting_report.php'),
(220, 'super_admin', 'CIS', 'report.php'),
(221, 'super_admin', 'CIS', 'fire_registration.php'),
(222, 'super_admin', 'CIS', 'fire_location.php'),
(223, 'super_admin', 'CIS', 'fire_check.php');

-- --------------------------------------------------------

--
-- Table structure for table `afd_documents`
--

CREATE TABLE `afd_documents` (
  `id` int(11) NOT NULL,
  `doc_type` varchar(100) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `publish_date` datetime NOT NULL,
  `publisher_name` varchar(255) NOT NULL,
  `file_path` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `afd_documents`
--

INSERT INTO `afd_documents` (`id`, `doc_type`, `subject`, `publish_date`, `publisher_name`, `file_path`) VALUES
(1, 'ประกาศ/คำสั่ง', 'คู่มือการปฏิบัติงานการตรวจสอบภายในของรัฐวิสาหกิจ พ.ศ.2555', '2026-03-09 10:04:20', 'ว่าที่ร.ต. ภัทรพงศ์ เกตุแก้ว', 'uploads/afd/AFD_1773025460_69ae38b4c1fc7.pdf');

-- --------------------------------------------------------

--
-- Table structure for table `announcements`
--

CREATE TABLE `announcements` (
  `id` int(11) NOT NULL,
  `content` text NOT NULL,
  `file_attachment` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `announcements`
--

INSERT INTO `announcements` (`id`, `content`, `file_attachment`, `is_active`, `updated_at`) VALUES
(2, 'ข่าว\r\n', 'ann_1774584211_69c601939585c.pdf', 1, '2026-06-05 04:32:26'),
(3, 'test', NULL, 1, '2026-03-10 04:12:11'),
(5, 'test1', NULL, 1, '2026-06-05 04:32:45');

-- --------------------------------------------------------

--
-- Table structure for table `banners`
--

CREATE TABLE `banners` (
  `id` int(11) NOT NULL,
  `banner_type` enum('image') NOT NULL DEFAULT 'image',
  `file_path` varchar(255) NOT NULL,
  `sort_order` int(11) DEFAULT 0,
  `is_active` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `banners`
--

INSERT INTO `banners` (`id`, `banner_type`, `file_path`, `sort_order`, `is_active`) VALUES
(1, 'image', 'images/banner/01.jpg', 1, 1),
(2, 'image', 'images/banner/02.jpg', 0, 1),
(6, 'image', 'images/banner/1774403577_03.jpg', 2, 1);

-- --------------------------------------------------------

--
-- Table structure for table `calendar`
--

CREATE TABLE `calendar` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `start_event` datetime NOT NULL,
  `end_event` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `calendar`
--

INSERT INTO `calendar` (`id`, `title`, `start_event`, `end_event`) VALUES
(16, 'กีฬาสี', '2026-04-03 08:30:00', '2026-04-03 18:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `cbd_documents`
--

CREATE TABLE `cbd_documents` (
  `id` int(11) NOT NULL,
  `doc_type` varchar(100) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `publish_date` datetime NOT NULL,
  `publisher_name` varchar(255) NOT NULL,
  `file_path` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cbd_documents`
--

INSERT INTO `cbd_documents` (`id`, `doc_type`, `subject`, `publish_date`, `publisher_name`, `file_path`) VALUES
(1, 'ประกาศ/คำสั่ง', 'คู่มือการปฏิบัติงานการตรวจสอบภายในของรัฐวิสาหกิจ พ.ศ.2555', '2026-03-09 10:06:35', 'ว่าที่ร.ต. ภัทรพงศ์ เกตุแก้ว', 'uploads/cbd/CBD_1773025595_69ae393bb6d05.pdf');

-- --------------------------------------------------------

--
-- Table structure for table `cid_documents`
--

CREATE TABLE `cid_documents` (
  `id` int(11) NOT NULL,
  `doc_type` varchar(100) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `publish_date` datetime NOT NULL,
  `publisher_name` varchar(255) NOT NULL,
  `file_path` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cmms_manual`
--

CREATE TABLE `cmms_manual` (
  `id` int(11) NOT NULL,
  `content_type` enum('video','file') NOT NULL,
  `title` varchar(255) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `upload_date` datetime NOT NULL,
  `publisher` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cmms_manual`
--

INSERT INTO `cmms_manual` (`id`, `content_type`, `title`, `file_path`, `upload_date`, `publisher`) VALUES
(2, 'file', 'คู่มือการใช้งาน', 'uploads/cmms/MANUAL_1773043850_69ae808ace768.pdf', '2026-03-09 15:10:50', 'นายสุเทพ พันธุ์เพ็ง'),
(3, 'video', 'ครั้งที่1 ช่วงเช้า', 'uploads/cmms/MANUAL_1773043868_69ae809c3709d.mp4', '2026-03-09 15:11:17', 'นายสุเทพ พันธุ์เพ็ง'),
(5, 'video', 'ครั้งที่1 ช่วงบ่าย', 'uploads/cmms/MANUAL_1773044183_69ae81d77c146.mp4', '2026-03-09 15:16:24', 'นายสุเทพ พันธุ์เพ็ง'),
(7, 'video', 'ครั้งที่2 ช่วงเช้า', 'uploads/cmms/MANUAL_1773044239_69ae820f22824.mp4', '2026-03-09 15:17:22', 'นายสุเทพ พันธุ์เพ็ง'),
(9, 'video', 'ครั้งที่2 ช่วงบ่าย', 'uploads/cmms/MANUAL_1773044318_69ae825eaa485.mp4', '2026-03-09 15:18:43', 'นายสุเทพ พันธุ์เพ็ง'),
(10, 'video', 'ครั้งที่2 Document C3', 'uploads/cmms/MANUAL_1773044337_69ae8271b9803.mp4', '2026-03-09 15:18:58', 'นายสุเทพ พันธุ์เพ็ง');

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
  `access_type` enum('all','group','user') NOT NULL DEFAULT 'all' COMMENT 'all=ทุกคน, group=กลุ่ม, user=รายบุคคล',
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='คอร์สเรียน';

--
-- Dumping data for table `courses`
--

INSERT INTO `courses` (`id`, `title`, `description`, `sort_order`, `is_active`, `access_type`, `created_at`, `updated_at`) VALUES
(1, 'ระบบรถไฟฟ้า ร.ฟ.ท.', 'หลักสูตรอบรมพนักงาน บริษัท รถไฟฟ้า ร.ฟ.ท. จำกัด', 1, 1, 'all', '2026-03-09 13:17:47', '2026-03-09 13:17:47'),
(3, 'บัญชีเบื้องต้น', 'บัญชีเบื้องต้น', 2, 1, 'all', '2026-03-11 05:54:32', '2026-03-11 05:54:32'),
(4, 'test1', 'test1', 3, 1, 'all', '2026-03-23 05:24:29', '2026-03-23 05:24:40'),
(5, 'test', 'test', 4, 1, 'group', '2026-03-25 04:31:18', '2026-03-25 04:31:18');

-- --------------------------------------------------------

--
-- Table structure for table `course_access_groups`
--

CREATE TABLE `course_access_groups` (
  `id` int(11) UNSIGNED NOT NULL,
  `course_id` int(10) UNSIGNED NOT NULL,
  `group_name` varchar(100) NOT NULL COMMENT 'ค่าจาก staff.assigned_group'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='กลุ่มที่ได้รับสิทธิ์เรียนคอร์สนี้';

--
-- Dumping data for table `course_access_groups`
--

INSERT INTO `course_access_groups` (`id`, `course_id`, `group_name`) VALUES
(1, 5, 'CIS001');

-- --------------------------------------------------------

--
-- Table structure for table `course_access_users`
--

CREATE TABLE `course_access_users` (
  `id` int(11) UNSIGNED NOT NULL,
  `course_id` int(10) UNSIGNED NOT NULL,
  `staff_id` int(11) NOT NULL COMMENT 'FK → intranet.staff.id'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='รายบุคคลที่ได้รับสิทธิ์เรียนคอร์สนี้';

-- --------------------------------------------------------

--
-- Table structure for table `dms_manual`
--

CREATE TABLE `dms_manual` (
  `id` int(11) NOT NULL,
  `content_type` enum('video','file') NOT NULL,
  `title` varchar(255) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `upload_date` datetime NOT NULL,
  `publisher` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `dms_manual`
--

INSERT INTO `dms_manual` (`id`, `content_type`, `title`, `file_path`, `upload_date`, `publisher`) VALUES
(1, 'file', 'คู่มือการใช้งาน', 'uploads/dms/MANUAL_1773045665_69ae87a1cad8a.pdf', '2026-03-09 15:41:05', 'นายสุเทพ พันธุ์เพ็ง'),
(2, 'video', 'การใช้งาน ระบบDMS(RED Line Document)', 'uploads/dms/MANUAL_1773045683_69ae87b3515eb.mp4', '2026-03-09 15:41:23', 'นายสุเทพ พันธุ์เพ็ง');

-- --------------------------------------------------------

--
-- Table structure for table `erd_documents`
--

CREATE TABLE `erd_documents` (
  `id` int(11) NOT NULL,
  `doc_type` varchar(100) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `publish_date` datetime NOT NULL,
  `publisher_name` varchar(255) NOT NULL,
  `file_path` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ess_manual`
--

CREATE TABLE `ess_manual` (
  `id` int(11) NOT NULL,
  `content_type` enum('video','file') NOT NULL,
  `title` varchar(255) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `upload_date` datetime NOT NULL,
  `publisher` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ess_manual`
--

INSERT INTO `ess_manual` (`id`, `content_type`, `title`, `file_path`, `upload_date`, `publisher`) VALUES
(1, 'file', 'คู่มือการใช้งาน', 'uploads/ess/MANUAL_1773038515_ess.pdf', '2026-03-09 13:41:55', 'นายสุเทพ พันธุ์เพ็ง'),
(2, 'file', 'คู่มือการImportShift', 'uploads/ess/MANUAL_1773038557_ImportShift.pdf', '2026-03-09 13:42:37', 'นายสุเทพ พันธุ์เพ็ง'),
(3, 'video', 'การ Log in เข้าใช้ระบบครั้งแรก', 'uploads/ess/MANUAL_1773038985_69ae6d8936a2d.mp4', '2026-03-09 13:49:45', 'นายสุเทพ พันธุ์เพ็ง'),
(4, 'video', 'การใช้งานหน้าหลักระบบ @Core eUnite', 'uploads/ess/MANUAL_1773039065_69ae6dd9a05a0.mp4', '2026-03-09 13:51:05', 'นายสุเทพ พันธุ์เพ็ง'),
(5, 'video', 'การค้นหาข้อมูล', 'uploads/ess/MANUAL_1773039226_69ae6e7acb1f2.mp4', '2026-03-09 13:53:51', 'นายสุเทพ พันธุ์เพ็ง'),
(6, 'video', 'การดูและแก้ไขข้อมูลพนักงาน', 'uploads/ess/MANUAL_1773039247_69ae6e8f35ee5.mp4', '2026-03-09 13:54:07', 'นายสุเทพ พันธุ์เพ็ง'),
(7, 'video', 'การสร้างเอกสารขออนุมัติในเรื่องเวลา', 'uploads/ess/MANUAL_1773039265_69ae6ea19c695.mp4', '2026-03-09 13:54:28', 'นายสุเทพ พันธุ์เพ็ง'),
(8, 'video', 'รายงานการประมวลผลเวลา', 'uploads/ess/MANUAL_1773039285_69ae6eb5dce22.mp4', '2026-03-09 13:54:46', 'นายสุเทพ พันธุ์เพ็ง'),
(9, 'video', 'การอนุมัติเอกสารคำร้อง', 'uploads/ess/MANUAL_1773039303_69ae6ec7234c8.mp4', '2026-03-09 13:55:03', 'นายสุเทพ พันธุ์เพ็ง'),
(10, 'video', 'อบรม ช่วงเช้า', 'uploads/ess/MANUAL_1773039320_69ae6ed83a80e.mp4', '2026-03-09 13:55:23', 'นายสุเทพ พันธุ์เพ็ง'),
(11, 'video', 'อบรม ช่วงบ่าย', 'uploads/ess/MANUAL_1773039343_69ae6eef8f264.mp4', '2026-03-09 13:55:52', 'นายสุเทพ พันธุ์เพ็ง'),
(12, 'video', 'อบรมตารางกะ 1', 'uploads/ess/MANUAL_1773194106_69b0cb7a1d3bf.mp4', '2026-03-11 08:55:06', 'นายสุเทพ พันธุ์เพ็ง'),
(13, 'video', 'อบรมตารางกะ 2', 'uploads/ess/MANUAL_1773203291_69b0ef5be925d.mp4', '2026-03-11 11:28:12', 'นายสุเทพ พันธุ์เพ็ง');

-- --------------------------------------------------------

--
-- Table structure for table `exd_documents`
--

CREATE TABLE `exd_documents` (
  `id` int(11) NOT NULL,
  `doc_type` varchar(100) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `publish_date` datetime NOT NULL,
  `publisher_name` varchar(150) NOT NULL,
  `file_path` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `exd_documents`
--

INSERT INTO `exd_documents` (`id`, `doc_type`, `subject`, `publish_date`, `publisher_name`, `file_path`) VALUES
(1, 'ประกาศ/คำสั่ง', 'คู่มือการปฏิบัติงานการตรวจสอบภายในของรัฐวิสาหกิจ พ.ศ.2555', '2026-03-05 15:50:04', 'ว่าที่ร.ต. ภัทรพงศ์ เกตุแก้ว', 'uploads/exd/EXD_1772700604_69a943bc6665e.pdf');

-- --------------------------------------------------------

--
-- Table structure for table `fire_equipment_logs`
--

CREATE TABLE `fire_equipment_logs` (
  `id` int(11) NOT NULL,
  `equipment_id` varchar(50) DEFAULT NULL,
  `fhc_num` varchar(50) DEFAULT NULL,
  `station_name` varchar(255) DEFAULT NULL,
  `equipment_type` varchar(100) DEFAULT NULL,
  `location_detail` varchar(255) DEFAULT NULL,
  `check_date` date NOT NULL,
  `pressure_gauge` tinyint(1) DEFAULT NULL,
  `safety_pin` tinyint(1) DEFAULT NULL,
  `hose_condition` tinyint(1) DEFAULT NULL,
  `body_condition` tinyint(1) DEFAULT NULL,
  `door_status` tinyint(1) DEFAULT NULL,
  `clean_status` tinyint(1) DEFAULT NULL,
  `dispenser_equip` tinyint(1) DEFAULT NULL,
  `hose_stored` tinyint(1) DEFAULT NULL,
  `valve_status` tinyint(1) DEFAULT NULL,
  `sticker_extinguisher` tinyint(1) DEFAULT NULL,
  `sticker_hose` tinyint(1) DEFAULT NULL,
  `sticker_nozzle` tinyint(1) DEFAULT NULL,
  `checker_id` int(11) DEFAULT NULL,
  `checker_name` varchar(255) DEFAULT NULL,
  `recorder_name` varchar(255) DEFAULT NULL,
  `remark` text DEFAULT NULL,
  `check_image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `action_type` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `fire_equipment_logs`
--

INSERT INTO `fire_equipment_logs` (`id`, `equipment_id`, `fhc_num`, `station_name`, `equipment_type`, `location_detail`, `check_date`, `pressure_gauge`, `safety_pin`, `hose_condition`, `body_condition`, `door_status`, `clean_status`, `dispenser_equip`, `hose_stored`, `valve_status`, `sticker_extinguisher`, `sticker_hose`, `sticker_nozzle`, `checker_id`, `checker_name`, `recorder_name`, `remark`, `check_image`, `created_at`, `action_type`) VALUES
(20, 'BSN-FE-CC-14', NULL, 'BSN', 'ผงเคมีแห้ง', 'ห้อง TVM ฝั่ง OFFICE', '2026-05-24', 1, 1, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 790, 'System Super Admin', 'เอสเธอร์​ เหล่าสันติพลวุฒิ', '', '[\"fire_chk_1779594207_0.jpeg\",\"fire_chk_1779594207_1.jpeg\",\"fire_chk_1779594207_2.jpeg\"]', '2026-05-24 03:43:27', NULL),
(30, 'CTK-FE-PF-10', NULL, 'CTK', 'FHC (ผงเคมีแห้ง)', 'GL.8B', '2026-05-25', 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 790, 'System Super Admin', 'เอสเธอร์​ เหล่าสันติพลวุฒิ', '', NULL, '2026-05-25 19:50:02', NULL),
(31, 'LHK-FE-CC-01', NULL, 'LHK', 'FHC (ผงเคมีแห้ง)', 'GL.1A', '2026-05-25', 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 790, 'System Super Admin', 'เอส', '', NULL, '2026-05-25 19:51:28', NULL),
(32, 'BSN-FE-CC-13', NULL, 'BSN', 'ผงเคมีแห้ง', 'ห้อง AUDIT', '2026-05-25', 1, 1, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 790, 'System Super Admin', 'เอสเธอร์​ เหล่าสันติพลวุฒิ', '', NULL, '2026-05-25 20:01:50', NULL),
(33, 'LAK-FE-PF-20', NULL, 'LAK', 'ผงเคมีแห้ง', 'GL.8B', '2026-05-25', 1, 1, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 790, 'System Super Admin', 'เอสเธอร์​ เหล่าสันติพลวุฒิ', '', NULL, '2026-05-25 20:02:17', NULL),
(34, 'BSN-FE-CC-14', NULL, 'BSN', 'ผงเคมีแห้ง', 'ห้อง TVM ฝั่ง OFFICE', '2026-05-25', 1, 1, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 790, 'System Super Admin', 'เอสเธอร์​ เหล่าสันติพลวุฒิ', '', NULL, '2026-05-25 20:03:31', NULL),
(35, 'BSN-FE-CC-14', NULL, 'BSN', 'ผงเคมีแห้ง', 'ห้อง TVM ฝั่ง OFFICE', '2026-05-26', 1, 1, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 790, 'System Super Admin', 'เอสเธอร์​ เหล่าสันติพลวุฒิ', '', NULL, '2026-05-25 20:24:45', NULL),
(37, 'BSN-FE-CC-14', NULL, 'BSN', 'ผงเคมีแห้ง', 'ห้อง TVM ฝั่ง OFFICE', '2026-05-23', 1, 1, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 790, 'System Super Admin', 'เอสเธอร์​ เหล่าสันติพลวุฒิ', '', NULL, '2026-05-25 20:25:50', NULL),
(38, 'BSN-FE-CC-14', NULL, 'BSN', 'ผงเคมีแห้ง', 'ห้อง TVM ฝั่ง OFFICE', '2026-05-22', 1, 1, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 790, 'System Super Admin', 'เอสเธอร์​ เหล่าสันติพลวุฒิ', '', NULL, '2026-05-25 20:26:11', NULL),
(39, 'BSN-FE-CC-14', NULL, 'BSN', 'ผงเคมีแห้ง', 'ห้อง TVM ฝั่ง OFFICE', '2026-05-21', 1, 1, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 790, 'System Super Admin', 'เอสเธอร์​ เหล่าสันติพลวุฒิ', '', NULL, '2026-05-25 20:26:33', NULL),
(40, 'BSN-FE-CC-09', NULL, 'BSN', 'ผงเคมีแห้ง', 'ห้องนายสถานี', '2026-05-25', 1, 1, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 790, 'System Super Admin', 'Esther', '', NULL, '2026-05-25 21:35:24', NULL),
(42, 'BSN-FE-CC-14', NULL, 'BSN', 'ผงเคมีแห้ง', 'ห้อง TVM ฝั่ง OFFICE', '2026-05-27', 1, 1, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 790, 'System Super Admin', 'เอสเธอร์', '', '[\"fire_chk_1779854976_0.jpg\"]', '2026-05-27 04:09:37', NULL),
(43, 'BSN-FE-CC-14', NULL, 'BSN', 'ผงเคมีแห้ง', 'ห้อง TVM ฝั่ง OFFICE', '2026-05-27', 1, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 790, 'System Super Admin', 'เอส', '', '[\"fire_chk_1779856845_0.jpeg\",\"fire_chk_1779856845_1.jpeg\"]', '2026-05-27 04:40:45', NULL),
(44, 'TLC-FE-G-01', NULL, NULL, NULL, NULL, '2026-05-28', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'System', NULL, 'ย้ายจาก: BMR (FHC 01) -> ไปที่: BMR (FHC 01)', NULL, '2026-05-28 08:55:17', 'move'),
(45, 'TLC-FE-G-01', NULL, NULL, NULL, NULL, '2026-05-28', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'System', NULL, 'ย้ายจาก: BMR (FHC 01) -> ไปที่: BMR (FHC 01)', NULL, '2026-05-28 08:56:36', 'move'),
(46, 'TLC-FE-G-01', NULL, NULL, NULL, NULL, '2026-05-28', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'System', NULL, 'ย้ายจาก: TLC (FHC 01) -> ไปที่: TLC (FHC 01)', NULL, '2026-05-28 09:00:03', 'move'),
(47, 'BSN-FE-CC-14', NULL, 'BSN', 'ผงเคมีแห้ง', 'ห้อง TVM ฝั่ง OFFICE', '2026-05-28', 1, 1, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 790, 'System Super Admin', 'เอสเธอร์​ เหล่าสันติพลวุฒิ', '1234', '[\"fire_chk_1779979003_0.jpeg\",\"fire_chk_1779979003_1.jpeg\"]', '2026-05-28 14:36:43', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `fire_extinguishers`
--

CREATE TABLE `fire_extinguishers` (
  `id` int(11) NOT NULL,
  `serial_no` varchar(100) NOT NULL,
  `type` varchar(50) NOT NULL,
  `size` decimal(10,2) NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'available',
  `brand` varchar(100) DEFAULT NULL,
  `model` varchar(100) DEFAULT NULL,
  `manufacturer` varchar(255) DEFAULT NULL,
  `mfg_date` date DEFAULT NULL,
  `warranty_start` date DEFAULT NULL,
  `warranty_end` date DEFAULT NULL,
  `images` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `fire_extinguishers`
--

INSERT INTO `fire_extinguishers` (`id`, `serial_no`, `type`, `size`, `status`, `brand`, `model`, `manufacturer`, `mfg_date`, `warranty_start`, `warranty_end`, `images`, `created_at`) VALUES
(5, 'TLC-FE-G-01', 'ผงเคมีแห้ง', 10.00, 'available', '', '', '', NULL, NULL, NULL, NULL, '2026-05-20 09:20:41'),
(6, 'TLC-FE-G-02', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:20:41'),
(7, 'TLC-FE-G-03', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:20:41'),
(8, 'TLC-FE-G-04', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:20:41'),
(9, 'TLC-FE-G-05', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:20:41'),
(10, 'TLC-FE-G-06', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:20:41'),
(11, 'TLC-FE-G-07', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:20:41'),
(12, 'TLC-FE-G-08', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:20:41'),
(13, 'TLC-FE-G-09', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:20:41'),
(14, 'TLC-FE-G-10', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:20:41'),
(15, 'TLC-FE-G-11', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:20:41'),
(16, 'TLC-FE-G-12', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:20:41'),
(17, 'TLC-FE-G-13', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:20:41'),
(18, 'TLC-FE-G-14', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:20:41'),
(19, 'TLC-FE-G-15', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:20:41'),
(20, 'TLC-FE-G-16', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:20:41'),
(21, 'TLC-FE-G-17', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:20:41'),
(22, 'TLC-FE-G-18', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:20:41'),
(23, 'TLC-FE-G-19', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:20:41'),
(24, 'TLC-FE-G-20', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:20:41'),
(25, 'TLC-FE-G-21', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:20:41'),
(26, 'TLC-FE-G-22', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:20:41'),
(27, 'TLC-FE-G-23', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:20:41'),
(28, 'TLC-FE-G-24', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:20:41'),
(29, 'TLC-FE-G-25', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:20:41'),
(30, 'TLC-FE-G-26', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:20:41'),
(31, 'TLC-FE-G-27', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:20:41'),
(32, 'BMR-FE-G-01', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(33, 'BMR-FE-G-02', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(34, 'BMR-FE-G-03', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(35, 'BMR-FE-G-04', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(36, 'BMR-FE-G-05', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(37, 'BMR-FE-G-06', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(38, 'BMR-FE-G-07', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(39, 'BMR-FE-G-08', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(40, 'BMR-FE-G-09', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(41, 'BMR-FE-G-10', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(42, 'BMR-FE-G-11', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(43, 'BMR-FE-G-12', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(44, 'BMR-FE-G-13', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(45, 'BMR-FE-G-14', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(46, 'BMR-FE-G-15', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(47, 'BMR-FE-G-16', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(48, 'BMR-FE-G-17', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(49, 'BMR-FE-G-18', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(50, 'BMR-FE-G-19', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(51, 'BMR-FE-G-20', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(52, 'BMR-FE-G-21', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(53, 'BMR-FE-G-22', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(54, 'BMR-FE-G-23', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(55, 'BMR-FE-G-24', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(56, 'BMR-FE-G-25', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(57, 'BMR-FE-G-26', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(58, 'BMR-FE-G-27', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(59, 'BMR-FE-G-28', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(60, 'BMR-FE-G-29', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(61, 'BMR-FE-G-30', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(62, 'BMR-FE-G-31', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(63, 'BMR-FE-G-32', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(64, 'BMR-FE-G-33', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(65, 'BMR-FE-G-34', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(66, 'BMR-FE-G-35', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(67, 'BMR-FE-G-36', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(68, 'BSN-FE-CC-01', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(69, 'BSN-FE-CC-02', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(70, 'BSN-FE-CC-03', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(71, 'BSN-FE-CC-04', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(72, 'BSN-FE-CC-05', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(73, 'BSN-FE-CC-06', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(74, 'BSN-FE-CC-07', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(75, 'BSN-FE-CC-08', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(76, 'BSN-FE-CC-09', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(77, 'BSN-FE-CC-10', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(78, 'BSN-FE-CC-11', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(79, 'BSN-FE-CC-12', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(80, 'BSN-FE-CC-13', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(81, 'BSN-FE-CC-14', 'ผงเคมีแห้ง', 10.00, 'available', '', '', '', NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(82, 'BSN-FE-PF-01', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(83, 'BSN-FE-PF-02', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 09:41:14'),
(84, 'CTK-FE-G-01', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(85, 'CTK-FE-G-02', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(86, 'CTK-FE-G-03', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(87, 'CTK-FE-G-04', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(88, 'CTK-FE-CC-01', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(89, 'CTK-FE-CC-02', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(90, 'CTK-FE-CC-03', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(91, 'CTK-FE-CC-04', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(92, 'CTK-FE-CC-05', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(93, 'CTK-FE-CC-06', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(94, 'CTK-FE-CC-07', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(95, 'CTK-FE-CC-08', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(96, 'CTK-FE-CC-09', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(97, 'CTK-FE-CC-10', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(98, 'CTK-FE-CC-11', 'CO2', 10.00, 'available', '', '', '', NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(99, 'CTK-FE-CC-12', 'CO2', 10.00, 'available', '', '', '', NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(100, 'CTK-FE-CC-13', 'CO2', 10.00, 'available', '', '', '', NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(101, 'CTK-FE-CC-14', 'CO2', 10.00, 'available', '', '', '', NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(102, 'CTK-FE-CC-15', 'CO2', 10.00, 'available', '', '', '', NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(103, 'CTK-FE-CC-16', 'CO2', 10.00, 'available', '', '', '', NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(104, 'CTK-FE-CC-17', 'CO2', 10.00, 'available', '', '', '', NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(105, 'CTK-FE-CC-18', 'CO2', 10.00, 'available', '', '', '', NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(106, 'CTK-FE-CC-19', 'CO2', 10.00, 'available', '', '', '', NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(107, 'CTK-FE-CC-20', 'CO2', 10.00, 'available', '', '', '', NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(108, 'CTK-FE-CC-21', 'CO2', 10.00, 'available', '', '', '', NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(109, 'CTK-FE-CC-22', 'CO2', 10.00, 'available', '', '', '', NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(110, 'CTK-FE-CC-23', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(111, 'CTK-FE-CC-24', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(112, 'CTK-FE-CC-25', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(113, 'CTK-FE-CC-26', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(114, 'CTK-FE-CC-27', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(115, 'CTK-FE-CC-28', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(116, 'CTK-FE-CC-29', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(117, 'CTK-FE-CC-30', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(118, 'CTK-FE-CC-31', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(119, 'CTK-FE-CC-32', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(120, 'CTK-FE-PF-01', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(121, 'CTK-FE-PF-02', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(122, 'CTK-FE-PF-03', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(123, 'CTK-FE-PF-04', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(124, 'CTK-FE-PF-05', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(125, 'CTK-FE-PF-06', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(126, 'CTK-FE-PF-07', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(127, 'CTK-FE-PF-08', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(128, 'CTK-FE-PF-09', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(129, 'CTK-FE-PF-10', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(130, 'CTK-FE-PF-11', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(131, 'CTK-FE-PF-12', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(132, 'CTK-FE-PF-13', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(133, 'CTK-FE-PF-14', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(134, 'CTK-FE-PF-15', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(135, 'CTK-FE-PF-16', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(136, 'CTK-FE-PF-17', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(137, 'CTK-FE-PF-18', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(138, 'CTK-FE-PF-19', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(139, 'CTK-FE-PF-20', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(140, 'WSN-FE-G-01', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(141, 'WSN-FE-G-02', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(142, 'WSN-FE-G-03', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(143, 'WSN-FE-G-04', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(144, 'WSN-FE-CC-01', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(145, 'WSN-FE-CC-02', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(146, 'WSN-FE-CC-03', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(147, 'WSN-FE-CC-04', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(148, 'WSN-FE-CC-05', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(149, 'WSN-FE-CC-06', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(150, 'WSN-FE-CC-07', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(151, 'WSN-FE-CC-08', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(152, 'WSN-FE-CC-09', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(153, 'WSN-FE-CC-10', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(154, 'WSN-FE-CC-11', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(155, 'WSN-FE-CC-12', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(156, 'WSN-FE-CC-13', 'CO2', 10.00, 'available', '', '', '', NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(157, 'WSN-FE-CC-14', 'CO2', 10.00, 'available', '', '', '', NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(158, 'WSN-FE-CC-15', 'CO2', 10.00, 'available', '', '', '', NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(159, 'WSN-FE-CC-16', 'CO2', 10.00, 'available', '', '', '', NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(160, 'WSN-FE-CC-17', 'CO2', 10.00, 'available', '', '', '', NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(161, 'WSN-FE-CC-18', 'CO2', 10.00, 'available', '', '', '', NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(162, 'WSN-FE-CC-19', 'CO2', 10.00, 'available', '', '', '', NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(163, 'WSN-FE-CC-20', 'CO2', 10.00, 'available', '', '', '', NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(164, 'WSN-FE-CC-21', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(165, 'WSN-FE-CC-22', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(166, 'WSN-FE-CC-23', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(167, 'WSN-FE-CC-24', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(168, 'WSN-FE-CC-25', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(169, 'WSN-FE-CC-26', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(170, 'WSN-FE-CC-27', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(171, 'WSN-FE-CC-28', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(172, 'WSN-FE-CC-29', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(173, 'WSN-FE-CC-30', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(174, 'WSN-FE-PF-01', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(175, 'WSN-FE-PF-02', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(176, 'WSN-FE-PF-03', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(177, 'WSN-FE-PF-04', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(178, 'WSN-FE-PF-05', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(179, 'WSN-FE-PF-06', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(180, 'WSN-FE-PF-07', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(181, 'WSN-FE-PF-08', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(182, 'WSN-FE-PF-09', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(183, 'WSN-FE-PF-10', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(184, 'WSN-FE-PF-11', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(185, 'WSN-FE-PF-12', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(186, 'WSN-FE-PF-13', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(187, 'WSN-FE-PF-14', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(188, 'WSN-FE-PF-15', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(189, 'WSN-FE-PF-16', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(190, 'WSN-FE-PF-17', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(191, 'WSN-FE-PF-18', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(192, 'WSN-FE-PF-19', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(193, 'WSN-FE-PF-20', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 14:07:37'),
(194, 'BKH-FE-G-01', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(195, 'BKH-FE-G-02', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(196, 'BKH-FE-G-03', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(197, 'BKH-FE-G-04', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(198, 'BKH-FE-CC-01', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(199, 'BKH-FE-CC-02', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(200, 'BKH-FE-CC-03', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(201, 'BKH-FE-CC-04', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(202, 'BKH-FE-CC-05', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(203, 'BKH-FE-CC-06', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(204, 'BKH-FE-CC-07', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(205, 'BKH-FE-CC-08', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(206, 'BKH-FE-CC-09', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(207, 'BKH-FE-CC-10', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(208, 'BKH-FE-CC-11', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(209, 'BKH-FE-CC-12', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(210, 'BKH-FE-CC-13', 'CO2', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(211, 'BKH-FE-CC-14', 'CO2', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(212, 'BKH-FE-CC-15', 'CO2', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(213, 'BKH-FE-CC-16', 'CO2', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(214, 'BKH-FE-CC-17', 'CO2', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(215, 'BKH-FE-CC-18', 'CO2', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(216, 'BKH-FE-CC-19', 'CO2', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(217, 'BKH-FE-CC-20', 'CO2', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(218, 'BKH-FE-CC-21', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(219, 'BKH-FE-CC-22', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(220, 'BKH-FE-CC-23', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(221, 'BKH-FE-CC-24', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(222, 'BKH-FE-CC-25', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(223, 'BKH-FE-CC-26', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(224, 'BKH-FE-CC-27', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(225, 'BKH-FE-CC-28', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(226, 'BKH-FE-CC-29', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(227, 'BKH-FE-CC-30', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(228, 'BKH-FE-PF-01', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(229, 'BKH-FE-PF-02', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(230, 'BKH-FE-PF-03', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(231, 'BKH-FE-PF-04', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(232, 'BKH-FE-PF-05', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(233, 'BKH-FE-PF-06', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(234, 'BKH-FE-PF-07', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(235, 'BKH-FE-PF-08', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(236, 'BKH-FE-PF-09', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(237, 'BKH-FE-PF-10', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(238, 'BKH-FE-PF-11', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(239, 'BKH-FE-PF-12', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(240, 'BKH-FE-PF-13', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(241, 'BKH-FE-PF-14', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(242, 'BKH-FE-PF-15', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(243, 'BKH-FE-PF-16', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(244, 'BKH-FE-PF-17', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(245, 'BKH-FE-PF-18', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(246, 'BKH-FE-PF-19', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(247, 'BKH-FE-PF-20', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 16:17:37'),
(248, 'TSH-FE-G-01', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(249, 'TSH-FE-G-02', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(250, 'TSH-FE-G-03', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(251, 'TSH-FE-G-04', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(252, 'TSH-FE-CC-01', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(253, 'TSH-FE-CC-02', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(254, 'TSH-FE-CC-03', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(255, 'TSH-FE-CC-04', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(256, 'TSH-FE-CC-05', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(257, 'TSH-FE-CC-06', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(258, 'TSH-FE-CC-07', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(259, 'TSH-FE-CC-08', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(260, 'TSH-FE-CC-09', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(261, 'TSH-FE-CC-10', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(262, 'TSH-FE-CC-11', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(263, 'TSH-FE-CC-12', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(264, 'TSH-FE-CC-21', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(265, 'TSH-FE-CC-22', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(266, 'TSH-FE-CC-23', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(267, 'TSH-FE-CC-24', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(268, 'TSH-FE-CC-25', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(269, 'TSH-FE-CC-26', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(270, 'TSH-FE-CC-27', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(271, 'TSH-FE-CC-28', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(272, 'TSH-FE-CC-29', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(273, 'TSH-FE-CC-30', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(274, 'TSH-FE-PF-01', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(275, 'TSH-FE-PF-02', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(276, 'TSH-FE-PF-03', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(277, 'TSH-FE-PF-04', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(278, 'TSH-FE-PF-05', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(279, 'TSH-FE-PF-06', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(280, 'TSH-FE-PF-07', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(281, 'TSH-FE-PF-08', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(282, 'TSH-FE-PF-09', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(283, 'TSH-FE-PF-10', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(284, 'TSH-FE-PF-11', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(285, 'TSH-FE-PF-12', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(286, 'TSH-FE-PF-13', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(287, 'TSH-FE-PF-14', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(288, 'TSH-FE-PF-15', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(289, 'TSH-FE-PF-16', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(290, 'TSH-FE-PF-17', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(291, 'TSH-FE-PF-18', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(292, 'TSH-FE-PF-19', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(293, 'TSH-FE-PF-20', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(294, 'TSH-FE-CC-13', 'CO2', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(295, 'TSH-FE-CC-14', 'CO2', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(296, 'TSH-FE-CC-15', 'CO2', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(297, 'TSH-FE-CC-16', 'CO2', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(298, 'TSH-FE-CC-17', 'CO2', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(299, 'TSH-FE-CC-18', 'CO2', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(300, 'TSH-FE-CC-19', 'CO2', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(301, 'TSH-FE-CC-20', 'CO2', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 18:58:57'),
(302, 'LAK-FE-G-01', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:16:08'),
(303, 'LAK-FE-G-02', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:16:08'),
(304, 'LAK-FE-G-03', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:16:08'),
(305, 'LAK-FE-G-04', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:16:08'),
(306, 'LAK-FE-CC-01', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:16:08'),
(307, 'LAK-FE-CC-02', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:16:08'),
(308, 'LAK-FE-CC-03', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:16:08'),
(309, 'LAK-FE-CC-04', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:16:08'),
(310, 'LAK-FE-CC-05', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:16:08'),
(311, 'LAK-FE-CC-06', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:16:08'),
(312, 'LAK-FE-CC-07', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:16:08'),
(313, 'LAK-FE-CC-08', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:16:08'),
(314, 'LAK-FE-CC-09', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:16:08'),
(315, 'LAK-FE-CC-10', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:16:08'),
(316, 'LAK-FE-CC-11', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:16:08'),
(317, 'LAK-FE-CC-12', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:16:08'),
(318, 'LAK-FE-CC-13', 'CO2', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:16:08'),
(319, 'LAK-FE-CC-14', 'CO2', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:16:08'),
(320, 'LAK-FE-CC-15', 'CO2', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:16:08'),
(321, 'LAK-FE-CC-16', 'CO2', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:16:08'),
(322, 'LAK-FE-CC-17', 'CO2', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:16:08'),
(323, 'LAK-FE-CC-18', 'CO2', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:16:08'),
(324, 'LAK-FE-CC-19', 'CO2', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:16:08'),
(325, 'LAK-FE-CC-20', 'CO2', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:16:08'),
(326, 'LAK-FE-CC-21', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:16:08'),
(327, 'LAK-FE-CC-22', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:16:08'),
(328, 'LAK-FE-PF-01', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:16:08'),
(329, 'LAK-FE-PF-02', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:16:08'),
(330, 'LAK-FE-PF-03', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:16:08'),
(331, 'LAK-FE-PF-04', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:16:08'),
(332, 'LAK-FE-PF-05', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:16:08'),
(333, 'LAK-FE-PF-06', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:16:08'),
(334, 'LAK-FE-PF-07', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:16:08'),
(335, 'LAK-FE-PF-08', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:16:08'),
(336, 'LAK-FE-PF-09', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:16:08'),
(337, 'LAK-FE-PF-10', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:16:08'),
(338, 'LAK-FE-PF-11', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:16:08'),
(339, 'LAK-FE-PF-12', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:16:08'),
(340, 'LAK-FE-PF-13', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:16:08'),
(341, 'LAK-FE-PF-14', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:16:08'),
(342, 'LAK-FE-PF-15', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:16:08'),
(343, 'LAK-FE-PF-16', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:16:08'),
(344, 'LAK-FE-PF-17', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:16:08'),
(345, 'LAK-FE-PF-18', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:16:08'),
(346, 'LAK-FE-PF-19', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:16:08'),
(347, 'LAK-FE-PF-20', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:16:08'),
(348, 'KHA-FE-G-01', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(349, 'KHA-FE-G-02', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(350, 'KHA-FE-G-03', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(351, 'KHA-FE-G-04', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(352, 'KHA-FE-G-05', 'CO2', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(353, 'KHA-FE-G-06', 'CO2', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(354, 'KHA-FE-CC-01', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(355, 'KHA-FE-CC-02', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(356, 'KHA-FE-CC-03', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(357, 'KHA-FE-CC-04', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(358, 'KHA-FE-CC-05', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(359, 'KHA-FE-CC-06', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(360, 'KHA-FE-CC-07', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(361, 'KHA-FE-CC-08', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(362, 'KHA-FE-CC-09', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(363, 'KHA-FE-CC-10', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(364, 'KHA-FE-CC-11', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(365, 'KHA-FE-CC-12', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(366, 'KHA-FE-CC-13', 'CO2', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(367, 'KHA-FE-CC-14', 'CO2', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(368, 'KHA-FE-CC-15', 'CO2', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(369, 'KHA-FE-CC-16', 'CO2', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(370, 'KHA-FE-CC-17', 'CO2', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(371, 'KHA-FE-CC-18', 'CO2', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(372, 'KHA-FE-CC-19', 'CO2', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(373, 'KHA-FE-CC-20', 'CO2', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(374, 'KHA-FE-CC-21', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(375, 'KHA-FE-CC-22', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(376, 'KHA-FE-CC-23', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(377, 'KHA-FE-CC-24', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(378, 'KHA-FE-CC-25', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(379, 'KHA-FE-CC-26', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(380, 'KHA-FE-CC-27', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(381, 'KHA-FE-CC-28', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(382, 'KHA-FE-CC-29', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(383, 'KHA-FE-CC-30', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(384, 'KHA-FE-PF-01', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(385, 'KHA-FE-PF-02', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(386, 'KHA-FE-PF-03', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(387, 'KHA-FE-PF-04', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(388, 'KHA-FE-PF-05', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(389, 'KHA-FE-PF-06', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(390, 'KHA-FE-PF-07', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(391, 'KHA-FE-PF-08', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(392, 'KHA-FE-PF-09', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(393, 'KHA-FE-PF-10', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(394, 'KHA-FE-PF-11', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(395, 'KHA-FE-PF-12', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(396, 'KHA-FE-PF-13', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(397, 'KHA-FE-PF-14', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(398, 'KHA-FE-PF-15', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(399, 'KHA-FE-PF-16', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(400, 'KHA-FE-PF-17', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(401, 'KHA-FE-PF-18', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(402, 'KHA-FE-PF-19', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(403, 'KHA-FE-PF-20', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 19:35:06'),
(404, 'DMG-FE-G-01', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(405, 'DMG-FE-G-02', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(406, 'DMG-FE-G-03', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(407, 'DMG-FE-G-04', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(408, 'DMG-FE-G-05', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(409, 'DMG-FE-G-06', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(410, 'DMG-FE-G-07', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(411, 'DMG-FE-G-08', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(412, 'DMG-FE-CC-01', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(413, 'DMG-FE-CC-02', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(414, 'DMG-FE-CC-03', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(415, 'DMG-FE-CC-04', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(416, 'DMG-FE-CC-05', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(417, 'DMG-FE-CC-06', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(418, 'DMG-FE-CC-07', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(419, 'DMG-FE-CC-08', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(420, 'DMG-FE-CC-09', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(421, 'DMG-FE-CC-10', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(422, 'DMG-FE-CC-11', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(423, 'DMG-FE-CC-12', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(424, 'DMG-FE-CC-13', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40');
INSERT INTO `fire_extinguishers` (`id`, `serial_no`, `type`, `size`, `status`, `brand`, `model`, `manufacturer`, `mfg_date`, `warranty_start`, `warranty_end`, `images`, `created_at`) VALUES
(425, 'DMG-FE-CC-14', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(426, 'DMG-FE-CC-15', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(427, 'DMG-FE-CC-16', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(428, 'DMG-FE-CC-17', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(429, 'DMG-FE-CC-18', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(430, 'DMG-FE-CC-19', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(431, 'DMG-FE-CC-20', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(432, 'DMG-FE-CC-21', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(433, 'DMG-FE-CC-22', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(434, 'DMG-FE-CC-23', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(435, 'DMG-FE-CC-24', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(436, 'DMG-FE-CC-25', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(437, 'DMG-FE-CC-26', 'CO2', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(438, 'DMG-FE-CC-27', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(439, 'DMG-FE-CC-28', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(440, 'DMG-FE-CC-29', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(441, 'DMG-FE-CC-30', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(442, 'DMG-FE-CC-31', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(443, 'DMG-FE-CC-32', 'CO2', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(444, 'DMG-FE-CC-33', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(445, 'DMG-FE-CC-34', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(446, 'DMG-FE-CC-35', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(447, 'DMG-FE-CC-36', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(448, 'DMG-FE-CC-37', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(449, 'DMG-FE-CC-38', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(450, 'DMG-FE-CC-39', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(451, 'DMG-FE-CC-40', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(452, 'DMG-FE-CC-41', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(453, 'DMG-FE-CC-42', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(454, 'DMG-FE-CC-43', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(455, 'DMG-FE-CC-44', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(456, 'DMG-FE-CC-45', 'CO2', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(457, 'DMG-FE-LD-01', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(458, 'DMG-FE-LD-02', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(459, 'DMG-FE-LD-03', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(460, 'DMG-FE-LD-04', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(461, 'DMG-FE-LD-05', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(462, 'DMG-FE-LD-06', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(463, 'DMG-FE-LD-07', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(464, 'DMG-FE-LD-08', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(465, 'DMG-FE-LD-09', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(466, 'DMG-FE-LD-10', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(467, 'DMG-FE-LD-11', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(468, 'DMG-FE-LD-12', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(469, 'DMG-FE-LD-13', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(470, 'DMG-FE-LD-14', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(471, 'DMG-FE-LD-15', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(472, 'DMG-FE-LD-16', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(473, 'DMG-FE-LD-17', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(474, 'DMG-FE-LD-18', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(475, 'DMG-FE-LD-19', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(476, 'DMG-FE-LD-20', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(477, 'DMG-FE-LD-21', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(478, 'DMG-FE-LD-22', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(479, 'DMG-FE-LD-23', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(480, 'DMG-FE-LD-24', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(481, 'DMG-FE-LD-25', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(482, 'DMG-FE-LD-26', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(483, 'DMG-FE-LD-27', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(484, 'DMG-FE-LD-28', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(485, 'DMG-FE-LD-29', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(486, 'DMG-FE-LD-30', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(487, 'DMG-FE-LD-31', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(488, 'DMG-FE-LD-32', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(489, 'DMG-FE-LD-33', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(490, 'DMG-FE-LD-34', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(491, 'DMG-FE-LD-35', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(492, 'DMG-FE-LD-36', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(493, 'DMG-FE-LD-37', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(494, 'DMG-FE-LD-38', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(495, 'DMG-FE-LD-39', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(496, 'DMG-FE-LD-40', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(497, 'DMG-FE-LD-41', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(498, 'DMG-FE-LD-42', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(499, 'DMG-FE-LD-43', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(500, 'DMG-FE-LD-44', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(501, 'DMG-FE-LD-45', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(502, 'DMG-FE-LD-46', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(503, 'DMG-FE-LD-47', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(504, 'DMG-FE-LD-48', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(505, 'DMG-FE-LD-49', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(506, 'DMG-FE-LD-50', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(507, 'DMG-FE-LD-51', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(508, 'DMG-FE-LD-52', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(509, 'DMG-FE-CT-01', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(510, 'DMG-FE-CT-02', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(511, 'DMG-FE-CT-03', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(512, 'DMG-FE-CT-04', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(513, 'DMG-FE-CT-05', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(514, 'DMG-FE-CT-06', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(515, 'DMG-FE-CT-07', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(516, 'DMG-FE-CT-08', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(517, 'DMG-FE-CT-09', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(518, 'DMG-FE-CT-10', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(519, 'DMG-FE-CT-11', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(520, 'DMG-FE-CT-12', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(521, 'DMG-FE-CT-13', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(522, 'DMG-FE-CT-14', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(523, 'DMG-FE-CT-15', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(524, 'DMG-FE-CT-16', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(525, 'DMG-FE-CT-17', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(526, 'DMG-FE-CT-18', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(527, 'DMG-FE-CT-19', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(528, 'DMG-FE-CT-20', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:00:40'),
(529, 'LHK-FE-PF-01', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:54:42'),
(530, 'LHK-FE-PF-02', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:54:42'),
(531, 'LHK-FE-PF-03', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:54:42'),
(532, 'LHK-FE-PF-04', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:54:42'),
(533, 'LHK-FE-PF-05', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:54:42'),
(534, 'LHK-FE-CC-01', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:54:42'),
(535, 'LHK-FE-CC-02', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:54:42'),
(536, 'LHK-FE-CC-03', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:54:42'),
(537, 'LHK-FE-CC-04', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:54:42'),
(538, 'LHK-FE-CC-05', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:54:42'),
(539, 'LHK-FE-CC-06', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:54:42'),
(540, 'LHK-FE-CC-07', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:54:42'),
(541, 'LHK-FE-CC-08', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:54:42'),
(542, 'LHK-FE-CC-09', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:54:42'),
(543, 'LHK-FE-CC-10', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:54:42'),
(544, 'LHK-FE-CC-11', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:54:42'),
(545, 'LHK-FE-CC-12', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:54:42'),
(546, 'LHK-FE-CC-13', 'CO2', 10.00, 'available', '', '', '', NULL, NULL, NULL, NULL, '2026-05-20 20:54:42'),
(547, 'LHK-FE-CC-14', 'CO2', 10.00, 'available', '', '', '', NULL, NULL, NULL, NULL, '2026-05-20 20:54:42'),
(548, 'LHK-FE-CC-15', 'CO2', 10.00, 'available', '', '', '', NULL, NULL, NULL, NULL, '2026-05-20 20:54:42'),
(549, 'LHK-FE-CC-16', 'CO2', 10.00, 'available', '', '', '', NULL, NULL, NULL, NULL, '2026-05-20 20:54:42'),
(550, 'LHK-FE-CC-17', 'CO2', 10.00, 'available', '', '', '', NULL, NULL, NULL, NULL, '2026-05-20 20:54:42'),
(551, 'LHK-FE-CC-18', 'CO2', 10.00, 'available', '', '', '', NULL, NULL, NULL, NULL, '2026-05-20 20:54:42'),
(552, 'LHK-FE-CC-19', 'CO2', 10.00, 'available', '', '', '', NULL, NULL, NULL, NULL, '2026-05-20 20:54:42'),
(553, 'LHK-FE-CC-20', 'CO2', 10.00, 'available', '', '', '', NULL, NULL, NULL, NULL, '2026-05-20 20:54:42'),
(554, 'LHK-FE-CC-21', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:54:42'),
(555, 'LHK-FE-CC-22', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:54:42'),
(556, 'LHK-FE-CC-23', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:54:42'),
(557, 'LHK-FE-CC-24', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:54:42'),
(558, 'LHK-FE-CC-25', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:54:42'),
(559, 'LHK-FE-CC-26', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:54:42'),
(560, 'LHK-FE-CC-27', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:54:42'),
(561, 'LHK-FE-CC-28', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:54:42'),
(562, 'LHK-FE-CC-29', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:54:42'),
(563, 'LHK-FE-CC-30', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:54:42'),
(564, 'LHK-FE-CC-31', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:54:42'),
(565, 'LHK-FE-CC-32', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:54:42'),
(566, 'LHK-FE-CC-33', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:54:42'),
(567, 'LHK-FE-CC-34', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:54:42'),
(568, 'LHK-FE-CC-35', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:54:42'),
(569, 'LHK-FE-CC-36', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:54:42'),
(570, 'LHK-FE-CC-37', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 20:54:42'),
(571, 'RST-FE-LD-01', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:31:46'),
(572, 'RST-FE-LD-02', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:31:46'),
(573, 'RST-FE-LD-03', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:31:46'),
(574, 'RST-FE-LD-04', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:31:46'),
(575, 'RST-FE-LD-05', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:31:46'),
(576, 'RST-FE-LD-06', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:31:46'),
(577, 'RST-FE-LD-07', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:31:46'),
(578, 'RST-FE-LD-08', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:31:46'),
(579, 'RST-FE-CT-01', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:31:46'),
(580, 'RST-FE-CT-02', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:31:46'),
(581, 'RST-FE-CT-03', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:31:46'),
(582, 'RST-FE-CT-04', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:31:46'),
(583, 'RST-FE-CT-05', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:31:46'),
(584, 'RST-FE-CT-06', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:31:46'),
(585, 'RST-FE-CT-07', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:31:46'),
(586, 'RST-FE-CT-08', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:31:46'),
(587, 'RST-FE-CT-09', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:31:46'),
(588, 'RST-FE-CT-10', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:31:46'),
(589, 'RST-FE-CT-11', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:31:46'),
(590, 'RST-FE-CT-12', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:31:46'),
(591, 'RST-FE-CT-13', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:31:46'),
(592, 'RST-FE-CT-14', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:31:46'),
(593, 'RST-FE-CT-15', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:31:46'),
(594, 'RST-FE-CT-16', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:31:46'),
(595, 'RST-FE-CT-17', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:31:46'),
(596, 'RST-FE-CT-18', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:31:46'),
(597, 'RST-FE-CT-19', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:31:46'),
(598, 'RST-FE-CT-20', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:31:46'),
(599, 'RST-FE-CT-21', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:31:46'),
(600, 'RST-FE-CT-22', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:31:46'),
(601, 'RST-FE-CT-23', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:31:46'),
(602, 'RST-FE-CT-24', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:31:46'),
(603, 'RST-FE-CT-25', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:31:46'),
(604, 'RST-FE-CT-26', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:31:46'),
(605, 'RST-FE-CC-01', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:34:51'),
(606, 'RST-FE-CC-02', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:34:51'),
(607, 'RST-FE-CC-03', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:34:51'),
(608, 'RST-FE-CC-04', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:34:51'),
(609, 'RST-FE-CC-05', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:34:51'),
(610, 'RST-FE-CC-06', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:34:51'),
(611, 'RST-FE-CC-07', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:34:51'),
(612, 'RST-FE-CC-08', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:34:51'),
(613, 'RST-FE-CC-09', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:34:51'),
(614, 'RST-FE-CC-10', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:34:51'),
(615, 'RST-FE-CC-11', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:34:51'),
(616, 'RST-FE-CC-12', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:34:51'),
(617, 'RST-FE-CC-13', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:34:51'),
(618, 'RST-FE-CC-14', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:34:51'),
(619, 'RST-FE-CC-15', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:34:51'),
(620, 'RST-FE-CC-16', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:34:51'),
(621, 'RST-FE-CC-17', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:34:51'),
(622, 'RST-FE-CC-18', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:34:51'),
(623, 'RST-FE-CC-19', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:34:51'),
(624, 'RST-FE-CC-20', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:34:51'),
(625, 'RST-FE-CC-21', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:34:51'),
(626, 'RST-FE-CC-22', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:34:51'),
(627, 'RST-FE-CC-23', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:34:51'),
(628, 'RST-FE-CC-24', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:34:51'),
(629, 'RST-FE-CC-25', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:34:51'),
(630, 'RST-FE-CC-26', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:34:51'),
(631, 'RST-FE-CC-27', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:34:51'),
(632, 'RST-FE-CC-28', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:34:51'),
(633, 'RST-FE-CC-29', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:34:51'),
(634, 'RST-FE-CC-30', 'ผงเคมีแห้ง', 10.00, 'available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-20 21:34:51');

-- --------------------------------------------------------

--
-- Table structure for table `fire_locations`
--

CREATE TABLE `fire_locations` (
  `id` int(11) NOT NULL,
  `serial_no` varchar(100) DEFAULT NULL,
  `station_name` varchar(255) NOT NULL,
  `location_building` varchar(255) DEFAULT NULL,
  `location_detail` varchar(255) DEFAULT NULL,
  `is_fhc` tinyint(1) NOT NULL DEFAULT 0,
  `fhc_num` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `install_date` date DEFAULT NULL,
  `previous_station` varchar(255) DEFAULT NULL,
  `previous_detail` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `fire_locations`
--

INSERT INTO `fire_locations` (`id`, `serial_no`, `station_name`, `location_building`, `location_detail`, `is_fhc`, `fhc_num`, `created_at`, `install_date`, `previous_station`, `previous_detail`) VALUES
(5, 'TLC-FE-G-01', 'TLC', 'ชั้น G', 'FHC 01', 0, '', '2026-05-20 09:29:15', '2026-05-01', 'TLC', 'FHC 01'),
(6, 'TLC-FE-G-02', 'TLC', 'ชั้น G', 'FHC 02', 0, NULL, '2026-05-20 09:29:15', NULL, NULL, NULL),
(7, 'TLC-FE-G-03', 'TLC', 'ชั้น G', 'ห้องช่าง', 0, NULL, '2026-05-20 09:29:15', NULL, NULL, NULL),
(8, 'TLC-FE-G-04', 'TLC', 'ชั้น G', 'ห้องเก็บของ', 0, NULL, '2026-05-20 09:29:15', NULL, NULL, NULL),
(9, 'TLC-FE-G-05', 'TLC', 'ชั้น G', 'ห้องอาณัติสัญญาณและระบบสื่อสาร', 0, NULL, '2026-05-20 09:29:15', NULL, NULL, NULL),
(10, 'TLC-FE-G-06', 'TLC', 'ชั้น G', 'ห้อง SOR', 0, NULL, '2026-05-20 09:29:15', NULL, NULL, NULL),
(11, 'TLC-FE-G-07', 'TLC', 'ชั้น G', 'ห้องขายตั๋ว', 0, NULL, '2026-05-20 09:29:15', NULL, NULL, NULL),
(12, 'TLC-FE-G-08', 'TLC', 'ชั้น G', 'โถงที่นั่งรอรถไฟ', 0, NULL, '2026-05-20 09:29:15', NULL, NULL, NULL),
(13, 'TLC-FE-G-09', 'TLC', 'ชั้น G', 'โถงที่นั่งรอรถไฟ', 0, NULL, '2026-05-20 09:29:15', NULL, NULL, NULL),
(14, 'TLC-FE-G-10', 'TLC', 'ชั้น G', 'หน้าลิฟต์ L2', 0, NULL, '2026-05-20 09:29:15', NULL, NULL, NULL),
(15, 'TLC-FE-G-11', 'TLC', 'ชั้น G', 'ชานชาลา 1', 0, NULL, '2026-05-20 09:29:15', NULL, NULL, NULL),
(16, 'TLC-FE-G-12', 'TLC', 'ชั้น G', 'ชานชาลา 1', 0, NULL, '2026-05-20 09:29:15', NULL, NULL, NULL),
(17, 'TLC-FE-G-13', 'TLC', 'ชั้น G', 'อุโมงค์ A', 0, NULL, '2026-05-20 09:29:15', NULL, NULL, NULL),
(18, 'TLC-FE-G-14', 'TLC', 'ชั้น G', 'ชานชาลา 2', 0, NULL, '2026-05-20 09:29:15', NULL, NULL, NULL),
(19, 'TLC-FE-G-15', 'TLC', 'ชั้น G', 'ชานชาลา 2', 0, NULL, '2026-05-20 09:29:15', NULL, NULL, NULL),
(20, 'TLC-FE-G-16', 'TLC', 'ชั้น G', 'ชานชาลา 2', 0, NULL, '2026-05-20 09:29:15', NULL, NULL, NULL),
(21, 'TLC-FE-G-17', 'TLC', 'ชั้น G', 'ห้องไฟฟ้า', 0, NULL, '2026-05-20 09:29:15', NULL, NULL, NULL),
(22, 'TLC-FE-G-18', 'TLC', 'ชั้น G', 'ห้องปฐมพยาบาล', 0, NULL, '2026-05-20 09:29:15', NULL, NULL, NULL),
(23, 'TLC-FE-G-19', 'TLC', 'ชั้น G', 'ห้อง SOR', 0, NULL, '2026-05-20 09:29:15', NULL, NULL, NULL),
(24, 'TLC-FE-G-20', 'TLC', 'ชั้น G', 'อุโมงค์ C', 0, NULL, '2026-05-20 09:29:15', NULL, NULL, NULL),
(25, 'TLC-FE-G-21', 'TLC', 'ชั้น G', 'ห้องพักพนักงานชาย', 0, NULL, '2026-05-20 09:29:15', NULL, NULL, NULL),
(26, 'TLC-FE-G-22', 'TLC', 'ชั้น G', 'ห้องนายสถานี LD', 0, NULL, '2026-05-20 09:29:15', NULL, NULL, NULL),
(27, 'TLC-FE-G-23', 'TLC', 'ชั้น G', 'ห้องตรวจนับ (Audit)', 0, NULL, '2026-05-20 09:29:15', NULL, NULL, NULL),
(28, 'TLC-FE-G-24', 'TLC', 'ชั้น G', 'ห้องแบตเตอรี่', 0, NULL, '2026-05-20 09:29:15', NULL, NULL, NULL),
(29, 'TLC-FE-G-25', 'TLC', 'ชั้น G', 'อุโมงค์ C', 0, NULL, '2026-05-20 09:29:15', NULL, NULL, NULL),
(30, 'TLC-FE-G-26', 'TLC', 'ชั้น G', 'อุโมงค์ B', 0, NULL, '2026-05-20 09:29:15', NULL, NULL, NULL),
(31, 'TLC-FE-G-27', 'TLC', 'ชั้น G', 'ห้องพักพนักงานหญิง', 0, NULL, '2026-05-20 09:29:15', NULL, NULL, NULL),
(32, 'BMR-FE-G-01', 'BMR', 'ชั้น G', 'หน้าห้องอาณัติสัญญาณฯ', 0, NULL, '2026-05-20 13:34:05', NULL, NULL, NULL),
(33, 'BMR-FE-G-02', 'BMR', 'ชั้น G', 'ห้องไฟฟ้า', 0, NULL, '2026-05-20 13:34:05', NULL, NULL, NULL),
(34, 'BMR-FE-G-03', 'BMR', 'ชั้น G', 'หน้าห้องแบตเตอรี่', 0, NULL, '2026-05-20 13:34:05', NULL, NULL, NULL),
(35, 'BMR-FE-G-04', 'BMR', 'ชั้น G', 'หน้าห้องไฟฟ้าสำรอง', 0, NULL, '2026-05-20 13:34:05', NULL, NULL, NULL),
(36, 'BMR-FE-G-05', 'BMR', 'ชั้น G', 'หน้าห้องตรวจนับ', 0, NULL, '2026-05-20 13:34:05', NULL, NULL, NULL),
(37, 'BMR-FE-G-06', 'BMR', 'ชั้น G', 'หน้าห้องพยาบาล', 0, NULL, '2026-05-20 13:34:05', NULL, NULL, NULL),
(38, 'BMR-FE-G-07', 'BMR', 'ชั้น G', 'FHC 02', 0, '', '2026-05-20 13:34:05', NULL, NULL, NULL),
(39, 'BMR-FE-G-08', 'BMR', 'ชั้น G', 'ทางขึ้นรถไฟ LD', 0, NULL, '2026-05-20 13:34:05', NULL, NULL, NULL),
(40, 'BMR-FE-G-09', 'BMR', 'ชั้น G', 'ห้องตำรวจรถไฟ', 0, NULL, '2026-05-20 13:34:05', NULL, NULL, NULL),
(41, 'BMR-FE-G-10', 'BMR', 'ชั้น G', 'FHC 03', 0, '', '2026-05-20 13:34:05', NULL, NULL, NULL),
(42, 'BMR-FE-G-11', 'BMR', 'ชั้น G', 'หน้าห้อง SOR', 0, NULL, '2026-05-20 13:34:05', NULL, NULL, NULL),
(43, 'BMR-FE-G-12', 'BMR', 'ชั้น G', 'ทางลงบันไดเลื่อน ไปชานชาลา 1,4', 0, NULL, '2026-05-20 13:34:05', NULL, NULL, NULL),
(44, 'BMR-FE-G-13', 'BMR', 'ชั้น G', 'ทางขึ้นบันไดเลื่อน ไปสถานี', 0, NULL, '2026-05-20 13:34:05', NULL, NULL, NULL),
(45, 'BMR-FE-G-14', 'BMR', 'ชั้น G', 'ชานชาลา 1', 0, NULL, '2026-05-20 13:34:05', NULL, NULL, NULL),
(46, 'BMR-FE-G-15', 'BMR', 'ชั้น G', 'ชานชาลา 1', 0, NULL, '2026-05-20 13:34:05', NULL, NULL, NULL),
(47, 'BMR-FE-G-16', 'BMR', 'ชั้น G', 'ชานชาลา 1', 0, NULL, '2026-05-20 13:34:05', NULL, NULL, NULL),
(48, 'BMR-FE-G-17', 'BMR', 'ชั้น G', 'ชานชาลา 2', 0, NULL, '2026-05-20 13:34:05', NULL, NULL, NULL),
(49, 'BMR-FE-G-18', 'BMR', 'ชั้น G', 'ชานชาลา 2', 0, NULL, '2026-05-20 13:34:05', NULL, NULL, NULL),
(50, 'BMR-FE-G-19', 'BMR', 'ชั้น G', 'ทางลงบันไดข้ามฝั่ง', 0, NULL, '2026-05-20 13:34:05', NULL, NULL, NULL),
(51, 'BMR-FE-G-20', 'BMR', 'ชั้น G', 'ทางลงบันไดข้ามฝั่ง', 0, NULL, '2026-05-20 13:34:05', NULL, NULL, NULL),
(52, 'BMR-FE-G-21', 'BMR', 'ชั้น G', 'ลิฟต์ L4', 0, NULL, '2026-05-20 13:34:05', NULL, NULL, NULL),
(53, 'BMR-FE-G-22', 'BMR', 'ชั้น G', 'ทางลงบันไดชานชาลา 4 ฝั่งไปตลิ่งชัน', 0, NULL, '2026-05-20 13:34:05', NULL, NULL, NULL),
(54, 'BMR-FE-G-23', 'BMR', 'ชั้น G', 'ทางลงบันไดเลื่อน 4', 0, NULL, '2026-05-20 13:34:05', NULL, NULL, NULL),
(55, 'BMR-FE-G-24', 'BMR', 'ชั้น G', 'ทางลงบันไดชานชาลา 4 ฝั่งไปบางซื่อ', 0, NULL, '2026-05-20 13:34:05', NULL, NULL, NULL),
(56, 'BMR-FE-G-25', 'BMR', 'ชั้น G', 'ลิฟต์ L1', 0, NULL, '2026-05-20 13:34:05', NULL, NULL, NULL),
(57, 'BMR-FE-G-26', 'BMR', 'ชั้น G', 'ชานชาลา 2', 0, NULL, '2026-05-20 13:34:05', NULL, NULL, NULL),
(58, 'BMR-FE-G-27', 'BMR', 'ชั้น G', 'ชานชาลา 2', 0, NULL, '2026-05-20 13:34:05', NULL, NULL, NULL),
(59, 'BMR-FE-G-28', 'BMR', 'ชั้น G', 'ทางออกชานชาลา 2', 0, NULL, '2026-05-20 13:34:05', NULL, NULL, NULL),
(60, 'BMR-FE-G-29', 'BMR', 'ชั้น G', 'ทางออกชานชาลา 2', 0, NULL, '2026-05-20 13:34:05', NULL, NULL, NULL),
(61, 'BMR-FE-G-30', 'BMR', 'ชั้น G', 'ชานชาลา 2', 0, NULL, '2026-05-20 13:34:05', NULL, NULL, NULL),
(62, 'BMR-FE-G-31', 'BMR', 'ชั้น G', 'ชานชาลา 3 ฝั่งบางซื่อ', 0, NULL, '2026-05-20 13:34:05', NULL, NULL, NULL),
(63, 'BMR-FE-G-32', 'BMR', 'ชั้น G', 'ชานชาลา 2', 0, NULL, '2026-05-20 13:34:05', NULL, NULL, NULL),
(64, 'BMR-FE-G-33', 'BMR', 'ชั้น G', 'อุโมงค์บันไดเลื่อนชานชาลา 2', 0, NULL, '2026-05-20 13:34:05', NULL, NULL, NULL),
(65, 'BMR-FE-G-34', 'BMR', 'ชั้น G', 'อุโมงค์บันไดเลื่อนชานชาลา 2', 0, NULL, '2026-05-20 13:34:05', NULL, NULL, NULL),
(66, 'BMR-FE-G-35', 'BMR', 'ชั้น G', 'ทางลงบันไดชานชาลา 2 ฝั่งไปบางซื่อ', 0, NULL, '2026-05-20 13:34:05', NULL, NULL, NULL),
(67, 'BMR-FE-G-36', 'BMR', 'ชั้น G', 'ระหว่างชานชาลา 2 - 3', 0, NULL, '2026-05-20 13:34:05', NULL, NULL, NULL),
(68, 'BSN-FE-CC-01', 'BSN', 'ชั้น CC', '', 1, 'FHC-CC-01', '2026-05-20 13:44:16', NULL, NULL, NULL),
(69, 'BSN-FE-CC-02', 'BSN', 'ชั้น CC', '', 1, 'FHC-CC-02', '2026-05-20 13:44:16', NULL, NULL, NULL),
(70, 'BSN-FE-CC-03', 'BSN', 'ชั้น CC', '', 1, 'FHC-CC-04', '2026-05-20 13:44:16', NULL, NULL, NULL),
(71, 'BSN-FE-CC-04', 'BSN', 'ชั้น CC', '', 1, 'FHC-CC-05', '2026-05-20 13:44:16', NULL, NULL, NULL),
(72, 'BSN-FE-CC-05', 'BSN', 'ชั้น CC', 'หน้าห้อง Generator', 0, '', '2026-05-20 13:44:16', NULL, NULL, NULL),
(73, 'BSN-FE-CC-06', 'BSN', 'ชั้น CC', 'หน้าห้องน้ำ', 0, '', '2026-05-20 13:44:16', NULL, NULL, NULL),
(74, 'BSN-FE-CC-07', 'BSN', 'ชั้น CC', 'หน้าห้องนายสถานี', 0, '', '2026-05-20 13:44:16', NULL, NULL, NULL),
(75, 'BSN-FE-CC-08', 'BSN', 'ชั้น CC', 'หน้าห้องปฐมพยาบาล', 0, '', '2026-05-20 13:44:16', NULL, NULL, NULL),
(76, 'BSN-FE-CC-09', 'BSN', 'ชั้น CC', 'ห้องนายสถานี', 0, '', '2026-05-20 13:44:16', NULL, NULL, NULL),
(77, 'BSN-FE-CC-10', 'BSN', 'ชั้น CC', 'ห้อง TVM ROOM OFFICE', 0, '', '2026-05-20 13:44:16', NULL, NULL, NULL),
(78, 'BSN-FE-CC-11', 'BSN', 'ชั้น CC', 'ห้องพักพนักงาน', 0, '', '2026-05-20 13:44:16', NULL, NULL, NULL),
(79, 'BSN-FE-CC-12', 'BSN', 'ชั้น CC', 'ห้อง TVM ฝั่ง MRT', 0, '', '2026-05-20 13:49:09', NULL, NULL, NULL),
(80, 'BSN-FE-CC-13', 'BSN', 'ชั้น CC', 'ห้อง AUDIT', 0, '', '2026-05-20 13:49:09', NULL, NULL, NULL),
(81, 'BSN-FE-CC-14', 'BSN', 'ชั้น CC', 'ห้อง TVM ฝั่ง OFFICE', 0, '', '2026-05-20 13:49:09', NULL, NULL, NULL),
(82, 'BSN-FE-PF-01', 'BSN', 'ชั้น PF', '', 1, 'FHC-PF-01', '2026-05-20 13:49:09', NULL, NULL, NULL),
(83, 'BSN-FE-PF-02', 'BSN', 'ชั้น PF', '', 1, 'FHC-PF-02', '2026-05-20 13:49:09', NULL, NULL, NULL),
(84, 'CTK-FE-G-01', 'CTK', 'ชั้น G', 'GL.1A', 1, 'FHC-G-01', '2026-05-20 15:47:06', NULL, NULL, NULL),
(85, 'CTK-FE-G-02', 'CTK', 'ชั้น G', 'GL.1B', 1, 'FHC-G-02', '2026-05-20 15:47:06', NULL, NULL, NULL),
(86, 'CTK-FE-G-03', 'CTK', 'ชั้น G', 'GL.8A', 1, 'FHC-G-03', '2026-05-20 15:47:06', NULL, NULL, NULL),
(87, 'CTK-FE-G-04', 'CTK', 'ชั้น G', 'GL.8B', 1, 'FHC-G-04', '2026-05-20 15:47:06', NULL, NULL, NULL),
(88, 'CTK-FE-CC-01', 'CTK', 'ชั้น CC', 'GL.1A', 1, 'FHC-CC-01', '2026-05-20 15:47:06', NULL, NULL, NULL),
(89, 'CTK-FE-CC-02', 'CTK', 'ชั้น CC', 'GL.1B', 1, 'FHC-CC-02', '2026-05-20 15:47:06', NULL, NULL, NULL),
(90, 'CTK-FE-CC-03', 'CTK', 'ชั้น CC', 'GL.3A', 1, 'FHC-CC-03', '2026-05-20 15:47:06', NULL, NULL, NULL),
(91, 'CTK-FE-CC-04', 'CTK', 'ชั้น CC', 'GL.3B', 1, 'FHC-CC-04', '2026-05-20 15:47:06', NULL, NULL, NULL),
(92, 'CTK-FE-CC-05', 'CTK', 'ชั้น CC', 'GL.4A', 1, 'FHC-CC-05', '2026-05-20 15:47:06', NULL, NULL, NULL),
(93, 'CTK-FE-CC-06', 'CTK', 'ชั้น CC', 'GL.5A', 1, 'FHC-CC-06', '2026-05-20 15:47:06', NULL, NULL, NULL),
(94, 'CTK-FE-CC-07', 'CTK', 'ชั้น CC', 'GL.5A', 1, 'FHC-CC-07', '2026-05-20 15:47:06', NULL, NULL, NULL),
(95, 'CTK-FE-CC-08', 'CTK', 'ชั้น CC', 'GL.5B', 1, 'FHC-CC-08', '2026-05-20 15:47:06', NULL, NULL, NULL),
(96, 'CTK-FE-CC-09', 'CTK', 'ชั้น CC', 'GL.6A', 1, 'FHC-CC-09', '2026-05-20 15:47:06', NULL, NULL, NULL),
(97, 'CTK-FE-CC-10', 'CTK', 'ชั้น CC', 'GL.6B', 1, 'FHC-CC-10', '2026-05-20 15:47:06', NULL, NULL, NULL),
(98, 'CTK-FE-CC-11', 'CTK', 'ชั้น CC', 'GL.8A', 1, 'FHC-CC-11', '2026-05-20 15:47:06', NULL, NULL, NULL),
(99, 'CTK-FE-CC-12', 'CTK', 'ชั้น CC', 'GL.8B', 1, 'FHC-CC-12', '2026-05-20 15:47:06', NULL, NULL, NULL),
(100, 'CTK-FE-CC-13', 'CTK', 'ชั้น CC', 'GL.9B', 1, 'FHC-CC-13', '2026-05-20 15:47:06', NULL, NULL, NULL),
(101, 'CTK-FE-CC-14', 'CTK', 'ชั้น CC', 'GL.9B', 1, 'FHC-CC-14', '2026-05-20 15:47:06', NULL, NULL, NULL),
(102, 'CTK-FE-CC-15', 'CTK', 'ชั้น CC', 'ห้อง SIGNALING', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(103, 'CTK-FE-CC-16', 'CTK', 'ชั้น CC', 'ห้อง SIGNALING BATT', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(104, 'CTK-FE-CC-17', 'CTK', 'ชั้น CC', 'ห้อง COMMUNICATION', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(105, 'CTK-FE-CC-18', 'CTK', 'ชั้น CC', 'ห้อง UPS/BATT', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(106, 'CTK-FE-CC-19', 'CTK', 'ชั้น CC', 'ห้อง LV 1', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(107, 'CTK-FE-CC-20', 'CTK', 'ชั้น CC', 'ห้อง LV 2', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(108, 'CTK-FE-CC-21', 'CTK', 'ชั้น CC', 'ห้อง HV 1', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(109, 'CTK-FE-CC-22', 'CTK', 'ชั้น CC', 'ห้อง HV 2', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(110, 'CTK-FE-CC-23', 'CTK', 'ชั้น CC', 'GL.1A', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(111, 'CTK-FE-CC-24', 'CTK', 'ชั้น CC', 'GL.1B', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(112, 'CTK-FE-CC-25', 'CTK', 'ชั้น CC', 'GL.2A', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(113, 'CTK-FE-CC-26', 'CTK', 'ชั้น CC', 'GL.2B', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(114, 'CTK-FE-CC-27', 'CTK', 'ชั้น CC', 'GL.4A', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(115, 'CTK-FE-CC-28', 'CTK', 'ชั้น CC', 'GL.4B', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(116, 'CTK-FE-CC-29', 'CTK', 'ชั้น CC', 'GL.7A', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(117, 'CTK-FE-CC-30', 'CTK', 'ชั้น CC', 'GL.7B', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(118, 'CTK-FE-CC-31', 'CTK', 'ชั้น CC', 'GL.8A', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(119, 'CTK-FE-CC-32', 'CTK', 'ชั้น CC', 'GL.8B', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(120, 'CTK-FE-PF-01', 'CTK', 'ชั้น PF', 'GL.1A', 1, 'FHC-PF-01', '2026-05-20 15:47:06', NULL, NULL, NULL),
(121, 'CTK-FE-PF-02', 'CTK', 'ชั้น PF', 'GL.1B', 1, 'FHC-PF-02', '2026-05-20 15:47:06', NULL, NULL, NULL),
(122, 'CTK-FE-PF-03', 'CTK', 'ชั้น PF', 'GL.3A', 1, 'FHC-PF-03', '2026-05-20 15:47:06', NULL, NULL, NULL),
(123, 'CTK-FE-PF-04', 'CTK', 'ชั้น PF', 'GL.3B', 1, 'FHC-PF-04', '2026-05-20 15:47:06', NULL, NULL, NULL),
(124, 'CTK-FE-PF-05', 'CTK', 'ชั้น PF', 'GL.5A', 1, 'FHC-PF-05', '2026-05-20 15:47:06', NULL, NULL, NULL),
(125, 'CTK-FE-PF-06', 'CTK', 'ชั้น PF', 'GL.5B', 1, 'FHC-PF-06', '2026-05-20 15:47:06', NULL, NULL, NULL),
(126, 'CTK-FE-PF-07', 'CTK', 'ชั้น PF', 'GL.6A', 1, 'FHC-PF-07', '2026-05-20 15:47:06', NULL, NULL, NULL),
(127, 'CTK-FE-PF-08', 'CTK', 'ชั้น PF', 'GL.6B', 1, 'FHC-PF-08', '2026-05-20 15:47:06', NULL, NULL, NULL),
(128, 'CTK-FE-PF-09', 'CTK', 'ชั้น PF', 'GL.8A', 1, 'FHC-PF-09', '2026-05-20 15:47:06', NULL, NULL, NULL),
(129, 'CTK-FE-PF-10', 'CTK', 'ชั้น PF', 'GL.8B', 1, 'FHC-PF-10', '2026-05-20 15:47:06', NULL, NULL, NULL),
(130, 'CTK-FE-PF-11', 'CTK', 'ชั้น PF', 'GL.1A', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(131, 'CTK-FE-PF-12', 'CTK', 'ชั้น PF', 'GL.1B', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(132, 'CTK-FE-PF-13', 'CTK', 'ชั้น PF', 'GL.2A', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(133, 'CTK-FE-PF-14', 'CTK', 'ชั้น PF', 'GL.2B', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(134, 'CTK-FE-PF-15', 'CTK', 'ชั้น PF', 'GL.4A', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(135, 'CTK-FE-PF-16', 'CTK', 'ชั้น PF', 'GL.4B', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(136, 'CTK-FE-PF-17', 'CTK', 'ชั้น PF', 'GL.7A', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(137, 'CTK-FE-PF-18', 'CTK', 'ชั้น PF', 'GL.7B', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(138, 'CTK-FE-PF-19', 'CTK', 'ชั้น PF', 'GL.8A', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(139, 'CTK-FE-PF-20', 'CTK', 'ชั้น PF', 'GL.8B', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(140, 'WSN-FE-G-01', 'WSN', 'ชั้น G', 'GL.1A', 1, 'FHC-G-01', '2026-05-20 15:47:06', NULL, NULL, NULL),
(141, 'WSN-FE-G-02', 'WSN', 'ชั้น G', 'GL.8A', 1, 'FHC-G-02', '2026-05-20 15:47:06', NULL, NULL, NULL),
(142, 'WSN-FE-G-03', 'WSN', 'ชั้น G', 'GL.1B', 1, 'FHC-G-03', '2026-05-20 15:47:06', NULL, NULL, NULL),
(143, 'WSN-FE-G-04', 'WSN', 'ชั้น G', 'GL.8B', 1, 'FHC-G-04', '2026-05-20 15:47:06', NULL, NULL, NULL),
(144, 'WSN-FE-CC-01', 'WSN', 'ชั้น CC', 'GL.1A', 1, 'FHC-CC-01', '2026-05-20 15:47:06', NULL, NULL, NULL),
(145, 'WSN-FE-CC-02', 'WSN', 'ชั้น CC', 'GL.1B', 1, 'FHC-CC-02', '2026-05-20 15:47:06', NULL, NULL, NULL),
(146, 'WSN-FE-CC-03', 'WSN', 'ชั้น CC', 'GL.3A', 1, 'FHC-CC-03', '2026-05-20 15:47:06', NULL, NULL, NULL),
(147, 'WSN-FE-CC-04', 'WSN', 'ชั้น CC', 'GL.3B', 1, 'FHC-CC-04', '2026-05-20 15:47:06', NULL, NULL, NULL),
(148, 'WSN-FE-CC-05', 'WSN', 'ชั้น CC', 'GL.5A', 1, 'FHC-CC-05', '2026-05-20 15:47:06', NULL, NULL, NULL),
(149, 'WSN-FE-CC-06', 'WSN', 'ชั้น CC', 'GL.5B', 1, 'FHC-CC-06', '2026-05-20 15:47:06', NULL, NULL, NULL),
(150, 'WSN-FE-CC-07', 'WSN', 'ชั้น CC', 'GL.6A', 1, 'FHC-CC-07', '2026-05-20 15:47:06', NULL, NULL, NULL),
(151, 'WSN-FE-CC-08', 'WSN', 'ชั้น CC', 'GL.6B', 1, 'FHC-CC-08', '2026-05-20 15:47:06', NULL, NULL, NULL),
(152, 'WSN-FE-CC-09', 'WSN', 'ชั้น CC', 'GL.8A', 1, 'FHC-CC-09', '2026-05-20 15:47:06', NULL, NULL, NULL),
(153, 'WSN-FE-CC-10', 'WSN', 'ชั้น CC', 'GL.8B', 1, 'FHC-CC-10', '2026-05-20 15:47:06', NULL, NULL, NULL),
(154, 'WSN-FE-CC-11', 'WSN', 'ชั้น CC', 'ห้อง M&E', 1, 'FHC-CC-11', '2026-05-20 15:47:06', NULL, NULL, NULL),
(155, 'WSN-FE-CC-12', 'WSN', 'ชั้น CC', 'ห้อง M&E', 1, 'FHC-CC-12', '2026-05-20 15:47:06', NULL, NULL, NULL),
(156, 'WSN-FE-CC-13', 'WSN', 'ชั้น CC', 'ห้อง SIGNALLING', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(157, 'WSN-FE-CC-14', 'WSN', 'ชั้น CC', 'ห้อง SIGNALLING BATT', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(158, 'WSN-FE-CC-15', 'WSN', 'ชั้น CC', 'ห้อง COMMUNICATION', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(159, 'WSN-FE-CC-16', 'WSN', 'ชั้น CC', 'ห้อง UPS/BATT', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(160, 'WSN-FE-CC-17', 'WSN', 'ชั้น CC', 'ห้อง HV 1', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(161, 'WSN-FE-CC-18', 'WSN', 'ชั้น CC', 'ห้อง HV 2', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(162, 'WSN-FE-CC-19', 'WSN', 'ชั้น CC', 'ห้อง LV 1', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(163, 'WSN-FE-CC-20', 'WSN', 'ชั้น CC', 'ห้อง LV 2', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(164, 'WSN-FE-CC-21', 'WSN', 'ชั้น CC', 'GL.1A', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(165, 'WSN-FE-CC-22', 'WSN', 'ชั้น CC', 'GL.1B', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(166, 'WSN-FE-CC-23', 'WSN', 'ชั้น CC', 'GL.2A', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(167, 'WSN-FE-CC-24', 'WSN', 'ชั้น CC', 'GL.2B', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(168, 'WSN-FE-CC-25', 'WSN', 'ชั้น CC', 'GL.4A', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(169, 'WSN-FE-CC-26', 'WSN', 'ชั้น CC', 'GL.4B', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(170, 'WSN-FE-CC-27', 'WSN', 'ชั้น CC', 'GL.7A', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(171, 'WSN-FE-CC-28', 'WSN', 'ชั้น CC', 'GL.7B', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(172, 'WSN-FE-CC-29', 'WSN', 'ชั้น CC', 'GL.8A', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(173, 'WSN-FE-CC-30', 'WSN', 'ชั้น CC', 'GL.8B', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(174, 'WSN-FE-PF-01', 'WSN', 'ชั้น PF', 'GL.1A', 1, 'FHC-PF-01', '2026-05-20 15:47:06', NULL, NULL, NULL),
(175, 'WSN-FE-PF-02', 'WSN', 'ชั้น PF', 'GL.3A', 1, 'FHC-PF-02', '2026-05-20 15:47:06', NULL, NULL, NULL),
(176, 'WSN-FE-PF-03', 'WSN', 'ชั้น PF', 'GL.5A', 1, 'FHC-PF-03', '2026-05-20 15:47:06', NULL, NULL, NULL),
(177, 'WSN-FE-PF-04', 'WSN', 'ชั้น PF', 'GL.6A', 1, 'FHC-PF-04', '2026-05-20 15:47:06', NULL, NULL, NULL),
(178, 'WSN-FE-PF-05', 'WSN', 'ชั้น PF', 'GL.8A', 1, 'FHC-PF-05', '2026-05-20 15:47:06', NULL, NULL, NULL),
(179, 'WSN-FE-PF-06', 'WSN', 'ชั้น PF', 'GL.1B', 1, 'FHC-PF-06', '2026-05-20 15:47:06', NULL, NULL, NULL),
(180, 'WSN-FE-PF-07', 'WSN', 'ชั้น PF', 'GL.3B', 1, 'FHC-PF-07', '2026-05-20 15:47:06', NULL, NULL, NULL),
(181, 'WSN-FE-PF-08', 'WSN', 'ชั้น PF', 'GL.5B', 1, 'FHC-PF-08', '2026-05-20 15:47:06', NULL, NULL, NULL),
(182, 'WSN-FE-PF-09', 'WSN', 'ชั้น PF', 'GL.6B', 1, 'FHC-PF-09', '2026-05-20 15:47:06', NULL, NULL, NULL),
(183, 'WSN-FE-PF-10', 'WSN', 'ชั้น PF', 'GL.8B', 1, 'FHC-PF-10', '2026-05-20 15:47:06', NULL, NULL, NULL),
(184, 'WSN-FE-PF-11', 'WSN', 'ชั้น PF', 'GL.1A', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(185, 'WSN-FE-PF-12', 'WSN', 'ชั้น PF', 'GL.2A', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(186, 'WSN-FE-PF-13', 'WSN', 'ชั้น PF', 'GL.4A', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(187, 'WSN-FE-PF-14', 'WSN', 'ชั้น PF', 'GL.7A', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(188, 'WSN-FE-PF-15', 'WSN', 'ชั้น PF', 'GL.8A', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(189, 'WSN-FE-PF-16', 'WSN', 'ชั้น PF', 'GL.1B', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(190, 'WSN-FE-PF-17', 'WSN', 'ชั้น PF', 'GL.2B', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(191, 'WSN-FE-PF-18', 'WSN', 'ชั้น PF', 'GL.4B', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(192, 'WSN-FE-PF-19', 'WSN', 'ชั้น PF', 'GL.7B', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(193, 'WSN-FE-PF-20', 'WSN', 'ชั้น PF', 'GL.8B', 0, '', '2026-05-20 15:47:06', NULL, NULL, NULL),
(194, 'BKH-FE-G-01', 'BKH', 'ชั้น G', 'GL.1A', 1, 'FHC-G-01', '2026-05-20 16:26:44', NULL, NULL, NULL),
(195, 'BKH-FE-G-02', 'BKH', 'ชั้น G', 'GL.8A', 1, 'FHC-G-02', '2026-05-20 16:26:44', NULL, NULL, NULL),
(196, 'BKH-FE-G-03', 'BKH', 'ชั้น G', 'GL.1B', 1, 'FHC-G-03', '2026-05-20 16:26:44', NULL, NULL, NULL),
(197, 'BKH-FE-G-04', 'BKH', 'ชั้น G', 'GL.8B', 1, 'FHC-G-04', '2026-05-20 16:26:44', NULL, NULL, NULL),
(198, 'BKH-FE-CC-01', 'BKH', 'ชั้น CC', 'GL.1A', 1, 'FHC-CC-01', '2026-05-20 16:26:44', NULL, NULL, NULL),
(199, 'BKH-FE-CC-02', 'BKH', 'ชั้น CC', 'GL.1B', 1, 'FHC-CC-02', '2026-05-20 16:26:44', NULL, NULL, NULL),
(200, 'BKH-FE-CC-03', 'BKH', 'ชั้น CC', 'GL.3A', 1, 'FHC-CC-03', '2026-05-20 16:26:44', NULL, NULL, NULL),
(201, 'BKH-FE-CC-04', 'BKH', 'ชั้น CC', 'GL.3B', 1, 'FHC-CC-04', '2026-05-20 16:26:44', NULL, NULL, NULL),
(202, 'BKH-FE-CC-05', 'BKH', 'ชั้น CC', 'GL.5A', 1, 'FHC-CC-05', '2026-05-20 16:26:44', NULL, NULL, NULL),
(203, 'BKH-FE-CC-06', 'BKH', 'ชั้น CC', 'GL.5B', 1, 'FHC-CC-06', '2026-05-20 16:26:44', NULL, NULL, NULL),
(204, 'BKH-FE-CC-07', 'BKH', 'ชั้น CC', 'GL.6A', 1, 'FHC-CC-07', '2026-05-20 16:26:44', NULL, NULL, NULL),
(205, 'BKH-FE-CC-08', 'BKH', 'ชั้น CC', 'GL.6B', 1, 'FHC-CC-08', '2026-05-20 16:26:44', NULL, NULL, NULL),
(206, 'BKH-FE-CC-09', 'BKH', 'ชั้น CC', 'GL.8A', 1, 'FHC-CC-09', '2026-05-20 16:26:44', NULL, NULL, NULL),
(207, 'BKH-FE-CC-10', 'BKH', 'ชั้น CC', 'GL.8B', 1, 'FHC-CC-10', '2026-05-20 16:26:44', NULL, NULL, NULL),
(208, 'BKH-FE-CC-11', 'BKH', 'ชั้น CC', 'ห้อง M&E', 1, 'FHC-CC-11', '2026-05-20 16:26:44', NULL, NULL, NULL),
(209, 'BKH-FE-CC-12', 'BKH', 'ชั้น CC', 'ห้อง M&E', 1, 'FHC-CC-12', '2026-05-20 16:26:44', NULL, NULL, NULL),
(210, 'BKH-FE-CC-13', 'BKH', 'ชั้น CC', 'ห้อง SIGNALLING', 0, NULL, '2026-05-20 16:26:44', NULL, NULL, NULL),
(211, 'BKH-FE-CC-14', 'BKH', 'ชั้น CC', 'ห้อง SIGNALLING BATT', 0, NULL, '2026-05-20 16:26:44', NULL, NULL, NULL),
(212, 'BKH-FE-CC-15', 'BKH', 'ชั้น CC', 'ห้อง COMMUNICATION', 0, NULL, '2026-05-20 16:26:44', NULL, NULL, NULL),
(213, 'BKH-FE-CC-16', 'BKH', 'ชั้น CC', 'ห้อง UPS/BATT', 0, NULL, '2026-05-20 16:26:44', NULL, NULL, NULL),
(214, 'BKH-FE-CC-17', 'BKH', 'ชั้น CC', 'ห้อง HV 1', 0, NULL, '2026-05-20 16:26:44', NULL, NULL, NULL),
(215, 'BKH-FE-CC-18', 'BKH', 'ชั้น CC', 'ห้อง HV 2', 0, NULL, '2026-05-20 16:26:44', NULL, NULL, NULL),
(216, 'BKH-FE-CC-19', 'BKH', 'ชั้น CC', 'ห้อง LV 1', 0, NULL, '2026-05-20 16:26:44', NULL, NULL, NULL),
(217, 'BKH-FE-CC-20', 'BKH', 'ชั้น CC', 'ห้อง LV 2', 0, NULL, '2026-05-20 16:26:44', NULL, NULL, NULL),
(218, 'BKH-FE-CC-21', 'BKH', 'ชั้น CC', 'GL.1A', 0, NULL, '2026-05-20 16:26:44', NULL, NULL, NULL),
(219, 'BKH-FE-CC-22', 'BKH', 'ชั้น CC', 'GL.1B', 0, NULL, '2026-05-20 16:26:44', NULL, NULL, NULL),
(220, 'BKH-FE-CC-23', 'BKH', 'ชั้น CC', 'GL.2A', 0, NULL, '2026-05-20 16:26:44', NULL, NULL, NULL),
(221, 'BKH-FE-CC-24', 'BKH', 'ชั้น CC', 'GL.2B', 0, NULL, '2026-05-20 16:26:44', NULL, NULL, NULL),
(222, 'BKH-FE-CC-25', 'BKH', 'ชั้น CC', 'GL.4A', 0, NULL, '2026-05-20 16:26:44', NULL, NULL, NULL),
(223, 'BKH-FE-CC-26', 'BKH', 'ชั้น CC', 'GL.4B', 0, NULL, '2026-05-20 16:26:44', NULL, NULL, NULL),
(224, 'BKH-FE-CC-27', 'BKH', 'ชั้น CC', 'GL.7A', 0, NULL, '2026-05-20 16:26:44', NULL, NULL, NULL),
(225, 'BKH-FE-CC-28', 'BKH', 'ชั้น CC', 'GL.7B', 0, NULL, '2026-05-20 16:26:44', NULL, NULL, NULL),
(226, 'BKH-FE-CC-29', 'BKH', 'ชั้น CC', 'GL.8A', 0, NULL, '2026-05-20 16:26:44', NULL, NULL, NULL),
(227, 'BKH-FE-CC-30', 'BKH', 'ชั้น CC', 'GL.8B', 0, NULL, '2026-05-20 16:26:44', NULL, NULL, NULL),
(228, 'BKH-FE-PF-01', 'BKH', 'ชั้น PF', 'GL.1A', 1, 'FHC-PF-01', '2026-05-20 16:26:44', NULL, NULL, NULL),
(229, 'BKH-FE-PF-02', 'BKH', 'ชั้น PF', 'GL.3A', 1, 'FHC-PF-02', '2026-05-20 16:26:44', NULL, NULL, NULL),
(230, 'BKH-FE-PF-03', 'BKH', 'ชั้น PF', 'GL.5A', 1, 'FHC-PF-03', '2026-05-20 16:26:44', NULL, NULL, NULL),
(231, 'BKH-FE-PF-04', 'BKH', 'ชั้น PF', 'GL.6A', 1, 'FHC-PF-04', '2026-05-20 16:26:44', NULL, NULL, NULL),
(232, 'BKH-FE-PF-05', 'BKH', 'ชั้น PF', 'GL.8A', 1, 'FHC-PF-05', '2026-05-20 16:26:44', NULL, NULL, NULL),
(233, 'BKH-FE-PF-06', 'BKH', 'ชั้น PF', 'GL.1B', 1, 'FHC-PF-06', '2026-05-20 16:26:44', NULL, NULL, NULL),
(234, 'BKH-FE-PF-07', 'BKH', 'ชั้น PF', 'GL.3B', 1, 'FHC-PF-07', '2026-05-20 16:26:44', NULL, NULL, NULL),
(235, 'BKH-FE-PF-08', 'BKH', 'ชั้น PF', 'GL.5B', 1, 'FHC-PF-08', '2026-05-20 16:26:44', NULL, NULL, NULL),
(236, 'BKH-FE-PF-09', 'BKH', 'ชั้น PF', 'GL.6B', 1, 'FHC-PF-09', '2026-05-20 16:26:44', NULL, NULL, NULL),
(237, 'BKH-FE-PF-10', 'BKH', 'ชั้น PF', 'GL.8B', 1, 'FHC-PF-10', '2026-05-20 16:26:44', NULL, NULL, NULL),
(238, 'BKH-FE-PF-11', 'BKH', 'ชั้น PF', 'GL.1A', 0, NULL, '2026-05-20 16:26:44', NULL, NULL, NULL),
(239, 'BKH-FE-PF-12', 'BKH', 'ชั้น PF', 'GL.2A', 0, NULL, '2026-05-20 16:26:44', NULL, NULL, NULL),
(240, 'BKH-FE-PF-13', 'BKH', 'ชั้น PF', 'GL.4A', 0, NULL, '2026-05-20 16:26:44', NULL, NULL, NULL),
(241, 'BKH-FE-PF-14', 'BKH', 'ชั้น PF', 'GL.7A', 0, NULL, '2026-05-20 16:26:44', NULL, NULL, NULL),
(242, 'BKH-FE-PF-15', 'BKH', 'ชั้น PF', 'GL.8A', 0, NULL, '2026-05-20 16:26:44', NULL, NULL, NULL),
(243, 'BKH-FE-PF-16', 'BKH', 'ชั้น PF', 'GL.1B', 0, NULL, '2026-05-20 16:26:44', NULL, NULL, NULL),
(244, 'BKH-FE-PF-17', 'BKH', 'ชั้น PF', 'GL.2B', 0, NULL, '2026-05-20 16:26:44', NULL, NULL, NULL),
(245, 'BKH-FE-PF-18', 'BKH', 'ชั้น PF', 'GL.4B', 0, NULL, '2026-05-20 16:26:44', NULL, NULL, NULL),
(246, 'BKH-FE-PF-19', 'BKH', 'ชั้น PF', 'GL.7B', 0, NULL, '2026-05-20 16:26:44', NULL, NULL, NULL),
(247, 'BKH-FE-PF-20', 'BKH', 'ชั้น PF', 'GL.8B', 0, NULL, '2026-05-20 16:26:44', NULL, NULL, NULL),
(248, 'TSH-FE-G-01', 'TSH', 'ชั้น G', 'GL.1A', 1, 'FHC-G-01', '2026-05-20 19:08:18', NULL, NULL, NULL),
(249, 'TSH-FE-G-02', 'TSH', 'ชั้น G', 'GL.8A', 1, 'FHC-G-02', '2026-05-20 19:08:18', NULL, NULL, NULL),
(250, 'TSH-FE-G-03', 'TSH', 'ชั้น G', 'GL.1B', 1, 'FHC-G-03', '2026-05-20 19:08:18', NULL, NULL, NULL),
(251, 'TSH-FE-G-04', 'TSH', 'ชั้น G', 'GL.8B', 1, 'FHC-G-04', '2026-05-20 19:08:18', NULL, NULL, NULL),
(252, 'TSH-FE-CC-01', 'TSH', 'ชั้น CC', 'GL.1A', 1, 'FHC-CC-01', '2026-05-20 19:08:18', NULL, NULL, NULL),
(253, 'TSH-FE-CC-02', 'TSH', 'ชั้น CC', 'GL.1B', 1, 'FHC-CC-02', '2026-05-20 19:08:18', NULL, NULL, NULL),
(254, 'TSH-FE-CC-03', 'TSH', 'ชั้น CC', 'GL.3A', 1, 'FHC-CC-03', '2026-05-20 19:08:18', NULL, NULL, NULL),
(255, 'TSH-FE-CC-04', 'TSH', 'ชั้น CC', 'GL.3B', 1, 'FHC-CC-04', '2026-05-20 19:08:18', NULL, NULL, NULL),
(256, 'TSH-FE-CC-05', 'TSH', 'ชั้น CC', 'GL.5A', 1, 'FHC-CC-05', '2026-05-20 19:08:18', NULL, NULL, NULL),
(257, 'TSH-FE-CC-06', 'TSH', 'ชั้น CC', 'GL.5B', 1, 'FHC-CC-06', '2026-05-20 19:08:18', NULL, NULL, NULL),
(258, 'TSH-FE-CC-07', 'TSH', 'ชั้น CC', 'GL.6A', 1, 'FHC-CC-07', '2026-05-20 19:08:18', NULL, NULL, NULL),
(259, 'TSH-FE-CC-08', 'TSH', 'ชั้น CC', 'GL.6B', 1, 'FHC-CC-08', '2026-05-20 19:08:18', NULL, NULL, NULL),
(260, 'TSH-FE-CC-09', 'TSH', 'ชั้น CC', 'GL.8A', 1, 'FHC-CC-09', '2026-05-20 19:08:18', NULL, NULL, NULL),
(261, 'TSH-FE-CC-10', 'TSH', 'ชั้น CC', 'GL.8B', 1, 'FHC-CC-10', '2026-05-20 19:08:18', NULL, NULL, NULL),
(262, 'TSH-FE-CC-11', 'TSH', 'ชั้น CC', 'ห้อง M&E', 1, 'FHC-CC-11', '2026-05-20 19:08:18', NULL, NULL, NULL),
(263, 'TSH-FE-CC-12', 'TSH', 'ชั้น CC', 'ห้อง M&E', 1, 'FHC-CC-12', '2026-05-20 19:08:18', NULL, NULL, NULL),
(264, 'TSH-FE-CC-13', 'TSH', 'ชั้น CC', 'ห้อง SIGNALLING', 0, NULL, '2026-05-20 19:08:18', NULL, NULL, NULL),
(265, 'TSH-FE-CC-14', 'TSH', 'ชั้น CC', 'ห้อง SIGNALLING BATT', 0, NULL, '2026-05-20 19:08:18', NULL, NULL, NULL),
(266, 'TSH-FE-CC-15', 'TSH', 'ชั้น CC', 'ห้อง COMMUNICATION', 0, NULL, '2026-05-20 19:08:18', NULL, NULL, NULL),
(267, 'TSH-FE-CC-16', 'TSH', 'ชั้น CC', 'ห้อง UPS/BATT', 0, NULL, '2026-05-20 19:08:18', NULL, NULL, NULL),
(268, 'TSH-FE-CC-17', 'TSH', 'ชั้น CC', 'ห้อง HV 1', 0, NULL, '2026-05-20 19:08:18', NULL, NULL, NULL),
(269, 'TSH-FE-CC-18', 'TSH', 'ชั้น CC', 'ห้อง HV 2', 0, NULL, '2026-05-20 19:08:18', NULL, NULL, NULL),
(270, 'TSH-FE-CC-19', 'TSH', 'ชั้น CC', 'ห้อง LV 1', 0, NULL, '2026-05-20 19:08:18', NULL, NULL, NULL),
(271, 'TSH-FE-CC-20', 'TSH', 'ชั้น CC', 'ห้อง LV 2', 0, NULL, '2026-05-20 19:08:18', NULL, NULL, NULL),
(272, 'TSH-FE-CC-21', 'TSH', 'ชั้น CC', 'GL.1A', 0, NULL, '2026-05-20 19:08:18', NULL, NULL, NULL),
(273, 'TSH-FE-CC-22', 'TSH', 'ชั้น CC', 'GL.1B', 0, NULL, '2026-05-20 19:08:18', NULL, NULL, NULL),
(274, 'TSH-FE-CC-23', 'TSH', 'ชั้น CC', 'GL.2A', 0, NULL, '2026-05-20 19:08:18', NULL, NULL, NULL),
(275, 'TSH-FE-CC-24', 'TSH', 'ชั้น CC', 'GL.2B', 0, NULL, '2026-05-20 19:08:18', NULL, NULL, NULL),
(276, 'TSH-FE-CC-25', 'TSH', 'ชั้น CC', 'GL.4A', 0, NULL, '2026-05-20 19:08:18', NULL, NULL, NULL),
(277, 'TSH-FE-CC-26', 'TSH', 'ชั้น CC', 'GL.4B', 0, NULL, '2026-05-20 19:08:18', NULL, NULL, NULL),
(278, 'TSH-FE-CC-27', 'TSH', 'ชั้น CC', 'GL.7A', 0, NULL, '2026-05-20 19:08:18', NULL, NULL, NULL),
(279, 'TSH-FE-CC-28', 'TSH', 'ชั้น CC', 'GL.7B', 0, NULL, '2026-05-20 19:08:18', NULL, NULL, NULL),
(280, 'TSH-FE-CC-29', 'TSH', 'ชั้น CC', 'GL.8A', 0, NULL, '2026-05-20 19:08:18', NULL, NULL, NULL),
(281, 'TSH-FE-CC-30', 'TSH', 'ชั้น CC', 'GL.8B', 0, NULL, '2026-05-20 19:08:18', NULL, NULL, NULL),
(282, 'TSH-FE-PF-01', 'TSH', 'ชั้น PF', 'GL.1A', 1, 'FHC-PF-01', '2026-05-20 19:08:18', NULL, NULL, NULL),
(283, 'TSH-FE-PF-02', 'TSH', 'ชั้น PF', 'GL.3A', 1, 'FHC-PF-02', '2026-05-20 19:08:18', NULL, NULL, NULL),
(284, 'TSH-FE-PF-03', 'TSH', 'ชั้น PF', 'GL.5A', 1, 'FHC-PF-03', '2026-05-20 19:08:18', NULL, NULL, NULL),
(285, 'TSH-FE-PF-04', 'TSH', 'ชั้น PF', 'GL.6A', 1, 'FHC-PF-04', '2026-05-20 19:08:18', NULL, NULL, NULL),
(286, 'TSH-FE-PF-05', 'TSH', 'ชั้น PF', 'GL.8A', 1, 'FHC-PF-05', '2026-05-20 19:08:18', NULL, NULL, NULL),
(287, 'TSH-FE-PF-06', 'TSH', 'ชั้น PF', 'GL.1B', 1, 'FHC-PF-06', '2026-05-20 19:08:18', NULL, NULL, NULL),
(288, 'TSH-FE-PF-07', 'TSH', 'ชั้น PF', 'GL.3B', 1, 'FHC-PF-07', '2026-05-20 19:08:18', NULL, NULL, NULL),
(289, 'TSH-FE-PF-08', 'TSH', 'ชั้น PF', 'GL.5B', 1, 'FHC-PF-08', '2026-05-20 19:08:18', NULL, NULL, NULL),
(290, 'TSH-FE-PF-09', 'TSH', 'ชั้น PF', 'GL.6B', 1, 'FHC-PF-09', '2026-05-20 19:08:18', NULL, NULL, NULL),
(291, 'TSH-FE-PF-10', 'TSH', 'ชั้น PF', 'GL.8B', 1, 'FHC-PF-10', '2026-05-20 19:08:18', NULL, NULL, NULL),
(292, 'TSH-FE-PF-11', 'TSH', 'ชั้น PF', 'GL.1A', 0, NULL, '2026-05-20 19:08:18', NULL, NULL, NULL),
(293, 'TSH-FE-PF-12', 'TSH', 'ชั้น PF', 'GL.2A', 0, NULL, '2026-05-20 19:08:18', NULL, NULL, NULL),
(294, 'TSH-FE-PF-13', 'TSH', 'ชั้น PF', 'GL.4A', 0, NULL, '2026-05-20 19:08:18', NULL, NULL, NULL),
(295, 'TSH-FE-PF-14', 'TSH', 'ชั้น PF', 'GL.7A', 0, NULL, '2026-05-20 19:08:18', NULL, NULL, NULL),
(296, 'TSH-FE-PF-15', 'TSH', 'ชั้น PF', 'GL.8A', 0, NULL, '2026-05-20 19:08:18', NULL, NULL, NULL),
(297, 'TSH-FE-PF-16', 'TSH', 'ชั้น PF', 'GL.1B', 0, NULL, '2026-05-20 19:08:18', NULL, NULL, NULL),
(298, 'TSH-FE-PF-17', 'TSH', 'ชั้น PF', 'GL.2B', 0, NULL, '2026-05-20 19:08:18', NULL, NULL, NULL),
(299, 'TSH-FE-PF-18', 'TSH', 'ชั้น PF', 'GL.4B', 0, NULL, '2026-05-20 19:08:18', NULL, NULL, NULL),
(300, 'TSH-FE-PF-19', 'TSH', 'ชั้น PF', 'GL.7B', 0, NULL, '2026-05-20 19:08:18', NULL, NULL, NULL),
(301, 'TSH-FE-PF-20', 'TSH', 'ชั้น PF', 'GL.8B', 0, NULL, '2026-05-20 19:08:18', NULL, NULL, NULL),
(302, 'LAK-FE-G-01', 'LAK', 'ชั้น G', 'GL.1A', 1, 'FHC-G-01', '2026-05-20 19:26:57', NULL, NULL, NULL),
(303, 'LAK-FE-G-02', 'LAK', 'ชั้น G', 'GL.8A', 1, 'FHC-G-02', '2026-05-20 19:26:57', NULL, NULL, NULL),
(304, 'LAK-FE-G-03', 'LAK', 'ชั้น G', 'GL.1B', 1, 'FHC-G-03', '2026-05-20 19:26:57', NULL, NULL, NULL),
(305, 'LAK-FE-G-04', 'LAK', 'ชั้น G', 'GL.8B', 1, 'FHC-G-04', '2026-05-20 19:26:57', NULL, NULL, NULL),
(306, 'LAK-FE-CC-01', 'LAK', 'ชั้น CC', 'GL.1A', 1, 'FHC-CC-01', '2026-05-20 19:26:57', NULL, NULL, NULL),
(307, 'LAK-FE-CC-02', 'LAK', 'ชั้น CC', 'GL.1B', 1, 'FHC-CC-02', '2026-05-20 19:26:57', NULL, NULL, NULL),
(308, 'LAK-FE-CC-03', 'LAK', 'ชั้น CC', 'GL.3A', 1, 'FHC-CC-03', '2026-05-20 19:26:57', NULL, NULL, NULL),
(309, 'LAK-FE-CC-04', 'LAK', 'ชั้น CC', 'GL.3B', 1, 'FHC-CC-04', '2026-05-20 19:26:57', NULL, NULL, NULL),
(310, 'LAK-FE-CC-05', 'LAK', 'ชั้น CC', 'GL.5A', 1, 'FHC-CC-05', '2026-05-20 19:26:57', NULL, NULL, NULL),
(311, 'LAK-FE-CC-06', 'LAK', 'ชั้น CC', 'GL.5B', 1, 'FHC-CC-06', '2026-05-20 19:26:57', NULL, NULL, NULL),
(312, 'LAK-FE-CC-07', 'LAK', 'ชั้น CC', 'GL.6A', 1, 'FHC-CC-07', '2026-05-20 19:26:57', NULL, NULL, NULL),
(313, 'LAK-FE-CC-08', 'LAK', 'ชั้น CC', 'GL.6B', 1, 'FHC-CC-08', '2026-05-20 19:26:57', NULL, NULL, NULL),
(314, 'LAK-FE-CC-09', 'LAK', 'ชั้น CC', 'GL.8A', 1, 'FHC-CC-09', '2026-05-20 19:26:57', NULL, NULL, NULL),
(315, 'LAK-FE-CC-10', 'LAK', 'ชั้น CC', 'GL.8B', 1, 'FHC-CC-10', '2026-05-20 19:26:57', NULL, NULL, NULL),
(316, 'LAK-FE-CC-11', 'LAK', 'ชั้น CC', 'ห้อง M&E', 1, 'FHC-CC-11', '2026-05-20 19:26:57', NULL, NULL, NULL),
(317, 'LAK-FE-CC-12', 'LAK', 'ชั้น CC', 'ห้อง M&E', 1, 'FHC-CC-12', '2026-05-20 19:26:57', NULL, NULL, NULL),
(318, 'LAK-FE-CC-13', 'LAK', 'ชั้น CC', 'ห้อง SIGNALLING', 0, NULL, '2026-05-20 19:26:57', NULL, NULL, NULL),
(319, 'LAK-FE-CC-14', 'LAK', 'ชั้น CC', 'ห้อง SIGNALLING BATT', 0, NULL, '2026-05-20 19:26:57', NULL, NULL, NULL),
(320, 'LAK-FE-CC-15', 'LAK', 'ชั้น CC', 'ห้อง COMMUNICATION', 0, NULL, '2026-05-20 19:26:57', NULL, NULL, NULL),
(321, 'LAK-FE-CC-16', 'LAK', 'ชั้น CC', 'ห้อง UPS/BATT', 0, NULL, '2026-05-20 19:26:57', NULL, NULL, NULL),
(322, 'LAK-FE-CC-17', 'LAK', 'ชั้น CC', 'ห้อง HV 1', 0, NULL, '2026-05-20 19:26:57', NULL, NULL, NULL),
(323, 'LAK-FE-CC-18', 'LAK', 'ชั้น CC', 'ห้อง HV 2', 0, NULL, '2026-05-20 19:26:57', NULL, NULL, NULL),
(324, 'LAK-FE-CC-19', 'LAK', 'ชั้น CC', 'ห้อง LV 1', 0, NULL, '2026-05-20 19:26:57', NULL, NULL, NULL),
(325, 'LAK-FE-CC-20', 'LAK', 'ชั้น CC', 'ห้อง LV 2', 0, NULL, '2026-05-20 19:26:57', NULL, NULL, NULL),
(326, 'LAK-FE-CC-21', 'LAK', 'ชั้น CC', 'GL.1A', 0, NULL, '2026-05-20 19:26:57', NULL, NULL, NULL),
(327, 'LAK-FE-CC-22', 'LAK', 'ชั้น CC', 'GL.1B', 0, NULL, '2026-05-20 19:26:57', NULL, NULL, NULL),
(328, 'LAK-FE-CC-23', 'LAK', 'ชั้น CC', 'GL.2A', 0, NULL, '2026-05-20 19:26:57', NULL, NULL, NULL),
(329, 'LAK-FE-CC-24', 'LAK', 'ชั้น CC', 'GL.2B', 0, NULL, '2026-05-20 19:26:57', NULL, NULL, NULL),
(330, 'LAK-FE-CC-25', 'LAK', 'ชั้น CC', 'GL.4A', 0, NULL, '2026-05-20 19:26:57', NULL, NULL, NULL),
(331, 'LAK-FE-CC-26', 'LAK', 'ชั้น CC', 'GL.4B', 0, NULL, '2026-05-20 19:26:57', NULL, NULL, NULL),
(332, 'LAK-FE-CC-27', 'LAK', 'ชั้น CC', 'GL.7A', 0, NULL, '2026-05-20 19:26:57', NULL, NULL, NULL),
(333, 'LAK-FE-CC-28', 'LAK', 'ชั้น CC', 'GL.7B', 0, NULL, '2026-05-20 19:26:57', NULL, NULL, NULL),
(334, 'LAK-FE-CC-29', 'LAK', 'ชั้น CC', 'GL.8A', 0, NULL, '2026-05-20 19:26:57', NULL, NULL, NULL),
(335, 'LAK-FE-CC-30', 'LAK', 'ชั้น CC', 'GL.8B', 0, NULL, '2026-05-20 19:26:57', NULL, NULL, NULL),
(336, 'LAK-FE-PF-01', 'LAK', 'ชั้น PF', 'GL.1A', 1, 'FHC-PF-01', '2026-05-20 19:26:57', NULL, NULL, NULL),
(337, 'LAK-FE-PF-02', 'LAK', 'ชั้น PF', 'GL.1B', 1, 'FHC-PF-02', '2026-05-20 19:26:57', NULL, NULL, NULL),
(338, 'LAK-FE-PF-03', 'LAK', 'ชั้น PF', 'GL.8A', 1, 'FHC-PF-03', '2026-05-20 19:26:57', NULL, NULL, NULL),
(339, 'LAK-FE-PF-04', 'LAK', 'ชั้น PF', 'GL.8B', 1, 'FHC-PF-04', '2026-05-20 19:26:57', NULL, NULL, NULL),
(340, 'LAK-FE-PF-05', 'LAK', 'ชั้น PF', 'GL.3A', 1, 'FHC-PF-05', '2026-05-20 19:26:57', NULL, NULL, NULL),
(341, 'LAK-FE-PF-06', 'LAK', 'ชั้น PF', 'GL.1B', 1, 'FHC-PF-06', '2026-05-20 19:26:57', NULL, NULL, NULL),
(342, 'LAK-FE-PF-07', 'LAK', 'ชั้น PF', 'GL.2B', 1, 'FHC-PF-07', '2026-05-20 19:26:57', NULL, NULL, NULL),
(343, 'LAK-FE-PF-08', 'LAK', 'ชั้น PF', 'GL.4B', 1, 'FHC-PF-08', '2026-05-20 19:26:57', NULL, NULL, NULL),
(344, 'LAK-FE-PF-09', 'LAK', 'ชั้น PF', 'GL.7B', 1, 'FHC-PF-09', '2026-05-20 19:26:57', NULL, NULL, NULL),
(345, 'LAK-FE-PF-10', 'LAK', 'ชั้น PF', 'GL.8B', 1, 'FHC-PF-10', '2026-05-20 19:26:57', NULL, NULL, NULL),
(346, 'LAK-FE-PF-11', 'LAK', 'ชั้น PF', 'GL.1A', 0, NULL, '2026-05-20 19:26:57', NULL, NULL, NULL),
(347, 'LAK-FE-PF-12', 'LAK', 'ชั้น PF', 'GL.2A', 0, NULL, '2026-05-20 19:26:57', NULL, NULL, NULL),
(348, 'LAK-FE-PF-13', 'LAK', 'ชั้น PF', 'GL.4A', 0, NULL, '2026-05-20 19:26:57', NULL, NULL, NULL),
(349, 'LAK-FE-PF-14', 'LAK', 'ชั้น PF', 'GL.7A', 0, NULL, '2026-05-20 19:26:57', NULL, NULL, NULL),
(350, 'LAK-FE-PF-15', 'LAK', 'ชั้น PF', 'GL.8A', 0, NULL, '2026-05-20 19:26:57', NULL, NULL, NULL),
(351, 'LAK-FE-PF-16', 'LAK', 'ชั้น PF', 'GL.1B', 0, NULL, '2026-05-20 19:26:57', NULL, NULL, NULL),
(352, 'LAK-FE-PF-17', 'LAK', 'ชั้น PF', 'GL.2B', 0, NULL, '2026-05-20 19:26:57', NULL, NULL, NULL),
(353, 'LAK-FE-PF-18', 'LAK', 'ชั้น PF', 'GL.4B', 0, NULL, '2026-05-20 19:26:57', NULL, NULL, NULL),
(354, 'LAK-FE-PF-19', 'LAK', 'ชั้น PF', 'GL.7B', 0, NULL, '2026-05-20 19:26:57', NULL, NULL, NULL),
(355, 'LAK-FE-PF-20', 'LAK', 'ชั้น PF', 'GL.8B', 0, NULL, '2026-05-20 19:26:57', NULL, NULL, NULL),
(356, 'KHA-FE-G-01', 'KHA', 'ชั้น G', 'GL.1A', 1, 'FHC-G-01', '2026-05-20 19:38:50', NULL, NULL, NULL),
(357, 'KHA-FE-G-02', 'KHA', 'ชั้น G', 'GL.8A', 1, 'FHC-G-02', '2026-05-20 19:38:50', NULL, NULL, NULL),
(358, 'KHA-FE-G-03', 'KHA', 'ชั้น G', 'GL.1B', 1, 'FHC-G-03', '2026-05-20 19:38:50', NULL, NULL, NULL),
(359, 'KHA-FE-G-04', 'KHA', 'ชั้น G', 'GL.8B', 1, 'FHC-G-04', '2026-05-20 19:38:50', NULL, NULL, NULL),
(360, 'KHA-FE-G-05', 'KHA', 'ชั้น G', 'ห้อง GENERATOR', 0, NULL, '2026-05-20 19:38:50', NULL, NULL, NULL),
(361, 'KHA-FE-G-06', 'KHA', 'ชั้น G', 'ห้อง GENERATOR', 0, NULL, '2026-05-20 19:38:50', NULL, NULL, NULL),
(362, 'KHA-FE-CC-01', 'KHA', 'ชั้น CC', 'GL.1A', 1, 'FHC-CC-01', '2026-05-20 19:38:50', NULL, NULL, NULL),
(363, 'KHA-FE-CC-02', 'KHA', 'ชั้น CC', 'GL.1B', 1, 'FHC-CC-02', '2026-05-20 19:38:50', NULL, NULL, NULL),
(364, 'KHA-FE-CC-03', 'KHA', 'ชั้น CC', 'GL.3A', 1, 'FHC-CC-03', '2026-05-20 19:38:50', NULL, NULL, NULL),
(365, 'KHA-FE-CC-04', 'KHA', 'ชั้น CC', 'GL.3B', 1, 'FHC-CC-04', '2026-05-20 19:38:50', NULL, NULL, NULL),
(366, 'KHA-FE-CC-05', 'KHA', 'ชั้น CC', 'GL.5A', 1, 'FHC-CC-05', '2026-05-20 19:38:50', NULL, NULL, NULL),
(367, 'KHA-FE-CC-06', 'KHA', 'ชั้น CC', 'GL.5B', 1, 'FHC-CC-06', '2026-05-20 19:38:50', NULL, NULL, NULL),
(368, 'KHA-FE-CC-07', 'KHA', 'ชั้น CC', 'GL.6A', 1, 'FHC-CC-07', '2026-05-20 19:38:50', NULL, NULL, NULL),
(369, 'KHA-FE-CC-08', 'KHA', 'ชั้น CC', 'GL.6B', 1, 'FHC-CC-08', '2026-05-20 19:38:50', NULL, NULL, NULL),
(370, 'KHA-FE-CC-09', 'KHA', 'ชั้น CC', 'GL.8A', 1, 'FHC-CC-09', '2026-05-20 19:38:50', NULL, NULL, NULL),
(371, 'KHA-FE-CC-10', 'KHA', 'ชั้น CC', 'GL.8B', 1, 'FHC-CC-10', '2026-05-20 19:38:50', NULL, NULL, NULL),
(372, 'KHA-FE-CC-11', 'KHA', 'ชั้น CC', 'ห้อง M&E', 1, 'FHC-CC-11', '2026-05-20 19:38:50', NULL, NULL, NULL),
(373, 'KHA-FE-CC-12', 'KHA', 'ชั้น CC', 'ห้อง M&E', 1, 'FHC-CC-12', '2026-05-20 19:38:50', NULL, NULL, NULL),
(374, 'KHA-FE-CC-13', 'KHA', 'ชั้น CC', 'ห้อง SIGNALLING', 0, NULL, '2026-05-20 19:38:50', NULL, NULL, NULL),
(375, 'KHA-FE-CC-14', 'KHA', 'ชั้น CC', 'ห้อง SIGNALLING BATT', 0, NULL, '2026-05-20 19:38:50', NULL, NULL, NULL),
(376, 'KHA-FE-CC-15', 'KHA', 'ชั้น CC', 'ห้อง COMMUNICATION', 0, NULL, '2026-05-20 19:38:50', NULL, NULL, NULL),
(377, 'KHA-FE-CC-16', 'KHA', 'ชั้น CC', 'ห้อง UPS/BATT', 0, NULL, '2026-05-20 19:38:50', NULL, NULL, NULL),
(378, 'KHA-FE-CC-17', 'KHA', 'ชั้น CC', 'ห้อง HV 1', 0, NULL, '2026-05-20 19:38:50', NULL, NULL, NULL),
(379, 'KHA-FE-CC-18', 'KHA', 'ชั้น CC', 'ห้อง HV 2', 0, NULL, '2026-05-20 19:38:50', NULL, NULL, NULL),
(380, 'KHA-FE-CC-19', 'KHA', 'ชั้น CC', 'ห้อง LV 1', 0, NULL, '2026-05-20 19:38:50', NULL, NULL, NULL),
(381, 'KHA-FE-CC-20', 'KHA', 'ชั้น CC', 'ห้อง LV 2', 0, NULL, '2026-05-20 19:38:50', NULL, NULL, NULL),
(382, 'KHA-FE-CC-21', 'KHA', 'ชั้น CC', 'GL.1A', 0, NULL, '2026-05-20 19:38:50', NULL, NULL, NULL),
(383, 'KHA-FE-CC-22', 'KHA', 'ชั้น CC', 'GL.1B', 0, NULL, '2026-05-20 19:38:50', NULL, NULL, NULL),
(384, 'KHA-FE-CC-23', 'KHA', 'ชั้น CC', 'GL.2A', 0, NULL, '2026-05-20 19:38:50', NULL, NULL, NULL),
(385, 'KHA-FE-CC-24', 'KHA', 'ชั้น CC', 'GL.2B', 0, NULL, '2026-05-20 19:38:50', NULL, NULL, NULL),
(386, 'KHA-FE-CC-25', 'KHA', 'ชั้น CC', 'GL.4A', 0, NULL, '2026-05-20 19:38:50', NULL, NULL, NULL),
(387, 'KHA-FE-CC-26', 'KHA', 'ชั้น CC', 'GL.4B', 0, NULL, '2026-05-20 19:38:50', NULL, NULL, NULL),
(388, 'KHA-FE-CC-27', 'KHA', 'ชั้น CC', 'GL.7A', 0, NULL, '2026-05-20 19:38:50', NULL, NULL, NULL),
(389, 'KHA-FE-CC-28', 'KHA', 'ชั้น CC', 'GL.7B', 0, NULL, '2026-05-20 19:38:50', NULL, NULL, NULL),
(390, 'KHA-FE-CC-29', 'KHA', 'ชั้น CC', 'GL.8A', 0, NULL, '2026-05-20 19:38:50', NULL, NULL, NULL),
(391, 'KHA-FE-CC-30', 'KHA', 'ชั้น CC', 'GL.8B', 0, NULL, '2026-05-20 19:38:50', NULL, NULL, NULL),
(392, 'KHA-FE-PF-01', 'KHA', 'ชั้น PF', 'GL.1A', 1, 'FHC-PF-01', '2026-05-20 19:38:50', NULL, NULL, NULL),
(393, 'KHA-FE-PF-02', 'KHA', 'ชั้น PF', 'GL.1B', 1, 'FHC-PF-02', '2026-05-20 19:38:50', NULL, NULL, NULL),
(394, 'KHA-FE-PF-03', 'KHA', 'ชั้น PF', 'GL.8A', 1, 'FHC-PF-03', '2026-05-20 19:38:50', NULL, NULL, NULL),
(395, 'KHA-FE-PF-04', 'KHA', 'ชั้น PF', 'GL.8B', 1, 'FHC-PF-04', '2026-05-20 19:38:50', NULL, NULL, NULL),
(396, 'KHA-FE-PF-05', 'KHA', 'ชั้น PF', 'GL.3A', 0, NULL, '2026-05-20 19:38:50', NULL, NULL, NULL),
(397, 'KHA-FE-PF-06', 'KHA', 'ชั้น PF', 'GL.1B', 0, NULL, '2026-05-20 19:38:50', NULL, NULL, NULL),
(398, 'KHA-FE-PF-07', 'KHA', 'ชั้น PF', 'GL.2B', 0, NULL, '2026-05-20 19:38:50', NULL, NULL, NULL),
(399, 'KHA-FE-PF-08', 'KHA', 'ชั้น PF', 'GL.4B', 0, NULL, '2026-05-20 19:38:50', NULL, NULL, NULL),
(400, 'KHA-FE-PF-09', 'KHA', 'ชั้น PF', 'GL.7B', 0, NULL, '2026-05-20 19:38:50', NULL, NULL, NULL),
(401, 'KHA-FE-PF-10', 'KHA', 'ชั้น PF', 'GL.8B', 0, NULL, '2026-05-20 19:38:50', NULL, NULL, NULL),
(402, 'KHA-FE-PF-11', 'KHA', 'ชั้น PF', 'GL.1A', 0, NULL, '2026-05-20 19:38:50', NULL, NULL, NULL),
(403, 'KHA-FE-PF-12', 'KHA', 'ชั้น PF', 'GL.2A', 0, NULL, '2026-05-20 19:38:50', NULL, NULL, NULL),
(404, 'KHA-FE-PF-13', 'KHA', 'ชั้น PF', 'GL.4A', 0, NULL, '2026-05-20 19:38:50', NULL, NULL, NULL),
(405, 'KHA-FE-PF-14', 'KHA', 'ชั้น PF', 'GL.7A', 0, NULL, '2026-05-20 19:38:50', NULL, NULL, NULL),
(406, 'KHA-FE-PF-15', 'KHA', 'ชั้น PF', 'GL.8A', 0, NULL, '2026-05-20 19:38:50', NULL, NULL, NULL),
(407, 'KHA-FE-PF-16', 'KHA', 'ชั้น PF', 'GL.1B', 0, NULL, '2026-05-20 19:38:50', NULL, NULL, NULL),
(408, 'KHA-FE-PF-17', 'KHA', 'ชั้น PF', 'GL.2B', 0, NULL, '2026-05-20 19:38:50', NULL, NULL, NULL),
(409, 'KHA-FE-PF-18', 'KHA', 'ชั้น PF', 'GL.4B', 0, NULL, '2026-05-20 19:38:50', NULL, NULL, NULL),
(410, 'KHA-FE-PF-19', 'KHA', 'ชั้น PF', 'GL.7B', 0, NULL, '2026-05-20 19:38:50', NULL, NULL, NULL),
(411, 'KHA-FE-PF-20', 'KHA', 'ชั้น PF', 'GL.8B', 0, NULL, '2026-05-20 19:38:50', NULL, NULL, NULL),
(412, 'DMG-FE-G-01', 'DMG', 'ชั้น G', 'GL.2-3A', 1, 'FHC-G-01', '2026-05-20 20:49:52', NULL, NULL, NULL),
(413, 'DMG-FE-G-02', 'DMG', 'ชั้น G', 'GL.5-6A', 1, 'FHC-G-02', '2026-05-20 20:49:52', NULL, NULL, NULL),
(414, 'DMG-FE-G-03', 'DMG', 'ชั้น G', 'GL.12-13A', 1, 'FHC-G-03', '2026-05-20 20:49:52', NULL, NULL, NULL),
(415, 'DMG-FE-G-04', 'DMG', 'ชั้น G', 'GL.15-16A', 1, 'FHC-G-04', '2026-05-20 20:49:52', NULL, NULL, NULL),
(416, 'DMG-FE-G-05', 'DMG', 'ชั้น G', 'GL.2-3B', 1, 'FHC-G-05', '2026-05-20 20:49:52', NULL, NULL, NULL),
(417, 'DMG-FE-G-06', 'DMG', 'ชั้น G', 'GL.5-6B', 1, 'FHC-G-06', '2026-05-20 20:49:52', NULL, NULL, NULL),
(418, 'DMG-FE-G-07', 'DMG', 'ชั้น G', 'GL.12-13B', 1, 'FHC-G-07', '2026-05-20 20:49:52', NULL, NULL, NULL),
(419, 'DMG-FE-G-08', 'DMG', 'ชั้น G', 'GL.15-16B', 1, 'FHC-G-08', '2026-05-20 20:49:52', NULL, NULL, NULL),
(420, 'DMG-FE-CC-01', 'DMG', 'ชั้น CC', 'GL.2A', 1, 'FHC-CC-01', '2026-05-20 20:49:52', NULL, NULL, NULL),
(421, 'DMG-FE-CC-02', 'DMG', 'ชั้น CC', 'GL.2A', 1, 'FHC-CC-02', '2026-05-20 20:49:52', NULL, NULL, NULL),
(422, 'DMG-FE-CC-03', 'DMG', 'ชั้น CC', 'GL.2B', 1, 'FHC-CC-03', '2026-05-20 20:49:52', NULL, NULL, NULL),
(423, 'DMG-FE-CC-04', 'DMG', 'ชั้น CC', 'GL.4A', 1, 'FHC-CC-04', '2026-05-20 20:49:52', NULL, NULL, NULL),
(424, 'DMG-FE-CC-05', 'DMG', 'ชั้น CC', 'GL.4B', 1, 'FHC-CC-05', '2026-05-20 20:49:52', NULL, NULL, NULL),
(425, 'DMG-FE-CC-06', 'DMG', 'ชั้น CC', 'GL.5A', 1, 'FHC-CC-06', '2026-05-20 20:49:52', NULL, NULL, NULL),
(426, 'DMG-FE-CC-07', 'DMG', 'ชั้น CC', 'GL.6A', 1, 'FHC-CC-07', '2026-05-20 20:49:52', NULL, NULL, NULL),
(427, 'DMG-FE-CC-08', 'DMG', 'ชั้น CC', 'GL.6B', 1, 'FHC-CC-08', '2026-05-20 20:49:52', NULL, NULL, NULL),
(428, 'DMG-FE-CC-09', 'DMG', 'ชั้น CC', 'GL.7A', 1, 'FHC-CC-09', '2026-05-20 20:49:52', NULL, NULL, NULL),
(429, 'DMG-FE-CC-10', 'DMG', 'ชั้น CC', 'GL.7B', 1, 'FHC-CC-10', '2026-05-20 20:49:52', NULL, NULL, NULL),
(430, 'DMG-FE-CC-11', 'DMG', 'ชั้น CC', 'GL.9A', 1, 'FHC-CC-11', '2026-05-20 20:49:52', NULL, NULL, NULL),
(431, 'DMG-FE-CC-12', 'DMG', 'ชั้น CC', 'GL.9B', 1, 'FHC-CC-12', '2026-05-20 20:49:52', NULL, NULL, NULL),
(432, 'DMG-FE-CC-13', 'DMG', 'ชั้น CC', 'GL.11A', 1, 'FHC-CC-13', '2026-05-20 20:49:52', NULL, NULL, NULL),
(433, 'DMG-FE-CC-14', 'DMG', 'ชั้น CC', 'GL.11B', 1, 'FHC-CC-14', '2026-05-20 20:49:52', NULL, NULL, NULL),
(434, 'DMG-FE-CC-15', 'DMG', 'ชั้น CC', 'GL.12A', 1, 'FHC-CC-15', '2026-05-20 20:49:52', NULL, NULL, NULL),
(435, 'DMG-FE-CC-16', 'DMG', 'ชั้น CC', 'GL.12B', 1, 'FHC-CC-16', '2026-05-20 20:49:52', NULL, NULL, NULL),
(436, 'DMG-FE-CC-17', 'DMG', 'ชั้น CC', 'GL.13A', 1, 'FHC-CC-17', '2026-05-20 20:49:52', NULL, NULL, NULL),
(437, 'DMG-FE-CC-18', 'DMG', 'ชั้น CC', 'GL.13B', 1, 'FHC-CC-18', '2026-05-20 20:49:52', NULL, NULL, NULL),
(438, 'DMG-FE-CC-19', 'DMG', 'ชั้น CC', 'GL.14A', 1, 'FHC-CC-19', '2026-05-20 20:49:52', NULL, NULL, NULL),
(439, 'DMG-FE-CC-20', 'DMG', 'ชั้น CC', 'GL.14B', 1, 'FHC-CC-20', '2026-05-20 20:49:52', NULL, NULL, NULL),
(440, 'DMG-FE-CC-21', 'DMG', 'ชั้น CC', 'GL.16A', 1, 'FHC-CC-21', '2026-05-20 20:49:52', NULL, NULL, NULL),
(441, 'DMG-FE-CC-22', 'DMG', 'ชั้น CC', 'GL.16B', 1, 'FHC-CC-22', '2026-05-20 20:49:52', NULL, NULL, NULL),
(442, 'DMG-FE-CC-23', 'DMG', 'ชั้น CC', 'GL.17A', 1, 'FHC-CC-23', '2026-05-20 20:49:52', NULL, NULL, NULL),
(443, 'DMG-FE-CC-24', 'DMG', 'ชั้น CC', 'GL.2A', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(444, 'DMG-FE-CC-25', 'DMG', 'ชั้น CC', 'GL.3A', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(445, 'DMG-FE-CC-26', 'DMG', 'ชั้น CC', 'GL.3B', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(446, 'DMG-FE-CC-27', 'DMG', 'ชั้น CC', 'GL.4B', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(447, 'DMG-FE-CC-28', 'DMG', 'ชั้น CC', 'GL.5A', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(448, 'DMG-FE-CC-29', 'DMG', 'ชั้น CC', 'GL.5B', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(449, 'DMG-FE-CC-30', 'DMG', 'ชั้น CC', 'GL.6A', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(450, 'DMG-FE-CC-31', 'DMG', 'ชั้น CC', 'GL.6B', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(451, 'DMG-FE-CC-32', 'DMG', 'ชั้น CC', 'GL.8A', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(452, 'DMG-FE-CC-33', 'DMG', 'ชั้น CC', 'GL.8B', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(453, 'DMG-FE-CC-34', 'DMG', 'ชั้น CC', 'GL.9A', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(454, 'DMG-FE-CC-35', 'DMG', 'ชั้น CC', 'GL.9B', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(455, 'DMG-FE-CC-36', 'DMG', 'ชั้น CC', 'GL.10A', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(456, 'DMG-FE-CC-37', 'DMG', 'ชั้น CC', 'GL.10B', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(457, 'DMG-FE-CC-38', 'DMG', 'ชั้น CC', 'GL.12A', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(458, 'DMG-FE-CC-39', 'DMG', 'ชั้น CC', 'GL.12B', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(459, 'DMG-FE-CC-40', 'DMG', 'ชั้น CC', 'GL.13B', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(460, 'DMG-FE-CC-41', 'DMG', 'ชั้น CC', 'GL.14B', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(461, 'DMG-FE-CC-42', 'DMG', 'ชั้น CC', 'GL.15A', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(462, 'DMG-FE-CC-43', 'DMG', 'ชั้น CC', 'GL.15B', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(463, 'DMG-FE-CC-44', 'DMG', 'ชั้น CC', 'GL.16A', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(464, 'DMG-FE-CC-45', 'DMG', 'ชั้น CC', 'GL.16B', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(465, 'DMG-FE-LD-01', 'DMG', 'ชั้น LD', 'GL.2A', 1, 'FHC-LD-01', '2026-05-20 20:49:52', NULL, NULL, NULL),
(466, 'DMG-FE-LD-02', 'DMG', 'ชั้น LD', 'GL.4A', 1, 'FHC-LD-02', '2026-05-20 20:49:52', NULL, NULL, NULL),
(467, 'DMG-FE-LD-03', 'DMG', 'ชั้น LD', 'GL.5A', 1, 'FHC-LD-03', '2026-05-20 20:49:52', NULL, NULL, NULL),
(468, 'DMG-FE-LD-04', 'DMG', 'ชั้น LD', 'GL.6A', 1, 'FHC-LD-04', '2026-05-20 20:49:52', NULL, NULL, NULL),
(469, 'DMG-FE-LD-05', 'DMG', 'ชั้น LD', 'GL.8A', 1, 'FHC-LD-05', '2026-05-20 20:49:52', NULL, NULL, NULL),
(470, 'DMG-FE-LD-06', 'DMG', 'ชั้น LD', 'GL.9A', 1, 'FHC-LD-06', '2026-05-20 20:49:52', NULL, NULL, NULL),
(471, 'DMG-FE-LD-07', 'DMG', 'ชั้น LD', 'GL.11A', 1, 'FHC-LD-07', '2026-05-20 20:49:52', NULL, NULL, NULL),
(472, 'DMG-FE-LD-08', 'DMG', 'ชั้น LD', 'GL.12A', 1, 'FHC-LD-08', '2026-05-20 20:49:52', NULL, NULL, NULL),
(473, 'DMG-FE-LD-09', 'DMG', 'ชั้น LD', 'GL.13A', 1, 'FHC-LD-09', '2026-05-20 20:49:52', NULL, NULL, NULL),
(474, 'DMG-FE-LD-10', 'DMG', 'ชั้น LD', 'GL.14A', 1, 'FHC-LD-10', '2026-05-20 20:49:52', NULL, NULL, NULL),
(475, 'DMG-FE-LD-11', 'DMG', 'ชั้น LD', 'GL.16A', 1, 'FHC-LD-11', '2026-05-20 20:49:52', NULL, NULL, NULL),
(476, 'DMG-FE-LD-12', 'DMG', 'ชั้น LD', 'GL.2B', 1, 'FHC-LD-12', '2026-05-20 20:49:52', NULL, NULL, NULL),
(477, 'DMG-FE-LD-13', 'DMG', 'ชั้น LD', 'GL.4B', 1, 'FHC-LD-13', '2026-05-20 20:49:52', NULL, NULL, NULL),
(478, 'DMG-FE-LD-14', 'DMG', 'ชั้น LD', 'GL.5B', 1, 'FHC-LD-14', '2026-05-20 20:49:52', NULL, NULL, NULL),
(479, 'DMG-FE-LD-15', 'DMG', 'ชั้น LD', 'GL.6B', 1, 'FHC-LD-15', '2026-05-20 20:49:52', NULL, NULL, NULL),
(480, 'DMG-FE-LD-16', 'DMG', 'ชั้น LD', 'GL.8B', 1, 'FHC-LD-16', '2026-05-20 20:49:52', NULL, NULL, NULL),
(481, 'DMG-FE-LD-17', 'DMG', 'ชั้น LD', 'GL.9B', 1, 'FHC-LD-17', '2026-05-20 20:49:52', NULL, NULL, NULL),
(482, 'DMG-FE-LD-18', 'DMG', 'ชั้น LD', 'GL.11B', 1, 'FHC-LD-18', '2026-05-20 20:49:52', NULL, NULL, NULL),
(483, 'DMG-FE-LD-19', 'DMG', 'ชั้น LD', 'GL.12B', 1, 'FHC-LD-19', '2026-05-20 20:49:52', NULL, NULL, NULL),
(484, 'DMG-FE-LD-20', 'DMG', 'ชั้น LD', 'GL.13B', 1, 'FHC-LD-20', '2026-05-20 20:49:52', NULL, NULL, NULL),
(485, 'DMG-FE-LD-21', 'DMG', 'ชั้น LD', 'GL.14B', 1, 'FHC-LD-21', '2026-05-20 20:49:52', NULL, NULL, NULL),
(486, 'DMG-FE-LD-22', 'DMG', 'ชั้น LD', 'GL.16B', 1, 'FHC-LD-22', '2026-05-20 20:49:52', NULL, NULL, NULL),
(487, 'DMG-FE-LD-23', 'DMG', 'ชั้น LD', 'GL.2A', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(488, 'DMG-FE-LD-24', 'DMG', 'ชั้น LD', 'GL.3A', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(489, 'DMG-FE-LD-25', 'DMG', 'ชั้น LD', 'GL.4A', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(490, 'DMG-FE-LD-26', 'DMG', 'ชั้น LD', 'GL.5A', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL);
INSERT INTO `fire_locations` (`id`, `serial_no`, `station_name`, `location_building`, `location_detail`, `is_fhc`, `fhc_num`, `created_at`, `install_date`, `previous_station`, `previous_detail`) VALUES
(491, 'DMG-FE-LD-27', 'DMG', 'ชั้น LD', 'GL.6A', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(492, 'DMG-FE-LD-28', 'DMG', 'ชั้น LD', 'GL.7A', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(493, 'DMG-FE-LD-29', 'DMG', 'ชั้น LD', 'GL.8A', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(494, 'DMG-FE-LD-30', 'DMG', 'ชั้น LD', 'GL.9A', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(495, 'DMG-FE-LD-31', 'DMG', 'ชั้น LD', 'GL.10A', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(496, 'DMG-FE-LD-32', 'DMG', 'ชั้น LD', 'GL.11A', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(497, 'DMG-FE-LD-33', 'DMG', 'ชั้น LD', 'GL.12A', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(498, 'DMG-FE-LD-34', 'DMG', 'ชั้น LD', 'GL.13A', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(499, 'DMG-FE-LD-35', 'DMG', 'ชั้น LD', 'GL.14A', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(500, 'DMG-FE-LD-36', 'DMG', 'ชั้น LD', 'GL.15A', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(501, 'DMG-FE-LD-37', 'DMG', 'ชั้น LD', 'GL.16A', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(502, 'DMG-FE-LD-38', 'DMG', 'ชั้น LD', 'GL.2B', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(503, 'DMG-FE-LD-39', 'DMG', 'ชั้น LD', 'GL.3B', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(504, 'DMG-FE-LD-40', 'DMG', 'ชั้น LD', 'GL.4B', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(505, 'DMG-FE-LD-41', 'DMG', 'ชั้น LD', 'GL.5B', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(506, 'DMG-FE-LD-42', 'DMG', 'ชั้น LD', 'GL.6B', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(507, 'DMG-FE-LD-43', 'DMG', 'ชั้น LD', 'GL.7B', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(508, 'DMG-FE-LD-44', 'DMG', 'ชั้น LD', 'GL.7B', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(509, 'DMG-FE-LD-45', 'DMG', 'ชั้น LD', 'GL.9B', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(510, 'DMG-FE-LD-46', 'DMG', 'ชั้น LD', 'GL.9B', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(511, 'DMG-FE-LD-47', 'DMG', 'ชั้น LD', 'GL.11B', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(512, 'DMG-FE-LD-48', 'DMG', 'ชั้น LD', 'GL.12B', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(513, 'DMG-FE-LD-49', 'DMG', 'ชั้น LD', 'GL.13B', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(514, 'DMG-FE-LD-50', 'DMG', 'ชั้น LD', 'GL.14B', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(515, 'DMG-FE-LD-51', 'DMG', 'ชั้น LD', 'GL.15B', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(516, 'DMG-FE-LD-52', 'DMG', 'ชั้น LD', 'GL.16B', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(517, 'DMG-FE-CT-01', 'DMG', 'ชั้น CT', 'GL.6A', 1, 'FHC-CT-01', '2026-05-20 20:49:52', NULL, NULL, NULL),
(518, 'DMG-FE-CT-02', 'DMG', 'ชั้น CT', 'GL.7-8A', 1, 'FHC-CT-02', '2026-05-20 20:49:52', NULL, NULL, NULL),
(519, 'DMG-FE-CT-03', 'DMG', 'ชั้น CT', 'GL.9A', 1, 'FHC-CT-03', '2026-05-20 20:49:52', NULL, NULL, NULL),
(520, 'DMG-FE-CT-04', 'DMG', 'ชั้น CT', 'GL.10-11A', 1, 'FHC-CT-04', '2026-05-20 20:49:52', NULL, NULL, NULL),
(521, 'DMG-FE-CT-05', 'DMG', 'ชั้น CT', 'GL.12A', 1, 'FHC-CT-05', '2026-05-20 20:49:52', NULL, NULL, NULL),
(522, 'DMG-FE-CT-06', 'DMG', 'ชั้น CT', 'GL.6B', 1, 'FHC-CT-06', '2026-05-20 20:49:52', NULL, NULL, NULL),
(523, 'DMG-FE-CT-07', 'DMG', 'ชั้น CT', 'GL.7-8B', 1, 'FHC-CT-07', '2026-05-20 20:49:52', NULL, NULL, NULL),
(524, 'DMG-FE-CT-08', 'DMG', 'ชั้น CT', 'GL.9B', 1, 'FHC-CT-08', '2026-05-20 20:49:52', NULL, NULL, NULL),
(525, 'DMG-FE-CT-09', 'DMG', 'ชั้น CT', 'GL.10-11B', 1, 'FHC-CT-09', '2026-05-20 20:49:52', NULL, NULL, NULL),
(526, 'DMG-FE-CT-10', 'DMG', 'ชั้น CT', 'GL.12B', 1, 'FHC-CT-10', '2026-05-20 20:49:52', NULL, NULL, NULL),
(527, 'DMG-FE-CT-11', 'DMG', 'ชั้น CT', 'GL.7A', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(528, 'DMG-FE-CT-12', 'DMG', 'ชั้น CT', 'GL.8A', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(529, 'DMG-FE-CT-13', 'DMG', 'ชั้น CT', 'GL.9A', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(530, 'DMG-FE-CT-14', 'DMG', 'ชั้น CT', 'GL.10A', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(531, 'DMG-FE-CT-15', 'DMG', 'ชั้น CT', 'GL.11A', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(532, 'DMG-FE-CT-16', 'DMG', 'ชั้น CT', 'GL.7B', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(533, 'DMG-FE-CT-17', 'DMG', 'ชั้น CT', 'GL.8B', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(534, 'DMG-FE-CT-18', 'DMG', 'ชั้น CT', 'GL.9B', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(535, 'DMG-FE-CT-19', 'DMG', 'ชั้น CT', 'GL.10B', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(536, 'DMG-FE-CT-20', 'DMG', 'ชั้น CT', 'GL.11B', 0, NULL, '2026-05-20 20:49:52', NULL, NULL, NULL),
(537, 'LHK-FE-PF-01', 'LHK', 'ชั้น PF', 'GL.1A', 1, 'FHC-PF-01', '2026-05-20 21:03:26', NULL, NULL, NULL),
(538, 'LHK-FE-PF-02', 'LHK', 'ชั้น PF', 'GL.1B', 1, 'FHC-PF-02', '2026-05-20 21:03:26', NULL, NULL, NULL),
(539, 'LHK-FE-PF-03', 'LHK', 'ชั้น PF', 'GL.8A', 1, 'FHC-PF-03', '2026-05-20 21:03:26', NULL, NULL, NULL),
(540, 'LHK-FE-PF-04', 'LHK', 'ชั้น PF', 'GL.8B', 1, 'FHC-PF-04', '2026-05-20 21:03:26', NULL, NULL, NULL),
(541, 'LHK-FE-PF-05', 'LHK', 'ชั้น PF', 'GL.3A', 0, NULL, '2026-05-20 21:03:26', NULL, NULL, NULL),
(542, 'LHK-FE-CC-01', 'LHK', 'ชั้น CC', 'GL.1A', 1, 'FHC-CC-01', '2026-05-20 21:03:26', NULL, NULL, NULL),
(543, 'LHK-FE-CC-02', 'LHK', 'ชั้น CC', 'GL.1B', 1, 'FHC-CC-02', '2026-05-20 21:03:26', NULL, NULL, NULL),
(544, 'LHK-FE-CC-03', 'LHK', 'ชั้น CC', 'GL.3A', 1, 'FHC-CC-03', '2026-05-20 21:03:26', NULL, NULL, NULL),
(545, 'LHK-FE-CC-04', 'LHK', 'ชั้น CC', 'GL.3B', 1, 'FHC-CC-04', '2026-05-20 21:03:26', NULL, NULL, NULL),
(546, 'LHK-FE-CC-05', 'LHK', 'ชั้น CC', 'GL.4A', 1, 'FHC-CC-05', '2026-05-20 21:03:26', NULL, NULL, NULL),
(547, 'LHK-FE-CC-06', 'LHK', 'ชั้น CC', 'GL.5A', 1, 'FHC-CC-06', '2026-05-20 21:03:26', NULL, NULL, NULL),
(548, 'LHK-FE-CC-07', 'LHK', 'ชั้น CC', 'GL.6A', 1, 'FHC-CC-07', '2026-05-20 21:03:26', NULL, NULL, NULL),
(549, 'LHK-FE-CC-08', 'LHK', 'ชั้น CC', 'GL.6B', 1, 'FHC-CC-08', '2026-05-20 21:03:26', NULL, NULL, NULL),
(550, 'LHK-FE-CC-09', 'LHK', 'ชั้น CC', 'GL.8A', 1, 'FHC-CC-09', '2026-05-20 21:03:26', NULL, NULL, NULL),
(551, 'LHK-FE-CC-10', 'LHK', 'ชั้น CC', 'GL.8B', 1, 'FHC-CC-10', '2026-05-20 21:03:26', NULL, NULL, NULL),
(552, 'LHK-FE-CC-11', 'LHK', 'ชั้น CC', 'ห้อง M&E', 0, NULL, '2026-05-20 21:03:26', NULL, NULL, NULL),
(553, 'LHK-FE-CC-12', 'LHK', 'ชั้น CC', 'ห้อง M&E', 0, NULL, '2026-05-20 21:03:26', NULL, NULL, NULL),
(554, 'LHK-FE-CC-13', 'LHK', 'ชั้น CC', 'ห้อง SIGNALLING', 0, NULL, '2026-05-20 21:03:26', NULL, NULL, NULL),
(555, 'LHK-FE-CC-14', 'LHK', 'ชั้น CC', 'ห้อง SIGNALLING BATT', 0, NULL, '2026-05-20 21:03:26', NULL, NULL, NULL),
(556, 'LHK-FE-CC-15', 'LHK', 'ชั้น CC', 'ห้อง COMMUNICATION', 0, NULL, '2026-05-20 21:03:26', NULL, NULL, NULL),
(557, 'LHK-FE-CC-16', 'LHK', 'ชั้น CC', 'ห้อง UPS/BATT', 0, NULL, '2026-05-20 21:03:26', NULL, NULL, NULL),
(558, 'LHK-FE-CC-17', 'LHK', 'ชั้น CC', 'ห้อง HV 1', 0, NULL, '2026-05-20 21:03:26', NULL, NULL, NULL),
(559, 'LHK-FE-CC-18', 'LHK', 'ชั้น CC', 'ห้อง HV 2', 0, NULL, '2026-05-20 21:03:26', NULL, NULL, NULL),
(560, 'LHK-FE-CC-19', 'LHK', 'ชั้น CC', 'ห้อง LV 1', 0, NULL, '2026-05-20 21:03:26', NULL, NULL, NULL),
(561, 'LHK-FE-CC-20', 'LHK', 'ชั้น CC', 'ห้อง LV 2', 0, NULL, '2026-05-20 21:03:26', NULL, NULL, NULL),
(562, 'LHK-FE-CC-21', 'LHK', 'ชั้น CC', 'GL.2A หน้าทางเชื่อม', 0, NULL, '2026-05-20 21:03:26', NULL, NULL, NULL),
(563, 'LHK-FE-CC-22', 'LHK', 'ชั้น CC', 'GL.2B ตรงข้ามทางเชื่อม', 0, NULL, '2026-05-20 21:03:26', NULL, NULL, NULL),
(564, 'LHK-FE-CC-23', 'LHK', 'ชั้น CC', 'GL.2A', 0, NULL, '2026-05-20 21:03:26', NULL, NULL, NULL),
(565, 'LHK-FE-CC-24', 'LHK', 'ชั้น CC', 'GL.2B', 0, NULL, '2026-05-20 21:03:26', NULL, NULL, NULL),
(566, 'LHK-FE-CC-25', 'LHK', 'ชั้น CC', 'GL.3A', 0, NULL, '2026-05-20 21:03:26', NULL, NULL, NULL),
(567, 'LHK-FE-CC-26', 'LHK', 'ชั้น CC', 'GL.3B', 0, NULL, '2026-05-20 21:03:26', NULL, NULL, NULL),
(568, 'LHK-FE-CC-27', 'LHK', 'ชั้น CC', 'GL.4A', 0, NULL, '2026-05-20 21:03:26', NULL, NULL, NULL),
(569, 'LHK-FE-CC-28', 'LHK', 'ชั้น CC', 'GL.4B', 0, NULL, '2026-05-20 21:03:26', NULL, NULL, NULL),
(570, 'LHK-FE-CC-29', 'LHK', 'ชั้น CC', 'GL.5A', 0, NULL, '2026-05-20 21:03:26', NULL, NULL, NULL),
(571, 'LHK-FE-CC-30', 'LHK', 'ชั้น CC', 'GL.5B', 0, NULL, '2026-05-20 21:03:26', NULL, NULL, NULL),
(572, 'LHK-FE-CC-31', 'LHK', 'ชั้น CC', 'GL.6A', 0, NULL, '2026-05-20 21:03:26', NULL, NULL, NULL),
(573, 'LHK-FE-CC-32', 'LHK', 'ชั้น CC', 'GL.6B', 0, NULL, '2026-05-20 21:03:26', NULL, NULL, NULL),
(574, 'LHK-FE-CC-33', 'LHK', 'ชั้น CC', 'GL.7A', 0, NULL, '2026-05-20 21:03:26', NULL, NULL, NULL),
(575, 'LHK-FE-CC-34', 'LHK', 'ชั้น CC', 'GL.7B', 0, NULL, '2026-05-20 21:03:26', NULL, NULL, NULL),
(576, 'LHK-FE-CC-35', 'LHK', 'ชั้น CC', 'GL.7B ตรงข้ามทางเชื่อม', 0, NULL, '2026-05-20 21:03:26', NULL, NULL, NULL),
(577, 'LHK-FE-CC-36', 'LHK', 'ชั้น CC', 'GL.8A', 0, NULL, '2026-05-20 21:03:26', NULL, NULL, NULL),
(578, 'LHK-FE-CC-37', 'LHK', 'ชั้น CC', 'GL.8B', 0, NULL, '2026-05-20 21:03:26', NULL, NULL, NULL),
(579, 'RST-FE-CC-01', 'RST', 'ชั้น CC', 'GL.2B', 1, 'FHC-CC-01', '2026-05-20 21:44:32', NULL, NULL, NULL),
(580, 'RST-FE-CC-02', 'RST', 'ชั้น CC', 'GL.2C', 1, 'FHC-CC-02', '2026-05-20 21:44:32', NULL, NULL, NULL),
(581, 'RST-FE-CC-03', 'RST', 'ชั้น CC', 'GL.4B', 1, 'FHC-CC-03', '2026-05-20 21:44:32', NULL, NULL, NULL),
(582, 'RST-FE-CC-04', 'RST', 'ชั้น CC', 'GL.4C', 1, 'FHC-CC-04', '2026-05-20 21:44:32', NULL, NULL, NULL),
(583, 'RST-FE-CC-05', 'RST', 'ชั้น CC', 'GL.5B', 1, 'FHC-CC-05', '2026-05-20 21:44:32', NULL, NULL, NULL),
(584, 'RST-FE-CC-06', 'RST', 'ชั้น CC', 'GL.5C', 1, 'FHC-CC-06', '2026-05-20 21:44:32', NULL, NULL, NULL),
(585, 'RST-FE-CC-07', 'RST', 'ชั้น CC', 'GL.6B', 1, 'FHC-CC-07', '2026-05-20 21:44:32', NULL, NULL, NULL),
(586, 'RST-FE-CC-08', 'RST', 'ชั้น CC', 'GL.6C', 1, 'FHC-CC-08', '2026-05-20 21:44:32', NULL, NULL, NULL),
(587, 'RST-FE-CC-09', 'RST', 'ชั้น CC', 'GL.7B', 1, 'FHC-CC-09', '2026-05-20 21:44:32', NULL, NULL, NULL),
(588, 'RST-FE-CC-10', 'RST', 'ชั้น CC', 'GL.7C', 1, 'FHC-CC-10', '2026-05-20 21:44:32', NULL, NULL, NULL),
(589, 'RST-FE-CC-11', 'RST', 'ชั้น CC', 'GL.9B', 1, 'FHC-CC-11', '2026-05-20 21:44:32', NULL, NULL, NULL),
(590, 'RST-FE-CC-12', 'RST', 'ชั้น CC', 'GL.9C', 1, 'FHC-CC-12', '2026-05-20 21:44:32', NULL, NULL, NULL),
(591, 'RST-FE-CC-13', 'RST', 'ชั้น CC', 'ห้อง M&E', 1, 'FHC-CC-13', '2026-05-20 21:44:32', NULL, NULL, NULL),
(592, 'RST-FE-CC-14', 'RST', 'ชั้น CC', 'ห้อง M&E', 1, 'FHC-CC-14', '2026-05-20 21:44:32', NULL, NULL, NULL),
(593, 'RST-FE-CC-15', 'RST', 'ชั้น CC', 'GL.2B', 0, NULL, '2026-05-20 21:44:32', NULL, NULL, NULL),
(594, 'RST-FE-CC-16', 'RST', 'ชั้น CC', 'GL.2C', 0, NULL, '2026-05-20 21:44:32', NULL, NULL, NULL),
(595, 'RST-FE-CC-17', 'RST', 'ชั้น CC', 'GL.3B', 0, NULL, '2026-05-20 21:44:32', NULL, NULL, NULL),
(596, 'RST-FE-CC-18', 'RST', 'ชั้น CC', 'GL.3C', 0, NULL, '2026-05-20 21:44:32', NULL, NULL, NULL),
(597, 'RST-FE-CC-19', 'RST', 'ชั้น CC', 'GL.4B', 0, NULL, '2026-05-20 21:44:32', NULL, NULL, NULL),
(598, 'RST-FE-CC-20', 'RST', 'ชั้น CC', 'GL.4C', 0, NULL, '2026-05-20 21:44:32', NULL, NULL, NULL),
(599, 'RST-FE-CC-21', 'RST', 'ชั้น CC', 'GL.5B', 0, NULL, '2026-05-20 21:44:32', NULL, NULL, NULL),
(600, 'RST-FE-CC-22', 'RST', 'ชั้น CC', 'GL.5C', 0, NULL, '2026-05-20 21:44:32', NULL, NULL, NULL),
(601, 'RST-FE-CC-23', 'RST', 'ชั้น CC', 'GL.6B', 0, NULL, '2026-05-20 21:44:32', NULL, NULL, NULL),
(602, 'RST-FE-CC-24', 'RST', 'ชั้น CC', 'GL.6C', 0, NULL, '2026-05-20 21:44:32', NULL, NULL, NULL),
(603, 'RST-FE-CC-25', 'RST', 'ชั้น CC', 'GL.7B', 0, NULL, '2026-05-20 21:44:32', NULL, NULL, NULL),
(604, 'RST-FE-CC-26', 'RST', 'ชั้น CC', 'GL.7C', 0, NULL, '2026-05-20 21:44:32', NULL, NULL, NULL),
(605, 'RST-FE-CC-27', 'RST', 'ชั้น CC', 'GL.8B', 0, NULL, '2026-05-20 21:44:32', NULL, NULL, NULL),
(606, 'RST-FE-CC-28', 'RST', 'ชั้น CC', 'GL.8C', 0, NULL, '2026-05-20 21:44:32', NULL, NULL, NULL),
(607, 'RST-FE-CC-29', 'RST', 'ชั้น CC', 'GL.9B', 0, NULL, '2026-05-20 21:44:32', NULL, NULL, NULL),
(608, 'RST-FE-CC-30', 'RST', 'ชั้น CC', 'GL.9C', 0, NULL, '2026-05-20 21:44:32', NULL, NULL, NULL),
(609, 'RST-FE-LD-01', 'RST', 'ชั้น LD', 'GL.3B', 1, 'FHC-LD-01', '2026-05-20 21:49:10', NULL, NULL, NULL),
(610, 'RST-FE-LD-02', 'RST', 'ชั้น LD', 'GL.5B', 1, 'FHC-LD-02', '2026-05-20 21:49:10', NULL, NULL, NULL),
(611, 'RST-FE-LD-03', 'RST', 'ชั้น LD', 'GL.7B', 1, 'FHC-LD-03', '2026-05-20 21:49:10', NULL, NULL, NULL),
(612, 'RST-FE-LD-04', 'RST', 'ชั้น LD', 'GL.10B', 1, 'FHC-LD-04', '2026-05-20 21:49:10', NULL, NULL, NULL),
(613, 'RST-FE-LD-05', 'RST', 'ชั้น LD', 'GL.3C', 1, 'FHC-LD-05', '2026-05-20 21:49:10', NULL, NULL, NULL),
(614, 'RST-FE-LD-06', 'RST', 'ชั้น LD', 'GL.5C', 1, 'FHC-LD-06', '2026-05-20 21:49:10', NULL, NULL, NULL),
(615, 'RST-FE-LD-07', 'RST', 'ชั้น LD', 'GL.7C', 1, 'FHC-LD-07', '2026-05-20 21:49:10', NULL, NULL, NULL),
(616, 'RST-FE-LD-08', 'RST', 'ชั้น LD', 'GL.10C', 1, 'FHC-LD-08', '2026-05-20 21:49:10', NULL, NULL, NULL),
(617, 'RST-FE-CT-01', 'RST', 'ชั้น CT', 'GL.2B', 1, 'FHC-CT-01', '2026-05-20 21:49:10', NULL, NULL, NULL),
(618, 'RST-FE-CT-02', 'RST', 'ชั้น CT', 'GL.4B', 1, 'FHC-CT-02', '2026-05-20 21:49:10', NULL, NULL, NULL),
(619, 'RST-FE-CT-03', 'RST', 'ชั้น CT', 'GL.5B', 1, 'FHC-CT-03', '2026-05-20 21:49:10', NULL, NULL, NULL),
(620, 'RST-FE-CT-04', 'RST', 'ชั้น CT', 'GL.6B', 1, 'FHC-CT-04', '2026-05-20 21:49:10', NULL, NULL, NULL),
(621, 'RST-FE-CT-05', 'RST', 'ชั้น CT', 'GL.7B', 1, 'FHC-CT-05', '2026-05-20 21:49:10', NULL, NULL, NULL),
(622, 'RST-FE-CT-06', 'RST', 'ชั้น CT', 'GL.2C', 1, 'FHC-CT-06', '2026-05-20 21:49:10', NULL, NULL, NULL),
(623, 'RST-FE-CT-07', 'RST', 'ชั้น CT', 'GL.4C', 1, 'FHC-CT-07', '2026-05-20 21:49:10', NULL, NULL, NULL),
(624, 'RST-FE-CT-08', 'RST', 'ชั้น CT', 'GL.5C', 1, 'FHC-CT-08', '2026-05-20 21:49:10', NULL, NULL, NULL),
(625, 'RST-FE-CT-09', 'RST', 'ชั้น CT', 'GL.6C', 1, 'FHC-CT-09', '2026-05-20 21:49:10', NULL, NULL, NULL),
(626, 'RST-FE-CT-10', 'RST', 'ชั้น CT', 'GL.7C', 1, 'FHC-CT-10', '2026-05-20 21:49:10', NULL, NULL, NULL),
(627, 'RST-FE-CT-11', 'RST', 'ชั้น CT', 'GL.2B', 0, NULL, '2026-05-20 21:49:10', NULL, NULL, NULL),
(628, 'RST-FE-CT-12', 'RST', 'ชั้น CT', 'GL.3B', 0, NULL, '2026-05-20 21:49:10', NULL, NULL, NULL),
(629, 'RST-FE-CT-13', 'RST', 'ชั้น CT', 'GL.4B', 0, NULL, '2026-05-20 21:49:10', NULL, NULL, NULL),
(630, 'RST-FE-CT-14', 'RST', 'ชั้น CT', 'GL.5B', 0, NULL, '2026-05-20 21:49:10', NULL, NULL, NULL),
(631, 'RST-FE-CT-15', 'RST', 'ชั้น CT', 'GL.6B', 0, NULL, '2026-05-20 21:49:10', NULL, NULL, NULL),
(632, 'RST-FE-CT-16', 'RST', 'ชั้น CT', 'GL.7B', 0, NULL, '2026-05-20 21:49:10', NULL, NULL, NULL),
(633, 'RST-FE-CT-17', 'RST', 'ชั้น CT', 'GL.8B', 0, NULL, '2026-05-20 21:49:10', NULL, NULL, NULL),
(634, 'RST-FE-CT-18', 'RST', 'ชั้น CT', 'GL.9B', 0, NULL, '2026-05-20 21:49:10', NULL, NULL, NULL),
(635, 'RST-FE-CT-19', 'RST', 'ชั้น CT', 'GL.2C', 0, NULL, '2026-05-20 21:49:10', NULL, NULL, NULL),
(636, 'RST-FE-CT-20', 'RST', 'ชั้น CT', 'GL.3C', 0, NULL, '2026-05-20 21:49:10', NULL, NULL, NULL),
(637, 'RST-FE-CT-21', 'RST', 'ชั้น CT', 'GL.4C', 0, NULL, '2026-05-20 21:49:10', NULL, NULL, NULL),
(638, 'RST-FE-CT-22', 'RST', 'ชั้น CT', 'GL.5C', 0, NULL, '2026-05-20 21:49:10', NULL, NULL, NULL),
(639, 'RST-FE-CT-23', 'RST', 'ชั้น CT', 'GL.6C', 0, NULL, '2026-05-20 21:49:10', NULL, NULL, NULL),
(640, 'RST-FE-CT-24', 'RST', 'ชั้น CT', 'GL.7C', 0, NULL, '2026-05-20 21:49:10', NULL, NULL, NULL),
(641, 'RST-FE-CT-25', 'RST', 'ชั้น CT', 'GL.8C', 0, NULL, '2026-05-20 21:49:10', NULL, NULL, NULL),
(642, 'RST-FE-CT-26', 'RST', 'ชั้น CT', 'GL.9C', 0, NULL, '2026-05-20 21:49:10', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `hcd_documents`
--

CREATE TABLE `hcd_documents` (
  `id` int(11) NOT NULL,
  `doc_type` varchar(100) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `publish_date` datetime NOT NULL,
  `publisher_name` varchar(255) NOT NULL,
  `file_path` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hcd_documents`
--

INSERT INTO `hcd_documents` (`id`, `doc_type`, `subject`, `publish_date`, `publisher_name`, `file_path`) VALUES
(3, 'แบบฟอร์ม', 'FM-HUR-043 หนังสือยินยอมให้หักเงินเดือน Rev.01', '2026-03-09 10:32:58', 'ว่าที่ร.ต. ภัทรพงศ์ เกตุแก้ว', 'uploads/hcd/HCD_1773027178_69ae3f6acd9e5.pdf'),
(4, 'ประกาศ/คำสั่ง', 'ข้อมูลมติ คณะรัฐมนตรี', '2026-03-11 13:57:39', 'นายสุเทพ พันธุ์เพ็ง', 'uploads/hcd/HCD_1773212259_69b11263b01d5.pdf'),
(5, 'ประกาศ/คำสั่ง', 'ข้อบังคับ ของบริษัทรถไฟฟ้า ร.ฟ.ท. จำกัด', '2026-03-11 13:57:56', 'นายสุเทพ พันธุ์เพ็ง', 'uploads/hcd/HCD_1773212276_69b112744ee27.pdf'),
(6, 'ประกาศ/คำสั่ง', 'อำนาจหน้าที่และความรับผิดชอบของหน่วนงาน ตามโครงสร้างองค์กร ฉบับที่ 7', '2026-03-11 13:58:14', 'นายสุเทพ พันธุ์เพ็ง', 'uploads/hcd/HCD_1773212294_69b1128636047.pdf');

-- --------------------------------------------------------

--
-- Table structure for table `holidays`
--

CREATE TABLE `holidays` (
  `id` int(11) NOT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `holiday_name` varchar(255) NOT NULL,
  `holiday_date_text` varchar(255) NOT NULL,
  `compensation_text` varchar(255) DEFAULT NULL,
  `comp_date` date DEFAULT NULL,
  `createdAt` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `holidays`
--

INSERT INTO `holidays` (`id`, `start_date`, `end_date`, `holiday_name`, `holiday_date_text`, `compensation_text`, `comp_date`, `createdAt`) VALUES
(20, '2026-01-01', '0000-00-00', 'วันขึ้นปีใหม่', 'วันพฤหัสบดีที่ 1 มกราคม 2569', '', '0000-00-00', '2026-03-09 05:05:06'),
(22, '2026-03-03', '0000-00-00', 'วันมาฆบูชา', 'วันอังคารที่ 3 มีนาคม 2569', '', '0000-00-00', '2026-03-09 05:07:29'),
(23, '2026-01-02', '0000-00-00', 'วันหยุดราชการเพิ่มเป็นกรณีพิเศษ', 'วันศุกร์ที่ 2 มกราคม 2569', '', '0000-00-00', '2026-03-09 05:08:53'),
(24, '2026-04-06', '0000-00-00', 'วันพระบาทสมเด็จ พระพุทธยอดฟ้าจุฬาโลกมหาราช และวันที่ระลึกมหาจักรีบรมราชวงศ์', 'วันจันทร์ที่ 6 เมษายน 2569', '', '0000-00-00', '2026-03-09 05:09:33'),
(25, '2026-04-13', '2026-04-15', 'วันสงกรานต์', 'วันจันทร์ที่ 13 เมษายน 2569 - วันพุธที่ 15 เมษายน 2569', '', '0000-00-00', '2026-03-09 05:10:05'),
(26, '2026-05-01', '0000-00-00', 'วันแรงงานแห่งชาติ', 'วันศุกร์ที่ 1 พฤษภาคม 2569', '', '0000-00-00', '2026-03-09 05:10:56'),
(27, '2026-05-04', '0000-00-00', 'วันฉัตรมงคล', 'วันจันทร์ที่ 4 พฤษภาคม 2569', '', '0000-00-00', '2026-03-09 05:11:20'),
(28, '2026-05-13', '0000-00-00', 'วันพืชมงคลจรดพระนังคัล แรกนาขวัญ', 'วันพุธที่ 13 พฤษภาคม 2569', '', '0000-00-00', '2026-03-09 05:11:36'),
(29, '2026-05-31', '0000-00-00', 'วันวิสาขบูชา', 'วันอาทิตย์ที่ 31 พฤษภาคม 2569', 'ชดเชยวันจันทร์ที่ 1 มิถุนายน 2569', '2026-06-01', '2026-03-09 09:20:21'),
(30, '2026-06-03', '0000-00-00', 'วันเฉลิมพระชนมพรรษา สมเด็จพระนางเจ้าสุทิดา พัชรสุธาพิมลลักษณ พระบรมราชินี', 'วันพุธที่ 3 มิถุนายน 2569', '', '0000-00-00', '2026-03-09 09:20:52'),
(31, '2026-07-28', '0000-00-00', 'วันเฉลิมพระชนมพรรษา พระบาทสมเด็จพระเจ้าอยู่หัว', 'วันอังคารที่ 28 กรกฎาคม 2569', '', '0000-00-00', '2026-03-09 09:21:06'),
(32, '2026-07-29', '0000-00-00', 'วันอาสาฬหบูชา', 'วันพุธที่ 29 กรกฎาคม 2569', '', '0000-00-00', '2026-03-09 09:21:21'),
(33, '2026-07-30', '0000-00-00', 'วันเข้าพรรษา', 'วันพฤหัสบดีที่ 30 กรกฎาคม 2569', '', '0000-00-00', '2026-03-09 09:21:36'),
(34, '2026-08-12', '0000-00-00', 'วันเฉลิมพระชนมพรรษา สมเด็จพระนางเจ้าสิริกิติ์ พระบรมราชินีนาถ พระบรมราชชนนีพันปีหลวง', 'วันพุธที่ 12 สิงหาคม 2569', '', '0000-00-00', '2026-03-09 09:21:58'),
(35, '2026-10-13', '0000-00-00', 'วันนวมินทรมหาราชา', 'วันอังคารที่ 13 ตุลาคม 2569', '', '0000-00-00', '2026-03-09 09:22:12'),
(36, '2026-10-23', '0000-00-00', 'วันปิยมหาราช', 'วันศุกร์ที่ 23 ตุลาคม 2569', '', '0000-00-00', '2026-03-09 09:22:33'),
(37, '2026-12-05', '0000-00-00', 'วันคล้ายวันพระบรมราชสมภพ ของพระบาทสมเด็จพระบรมชนกกาธิเบศร มหาภูมิพลอดุลยเดช มหาราช บรมนาถบพิตร', 'วันเสาร์ที่ 5 ธันวาคม 2569', 'ชดเชยวันจันทร์ที่ 7 ธันวาคม 2569', '2026-12-07', '2026-03-09 09:22:55'),
(38, '2026-12-10', '0000-00-00', 'วันรัฐธรรมนูญ', 'วันพฤหัสบดีที่ 10 ธันวาคม 2569', '', '0000-00-00', '2026-03-09 09:23:10'),
(39, '2026-12-31', '0000-00-00', 'วันสิ้นปี', 'วันพฤหัสบดีที่ 31 ธันวาคม 2569', '', '0000-00-00', '2026-03-09 09:23:24');

-- --------------------------------------------------------

--
-- Table structure for table `iad_documents`
--

CREATE TABLE `iad_documents` (
  `id` int(11) NOT NULL,
  `doc_type` varchar(100) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `publish_date` datetime NOT NULL,
  `publisher_name` varchar(255) NOT NULL,
  `file_path` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `iad_documents`
--

INSERT INTO `iad_documents` (`id`, `doc_type`, `subject`, `publish_date`, `publisher_name`, `file_path`) VALUES
(10, 'ประกาศ/คำสั่ง', 'คู่มือการปฏิบัติงานการตรวจสอบภายในของรัฐวิสาหกิจ พ.ศ.2555', '2026-03-05 15:06:23', 'นาย ยงยุทธ สังข์ชู', 'uploads/iad/IAD_1772697983_69a9397f1669b.pdf'),
(11, 'ประกาศ/คำสั่ง', 'คู่มือการปฏิบัติงานของคณะกรรมการตรวจสอบในของรัฐวิสาหกิจ พ.ศ 2555', '2026-03-05 15:06:36', 'นาย ยงยุทธ สังข์ชู', 'uploads/iad/IAD_1772697996_69a9398cee641.pdf'),
(12, 'รายงาน', ' หลักเกณฑ์กระทรวงการคลัง ว่าด้วยมาตรฐานและหลักเกณฑ์ปฏิบัติการควบคุมภายในสำหรับหน่วยงานของรัฐ พ.ศ. 2561', '2026-03-09 10:27:56', 'ว่าที่ร.ต. ภัทรพงศ์ เกตุแก้ว', 'uploads/iad/IAD_1773026876_69ae3e3c1991e.pdf');

-- --------------------------------------------------------

--
-- Table structure for table `it_manual`
--

CREATE TABLE `it_manual` (
  `id` int(11) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `publisher_name` varchar(255) NOT NULL,
  `file_path` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `it_manual`
--

INSERT INTO `it_manual` (`id`, `subject`, `publisher_name`, `file_path`, `created_at`) VALUES
(3, ' มาตรฐานการแลกเปลี่ยนข้อมูลSensor', 'เจ้าหน้าที่ ไอที', 'uploads/it_manual/มาตรฐานการแลกเปลี่ยนข้อมูลSensor.pdf', '2026-02-27 14:53:26'),
(4, 'คู่มือการใช้งาน 7-Zip', 'เจ้าหน้าที่ ไอที', 'uploads/it_manual/15.คู่มือการใช้งาน 7-Zip.pdf', '2026-02-27 14:53:37');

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
(5, 1, 'บทที่ 5: การจัดการเหตุฉุกเฉิน', 'lesson_5.mp4', 600, 5, 1, '2026-03-09 13:17:47', '2026-03-09 13:17:47'),
(6, 3, 'บทที่1 ความรู้ทั่วไปเกี่ยวกับการบัญชี', 'lesson_1.mp4', 300, 1, 1, '2026-03-11 05:58:20', '2026-03-11 05:58:20'),
(7, 3, 'บทที่ 2 สมการบัญชีและรายการค้า', 'lesson_2.mp4', 300, 2, 1, '2026-03-11 05:58:51', '2026-03-11 05:59:09'),
(8, 3, 'บทที่ 3 การบันทึกรายการในสมุดรายวันทั่วไป', 'lesson_3.mp4', 300, 3, 1, '2026-03-11 05:59:44', '2026-03-11 05:59:44'),
(9, 3, 'บทที่4', 'lesson_2.mp4', 610, 4, 1, '2026-03-16 01:30:04', '2026-03-16 01:30:04'),
(10, 3, 'บทที่ 5', '791697806.867014.mp4', 13, 5, 1, '2026-03-17 03:02:49', '2026-03-17 03:02:49'),
(11, 4, 'test', 'lesson_1.mp4', 300, 1, 1, '2026-03-23 05:25:10', '2026-03-23 05:25:10');

-- --------------------------------------------------------

--
-- Table structure for table `lesson_notes`
--

CREATE TABLE `lesson_notes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `staff_id` int(11) NOT NULL COMMENT 'อ้างอิง intranet.staff.id',
  `lesson_id` int(10) UNSIGNED NOT NULL COMMENT 'FK → lessons.id',
  `note_date` date NOT NULL COMMENT '1 record ต่อวัน',
  `content` text DEFAULT NULL COMMENT 'เนื้อหา note',
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='บันทึก Note รายวันของผู้เรียน';

--
-- Dumping data for table `lesson_notes`
--

INSERT INTO `lesson_notes` (`id`, `staff_id`, `lesson_id`, `note_date`, `content`, `created_at`, `updated_at`) VALUES
(1, 368, 11, '2026-03-24', 'test', '2026-03-24 04:33:24', '2026-03-24 04:33:33');

-- --------------------------------------------------------

--
-- Table structure for table `lesson_progress`
--

CREATE TABLE `lesson_progress` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `session_id` varchar(64) NOT NULL,
  `staff_id` int(11) DEFAULT NULL COMMENT 'อ้างอิง intranet.staff.id — NULL ถ้าเป็น anonymous session เดิม',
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

INSERT INTO `lesson_progress` (`id`, `session_id`, `staff_id`, `lesson_id`, `last_position_seconds`, `max_watched_seconds`, `is_completed`, `completed_at`, `updated_at`) VALUES
(7, '2368280174228d8fd81aaeb488274afa3e6679a0f96937c6a19d7053aab7440e', 18, 2, 144, 144, 0, NULL, '2026-03-20 03:36:10'),
(8, '1a39cdcc50d5cecb7462cbee5d456a22f3c7a56ade6070d95d616d539042dc7e', 18, 1, 240, 300, 1, '2026-02-24 09:25:23', '2026-03-16 04:36:23'),
(9, '1a39cdcc50d5cecb7462cbee5d456a22f3c7a56ade6070d95d616d539042dc7e', 18, 3, 0, 3, 0, NULL, '2026-03-16 01:55:27'),
(10, '7c0a34a92366ab45fe7359ded1b3c769c1081ad8293c18641966408abe8b02e0', 18, 6, 0, 11, 0, NULL, '2026-03-23 10:32:48'),
(11, '1a39cdcc50d5cecb7462cbee5d456a22f3c7a56ade6070d95d616d539042dc7e', 18, 4, 2, 2, 0, NULL, '2026-03-16 01:55:56'),
(12, '1a39cdcc50d5cecb7462cbee5d456a22f3c7a56ade6070d95d616d539042dc7e', 18, 5, 0, 0, 0, NULL, '2026-03-16 01:56:11'),
(13, '2368280174228d8fd81aaeb488274afa3e6679a0f96937c6a19d7053aab7440e', 1, 1, 10, 10, 0, NULL, '2026-03-20 03:13:35'),
(14, '1a39cdcc50d5cecb7462cbee5d456a22f3c7a56ade6070d95d616d539042dc7e', 1, 2, 0, 0, 0, NULL, '2026-03-16 04:50:55'),
(15, '1a39cdcc50d5cecb7462cbee5d456a22f3c7a56ade6070d95d616d539042dc7e', 1, 6, 0, 0, 0, NULL, '2026-03-17 09:56:32'),
(16, '7c0a34a92366ab45fe7359ded1b3c769c1081ad8293c18641966408abe8b02e0', 1, 7, 35, 35, 0, NULL, '2026-03-23 10:43:15'),
(17, '7c0a34a92366ab45fe7359ded1b3c769c1081ad8293c18641966408abe8b02e0', 1, 11, 13, 13, 0, NULL, '2026-03-23 05:26:19'),
(18, '7c0a34a92366ab45fe7359ded1b3c769c1081ad8293c18641966408abe8b02e0', 18, 11, 0, 0, 0, NULL, '2026-03-23 10:29:30'),
(19, '7c0a34a92366ab45fe7359ded1b3c769c1081ad8293c18641966408abe8b02e0', 18, 10, 10, 10, 0, NULL, '2026-03-23 10:29:58'),
(20, '7c0a34a92366ab45fe7359ded1b3c769c1081ad8293c18641966408abe8b02e0', 368, 11, 0, 0, 0, NULL, '2026-03-25 04:34:39'),
(21, '7c0a34a92366ab45fe7359ded1b3c769c1081ad8293c18641966408abe8b02e0', 368, 6, 0, 0, 0, NULL, '2026-03-25 04:33:15'),
(22, '7c0a34a92366ab45fe7359ded1b3c769c1081ad8293c18641966408abe8b02e0', 368, 7, 0, 0, 0, NULL, '2026-03-25 04:33:15'),
(23, '7c0a34a92366ab45fe7359ded1b3c769c1081ad8293c18641966408abe8b02e0', 368, 8, 0, 0, 0, NULL, '2026-03-25 04:33:16'),
(24, '7c0a34a92366ab45fe7359ded1b3c769c1081ad8293c18641966408abe8b02e0', 368, 9, 1, 1, 0, NULL, '2026-03-25 04:33:18'),
(25, '7c0a34a92366ab45fe7359ded1b3c769c1081ad8293c18641966408abe8b02e0', 368, 1, 2, 2, 0, NULL, '2026-03-25 04:35:04'),
(26, '7c0a34a92366ab45fe7359ded1b3c769c1081ad8293c18641966408abe8b02e0', 368, 2, 0, 0, 0, NULL, '2026-03-25 04:35:05'),
(27, '7f77e12d370b5a90e1549cf13f74564b67b8a026c72979ccb9e599d5e4291d7d', 143, 1, 7, 7, 0, NULL, '2026-05-11 04:45:50'),
(28, '7f77e12d370b5a90e1549cf13f74564b67b8a026c72979ccb9e599d5e4291d7d', 143, 2, 0, 0, 0, NULL, '2026-05-11 04:45:51'),
(29, '7f77e12d370b5a90e1549cf13f74564b67b8a026c72979ccb9e599d5e4291d7d', 143, 3, 0, 0, 0, NULL, '2026-05-11 04:45:51'),
(30, '7f77e12d370b5a90e1549cf13f74564b67b8a026c72979ccb9e599d5e4291d7d', 143, 4, 0, 0, 0, NULL, '2026-05-11 04:46:00'),
(31, '7f77e12d370b5a90e1549cf13f74564b67b8a026c72979ccb9e599d5e4291d7d', 143, 5, 0, 0, 0, NULL, '2026-05-11 04:45:59');

-- --------------------------------------------------------

--
-- Table structure for table `logs`
--

CREATE TABLE `logs` (
  `id` int(11) NOT NULL,
  `log_version` varchar(50) DEFAULT NULL COMMENT 'เลขเวอร์ชัน เช่น 2026.3.9.3211',
  `log_content` text NOT NULL COMMENT 'รายละเอียดการอัปเดต',
  `log_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `logs`
--

INSERT INTO `logs` (`id`, `log_version`, `log_content`, `log_date`) VALUES
(1, '2026.3.11.1', 'detail test', '2026-03-11 09:28:53'),
(2, '2026.3.9.3211', '1. Payroll -> ประมวลเงินเดือน -> พิมพ์ ภ.ง.ด.3 / ผ่านแล้วพี่พลอย\r\n- เพิ่มรูปแบบรายงาน (\"ใบแสดงการจ่ายเงินโดยละเอียด แจกแจงพนักงาน เรียงตามหน่วยงาน\", \r\n\"ใบแสดงการจ่ายเงินโดยละเอียด สรุปรายแผนก\",\r\n\"ใบแสดงการจ่ายเงินโดยละเอียด สรุปรายแผนก แจกแจงหน่วยงาน\")\r\n\r\n2. Payroll -> รายงานสรุปการจ่ายเงินเดือนพนักงาน  / ผ่านแล้วพี่พลอย\r\n- เพิ่มรูปแบบรายงาน (\"แจกแจงพนักงาน เรียงตามหน่วยงาน\", \r\n\"สรุปรายแผนก\", \r\n\"สรุปรายแผนก แจกแจงหน่วยงาน\")\r\n\r\n3. Payroll -> เงินเดือน -> ระบบเงินยืม\r\n- แก้ไขให้ \"วันที่เอกสาร\" กับ \"วันที่เริ่มรอบเงินเดือนที่จะหัก\" Diff กันได้ไม่เกิน 31วัน / ก่อนแก้ \"วันที่เริ่มรอบเงินเดือนที่จะหัก\" ไม่สามารถน้อยกว่า \"วันที่เอกสารได้\'\r\n', '2026-03-11 09:29:42'),
(3, '2026.3.4.3231', '1. Payroll -> ประมวลเงินเดือน -> พิมพ์ ภ.ง.ด.3 \r\n- แก้ไขปัญหา Error หัวข้อ \"ใบแสดงการจ่ายเงินโดยละเอียด\"\r\n- แก้ไขรายงาน ให้รองรับ header แบบระบุข้อความได้เอง หัวข้อ \"ใบแสดงการจ่ายเงินโดยละเอียด\"', '2026-03-12 02:51:23'),
(4, '2026.3.4.3211', '1. Payroll -> ระบบเงินยืม \r\n- เพิ่มกล่องแสดง \"วันที่ปิดยอด\"\r\n- เพิ่มปุ่ม \"แก้ไขวันที่ปิดยอด\"\r\n- เพิ่มปุ่ม \"รายละเอียดการนำไปหักเงินเดือน\"\r\n- เพิ่มการตรวจสอบ จะกดปุ่มปิดยอดได้เมื่อ เอกสารเงินยืมชุดนี้ ไม่มีรายการรอคำนวณเงินเดือน ที่รอบประจำอยู่\r\n- เพิ่มการตรวจสอบปุ่ม (\"ยกเลิกเอกสาร\", \"บันทึก\") ถ้าถูกดึงไปรอบประจำ หรือคำนวณเงินเดือนไปแล้ว จะไม่สามารถกดได้\r\n- ป้องกันการกำหนด \"วันที่เริ่มหักรอบเงินเดือน\" น้อยกว่า \"วันที่เอกสาร\"\r\n- เพิ่มคอลัมน์ \"มูลค่า\" ในปุ่ม \"รายละเอียดการนำไปหักเงินเดือน\"\r\n\r\n2. Payroll -> ฐานข้อมูล -> รายได้/รายหัก -> ตั้งค่ารหัสบัญชีตาม Task\r\n- เพิ่มปุ่มส่งออกข้อมูล\r\n\r\n3. Payroll -> รอบประจำ\r\n- หน้าเพิ่มข้อมูลรายได้ แก้ไขปัญหา Error Field fcDayType not found กรณีพนักงานคนนั้นที่ไม่ได้นำเข้ารอบประจำ ในงวดนี้มาก่อน', '2026-03-12 03:19:13'),
(5, '2025.9.24.321', '1. Payroll > ระบบเบิกเงิน > รายวัน/สัปดาห์/สแปร์\r\n- ปุ่มสร้างไฟล์โอนเงิน แก้ไขปัญหาดึงข้อมูล ผิดถ้าใช้เมนูสแปร์นอกมาก่อนหน้า', '2026-03-12 03:19:59'),
(6, '2025.9.18.321', '1. Payroll > ระบบเบิกเงิน > สแปร์นอกบริษัท\r\n- ตอนเพิ่ม/แก้ไขข้อมูลสแปร์ ถ้ารับเป็นเงินสด ไม่ต้องระบุเลขที่บัญชี\r\n- แก้ไขปัญหา Error ปุ่ม \"แก้ไขวันที่/หน่วยงาน/กะทำงาน\"\r\n\r\n2. ฐานข้อมูล > สแปร์นอกบริษัท\r\n- ตอนเพิ่ม/แก้ไขข้อมูลสแปร์ ถ้ารับเป็นเงินสด ไม่ต้องระบุเลขที่บัญชี\r\n\r\n3. กะทำงาน\r\n- ป้องกันการใส่รหัสกะที่ไม่ใช่ตัวเลขจำนวนเต็ม', '2026-03-12 03:20:18'),
(7, '2026.3.9.3211', '1. Payroll -> ประมวลเงินเดือน -> พิมพ์ ภ.ง.ด.3 / ผ่านแล้วพี่พลอย\n- เพิ่มรูปแบบรายงาน (\"ใบแสดงการจ่ายเงินโดยละเอียด แจกแจงพนักงาน เรียงตามหน่วยงาน\",\n\"ใบแสดงการจ่ายเงินโดยละเอียด สรุปรายแผนก\",\n\"ใบแสดงการจ่ายเงินโดยละเอียด สรุปรายแผนก แจกแจงหน่วยงาน\")\n2. Payroll -> รายงานสรุปการจ่ายเงินเดือนพนักงาน  / ผ่านแล้วพี่พลอย\n- เพิ่มรูปแบบรายงาน (\"แจกแจงพนักงาน เรียงตามหน่วยงาน\",\n\"สรุปรายแผนก\",\n\"สรุปรายแผนก แจกแจงหน่วยงาน\")\n3. Payroll -> เงินเดือน -> ระบบเงินยืม\n- แก้ไขให้ \"วันที่เอกสาร\" กับ \"วันที่เริ่มรอบเงินเดือนที่จะหัก\" Diff กันได้ไม่เกิน 31วัน / ก่อนแก้ \"วันที่เริ่มรอบเงินเดือนที่จะหัก\" ไม่สามารถน้อยกว่า \"วันที่เอกสารได้\'\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-17 01:58:28'),
(8, '2026.3.4.3241', '1. Payroll -> ประมวลเงินเดือน -> พิมพ์ ภ.ง.ด.3\n- แก้ไขปัญหาจำนวนแผ่น ไม่เท่ากับ data ที่ได้มา *เนื่องจาก group by taxID และเจอ taxID ค่าว่าง เลยเปลี่ยนเป็น group corid\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-17 01:58:28'),
(9, '2026.3.4.3231', '1. Payroll -> ประมวลเงินเดือน -> พิมพ์ ภ.ง.ด.3\n- แก้ไขปัญหา Error หัวข้อ \"ใบแสดงการจ่ายเงินโดยละเอียด\"\n- แก้ไขรายงาน ให้รองรับ header แบบระบุข้อความได้เอง หัวข้อ \"ใบแสดงการจ่ายเงินโดยละเอียด\"\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-17 01:58:28'),
(10, '2026.3.4.3231', '1. Payroll -> ประมวลเงินเดือน -> พิมพ์ ภ.ง.ด.3\n- แก้ไขปัญหา Error หัวข้อ \"ใบแสดงการจ่ายเงินโดยละเอียด\"\n- แก้ไขรายงาน ให้รองรับ header แบบระบุข้อความได้เอง หัวข้อ \"ใบแสดงการจ่ายเงินโดยละเอียด\"\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-17 01:58:28'),
(11, '2026.3.4.3221', '1. Payroll -> ระบบเงินยืม\n- ระบบป้องกัน \"วันที่เริ่มหักจากรอบเงินเดือน\" น้อยกว่า \"วันที่เอกสาร\" จะไม่แสดง Popup ถ้าเป็นเอกสารเก่า นอกจากจะไปเปลี่ยนกล่องวันที่ ถึงจะเริ่มเช็คและแจ้งเตือน\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-17 01:58:28'),
(12, '2026.3.4.3211', '1. Payroll -> ระบบเงินยืม\n- เพิ่มกล่องแสดง \"วันที่ปิดยอด\"\n- เพิ่มปุ่ม \"แก้ไขวันที่ปิดยอด\"\n- เพิ่มปุ่ม \"รายละเอียดการนำไปหักเงินเดือน\"\n- เพิ่มการตรวจสอบ จะกดปุ่มปิดยอดได้เมื่อ เอกสารเงินยืมชุดนี้ ไม่มีรายการรอคำนวณเงินเดือน ที่รอบประจำอยู่\n- เพิ่มการตรวจสอบปุ่ม (\"ยกเลิกเอกสาร\", \"บันทึก\") ถ้าถูกดึงไปรอบประจำ หรือคำนวณเงินเดือนไปแล้ว จะไม่สามารถกดได้\n- ป้องกันการกำหนด \"วันที่เริ่มหักรอบเงินเดือน\" น้อยกว่า \"วันที่เอกสาร\"\n- เพิ่มคอลัมน์ \"มูลค่า\" ในปุ่ม \"รายละเอียดการนำไปหักเงินเดือน\"\n2. Payroll -> ฐานข้อมูล -> รายได้/รายหัก -> ตั้งค่ารหัสบัญชีตาม Task\n- เพิ่มปุ่มส่งออกข้อมูล\n3. Payroll -> รอบประจำ\n- หน้าเพิ่มข้อมูลรายได้ แก้ไขปัญหา Error Field fcDayType not found กรณีพนักงานคนนั้นที่ไม่ได้นำเข้ารอบประจำ ในงวดนี้มาก่อน\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-17 01:58:28'),
(13, '2026.3.4.3211', '1. Payroll -> ระบบเงินยืม\n- เพิ่มกล่องแสดง \"วันที่ปิดยอด\"\n- เพิ่มปุ่ม \"แก้ไขวันที่ปิดยอด\"\n- เพิ่มปุ่ม \"รายละเอียดการนำไปหักเงินเดือน\"\n- เพิ่มการตรวจสอบ จะกดปุ่มปิดยอดได้เมื่อ เอกสารเงินยืมชุดนี้ ไม่มีรายการรอคำนวณเงินเดือน ที่รอบประจำอยู่\n- เพิ่มการตรวจสอบปุ่ม (\"ยกเลิกเอกสาร\", \"บันทึก\") ถ้าถูกดึงไปรอบประจำ หรือคำนวณเงินเดือนไปแล้ว จะไม่สามารถกดได้\n- ป้องกันการกำหนด \"วันที่เริ่มหักรอบเงินเดือน\" น้อยกว่า \"วันที่เอกสาร\"\n- เพิ่มคอลัมน์ \"มูลค่า\" ในปุ่ม \"รายละเอียดการนำไปหักเงินเดือน\"\n2. Payroll -> ฐานข้อมูล -> รายได้/รายหัก -> ตั้งค่ารหัสบัญชีตาม Task\n- เพิ่มปุ่มส่งออกข้อมูล\n3. Payroll -> รอบประจำ\n- หน้าเพิ่มข้อมูลรายได้ แก้ไขปัญหา Error Field fcDayType not found กรณีพนักงานคนนั้นที่ไม่ได้นำเข้ารอบประจำ ในงวดนี้มาก่อน\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-17 01:58:28'),
(14, '2026.2.26.3221', '1. ใบสมัคร / พนักงาน / Quickview  *รองรับการกำหนดแบบฟอร์ม ตามสาขา\n- เพิ่มการพิมพ์ \"ใบสมัครงาน\"\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-17 01:58:28'),
(15, '2026.2.24.3211', '1. ฝั่ง Payroll เพิ่มเมนู นำเข้ารายได้/รายหัก\n2. Payroll -> ฐานข้อมูล -> รายได้/รายหัก\n- แก้ไขหัวคอลัมน์ในตาราง จาก  \"รหัสกลุ่มรายได้/รายหัก\" เป็น \"รหัสที่ใช้เรียงในรายงาน\" และจาก \"ชื่อกลุ่มรายได้/รายหัก\" เป็น \"ชื่อคอลัมน์ที่แสดงในรายงาน\"\n- หน้าแก้ไขข้อมูลแก้ไขข้อความ จาก \"กลุ่มรายได้/รายหัก\" เป็น \"ชื่อคอลัมน์ที่แสดงในรายงาน\"\n- แก้ไขข้อความในรายงานจาก  \"รหัสกลุ่มรายได้/รายหัก\" เป็น \"รหัสที่ใช้เรียงในรายงาน\" และจาก \"ชื่อกลุ่มรายได้/รายหัก\" เป็น \"ชื่อคอลัมน์ที่แสดงในรายงาน\"\n- ปุ่มส่งออก Excel แก้ไขข้อความจาก  \"รหัสกลุ่มรายได้/รายหัก\" เป็น \"รหัสที่ใช้เรียงในรายงาน\" และจาก \"ชื่อกลุ่มรายได้/รายหัก\" เป็น \"ชื่อคอลัมน์ที่แสดงในรายงาน\"\n- แก้ไขข้อความปุ่มจาก \"ตั้งค่ากลุ่มรายได้/รายหัก\" เป็น ตั้งค่ารายงานเงินเดือน\n- ปุ่มตั้งค่ารายงานเงินเดือน แก้ไขหัวคอลัมน์ในตาราง จาก  \"รหัสกลุ่มรายได้/รายหัก\" เป็น \"รหัสที่ใช้เรียงในรายงาน\" และจาก \"ชื่อกลุ่มรายได้/รายหัก\" เป็น \"ชื่อคอลัมน์ที่แสดงในรายงาน\"\n- ปุ่มตั้งค่ารายงานเงินเดือน หน้าแก้ไขข้อมูลแก้ไขข้อความ จาก \"กลุ่มรายได้/รายหัก\" เป็น \"ชื่อคอลัมน์ที่แสดงในรายงาน\"\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-17 01:58:28'),
(16, '2026.2.24.3211', '1. ฝั่ง Payroll เพิ่มเมนู นำเข้ารายได้/รายหัก\n2. Payroll -> ฐานข้อมูล -> รายได้/รายหัก\n- แก้ไขหัวคอลัมน์ในตาราง จาก  \"รหัสกลุ่มรายได้/รายหัก\" เป็น \"รหัสที่ใช้เรียงในรายงาน\" และจาก \"ชื่อกลุ่มรายได้/รายหัก\" เป็น \"ชื่อคอลัมน์ที่แสดงในรายงาน\"\n- หน้าแก้ไขข้อมูลแก้ไขข้อความ จาก \"กลุ่มรายได้/รายหัก\" เป็น \"ชื่อคอลัมน์ที่แสดงในรายงาน\"\n- แก้ไขข้อความในรายงานจาก  \"รหัสกลุ่มรายได้/รายหัก\" เป็น \"รหัสที่ใช้เรียงในรายงาน\" และจาก \"ชื่อกลุ่มรายได้/รายหัก\" เป็น \"ชื่อคอลัมน์ที่แสดงในรายงาน\"\n- ปุ่มส่งออก Excel แก้ไขข้อความจาก  \"รหัสกลุ่มรายได้/รายหัก\" เป็น \"รหัสที่ใช้เรียงในรายงาน\" และจาก \"ชื่อกลุ่มรายได้/รายหัก\" เป็น \"ชื่อคอลัมน์ที่แสดงในรายงาน\"\n- แก้ไขข้อความปุ่มจาก \"ตั้งค่ากลุ่มรายได้/รายหัก\" เป็น ตั้งค่ารายงานเงินเดือน\n- ปุ่มตั้งค่ารายงานเงินเดือน แก้ไขหัวคอลัมน์ในตาราง จาก  \"รหัสกลุ่มรายได้/รายหัก\" เป็น \"รหัสที่ใช้เรียงในรายงาน\" และจาก \"ชื่อกลุ่มรายได้/รายหัก\" เป็น \"ชื่อคอลัมน์ที่แสดงในรายงาน\"\n- ปุ่มตั้งค่ารายงานเงินเดือน หน้าแก้ไขข้อมูลแก้ไขข้อความ จาก \"กลุ่มรายได้/รายหัก\" เป็น \"ชื่อคอลัมน์ที่แสดงในรายงาน\"\n*พร้อมให้ใช้งานที่ Server 39 แล้วครับ*', '2026-03-17 01:58:29'),
(17, '2026.2.23.3211', '1. Payroll -> ฐานข้อมูล -> รายได้/รายหัก / *ผ่านแล้วพี่จ๊ะ*\n- เพิ่มปุ่ม \"ตั้งค่ากลุ่มรายได้/รายหัก\"\n- เพิ่มคอลัมน์ (\"รหัสกลุ่มรายได้/รายหัก\", \"ชื่อกลุ่มรายได้/รายหัก\")\n- Master รายได้/รายหัก เพิ่มการกำหนด \"กลุ่มรายได้/รายหัก\"\n- รายงาน เพิ่มคอลัมน์  (\"รหัสกลุ่มรายได้/รายหัก\", \"ชื่อกลุ่มรายได้/รายหัก\")\n- ส่งออก  เพิ่มคอลัมน์  (\"รหัสกลุ่มรายได้/รายหัก\", \"ชื่อกลุ่มรายได้/รายหัก\")\n- แก้ไขปัญหา กดบันทึก เงื่อนไข ภงด.3 ไม่เหมือนกับ ภาษี แล้วขึ้นให้ confirm บันทึก ทั้งๆที่บริษัทไม่ได้ใช้ ภงด.3\n2. Payroll -> รอบประจำ -> ตรวจสอบเงินเดือน / *ผ่านแล้วพี่จ๊ะ*\n- เพิ่มคอลัมน์ \"ชื่อที่แสดงในรายงาน\" ของหัวข้อ \"สรุปตามพนักงาน ทุกคนในงวดนี้\"\n3. Payroll -> รายงานข้อ 11 สรุปการจ่ายเงินเดือนพนักงาน / *ผ่านแล้วพี่จ๊ะ*\n- แก้ไขรายงาน ให้รองรับ header แบบระบุข้อความได้เอง\n4. Payroll -> ประมวลเงินเดือน -> รายงานตรวจสอบ / *ผ่านแล้วพี่จ๊ะ*\n- เพิ่มรูปแบบรายงาน (\"สรุปรายแผนก\", \"สรุปรายแผนก แจกแจงหน่วยงาน\") และของเดิมคือ \"แจกแจงพนักงาน เรียงตามหน่วยงาน\"\n- แก้ไขรายงาน ให้รองรับ header แบบระบุข้อความได้เอง\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-17 01:58:29'),
(18, '2026.2.21.3211', '', '2026-03-17 01:58:29'),
(19, '2026.2.21.641', '1. รายงานข้อ 31 หน่วยงาน / *ผ่านแล้ว พี่พลอย*\n- เพิ่มหัวข้อ \"สิทธิการลา\"\n2. ระบบบัญชี แก้ไขปัญหาเพิ่ม book ใหม่แล้วไม่สามารถ save ข้อมูลได้ ขึ้น book ถูกล็อค / *ผ่านแล้ว พี่พลอย*\n- เมนู PR ใบขอสั่งซื้อ\n- เมนู PO ใบสั่งซื้อ\n- เมนู PA ใบรับเข้า\n- เมนู TR ใบโอนย้าย\n- เมนู IP ใบเบิก\n- เมนู RR ใบรับคืน\n- เมนู SA ขายสด\n- เมนู SI ขายเชื่อ\n3. Payroll -> ระบบเบิกเงิน -> สแปร์นอกบริษัท -> ปุ่ม ดูรายชื่อสแปร์นอก / *ผ่านแล้ว พี่เต*\n- เพิ่มปุ่ม \"นำเข้าปรับปรุงข้อมูล\" เพื่อแก้ไขข้อมูล (\"บัญชีจ่ายเงินเดือน\", \"บัญชีรับเงินเดือน\", \"เลขที่บัญชีรับเงินเดือน\") ของสแปร์นอก\n4. อนุมัติ OT -> พิมพ์ / *ผ่านแล้ว เสธกอล์ฟ*\n- แก้ไขปัญหาชื่อพนักงานแสดงไม่ครบ\n5. ระบบบัญชี -> รายงานสรุปการเบิกหน่วยงาน\n- แก้ไขมูลค่าให้แสดงเป็น มูลค่าเฉลี่ยจากการซื้อมา *ก่อนหน้าใช้มูลค่าคงที่จากตัวสินค้า\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-17 01:58:29'),
(20, '2026.2.19.3211', '1. Payroll => รายงานกองทุนสำรองเลี้ยงชีพ\n- ส่งออกรายละเอียด รองรับการส่งออกรูปแบบใหม่ TISCO\n- เพิ่มปุ่ม \"ส่งออก TextFile\"\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-17 01:58:29'),
(21, '2026.2.16.3211', '1. Payroll -> ระบบเบิกเงิน -> สแปร์นอกบริษัท\n- แก้ไขปัญหา กดเพิ่มฐานข้อมูลสแปร์ เสร็จแล้วเอารายชื่อใหม่ไปใส่ในบรรทัดแรกเสมอ\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*\n*ไม่อัพเวอร์ชั่น ปรับ SQL : 2026.2.14.1*\n1. OT BackOffice APP\n- แก้ไขปัญหา อนุมัติ OT หักเวลาพักหลายลำดับแล้วเวลาหักเกิน 1ชม.\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*\n*ไม่อัพเวอร์ชั่น : 2026.2.13.1*\n1. Dashboard Workforce => ค้างตรวจ Workforce\n- เพิ่มสรุป \"ลงเวลาค้างตรวจ\"\n- เพิ่มการดูข้อมูลแต่ละหน่วยงานมีการลงเวลา แต่ยังไม่ตรวจ WF กี่รายการ\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-17 01:58:29'),
(22, '2026.2.13.3211', '', '2026-03-17 01:58:29'),
(23, '2026.2.13.641', '1. แก้ไขเวลา/กะ / *ผ่านแล้วตั้ม*\n- ปุ่มตกลง แก้ไขการส่งชื่อผู้อนุมัติเป็นคนที่ทำรายการ *จากของเดิมเป็นผู้ที่มีสิทธิ์\n2. รออนุมัติ => ลืมลงเวลา / *ผ่านแล้วตั้ม*\n- แก้ไขปัญหา คอลัมน์ \"ผู้อนุมัติ\" ไม่แสดงข้อมูล\n- เพิ่มปุ่ม \"ส่งออก\"\n- แก้ไขปุ่มอนุมัติเป็นสีเขียว\n- แก้ไขปุ่มไม่อนุมัติเป็นสีแดง\n3. รายงานข้อ 39 ตรวจสอบพนักงานที่เข้า - ออกระหว่างงวด\n- เพิ่มการ ดูข้อมูล \"แบบละเอียด\"\n- แบบละเอียดเพิ่มประเภท \"ปฎิบัติงานอยู่\"\n4. รออนุมัติ => สลับ/เพิ่มวันหยุด\n- เพิ่มปุ่ม \"ส่งออก\"\n- แก้ไขปุ่มอนุมัติเป็นสีเขียว\n- แก้ไขปุ่มไม่อนุมัติเป็นสีแดง\n5. ตารางค่าแรง => ลางานแทน / *ผ่านแล้วพี่จ๊ะ*\n- แก้ไขปัญหาถ้ากำหนด \"ไม่แสดงประเภทการลาบนมือถือ\" แล้วไม่โหลดมาให้เลือก\n6. ตารางลงเวลา => ลางานแทน / *ผ่านแล้วพี่จ๊ะ*\n- แก้ไขปัญหาถ้ากำหนด \"ไม่แสดงประเภทการลาบนมือถือ\" แล้วไม่โหลดมาให้เลือก\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-17 01:58:29'),
(24, '2026.2.12.3221', '1. หน่วยงาน\n- เพิ่มการกำหนด \"อนุมัติให้ตรวจ WF เกินได้หลังปรับปรุงเวลา\"\n2. แก้ไขหน่วยงานเป็น Lot\n- เพิ่มการกำหนด \"อนุมัติให้ตรวจ WF เกินได้หลังปรับปรุงเวลา\"\n3. สร้างหน่วยงานใหม่ คัดลอกจากต้นแบบ\n- เพิ่มการ Copy \"อนุมัติให้ตรวจ WF เกินได้หลังปรับปรุงเวลา\"\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-17 01:58:29'),
(25, '2026.2.12.3211', '1. OT BackOffice APP / *ผ่านแล้ว พี่จ๊ะ*\n- เพิ่มการระบุว่ารายการนี้ \"หักเวลาพัก 1ชม. หรือไม่\"\n2. บันทึก OT BackOffice / *ผ่านแล้ว พี่จ๊ะ*\n- รายการที่อนุมัติแล้ว เพิ่มการแก้ไขข้อมูล หรือเปลี่ยนเป็นไม่อนุมัติได้\n- รายการที่อนุมัติแล้วเปลี่ยนเป็นไม่อนุมัติ จะไปยกเลิก OT JOB\n- เพิ่มการระบุว่ารายการนี้ หักเวลาพัก 1ชม. หรือไม่\n- เพิ่มคอลัมน์ \"หักเวลาพัก\"\n- แก้ไขรายงาน ให้แสดงชั่วโมง OT หักเวลาพัก หัวข้อ (\"เรียงตามวัน แยกหน้า\", \"เรียงตามพนักงาน แยกหน้า\")\n- แก้ไขรายงาน Footer ให้แสดงชั่วโมง OT ฐาน 60\n- ส่งออกรูปแบบ PDF แก้ไขให้แสดงชั่วโมง OT หักเวลาพัก หัวข้อ (\"เรียงตามวัน แยกหน้า\", \"เรียงตามพนักงาน แยกหน้า\")\n- ส่งออกรูปแบบ PDF Footer แก้ไขให้แสดงชั่วโมง OT ฐาน 60\n- ส่งออก เพิ่มคอลัมน์ \"หักเวลาพัก\"\n3. บันทึก OT JOB / *ผ่านแล้ว พี่จ๊ะ*\n- ยกเลิก ถ้ารายการนี้มาจาก OT BackOffice จะกลับไปยกเลิก OT Back Office ให้ด้วย\n4. นำเข้าสิทธิการลาหน่วยงาน / *ผ่านแล้ว พี่ปอ*\n- เพิ่มการนำเข้า (\"เพศ\", \"อายุงาน\")\n- เพิ่มตัวอย่างการ ระบุข้อมูลในไฟล์ template 1 บรรทัด\n- เพิ่ม sheet ฐานข้อมูลประเภทการลา ของปีที่เลือก\n5. สแปร์นอกบริษัท -> ข้อมูลพนักงาน ในตาราง / *ผ่านแล้ว พี่กอล์ฟ*\n- เพิ่มการ upload แก้ไขรูปภาพ (\"บัตรปชช. หน้างาน\", \"ใบลงเวลา\")\n6. หน่วยงาน -> ประเภทการลา / *ผ่านแล้ว พี่ปอ*\n- เพิ่มการระบุ เพศ และ อายุงาน ที่สามารถลาประเภทนี้ได้\n- ตอนเพิ่มประเภทการลา โหลดข้อมูลมาเฉพาะประเภทการลาของปีที่เลือก\n7. ตารางค่าแรง -> ลางานแทน / *ผ่านแล้ว พี่จ๊ะ*\n- โหลดประเภทการลา รองรับเงื่อนไข ระบุเพศ และอายุงาน\n- เพิ่มการแสดง สิทธิการลาทั้งหมด และสิทธิคงเหลือ\n8. ตารางลงเวลา -> ลางานแทน / *ผ่านแล้ว พี่จ๊ะ*\n- โหลดประเภทการลา รองรับเงื่อนไข ระบุเพศ และอายุงาน\n- เพิ่มการแสดง สิทธิการลาทั้งหมด และสิทธิคงเหลือ\n9. ระบบบัญชี -> รายงาน -> การเคลื่อนไหวสินค้า -> หัวข้อ แสดงต้นทุน FIFO\n- แก้ไขปัญหา ไม่แสดงข้อมูลเฉพาะคลัง/ที่ตั้ง ที่เลือก\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-17 01:58:29'),
(26, '2026.2.6.641', '1. รายงานข้อ 1\n- ปุ่มส่งออก แก้ไขปัญหาข้อมูลแสดงไม่ถูกต้อง หัวข้อ \"ดูข้อมูลพนักงานรายเดือน ที่ไม่ได้ลงเวลา\"\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-17 01:58:29'),
(27, '2026.2.5.3211', '1. เพิ่มเมนู ปรับปรุงข้อมูลพนักงาน -> \"ปรับปรุง รพ. ประกันสังคม\"\n2. เพิ่มเมนู ปรับปรุงข้อมูลพนักงาน -> \"ปรับปรุง วันที่แจ้งเข้า ประกันสังคม\"\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-17 01:58:29'),
(28, '2026.4.2.3231', '1. ฐานข้อมูล -> สาขา\n- เพิ่มการกำหนด \"เปิดการแก้ไขมูลค่ารายได้ ที่นำเข้ารอบประจำ\"\n2. Payroll -> รอบประจำ\n- เพิ่มการเช็คสิทธิ์ ที่สาขา สำหรับคีย์ลัด Ctrl + F10 เพื่อแก้ไขมูลค่าสำหรับรายการที่ import แล้วแก้ไม่ได้\n3. Payroll -> ฐานข้อมูล -> รายได้/รายหัก\n- ปุ่มส่งออก แก้ไขให้แสดง คอลัมน์ ตามที่มีตาราง และเพิ่มคอลัมน์ (\"วันที่สร้าง\", \"ผู้สร้าง\", \"วันที่แก้ไขล่าสุด\", \"ผู้แก้ไขล่าสุด\") นอกเหนือจากตาราง\n- เพิ่มการ confirm ตอนกดบันทึก ถ้า ภาษี และ ภ.ง.ด3 ตั้งค่าไม่เหมือนกัน และเก็บ Log การยืนยัน\n4. หน่วยงาน -> ประเภทการลา\n- Default ปีปัจจุบัน\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-17 01:58:29'),
(29, '2026.4.2.3221', '1. หน้าหลัก ปรับปรุงประสิทธิภาพลดการที่ client call to server / *คาดว่า server จะได้รับภาระน้อยลง*\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-17 01:58:29'),
(30, '2026.4.2.3211', '1. โหลดรอบเงินเดือนย้อนหลัง 7 เดือน\n- ตารางค่าแรง\n- ตารางค่าแรง -> ไฟล์ตรวจสอบ\n- ต้นทุนหน่วยงาน\n- ตารางลงเวลา\n- ตารางลงเวลา -> ไฟล์ตรวจสอบ\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-17 01:58:29'),
(31, '2026.2.2.3211', '1. ทำให้โปรแกรม 39 เทียบเท่ากับ 69\n2. รายงานฝั่งลงเวลา\n- แก้ไขหลักการทำงาน เพื่อป้องกันการค้าง / *user ไม่เห็นผลต่าง*\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-17 01:58:29'),
(32, '2026.2.2.3211', '1. อนุมัติ OT BackOffice -> พิมพ์\n- เพิ่มปุ่มส่งออก Excel รูปแบบที่นำไป Filter, Sort ได้ หัวข้อ (\"เรียงตามวัน แยกหน้า\", \"เรียงตามพนักงาน แยกหน้า\")\n2. เพิ่มหน่วยงาน โดยคัดลอกจากหน่วยงานต้นแบบ\n- ยกเลิกการคัดลอก (\"cost\", \"job\", \"task\")\n*พร้อมให้ใช้งานที่ Server 69 แล้วครับ*', '2026-03-17 01:58:29'),
(33, '2026.1.29.3221', '1. Payroll -> ประมวลเงินเดือน\n- ปุ่ม พิมพ์ ภ.ง.ด.3 เพิ่มหัวข้อ \"ใบแสดงการจ่ายเงินโดยละเอียด\"\n2. Payroll -> รอบประจำ -> ตรวจสอบเงินเดือน\n- เพิ่มการเก็บไฟล์ Export ไว้ที่ Server\n*พร้อมให้ใช้งานที่ Server 69 แล้วครับ*', '2026-03-17 01:58:29'),
(34, '2026.1.26.3231', '1. อนุมัติลางาน Admin\n- เพิ่มปุ่ม \"ส่งออกข้อมูล\" ตามข้อมูลใน Grid\n*พร้อมให้ใช้งานที่ Server 69 แล้วครับ*', '2026-03-17 01:58:29'),
(35, '2026.1.26.3221', '1. อนุมัติลางาน\n- เพิ่มปุ่ม \"ส่งออกข้อมูล\" ตามข้อมูลใน Grid\n*พร้อมให้ใช้งานที่ Server 69 แล้วครับ*', '2026-03-17 01:58:29'),
(36, '2026.1.26.3211', '1. Payroll -> รอบประจำ\n- เพิ่มปุ่ม \"คำนวณ ปกส. / ภ.ง.ด.3\"\n- เพิ่มคีย์ลัด แก้ไขมูลค่าสำหรับรายการที่ import แล้วแก้ไม่ได้ *โดยกด Ctrl + F10 ก็จะแก้ไขได้*\n- ส่งออก WorkForce เพิ่มหัวข้อ \"11.1 หักเงินพนักงานลางานไม่จ่ายเงิน , ขาดงาน (รายเดือน) เฉพาะคนที่บังคับลงเวลา\"\n2. ตารางค่าแรง -> ไฟล์ตรวจสอบ\n- เพิ่มหัวข้อ \"11.1 หักเงินพนักงานลางานไม่จ่ายเงิน , ขาดงาน (รายเดือน) เฉพาะคนที่บังคับลงเวลา\"\n3. หน่วยงาน -> นโยบายการจ่าย\n- เพิ่มเบี้ยขยัน Default กลับก่อน จ่ายเงิน\n*พร้อมให้ใช้งานที่ Server 69 แล้วครับ*', '2026-03-17 01:58:29'),
(37, '2026.1.21.3211', '1. Payroll -> ประมวลเงินเดือน -> รายงานตรวจสอบ -> ปุ่มส่งออก\n- แก้ไขปัญหา Error\n2. Workforce -> จัดการ Admin\n- เพิ่ม Combobox เงื่อนไขการตรวจ (\"1.มีการลงเวลาเข้า หรือออก\", \"2.ต้องลงเวลาเข้า - ออกสมบูรณ์\")\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*\n*ไม่อัพเวอร์ชั่น ปรับ SQL : 2026.1.21.1*\n1. PA ใบรับเข้า\n- แก้ไขปัญหาพิมพ์แล้ว Error\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-17 01:58:29'),
(38, '2026.1.19.3211', '1. อนุมัติลางาน\n- แก้ไขปัญหา ดูรูปแนบไม่ได้ ถ้าติ๊ก \"แสดงเฉพาะใบลาที่มีสิทธิ์\"\n- ป้องกันการ Copy Path รูปไปเปิดใน browser\n*พร้อมให้ใช้งานที่ Server 39 แล้วครับ*', '2026-03-17 01:58:29'),
(39, '2026.1.16.3221', '1. เมนู รายงานฝั่ง Time แก้ไขการทำงานให้แยกกันใช้ประสิทธิภาพของ Hardware ไม่ใช้ร่วมกัน\n2. หน้าหลัก เพิ่มการแสดง \"รหัสบริษัท\"\n*พร้อมให้ใช้งานที่ Server 39 แล้วครับ*', '2026-03-17 01:58:29'),
(40, '2026.1.15.3231', '1. หน่วยงาน\n- รัศมีลงเวลา รองรับการกำหนดน้อยสุด 50 เมตร *ก่อนแก้กำหนดได้น้อยสุด 200เมตร\n- ถ้ากำหนดรัศมีลงเวลา น้อยกว่า 200 จะขึ้น popup ให้ confirm ว่าต้องการบันทึกจริงๆ\n2. หน่วยงาน -> แผนที่หน่วยงาน และพนักงานเข้างาน\n- แก้ไขปัญหา Error\n- แก้ไขกล่องเลือก วันที่เริ่มต้น - สิ้นสุด สลับกัน\n3. ตารางค่าแรง แก้ไขให้ลงเวลาก่อนวันที่เริ่มงานไม่ได้ / *ผ่านแล้ว จ่าเต*\n- ปุ่มลงเวลาแทน และตรวจ WF Auto\n- Tab ลงเวลาและตรวจ WorkForce Auto\n4. อนุมัติลางาน / *ผ่านแล้ว พี่กอล์ฟ*\n- แก้ไขปัญหากดดูรูปภาพ และไปกดติ๊ก select row ข้างหน้าเพื่อจะอนุมัติ แต่กลับแสดงรูปภาพที่แนบมา\n5. อนุมัติลางาน Admin / *ผ่านแล้ว พี่กอล์ฟ*\n- แก้ไขปัญหากดดูรูปภาพ และไปกดติ๊ก select row ข้างหน้าเพื่อจะอนุมัติ แต่กลับแสดงรูปภาพที่แนบมา\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-17 01:58:29'),
(41, '2026.1.12.3211', '1. อนุมัติ OT -> ปุ่มพิมพ์\n- เพิ่มการ Export Excel รูปแบบเหมือน PDF หัวข้อ (\"เรียงตามวัน แยกหน้า\", \"เรียงตามพนักงาน แยกหน้า\")\n2. บันทึก OT BackOffice -> ปุ่มพิมพ์\n- เพิ่มรูปแบบ Report (\"เรียงตามวัน แยกหน้า\", \"เรียงตามพนักงาน\") และของเดิมคือ \"เรียงตามหน่วยงาน / Cost/Job/Task\"\n- เพิ่มการ Export Excel รูปแบบเหมือน PDF หัวข้อ (\"เรียงตามวัน แยกหน้า\", \"เรียงตามพนักงาน แยกหน้า\")\n- หัวข้อ \"เรียงตามหน่วยงาน / Cost/Job/Task\" เพิ่ม Footer สรุปชั่วโมงโอที และมูลค่า\n*พร้อมให้ใช้งานที่ Server 69 แล้วครับ*', '2026-03-17 01:58:29'),
(42, '2026.1.6.3211', '1. ทำให้โปรแกรม Server 39 เทียบเท่ากับ 69 แล้วครับ', '2026-03-17 01:58:29'),
(43, '2026.1.6.3211', '1. อนุมัติ OT -> ปุ่มพิมพ์\n- เพิ่มรูปแบบ Report (\"เรียงตามวัน แยกหน้า\", \"เรียงตามพนักงาน\") และของเดิมคือ \"เรียงตามวัน ไม่แยกหน้า\"\n2. Payroll -> Budget vs Salary\n- ในตาราง เพิ่มคอลัมน์ \"มูลค่าที่ จ่ายสแปร์นอก\"\n- ปุ่มส่งออก เพิ่มคอลัมน์ \"มูลค่าที่ จ่ายสแปร์นอก\"\n3. Payroll -> รอบประจำ\n- แก้ไขปัญหา กดปุ่มแก้ไขแล้วไม่แสดงข้อมูล แต่ดับเบิ้ลคลิ๊กแล้วมีข้อมูล\n*พร้อมให้ใช้งานที่ Server 69 แล้วครับ*', '2026-03-17 01:58:29'),
(44, '2026.1.5.1', '1. ตั้งค่า Password Slip บน APP\n- รองรับการตั้งค่า *ตามสาขา*\n*พร้อมให้ใช้งานที่ Server 69 และ 39 แล้วครับ*\nhttp://entwebapp.dailyworkapp.com:8077 *-- 39*\nhttp://webapp.dailyworkapp.com:8077 *-- 69*', '2026-03-17 01:58:29'),
(45, '2026.1.5.3211', '1. Dashboard -> ประสิทธิภาพการใช้กำลังพล\n- ส่งออกหัวข้อ \"พนักงานที่ลงชื่อเข้าปฏิบัติงาน ไม่ยืนยันเข้าจุด\" Sheet Pivot เพิ่มข้อความแสดงบอก วันที่ของข้อมูลที่ Export\n2. อนุมัติลางาน\n- เพิ่มการ แนบรูปภาพการลา หรือแนบเพื่อแก้ไขรูปการลา พร้อมเก็บ Log การแก้ไข\n3. อนุมัติลางาน Admin\n- เพิ่มการ แนบรูปภาพการลา หรือแนบเพื่อแก้ไขรูปการลา พร้อมเก็บ Log การแก้ไข\n4. หน่วยงาน -> ปุ่มส่งออก\n- เพิ่มคอลัมน์ (\"ลงเวลาครั้งแรก\", \"ลงเวลาล่าสุด\", \"ลงเวลารวม(ครั้ง)\", \"สแกน QRCode เข้าจุดครั้งแรก\", \"สแกน QRCode เข้าจุดล่าสุด\", \"สแกน QRCode รวม(ครั้ง)\" )\n*พร้อมให้ใช้งานที่ Server 69 แล้วครับ*', '2026-03-17 01:58:29'),
(46, '2025.12.25.3221', '1. Dashboard ประสิทธิภาพการใช้กำลังพล\n- หัวข้อ \"พนักงานที่ลงชื่อเข้าปฏิบัติงาน\" ปุ่มส่งออก เพิ่ม Sheet Pivot รายชื่อพนักงานที่ไม่สแกนเข้าจุด และอยู่ภายใต้หัวหน้าชื่ออะไร พร้อมเบอร์โทร เพื่อโทรติดตามการสแกนเข้าจุด\n- หัวข้อ \"พนักงานในระบบ ไม่ลงเวลาทำงานต่อเนื่อง เกินกว่า 3วันทำงาน\" เพิ่มคอลัมน์ (\"วันที่ข้อมูล\", \"จำนวนวันที่ไม่ลงเวลา\")\n- หัวข้อ \"สแปร์โซนที่มีในระบบ ไม่ลงเวลาทำงานต่อเนื่อง เกินกว่า 3วันทำงาน\" เพิ่มคอลัมน์ (\"วันที่ข้อมูล\", \"จำนวนวันที่ไม่ลงเวลา\")\n2. รายงานข้อ 8\n- เพิ่มการ Filter ข้อมูลตามหน่วยงานเริ่มต้น - สิ้นสุด\n- เพิ่มหัวข้อ \"ผู้อนุมัติ ลางาน/ปรับปรุงเวลา/สลับวันหยุด\"\n- เพิ่มหัวข้อ \"ผู้อนุมัติโอที\"\n- เพิ่มหัวข้อ \"วันหยุดประจำสัปดาห์/กลุ่มวันหยุดนักขัตฯ\"\n*พร้อมให้ใช้งานที่ Server 69 แล้วครับ*\n*ไม่อัพเวอร์ชั่น : 2025.12.25.1*\n1. ใบยืนยันค่าแรง\n- รองรับการแสดง/ไม่แสดง คอลัมน์ จำนวน\n*พร้อมให้ใช้งานที่ Server 69 แล้วครับ*', '2026-03-17 01:58:29'),
(47, '2025.12.22.3211', '1. รายงานข้อ 7\n- หัวข้อ \"ดูอายุงาน\" ปุ่มส่งออก แก้ไขชื่อพนักงานแสดงผิด\n*พร้อมให้ใช้งานที่ Server 69 แล้วครับ*', '2026-03-17 01:58:29'),
(48, '2025.12.20.3211', '1. บันทึก OT BackOffice\n- ปรับกล่องเลือกเรทโอที / ประเภทงาน ให้เหมือนบน APP\n*พร้อมให้ใช้งานที่ Server 69 แล้วครับ*\n*ไม่อัพเวอร์ชั่น : 2025.12.19.2*\n1. ใบยืนยันค่าแรง\n- ปุ่มยืนยันค่าแรงไม่แสดงผล\n*พร้อมให้ใช้งานที่ Server 69 และ 39 แล้วครับ*\n*ไม่อัพเวอร์ชั่น : 2025.12.19.1*\n1. ใบยืนยันค่าแรง\n- แก้ไขปัญหา บรรทัดรวมเงินได้ แสดงซ้ำหลายอัน\n*พร้อมให้ใช้งานที่ Server 69 และ 39 แล้วครับ*', '2026-03-17 01:58:29'),
(49, '2025.12.18.3221', '1. หน่วยงาน\n- คัดลอกหน่วยงานจากต้นแบบ เพิ่มการป้องกันชื่อหน่วยงานซ้ำกับในระบบ\n- คัดลอกหน่วยงานจากต้นแบบ เพิ่มการรับ error result จาก store\n- ปุ่มบันทึกหน่วยงาน เพิ่มการป้องกันชื่อหน่วยงานซ้ำกับในระบบ\n2. บันทึก OT BackOffice\n- ปรับกล่องเลือกเรทโอที / ประเภทงาน ให้เหมือนบน APP\n*พร้อมให้ใช้งานที่ Server 69 แล้วครับ*\n*ไม่อัพเวอร์ชั่น : 2025.12.18.1*\n1. ใบยืนยันค่าแรง\n- ป้องกันการแปลภาษาจาก Browser\n*พร้อมให้ใช้งานที่ Server 69 และ 39 แล้วครับ*', '2026-03-17 01:58:29'),
(50, '2025.12.18.1', '1. ใบแจ้งหนี้รอตรวจสอบ\n- เพิ่มการกล่องเลือก (เดือน/ปี ,สถานะ, ค้นหา) เพื่อ Filter ข้อมูล\n*พร้อมให้ใช้งานที่ Server 69 แล้วครับ*', '2026-03-17 01:58:29'),
(51, '2025.12.16.3231', '1. แก้ไข UI/UX หน้าหลัก\n- เปลี่ยนรูปภาพ\n- เพิ่มข้อความอธิบาย ในแต่ละหัวข้อ\n- แก้ไขการเรียงลำดับหัวข้อ\n*พร้อมให้ใช้งานที่ Server 69 แล้วครับ*', '2026-03-17 01:58:29'),
(52, '2025.12.16.3221', '1. ตารางค่าแรง -> หน้าตารางลงเวลา 30วัน รายบุคคล\n- ตอน ตรวจ/ยกเลิก WF ถ้าหน่วยงานไม่ได้เปิด \"หัวหน้าลงเวลา และตรวจ WF แทน\" จะแสดง popup บอก / *ก่อนแก้ กดไปแล้วไม่ทำงาน และไม่มีอะไรบอก*\n2. ระบบบัญชี แก้ไขปัญหา แสดงข้อมูลผิดว่าเอกสารถูก Lock\n- SI ขายเชื่อ\n- SA ขายสด\n- PA ใบรับเข้า\n3. รายงานข้อ 2\n- หัวข้อ ข้อมูล Workforce -> แยกตามวัน ตรวจตามสัญญา เพิ่มการส่งออก รูปแบบเหมือน PDF\n*พร้อมให้ใช้งานที่ Server 69 และ 39 แล้วครับ*', '2026-03-17 01:58:29'),
(53, '2025.12.13.3211', '1. Dashboard -> ประสิทธิภาพการใช้กำลังพล\n- หัวข้อ \"ไม่กำหนดวันหยุด/ลางาน/พักงาน/ยังไม่ถึงเวลาเข้างาน\" เพิ่มคอลัมน์ (ชื่อหัวหน้าเขต, เบอรโทรหัวหน้าเขต, เบอร์โทรพนักงาน, วันที่ลงเวลาล่าสุด, กะที่ลงเวลาล่าสุด)\n- หัวข้อ \"ไม่ลงเวลาทำงานต่อเนื่องเกินกว่า 3วันทำงาน\" เพิ่มคอลัมน์ (ชื่อหัวหน้าเขต, เบอรโทรหัวหน้าเขต, เบอร์โทรพนักงาน, วันที่ลงเวลาล่าสุด, กะที่ลงเวลาล่าสุด)\n- หัวข้อ \"พนักงานลงงาน ขาด สัญญา\" เพิ่มคอลัมน์ (สแปร์นอกรออนุมัติ)\n*พร้อมให้ใช้งานที่ Server 69 และ 39 แล้วครับ*', '2026-03-17 01:58:29'),
(54, '2025.12.11.3211', '1. Dashboard -> ประสิทธิภาพการใช้กำลังพล\n- แก้ไขการเลือกเขตบริหาร ให้รองรับการเลือกแบบ 1 / 3 / 5 ไม่ใช่เริ่มต้น - สิ้นสุด\n2. เพิ่มเมนู ปรับปรุงข้อมูลพนักงาน -> ปรับปรุงใบอนุญาตการทำงาน\n*พร้อมให้ใช้งานที่ Server 69 และ 39 แล้วครับ*', '2026-03-17 01:58:29'),
(55, '2025.12.10.3221', '1. เก็บ Log ตอน Login Web และเลือกสาขา\n2. ฐานข้อมูล -> สาขา\n- เพิ่มการกำหนดที่อยู่สาขาเป็นภาษาอังกฤษ\n- ปรับการกำหนดที่อยู่เหมือนหน้าจอตั้งค่าบริษัท\n- ถ้าลำดับที่สาขา = \"00000\" ระบบจะเปลี่ยนที่อยู่ให้ตรงกับที่อยู่ของบริษัท Auto\n3. Dashboard -> ประสิทธิภาพ การใช้กำลังพล / พี่ปอ ผ่านแล้ว\n- เพิ่มการดูข้อมูลตามเขตบริหาร\n- ส่งออก หัวข้อ พนักงานที่ลงชื่อเข้าปฏิบัติงาน เพิ่มคอลัมน์ (\"รหัสหัวหน้าหน่วยงานเข้างาน\", \"ชื่อหัวหน้าหน่วยงานเข้างาน\", \"เบอร์โทรหัวหน้าหน่วยงานเข้างาน\", \"สแกน QRCode\")\n- ส่งออก หัวข้อ พนักงานลงงาน ขาด สัญญา เพิ่มคอลัมน์ (\"รหัสหัวหน้าหน่วยงาน\", \"ชื่อหัวหน้าหน่วยงาน\", \"เบอร์โทรหัวหน้าหน่วยงาน\")\n4. เพิ่มการเช็คสิทธิการเข้าใช้งาน / พี่ปอ ผ่านแล้ว\n- Dashboard Workforce\n- Dashboard Manwork\n- Dashboard AI Scan Site\n- Dashboard ประสิทธิภาพการใช้กำลังพล\n- Dashboard พนักงานเข้าออกระหว่างเดือน\n- Dashboard สรุปกำลังพลตามสัญญา\n5. ระบบบัญชี -> ฐานข้อมูล -> ประเภทสินค้า  / พี่ปอ ผ่านแล้ว\n- เพิ่มการกำหนด สถานะใช้งาน / ไม่ใช้งาน\n- เพิ่มการแสดงผล สถานะใช้งาน / ไม่ใช้งาน\n6. ระบบบัญชี -> ฐานข้อมูล -> สินค้า / พี่ปอ ผ่านแล้ว\n- กล่องประเภทสินค้า Load มาเฉพาะประเภทสินค้าที่ใช้งาน\n7. ระบบบัญชี -> รายงาน / พี่ปอ ผ่านแล้ว\n- สินค้าคงเหลือ กล่องประเภทสินค้า Load มาเฉพาะประเภทสินค้าที่ใช้งาน\n- การซื้อแยกตามประเภทสินค้า กล่องประเภทสินค้า Load มาเฉพาะประเภทสินค้าที่ใช้งาน\n*หมายเหตุ รายงานที่เกี่ยวข้อง*\n- รายงาน (07) เงินสมทบประกันสังคม สปส. 1-10 (ส่วนที่ 1-2) ต้องการให้แสดงที่อยู่ของสาขา\n- รายงาน (12) กองทุนเงินทดแทน กท. 20 ก ต้องการให้แสดงที่อยู่ของสาขา\n- รายงาน (15) ภงด.1ก นำส่งประจำปี ต้องการให้แสดงที่อยู่ของสาขา\n- รายงาน (17) ภงด.1 นำส่งประจำเดือน (แบบยื่น) ต้องการให้แสดงที่อยู่ของสาขา\n- รายงาน (18) ภงด.1 นำส่งประจำเดือน (ใบแนบ) ต้องการให้แสดงที่อยู่ของสาขา\n- รายงาน (24) หนังสือรับรองการหักภาษีณ ทีจ่าย(50 ทวิ) ต้องการให้แสดงที่อยู่ของสาขา\n- ตัวอย่าง Slip\n- Gen Slip\n- Gen รายบุคคล\n*พร้อมให้ใช้งานที่ Server 69 และ 39 แล้วครับ*\n1. OT Backoffice บน APP\n- ชื่อผู้ขออนุมัติ ถ้าข้อความยาวเกินให้แสดงเป็น 2 บรรทัดแทน\n- หน้าจออนุมัติโอที แก้ไขปัญหาเลือกปีย้อนหลัง แล้ว error\n- หน้าจอประวัติการขออนุมัติโอที แก้ไขปัญหาเลือกปีย้อนหลัง แล้ว error\n*พร้อมให้ใช้งานที่ Server 69, 39 แล้วครับ*', '2026-03-17 01:58:29'),
(56, '2025.12.5.3221', '1. Quickview / พนักงาน / ใบสมัคร\n- แก้ไขปัญหา กดเพิ่มกลุ่มผู้อนุมัติ OT BackOffice -> กดปิด แล้วข้อเดิมหายไปต้องเลือกใหม่\n- แก้ไขปัญหา กดเพิ่มฝ่าย -> กดปิด แล้วข้อเดิมหายไปต้องเลือกใหม่\n- แก้ไขปัญหา กดเพิ่มแผนก -> กดปิด แล้วข้อเดิมหายไปต้องเลือกใหม่\n2. ตารางลงเวลา -> ไฟล์ตรวจสอบ\n- เพิ่มหัวข้อ \"9. หักเงินเบิกล่วงหน้า\"\n3. ฐานข้อมูล -> ผู้อนุมัติ OT Backoffice\n- แก้ไขปัญหา tab caption แสดงข้อมูลผิด\n*พร้อมให้ใช้งานที่ Server 69, 39 แล้วครับ*', '2026-03-17 01:58:29'),
(57, '2025.11.25.3211', '1. Dashboard -> ประสิทธิภาพ การใช้กำลังพล -> พนักงานเข้าออกระหว่างเดือน\n- เพิ่มการ Export Excel ทุกหัวข้อ\n2. Dashboard -> Workforce\n- เพิ่มปุ่ม \"ค้างตรวจ Workforce\" *จะแสดง dashboard ค้างตรวจ WF ที่แสดงอยู่บนมือถือ\n3. หน่วยงาน -> ปุ่มส่งออก\n- เพิ่มคอลัมน์ (\"รัศมีลงเวลา\", \"รัศมีบันทึกกิจกรรม\", \"รัศมีสแกนเข้าจุด\", \"ประเภทหน่วยงาน\", \"ระบบสลับนักขัตฯ Auto เมื่อตรงกับวันหยุดประจำสัปดาห์\", \"ระบบใส่วันหยุด Auto ต่อรอบเงินเดือน\", \"เปิดระบบ สลับวันหยุด บน App\", \"เปิดระบบ เพิ่มพนักงาน บน App\", \"เปิดระบบ ลางาน บน App\", \"เปิดระบบ ทีมงาน บน App\", \"เปิดระบบ ตรวจงาน บน App\", \"เปิดระบบ ปรับปรุงเวลา บน App\", \"เปิดระบบ อนุมัติลางาน / ปรับปรุงเวลา บน App\", \"เปิดระบบ Workforce บน App\", \"เปิดระบบ กิจกรรม บน App\")\n4. หน่วยงาน -> แก้ไขหน่วยงานเป็น Lot\n- เพิ่มการแก้ไข (\"รัศมีลงเวลา\", \"รัศมีบันทึกกิจกรรม\", \"รัศมีสแกนเข้าจุด\", \"ประเภทหน่วยงาน\",  \"ระบบสลับนักขัตฯ Auto เมื่อตรงกับวันหยุดประจำสัปดาห์\", \"ระบบใส่วันหยุด Auto ต่อรอบเงินเดือน\")\n5. หน่วยงาน\n- block QRCode Model ใส่สีเทาเพื่อสื่อว่าแก้ไขไม่ได้\n*พร้อมให้ใช้งานที่ Server 69, 39 แล้วครับ*', '2026-03-17 01:58:29'),
(58, '2025.11.25.3211', '1. Dashboard -> ประสิทธิภาพ การใช้กำลังพล -> พนักงานเข้าออกระหว่างเดือน\n- เพิ่มการ Export Excel ทุกหัวข้อ\n2. Dashboard -> Workforce\n- เพิ่มปุ่ม \"ค้างตรวจ Workforce\" *จะแสดง dashboard ค้างตรวจ WF ที่แสดงอยู่บนมือถือ\n3. หน่วยงาน -> ปุ่มส่งออก\n- เพิ่มคอลัมน์ (\"รัศมีลงเวลา\", \"รัศมีบันทึกกิจกรรม\", \"รัศมีสแกนเข้าจุด\", \"ประเภทหน่วยงาน\", \"ระบบสลับนักขัตฯ Auto เมื่อตรงกับวันหยุดประจำสัปดาห์\", \"ระบบใส่วันหยุด Auto ต่อรอบเงินเดือน\", \"เปิดระบบ สลับวันหยุด บน App\", \"เปิดระบบ เพิ่มพนักงาน บน App\", \"เปิดระบบ ลางาน บน App\", \"เปิดระบบ ทีมงาน บน App\", \"เปิดระบบ ตรวจงาน บน App\", \"เปิดระบบ ปรับปรุงเวลา บน App\", \"เปิดระบบ อนุมัติลางาน / ปรับปรุงเวลา บน App\", \"เปิดระบบ Workforce บน App\", \"เปิดระบบ กิจกรรม บน App\")\n4. หน่วยงาน -> แก้ไขหน่วยงานเป็น Lot\n- เพิ่มการแก้ไข (\"รัศมีลงเวลา\", \"รัศมีบันทึกกิจกรรม\", \"รัศมีสแกนเข้าจุด\", \"ประเภทหน่วยงาน\",  \"ระบบสลับนักขัตฯ Auto เมื่อตรงกับวันหยุดประจำสัปดาห์\", \"ระบบใส่วันหยุด Auto ต่อรอบเงินเดือน\")\n5. หน่วยงาน\n- block QRCode Model ใส่สีเทาเพื่อสื่อว่าแก้ไขไม่ได้\n*พร้อมให้ใช้งานที่ Server 69 แล้วครับ*', '2026-03-17 01:58:29'),
(59, '2025.11.22.3211', '1. QuickView / พนักงาน / ใบสมัคร\n- กล่องกลุ่มผู้อนุมัติลางาน แก้ไขปัญหาโหลดข้อมูลผิดสาขา\n*พร้อมให้ใช้งานที่ Server 69, 39 แล้วครับ*', '2026-03-17 01:58:29'),
(60, '2025.11.20.3211', '1. ฐานข้อมูล > บริษัท\n- เพิ่มการกำหนด \"ใช้งานระบบสลับนักขัตฯ Auto เมื่อตรงกับวันหยุดประจำสัปดาห์\"\n2. หน่วยงาน\n- เพิ่มการกำหนด \"ใช้งานระบบสลับนักขัตฯ Auto เมื่อตรงกับวันหยุดประจำสัปดาห์\" *โดยตอนสร้างหน่วยงานใหม่จะ Default ตามการตั้งค่าของบริษัท*\n3. ประมวลผลเงินเดือน > นำส่งไฟล์ธนาคาร\n- เพิ่มเงื่อนไขให้รองรับ Export Text File \"KTB\" Encoding \"UTF-8 With BOM\"\n4. เบิกเงินสแปร์นอกบริษัท  > นำส่งไฟล์ธนาคาร\n- เพิ่มเงื่อนไขให้รองรับ Export Text File \"KTB\" Encoding \"UTF-8 With BOM\"\n5. เบิกเงินรายวัน/สัปดาห์/สแปร์ > นำส่งไฟล์ธนาคาร\n- เพิ่มเงื่อนไขให้รองรับ Export Text File \"KTB\" Encoding \"UTF-8 With BOM\"\n*พร้อมให้ใช้งานที่ Server 69 แล้วครับ*', '2026-03-17 01:58:29'),
(61, '2025.11.18.3221', '1. ฐานข้อมูล > ฝ่าย/แผนก/ตำแหน่ง\n- เพิ่มการ Upload file (pdf, jpg, jpeg, png) เพื่อแนบรายละเอียดงาน\n2. แผนผังองค์กร\n- เพิ่มการดู Position JOB Description\n*พร้อมให้ใช้งานที่ Server 39 ,69 แล้วครับ*', '2026-03-17 01:58:29'),
(62, '2025.11.18.3211', '1. Dashboard สรุปกำลังพลตามสัญญาจ้าง\n- เพิ่มการส่งออกแบบละเอียด *ตามหน่วยงาน\n2. ระบบบัญชี > รายงานการขาย\n- เอกสารที่ยกเลิกไปแล้วจะไม่ออกในรายงาน\n3. ใบสมัคร\n- แก้ไขข้อความ \"เลขที่ใบอนุญาตทำงาน :\"\n*พร้อมให้ใช้งานที่ Server 39 ,69 แล้วครับ*', '2026-03-17 01:58:29'),
(63, '2025.11.14.3211', '1. หน่วยงาน กล่องเลือกตำแหน่ง เพิ่มข้อความต่อท้ายว่า \"ไม่มีพนักงานตำแหน่งนี้ในหน่วยงาน\" / *ผ่านแล้ว พี่เต*\n- เพิ่ม นโยบายการจ่าย\n- เพิ่ม สัญญา\n2. หน่วยงาน แผนที่หน่วยงาน / *ผ่านแล้ว พี่เต*\n- เพิ่มหัวข้อ \"หน่วยงานที่ทับซ้อน\"\n3. หน่วยงาน > รอบเงินเดือน / *ผ่านแล้ว ทิว*\n- เพิ่มการกำหนด \"รอบเงินเดือนตั้งต้นสำหรับพนักงานใหม่\"\n- ตอนลบเพิ่มการ Verify ว่ามีพนักงานที่ได้รับเงินอยู่ในรอบนี้ไหม ถ้ามีไม่สามารถลบได้ ต้องไปเปลี่ยนรอบเงินเดือนก่อน\n4. Dashboard สรุปกำลังพลตามสัญญาจ้าง\n- เพิ่มให้รองรับการเลือกวันที่ คร่อมปี\n*พร้อมให้ใช้งานที่ Server 39 ,69 แล้วครับ*', '2026-03-17 01:58:29'),
(64, '2025.11.13.321', '1. ใบสมัคร / ผ่านแล้วทิว\n- ตำแหน่ง เพิ่มวงเล็บว่ามีอยู่ในสัญญาหรือไม่ และเอาตำแหน่งที่มีอยู่ในสัญญา ขึ้นมาให้เลือกก่อน\n2. Budget Vs Actual ท้ายรายงานเพิ่มหมายเหตุ \"มาทำงานวันหยุดประจำสัปดาห์  จ่ายค่าแรงเป็นเหมาทั้งวัน กี่บาท\" / ผ่านแล้วทิว\n- สรุปงบประมาณเปรียบเทียบ\n- งบประมาณ แจกแจงตำแหน่ง PDF\n- ค่าแรงจริง แจกแจงตำแหน่ง PDF\n- ค่าแรงจริง แจกแจงตำแหน่ง ,ต้นทุน ,จ้างเสริม PDF\n- เปรียบเทียบ BG/ค่าแรงจริง PDF\n- เปรียบเทียบ BG/ค่าแรงจริง แจกแจงตำแหน่ง PDF\n- เปรียบเทียบ BG/ค่าแรงจริง แจกแจงตำแหน่ง ,ต้นทุน ,จ้างเสริม PDF\n- เปรียบเทียบ BG/ค่าแรงจริง แจกแจงต้นทุน ,จ้างเสริม PDF\n- เปรียบเทียบ BG/ค่าแรงจริง แจกแจงต้นทุน ,จ้างเสริม ,จุดปฏิบัติหน้าที่ PDF\n3. หน่วยงาน > พิมพ์งบประมาณ ท้ายรายงานเพิ่มหมายเหตุ \"มาทำงานวันหยุดประจำสัปดาห์   / ผ่านแล้วทิว\n4. รายงานข้อ 1 > หัวข้อ (\"ดูข้อมูลพนักงานส่งฝ่ายบุคคล (เฉพาะพนักงานที่บังคับลงเวลา)\", \"ดูข้อมูลพนักงานส่งฝ่ายบุคคล\")   / ผ่านแล้วทิว\n- แก้ไข Header รายงานแสดงผลผิด\n5. รหัสลูกค้า / ผ่านแล้ว พี่ปอ\n- แก้ไขปัญหา ถ้ายังไม่เคยมีรายการ ไม่สามารถสร้างได้\n6. Dashboard ประสิทธิภาพการใช้กำลังพล\n- เพิ่ม Tab \"สรุปกำลังพลตามสัญญาจ้าง\"\n*พร้อมให้ทดสอบที่ Server 39 ,69 แล้วครับ*', '2026-03-17 01:58:29'),
(65, '2025.11.7.3211', '1. Payroll > ระบบเบิกเงิน > สแปร์นอกบริษัท > ปุ่มดูรายชื่อสแปร์นอก\n- ในตาราง แก้ไขชื่อคอลัมน์แสดงผิด\n- ปุ่มส่งออก แก้ไขชื่อคอลัมน์แสดงผิด\n2. Dashboard ประสิทธิภาพการใช้กำลังพล\n- เพิ่มจำนวนพนักงานที่ \"ยืนยันเข้าจุด\"\n*พร้อมให้ทดสอบที่ Server 39 ,69 แล้วครับ*', '2026-03-17 01:58:29'),
(66, '2025.11.5.3211', '1. Payroll > ระบบเบิกเงิน > สแปร์นอกบริษัท / *ผ่านแล้ว พี่จ๊ะ*\n- ปุ่ม \"ส่งออกและรายงาน\" > สร้างไฟล์โอนเงิน เพิ่มปุ่ม \"1.สรุปไฟล์โอนเงิน\"\n- ตอนส่งออก TextFile โอนเงิน เพิ่มการเช็คว่าต้องกดปุ่ม 1.สรุปไฟล์โอนเงิน\" ก่อนเพื่อยืนยันความถูกต้อง\n- ปุ่ม \"ส่งออกและรายงาน\" เพิ่มหัวข้อ \"ตรวจสอบสแปร์ลงเวลาและเบิกเงิน\" ที่อยู่ในปุ่มรายงาน\n2. Payroll > ระบบเบิกเงิน > รายวัน/สัปดาห์/สแปร์ / *ผ่านแล้ว พี่จ๊ะ*\n- ปุ่ม \"สร้างไฟล์โอนเงิน\" เพิ่มปุ่ม \"สรุปไฟล์โอนเงิน\"\n- ตอนส่งออก TextFile โอนเงิน เพิ่มการเช็คว่าต้องกดปุ่ม 1.สรุปไฟล์โอนเงิน\" ก่อนเพื่อยืนยันความถูกต้อง\n3. Payroll > ระบบเงินยืม / *ผ่านแล้ว ทิว*\n- เพิ่มคอลัมน์ \"วันที่จ่ายครบ\"\n- ส่งออกข้อมูลเพิ่มคอลัมน์ \"วันที่จ่ายครบ\"\n*พร้อมให้ทดสอบที่ Server 39 ,69 แล้วครับ*', '2026-03-17 01:58:29'),
(67, '2025.11.1.321', '1. หน่วยงาน\n- เพิ่มการกำหนด (\"รัศมี บันทึกกิจกรรม\" ,\"รัศมี สแกนเข้าจุด\")\n- แก้ไข Bug สร้างสัญญาเบิ้ล\n- สัญญา เพิ่มการ Verify ถ้าสาขานั้นใช้ Workforce จำเป็นต้องระบุ จุดปฏิบัติงาน\n2. รายงานหน่วยงาน ข้อ 31\n- เพิ่มหัวข้อ \"จุดปฏิบัติงาน\"\n3. Dashboard ประสิทธิภาพการใช้กำลังพล\n- เพิ่มการเก็บ Log การใช้งาน\n*พร้อมให้ทดสอบที่ Server 39 ,69 แล้วครับ*', '2026-03-17 01:58:29'),
(68, '2025.10.30.323', '1. Dashboard พนักงานเข้าออกระหว่างเดือน\n- แก้ไขสูตรคำนวณ\n*พร้อมให้ใช้งานที่ Server 69 และ 39 แล้วครับ*', '2026-03-17 01:58:29'),
(69, '2025.10.30.322', '1. Dashboard ประสิทธิภาพการใช้กำลังพล\n- เพิ่มการดู Dashboard พนักงานเข้าออกระหว่างเดือน\n*พร้อมให้ใช้งานที่ Server 69 และ 39 แล้วครับ*', '2026-03-17 01:58:29'),
(70, '2025.10.23.1', '1. เบิกเงินรายสัปดาห์\n- รองรับการตั้งค่า วันที่ รีเซ็ตสิทธิ การเบิก\n- รองรับการตั้งค่า วัน/เวลา ที่ไม่สามารถเบิกได้\n*พร้อมให้ใช้งานที่ Server 69 และ 39 แล้วครับ*', '2026-03-17 01:58:29'),
(71, '2025.10.22.322', '', '2026-03-17 01:58:29'),
(72, '2025.10.22.642', '1. Export Text file Bank\n- แก้ไขปัญหา ถ้า Export ของ BBL ก่อน แล้วไป Export ธนาคารอื่น จะ Import เข้า Bank ไม่ผ่าน\n2. Dashboard > ประสิทธิภาพการใช้กำลังพล\n- เพิ่มปุ่ม \"ส่งออก พนักงานเข้าออกระหว่างเดือน\"\n*พร้อมให้ใช้งานที่ Server 69 และ 39 แล้วครับ*', '2026-03-17 01:58:29'),
(73, '2025.10.21.321', '', '2026-03-17 01:58:29'),
(74, '2025.10.21.641', '1. Payroll > รอบประจำ\n- เพิ่มปุ่ม \"Export งวดเงินเดือน ผิดปกติ\"\n(\"กำหนดงวดเงินเดือนไม่กำหนดรอบวันที่ = ยังไม่ได้เพิ่มรอบวันที่ ที่ฐานข้อมูล\"\n,\"ไม่กำหนดงวดเงินเดือน = ไม่ได้ผูกงวดที่ตัวพนักงาน\'\"\n,\"กำหนดงวดเงินเดือนไม่ครบเดือน = ผูกงวดเงินเดือนไม่ครบ 30 วัน\"\n,\"กำหนดงวดเงินเดือนเกิน อาจจ่ายเงินซ้ำ = ผูกงวดเงินเดือนเกิน 30 วัน\")\n*พร้อมให้ใช้งานที่ Server 69 และ 39 แล้วครับ*', '2026-03-17 01:58:29'),
(75, '2025.10.21.321', '', '2026-03-17 01:58:29'),
(76, '2025.10.21.1', '1. Payroll > รอบประจำ\n- เพิ่มปุ่ม \"Export งวดเงินเดือน ผิดปกติ\"\n(\"กำหนดงวดเงินเดือนไม่กำหนดรอบวันที่ = ยังไม่ได้เพิ่มรอบวันที่ ที่ฐานข้อมูล\"\n,\"ไม่กำหนดงวดเงินเดือน = ไม่ได้ผูกงวดที่ตัวพนักงาน\'\"\n,\"กำหนดงวดเงินเดือนไม่ครบเดือน = ผูกงวดเงินเดือนไม่ครบ 30 วัน\"\n,\"กำหนดงวดเงินเดือนเกิน อาจจ่ายเงินซ้ำ = ผูกงวดเงินเดือนเกิน 30 วัน\")\n*พร้อมให้ใช้งานที่ Server 69 แล้วครับ*', '2026-03-17 01:58:29'),
(77, '2025.10.18.322', '', '2026-03-17 01:58:29'),
(78, '2025.10.18.2', '1. รายงาน Time\n- ซ่อนคอลัมน์ ID\n*พร้อมให้ใช้งานที่ Server 69 และ 39 แล้วครับ*', '2026-03-17 01:58:29'),
(79, '2025.10.18.321', '', '2026-03-17 01:58:29'),
(80, '2025.10.18.2', '1. เพิ่ม Dashboard ประสิทธิภาพ การใช้กำลังพล\n2. หน่วยงาน\n- เพิ่มการกำหนด ประเภทหน่วยงาน (\"หน่วยงานตามสัญญาจ้าง\" ,\"หน่วยงานออฟฟิศ\" ,\"หน่วยงานสแปร์\")\n3. เพิ่มการเก็บ Log การใช้งาน Web\n4. เพิ่มการเก็บไฟล์ Import/Export\n5. ใบลาออก\n- เพิ่มการแสดงผล ผู้สร้าง ,ผู้แก้ไข ,ผู้อนุมัติ\n*พร้อมให้ใช้งานที่ Server 69 และ 39 แล้วครับ*', '2026-03-17 01:58:29'),
(81, '2025.10.16.641', '1. รายงานตรวจจุด ข้อ 18\n- แก้ไขปัญหา error Access violation at address 000000000093B5DC in module \'StartUp02.exe\' (offset 82B5DC). Write of address 00000000000004AD.\n*พร้อมให้ใช้งานที่ Server 39 แล้วครับ*', '2026-03-17 01:58:29'),
(82, '2025.10.11.2', '1. รายงานตรวจจุด\n- หัวข้อ \"รายงานตรวจจุด แบบละเอียด\" แก้ไขให้สามารถพิมพ์ทั้งเดือนได้โดยไม่ Error Out of memory.\n*พร้อมให้ใช้งานที่ Server 69 และ 39 แล้วครับ*', '2026-03-17 01:58:29'),
(83, '2025.10.11.321', '1. รายงานข้อ 1\n- แก้ไขปัญหาส่งออกไฟล์ Excel แสดงผลไม่ครบ / ในบางกรณี\n2. รายงานข้อ 18\n- หัวข้อ \"รายงานตรวจจุด แบบละเอียด\" เพิ่มการเช็คถ้า User หลุดออกจาก session จะไม่ Procress ต่อเพื่อไม่ให้กิน resource โดยไม่จำเป็น\n*พร้อมให้ใช้งานที่ Server 69 และ 39 แล้วครับ*', '2026-03-17 01:58:29'),
(84, '2025.10.3.321', '1. แก้ไขปัญหา Export Excel Procress ค้าง\n- Payroll > เงินเดือน > ระบบเงินยืม > รายงานเคลื่อนไหว\n- ระบบบัญชี > รายงาน > การเคลื่อนไหวสินค้า > หัวข้อ \"มุมมองคลัง/ที่ตั้ง ไม่แสดงต้นทุน\"\n- ระบบบัญชี > รายงาน > การเคลื่อนไหวสินค้า > หัวข้อ \"มุมมองสินค้า แสดงคลัง/ที่ตั้ง ไม่แสดงต้นทุน\"\n- ระบบบัญชี > รายงาน > รายงานการขาย > หัวข้อ \"เรียงตามเลขที่เอกสาร\"\n- ระบบบัญชี > รายงาน > รายงานการขาย > หัวข้อ \"เรียงตามสินค้า\"\n2. ใบลาออก ปุ่มยกเลิกใบลาออกและสร้างใบโอนย้าย อัตโนมัติ\n- แก้ไขปัญหา Save Field ใน database ไม่สมบูรณ์ *ไม่มีผลกระทบต่อ User\n*พร้อมให้ใช้งานที่ Server 69 และ 39 แล้วครับ*', '2026-03-17 01:58:29'),
(85, '2025.10.1.321', '1. หน่วยงาน\n- เพิ่มการกำหนด \"เป็นหน่วยงานประเภท ฝ่ายสนับสนุนหน้างาน\" หรือไม่\n*พร้อมให้ใช้งานที่ Server 69 และ 39 แล้วครับ*', '2026-03-17 01:58:29'),
(86, '2025.9.30.325', '1. Dashboard > Manwork\n- เพิ่มปุ่ม \"ส่งออก กราฟ\"\n*พร้อมให้ใช้งานที่ Server 69 แล้วครับ*', '2026-03-17 01:58:29'),
(87, '2025.9.30.324', '1. รายงานข้อ 18 รายงานเข้าตรวจของสายตรวจและจุดตรวจตามหน่วยงาน\n- แก้ไขปัญหา Excel.exe ค้างใน Server ทั้งๆที่ procress เสร็จไปแล้ว ปุ่ม \"ส่งออก ตรวจจุด แบบละเอียด\" สำหรับนำส่งผู้ว่าจ้าง\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-17 01:58:29'),
(88, '2025.9.30.322', '1. รายงานข้อ 18 รายงานเข้าตรวจของสายตรวจและจุดตรวจตามหน่วยงาน\n- แก้ไขปัญหารูปภาพไม่แสดง ปุ่ม \"ส่งออก ตรวจจุด แบบละเอียด\" สำหรับนำส่งผู้ว่าจ้าง\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-17 01:58:29'),
(89, '2025.9.30.321', '1. รายงานข้อ 18\n- เพิ่มปุ่ม \"ส่งออก ตรวจจุด แบบละเอียด\" สำหรับนำส่งผู้ว่าจ้าง\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-17 01:58:29'),
(90, '2025.9.26.323', '1. แก้ไขปัญหาตอน Login web แล้วช้า\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-17 01:58:29'),
(91, '2025.9.26.322', '1. Payroll > รอบประจำ\n- แก้ไขปัญหา Error ปุ่มส่งออก Payroll checking ข้อ 2. แบบสรุปรายพนักงาน(บาท)\n- ป้องกัน Error ปุ่ม Payroll Checking ข้อ (1. สรุปรายหน่วยงาน(บาท) / 1.1 สรุปรายหน่วยงาน(ชั่วโมง) / 2. แบบสรุปรายพนักงาน(บาท) /\n2.1 แบบสรุปรายพนักงาน(ชั่วโมง) / 3. แจกแจงรายพนักงาน ตามวันที่ทำงาน(บาท) / 3.1 แจกแจงรายพนักงาน ตามวันที่ทำงาน(ชั่วโมง))\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-17 01:58:29'),
(92, '2025.9.25.323', '1. Payroll > ฐานข้อมูล > เงินเดือน > เพิ่มกองทุน\n- เพิ่มการแสดงผล รูปแบบไฟล์ส่งออก\n- เพิ่มการกำหนด รูปแบบไฟล์ส่งออก\n2. รายงาน PayRoll ข้อ 9 รายงานกองทุนสำรองเลี้ยงชีพ\n- ปุ่มส่งออก Excel Dynamic รูปแบบไฟล์ส่งออกตามที่กำหนดไว้ในกองทุน\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-17 01:58:29'),
(93, '2025.9.24.321', '1. Payroll > ระบบเบิกเงิน > รายวัน/สัปดาห์/สแปร์\n- ปุ่มสร้างไฟล์โอนเงิน แก้ไขปัญหาดึงข้อมูล ผิดถ้าใช้เมนูสแปร์นอกมาก่อนหน้า\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-17 01:58:29'),
(94, '2025.9.18.321', '1. Payroll > ระบบเบิกเงิน > สแปร์นอกบริษัท\n- ตอนเพิ่ม/แก้ไขข้อมูลสแปร์ ถ้ารับเป็นเงินสด ไม่ต้องระบุเลขที่บัญชี\n- แก้ไขปัญหา Error ปุ่ม \"แก้ไขวันที่/หน่วยงาน/กะทำงาน\"\n2. ฐานข้อมูล > สแปร์นอกบริษัท\n- ตอนเพิ่ม/แก้ไขข้อมูลสแปร์ ถ้ารับเป็นเงินสด ไม่ต้องระบุเลขที่บัญชี\n3. กะทำงาน\n- ป้องกันการใส่รหัสกะที่ไม่ใช่ตัวเลขจำนวนเต็ม\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*\n1. LSS ใบรับรองเงินเดือน แก้ไขแบบฟอร์ม เพิ่มลายเซ็น\n2. NAP ใบส่งตัวพนักงาน แก้ไขแบบฟอร์ม เอาลายเซ็นออก\n*พร้อมให้ใช้งานที่ Server 69 แล้วครับ*', '2026-03-17 01:58:29'),
(95, '2025.9.17.323', '1. Payroll > ระบบเบิกเงิน > สแปร์นอกบริษัท\n- แก้ไขให้รวมการส่งออกข้อมูลไปไว้ในปุ่ม \"ส่งออก\" ปุ่มเดียว\n- เพิ่มการส่งออก Textfile ภ.ง.ด.1\n2. รายงานเบิกเงินข้อ 21\n- ทดลองปรับแก้ ปัญหาพิมพ์แล้วค้างหรือ Session หลุด (ยังไม่ยืนยันผลชัดเจนว่าแก้ไขปัญหาได้ ถ้ายังเจอปัญหากรุณาแจ้งทีม Dev ครับ)\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-17 01:58:29'),
(96, '2025.9.17.321', '1. ตารางลงเวลา > ปุ่ม \"ไฟล์ตรวจสอบ\"\n- เพิ่มขั้นตอนการ Recal Data ก่อนส่งออกข้อมูล\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-17 01:58:29'),
(97, '2025.9.16.322', '1. หน่วยงาน > นโยบายการจ่าย\n- รายได้ต่อเดือน เพิ่มเงื่อนไข \"INC44,จ่ายเมื่อไม่ขาด ไม่สาย ไม่ลา แบบขั้นบรรได (หน่วยงานประจำ ตามเดือน)\"\n- ถ้าเป็น INC44 เพิ่มการกำหนดว่าแต่ละขั้นจ่ายกี่บาท\n2. ฐานข้อมูล เพิ่มเมนู \"ปรับรายได้ขั้นบรรไดพนักงาน\"\n3. ปรับปรุงข้อมูลพนักงาน เพิ่มเมนู นำเข้ารายได้ขั้นบรรได\n4. ตารางค่าแรง\n- รองรับการคำนวณรายได้แบบขั้นบรรได\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-17 01:58:29'),
(98, '2025.9.15.322', '1. Payroll > ระบบเบิกเงิน > สแปร์นอกบริษัท / พี่จ๊ะเทสผ่านแล้ว\n- ปุ่ม \"ส่งออก นำส่งบัญชี\" เพิ่มคอลัมน์ (\"รายละเอียดเพิ่มเติม\" ,\"หมายเหตุ\")\n2. ตารางค่าแรง > ส่งออกตารางค่าแรง / หยกเทสผ่านแล้ว\n- เพิ่มหัวข้อ \"7. Excel อนุมัติ OT ทุกหน่วยงาน\"\n3. หน่วยงาน / พลอยเทสผ่านแล้ว\n- รายได้ต่อจุด เพิ่มตัวเลือก \"ทำงานครึ่งกะขึ้นไปจ่ายครึ่งนึง\"\n- รายได้ต่อกะ เพิ่มตัวเลือก \"ทำงานครึ่งกะขึ้นไปจ่ายครึ่งนึง\"\n4. แก้ไขหน่วยงานเป็น Lot / พลอยเทสผ่านแล้ว\n- รายได้ต่อจุด เพิ่มตัวเลือก \"ทำงานครึ่งกะขึ้นไปจ่ายครึ่งนึง\"\n- รายได้ต่อกะ เพิ่มตัวเลือก \"ทำงานครึ่งกะขึ้นไปจ่ายครึ่งนึง\"\n5. ระบบบัญชี > รายงานการขาย / พี่จ๊ะเทสผ่านแล้ว\n- แก้ไขปัญหา เลือกสินค้าตัวเดียว แต่รายงานดึงสินค้าทั้งหมดมา\n6. ตารางลงเวลา > ปุ่ม \"ไฟล์ตรวจสอบ\" / พี่พลอยเทสผ่านแล้ว\n-  เพิ่มการเลือก หน่วยงาน และ รอบวันที่จ่ายเงิน\n- เพิ่มหัวข้อ \"4.1 สรุป ข้อมูลการลางาน\"\n- เพิ่มหัวข้อ \"4.2 รายละเอียด ข้อมูลการลางาน\"\n7. ฐานข้อมูล > วันหยุด / พี่ปอเทสผ่านแล้ว\n-  เพิ่มการค้นหาข้อมูล > ปุ่ม \"ตั้งค่าวันหยุดประจำสัปดาห์กับพนักงาน\"\n- เพิ่มปุ่ม \"ส่งออกข้อมูล\"\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-17 01:58:29'),
(99, '2025.9.11.321', '1. ระบบบัญชี > PA ใบรับเข้า\n- แก้ไขแบบฟอร์ม แสดงที่อยู่บริษัทไม่ถูกต้อง\n2. หน่วยงาน\n- ตอนเพิ่มใหม่ Default ติ๊กตรวจ WF Auto เมื่อสแกน QRCode\n*พร้อมให้ใช้งานที่ Server 69 และ 39 แล้วครับ*', '2026-03-17 01:58:29'),
(100, '2025.9.10.322', '1. ระบบบัญชี > รายงาน > สรุปการเบิกสินค้า\n-  แก้ไขการเรียงข้อมูล\n- แก้ไขตัวอักษรซ้อนกันถ้าชื่อสินค้ายาว หัวข้อ \"มุมมองเขตบริหาร แบบละเอียด\"\n- แก้ไขตัวอักษรซ้อนกันถ้าชื่อสินค้ายาว หัวข้อ \"มุมมองหน่วยงาน แบบละเอียด\"\n*พร้อมให้ใช้งานที่ Server 69 และ 39 แล้วครับ*', '2026-03-17 01:58:29'),
(101, '2025.9.9.325', '1. รายงานข้อ 6\n- หัวข้อ \"ใบยืนยันการทำงาน + สแปร์ WorkForce\" เพิ่มการส่งออกข้อมูล รูปแบบเหมือน PDF\n2. ใบสมัคร / พนักงาน / QuickView\n- ช่องเบอร์โทรศัพท์ ป้องกันการใส่อักษรที่ไม่ใช่ตัวเลข และป้องกันให้ระบุเบอร์โทรศัพท์ เสมอ\n3. ฐานข้อมูล > ชนิดการลา\n- เพิ่มการแก้ไข Master ประเภทการลา\n4. ฐานข้อมูล > สาขา\n- เพิ่มการกำหนด \"URL ประกาศหน้า Website\"\n- เพิ่มการกำหนด \"ใช้งานอนุมัติเบิกเงินสแปร์นอกได้เมื่อไม่มีรายการค้างตรวจ Workforce\"\n*พร้อมให้ใช้งานที่ Server 69 และ 39 แล้วครับ*', '2026-03-17 01:58:29'),
(102, '2025.8.29.323', '1. ฐานข้อมูล > สาขา\n- เพิ่มการกำหนด \"ใช้งาน ภ.ง.ด.3\"\n- เพิ่มการกำหนด \"อัตราที่ใช้ %\"\n- เพิ่มการกำหนด \"ข้อความที่ใช้รายปี\"\n2. ฐานข้อมูล > พนักงาน > ประกันสังคม\n- เพิ่มการกำหนด \"ประเภท ภ.ง.ด.1 หรือ ภ.ง.ด.3\"\n- ภ.ง.ด.3 เพิ่มการกำหนดรูปแบบการคำนวณ \"ให้ระบบคำนวณภาษีให้\" หรือ \"ไม่จ่ายภาษี\"\n3. ใบรับสมัคร > ประกันสังคม\n- เพิ่มการกำหนด \"ประเภท ภ.ง.ด.1 หรือ ภ.ง.ด.3\"\n- ภ.ง.ด.3 เพิ่มการกำหนดรูปแบบการคำนวณ \"ให้ระบบคำนวณภาษีให้\" หรือ \"ไม่จ่ายภาษี\"\n4. Payroll > รอบประจำ\n- ถ้าสาขาใช้งาน ภ.ง.ด.3 จะเพิ่มการแสดงข้อความว่า พนักงานเป็นประเภท ภ.ง.ด.1 หรือ ภ.ง.ด.3\n- เพิ่ม Column บอกว่า รายได้/รายหัก อันนี้นำไปคำนวณ ภ.ง.ด.3 ไหม\n5. Payroll > ฐานข้อมูล > รายได้/รายหัก\n- เพิ่มการกำหนดว่า รายได้/รายหัก อันนี้นำไปคำนวณ ภ.ง.ด.3 ไหม\n- หน้า List เพิ่ม Column บอกว่า รายได้/รายหัก อันนี้นำไปคำนวณ ภ.ง.ด.3 ไหม\n6. Payroll > ฐานข้อมูล > เงินเดือน\n- เพิ่มการกำหนด \"ประเภท ภ.ง.ด.1 หรือ ภ.ง.ด.3\"\n- ภ.ง.ด.3 เพิ่มการกำหนดรูปแบบการคำนวณ \"ให้ระบบคำนวณภาษีให้\" หรือ \"ไม่จ่ายภาษี\"\n7. Payroll > เงินเดือน > ประมวลเงินเดือน\n- หน้า List เพิ่ม Column \"หัก ณ ที่จ่าย 3%\"\n- หน้า Detail ปุ่ม ตัวอย่างสลิป เพิ่มการแสดงจำนวนคนที่ใช้ ภ.ง.ด.1\n- หน้า Detail ปุ่ม เตรียมนำส่งสลิปบนมือถือ เพิ่มการแสดงจำนวนคนที่ใช้ ภ.ง.ด.1\n- หน้า Detail เพิ่มปุ่ม พิมพ์ ภ.ง.ด.3 + จำนวนคนที่ใช้ ภ.ง.ด.3\n- หน้า Detail เพิ่ม Column \"หัก ณ ที่จ่าย 3%\"\n- หน้า Detail เพิ่ม Column ที่เกี่ยวกับ ภ.ง.ด.3 (\"ประเภท ภ.ง.ด\" ,\"ภาษีที่ระบบคำนวณ\" ,\"ภาษีที่ยื่น\" ,\"ภาษีค้างจ่าย\")\n- หน้า Detail เพิ่มการ highlight สีฟ้าอ่อน สำหรับพนักงานที่ใช้ ภ.ง.ด.3\n- รายงานตรวจสอบ > ส่งออก > เพิ่มการแสดงผลตัวเลข \"หัก ณ ที่จ่าย 3%\"\n- เพิ่มการพิมพ์ และ ส่งออก \"ใบหัก ณ ที่จ่าย 3%\"\n*พร้อมให้ใช้งานที่ Server 69 และ 39 แล้วครับ*', '2026-03-17 01:58:29'),
(103, '2025.8.29.323', '1. ฐานข้อมูล > สาขา\n- เพิ่มการกำหนด \"ใช้งาน ภ.ง.ด.3\"\n- เพิ่มการกำหนด \"อัตราที่ใช้ %\"\n- เพิ่มการกำหนด \"ข้อความที่ใช้รายปี\"\n2. ฐานข้อมูล > พนักงาน > ประกันสังคม\n- เพิ่มการกำหนด \"ประเภท ภ.ง.ด.1 หรือ ภ.ง.ด.3\"\n- ภ.ง.ด.3 เพิ่มการกำหนดรูปแบบการคำนวณ \"ให้ระบบคำนวณภาษีให้\" หรือ \"ไม่จ่ายภาษี\"\n3. ใบรับสมัคร > ประกันสังคม\n- เพิ่มการกำหนด \"ประเภท ภ.ง.ด.1 หรือ ภ.ง.ด.3\"\n- ภ.ง.ด.3 เพิ่มการกำหนดรูปแบบการคำนวณ \"ให้ระบบคำนวณภาษีให้\" หรือ \"ไม่จ่ายภาษี\"\n4. Payroll > รอบประจำ\n- ถ้าสาขาใช้งาน ภ.ง.ด.3 จะเพิ่มการแสดงข้อความว่า พนักงานเป็นประเภท ภ.ง.ด.1 หรือ ภ.ง.ด.3\n- เพิ่ม Column บอกว่า รายได้/รายหัก อันนี้นำไปคำนวณ ภ.ง.ด.3 ไหม\n5. Payroll > ฐานข้อมูล > รายได้/รายหัก\n- เพิ่มการกำหนดว่า รายได้/รายหัก อันนี้นำไปคำนวณ ภ.ง.ด.3 ไหม\n- หน้า List เพิ่ม Column บอกว่า รายได้/รายหัก อันนี้นำไปคำนวณ ภ.ง.ด.3 ไหม\n6. Payroll > ฐานข้อมูล > เงินเดือน\n- เพิ่มการกำหนด \"ประเภท ภ.ง.ด.1 หรือ ภ.ง.ด.3\"\n- ภ.ง.ด.3 เพิ่มการกำหนดรูปแบบการคำนวณ \"ให้ระบบคำนวณภาษีให้\" หรือ \"ไม่จ่ายภาษี\"\n7. Payroll > เงินเดือน > ประมวลเงินเดือน\n- หน้า List เพิ่ม Column \"หัก ณ ที่จ่าย 3%\"\n- หน้า Detail ปุ่ม ตัวอย่างสลิป เพิ่มการแสดงจำนวนคนที่ใช้ ภ.ง.ด.1\n- หน้า Detail ปุ่ม เตรียมนำส่งสลิปบนมือถือ เพิ่มการแสดงจำนวนคนที่ใช้ ภ.ง.ด.1\n- หน้า Detail เพิ่มปุ่ม พิมพ์ ภ.ง.ด.3 + จำนวนคนที่ใช้ ภ.ง.ด.3\n- หน้า Detail เพิ่ม Column \"หัก ณ ที่จ่าย 3%\"\n- หน้า Detail เพิ่ม Column ที่เกี่ยวกับ ภ.ง.ด.3 (\"ประเภท ภ.ง.ด\" ,\"ภาษีที่ระบบคำนวณ\" ,\"ภาษีที่ยื่น\" ,\"ภาษีค้างจ่าย\")\n- หน้า Detail เพิ่มการ highlight สีฟ้าอ่อน สำหรับพนักงานที่ใช้ ภ.ง.ด.3\n- รายงานตรวจสอบ > ส่งออก > เพิ่มการแสดงผลตัวเลข \"หัก ณ ที่จ่าย 3%\"\n- เพิ่มการพิมพ์ และ ส่งออก \"ใบหัก ณ ที่จ่าย 3%\"\n*พร้อมให้ใช้งานที่ Server 69 แล้วครับ*', '2026-03-17 01:58:29'),
(104, '2025.8.26.321', '1. ระบบตั้งค่ารหัสบัญชีตาม Task\n*พร้อมให้ใช้งานที่ Server 39 ,69 แล้วครับ*\n@Ja', '2026-03-17 01:58:29'),
(106, '2026.3.9.3211', '1. Payroll -> ประมวลเงินเดือน -> พิมพ์ ภ.ง.ด.3 / ผ่านแล้วพี่พลอย\n- เพิ่มรูปแบบรายงาน (\"ใบแสดงการจ่ายเงินโดยละเอียด แจกแจงพนักงาน เรียงตามหน่วยงาน\",\n\"ใบแสดงการจ่ายเงินโดยละเอียด สรุปรายแผนก\",\n\"ใบแสดงการจ่ายเงินโดยละเอียด สรุปรายแผนก แจกแจงหน่วยงาน\")\n2. Payroll -> รายงานสรุปการจ่ายเงินเดือนพนักงาน  / ผ่านแล้วพี่พลอย\n- เพิ่มรูปแบบรายงาน (\"แจกแจงพนักงาน เรียงตามหน่วยงาน\",\n\"สรุปรายแผนก\",\n\"สรุปรายแผนก แจกแจงหน่วยงาน\")\n3. Payroll -> เงินเดือน -> ระบบเงินยืม\n- แก้ไขให้ \"วันที่เอกสาร\" กับ \"วันที่เริ่มรอบเงินเดือนที่จะหัก\" Diff กันได้ไม่เกิน 31วัน / ก่อนแก้ \"วันที่เริ่มรอบเงินเดือนที่จะหัก\" ไม่สามารถน้อยกว่า \"วันที่เอกสารได้\'\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-19 05:08:48'),
(107, '2026.3.4.3241', '1. Payroll -> ประมวลเงินเดือน -> พิมพ์ ภ.ง.ด.3\n- แก้ไขปัญหาจำนวนแผ่น ไม่เท่ากับ data ที่ได้มา *เนื่องจาก group by taxID และเจอ taxID ค่าว่าง เลยเปลี่ยนเป็น group corid\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-19 05:08:48'),
(108, '2026.3.4.3231', '1. Payroll -> ประมวลเงินเดือน -> พิมพ์ ภ.ง.ด.3\n- แก้ไขปัญหา Error หัวข้อ \"ใบแสดงการจ่ายเงินโดยละเอียด\"\n- แก้ไขรายงาน ให้รองรับ header แบบระบุข้อความได้เอง หัวข้อ \"ใบแสดงการจ่ายเงินโดยละเอียด\"\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-19 05:08:48');
INSERT INTO `logs` (`id`, `log_version`, `log_content`, `log_date`) VALUES
(109, '2026.3.4.3231', '1. Payroll -> ประมวลเงินเดือน -> พิมพ์ ภ.ง.ด.3\n- แก้ไขปัญหา Error หัวข้อ \"ใบแสดงการจ่ายเงินโดยละเอียด\"\n- แก้ไขรายงาน ให้รองรับ header แบบระบุข้อความได้เอง หัวข้อ \"ใบแสดงการจ่ายเงินโดยละเอียด\"\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-19 05:08:48'),
(110, '2026.3.4.3221', '1. Payroll -> ระบบเงินยืม\n- ระบบป้องกัน \"วันที่เริ่มหักจากรอบเงินเดือน\" น้อยกว่า \"วันที่เอกสาร\" จะไม่แสดง Popup ถ้าเป็นเอกสารเก่า นอกจากจะไปเปลี่ยนกล่องวันที่ ถึงจะเริ่มเช็คและแจ้งเตือน\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-19 05:08:48'),
(111, '2026.3.4.3211', '1. Payroll -> ระบบเงินยืม\n- เพิ่มกล่องแสดง \"วันที่ปิดยอด\"\n- เพิ่มปุ่ม \"แก้ไขวันที่ปิดยอด\"\n- เพิ่มปุ่ม \"รายละเอียดการนำไปหักเงินเดือน\"\n- เพิ่มการตรวจสอบ จะกดปุ่มปิดยอดได้เมื่อ เอกสารเงินยืมชุดนี้ ไม่มีรายการรอคำนวณเงินเดือน ที่รอบประจำอยู่\n- เพิ่มการตรวจสอบปุ่ม (\"ยกเลิกเอกสาร\", \"บันทึก\") ถ้าถูกดึงไปรอบประจำ หรือคำนวณเงินเดือนไปแล้ว จะไม่สามารถกดได้\n- ป้องกันการกำหนด \"วันที่เริ่มหักรอบเงินเดือน\" น้อยกว่า \"วันที่เอกสาร\"\n- เพิ่มคอลัมน์ \"มูลค่า\" ในปุ่ม \"รายละเอียดการนำไปหักเงินเดือน\"\n2. Payroll -> ฐานข้อมูล -> รายได้/รายหัก -> ตั้งค่ารหัสบัญชีตาม Task\n- เพิ่มปุ่มส่งออกข้อมูล\n3. Payroll -> รอบประจำ\n- หน้าเพิ่มข้อมูลรายได้ แก้ไขปัญหา Error Field fcDayType not found กรณีพนักงานคนนั้นที่ไม่ได้นำเข้ารอบประจำ ในงวดนี้มาก่อน\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-19 05:08:48'),
(112, '2026.3.4.3211', '1. Payroll -> ระบบเงินยืม\n- เพิ่มกล่องแสดง \"วันที่ปิดยอด\"\n- เพิ่มปุ่ม \"แก้ไขวันที่ปิดยอด\"\n- เพิ่มปุ่ม \"รายละเอียดการนำไปหักเงินเดือน\"\n- เพิ่มการตรวจสอบ จะกดปุ่มปิดยอดได้เมื่อ เอกสารเงินยืมชุดนี้ ไม่มีรายการรอคำนวณเงินเดือน ที่รอบประจำอยู่\n- เพิ่มการตรวจสอบปุ่ม (\"ยกเลิกเอกสาร\", \"บันทึก\") ถ้าถูกดึงไปรอบประจำ หรือคำนวณเงินเดือนไปแล้ว จะไม่สามารถกดได้\n- ป้องกันการกำหนด \"วันที่เริ่มหักรอบเงินเดือน\" น้อยกว่า \"วันที่เอกสาร\"\n- เพิ่มคอลัมน์ \"มูลค่า\" ในปุ่ม \"รายละเอียดการนำไปหักเงินเดือน\"\n2. Payroll -> ฐานข้อมูล -> รายได้/รายหัก -> ตั้งค่ารหัสบัญชีตาม Task\n- เพิ่มปุ่มส่งออกข้อมูล\n3. Payroll -> รอบประจำ\n- หน้าเพิ่มข้อมูลรายได้ แก้ไขปัญหา Error Field fcDayType not found กรณีพนักงานคนนั้นที่ไม่ได้นำเข้ารอบประจำ ในงวดนี้มาก่อน\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-19 05:08:48'),
(113, '2026.2.26.3221', '1. ใบสมัคร / พนักงาน / Quickview  *รองรับการกำหนดแบบฟอร์ม ตามสาขา\n- เพิ่มการพิมพ์ \"ใบสมัครงาน\"\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-19 05:08:48'),
(114, '2026.2.24.3211', '1. ฝั่ง Payroll เพิ่มเมนู นำเข้ารายได้/รายหัก\n2. Payroll -> ฐานข้อมูล -> รายได้/รายหัก\n- แก้ไขหัวคอลัมน์ในตาราง จาก  \"รหัสกลุ่มรายได้/รายหัก\" เป็น \"รหัสที่ใช้เรียงในรายงาน\" และจาก \"ชื่อกลุ่มรายได้/รายหัก\" เป็น \"ชื่อคอลัมน์ที่แสดงในรายงาน\"\n- หน้าแก้ไขข้อมูลแก้ไขข้อความ จาก \"กลุ่มรายได้/รายหัก\" เป็น \"ชื่อคอลัมน์ที่แสดงในรายงาน\"\n- แก้ไขข้อความในรายงานจาก  \"รหัสกลุ่มรายได้/รายหัก\" เป็น \"รหัสที่ใช้เรียงในรายงาน\" และจาก \"ชื่อกลุ่มรายได้/รายหัก\" เป็น \"ชื่อคอลัมน์ที่แสดงในรายงาน\"\n- ปุ่มส่งออก Excel แก้ไขข้อความจาก  \"รหัสกลุ่มรายได้/รายหัก\" เป็น \"รหัสที่ใช้เรียงในรายงาน\" และจาก \"ชื่อกลุ่มรายได้/รายหัก\" เป็น \"ชื่อคอลัมน์ที่แสดงในรายงาน\"\n- แก้ไขข้อความปุ่มจาก \"ตั้งค่ากลุ่มรายได้/รายหัก\" เป็น ตั้งค่ารายงานเงินเดือน\n- ปุ่มตั้งค่ารายงานเงินเดือน แก้ไขหัวคอลัมน์ในตาราง จาก  \"รหัสกลุ่มรายได้/รายหัก\" เป็น \"รหัสที่ใช้เรียงในรายงาน\" และจาก \"ชื่อกลุ่มรายได้/รายหัก\" เป็น \"ชื่อคอลัมน์ที่แสดงในรายงาน\"\n- ปุ่มตั้งค่ารายงานเงินเดือน หน้าแก้ไขข้อมูลแก้ไขข้อความ จาก \"กลุ่มรายได้/รายหัก\" เป็น \"ชื่อคอลัมน์ที่แสดงในรายงาน\"\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-19 05:08:48'),
(115, '2026.2.24.3211', '1. ฝั่ง Payroll เพิ่มเมนู นำเข้ารายได้/รายหัก\n2. Payroll -> ฐานข้อมูล -> รายได้/รายหัก\n- แก้ไขหัวคอลัมน์ในตาราง จาก  \"รหัสกลุ่มรายได้/รายหัก\" เป็น \"รหัสที่ใช้เรียงในรายงาน\" และจาก \"ชื่อกลุ่มรายได้/รายหัก\" เป็น \"ชื่อคอลัมน์ที่แสดงในรายงาน\"\n- หน้าแก้ไขข้อมูลแก้ไขข้อความ จาก \"กลุ่มรายได้/รายหัก\" เป็น \"ชื่อคอลัมน์ที่แสดงในรายงาน\"\n- แก้ไขข้อความในรายงานจาก  \"รหัสกลุ่มรายได้/รายหัก\" เป็น \"รหัสที่ใช้เรียงในรายงาน\" และจาก \"ชื่อกลุ่มรายได้/รายหัก\" เป็น \"ชื่อคอลัมน์ที่แสดงในรายงาน\"\n- ปุ่มส่งออก Excel แก้ไขข้อความจาก  \"รหัสกลุ่มรายได้/รายหัก\" เป็น \"รหัสที่ใช้เรียงในรายงาน\" และจาก \"ชื่อกลุ่มรายได้/รายหัก\" เป็น \"ชื่อคอลัมน์ที่แสดงในรายงาน\"\n- แก้ไขข้อความปุ่มจาก \"ตั้งค่ากลุ่มรายได้/รายหัก\" เป็น ตั้งค่ารายงานเงินเดือน\n- ปุ่มตั้งค่ารายงานเงินเดือน แก้ไขหัวคอลัมน์ในตาราง จาก  \"รหัสกลุ่มรายได้/รายหัก\" เป็น \"รหัสที่ใช้เรียงในรายงาน\" และจาก \"ชื่อกลุ่มรายได้/รายหัก\" เป็น \"ชื่อคอลัมน์ที่แสดงในรายงาน\"\n- ปุ่มตั้งค่ารายงานเงินเดือน หน้าแก้ไขข้อมูลแก้ไขข้อความ จาก \"กลุ่มรายได้/รายหัก\" เป็น \"ชื่อคอลัมน์ที่แสดงในรายงาน\"\n*พร้อมให้ใช้งานที่ Server 39 แล้วครับ*', '2026-03-19 05:08:48'),
(116, '2026.2.23.3211', '1. Payroll -> ฐานข้อมูล -> รายได้/รายหัก / *ผ่านแล้วพี่จ๊ะ*\n- เพิ่มปุ่ม \"ตั้งค่ากลุ่มรายได้/รายหัก\"\n- เพิ่มคอลัมน์ (\"รหัสกลุ่มรายได้/รายหัก\", \"ชื่อกลุ่มรายได้/รายหัก\")\n- Master รายได้/รายหัก เพิ่มการกำหนด \"กลุ่มรายได้/รายหัก\"\n- รายงาน เพิ่มคอลัมน์  (\"รหัสกลุ่มรายได้/รายหัก\", \"ชื่อกลุ่มรายได้/รายหัก\")\n- ส่งออก  เพิ่มคอลัมน์  (\"รหัสกลุ่มรายได้/รายหัก\", \"ชื่อกลุ่มรายได้/รายหัก\")\n- แก้ไขปัญหา กดบันทึก เงื่อนไข ภงด.3 ไม่เหมือนกับ ภาษี แล้วขึ้นให้ confirm บันทึก ทั้งๆที่บริษัทไม่ได้ใช้ ภงด.3\n2. Payroll -> รอบประจำ -> ตรวจสอบเงินเดือน / *ผ่านแล้วพี่จ๊ะ*\n- เพิ่มคอลัมน์ \"ชื่อที่แสดงในรายงาน\" ของหัวข้อ \"สรุปตามพนักงาน ทุกคนในงวดนี้\"\n3. Payroll -> รายงานข้อ 11 สรุปการจ่ายเงินเดือนพนักงาน / *ผ่านแล้วพี่จ๊ะ*\n- แก้ไขรายงาน ให้รองรับ header แบบระบุข้อความได้เอง\n4. Payroll -> ประมวลเงินเดือน -> รายงานตรวจสอบ / *ผ่านแล้วพี่จ๊ะ*\n- เพิ่มรูปแบบรายงาน (\"สรุปรายแผนก\", \"สรุปรายแผนก แจกแจงหน่วยงาน\") และของเดิมคือ \"แจกแจงพนักงาน เรียงตามหน่วยงาน\"\n- แก้ไขรายงาน ให้รองรับ header แบบระบุข้อความได้เอง\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-19 05:08:48'),
(117, '2026.2.21.3211', '', '2026-03-19 05:08:48'),
(118, '2026.2.21.641', '1. รายงานข้อ 31 หน่วยงาน / *ผ่านแล้ว พี่พลอย*\n- เพิ่มหัวข้อ \"สิทธิการลา\"\n2. ระบบบัญชี แก้ไขปัญหาเพิ่ม book ใหม่แล้วไม่สามารถ save ข้อมูลได้ ขึ้น book ถูกล็อค / *ผ่านแล้ว พี่พลอย*\n- เมนู PR ใบขอสั่งซื้อ\n- เมนู PO ใบสั่งซื้อ\n- เมนู PA ใบรับเข้า\n- เมนู TR ใบโอนย้าย\n- เมนู IP ใบเบิก\n- เมนู RR ใบรับคืน\n- เมนู SA ขายสด\n- เมนู SI ขายเชื่อ\n3. Payroll -> ระบบเบิกเงิน -> สแปร์นอกบริษัท -> ปุ่ม ดูรายชื่อสแปร์นอก / *ผ่านแล้ว พี่เต*\n- เพิ่มปุ่ม \"นำเข้าปรับปรุงข้อมูล\" เพื่อแก้ไขข้อมูล (\"บัญชีจ่ายเงินเดือน\", \"บัญชีรับเงินเดือน\", \"เลขที่บัญชีรับเงินเดือน\") ของสแปร์นอก\n4. อนุมัติ OT -> พิมพ์ / *ผ่านแล้ว เสธกอล์ฟ*\n- แก้ไขปัญหาชื่อพนักงานแสดงไม่ครบ\n5. ระบบบัญชี -> รายงานสรุปการเบิกหน่วยงาน\n- แก้ไขมูลค่าให้แสดงเป็น มูลค่าเฉลี่ยจากการซื้อมา *ก่อนหน้าใช้มูลค่าคงที่จากตัวสินค้า\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-19 05:08:48'),
(119, '2026.2.19.3211', '1. Payroll => รายงานกองทุนสำรองเลี้ยงชีพ\n- ส่งออกรายละเอียด รองรับการส่งออกรูปแบบใหม่ TISCO\n- เพิ่มปุ่ม \"ส่งออก TextFile\"\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-19 05:08:48'),
(120, '2026.2.16.3211', '1. Payroll -> ระบบเบิกเงิน -> สแปร์นอกบริษัท\n- แก้ไขปัญหา กดเพิ่มฐานข้อมูลสแปร์ เสร็จแล้วเอารายชื่อใหม่ไปใส่ในบรรทัดแรกเสมอ\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*\n*ไม่อัพเวอร์ชั่น ปรับ SQL : 2026.2.14.1*\n1. OT BackOffice APP\n- แก้ไขปัญหา อนุมัติ OT หักเวลาพักหลายลำดับแล้วเวลาหักเกิน 1ชม.\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*\n*ไม่อัพเวอร์ชั่น : 2026.2.13.1*\n1. Dashboard Workforce => ค้างตรวจ Workforce\n- เพิ่มสรุป \"ลงเวลาค้างตรวจ\"\n- เพิ่มการดูข้อมูลแต่ละหน่วยงานมีการลงเวลา แต่ยังไม่ตรวจ WF กี่รายการ\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-19 05:08:48'),
(121, '2026.2.13.3211', '', '2026-03-19 05:08:48'),
(122, '2026.2.13.641', '1. แก้ไขเวลา/กะ / *ผ่านแล้วตั้ม*\n- ปุ่มตกลง แก้ไขการส่งชื่อผู้อนุมัติเป็นคนที่ทำรายการ *จากของเดิมเป็นผู้ที่มีสิทธิ์\n2. รออนุมัติ => ลืมลงเวลา / *ผ่านแล้วตั้ม*\n- แก้ไขปัญหา คอลัมน์ \"ผู้อนุมัติ\" ไม่แสดงข้อมูล\n- เพิ่มปุ่ม \"ส่งออก\"\n- แก้ไขปุ่มอนุมัติเป็นสีเขียว\n- แก้ไขปุ่มไม่อนุมัติเป็นสีแดง\n3. รายงานข้อ 39 ตรวจสอบพนักงานที่เข้า - ออกระหว่างงวด\n- เพิ่มการ ดูข้อมูล \"แบบละเอียด\"\n- แบบละเอียดเพิ่มประเภท \"ปฎิบัติงานอยู่\"\n4. รออนุมัติ => สลับ/เพิ่มวันหยุด\n- เพิ่มปุ่ม \"ส่งออก\"\n- แก้ไขปุ่มอนุมัติเป็นสีเขียว\n- แก้ไขปุ่มไม่อนุมัติเป็นสีแดง\n5. ตารางค่าแรง => ลางานแทน / *ผ่านแล้วพี่จ๊ะ*\n- แก้ไขปัญหาถ้ากำหนด \"ไม่แสดงประเภทการลาบนมือถือ\" แล้วไม่โหลดมาให้เลือก\n6. ตารางลงเวลา => ลางานแทน / *ผ่านแล้วพี่จ๊ะ*\n- แก้ไขปัญหาถ้ากำหนด \"ไม่แสดงประเภทการลาบนมือถือ\" แล้วไม่โหลดมาให้เลือก\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-19 05:08:48'),
(123, '2026.2.12.3221', '1. หน่วยงาน\n- เพิ่มการกำหนด \"อนุมัติให้ตรวจ WF เกินได้หลังปรับปรุงเวลา\"\n2. แก้ไขหน่วยงานเป็น Lot\n- เพิ่มการกำหนด \"อนุมัติให้ตรวจ WF เกินได้หลังปรับปรุงเวลา\"\n3. สร้างหน่วยงานใหม่ คัดลอกจากต้นแบบ\n- เพิ่มการ Copy \"อนุมัติให้ตรวจ WF เกินได้หลังปรับปรุงเวลา\"\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-19 05:08:48'),
(124, '2026.2.12.3211', '1. OT BackOffice APP / *ผ่านแล้ว พี่จ๊ะ*\n- เพิ่มการระบุว่ารายการนี้ \"หักเวลาพัก 1ชม. หรือไม่\"\n2. บันทึก OT BackOffice / *ผ่านแล้ว พี่จ๊ะ*\n- รายการที่อนุมัติแล้ว เพิ่มการแก้ไขข้อมูล หรือเปลี่ยนเป็นไม่อนุมัติได้\n- รายการที่อนุมัติแล้วเปลี่ยนเป็นไม่อนุมัติ จะไปยกเลิก OT JOB\n- เพิ่มการระบุว่ารายการนี้ หักเวลาพัก 1ชม. หรือไม่\n- เพิ่มคอลัมน์ \"หักเวลาพัก\"\n- แก้ไขรายงาน ให้แสดงชั่วโมง OT หักเวลาพัก หัวข้อ (\"เรียงตามวัน แยกหน้า\", \"เรียงตามพนักงาน แยกหน้า\")\n- แก้ไขรายงาน Footer ให้แสดงชั่วโมง OT ฐาน 60\n- ส่งออกรูปแบบ PDF แก้ไขให้แสดงชั่วโมง OT หักเวลาพัก หัวข้อ (\"เรียงตามวัน แยกหน้า\", \"เรียงตามพนักงาน แยกหน้า\")\n- ส่งออกรูปแบบ PDF Footer แก้ไขให้แสดงชั่วโมง OT ฐาน 60\n- ส่งออก เพิ่มคอลัมน์ \"หักเวลาพัก\"\n3. บันทึก OT JOB / *ผ่านแล้ว พี่จ๊ะ*\n- ยกเลิก ถ้ารายการนี้มาจาก OT BackOffice จะกลับไปยกเลิก OT Back Office ให้ด้วย\n4. นำเข้าสิทธิการลาหน่วยงาน / *ผ่านแล้ว พี่ปอ*\n- เพิ่มการนำเข้า (\"เพศ\", \"อายุงาน\")\n- เพิ่มตัวอย่างการ ระบุข้อมูลในไฟล์ template 1 บรรทัด\n- เพิ่ม sheet ฐานข้อมูลประเภทการลา ของปีที่เลือก\n5. สแปร์นอกบริษัท -> ข้อมูลพนักงาน ในตาราง / *ผ่านแล้ว พี่กอล์ฟ*\n- เพิ่มการ upload แก้ไขรูปภาพ (\"บัตรปชช. หน้างาน\", \"ใบลงเวลา\")\n6. หน่วยงาน -> ประเภทการลา / *ผ่านแล้ว พี่ปอ*\n- เพิ่มการระบุ เพศ และ อายุงาน ที่สามารถลาประเภทนี้ได้\n- ตอนเพิ่มประเภทการลา โหลดข้อมูลมาเฉพาะประเภทการลาของปีที่เลือก\n7. ตารางค่าแรง -> ลางานแทน / *ผ่านแล้ว พี่จ๊ะ*\n- โหลดประเภทการลา รองรับเงื่อนไข ระบุเพศ และอายุงาน\n- เพิ่มการแสดง สิทธิการลาทั้งหมด และสิทธิคงเหลือ\n8. ตารางลงเวลา -> ลางานแทน / *ผ่านแล้ว พี่จ๊ะ*\n- โหลดประเภทการลา รองรับเงื่อนไข ระบุเพศ และอายุงาน\n- เพิ่มการแสดง สิทธิการลาทั้งหมด และสิทธิคงเหลือ\n9. ระบบบัญชี -> รายงาน -> การเคลื่อนไหวสินค้า -> หัวข้อ แสดงต้นทุน FIFO\n- แก้ไขปัญหา ไม่แสดงข้อมูลเฉพาะคลัง/ที่ตั้ง ที่เลือก\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-19 05:08:48'),
(125, '2026.2.6.641', '1. รายงานข้อ 1\n- ปุ่มส่งออก แก้ไขปัญหาข้อมูลแสดงไม่ถูกต้อง หัวข้อ \"ดูข้อมูลพนักงานรายเดือน ที่ไม่ได้ลงเวลา\"\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-19 05:08:48'),
(126, '2026.2.5.3211', '1. เพิ่มเมนู ปรับปรุงข้อมูลพนักงาน -> \"ปรับปรุง รพ. ประกันสังคม\"\n2. เพิ่มเมนู ปรับปรุงข้อมูลพนักงาน -> \"ปรับปรุง วันที่แจ้งเข้า ประกันสังคม\"\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-19 05:08:48'),
(127, '2026.4.2.3231', '1. ฐานข้อมูล -> สาขา\n- เพิ่มการกำหนด \"เปิดการแก้ไขมูลค่ารายได้ ที่นำเข้ารอบประจำ\"\n2. Payroll -> รอบประจำ\n- เพิ่มการเช็คสิทธิ์ ที่สาขา สำหรับคีย์ลัด Ctrl + F10 เพื่อแก้ไขมูลค่าสำหรับรายการที่ import แล้วแก้ไม่ได้\n3. Payroll -> ฐานข้อมูล -> รายได้/รายหัก\n- ปุ่มส่งออก แก้ไขให้แสดง คอลัมน์ ตามที่มีตาราง และเพิ่มคอลัมน์ (\"วันที่สร้าง\", \"ผู้สร้าง\", \"วันที่แก้ไขล่าสุด\", \"ผู้แก้ไขล่าสุด\") นอกเหนือจากตาราง\n- เพิ่มการ confirm ตอนกดบันทึก ถ้า ภาษี และ ภ.ง.ด3 ตั้งค่าไม่เหมือนกัน และเก็บ Log การยืนยัน\n4. หน่วยงาน -> ประเภทการลา\n- Default ปีปัจจุบัน\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-19 05:08:48'),
(128, '2026.4.2.3221', '1. หน้าหลัก ปรับปรุงประสิทธิภาพลดการที่ client call to server / *คาดว่า server จะได้รับภาระน้อยลง*\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-19 05:08:48'),
(129, '2026.4.2.3211', '1. โหลดรอบเงินเดือนย้อนหลัง 7 เดือน\n- ตารางค่าแรง\n- ตารางค่าแรง -> ไฟล์ตรวจสอบ\n- ต้นทุนหน่วยงาน\n- ตารางลงเวลา\n- ตารางลงเวลา -> ไฟล์ตรวจสอบ\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-19 05:08:48'),
(130, '2026.2.2.3211', '1. ทำให้โปรแกรม 39 เทียบเท่ากับ 69\n2. รายงานฝั่งลงเวลา\n- แก้ไขหลักการทำงาน เพื่อป้องกันการค้าง / *user ไม่เห็นผลต่าง*\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-19 05:08:48'),
(131, '2026.2.2.3211', '1. อนุมัติ OT BackOffice -> พิมพ์\n- เพิ่มปุ่มส่งออก Excel รูปแบบที่นำไป Filter, Sort ได้ หัวข้อ (\"เรียงตามวัน แยกหน้า\", \"เรียงตามพนักงาน แยกหน้า\")\n2. เพิ่มหน่วยงาน โดยคัดลอกจากหน่วยงานต้นแบบ\n- ยกเลิกการคัดลอก (\"cost\", \"job\", \"task\")\n*พร้อมให้ใช้งานที่ Server 69 แล้วครับ*', '2026-03-19 05:08:48'),
(132, '2026.1.29.3221', '1. Payroll -> ประมวลเงินเดือน\n- ปุ่ม พิมพ์ ภ.ง.ด.3 เพิ่มหัวข้อ \"ใบแสดงการจ่ายเงินโดยละเอียด\"\n2. Payroll -> รอบประจำ -> ตรวจสอบเงินเดือน\n- เพิ่มการเก็บไฟล์ Export ไว้ที่ Server\n*พร้อมให้ใช้งานที่ Server 69 แล้วครับ*', '2026-03-19 05:08:48'),
(133, '2026.1.26.3231', '1. อนุมัติลางาน Admin\n- เพิ่มปุ่ม \"ส่งออกข้อมูล\" ตามข้อมูลใน Grid\n*พร้อมให้ใช้งานที่ Server 69 แล้วครับ*', '2026-03-19 05:08:48'),
(134, '2026.1.26.3221', '1. อนุมัติลางาน\n- เพิ่มปุ่ม \"ส่งออกข้อมูล\" ตามข้อมูลใน Grid\n*พร้อมให้ใช้งานที่ Server 69 แล้วครับ*', '2026-03-19 05:08:48'),
(135, '2026.1.26.3211', '1. Payroll -> รอบประจำ\n- เพิ่มปุ่ม \"คำนวณ ปกส. / ภ.ง.ด.3\"\n- เพิ่มคีย์ลัด แก้ไขมูลค่าสำหรับรายการที่ import แล้วแก้ไม่ได้ *โดยกด Ctrl + F10 ก็จะแก้ไขได้*\n- ส่งออก WorkForce เพิ่มหัวข้อ \"11.1 หักเงินพนักงานลางานไม่จ่ายเงิน , ขาดงาน (รายเดือน) เฉพาะคนที่บังคับลงเวลา\"\n2. ตารางค่าแรง -> ไฟล์ตรวจสอบ\n- เพิ่มหัวข้อ \"11.1 หักเงินพนักงานลางานไม่จ่ายเงิน , ขาดงาน (รายเดือน) เฉพาะคนที่บังคับลงเวลา\"\n3. หน่วยงาน -> นโยบายการจ่าย\n- เพิ่มเบี้ยขยัน Default กลับก่อน จ่ายเงิน\n*พร้อมให้ใช้งานที่ Server 69 แล้วครับ*', '2026-03-19 05:08:48'),
(136, '2026.1.21.3211', '1. Payroll -> ประมวลเงินเดือน -> รายงานตรวจสอบ -> ปุ่มส่งออก\n- แก้ไขปัญหา Error\n2. Workforce -> จัดการ Admin\n- เพิ่ม Combobox เงื่อนไขการตรวจ (\"1.มีการลงเวลาเข้า หรือออก\", \"2.ต้องลงเวลาเข้า - ออกสมบูรณ์\")\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*\n*ไม่อัพเวอร์ชั่น ปรับ SQL : 2026.1.21.1*\n1. PA ใบรับเข้า\n- แก้ไขปัญหาพิมพ์แล้ว Error\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-19 05:08:48'),
(137, '2026.1.19.3211', '1. อนุมัติลางาน\n- แก้ไขปัญหา ดูรูปแนบไม่ได้ ถ้าติ๊ก \"แสดงเฉพาะใบลาที่มีสิทธิ์\"\n- ป้องกันการ Copy Path รูปไปเปิดใน browser\n*พร้อมให้ใช้งานที่ Server 39 แล้วครับ*', '2026-03-19 05:08:48'),
(138, '2026.1.16.3221', '1. เมนู รายงานฝั่ง Time แก้ไขการทำงานให้แยกกันใช้ประสิทธิภาพของ Hardware ไม่ใช้ร่วมกัน\n2. หน้าหลัก เพิ่มการแสดง \"รหัสบริษัท\"\n*พร้อมให้ใช้งานที่ Server 39 แล้วครับ*', '2026-03-19 05:08:48'),
(139, '2026.1.15.3231', '1. หน่วยงาน\n- รัศมีลงเวลา รองรับการกำหนดน้อยสุด 50 เมตร *ก่อนแก้กำหนดได้น้อยสุด 200เมตร\n- ถ้ากำหนดรัศมีลงเวลา น้อยกว่า 200 จะขึ้น popup ให้ confirm ว่าต้องการบันทึกจริงๆ\n2. หน่วยงาน -> แผนที่หน่วยงาน และพนักงานเข้างาน\n- แก้ไขปัญหา Error\n- แก้ไขกล่องเลือก วันที่เริ่มต้น - สิ้นสุด สลับกัน\n3. ตารางค่าแรง แก้ไขให้ลงเวลาก่อนวันที่เริ่มงานไม่ได้ / *ผ่านแล้ว จ่าเต*\n- ปุ่มลงเวลาแทน และตรวจ WF Auto\n- Tab ลงเวลาและตรวจ WorkForce Auto\n4. อนุมัติลางาน / *ผ่านแล้ว พี่กอล์ฟ*\n- แก้ไขปัญหากดดูรูปภาพ และไปกดติ๊ก select row ข้างหน้าเพื่อจะอนุมัติ แต่กลับแสดงรูปภาพที่แนบมา\n5. อนุมัติลางาน Admin / *ผ่านแล้ว พี่กอล์ฟ*\n- แก้ไขปัญหากดดูรูปภาพ และไปกดติ๊ก select row ข้างหน้าเพื่อจะอนุมัติ แต่กลับแสดงรูปภาพที่แนบมา\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-19 05:08:48'),
(140, '2026.1.12.3211', '1. อนุมัติ OT -> ปุ่มพิมพ์\n- เพิ่มการ Export Excel รูปแบบเหมือน PDF หัวข้อ (\"เรียงตามวัน แยกหน้า\", \"เรียงตามพนักงาน แยกหน้า\")\n2. บันทึก OT BackOffice -> ปุ่มพิมพ์\n- เพิ่มรูปแบบ Report (\"เรียงตามวัน แยกหน้า\", \"เรียงตามพนักงาน\") และของเดิมคือ \"เรียงตามหน่วยงาน / Cost/Job/Task\"\n- เพิ่มการ Export Excel รูปแบบเหมือน PDF หัวข้อ (\"เรียงตามวัน แยกหน้า\", \"เรียงตามพนักงาน แยกหน้า\")\n- หัวข้อ \"เรียงตามหน่วยงาน / Cost/Job/Task\" เพิ่ม Footer สรุปชั่วโมงโอที และมูลค่า\n*พร้อมให้ใช้งานที่ Server 69 แล้วครับ*', '2026-03-19 05:08:48'),
(141, '2026.1.6.3211', '1. ทำให้โปรแกรม Server 39 เทียบเท่ากับ 69 แล้วครับ', '2026-03-19 05:08:48'),
(142, '2026.1.6.3211', '1. อนุมัติ OT -> ปุ่มพิมพ์\n- เพิ่มรูปแบบ Report (\"เรียงตามวัน แยกหน้า\", \"เรียงตามพนักงาน\") และของเดิมคือ \"เรียงตามวัน ไม่แยกหน้า\"\n2. Payroll -> Budget vs Salary\n- ในตาราง เพิ่มคอลัมน์ \"มูลค่าที่ จ่ายสแปร์นอก\"\n- ปุ่มส่งออก เพิ่มคอลัมน์ \"มูลค่าที่ จ่ายสแปร์นอก\"\n3. Payroll -> รอบประจำ\n- แก้ไขปัญหา กดปุ่มแก้ไขแล้วไม่แสดงข้อมูล แต่ดับเบิ้ลคลิ๊กแล้วมีข้อมูล\n*พร้อมให้ใช้งานที่ Server 69 แล้วครับ*', '2026-03-19 05:08:48'),
(143, '2026.1.5.1', '1. ตั้งค่า Password Slip บน APP\n- รองรับการตั้งค่า *ตามสาขา*\n*พร้อมให้ใช้งานที่ Server 69 และ 39 แล้วครับ*\nhttp://entwebapp.dailyworkapp.com:8077 *-- 39*\nhttp://webapp.dailyworkapp.com:8077 *-- 69*', '2026-03-19 05:08:48'),
(144, '2026.1.5.3211', '1. Dashboard -> ประสิทธิภาพการใช้กำลังพล\n- ส่งออกหัวข้อ \"พนักงานที่ลงชื่อเข้าปฏิบัติงาน ไม่ยืนยันเข้าจุด\" Sheet Pivot เพิ่มข้อความแสดงบอก วันที่ของข้อมูลที่ Export\n2. อนุมัติลางาน\n- เพิ่มการ แนบรูปภาพการลา หรือแนบเพื่อแก้ไขรูปการลา พร้อมเก็บ Log การแก้ไข\n3. อนุมัติลางาน Admin\n- เพิ่มการ แนบรูปภาพการลา หรือแนบเพื่อแก้ไขรูปการลา พร้อมเก็บ Log การแก้ไข\n4. หน่วยงาน -> ปุ่มส่งออก\n- เพิ่มคอลัมน์ (\"ลงเวลาครั้งแรก\", \"ลงเวลาล่าสุด\", \"ลงเวลารวม(ครั้ง)\", \"สแกน QRCode เข้าจุดครั้งแรก\", \"สแกน QRCode เข้าจุดล่าสุด\", \"สแกน QRCode รวม(ครั้ง)\" )\n*พร้อมให้ใช้งานที่ Server 69 แล้วครับ*', '2026-03-19 05:08:48'),
(145, '2025.12.25.3221', '1. Dashboard ประสิทธิภาพการใช้กำลังพล\n- หัวข้อ \"พนักงานที่ลงชื่อเข้าปฏิบัติงาน\" ปุ่มส่งออก เพิ่ม Sheet Pivot รายชื่อพนักงานที่ไม่สแกนเข้าจุด และอยู่ภายใต้หัวหน้าชื่ออะไร พร้อมเบอร์โทร เพื่อโทรติดตามการสแกนเข้าจุด\n- หัวข้อ \"พนักงานในระบบ ไม่ลงเวลาทำงานต่อเนื่อง เกินกว่า 3วันทำงาน\" เพิ่มคอลัมน์ (\"วันที่ข้อมูล\", \"จำนวนวันที่ไม่ลงเวลา\")\n- หัวข้อ \"สแปร์โซนที่มีในระบบ ไม่ลงเวลาทำงานต่อเนื่อง เกินกว่า 3วันทำงาน\" เพิ่มคอลัมน์ (\"วันที่ข้อมูล\", \"จำนวนวันที่ไม่ลงเวลา\")\n2. รายงานข้อ 8\n- เพิ่มการ Filter ข้อมูลตามหน่วยงานเริ่มต้น - สิ้นสุด\n- เพิ่มหัวข้อ \"ผู้อนุมัติ ลางาน/ปรับปรุงเวลา/สลับวันหยุด\"\n- เพิ่มหัวข้อ \"ผู้อนุมัติโอที\"\n- เพิ่มหัวข้อ \"วันหยุดประจำสัปดาห์/กลุ่มวันหยุดนักขัตฯ\"\n*พร้อมให้ใช้งานที่ Server 69 แล้วครับ*\n*ไม่อัพเวอร์ชั่น : 2025.12.25.1*\n1. ใบยืนยันค่าแรง\n- รองรับการแสดง/ไม่แสดง คอลัมน์ จำนวน\n*พร้อมให้ใช้งานที่ Server 69 แล้วครับ*', '2026-03-19 05:08:48'),
(146, '2025.12.22.3211', '1. รายงานข้อ 7\n- หัวข้อ \"ดูอายุงาน\" ปุ่มส่งออก แก้ไขชื่อพนักงานแสดงผิด\n*พร้อมให้ใช้งานที่ Server 69 แล้วครับ*', '2026-03-19 05:08:48'),
(147, '2025.12.20.3211', '1. บันทึก OT BackOffice\n- ปรับกล่องเลือกเรทโอที / ประเภทงาน ให้เหมือนบน APP\n*พร้อมให้ใช้งานที่ Server 69 แล้วครับ*\n*ไม่อัพเวอร์ชั่น : 2025.12.19.2*\n1. ใบยืนยันค่าแรง\n- ปุ่มยืนยันค่าแรงไม่แสดงผล\n*พร้อมให้ใช้งานที่ Server 69 และ 39 แล้วครับ*\n*ไม่อัพเวอร์ชั่น : 2025.12.19.1*\n1. ใบยืนยันค่าแรง\n- แก้ไขปัญหา บรรทัดรวมเงินได้ แสดงซ้ำหลายอัน\n*พร้อมให้ใช้งานที่ Server 69 และ 39 แล้วครับ*', '2026-03-19 05:08:48'),
(148, '2025.12.18.3221', '1. หน่วยงาน\n- คัดลอกหน่วยงานจากต้นแบบ เพิ่มการป้องกันชื่อหน่วยงานซ้ำกับในระบบ\n- คัดลอกหน่วยงานจากต้นแบบ เพิ่มการรับ error result จาก store\n- ปุ่มบันทึกหน่วยงาน เพิ่มการป้องกันชื่อหน่วยงานซ้ำกับในระบบ\n2. บันทึก OT BackOffice\n- ปรับกล่องเลือกเรทโอที / ประเภทงาน ให้เหมือนบน APP\n*พร้อมให้ใช้งานที่ Server 69 แล้วครับ*\n*ไม่อัพเวอร์ชั่น : 2025.12.18.1*\n1. ใบยืนยันค่าแรง\n- ป้องกันการแปลภาษาจาก Browser\n*พร้อมให้ใช้งานที่ Server 69 และ 39 แล้วครับ*', '2026-03-19 05:08:48'),
(149, '2025.12.18.1', '1. ใบแจ้งหนี้รอตรวจสอบ\n- เพิ่มการกล่องเลือก (เดือน/ปี ,สถานะ, ค้นหา) เพื่อ Filter ข้อมูล\n*พร้อมให้ใช้งานที่ Server 69 แล้วครับ*', '2026-03-19 05:08:48'),
(150, '2025.12.16.3231', '1. แก้ไข UI/UX หน้าหลัก\n- เปลี่ยนรูปภาพ\n- เพิ่มข้อความอธิบาย ในแต่ละหัวข้อ\n- แก้ไขการเรียงลำดับหัวข้อ\n*พร้อมให้ใช้งานที่ Server 69 แล้วครับ*', '2026-03-19 05:08:48'),
(151, '2025.12.16.3221', '1. ตารางค่าแรง -> หน้าตารางลงเวลา 30วัน รายบุคคล\n- ตอน ตรวจ/ยกเลิก WF ถ้าหน่วยงานไม่ได้เปิด \"หัวหน้าลงเวลา และตรวจ WF แทน\" จะแสดง popup บอก / *ก่อนแก้ กดไปแล้วไม่ทำงาน และไม่มีอะไรบอก*\n2. ระบบบัญชี แก้ไขปัญหา แสดงข้อมูลผิดว่าเอกสารถูก Lock\n- SI ขายเชื่อ\n- SA ขายสด\n- PA ใบรับเข้า\n3. รายงานข้อ 2\n- หัวข้อ ข้อมูล Workforce -> แยกตามวัน ตรวจตามสัญญา เพิ่มการส่งออก รูปแบบเหมือน PDF\n*พร้อมให้ใช้งานที่ Server 69 และ 39 แล้วครับ*', '2026-03-19 05:08:48'),
(152, '2025.12.13.3211', '1. Dashboard -> ประสิทธิภาพการใช้กำลังพล\n- หัวข้อ \"ไม่กำหนดวันหยุด/ลางาน/พักงาน/ยังไม่ถึงเวลาเข้างาน\" เพิ่มคอลัมน์ (ชื่อหัวหน้าเขต, เบอรโทรหัวหน้าเขต, เบอร์โทรพนักงาน, วันที่ลงเวลาล่าสุด, กะที่ลงเวลาล่าสุด)\n- หัวข้อ \"ไม่ลงเวลาทำงานต่อเนื่องเกินกว่า 3วันทำงาน\" เพิ่มคอลัมน์ (ชื่อหัวหน้าเขต, เบอรโทรหัวหน้าเขต, เบอร์โทรพนักงาน, วันที่ลงเวลาล่าสุด, กะที่ลงเวลาล่าสุด)\n- หัวข้อ \"พนักงานลงงาน ขาด สัญญา\" เพิ่มคอลัมน์ (สแปร์นอกรออนุมัติ)\n*พร้อมให้ใช้งานที่ Server 69 และ 39 แล้วครับ*', '2026-03-19 05:08:48'),
(153, '2025.12.11.3211', '1. Dashboard -> ประสิทธิภาพการใช้กำลังพล\n- แก้ไขการเลือกเขตบริหาร ให้รองรับการเลือกแบบ 1 / 3 / 5 ไม่ใช่เริ่มต้น - สิ้นสุด\n2. เพิ่มเมนู ปรับปรุงข้อมูลพนักงาน -> ปรับปรุงใบอนุญาตการทำงาน\n*พร้อมให้ใช้งานที่ Server 69 และ 39 แล้วครับ*', '2026-03-19 05:08:48'),
(154, '2025.12.10.3221', '1. เก็บ Log ตอน Login Web และเลือกสาขา\n2. ฐานข้อมูล -> สาขา\n- เพิ่มการกำหนดที่อยู่สาขาเป็นภาษาอังกฤษ\n- ปรับการกำหนดที่อยู่เหมือนหน้าจอตั้งค่าบริษัท\n- ถ้าลำดับที่สาขา = \"00000\" ระบบจะเปลี่ยนที่อยู่ให้ตรงกับที่อยู่ของบริษัท Auto\n3. Dashboard -> ประสิทธิภาพ การใช้กำลังพล / พี่ปอ ผ่านแล้ว\n- เพิ่มการดูข้อมูลตามเขตบริหาร\n- ส่งออก หัวข้อ พนักงานที่ลงชื่อเข้าปฏิบัติงาน เพิ่มคอลัมน์ (\"รหัสหัวหน้าหน่วยงานเข้างาน\", \"ชื่อหัวหน้าหน่วยงานเข้างาน\", \"เบอร์โทรหัวหน้าหน่วยงานเข้างาน\", \"สแกน QRCode\")\n- ส่งออก หัวข้อ พนักงานลงงาน ขาด สัญญา เพิ่มคอลัมน์ (\"รหัสหัวหน้าหน่วยงาน\", \"ชื่อหัวหน้าหน่วยงาน\", \"เบอร์โทรหัวหน้าหน่วยงาน\")\n4. เพิ่มการเช็คสิทธิการเข้าใช้งาน / พี่ปอ ผ่านแล้ว\n- Dashboard Workforce\n- Dashboard Manwork\n- Dashboard AI Scan Site\n- Dashboard ประสิทธิภาพการใช้กำลังพล\n- Dashboard พนักงานเข้าออกระหว่างเดือน\n- Dashboard สรุปกำลังพลตามสัญญา\n5. ระบบบัญชี -> ฐานข้อมูล -> ประเภทสินค้า  / พี่ปอ ผ่านแล้ว\n- เพิ่มการกำหนด สถานะใช้งาน / ไม่ใช้งาน\n- เพิ่มการแสดงผล สถานะใช้งาน / ไม่ใช้งาน\n6. ระบบบัญชี -> ฐานข้อมูล -> สินค้า / พี่ปอ ผ่านแล้ว\n- กล่องประเภทสินค้า Load มาเฉพาะประเภทสินค้าที่ใช้งาน\n7. ระบบบัญชี -> รายงาน / พี่ปอ ผ่านแล้ว\n- สินค้าคงเหลือ กล่องประเภทสินค้า Load มาเฉพาะประเภทสินค้าที่ใช้งาน\n- การซื้อแยกตามประเภทสินค้า กล่องประเภทสินค้า Load มาเฉพาะประเภทสินค้าที่ใช้งาน\n*หมายเหตุ รายงานที่เกี่ยวข้อง*\n- รายงาน (07) เงินสมทบประกันสังคม สปส. 1-10 (ส่วนที่ 1-2) ต้องการให้แสดงที่อยู่ของสาขา\n- รายงาน (12) กองทุนเงินทดแทน กท. 20 ก ต้องการให้แสดงที่อยู่ของสาขา\n- รายงาน (15) ภงด.1ก นำส่งประจำปี ต้องการให้แสดงที่อยู่ของสาขา\n- รายงาน (17) ภงด.1 นำส่งประจำเดือน (แบบยื่น) ต้องการให้แสดงที่อยู่ของสาขา\n- รายงาน (18) ภงด.1 นำส่งประจำเดือน (ใบแนบ) ต้องการให้แสดงที่อยู่ของสาขา\n- รายงาน (24) หนังสือรับรองการหักภาษีณ ทีจ่าย(50 ทวิ) ต้องการให้แสดงที่อยู่ของสาขา\n- ตัวอย่าง Slip\n- Gen Slip\n- Gen รายบุคคล\n*พร้อมให้ใช้งานที่ Server 69 และ 39 แล้วครับ*\n1. OT Backoffice บน APP\n- ชื่อผู้ขออนุมัติ ถ้าข้อความยาวเกินให้แสดงเป็น 2 บรรทัดแทน\n- หน้าจออนุมัติโอที แก้ไขปัญหาเลือกปีย้อนหลัง แล้ว error\n- หน้าจอประวัติการขออนุมัติโอที แก้ไขปัญหาเลือกปีย้อนหลัง แล้ว error\n*พร้อมให้ใช้งานที่ Server 69, 39 แล้วครับ*', '2026-03-19 05:08:48'),
(155, '2025.12.5.3221', '1. Quickview / พนักงาน / ใบสมัคร\n- แก้ไขปัญหา กดเพิ่มกลุ่มผู้อนุมัติ OT BackOffice -> กดปิด แล้วข้อเดิมหายไปต้องเลือกใหม่\n- แก้ไขปัญหา กดเพิ่มฝ่าย -> กดปิด แล้วข้อเดิมหายไปต้องเลือกใหม่\n- แก้ไขปัญหา กดเพิ่มแผนก -> กดปิด แล้วข้อเดิมหายไปต้องเลือกใหม่\n2. ตารางลงเวลา -> ไฟล์ตรวจสอบ\n- เพิ่มหัวข้อ \"9. หักเงินเบิกล่วงหน้า\"\n3. ฐานข้อมูล -> ผู้อนุมัติ OT Backoffice\n- แก้ไขปัญหา tab caption แสดงข้อมูลผิด\n*พร้อมให้ใช้งานที่ Server 69, 39 แล้วครับ*', '2026-03-19 05:08:48'),
(156, '2025.11.25.3211', '1. Dashboard -> ประสิทธิภาพ การใช้กำลังพล -> พนักงานเข้าออกระหว่างเดือน\n- เพิ่มการ Export Excel ทุกหัวข้อ\n2. Dashboard -> Workforce\n- เพิ่มปุ่ม \"ค้างตรวจ Workforce\" *จะแสดง dashboard ค้างตรวจ WF ที่แสดงอยู่บนมือถือ\n3. หน่วยงาน -> ปุ่มส่งออก\n- เพิ่มคอลัมน์ (\"รัศมีลงเวลา\", \"รัศมีบันทึกกิจกรรม\", \"รัศมีสแกนเข้าจุด\", \"ประเภทหน่วยงาน\", \"ระบบสลับนักขัตฯ Auto เมื่อตรงกับวันหยุดประจำสัปดาห์\", \"ระบบใส่วันหยุด Auto ต่อรอบเงินเดือน\", \"เปิดระบบ สลับวันหยุด บน App\", \"เปิดระบบ เพิ่มพนักงาน บน App\", \"เปิดระบบ ลางาน บน App\", \"เปิดระบบ ทีมงาน บน App\", \"เปิดระบบ ตรวจงาน บน App\", \"เปิดระบบ ปรับปรุงเวลา บน App\", \"เปิดระบบ อนุมัติลางาน / ปรับปรุงเวลา บน App\", \"เปิดระบบ Workforce บน App\", \"เปิดระบบ กิจกรรม บน App\")\n4. หน่วยงาน -> แก้ไขหน่วยงานเป็น Lot\n- เพิ่มการแก้ไข (\"รัศมีลงเวลา\", \"รัศมีบันทึกกิจกรรม\", \"รัศมีสแกนเข้าจุด\", \"ประเภทหน่วยงาน\",  \"ระบบสลับนักขัตฯ Auto เมื่อตรงกับวันหยุดประจำสัปดาห์\", \"ระบบใส่วันหยุด Auto ต่อรอบเงินเดือน\")\n5. หน่วยงาน\n- block QRCode Model ใส่สีเทาเพื่อสื่อว่าแก้ไขไม่ได้\n*พร้อมให้ใช้งานที่ Server 69, 39 แล้วครับ*', '2026-03-19 05:08:48'),
(157, '2025.11.25.3211', '1. Dashboard -> ประสิทธิภาพ การใช้กำลังพล -> พนักงานเข้าออกระหว่างเดือน\n- เพิ่มการ Export Excel ทุกหัวข้อ\n2. Dashboard -> Workforce\n- เพิ่มปุ่ม \"ค้างตรวจ Workforce\" *จะแสดง dashboard ค้างตรวจ WF ที่แสดงอยู่บนมือถือ\n3. หน่วยงาน -> ปุ่มส่งออก\n- เพิ่มคอลัมน์ (\"รัศมีลงเวลา\", \"รัศมีบันทึกกิจกรรม\", \"รัศมีสแกนเข้าจุด\", \"ประเภทหน่วยงาน\", \"ระบบสลับนักขัตฯ Auto เมื่อตรงกับวันหยุดประจำสัปดาห์\", \"ระบบใส่วันหยุด Auto ต่อรอบเงินเดือน\", \"เปิดระบบ สลับวันหยุด บน App\", \"เปิดระบบ เพิ่มพนักงาน บน App\", \"เปิดระบบ ลางาน บน App\", \"เปิดระบบ ทีมงาน บน App\", \"เปิดระบบ ตรวจงาน บน App\", \"เปิดระบบ ปรับปรุงเวลา บน App\", \"เปิดระบบ อนุมัติลางาน / ปรับปรุงเวลา บน App\", \"เปิดระบบ Workforce บน App\", \"เปิดระบบ กิจกรรม บน App\")\n4. หน่วยงาน -> แก้ไขหน่วยงานเป็น Lot\n- เพิ่มการแก้ไข (\"รัศมีลงเวลา\", \"รัศมีบันทึกกิจกรรม\", \"รัศมีสแกนเข้าจุด\", \"ประเภทหน่วยงาน\",  \"ระบบสลับนักขัตฯ Auto เมื่อตรงกับวันหยุดประจำสัปดาห์\", \"ระบบใส่วันหยุด Auto ต่อรอบเงินเดือน\")\n5. หน่วยงาน\n- block QRCode Model ใส่สีเทาเพื่อสื่อว่าแก้ไขไม่ได้\n*พร้อมให้ใช้งานที่ Server 69 แล้วครับ*', '2026-03-19 05:08:48'),
(158, '2025.11.22.3211', '1. QuickView / พนักงาน / ใบสมัคร\n- กล่องกลุ่มผู้อนุมัติลางาน แก้ไขปัญหาโหลดข้อมูลผิดสาขา\n*พร้อมให้ใช้งานที่ Server 69, 39 แล้วครับ*', '2026-03-19 05:08:48'),
(159, '2025.11.20.3211', '1. ฐานข้อมูล > บริษัท\n- เพิ่มการกำหนด \"ใช้งานระบบสลับนักขัตฯ Auto เมื่อตรงกับวันหยุดประจำสัปดาห์\"\n2. หน่วยงาน\n- เพิ่มการกำหนด \"ใช้งานระบบสลับนักขัตฯ Auto เมื่อตรงกับวันหยุดประจำสัปดาห์\" *โดยตอนสร้างหน่วยงานใหม่จะ Default ตามการตั้งค่าของบริษัท*\n3. ประมวลผลเงินเดือน > นำส่งไฟล์ธนาคาร\n- เพิ่มเงื่อนไขให้รองรับ Export Text File \"KTB\" Encoding \"UTF-8 With BOM\"\n4. เบิกเงินสแปร์นอกบริษัท  > นำส่งไฟล์ธนาคาร\n- เพิ่มเงื่อนไขให้รองรับ Export Text File \"KTB\" Encoding \"UTF-8 With BOM\"\n5. เบิกเงินรายวัน/สัปดาห์/สแปร์ > นำส่งไฟล์ธนาคาร\n- เพิ่มเงื่อนไขให้รองรับ Export Text File \"KTB\" Encoding \"UTF-8 With BOM\"\n*พร้อมให้ใช้งานที่ Server 69 แล้วครับ*', '2026-03-19 05:08:48'),
(160, '2025.11.18.3221', '1. ฐานข้อมูล > ฝ่าย/แผนก/ตำแหน่ง\n- เพิ่มการ Upload file (pdf, jpg, jpeg, png) เพื่อแนบรายละเอียดงาน\n2. แผนผังองค์กร\n- เพิ่มการดู Position JOB Description\n*พร้อมให้ใช้งานที่ Server 39 ,69 แล้วครับ*', '2026-03-19 05:08:48'),
(161, '2025.11.18.3211', '1. Dashboard สรุปกำลังพลตามสัญญาจ้าง\n- เพิ่มการส่งออกแบบละเอียด *ตามหน่วยงาน\n2. ระบบบัญชี > รายงานการขาย\n- เอกสารที่ยกเลิกไปแล้วจะไม่ออกในรายงาน\n3. ใบสมัคร\n- แก้ไขข้อความ \"เลขที่ใบอนุญาตทำงาน :\"\n*พร้อมให้ใช้งานที่ Server 39 ,69 แล้วครับ*', '2026-03-19 05:08:48'),
(162, '2025.11.14.3211', '1. หน่วยงาน กล่องเลือกตำแหน่ง เพิ่มข้อความต่อท้ายว่า \"ไม่มีพนักงานตำแหน่งนี้ในหน่วยงาน\" / *ผ่านแล้ว พี่เต*\n- เพิ่ม นโยบายการจ่าย\n- เพิ่ม สัญญา\n2. หน่วยงาน แผนที่หน่วยงาน / *ผ่านแล้ว พี่เต*\n- เพิ่มหัวข้อ \"หน่วยงานที่ทับซ้อน\"\n3. หน่วยงาน > รอบเงินเดือน / *ผ่านแล้ว ทิว*\n- เพิ่มการกำหนด \"รอบเงินเดือนตั้งต้นสำหรับพนักงานใหม่\"\n- ตอนลบเพิ่มการ Verify ว่ามีพนักงานที่ได้รับเงินอยู่ในรอบนี้ไหม ถ้ามีไม่สามารถลบได้ ต้องไปเปลี่ยนรอบเงินเดือนก่อน\n4. Dashboard สรุปกำลังพลตามสัญญาจ้าง\n- เพิ่มให้รองรับการเลือกวันที่ คร่อมปี\n*พร้อมให้ใช้งานที่ Server 39 ,69 แล้วครับ*', '2026-03-19 05:08:48'),
(163, '2025.11.13.321', '1. ใบสมัคร / ผ่านแล้วทิว\n- ตำแหน่ง เพิ่มวงเล็บว่ามีอยู่ในสัญญาหรือไม่ และเอาตำแหน่งที่มีอยู่ในสัญญา ขึ้นมาให้เลือกก่อน\n2. Budget Vs Actual ท้ายรายงานเพิ่มหมายเหตุ \"มาทำงานวันหยุดประจำสัปดาห์  จ่ายค่าแรงเป็นเหมาทั้งวัน กี่บาท\" / ผ่านแล้วทิว\n- สรุปงบประมาณเปรียบเทียบ\n- งบประมาณ แจกแจงตำแหน่ง PDF\n- ค่าแรงจริง แจกแจงตำแหน่ง PDF\n- ค่าแรงจริง แจกแจงตำแหน่ง ,ต้นทุน ,จ้างเสริม PDF\n- เปรียบเทียบ BG/ค่าแรงจริง PDF\n- เปรียบเทียบ BG/ค่าแรงจริง แจกแจงตำแหน่ง PDF\n- เปรียบเทียบ BG/ค่าแรงจริง แจกแจงตำแหน่ง ,ต้นทุน ,จ้างเสริม PDF\n- เปรียบเทียบ BG/ค่าแรงจริง แจกแจงต้นทุน ,จ้างเสริม PDF\n- เปรียบเทียบ BG/ค่าแรงจริง แจกแจงต้นทุน ,จ้างเสริม ,จุดปฏิบัติหน้าที่ PDF\n3. หน่วยงาน > พิมพ์งบประมาณ ท้ายรายงานเพิ่มหมายเหตุ \"มาทำงานวันหยุดประจำสัปดาห์   / ผ่านแล้วทิว\n4. รายงานข้อ 1 > หัวข้อ (\"ดูข้อมูลพนักงานส่งฝ่ายบุคคล (เฉพาะพนักงานที่บังคับลงเวลา)\", \"ดูข้อมูลพนักงานส่งฝ่ายบุคคล\")   / ผ่านแล้วทิว\n- แก้ไข Header รายงานแสดงผลผิด\n5. รหัสลูกค้า / ผ่านแล้ว พี่ปอ\n- แก้ไขปัญหา ถ้ายังไม่เคยมีรายการ ไม่สามารถสร้างได้\n6. Dashboard ประสิทธิภาพการใช้กำลังพล\n- เพิ่ม Tab \"สรุปกำลังพลตามสัญญาจ้าง\"\n*พร้อมให้ทดสอบที่ Server 39 ,69 แล้วครับ*', '2026-03-19 05:08:48'),
(164, '2025.11.7.3211', '1. Payroll > ระบบเบิกเงิน > สแปร์นอกบริษัท > ปุ่มดูรายชื่อสแปร์นอก\n- ในตาราง แก้ไขชื่อคอลัมน์แสดงผิด\n- ปุ่มส่งออก แก้ไขชื่อคอลัมน์แสดงผิด\n2. Dashboard ประสิทธิภาพการใช้กำลังพล\n- เพิ่มจำนวนพนักงานที่ \"ยืนยันเข้าจุด\"\n*พร้อมให้ทดสอบที่ Server 39 ,69 แล้วครับ*', '2026-03-19 05:08:48'),
(165, '2025.11.5.3211', '1. Payroll > ระบบเบิกเงิน > สแปร์นอกบริษัท / *ผ่านแล้ว พี่จ๊ะ*\n- ปุ่ม \"ส่งออกและรายงาน\" > สร้างไฟล์โอนเงิน เพิ่มปุ่ม \"1.สรุปไฟล์โอนเงิน\"\n- ตอนส่งออก TextFile โอนเงิน เพิ่มการเช็คว่าต้องกดปุ่ม 1.สรุปไฟล์โอนเงิน\" ก่อนเพื่อยืนยันความถูกต้อง\n- ปุ่ม \"ส่งออกและรายงาน\" เพิ่มหัวข้อ \"ตรวจสอบสแปร์ลงเวลาและเบิกเงิน\" ที่อยู่ในปุ่มรายงาน\n2. Payroll > ระบบเบิกเงิน > รายวัน/สัปดาห์/สแปร์ / *ผ่านแล้ว พี่จ๊ะ*\n- ปุ่ม \"สร้างไฟล์โอนเงิน\" เพิ่มปุ่ม \"สรุปไฟล์โอนเงิน\"\n- ตอนส่งออก TextFile โอนเงิน เพิ่มการเช็คว่าต้องกดปุ่ม 1.สรุปไฟล์โอนเงิน\" ก่อนเพื่อยืนยันความถูกต้อง\n3. Payroll > ระบบเงินยืม / *ผ่านแล้ว ทิว*\n- เพิ่มคอลัมน์ \"วันที่จ่ายครบ\"\n- ส่งออกข้อมูลเพิ่มคอลัมน์ \"วันที่จ่ายครบ\"\n*พร้อมให้ทดสอบที่ Server 39 ,69 แล้วครับ*', '2026-03-19 05:08:48'),
(166, '2025.11.1.321', '1. หน่วยงาน\n- เพิ่มการกำหนด (\"รัศมี บันทึกกิจกรรม\" ,\"รัศมี สแกนเข้าจุด\")\n- แก้ไข Bug สร้างสัญญาเบิ้ล\n- สัญญา เพิ่มการ Verify ถ้าสาขานั้นใช้ Workforce จำเป็นต้องระบุ จุดปฏิบัติงาน\n2. รายงานหน่วยงาน ข้อ 31\n- เพิ่มหัวข้อ \"จุดปฏิบัติงาน\"\n3. Dashboard ประสิทธิภาพการใช้กำลังพล\n- เพิ่มการเก็บ Log การใช้งาน\n*พร้อมให้ทดสอบที่ Server 39 ,69 แล้วครับ*', '2026-03-19 05:08:48'),
(167, '2025.10.30.323', '1. Dashboard พนักงานเข้าออกระหว่างเดือน\n- แก้ไขสูตรคำนวณ\n*พร้อมให้ใช้งานที่ Server 69 และ 39 แล้วครับ*', '2026-03-19 05:08:48'),
(168, '2025.10.30.322', '1. Dashboard ประสิทธิภาพการใช้กำลังพล\n- เพิ่มการดู Dashboard พนักงานเข้าออกระหว่างเดือน\n*พร้อมให้ใช้งานที่ Server 69 และ 39 แล้วครับ*', '2026-03-19 05:08:48'),
(169, '2025.10.23.1', '1. เบิกเงินรายสัปดาห์\n- รองรับการตั้งค่า วันที่ รีเซ็ตสิทธิ การเบิก\n- รองรับการตั้งค่า วัน/เวลา ที่ไม่สามารถเบิกได้\n*พร้อมให้ใช้งานที่ Server 69 และ 39 แล้วครับ*', '2026-03-19 05:08:48'),
(170, '2025.10.22.322', '', '2026-03-19 05:08:48'),
(171, '2025.10.22.642', '1. Export Text file Bank\n- แก้ไขปัญหา ถ้า Export ของ BBL ก่อน แล้วไป Export ธนาคารอื่น จะ Import เข้า Bank ไม่ผ่าน\n2. Dashboard > ประสิทธิภาพการใช้กำลังพล\n- เพิ่มปุ่ม \"ส่งออก พนักงานเข้าออกระหว่างเดือน\"\n*พร้อมให้ใช้งานที่ Server 69 และ 39 แล้วครับ*', '2026-03-19 05:08:48'),
(172, '2025.10.21.321', '', '2026-03-19 05:08:48'),
(173, '2025.10.21.641', '1. Payroll > รอบประจำ\n- เพิ่มปุ่ม \"Export งวดเงินเดือน ผิดปกติ\"\n(\"กำหนดงวดเงินเดือนไม่กำหนดรอบวันที่ = ยังไม่ได้เพิ่มรอบวันที่ ที่ฐานข้อมูล\"\n,\"ไม่กำหนดงวดเงินเดือน = ไม่ได้ผูกงวดที่ตัวพนักงาน\'\"\n,\"กำหนดงวดเงินเดือนไม่ครบเดือน = ผูกงวดเงินเดือนไม่ครบ 30 วัน\"\n,\"กำหนดงวดเงินเดือนเกิน อาจจ่ายเงินซ้ำ = ผูกงวดเงินเดือนเกิน 30 วัน\")\n*พร้อมให้ใช้งานที่ Server 69 และ 39 แล้วครับ*', '2026-03-19 05:08:48'),
(174, '2025.10.21.321', '', '2026-03-19 05:08:48'),
(175, '2025.10.21.1', '1. Payroll > รอบประจำ\n- เพิ่มปุ่ม \"Export งวดเงินเดือน ผิดปกติ\"\n(\"กำหนดงวดเงินเดือนไม่กำหนดรอบวันที่ = ยังไม่ได้เพิ่มรอบวันที่ ที่ฐานข้อมูล\"\n,\"ไม่กำหนดงวดเงินเดือน = ไม่ได้ผูกงวดที่ตัวพนักงาน\'\"\n,\"กำหนดงวดเงินเดือนไม่ครบเดือน = ผูกงวดเงินเดือนไม่ครบ 30 วัน\"\n,\"กำหนดงวดเงินเดือนเกิน อาจจ่ายเงินซ้ำ = ผูกงวดเงินเดือนเกิน 30 วัน\")\n*พร้อมให้ใช้งานที่ Server 69 แล้วครับ*', '2026-03-19 05:08:48'),
(176, '2025.10.18.322', '', '2026-03-19 05:08:48'),
(177, '2025.10.18.2', '1. รายงาน Time\n- ซ่อนคอลัมน์ ID\n*พร้อมให้ใช้งานที่ Server 69 และ 39 แล้วครับ*', '2026-03-19 05:08:48'),
(178, '2025.10.18.321', '', '2026-03-19 05:08:48'),
(179, '2025.10.18.2', '1. เพิ่ม Dashboard ประสิทธิภาพ การใช้กำลังพล\n2. หน่วยงาน\n- เพิ่มการกำหนด ประเภทหน่วยงาน (\"หน่วยงานตามสัญญาจ้าง\" ,\"หน่วยงานออฟฟิศ\" ,\"หน่วยงานสแปร์\")\n3. เพิ่มการเก็บ Log การใช้งาน Web\n4. เพิ่มการเก็บไฟล์ Import/Export\n5. ใบลาออก\n- เพิ่มการแสดงผล ผู้สร้าง ,ผู้แก้ไข ,ผู้อนุมัติ\n*พร้อมให้ใช้งานที่ Server 69 และ 39 แล้วครับ*', '2026-03-19 05:08:48'),
(180, '2025.10.16.641', '1. รายงานตรวจจุด ข้อ 18\n- แก้ไขปัญหา error Access violation at address 000000000093B5DC in module \'StartUp02.exe\' (offset 82B5DC). Write of address 00000000000004AD.\n*พร้อมให้ใช้งานที่ Server 39 แล้วครับ*', '2026-03-19 05:08:48'),
(181, '2025.10.11.2', '1. รายงานตรวจจุด\n- หัวข้อ \"รายงานตรวจจุด แบบละเอียด\" แก้ไขให้สามารถพิมพ์ทั้งเดือนได้โดยไม่ Error Out of memory.\n*พร้อมให้ใช้งานที่ Server 69 และ 39 แล้วครับ*', '2026-03-19 05:08:48'),
(182, '2025.10.11.321', '1. รายงานข้อ 1\n- แก้ไขปัญหาส่งออกไฟล์ Excel แสดงผลไม่ครบ / ในบางกรณี\n2. รายงานข้อ 18\n- หัวข้อ \"รายงานตรวจจุด แบบละเอียด\" เพิ่มการเช็คถ้า User หลุดออกจาก session จะไม่ Procress ต่อเพื่อไม่ให้กิน resource โดยไม่จำเป็น\n*พร้อมให้ใช้งานที่ Server 69 และ 39 แล้วครับ*', '2026-03-19 05:08:48'),
(183, '2025.10.3.321', '1. แก้ไขปัญหา Export Excel Procress ค้าง\n- Payroll > เงินเดือน > ระบบเงินยืม > รายงานเคลื่อนไหว\n- ระบบบัญชี > รายงาน > การเคลื่อนไหวสินค้า > หัวข้อ \"มุมมองคลัง/ที่ตั้ง ไม่แสดงต้นทุน\"\n- ระบบบัญชี > รายงาน > การเคลื่อนไหวสินค้า > หัวข้อ \"มุมมองสินค้า แสดงคลัง/ที่ตั้ง ไม่แสดงต้นทุน\"\n- ระบบบัญชี > รายงาน > รายงานการขาย > หัวข้อ \"เรียงตามเลขที่เอกสาร\"\n- ระบบบัญชี > รายงาน > รายงานการขาย > หัวข้อ \"เรียงตามสินค้า\"\n2. ใบลาออก ปุ่มยกเลิกใบลาออกและสร้างใบโอนย้าย อัตโนมัติ\n- แก้ไขปัญหา Save Field ใน database ไม่สมบูรณ์ *ไม่มีผลกระทบต่อ User\n*พร้อมให้ใช้งานที่ Server 69 และ 39 แล้วครับ*', '2026-03-19 05:08:48'),
(184, '2025.10.1.321', '1. หน่วยงาน\n- เพิ่มการกำหนด \"เป็นหน่วยงานประเภท ฝ่ายสนับสนุนหน้างาน\" หรือไม่\n*พร้อมให้ใช้งานที่ Server 69 และ 39 แล้วครับ*', '2026-03-19 05:08:48'),
(185, '2025.9.30.325', '1. Dashboard > Manwork\n- เพิ่มปุ่ม \"ส่งออก กราฟ\"\n*พร้อมให้ใช้งานที่ Server 69 แล้วครับ*', '2026-03-19 05:08:48'),
(186, '2025.9.30.324', '1. รายงานข้อ 18 รายงานเข้าตรวจของสายตรวจและจุดตรวจตามหน่วยงาน\n- แก้ไขปัญหา Excel.exe ค้างใน Server ทั้งๆที่ procress เสร็จไปแล้ว ปุ่ม \"ส่งออก ตรวจจุด แบบละเอียด\" สำหรับนำส่งผู้ว่าจ้าง\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-19 05:08:48'),
(187, '2025.9.30.322', '1. รายงานข้อ 18 รายงานเข้าตรวจของสายตรวจและจุดตรวจตามหน่วยงาน\n- แก้ไขปัญหารูปภาพไม่แสดง ปุ่ม \"ส่งออก ตรวจจุด แบบละเอียด\" สำหรับนำส่งผู้ว่าจ้าง\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-19 05:08:48'),
(188, '2025.9.30.321', '1. รายงานข้อ 18\n- เพิ่มปุ่ม \"ส่งออก ตรวจจุด แบบละเอียด\" สำหรับนำส่งผู้ว่าจ้าง\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-19 05:08:48'),
(189, '2025.9.26.323', '1. แก้ไขปัญหาตอน Login web แล้วช้า\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-19 05:08:48'),
(190, '2025.9.26.322', '1. Payroll > รอบประจำ\n- แก้ไขปัญหา Error ปุ่มส่งออก Payroll checking ข้อ 2. แบบสรุปรายพนักงาน(บาท)\n- ป้องกัน Error ปุ่ม Payroll Checking ข้อ (1. สรุปรายหน่วยงาน(บาท) / 1.1 สรุปรายหน่วยงาน(ชั่วโมง) / 2. แบบสรุปรายพนักงาน(บาท) /\n2.1 แบบสรุปรายพนักงาน(ชั่วโมง) / 3. แจกแจงรายพนักงาน ตามวันที่ทำงาน(บาท) / 3.1 แจกแจงรายพนักงาน ตามวันที่ทำงาน(ชั่วโมง))\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-19 05:08:48'),
(191, '2025.9.25.323', '1. Payroll > ฐานข้อมูล > เงินเดือน > เพิ่มกองทุน\n- เพิ่มการแสดงผล รูปแบบไฟล์ส่งออก\n- เพิ่มการกำหนด รูปแบบไฟล์ส่งออก\n2. รายงาน PayRoll ข้อ 9 รายงานกองทุนสำรองเลี้ยงชีพ\n- ปุ่มส่งออก Excel Dynamic รูปแบบไฟล์ส่งออกตามที่กำหนดไว้ในกองทุน\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-19 05:08:49'),
(192, '2025.9.24.321', '1. Payroll > ระบบเบิกเงิน > รายวัน/สัปดาห์/สแปร์\n- ปุ่มสร้างไฟล์โอนเงิน แก้ไขปัญหาดึงข้อมูล ผิดถ้าใช้เมนูสแปร์นอกมาก่อนหน้า\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-19 05:08:49'),
(193, '2025.9.18.321', '1. Payroll > ระบบเบิกเงิน > สแปร์นอกบริษัท\n- ตอนเพิ่ม/แก้ไขข้อมูลสแปร์ ถ้ารับเป็นเงินสด ไม่ต้องระบุเลขที่บัญชี\n- แก้ไขปัญหา Error ปุ่ม \"แก้ไขวันที่/หน่วยงาน/กะทำงาน\"\n2. ฐานข้อมูล > สแปร์นอกบริษัท\n- ตอนเพิ่ม/แก้ไขข้อมูลสแปร์ ถ้ารับเป็นเงินสด ไม่ต้องระบุเลขที่บัญชี\n3. กะทำงาน\n- ป้องกันการใส่รหัสกะที่ไม่ใช่ตัวเลขจำนวนเต็ม\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*\n1. LSS ใบรับรองเงินเดือน แก้ไขแบบฟอร์ม เพิ่มลายเซ็น\n2. NAP ใบส่งตัวพนักงาน แก้ไขแบบฟอร์ม เอาลายเซ็นออก\n*พร้อมให้ใช้งานที่ Server 69 แล้วครับ*', '2026-03-19 05:08:49'),
(194, '2025.9.17.323', '1. Payroll > ระบบเบิกเงิน > สแปร์นอกบริษัท\n- แก้ไขให้รวมการส่งออกข้อมูลไปไว้ในปุ่ม \"ส่งออก\" ปุ่มเดียว\n- เพิ่มการส่งออก Textfile ภ.ง.ด.1\n2. รายงานเบิกเงินข้อ 21\n- ทดลองปรับแก้ ปัญหาพิมพ์แล้วค้างหรือ Session หลุด (ยังไม่ยืนยันผลชัดเจนว่าแก้ไขปัญหาได้ ถ้ายังเจอปัญหากรุณาแจ้งทีม Dev ครับ)\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-19 05:08:49'),
(195, '2025.9.17.321', '1. ตารางลงเวลา > ปุ่ม \"ไฟล์ตรวจสอบ\"\n- เพิ่มขั้นตอนการ Recal Data ก่อนส่งออกข้อมูล\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-19 05:08:49'),
(196, '2025.9.16.322', '1. หน่วยงาน > นโยบายการจ่าย\n- รายได้ต่อเดือน เพิ่มเงื่อนไข \"INC44,จ่ายเมื่อไม่ขาด ไม่สาย ไม่ลา แบบขั้นบรรได (หน่วยงานประจำ ตามเดือน)\"\n- ถ้าเป็น INC44 เพิ่มการกำหนดว่าแต่ละขั้นจ่ายกี่บาท\n2. ฐานข้อมูล เพิ่มเมนู \"ปรับรายได้ขั้นบรรไดพนักงาน\"\n3. ปรับปรุงข้อมูลพนักงาน เพิ่มเมนู นำเข้ารายได้ขั้นบรรได\n4. ตารางค่าแรง\n- รองรับการคำนวณรายได้แบบขั้นบรรได\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-19 05:08:49'),
(197, '2025.9.15.322', '1. Payroll > ระบบเบิกเงิน > สแปร์นอกบริษัท / พี่จ๊ะเทสผ่านแล้ว\n- ปุ่ม \"ส่งออก นำส่งบัญชี\" เพิ่มคอลัมน์ (\"รายละเอียดเพิ่มเติม\" ,\"หมายเหตุ\")\n2. ตารางค่าแรง > ส่งออกตารางค่าแรง / หยกเทสผ่านแล้ว\n- เพิ่มหัวข้อ \"7. Excel อนุมัติ OT ทุกหน่วยงาน\"\n3. หน่วยงาน / พลอยเทสผ่านแล้ว\n- รายได้ต่อจุด เพิ่มตัวเลือก \"ทำงานครึ่งกะขึ้นไปจ่ายครึ่งนึง\"\n- รายได้ต่อกะ เพิ่มตัวเลือก \"ทำงานครึ่งกะขึ้นไปจ่ายครึ่งนึง\"\n4. แก้ไขหน่วยงานเป็น Lot / พลอยเทสผ่านแล้ว\n- รายได้ต่อจุด เพิ่มตัวเลือก \"ทำงานครึ่งกะขึ้นไปจ่ายครึ่งนึง\"\n- รายได้ต่อกะ เพิ่มตัวเลือก \"ทำงานครึ่งกะขึ้นไปจ่ายครึ่งนึง\"\n5. ระบบบัญชี > รายงานการขาย / พี่จ๊ะเทสผ่านแล้ว\n- แก้ไขปัญหา เลือกสินค้าตัวเดียว แต่รายงานดึงสินค้าทั้งหมดมา\n6. ตารางลงเวลา > ปุ่ม \"ไฟล์ตรวจสอบ\" / พี่พลอยเทสผ่านแล้ว\n-  เพิ่มการเลือก หน่วยงาน และ รอบวันที่จ่ายเงิน\n- เพิ่มหัวข้อ \"4.1 สรุป ข้อมูลการลางาน\"\n- เพิ่มหัวข้อ \"4.2 รายละเอียด ข้อมูลการลางาน\"\n7. ฐานข้อมูล > วันหยุด / พี่ปอเทสผ่านแล้ว\n-  เพิ่มการค้นหาข้อมูล > ปุ่ม \"ตั้งค่าวันหยุดประจำสัปดาห์กับพนักงาน\"\n- เพิ่มปุ่ม \"ส่งออกข้อมูล\"\n*พร้อมให้ใช้งานที่ Server 39 และ 69 แล้วครับ*', '2026-03-19 05:08:49'),
(198, '2025.9.11.321', '1. ระบบบัญชี > PA ใบรับเข้า\n- แก้ไขแบบฟอร์ม แสดงที่อยู่บริษัทไม่ถูกต้อง\n2. หน่วยงาน\n- ตอนเพิ่มใหม่ Default ติ๊กตรวจ WF Auto เมื่อสแกน QRCode\n*พร้อมให้ใช้งานที่ Server 69 และ 39 แล้วครับ*', '2026-03-19 05:08:49'),
(199, '2025.9.10.322', '1. ระบบบัญชี > รายงาน > สรุปการเบิกสินค้า\n-  แก้ไขการเรียงข้อมูล\n- แก้ไขตัวอักษรซ้อนกันถ้าชื่อสินค้ายาว หัวข้อ \"มุมมองเขตบริหาร แบบละเอียด\"\n- แก้ไขตัวอักษรซ้อนกันถ้าชื่อสินค้ายาว หัวข้อ \"มุมมองหน่วยงาน แบบละเอียด\"\n*พร้อมให้ใช้งานที่ Server 69 และ 39 แล้วครับ*', '2026-03-19 05:08:49'),
(200, '2025.9.9.325', '1. รายงานข้อ 6\n- หัวข้อ \"ใบยืนยันการทำงาน + สแปร์ WorkForce\" เพิ่มการส่งออกข้อมูล รูปแบบเหมือน PDF\n2. ใบสมัคร / พนักงาน / QuickView\n- ช่องเบอร์โทรศัพท์ ป้องกันการใส่อักษรที่ไม่ใช่ตัวเลข และป้องกันให้ระบุเบอร์โทรศัพท์ เสมอ\n3. ฐานข้อมูล > ชนิดการลา\n- เพิ่มการแก้ไข Master ประเภทการลา\n4. ฐานข้อมูล > สาขา\n- เพิ่มการกำหนด \"URL ประกาศหน้า Website\"\n- เพิ่มการกำหนด \"ใช้งานอนุมัติเบิกเงินสแปร์นอกได้เมื่อไม่มีรายการค้างตรวจ Workforce\"\n*พร้อมให้ใช้งานที่ Server 69 และ 39 แล้วครับ*', '2026-03-19 05:08:49'),
(201, '2025.8.29.323', '1. ฐานข้อมูล > สาขา\n- เพิ่มการกำหนด \"ใช้งาน ภ.ง.ด.3\"\n- เพิ่มการกำหนด \"อัตราที่ใช้ %\"\n- เพิ่มการกำหนด \"ข้อความที่ใช้รายปี\"\n2. ฐานข้อมูล > พนักงาน > ประกันสังคม\n- เพิ่มการกำหนด \"ประเภท ภ.ง.ด.1 หรือ ภ.ง.ด.3\"\n- ภ.ง.ด.3 เพิ่มการกำหนดรูปแบบการคำนวณ \"ให้ระบบคำนวณภาษีให้\" หรือ \"ไม่จ่ายภาษี\"\n3. ใบรับสมัคร > ประกันสังคม\n- เพิ่มการกำหนด \"ประเภท ภ.ง.ด.1 หรือ ภ.ง.ด.3\"\n- ภ.ง.ด.3 เพิ่มการกำหนดรูปแบบการคำนวณ \"ให้ระบบคำนวณภาษีให้\" หรือ \"ไม่จ่ายภาษี\"\n4. Payroll > รอบประจำ\n- ถ้าสาขาใช้งาน ภ.ง.ด.3 จะเพิ่มการแสดงข้อความว่า พนักงานเป็นประเภท ภ.ง.ด.1 หรือ ภ.ง.ด.3\n- เพิ่ม Column บอกว่า รายได้/รายหัก อันนี้นำไปคำนวณ ภ.ง.ด.3 ไหม\n5. Payroll > ฐานข้อมูล > รายได้/รายหัก\n- เพิ่มการกำหนดว่า รายได้/รายหัก อันนี้นำไปคำนวณ ภ.ง.ด.3 ไหม\n- หน้า List เพิ่ม Column บอกว่า รายได้/รายหัก อันนี้นำไปคำนวณ ภ.ง.ด.3 ไหม\n6. Payroll > ฐานข้อมูล > เงินเดือน\n- เพิ่มการกำหนด \"ประเภท ภ.ง.ด.1 หรือ ภ.ง.ด.3\"\n- ภ.ง.ด.3 เพิ่มการกำหนดรูปแบบการคำนวณ \"ให้ระบบคำนวณภาษีให้\" หรือ \"ไม่จ่ายภาษี\"\n7. Payroll > เงินเดือน > ประมวลเงินเดือน\n- หน้า List เพิ่ม Column \"หัก ณ ที่จ่าย 3%\"\n- หน้า Detail ปุ่ม ตัวอย่างสลิป เพิ่มการแสดงจำนวนคนที่ใช้ ภ.ง.ด.1\n- หน้า Detail ปุ่ม เตรียมนำส่งสลิปบนมือถือ เพิ่มการแสดงจำนวนคนที่ใช้ ภ.ง.ด.1\n- หน้า Detail เพิ่มปุ่ม พิมพ์ ภ.ง.ด.3 + จำนวนคนที่ใช้ ภ.ง.ด.3\n- หน้า Detail เพิ่ม Column \"หัก ณ ที่จ่าย 3%\"\n- หน้า Detail เพิ่ม Column ที่เกี่ยวกับ ภ.ง.ด.3 (\"ประเภท ภ.ง.ด\" ,\"ภาษีที่ระบบคำนวณ\" ,\"ภาษีที่ยื่น\" ,\"ภาษีค้างจ่าย\")\n- หน้า Detail เพิ่มการ highlight สีฟ้าอ่อน สำหรับพนักงานที่ใช้ ภ.ง.ด.3\n- รายงานตรวจสอบ > ส่งออก > เพิ่มการแสดงผลตัวเลข \"หัก ณ ที่จ่าย 3%\"\n- เพิ่มการพิมพ์ และ ส่งออก \"ใบหัก ณ ที่จ่าย 3%\"\n*พร้อมให้ใช้งานที่ Server 69 และ 39 แล้วครับ*', '2026-03-19 05:08:49'),
(202, '2025.8.29.323', '1. ฐานข้อมูล > สาขา\n- เพิ่มการกำหนด \"ใช้งาน ภ.ง.ด.3\"\n- เพิ่มการกำหนด \"อัตราที่ใช้ %\"\n- เพิ่มการกำหนด \"ข้อความที่ใช้รายปี\"\n2. ฐานข้อมูล > พนักงาน > ประกันสังคม\n- เพิ่มการกำหนด \"ประเภท ภ.ง.ด.1 หรือ ภ.ง.ด.3\"\n- ภ.ง.ด.3 เพิ่มการกำหนดรูปแบบการคำนวณ \"ให้ระบบคำนวณภาษีให้\" หรือ \"ไม่จ่ายภาษี\"\n3. ใบรับสมัคร > ประกันสังคม\n- เพิ่มการกำหนด \"ประเภท ภ.ง.ด.1 หรือ ภ.ง.ด.3\"\n- ภ.ง.ด.3 เพิ่มการกำหนดรูปแบบการคำนวณ \"ให้ระบบคำนวณภาษีให้\" หรือ \"ไม่จ่ายภาษี\"\n4. Payroll > รอบประจำ\n- ถ้าสาขาใช้งาน ภ.ง.ด.3 จะเพิ่มการแสดงข้อความว่า พนักงานเป็นประเภท ภ.ง.ด.1 หรือ ภ.ง.ด.3\n- เพิ่ม Column บอกว่า รายได้/รายหัก อันนี้นำไปคำนวณ ภ.ง.ด.3 ไหม\n5. Payroll > ฐานข้อมูล > รายได้/รายหัก\n- เพิ่มการกำหนดว่า รายได้/รายหัก อันนี้นำไปคำนวณ ภ.ง.ด.3 ไหม\n- หน้า List เพิ่ม Column บอกว่า รายได้/รายหัก อันนี้นำไปคำนวณ ภ.ง.ด.3 ไหม\n6. Payroll > ฐานข้อมูล > เงินเดือน\n- เพิ่มการกำหนด \"ประเภท ภ.ง.ด.1 หรือ ภ.ง.ด.3\"\n- ภ.ง.ด.3 เพิ่มการกำหนดรูปแบบการคำนวณ \"ให้ระบบคำนวณภาษีให้\" หรือ \"ไม่จ่ายภาษี\"\n7. Payroll > เงินเดือน > ประมวลเงินเดือน\n- หน้า List เพิ่ม Column \"หัก ณ ที่จ่าย 3%\"\n- หน้า Detail ปุ่ม ตัวอย่างสลิป เพิ่มการแสดงจำนวนคนที่ใช้ ภ.ง.ด.1\n- หน้า Detail ปุ่ม เตรียมนำส่งสลิปบนมือถือ เพิ่มการแสดงจำนวนคนที่ใช้ ภ.ง.ด.1\n- หน้า Detail เพิ่มปุ่ม พิมพ์ ภ.ง.ด.3 + จำนวนคนที่ใช้ ภ.ง.ด.3\n- หน้า Detail เพิ่ม Column \"หัก ณ ที่จ่าย 3%\"\n- หน้า Detail เพิ่ม Column ที่เกี่ยวกับ ภ.ง.ด.3 (\"ประเภท ภ.ง.ด\" ,\"ภาษีที่ระบบคำนวณ\" ,\"ภาษีที่ยื่น\" ,\"ภาษีค้างจ่าย\")\n- หน้า Detail เพิ่มการ highlight สีฟ้าอ่อน สำหรับพนักงานที่ใช้ ภ.ง.ด.3\n- รายงานตรวจสอบ > ส่งออก > เพิ่มการแสดงผลตัวเลข \"หัก ณ ที่จ่าย 3%\"\n- เพิ่มการพิมพ์ และ ส่งออก \"ใบหัก ณ ที่จ่าย 3%\"\n*พร้อมให้ใช้งานที่ Server 69 แล้วครับ*', '2026-03-19 05:08:49'),
(203, '2025.8.26.321', '1. ระบบตั้งค่ารหัสบัญชีตาม Task\n*พร้อมให้ใช้งานที่ Server 39 ,69 แล้วครับ*\n@Ja', '2026-03-19 05:08:49');

-- --------------------------------------------------------

--
-- Table structure for table `mcd_documents`
--

CREATE TABLE `mcd_documents` (
  `id` int(11) NOT NULL,
  `doc_type` varchar(100) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `publish_date` datetime NOT NULL,
  `publisher_name` varchar(255) NOT NULL,
  `file_path` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `meeting_reports`
--

CREATE TABLE `meeting_reports` (
  `id` int(11) NOT NULL,
  `detail` varchar(255) NOT NULL,
  `publisher_name` varchar(255) NOT NULL,
  `file_path` varchar(255) DEFAULT NULL,
  `publish_date` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `meeting_reports`
--

INSERT INTO `meeting_reports` (`id`, `detail`, `publisher_name`, `file_path`, `publish_date`) VALUES
(1, '	รายงานการประชุมผู้บริหาร ประจำเดือนมกราคม 2565 (CEO Meeting)', 'เจ้าหน้าที่ ไอที', 'uploads/meeting_reports/EXO028-2565  รายงานผลการประชุมผู้บริหารภายในประจำเดือนมกราคม 2565.pdf', '2026-02-27 15:32:21'),
(2, '	รายงานการประชุมผู้บริหาร ประจำเดือน กุมภาพันธ์ 2565 (CEO Meeting)', 'เจ้าหน้าที่ ไอที', 'uploads/meeting_reports/EXO048-2565   รายงานผลการประชุมผู้บริหารภายในประจำเดือนกุมภาพันธ์ 2565.pdf', '2026-02-27 15:32:47');

-- --------------------------------------------------------

--
-- Table structure for table `news_daily`
--

CREATE TABLE `news_daily` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `publisher_name` varchar(255) NOT NULL,
  `file_path` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `news_daily`
--

INSERT INTO `news_daily` (`id`, `title`, `publisher_name`, `file_path`, `created_at`) VALUES
(3, ' ข่าวตัดวันที่ 3-4 มิถุนายน 2563', 'เจ้าหน้าที่ ไอที', 'uploads/news_daily/ข่าวตัดวันที่_3-4_มิถุนายน_2563.pdf', '2026-02-27 15:11:10'),
(4, 'ข่าวตัดวันที่ 5 มิถุนายน 2563', 'เจ้าหน้าที่ ไอที', 'uploads/news_daily/ข่าวตัดวันที่_5_มิถุนายน_2563.pdf', '2026-02-27 15:11:23');

-- --------------------------------------------------------

--
-- Table structure for table `news_media`
--

CREATE TABLE `news_media` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `publisher_name` varchar(255) NOT NULL,
  `file_path` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `news_media`
--

INSERT INTO `news_media` (`id`, `title`, `publisher_name`, `file_path`, `created_at`) VALUES
(2, ' ข่าวชี้แจงอุบัติเหตุวาวล์ที่หัวถังเคมีสาหรับดับเพลิงประเภท FM 200 หลุด', 'เจ้าหน้าที่ ไอที', 'uploads/news_media/ข่าวประชาสัมพันธ์ที่_13-2562.pdf', '2026-02-27 15:09:29');

-- --------------------------------------------------------

--
-- Table structure for table `news_pr`
--

CREATE TABLE `news_pr` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `publisher_name` varchar(255) NOT NULL,
  `file_path` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `news_pr`
--

INSERT INTO `news_pr` (`id`, `title`, `publisher_name`, `file_path`, `created_at`) VALUES
(3, ' ข่าวกระทรวงคมนาคม ฉบับที่ 523-524/2563', 'เจ้าหน้าที่ ไอที', 'uploads/news/ข่าวกระทรวงคมนาคม_ฉบับที่_523-524_2563.pdf', '2026-02-27 15:07:24'),
(4, '	ข่าวกระทรวงคมนาคม ฉบับที่ 525-528/2563', 'เจ้าหน้าที่ ไอที', 'uploads/news/ข่าวกระทรวงคมนาคม_ฉบับที่_525-528_2563.pdf', '2026-02-27 15:07:37'),
(8, 'test', 'System Super Admin', '../uploads/news/PR_1774322472_69c2032895fe0.pdf', '2026-03-24 10:21:12');

-- --------------------------------------------------------

--
-- Table structure for table `opd_documents`
--

CREATE TABLE `opd_documents` (
  `id` int(11) NOT NULL,
  `doc_type` varchar(100) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `publish_date` datetime NOT NULL,
  `publisher_name` varchar(255) NOT NULL,
  `file_path` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `opd_documents`
--

INSERT INTO `opd_documents` (`id`, `doc_type`, `subject`, `publish_date`, `publisher_name`, `file_path`) VALUES
(1, 'ประกาศ/คำสั่ง', 'คู่มือการปฏิบัติงานการตรวจสอบภายในของรัฐวิสาหกิจ พ.ศ.2555', '2026-03-09 10:12:22', 'ว่าที่ร.ต. ภัทรพงศ์ เกตุแก้ว', 'uploads/opd/OPD_1773025942_69ae3a963d286.pdf');

-- --------------------------------------------------------

--
-- Table structure for table `pcd_documents`
--

CREATE TABLE `pcd_documents` (
  `id` int(11) NOT NULL,
  `doc_type` varchar(100) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `publish_date` datetime NOT NULL,
  `publisher_name` varchar(255) NOT NULL,
  `file_path` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pcd_documents`
--

INSERT INTO `pcd_documents` (`id`, `doc_type`, `subject`, `publish_date`, `publisher_name`, `file_path`) VALUES
(1, 'ประกาศ/คำสั่ง', 'คู่มือการปฏิบัติงานการตรวจสอบภายในของรัฐวิสาหกิจ พ.ศ.2555', '2026-03-05 15:50:29', 'ว่าที่ร.ต. ภัทรพงศ์ เกตุแก้ว', 'uploads/pcd/PCD_1772700629_69a943d55fbc6.pdf'),
(2, 'แบบฟอร์ม', 'FM-ITS-001 ขอใช้และหรือยกเลิกงานระบบสารสนเทศ', '2026-03-09 10:31:37', 'ว่าที่ร.ต. ภัทรพงศ์ เกตุแก้ว', 'uploads/pcd/PCD_1773027097_69ae3f1915acb.pdf'),
(3, 'แบบฟอร์ม', 'FM-ITS-002 ขอใช้บริการ', '2026-03-09 10:31:59', 'ว่าที่ร.ต. ภัทรพงศ์ เกตุแก้ว', 'uploads/pcd/PCD_1773027119_69ae3f2f77144.pdf');

-- --------------------------------------------------------

--
-- Table structure for table `po_manual`
--

CREATE TABLE `po_manual` (
  `id` int(11) NOT NULL,
  `content_type` enum('video','file') NOT NULL,
  `title` varchar(255) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `upload_date` datetime NOT NULL,
  `publisher` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `po_manual`
--

INSERT INTO `po_manual` (`id`, `content_type`, `title`, `file_path`, `upload_date`, `publisher`) VALUES
(1, 'file', 'คู่มือการใช้งาน', 'uploads/po/MANUAL_1773045555_69ae8733b1841.pdf', '2026-03-09 15:39:15', 'นายสุเทพ พันธุ์เพ็ง'),
(2, 'video', 'การเปิด PO', 'uploads/po/MANUAL_1773045571_69ae87436d5ec.mp4', '2026-03-09 15:39:32', 'นายสุเทพ พันธุ์เพ็ง');

-- --------------------------------------------------------

--
-- Table structure for table `reports`
--

CREATE TABLE `reports` (
  `id` int(11) NOT NULL,
  `detail` varchar(255) NOT NULL,
  `publisher_name` varchar(255) NOT NULL,
  `file_path` varchar(255) DEFAULT NULL,
  `publish_date` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `reports`
--

INSERT INTO `reports` (`id`, `detail`, `publisher_name`, `file_path`, `publish_date`) VALUES
(1, '	รายงานสรุปข้อสั่งการ คฟร ครั้งที่ 1-2565 วันที่ 15 กุมภาพันธ์ 2565', 'เจ้าหน้าที่ ไอที', 'uploads/reports/รายงานสรุปข้อสั่งการ คฟร ครั้งที่ 1-2565.pdf', '2026-02-27 15:39:45'),
(2, 'รายงานสรุปข้อสั่งการ คฟร ครั้งที่ 2-2565 เมื่อวันที่ 21 มีนาคม 2565', 'เจ้าหน้าที่ ไอที', 'uploads/reports/สรุปข้อสั่งการ คฟร. ครั้งที่ 2.-2565.pdf', '2026-02-27 15:40:25');

-- --------------------------------------------------------

--
-- Table structure for table `sap_manual`
--

CREATE TABLE `sap_manual` (
  `id` int(11) NOT NULL,
  `content_type` enum('video','file') NOT NULL,
  `title` varchar(255) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `upload_date` datetime NOT NULL,
  `publisher` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sap_manual`
--

INSERT INTO `sap_manual` (`id`, `content_type`, `title`, `file_path`, `upload_date`, `publisher`) VALUES
(1, 'file', 'คู่มือการใช้งาน', 'uploads/sap/MANUAL_1773045144_69ae8598ea66f.pdf', '2026-03-09 15:32:24', 'นายสุเทพ พันธุ์เพ็ง'),
(2, 'video', 'Budget-PR ช่วงเช้า', 'uploads/sap/MANUAL_1773045177_69ae85b9d12f9.mp4', '2026-03-09 15:33:04', 'นายสุเทพ พันธุ์เพ็ง'),
(3, 'video', 'Budget-PR ช่วงบ่าย', 'uploads/sap/MANUAL_1773045203_69ae85d3278de.mp4', '2026-03-09 15:33:27', 'นายสุเทพ พันธุ์เพ็ง'),
(4, 'video', 'SAP B1 Training 1', 'uploads/sap/MANUAL_1773194243_69b0cc03b508c.mp4', '2026-03-11 08:57:23', 'นายสุเทพ พันธุ์เพ็ง'),
(5, 'video', 'SAP B1 Training 2', 'uploads/sap/MANUAL_1773203214_69b0ef0e487b8.mp4', '2026-03-11 11:26:54', 'นายสุเทพ พันธุ์เพ็ง');

-- --------------------------------------------------------

--
-- Table structure for table `scm_documents`
--

CREATE TABLE `scm_documents` (
  `id` int(11) NOT NULL,
  `doc_type` varchar(100) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `publish_date` datetime NOT NULL,
  `publisher_name` varchar(255) NOT NULL,
  `file_path` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `scm_documents`
--

INSERT INTO `scm_documents` (`id`, `doc_type`, `subject`, `publish_date`, `publisher_name`, `file_path`) VALUES
(1, 'รายงาน', 'คู่มือการปฏิบัติงานการตรวจสอบภายในของรัฐวิสาหกิจ พ.ศ.2555', '2026-03-09 10:08:46', 'ว่าที่ร.ต. ภัทรพงศ์ เกตุแก้ว', 'uploads/scm/SCM_1773025726_69ae39becb320.pdf');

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
(5, '1a39cdcc50d5cecb7462cbee5d456a22f3c7a56ade6070d95d616d539042dc7e', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '::1', '2026-02-23 07:32:46', '2026-03-17 09:56:32'),
(6, '2368280174228d8fd81aaeb488274afa3e6679a0f96937c6a19d7053aab7440e', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '::1', '2026-03-20 01:38:40', '2026-03-20 05:47:29'),
(7, '7c0a34a92366ab45fe7359ded1b3c769c1081ad8293c18641966408abe8b02e0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '::1', '2026-03-23 05:25:17', '2026-03-25 04:35:05'),
(8, '7f77e12d370b5a90e1549cf13f74564b67b8a026c72979ccb9e599d5e4291d7d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '::1', '2026-05-11 04:45:36', '2026-05-11 04:46:00');

-- --------------------------------------------------------

--
-- Table structure for table `sod_documents`
--

CREATE TABLE `sod_documents` (
  `id` int(11) NOT NULL,
  `doc_type` varchar(100) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `publish_date` datetime NOT NULL,
  `publisher_name` varchar(255) NOT NULL,
  `file_path` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sod_documents`
--

INSERT INTO `sod_documents` (`id`, `doc_type`, `subject`, `publish_date`, `publisher_name`, `file_path`) VALUES
(1, 'ประกาศ/คำสั่ง', 'คู่มือการปฏิบัติงานการตรวจสอบภายในของรัฐวิสาหกิจ พ.ศ.2555', '2026-03-09 10:12:36', 'ว่าที่ร.ต. ภัทรพงศ์ เกตุแก้ว', 'uploads/sod/SOD_1773025956_69ae3aa42c1e2.pdf');

-- --------------------------------------------------------

--
-- Table structure for table `sqd_documents`
--

CREATE TABLE `sqd_documents` (
  `id` int(11) NOT NULL,
  `doc_type` varchar(100) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `publish_date` datetime NOT NULL,
  `publisher_name` varchar(255) NOT NULL,
  `file_path` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sqd_documents`
--

INSERT INTO `sqd_documents` (`id`, `doc_type`, `subject`, `publish_date`, `publisher_name`, `file_path`) VALUES
(1, 'ประกาศ/คำสั่ง', 'คู่มือการปฏิบัติงานการตรวจสอบภายในของรัฐวิสาหกิจ พ.ศ.2555', '2026-03-09 09:39:33', 'ว่าที่ร.ต. ภัทรพงศ์ เกตุแก้ว', 'uploads/sqd/SQD_1773023973_69ae32e534dbf.pdf');

-- --------------------------------------------------------

--
-- Table structure for table `staff`
--

CREATE TABLE `staff` (
  `id` int(30) NOT NULL,
  `priority` int(10) DEFAULT 0,
  `id_no` varchar(20) DEFAULT NULL,
  `staff_name` varchar(255) NOT NULL,
  `position` varchar(255) NOT NULL,
  `dept` varchar(100) NOT NULL,
  `id_sec` varchar(20) DEFAULT NULL,
  `sec_name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `tel` varchar(50) DEFAULT NULL,
  `staff_img` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `position_th` varchar(255) DEFAULT NULL,
  `division` varchar(150) DEFAULT NULL COMMENT 'ฝ่าย',
  `work_group` varchar(150) DEFAULT NULL COMMENT 'กลุ่มสายงาน',
  `assigned_group` varchar(50) DEFAULT NULL,
  `rec_status` int(11) DEFAULT 1 COMMENT '1=กำลังทำงาน, 0=ลาออก',
  `staff_status` int(11) DEFAULT 1 COMMENT '1=เป็น Staff, 0=ไม่ใช่ Staff'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `staff`
--

INSERT INTO `staff` (`id`, `priority`, `id_no`, `staff_name`, `position`, `dept`, `id_sec`, `sec_name`, `email`, `tel`, `staff_img`, `password`, `position_th`, `division`, `work_group`, `assigned_group`, `rec_status`, `staff_status`) VALUES
(1, 1, '', 'นาย สุเทพ พันธุ์เพ็ง', 'กรรมการผู้อำนวยการใหญ่', '', 'CEO', 'กอญ.', 'sutep.p@srtet.co.th', '42222', '', '1234567890', 'กอญ.', '', '', 'CIS001', 1, 1),
(18, 4000, '10000003', 'นาย ชูเกียรติ สิทธิศักดิ์', 'ผู้จัดการส่วนงานระบบอุปกรณ์ระบบรถไฟฟ้า', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'ETS', '-', 'chookiat.s@srtet.co.th', '42766', NULL, '1234567890', 'ผจส.อฟ', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(19, 6000, '10000004', 'นาย อภิสิทธิ์ แก้วเนตร', 'ผู้เชี่ยวชาญประจำฝ่ายโครงสร้างพื้นฐาน', 'ระบบโครงสร้างพื้นฐาน', 'INF', '-', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(20, 5000, '10000007', 'นาย ประสิทธิ์ สุขศาสน์กวิน', 'ผู้จัดการแผนกรักษาความปลอดภัย', 'ปฏิบัติการรักษาความปลอดภัย', 'SES', 'แผนกรักษาความปลอดภัย', 'prasit.s@srtet.co.th', '', NULL, '1234567890', 'ผจผ.รป', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(21, 4000, '10000010', 'นาย ปิยะ แรกเรียง', 'ผู้จัดการส่วนควบคุมการเดินรถ', 'ควบคุมการเดินรถ', 'OCD ', 'แผนกควบคุมการเดินรถไฟฟ้า', 'piya.r@srtet.co.th', '', NULL, '1234567890', 'ผจส.คร', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(22, 3000, '10000011', 'นาย ดรณ์ อึ้งสุกิจ', 'ผู้อำนวยการฝ่ายระบบรถไฟฟ้าและระบบอุปกรณ์ระบบรถไฟฟ้า', '-', 'ERD', '-', 'dorn.u@srtet.co.th', '42222', NULL, '1234567890', 'ผอฝ.รฟอ', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(23, 4000, '10000014', 'นาย ชาตรี บุญเสวตร', 'ผู้จัดการส่วนระบบโครงสร้างพื้นฐาน', 'ระบบโครงสร้างพื้นฐาน', 'INF', '-', 'chatree.b@srtet.co.th', '42222', NULL, '1234567890', 'ผจส.คพ', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(24, 5000, '10000017', 'นาย พรเจริญ ชนะใหม่', 'ผู้จัดการแผนกความปลอดภัย', 'ความปลอดภัยและควบคุมคุณภาพ', 'SAS', 'แผนกความปลอดภัย', 'poncharoen.c@srtet.co.th', '', NULL, '1234567890', 'ผจผ.คป', '-', 'ภายใต้กำกับกรรมการผู้อำนวยการใหญ่', NULL, 1, 1),
(25, 5000, '10000019', 'นาย อานุภาพ เกียรติกำจร', 'ผู้เชี่ยวชาญประจำฝ่ายโครงสร้างพื้นฐาน / รักษาการผู้จัดการแผนกระบบโครงสร้างพื้นฐาน', 'ระบบโครงสร้างพื้นฐาน', 'CIV', 'แผนกระบบโครงสร้างพื้นฐาน', 'anupap.k@srtet.co.th', '42222', NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(26, 3000, '10000021', 'นาย วราห์ ธีระปุญโญ', 'ผู้อำนวยการฝ่ายโครงสร้างพื้นฐาน', '-', 'IFD', '-', 'wara.t@srtet.co.th', '', NULL, '1234567890', 'ผอฝ.คพ', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(27, 4000, '10000022', 'นาย สุรพัชร์ เจริญยิ่ง', 'ผู้จัดการส่วนระบบเทคโนโลยีสารสรเทศ', 'ระบบเทคโนโลยีสารสนเทศ', 'ITS', '', 'surapus.c@srtet.co.th', '42775', NULL, '1234567890', '#N/A', 'วางแผนและกลยุทธ์องค์กร', 'ภายใต้กำกับกรรมการผู้อำนวยการใหญ่', 'CIS001', 1, 1),
(28, 5000, '10000024', 'นาย นวพล บุญสุวรรณ', 'ผู้จัดการแผนกระบบจ่ายกำลังไฟฟ้า', 'ระบบรางและจ่ายกำลังไฟฟ้า', 'PSY', 'แผนกระบบจ่ายกำลังไฟฟ้า', 'navaphol.b@srtet.co.th', '', NULL, '1234567890', 'ผจผ.จฟ', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(29, 6000, '10000025', 'นาย ธนัญชัย มั่งคั่ง', 'ผู้เชี่ยวชาญประจำฝ่ายควบคุมการเดินรถ', 'ควบคุมการเดินรถ', 'OPD', 'แผนกควบคุมระบบวิศวกรรมและข้อมูล', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(30, 7100, '10000026', 'นาย ศักดิ์ชัย เชาว์เปี่ยมจิตต์', 'หัวหน้าควบคุมการเดินรถไฟฟ้า', 'ควบคุมการเดินรถ', 'OCC ', 'แผนกควบคุมการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(31, 4000, '10000031', 'นาย พรพุทธ พิมพกรณ์', 'ผู้จัดการส่วนระบบรางและจ่ายกำลังไฟฟ้า/ปฏิบัติหน้าที่แทนผู้อำนวยฝ่ายโครงสร้างพื้นฐาน', 'ระบบรางและจ่ายกำลังไฟฟ้า', 'TPD', '-', 'Pornput.P@srtet.co.th', '', NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(32, 4000, '10000034', 'นาย ณัฐพงษ์ นวลสนิท', 'ผู้จัดการส่วนความปลอดภัยและคุณภาพ', 'ความปลอดภัยและควบคุมคุณภาพ', 'SQD', '-', 'nattapong.n@srtet.co.th', '42335', NULL, '1234567890', '#N/A', '-', 'ภายใต้กำกับกรรมการผู้อำนวยการใหญ่', NULL, 1, 1),
(33, 8000, '10000041', 'นาย วรวุฒิ แสนคำกง', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'นสถ.', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(34, 8000, '10000042', 'นางสาว สุนันทา จันทวงษ์', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'นสถ.', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(35, 7000, '10000043', 'นาย พัฒน์ธนันตร์ ฆฤตเกียรติ', 'ผู้ช่วยผู้จัดการแผนกระบบโทรคมนาคม 1', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'COM', 'แผนกระบบโทรคมนาคม', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(36, 7000, '10000049', 'นาย เมธาวี ศรีสิทธิยานนท์', 'ผู้ช่วยผู้จัดการแผนกระบบโทรคมนาคม 2', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'COM', 'แผนกระบบโทรคมนาคม', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(37, 8000, '10000050', 'นาย สมพงษ์ อนุมาตย์', 'วิศวกรระบบโทรคมนาคมอาวุโส', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'COM', 'แผนกระบบโทรคมนาคม', NULL, NULL, NULL, '1234567890', 'วศอ.ทค', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(38, 5000, '10000054', 'นาย วชิรวิทย์ เหล่าประเสริฐ', 'ผู้จัดการแผนกปฏิบัติการเดินรถไฟฟ้า 2', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', 'vachiravit.l@srtet.co.th', '', NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(39, 7000, '10000056', 'นาย สิทธิพงษ์ พงศ์ประพิณ', 'ผู้ช่วยผู้จัดการแผนกระบบตู้รถไฟฟ้า 1', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(40, 6000, '10000059', 'นาย โสภณ ปานอุทัย', 'ผู้เชี่ยวชาญประจำฝ่ายปฏิบัติการสถานีรถไฟฟ้า', '-', 'SOD', '-', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(41, 8000, '10000061', 'นาย สุวัฒน์ อินทุประภา', 'วิศวกรระบบอาณัติสัญญาณอาวุโส', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'SIG', 'แผนกระบบอาณัติสัญญาณ', NULL, NULL, NULL, '1234567890', 'วศอ.อส', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(42, 8100, '10000062', 'นาย อภิสิทธิ์ อังกุรวิโรจน์', 'วิศวกรแผนกวิศวกรรมซ่อมบำรุงอาวุโส', 'วิศวกรรมซ่อมบำรุง', 'MMC', 'แผนกวิศวกรรมซ่อมบำรุง', NULL, NULL, NULL, '1234567890', 'วศอ.วซ', '-', 'วิศวกรรม', NULL, 1, 1),
(43, 8000, '10000063', 'นาย ชานนท์ หอมแก่นจันทร์', 'วิศวกรระบบจ่ายกำลังไฟฟ้าอาวุโส', 'ระบบรางและจ่ายกำลังไฟฟ้า', 'PSY', 'แผนกระบบจ่ายกำลังไฟฟ้า', NULL, NULL, NULL, '1234567890', 'วศอ.จฟ', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(44, 4000, '10000066', 'นาย ประวิทย์ คงถาวรนันต์', 'ผู้จัดการส่วนวิศวกรรมซ่อมบำรุง', 'วิศวกรรมซ่อมบำรุง', 'MCD', '-', 'Prawit.K@srtet.co.th', '', NULL, '1234567890', 'ผจส.วซ', '-', 'วิศวกรรม', NULL, 1, 1),
(45, 4000, '10000074', 'นาย สุภชัย ภักดีศรี', 'ผู้จัดการส่วนงานซ่อมบำรุงรถไฟฟ้า', 'งานซ่อมบำรุงรถไฟฟ้า', 'ETM', 'แผนกระบบตู้รถไฟฟ้า', 'supachai.p@srtet.co.th', '', NULL, '1234567890', 'ผจส.ซฟ', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(46, 8000, '10000076', 'นาย วรณัฐ สังฆมณี', 'วิศวกรระบบตู้รถไฟฟ้าอาวุโส', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'วศอ.รฟ', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(47, 5000, '10000077', 'นาย พีระ เลียวประเสริฐพร', 'ผู้จัดการแผนกวิศวกรรมซ่อมบำรุง', 'วิศวกรรมซ่อมบำรุง', 'MMC', 'แผนกวิศวกรรมซ่อมบำรุง', 'peera.l@srtet.co.th', '42740', NULL, '1234567890', 'ผจผ.วซ', '-', 'วิศวกรรม', NULL, 1, 1),
(48, 7000, '10000078', 'นาย เจษฎา จิ๊ดเจริญ', 'ผู้ช่วยผู้จัดการแผนกวิศวกรรมซ่อมบำรุง', 'วิศวกรรมซ่อมบำรุง', 'MMC', 'แผนกวิศวกรรมซ่อมบำรุง', NULL, NULL, NULL, '1234567890', 'ผชผ.วซ', '-', 'วิศวกรรม', NULL, 1, 1),
(49, 7000, '10000088', 'นาย พีร์ เนียมลาภเนื่อง', 'ผู้ช่วยผู้จัดการแผนกระบบตู้รถไฟฟ้า 2', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(50, 8000, '10000095', 'นาย ธนพงศ์ ศรีโกมุท', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'นสถ.', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(51, 4000, '10000101', 'นาย ณัฐพงษ์ อรรถธรรมสุนทร', 'ผู้จัดการส่วนปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STD', '', 'nutthapong.a@srtet.co.th', '', NULL, '1234567890', 'ผจส.ปส', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(52, 8000, '10000102', 'นาย พลาวุธ สโมสร', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'นสถ.', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(53, 5000, '10000105', 'นาย สมยศ เนตรคำ', 'ผู้จัดการแผนกปฏิบัติการสถานีรถไฟฟ้า 2', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', 'somyot.n@srtet.co.th', '', NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(54, 8000, '10000108', 'นางสาว ศุภพิชาณัฐ เหลี่ยมสมบุญ', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'นสถ.', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(55, 6000, '10000116', 'นาย ภานุศักดิ์ พวงลำเจียก', 'ผู้เชี่ยวชาญประจำส่วนความปลอดภัยและควบคุมคุณภาพ', 'ความปลอดภัยและควบคุมคุณภาพ', 'SQD', '-', NULL, NULL, NULL, '1234567890', '#N/A', '-', 'ภายใต้กำกับกรรมการผู้อำนวยการใหญ่', NULL, 1, 1),
(56, 8000, '10000123', 'นาย ชยพล สารพัฒน์', 'วิศวกรระบบอาณัติสัญญาณ', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'SIG', 'แผนกระบบอาณัติสัญญาณ', NULL, NULL, NULL, '1234567890', 'วศก.อส', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(57, 8000, '10000125', 'นาย เจริญ เป้กลาง', 'วิศวกรระบบจัดเก็บค่าโดยสารอัตโนมัติ', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'AFC', 'แผนกระบบจัดเก็บค่าโดยสารอัตโนมัติ', NULL, NULL, NULL, '1234567890', 'วศก.จส', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(58, 9000, '10000126', 'นาย ชนายุส ทุ่งพรวญ', 'ช่างเทคนิคระบบจัดเก็บค่าโดยสารอัตโนมัติอาวุโส', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'AFC', 'แผนกระบบจัดเก็บค่าโดยสารอัตโนมัติ', NULL, NULL, NULL, '1234567890', 'ชทอ.จส', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(59, 9000, '10000128', 'นาย สุชาญ สัมมาพิทักษ์', 'ช่างเทคนิคระบบจัดเก็บค่าโดยสารอัตโนมัติอาวุโส', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'AFC', 'แผนกระบบจัดเก็บค่าโดยสารอัตโนมัติ', NULL, NULL, NULL, '1234567890', 'ชทอ.จส', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(60, 9000, '10000129', 'นาย สุรเชฐ ชูเกิด', 'ช่างเทคนิคระบบจ่ายกำลังไฟฟ้าอาวุโส', 'ระบบรางและจ่ายกำลังไฟฟ้า', 'PSY', 'แผนกระบบจ่ายกำลังไฟฟ้า', NULL, NULL, NULL, '1234567890', 'ชทอ.จฟ', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(61, 9000, '10000130', 'นาย กวี เชาวน์ประเสริฐ', 'ช่างเทคนิคระบบตู้รถไฟฟ้าอาวุโส', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'ชทอ.รฟ', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(62, 8000, '10000131', 'นาย ศักดิ์ชาย ไก่ทอง', 'วิศวกรระบบตู้รถไฟฟ้า', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'วศก.รฟ', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(63, 8000, '10000133', 'นาย อดิศักดิ์ ทีฆาวงค์', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'นสถ.', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(64, 8000, '10000134', 'นาย พจน์สุพร สินธำรงรักษ์', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'นสถ.', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(65, 8000, '10000135', 'นางสาว สุกัญญา จวนชัยภูมิ', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'นสถ.', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(66, 8000, '10000140', 'นางสาว นิชาภา เดชะอนันต์', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'นสถ.', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(67, 8000, '10000141', 'นาย กิตติภูมิ ธรรมสิทธิ์', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'นสถ.', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(68, 8000, '10000142', 'นาย ประสบชัย วิจิตรตระการสม', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'นสถ.', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(69, 8000, '10000143', 'นาย เสริมศักดิ์ วงษ์กอบศิลป์', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'นสถ.', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(70, 8000, '10000145', 'นางสาว อโณทัย มณฑา', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'นสถ.', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(71, 8000, '10000146', 'นาย เศกสรรณ์ ทวดจันทึก', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'นสถ.', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(72, 7000, '10000148', 'นาย พัชฤทธิ์ ปิณฑะคุปต์', 'ผู้ช่วยผู้จัดการแผนกปฏิบัติการเดินรถไฟฟ้า 2', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(73, 7100, '10000150', 'นาย จตุพล ปรุงสินธน', 'หัวหน้าเจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'หน.จนท.คร', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(74, 7100, '10000153', 'นาย โดมธน เพลินบุตร', 'หัวหน้าเจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'หน.จนท.คร', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(75, 7100, '10000155', 'นาย การิณส์ ไชยตัน', 'หัวหน้าเจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'หน.จนท.คร', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(76, 7000, '10000156', 'นาย วสันต์ ชัยชมภู', 'ผู้ช่วยผู้จัดการแผนกปฏิบัติการเดินรถไฟฟ้า 1', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(77, 7100, '10000157', 'นาย ธีรรัตน์ กันสุข', 'หัวหน้าเจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'หน.จนท.คร', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(78, 7100, '10000158', 'นาย สุมิตร พัฒนศรี', 'หัวหน้าควบคุมการเดินรถไฟฟ้า', 'ควบคุมการเดินรถ', 'OCC ', 'แผนกควบคุมการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(79, 7200, '10000164', 'นาย มหรรณพ กำลังศิลป์', 'เจ้าหน้าที่ควบคุมรถไฟฟ้าอาวุโส', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(80, 7100, '10000165', 'นาย เผ่าพงษ์ สถาปนพงษ์', 'หัวหน้าเจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'หน.จนท.คร', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(81, 4000, '10000166', 'นาย โอฬาร อิฐวัฒนถาวรกุล', 'ผู้จัดการแผนกปฏิบัติการเดินรถไฟฟ้า 1/รักษาการผู้จัดการส่วนปฏิบัติการเดินรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', 'oran.i@srtet.co.th', '', NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(82, 7200, '10000168', 'นาย ประเสริฐ คุ้มคลองโยง', 'เจ้าหน้าที่ควบคุมรถไฟฟ้าอาวุโส', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(83, 8000, '10000171', 'นาย ธนิต การุญ', 'วิศวกรระบบตู้รถไฟฟ้าอาวุโส', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'วศอ.รฟ', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(84, 9000, '10000172', 'นาย ภาวัต ปาลวัฒน์', 'ช่างเทคนิคระบบตู้รถไฟฟ้าอาวุโส', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'ชทอ.รฟ', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(85, 7100, '10000178', 'นาย สุธี อินทาราม', 'หัวหน้าเจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'หน.จนท.คร', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(86, 7100, '10000179', 'นาย สุพจน์ สุยะวาด', 'หัวหน้าเจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'หน.จนท.คร', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(87, 7200, '10000185', 'นาย ปุณวิพัชร์ โชติศิรพงศ์', 'เจ้าหน้าที่ความปลอดภัย', 'ความปลอดภัยและควบคุมคุณภาพ', 'SAS', 'แผนกความปลอดภัย', NULL, NULL, NULL, '1234567890', '#N/A', '-', 'ภายใต้กำกับกรรมการผู้อำนวยการใหญ่', NULL, 1, 1),
(88, 7200, '10000186', 'นาย ปริญญา ธรรมยา', 'เจ้าหน้าที่ควบคุมรถไฟฟ้าอาวุโส', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(89, 7200, '10000187', 'นาย ถนอม มิตรชื่น', 'เจ้าหน้าที่ควบคุมรถไฟฟ้าอาวุโส', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(90, 7200, '10000188', 'นาย จิรวิชญ์ ใคร่ครวญ', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า ', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(91, 7200, '10000189', 'นาย ธัญพิสิษฐ์ จันทร์ทิพย์', 'เจ้าหน้าที่ควบคุมรถไฟฟ้าอาวุโส', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(92, 7200, '10000191', 'นาย ปรีชา โชติรัตน์', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า ', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(93, 7000, '10000195', 'นาย มีเกียรติ เชื้อถาวร', 'ผู้ช่วยผู้จัดการแผนกปฏิบัติการสถานีรถไฟฟ้า 1', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(94, 8000, '10000201', 'นาย ต่อบุญ วจนานนท์', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'นสถ.', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(95, 8000, '10000204', 'นาย วังสิทธิ์ โตสม', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'นสถ.', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(96, 7000, '10000211', 'นางสาว พัชรพรรณ อู่ศิริสมบัติ', 'ผู้ช่วยผู้จัดการแผนกปฏิบัติการสถานีรถไฟฟ้า 3', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(97, 8000, '10000216', 'นางสาว ภิรญา ชัยสนิท', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'นสถ.', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(98, 5000, '10000224', 'นาง สุกัญญา โชติกะนาวิน', 'ผู้จัดการแผนกควบคุมคุณภาพ', 'ความปลอดภัยและควบคุมคุณภาพ', 'QCS', 'แผนกควบคุมคุณภาพ', NULL, NULL, NULL, '1234567890', '#N/A', '-', 'ภายใต้กำกับกรรมการผู้อำนวยการใหญ่', NULL, 1, 1),
(99, 6000, '10000232', 'นาย เจษฎา อุปโยคิน', 'ผู้เชี่ยวชาญฝ่ายระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ่า', '-', 'ERD', '-', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(100, 9000, '10000240', 'นาย ยุทธิพงษ์ เจริญศิริ', 'ช่างเทคนิคระบบอุปกรณ์ในโรงซ่อมบำรุงอาวุโส', 'งานซ่อมบำรุงรถไฟฟ้า', 'DWS', 'แผนกระบบอุปกรณ์ในโรงซ่อมบำรุง', NULL, NULL, NULL, '1234567890', 'ชทอ.อซ', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(101, 8000, '10000242', 'นาย เอก เกตุทัต', 'วิศวกรระบบตู้รถไฟฟ้าอาวุโส', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'วศอ.รฟ', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(102, 9000, '10000244', 'นาย วีรศักดิ์ โพธิ์ทอง', 'ช่างเทคนิคระบบตู้รถไฟฟ้า', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'ชทน.รฟ', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(103, 9000, '10000246', 'นาย ธีรศักดิ์ เกษมกิจสุวรรณ', 'ช่างเทคนิคระบบตู้รถไฟฟ้าอาวุโส', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'ชทอ.รฟ', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(104, 9000, '10000247', 'นาย จันสี โคกน้อย', 'ช่างเทคนิคระบบตู้รถไฟฟ้า', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'ชทน.รฟ', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(105, 9000, '10000250', 'นาย พีรศิลป์ วุฒิศักดิ์', 'ช่างเทคนิคระบบตู้รถไฟฟ้า', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'ชทน.รฟ', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(106, 8000, '10000252', 'นาย ณัฐพงศ์ คงพันธ์', 'วิศวกรระบบตู้รถไฟฟ้า', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'วศก.รฟ', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(107, 9000, '10000253', 'นาย ชิตพล พรหมดนตรี', 'ช่างเทคนิคระบบตู้รถไฟฟ้า', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'ชทน.รฟ', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(108, 9000, '10000257', 'นาย วิทยา ยางนอก', 'ช่างเทคนิคระบบตู้รถไฟฟ้าอาวุโส', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'ชทอ.รฟ', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(109, 9000, '10000258', 'นาย อภิสิทธิ์ ยิ่งนิยม', 'ช่างเทคนิคระบบตู้รถไฟฟ้าอาวุโส', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'ชทอ.รฟ', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(110, 8000, '10000261', 'นาย ทนงศักดิ์ หมุดหละ', 'วิศวกรระบบตู้รถไฟฟ้า', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'วศก.รฟ', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(111, 9000, '10000265', 'นาย รชต พันธุ์อำไพ', 'ช่างเทคนิคระบบตู้รถไฟฟ้าอาวุโส', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'ชทอ.รฟ', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(112, 7200, '10000267', 'ว่าที่ ร.ท. สุรภากร วิมานรัตน์ ร.น.', 'เจ้าหน้าที่ความปลอดภัยอาวุโส', 'ความปลอดภัยและควบคุมคุณภาพ', 'SAS', 'แผนกความปลอดภัย', NULL, NULL, NULL, '1234567890', '#N/A', '-', 'ภายใต้กำกับกรรมการผู้อำนวยการใหญ่', NULL, 1, 1),
(113, 9000, '10000268', 'นาย สายชล โอนแก้ว', 'ช่างเทคนิคระบบโทรคมนาคมอาวุโส', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'COM', 'แผนกระบบโทรคมนาคม', NULL, NULL, NULL, '1234567890', 'ชทอ.ทค', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(114, 9000, '10000269', 'นาย บพิตร พาทีทิน', 'ช่างเทคนิคระบบโทรคมนาคมอาวุโส', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'COM', 'แผนกระบบโทรคมนาคม', NULL, NULL, NULL, '1234567890', 'ชทอ.ทค', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(115, 9000, '10000270', 'นาย วัลลภ ทุ่งลาด', 'ช่างเทคนิคระบบโทรคมนาคมอาวุโส', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'COM', 'แผนกระบบโทรคมนาคม', NULL, NULL, NULL, '1234567890', 'ชทอ.ทค', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(116, 7100, '10000275', 'นาย เฉลิมพล จันทร์ส่องแสง', 'หัวหน้าเจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'หน.จนท.คร', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(117, 7200, '10000276', 'นาย ชนินทร์ เทิดคงพันธุ์', 'เจ้าหน้าที่ควบคุมรถไฟฟ้าอาวุโส', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(118, 5000, '10000278', 'นาย เผดิมษิณ ลิ่มวงศ์', 'ผู้จัดการแผนกบัญชัทรัพย์สิน', 'พัสดุและบริหารทรัพย์สิน', 'ASA', 'แผนกบัญชีทรัพย์สิน', NULL, NULL, NULL, '1234567890', '#N/A', 'บัญชีและการเงิน', 'บริหาร', NULL, 1, 1),
(119, 9000, '10000280', 'นาย กิตติพงษ์ ประเสริฐสุข', 'ช่างเทคนิคระบบวิศวกรรมประกอบอาคารอาวุโส', 'ระบบโครงสร้างพื้นฐาน', 'BES', 'แผนกระบบวิศวกรรมประกอบอาคาร', NULL, NULL, NULL, '1234567890', 'ชทอ.วค', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(120, 7000, '10000288', 'นางสาว ปฏิมาพร เหล่ากาสี', 'ผู้ช่วยผู้จัดการแผนกที่พัสดุ', 'พัสดุและบริหารทรัพย์สิน', 'STR', 'แผนกพัสดุ', NULL, NULL, NULL, '1234567890', '#N/A', 'บัญชีและการเงิน', 'บริหาร', NULL, 1, 1),
(121, 5000, '10000291', 'นาย ณัฏฐกิตติ์ ท่อเจริญพานิชย์', 'ผู้จัดการแผนกระบบโทรคมนาคม', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'COM', 'แผนกระบบโทรคมนาคม', NULL, NULL, NULL, '1234567890', 'ผจผ.ทค', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(122, 8000, '10000294', 'นาย สุริยา ทองน้อย', 'วิศวกรระบบอาณัติสัญญาณ', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'SIG', 'แผนกระบบอาณัติสัญญาณ', NULL, NULL, NULL, '1234567890', 'วศก.อส', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(123, 9000, '10000295', 'นาย ศักดิ์ธนัช สิทธิ์ภูแสนใบ', 'ช่างเทคนิคระบบจัดเก็บค่าโดยสารอัตโนมัติอาวุโส', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'AFC', 'แผนกระบบจัดเก็บค่าโดยสารอัตโนมัติ', NULL, NULL, NULL, '1234567890', 'ชทอ.จส', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(124, 9000, '10000296', 'นาย ศราวุธ แท่นศิลา', 'ช่างเทคนิคระบบจัดเก็บค่าโดยสารอัตโนมัติอาวุโส', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'AFC', 'แผนกระบบจัดเก็บค่าโดยสารอัตโนมัติ', NULL, NULL, NULL, '1234567890', 'ชทอ.จส', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(125, 9000, '10000298', 'นาย นพพล ไกวัลกฤติยากุล', 'ช่างเทคนิคระบบจัดเก็บค่าโดยสารอัตโนมัติอาวุโส', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'AFC', 'แผนกระบบจัดเก็บค่าโดยสารอัตโนมัติ', NULL, NULL, NULL, '1234567890', 'ชทอ.จส', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(126, 8000, '10000300', 'นาย วีรยุทธ บุญมาก', 'วิศวกรระบบตู้รถไฟฟ้า', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'วศก.รฟ', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(127, 8000, '10000301', 'นาย ไพศาล เรืองสา', 'วิศวกรระบบตู้รถไฟฟ้า', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'วศก.รฟ', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(128, 9000, '10000302', 'นาย เสถียร แก้วเฮียง', 'ช่างเทคนิคระบบตู้รถไฟฟ้าอาวุโส', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'ชทอ.รฟ', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(129, 9000, '10000306', 'นาย คชาชัย อารีย์', 'ช่างเทคนิคระบบโทรคมนาคมอาวุโส', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'COM', 'แผนกระบบโทรคมนาคม', NULL, NULL, NULL, '1234567890', 'ชทอ.ทค', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(130, 9000, '10000312', 'นาย แบงค์ ชนะยุทธ', 'ช่างเทคนิคระบบตู้รถไฟฟ้า', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'ชทน.รฟ', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(131, 9000, '10000313', 'นาย ทักษิณ ออทอศรี', 'ช่างเทคนิคระบบอาณัติสัญญาณอาวุโส', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'SIG', 'แผนกระบบอาณัติสัญญาณ', NULL, NULL, NULL, '1234567890', 'ชทอ.อส', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(132, 7000, '10000314', 'นาย สุรเชษฎ์ เปียวิเศษ', 'ผู้ช่วยผู้จัดการแผนกระบบอาณัติสัญญาณ', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'SIG', 'แผนกระบบอาณัติสัญญาณ', NULL, NULL, NULL, '1234567890', 'ผชผ.อส', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(133, 9000, '10000316', 'นาย ชัยวัฒน์ วรรณโต', 'ช่างเทคนิคระบบอาณัติสัญญาณอาวุโส', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'SIG', 'แผนกระบบอาณัติสัญญาณ', NULL, NULL, NULL, '1234567890', 'ชทอ.อส', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(134, 9000, '10000325', 'นาย ภูเบศ ทองละมุน', 'ช่างเทคนิคระบบโครงสร้างพื้นฐานอาวุโส', 'ระบบโครงสร้างพื้นฐาน', 'CIV', 'แผนกระบบโครงสร้างพื้นฐาน', NULL, NULL, NULL, '1234567890', 'ชทอ.คพ', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(135, 9000, '10000327', 'นาย ขจรเกียรติ เกตดำ', 'ช่างเทคนิคระบบรางและระบบจ่ายไฟเหนือรางอาวุโส', 'ระบบรางและจ่ายกำลังไฟฟ้า', 'TRW', 'แผนกระบบรางและระบบจ่ายไฟเหนือราง', NULL, NULL, NULL, '1234567890', 'ชทอ.รจ', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(136, 9000, '10000328', 'นาย วันชัย ทวีนิธิสุนทร', 'ช่างเทคนิคระบบรางและระบบจ่ายไฟเหนือรางอาวุโส', 'ระบบรางและจ่ายกำลังไฟฟ้า', 'TRW', 'แผนกระบบรางและระบบจ่ายไฟเหนือราง', NULL, NULL, NULL, '1234567890', 'ชทอ.รจ', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(137, 9000, '10000329', 'นาย เมธาสิทธิ์ พิริยเกษมวงศ์', 'ช่างเทคนิคระบบรางและระบบจ่ายไฟเหนือรางอาวุโส', 'ระบบรางและจ่ายกำลังไฟฟ้า', 'TRW', 'แผนกระบบรางและระบบจ่ายไฟเหนือราง', NULL, NULL, NULL, '1234567890', 'ชทอ.รจ', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(138, 9000, '10000331', 'นาย สมภพ มีปากดี', 'ช่างเทคนิคระบบรางและระบบจ่ายไฟเหนือรางอาวุโส', 'ระบบรางและจ่ายกำลังไฟฟ้า', 'TRW', 'แผนกระบบรางและระบบจ่ายไฟเหนือราง', NULL, NULL, NULL, '1234567890', 'ชทอ.รจ', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(139, 8000, '10000332', 'นาย บัณฑิต สูนกลาง', 'วิศวกรระบบรางและระบบจ่ายไฟเหนือราง', 'ระบบรางและจ่ายกำลังไฟฟ้า', 'TRW', 'แผนกระบบรางและระบบจ่ายไฟเหนือราง', NULL, NULL, NULL, '1234567890', 'วศก.รจ', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(140, 9000, '10000333', 'นาย เอนก คุณจรูญ', 'ช่างเทคนิคระบบรางและระบบจ่ายไฟเหนือรางอาวุโส', 'ระบบรางและจ่ายกำลังไฟฟ้า', 'TRW', 'แผนกระบบรางและระบบจ่ายไฟเหนือราง', NULL, NULL, NULL, '1234567890', 'ชทอ.รจ', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(141, 7200, '10000340', 'นาย สุทธิลักษณ์ เอี่ยมต้นวงศ์', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า ', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(142, 8000, '10000344', 'นาย สุรศักดิ์ ชินานุปกรณ์', 'วิศวกรระบบโทรคมนาคมอาวุโส', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'COM', 'แผนกระบบโทรคมนาคม', NULL, NULL, NULL, '1234567890', 'วศอ.ทค', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(143, 3000, '10000348', 'นาย วรเทพ หวานระรื่น', 'ผู้อำนวยการฝ่ายวางแผนและกลยุทธ์องค์กร', 'ระบบเทคโนโลยีสารสนเทศ', 'PCD', '-', 'woratep.h@srtet.co.th', '', NULL, '1234567890', 'ผอฝ.วก', 'วางแผนและกลยุทธ์องค์กร', 'ภายใต้กำกับกรรมการผู้อำนวยการใหญ่', 'CIS001', 1, 1),
(144, 7000, '10000351', 'นางสาว ทิพยรัตน์ ริยาพันธ์', 'ผู้ช่วยผู้จัดการแผนกวิศวกรรมซ่อมบำรุง', 'วิศวกรรมซ่อมบำรุง', 'MMC', 'แผนกวิศวกรรมซ่อมบำรุง', NULL, NULL, NULL, '1234567890', 'ผชผ.วซ', '-', 'วิศวกรรม', NULL, 1, 1),
(145, 8100, '10000353', 'นาย วรายุทธ เชียงแรง', 'วิศวกรแผนกวิศวกรรมซ่อมบำรุงอาวุโส', 'วิศวกรรมซ่อมบำรุง', 'MMC', 'แผนกวิศวกรรมซ่อมบำรุง', NULL, NULL, NULL, '1234567890', 'วศอ.วซ', '-', 'วิศวกรรม', NULL, 1, 1),
(146, 8000, '10000355', 'นาย สุริยา วิทยารัฐ', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'นสถ.', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(147, 8000, '10000357', 'นางสาว ธีรา ชีพสวัสดิ์', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'นสถ.', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(148, 8000, '10000361', 'นางสาว เจนจิรา ฆ้องอินตะ', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'นสถ.', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(149, 4000, '10000363', 'นาย วัฒนา ขันธิโชติ', 'ผู้จัดการส่วนปฏิบัติการรักษาความปลอดภัย', 'ปฏิบัติการรักษาความปลอดภัย', 'SED', '-', 'wattana.k@srtet.co.th', '42202', NULL, '1234567890', 'ผจส.รป', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(150, 8000, '10000364', 'นางสาว กัญชนก วงษ์บุญช่วย', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'ผช.นส', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(151, 8000, '10000366', 'นางสาว สุวะดี บุญเติม', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'นสถ.', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(152, 8000, '10000368', 'นางสาว วีนัส สุขเสริม', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'นสถ.', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(153, 8000, '10000375', 'นางสาว แก้วกมล จุณจันทร์ขาว', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'ผช.นส', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(154, 8000, '10000378', 'นางสาว เกษร บุญปก', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'นสถ.', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(155, 8000, '10000380', 'นาย ฟลุคเม้ง คอง', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'นสถ.', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(156, 8000, '10000381', 'นางสาว ธรรศญา ชอุ่มประโคน', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'นสถ.', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(157, 8000, '10000382', 'นางสาว ทิภา แก้ววงศ์', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'นสถ.', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(158, 8000, '10000383', 'นาย ดนุพล จันทัน', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'นสถ.', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(159, 8000, '10000387', 'นางสาว พรรณธิพา แก้วน้ำเย็น', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'นสถ.', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(160, 8000, '10000391', 'นาย ณัฐกมล นามศร', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'นสถ.', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(161, 8000, '10000393', 'นางสาว ชยากร ทองวัน', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'นสถ.', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(162, 8000, '10000394', 'นางสาว ศิริวรรณ ปานเคลือบ', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'นสถ.', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(163, 8000, '10000397', 'นางสาว ชนัญชิดา เครือวัลย์', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'นสถ.', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(164, 8000, '10000401', 'นาง ธาริณี ศันธนะ', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'นสถ.', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(165, 8000, '10000402', 'นาย เชาวรัตน์ แสงดี', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'นสถ.', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(166, 9000, '10000406', 'นาย ประจักษ์ เหรียญเชย', 'ช่างเทคนิคระบบจัดเก็บค่าโดยสารอัตโนมัติ', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'AFC', 'แผนกระบบจัดเก็บค่าโดยสารอัตโนมัติ', NULL, NULL, NULL, '1234567890', 'ชทน.จส', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(167, 8000, '10000407', 'นาย เอนก ไหมพรม', 'วิศวกรระบบจัดเก็บค่าโดยสารอัตโนมัติ', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'AFC', 'แผนกระบบจัดเก็บค่าโดยสารอัตโนมัติ', NULL, NULL, NULL, '1234567890', 'วศก.จส', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(168, 7000, '10000408', 'นาย พิสิษฐ์ หน่อสนาม', 'ผู้ช่วยผู้จัดการแผนกระบบจัดเก็บค่าโดยสารอัตโนมัติ', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'AFC', 'แผนกระบบจัดเก็บค่าโดยสารอัตโนมัติ', NULL, NULL, NULL, '1234567890', 'ผชผ.จส', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(169, 5000, '10000410', 'นางสาว พิมพ์ผกา มาสมบูรณ์', 'ผู้จัดการแผนกสื่อสารองค์กรและลูกค้าสัมพันธ์', 'สื่อสารองค์กรและลูกค้าสัมพันธ์', 'CCS', 'แผนกสื่อสารองค์กรและลูกค้าสัมพันธ์', NULL, NULL, NULL, '1234567890', '#N/A', 'ธุรกิจองค์กร', 'บริหาร', NULL, 1, 1),
(170, 7200, '10000411', 'นางสาว อนัญญา อรรถธรรมสุนทร', 'เจ้าหน้าที่สื่อสารองค์กรและลูกค้าสัมพันธ์อาวุโส', 'สื่อสารองค์กรและลูกค้าสัมพันธ์', 'CCS', 'แผนกสื่อสารองค์กรและลูกค้าสัมพันธ์', NULL, NULL, NULL, '1234567890', '#N/A', 'ธุรกิจองค์กร', 'บริหาร', NULL, 1, 1),
(171, 7000, '10000415', 'นางสาว เสาวลักษณ์ เกิดทวี', 'ผู้ช่วยผู้จัดการแผนกจัดการรายได้', 'ระบบจัดการรายได้', 'REM', 'แผนกจัดการรายได้', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(172, 5000, '10000416', 'นาย ทะนงยุทธ์ พุกกณะสุต', 'ผู้จัดการแผนกจัดการรายได้', 'ระบบจัดการรายได้', 'REM', 'แผนกจัดการรายได้', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(173, 8000, '10000426', 'นางสาว นรินทร์ศรา อัฐติธรารัตน์', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'นสถ.', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(174, 8000, '10000427', 'นาย อนวัฒน์ วิเศษละคร', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'นสถ.', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(175, 7000, '10000432', 'นางสาว ศิริญญา คลื่นแก้ว', 'ผู้ช่วยผู้จัดการแผนกปฏิบัติการสถานีรถไฟฟ้า 2', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(176, 3000, '10000438', 'นาง ประภาภรณ์ คชรินทร์', 'ผู้อำนวยการฝ่ายปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการสถานีรถไฟฟ้า', 'SOD', '-', 'prapaporn.k@srtet.co.th', '', NULL, '1234567890', 'ผอฝ.ปส.', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(177, 4000, '10000442', 'นาย อาศิส นาคะเกศ', 'ผู้จัดการส่วนสื่อสารองค์กรและลูกค้าสัมพันธ์ ', 'สื่อสารองค์กรและลูกค้าสัมพันธ์', 'CCD', '-', 'Asit.n@srtet.co.th', '', NULL, '1234567890', '#N/A', 'ธุรกิจองค์กร', 'บริหาร', NULL, 1, 1),
(178, 5000, '10000444', 'นางสาว จรรยา ชำนาญ', 'ผู้จัดการแผนกพัสดุ', 'พัสดุและบริหารทรัพย์สิน', 'STR', 'แผนกพัสดุ', NULL, NULL, NULL, '1234567890', '#N/A', 'บัญชีและการเงิน', 'บริหาร', NULL, 1, 1),
(179, 7200, '10000446', 'จ.ส.ต.หญิง กาญจนา อาษายุทธ', 'เจ้าหน้าที่รักษาความปลอดภัยอาวุโส', 'ปฏิบัติการรักษาความปลอดภัย', 'SES', 'แผนกรักษาความปลอดภัย', NULL, NULL, NULL, '1234567890', 'จนอ.รป', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(180, 7200, '10000449', 'นาย ธีรธัชช์ สาแก้ว', 'เจ้าหน้าที่ความปลอดภัยอาวุโส', 'ความปลอดภัยและควบคุมคุณภาพ', 'SAS', 'แผนกความปลอดภัย', NULL, NULL, NULL, '1234567890', '#N/A', '-', 'ภายใต้กำกับกรรมการผู้อำนวยการใหญ่', NULL, 1, 1),
(181, 7200, '10000450', 'นาย สมศักดิ์ ประเสริฐสังข์', 'เจ้าหน้าที่รักษาความปลอดภัยอาวุโส', 'ปฏิบัติการรักษาความปลอดภัย', 'SES', 'แผนกรักษาความปลอดภัย', NULL, NULL, NULL, '1234567890', 'จนอ.รป', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(182, 7200, '10000456', 'นางสาว ณัฐณิชาช์ เอี่ยมเขียว', 'เจ้าหน้าที่กลยุทธ์การตลาดและพัฒนาธุรกิจอาวุโส', 'การตลาดและพัฒนาธุรกิจ', 'SMB', 'แผนกกลยุทธ์การตลาดและพัฒนาธุรกิจ', NULL, NULL, NULL, '1234567890', '#N/A', 'ธุรกิจองค์กร', 'บริหาร', NULL, 1, 1),
(183, 4000, '10000457', 'นางสาว วนัชพร จามิต', 'ผู้จัดการส่วนบัญชีและการเงิน', 'งานบัญชีและการเงิน', 'ACF', '-', 'vanatchaporn.j@srtet.co.th', '4234', NULL, '1234567890', '#N/A', 'บัญชีและการเงิน', 'บริหาร', NULL, 1, 1),
(184, 5000, '10000458', 'นาย เลิศชาย ทองสุข', 'ผู้จัดการแผกระบบรางและระบบจ่ายไฟเหนือราง', 'ระบบรางและจ่ายกำลังไฟฟ้า', 'TRW', 'แผนกระบบรางและระบบจ่ายไฟเหนือราง', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(185, 9000, '10000459', 'นาย ทรงพล ถิ่นถาน', 'ช่างเทคนิคระบบจัดเก็บค่าโดยสารอัตโนมัติ', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'AFC', 'แผนกระบบจัดเก็บค่าโดยสารอัตโนมัติ', NULL, NULL, NULL, '1234567890', 'ชทน.จส', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(186, 9000, '10000460', 'นาย กฤตย์ พวงนาค', 'ช่างเทคนิคระบบอาณัติสัญญาณอาวุโส', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'SIG', 'แผนกระบบอาณัติสัญญาณ', NULL, NULL, NULL, '1234567890', 'ชทอ.อส', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(187, 7200, '10000464', 'นาย ชนสิษฎ์ แวดล้อม', 'เจ้าหน้าที่ความปลอดภัย', 'ความปลอดภัยและควบคุมคุณภาพ', 'SAS', 'แผนกความปลอดภัย', NULL, NULL, NULL, '1234567890', '#N/A', '-', 'ภายใต้กำกับกรรมการผู้อำนวยการใหญ่', NULL, 1, 1),
(188, 8100, '10000465', 'นาย จิตต์ประภัทร ศรีนวล', 'วิศวกรแผนกวิศวกรรมซ่อมบำรุงอาวุโส', 'วิศวกรรมซ่อมบำรุง', 'MMC', 'แผนกวิศวกรรมซ่อมบำรุง', NULL, NULL, NULL, '1234567890', 'วศอ.วซ', '-', 'วิศวกรรม', NULL, 1, 1),
(189, 5000, '10000466', 'นางสาว นีรนุช อารีราชการัณย์', 'ผู้จัดการแผนกระบบจัดเก็บค่าโดยสารอัตโนมัติ\n/รักษาการผู้จัดการแผนกระบบอาณัติสัญญาณ', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'AFC', 'แผนกระบบจัดเก็บค่าโดยสารอัตโนมัติ', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(190, 7000, '10000467', 'นาย ปริวัต อัครกุล', 'ผู้ช่วยผู้จัดการแผนกระบบวิศวกรรมประกอบอาคาร', 'ระบบโครงสร้างพื้นฐาน', 'BES', 'แผนกระบบวิศวกรรมประกอบอาคาร', NULL, NULL, NULL, '1234567890', 'ผชผ.วค', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(191, 8000, '10000470', 'นาย ภัทรพันธุ์ คำมาก', 'วิศวกรระบบโทรคมนาคม', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'COM', 'แผนกระบบโทรคมนาคม', NULL, NULL, NULL, '1234567890', 'วศก.ทค', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(192, 7100, '10000478', 'นางสาว ภูษณิศา กลิ่นอุบล', 'หัวหน้าเจ้าหน้าที่ควบคุมรถไฟฟ้า ', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(193, 5000, '10000479', 'นางสาว นภัสราพร เด่นพงศ์พันธุ์', 'ผู้จัดการแผนกฝึกอบรมและพัฒนาอาวุโส', 'ฝึกอบรมและพัฒนา', 'TRD', 'แผนกฝึกอบรมและพัฒนา', NULL, NULL, NULL, '1234567890', '#N/A', 'ทรัพยากรบุคคลและอำนวยการ', 'บริหาร', NULL, 1, 1),
(194, 7200, '10000480', 'นาง รวิวรรณ เชื้อฉ่ำหลวง', 'เจ้าหน้าที่รักษาความปลอดภัยอาวุโส', 'ปฏิบัติการรักษาความปลอดภัย', 'SES', 'แผนกรักษาความปลอดภัย', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(195, 4000, '10000481', 'นาย กรกานต์ วรธรกุล', 'ผู้จัดการส่วนการตลาดและพัฒนาธุรกิจ', 'การตลาดและพัฒนาธุรกิจ', 'MBD', '-', 'kornkarn.w@srtet.co.th', '', NULL, '1234567890', '#N/A', 'ธุรกิจองค์กร', 'บริหาร', NULL, 1, 1),
(196, 7100, '10000485', 'นาย สมชาย พรมกะจีน', 'หัวหน้าเจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(197, 9000, '10000487', 'นาย สุรศักดิ์ กิติกาศ', 'ช่างเทคนิคระบบตู้รถไฟฟ้าอาวุโส', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'ชทอ.รฟ', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(198, 7000, '10000489', 'นางสาว สรียา ทวีพูล', 'ผู้ช่วยผู้จัดการแผนกความปลอดภัย', 'ความปลอดภัยและควบคุมคุณภาพ', 'SAS', 'แผนกความปลอดภัย', NULL, NULL, NULL, '1234567890', '#N/A', '-', 'ภายใต้กำกับกรรมการผู้อำนวยการใหญ่', NULL, 1, 1),
(199, 3000, '10000494', 'นาย วศิน วรรณพฤกษ์', 'ผู้อำนวยการฝ่ายธุรกิจองค์กร ', '', 'CBD', '-', 'wasin.v@srtet.co.th', '', NULL, '1234567890', 'ผอฝ.ธอ', 'ธุรกิจองค์กร', 'บริหาร', NULL, 1, 1),
(200, 7200, '10000495', 'นาย พรเทพ โพธิ์เขียว', 'เจ้าหน้าที่พัสดุอาวุโส', 'พัสดุและบริหารทรัพย์สิน', 'STR', 'แผนกพัสดุ', NULL, NULL, NULL, '1234567890', '#N/A', 'บัญชีและการเงิน', 'บริหาร', NULL, 1, 1),
(201, 8000, '10000496', 'นาย ปิยบุตร ธีระปุญโญ', 'วิศวกรระบบรางและระบบจ่ายไฟเหนือรางอาวุโส', 'ระบบรางและจ่ายกำลังไฟฟ้า', 'TRW', 'แผนกระบบรางและระบบจ่ายไฟเหนือราง', NULL, NULL, NULL, '1234567890', 'วศอ.รจ', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(202, 8000, '10000497', 'นางสาว ทิพย์อาภา ฌายีเนตร', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(203, 8000, '10000498', 'นางสาว วัชราวลัย พิเรนทร', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(204, 7200, '10000499', 'นาย ศรัญ หมื่นรัญญ์', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(205, 8000, '10000500', 'นางสาว ธัญพิชชา ทองหอม', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(206, 8000, '10000501', 'นางสาว วันเพ็ญ เจียประดับ', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(207, 7200, '10000508', 'นาย ธีรยุตร์ ตันประภาภรณ์', 'เจ้าหน้าที่ควบคุมรถไฟฟ้าอาวุโส', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(208, 8000, '10000509', 'นาย ทรัพย์ทวี เฟื่องศิริ', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(209, 9000, '10000514', 'นาย นรินทร์ธร ริยาพันธ์', 'ช่างเทคนิคระบบตู้รถไฟฟ้า', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'ชทน.รฟ', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(210, 5000, '10000518', 'นางสาว ณัฐรินทร์ หวังจินดามณี', 'ผู้จัดการแผนกกลยุทธ์การตลาดและพัฒนาธุรกิจ', 'การตลาดและพัฒนาธุรกิจ', 'SMB', 'แผนกกลยุทธ์การตลาดและพัฒนาธุรกิจ', NULL, NULL, NULL, '1234567890', '#N/A', 'ธุรกิจองค์กร', 'บริหาร', NULL, 1, 1),
(211, 7200, '10000519', 'นางสาว เพ็ญจันทร์ เจริญวงค์', 'เจ้าหน้าที่สื่อสารองค์กรและลูกค้าสัมพันธ์อาวุโส', 'สื่อสารองค์กรและลูกค้าสัมพันธ์', 'CCS', 'แผนกสื่อสารองค์กรและลูกค้าสัมพันธ์', NULL, NULL, NULL, '1234567890', '#N/A', 'ธุรกิจองค์กร', 'บริหาร', NULL, 1, 1),
(212, 4000, '10000520', 'นางสาว เนตรนพิศ ประทุม', 'ผู้จัดการส่วนเลขานุการและการประชุม', 'เลขานุการและการประชุม', 'EXO', '-', 'netnapis.p@srtet.co.th', '42204', NULL, '1234567890', '#N/A', 'สำนักกรรมการผู้อำนวยการใหญ่', 'ภายใต้กำกับกรรมการผู้อำนวยการใหญ่', NULL, 1, 1),
(213, 7200, '10000525', 'นางสาว ภัทร์สินี แตงเทศ', 'เจ้าหน้าที่ความปลอดภัย', 'ความปลอดภัยและควบคุมคุณภาพ', 'SAS', 'แผนกความปลอดภัย', NULL, NULL, NULL, '1234567890', '#N/A', '-', 'ภายใต้กำกับกรรมการผู้อำนวยการใหญ่', NULL, 1, 1),
(214, 7200, '10000530', 'นาง วันวิสา เฟื่องศิริ', 'เจ้าหน้าที่ธุรการ', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(215, 3000, '10000532', 'นางสาว ธนิษฐา สุวรรณพงษ์', 'ผู้อำนวยการฝ่ายสำนักกรรมการผู้อำนวยการใหญ่', 'เลขานุการและการประชุม', 'EXD', '-', 'tanidtha.s@srtet.co.th', '', NULL, '1234567890', 'ผอฝ.กญ', 'สำนักกรรมการผู้อำนวยการใหญ่', 'ภายใต้กำกับกรรมการผู้อำนวยการใหญ่', NULL, 1, 1),
(216, 5000, '10000533', 'นางสาว ปฐพร ชนะพันธุ์', 'ผู้จัดการแผนกระบบอุปกรณ์ในโรงซ่อมบำรุง', 'งานซ่อมบำรุงรถไฟฟ้า', 'DWS', 'แผนกระบบอุปกรณ์ในโรงซ่อมบำรุง', NULL, NULL, NULL, '1234567890', 'ผจผ.อซ', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(217, 8000, '10000535', 'นางสาว ภทรกมล แก้วมูล', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(218, 8000, '10000546', 'นางสาว จุฑาทิพย์ คำประกอบ', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(219, 8000, '10000547', 'นางสาว อุษา งามเจริญ', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(220, 8000, '10000550', 'นาย ชัยวิวัฒน์ ทองคำแทน', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(221, 8000, '10000551', 'นาย กิตตินันท์ สิงหรา ณ อยุธยา', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(222, 8000, '10000554', 'นาย รัชตพล กลีบขจร', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(223, 7200, '10000555', 'นาย บุญฤทธิ์ เผือกทิมศิริมา', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(224, 8000, '10000557', 'นางสาว รจชรินทร์ ตลับทอง', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(225, 8000, '10000558', 'นาย นันท์ปวิธ อึ้งมีเจริญสุขดี', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(226, 5000, '10000560', 'นาย สุวริศร์ อธิเชฐปรีดียิ่ง', 'ผู้จัดการแผนกโครงการ', 'นโยบาย แผนและบริหารความเสี่ยง', 'PRS', 'แผนกโครงการ', NULL, NULL, NULL, '1234567890', '#N/A', 'วางแผนและกลยุทธ์องค์กร', 'ภายใต้กำกับกรรมการผู้อำนวยการใหญ่', NULL, 1, 1),
(227, 9000, '10000564', 'นาย อนุวัฒน์ เครือน้อย', 'ช่างเทคนิคระบบอุปกรณ์ในโรงซ่อมบำรุงอาวุโส', 'งานซ่อมบำรุงรถไฟฟ้า', 'DWS', 'แผนกระบบอุปกรณ์ในโรงซ่อมบำรุง', NULL, NULL, NULL, '1234567890', 'ชทอ.อซ', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(228, 9000, '10000568', 'นางสาว กุลฑี ทวีพูล', 'ช่างเทคนิคระบบอาณัติสัญญาณอาวุโส', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'SIG', 'แผนกระบบอาณัติสัญญาณ', NULL, NULL, NULL, '1234567890', 'ชทอ.อส', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(229, 4000, '10000571', 'นางสาว จีราภรณ์ พงษ์ธานี', 'ผู้จัดการส่วนจัดซื้อ', 'จัดซื้อ', 'SCM', 'แผนกจัดซื้อ', 'jeeraporn.p@srtet.co.th', '42217', NULL, '1234567890', '#N/A', '-', 'บริหาร', NULL, 1, 1),
(230, 9000, '10000575', 'นาย วรายุทธ บุญผา', 'ช่างเทคนิคระบบวิศวกรรมประกอบอาคารอาวุโส', 'ระบบโครงสร้างพื้นฐาน', 'BES', 'แผนกระบบวิศวกรรมประกอบอาคาร', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1);
INSERT INTO `staff` (`id`, `priority`, `id_no`, `staff_name`, `position`, `dept`, `id_sec`, `sec_name`, `email`, `tel`, `staff_img`, `password`, `position_th`, `division`, `work_group`, `assigned_group`, `rec_status`, `staff_status`) VALUES
(231, 8000, '10000580', 'นาย กวีวัฒน์ อินทร์ฤดี', 'วิศวกรระบบตู้รถไฟฟ้าอาวุโส', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', 'วศอ.รฟ', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(232, 8000, '10000587', 'นาย ชุติพนธ์ สุบรรณภาส', 'วิศวกรระบบรางและระบบจ่ายไฟเหนือรางอาวุโส', 'ระบบรางและจ่ายกำลังไฟฟ้า', 'TRW', 'แผนกระบบรางและระบบจ่ายไฟเหนือราง', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(233, 7100, '10000592', 'นาย ธนายุทธ กรึงไกร', 'หัวหน้าเจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(234, 7200, '10000596', 'นางสาว จุฑามาศ สารีคำ', 'เจ้าหน้าที่สื่อสารองค์กรและลูกค้าสัมพันธ์', 'สื่อสารองค์กรและลูกค้าสัมพันธ์', 'CCS', 'แผนกสื่อสารองค์กรและลูกค้าสัมพันธ์', NULL, NULL, NULL, '1234567890', '#N/A', 'ธุรกิจองค์กร', 'บริหาร', NULL, 1, 1),
(235, 7000, '10000597', 'นาย บุญประครอง อ้วนเสมอ', 'ผู้ช่วยผู้จัดการแผนกสื่อสารองค์กรและลูกค้าสัมพันธ์', 'สื่อสารองค์กรและลูกค้าสัมพันธ์', 'CCS', 'แผนกสื่อสารองค์กรและลูกค้าสัมพันธ์', NULL, NULL, NULL, '1234567890', '#N/A', 'ธุรกิจองค์กร', 'บริหาร', NULL, 1, 1),
(236, 8000, '10000598', 'นาย คำรณ มณีวงศ์', 'วิศวกรระบบโทรคมนาคมอาวุโส', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'COM', 'แผนกระบบโทรคมนาคม', NULL, NULL, NULL, '1234567890', 'วศอ.ทค', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(237, 8000, '10000600', 'นาย จักรพงษ์ มุณีรัตนากร', 'วิศวกรระบบโทรคมนาคมอาวุโส', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'COM', 'แผนกระบบโทรคมนาคม', NULL, NULL, NULL, '1234567890', 'วศอ.ทค', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(238, 7200, '10000603', 'นาย เอกลักษณ์ ประพันธ์พจน์', 'เจ้าหน้าที่แผนกระบบจัดการรายได้อาวุโส', 'ระบบจัดการรายได้', 'REM', 'แผนกจัดการรายได้', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(239, 7200, '10000604', 'นาง ธิวดี พลายเล็ก', 'เจ้าหน้าที่จัดการรายได้', 'ระบบจัดการรายได้', 'REM', 'แผนกจัดการรายได้', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(240, 5000, '10000605', 'นางสาว กฤษยาพร สวนนิสิต', 'ผู้จัดการแผนกนโยบาย แผน และบริหารความเสี่ยง', 'นโยบาย แผนและบริหารความเสี่ยง', 'PPM', 'แผนกนโยบาย แผน และบริหารความเสี่ยง', NULL, NULL, NULL, '1234567890', '#N/A', 'วางแผนและกลยุทธ์องค์กร', 'ภายใต้กำกับกรรมการผู้อำนวยการใหญ่', NULL, 1, 1),
(241, 5000, '10000609', 'นางสาว กฤติยา สุบรรณภาส', 'ผู้จัดการแผนกบริหารทรัพยากรบุคคล', 'ทรัพยากรบุคคล', 'HRM', 'แผนกบริหารทรัพยากรบุคคล', 'kritiya.s@srtet.co.th', '42201', NULL, '1234567890', 'ผจผ.บค', 'ทรัพยากรบุคคลและอำนวยการ', 'บริหาร', 'HRM001', 1, 1),
(242, 8000, '10000617', 'นางสาว จารุวรรณ์ ฌานศรี', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(243, 8000, '10000619', 'นาย อันวาร์ เดะแอ', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(244, 8000, '10000622', 'นาย ศิริชัย ขุนศรีภิรมย์', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(245, 8000, '10000623', 'นาย ชิดชัย ศันธนะ', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(246, 8000, '10000625', 'นางสาว ครินทร จงดีรัฐ', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(247, 9000, '10000629', 'นาย อภิชาติ แสงคำ', 'ช่างฝีมือระบบตู้รถไฟฟ้า', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(248, 9000, '10000630', 'นาย สุทธิศักดิ์ แป๊ะพุฒ', 'ช่างเทคนิคระบบรางและระบบจ่ายไฟเหนือรางอาวุโส', 'ระบบรางและจ่ายกำลังไฟฟ้า', 'TRW', 'แผนกระบบรางและระบบจ่ายไฟเหนือราง', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(249, 9000, '10000632', 'นาย ภราดร แจ่มจิตร์', 'ช่างเทคนิคระบบตู้รถไฟฟ้า', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(250, 8000, '10000634', 'นาย พชร บุญรอด', 'วิศวกรระบบตู้รถไฟฟ้าอาวุโส', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(251, 7000, '10000636', 'นางสาว ทิฆัมพร อริยชาติ', 'ผู้ช่วยผู้จัดการแผนกวิศวกรรมซ่อมบำรุง', 'วิศวกรรมซ่อมบำรุง', 'MMC', 'แผนกวิศวกรรมซ่อมบำรุง', NULL, NULL, NULL, '1234567890', 'ผชผ.วซ', '', 'วิศวกรรม', NULL, 1, 1),
(252, 8000, '10000637', 'นาย ธนากร ทองเทพ', 'วิศวกรระบบอาณัติสัญญาณอาวุโส', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'SIG', 'แผนกระบบอาณัติสัญญาณ', NULL, NULL, NULL, '1234567890', 'วศอ.อส', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(253, 8000, '10000638', 'นาย เสกสรรค์ หินจันทร์', 'วิศวกรระบบโทรคมนาคม', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'COM', 'แผนกระบบโทรคมนาคม', NULL, NULL, NULL, '1234567890', 'วศก.ทค', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(254, 8000, '10000639', 'นาย อุกฤษฎ์ ปุรณรัตน์', 'วิศวกรระบบจัดเก็บค่าโดยสารอัตโนมัติอาวุโส', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'AFC', 'แผนกระบบจัดเก็บค่าโดยสารอัตโนมัติ', NULL, NULL, NULL, '1234567890', 'วศอ.จส', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(255, 7000, '10000640', 'นาย กฤตย์สันต์ เสาร์ชัชวาลย์', 'ผู้ช่วยผู้จัดการแผนกระบบโครงสร้างพื้นฐาน 1', 'ระบบโครงสร้างพื้นฐาน', 'CIV', 'แผนกระบบโครงสร้างพื้นฐาน', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(256, 8000, '10000641', 'นาย ชวินพรรธน์ จินดาวงษ์', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(257, 7100, '10000645', 'ว่าที่ ร.ต. สราวุธ พวงจำปี', 'หัวหน้าเจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(258, 8000, '10000646', 'นาย ภาษกร วาอุทัศน์', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(259, 7000, '10000647', 'นาย เกียรติวัฒน์ ชินบุตรโรจน์ทวี', 'ผู้ช่วยผู้จัดการแผนกระบบรางและระบบจ่ายไฟเหนือราง 2', 'ระบบรางและจ่ายกำลังไฟฟ้า', 'TRW', 'แผนกระบบรางและระบบจ่ายไฟเหนือราง', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(260, 7200, '10000650', 'นางสาว วรางคณา พุทธศรี', 'เจ้าหน้าที่จัดการรายได้', 'ระบบจัดการรายได้', 'REM', 'แผนกจัดการรายได้', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(261, 7200, '10000651', 'นางสาว นิ่มนวล สืบหล้า', 'เจ้าหน้าที่สื่อสารองค์กรและลูกค้าสัมพันธ์', 'สื่อสารองค์กรและลูกค้าสัมพันธ์', 'CCS', 'แผนกสื่อสารองค์กรและลูกค้าสัมพันธ์', NULL, NULL, NULL, '1234567890', '#N/A', 'ธุรกิจองค์กร', 'บริหาร', NULL, 1, 1),
(262, 3000, '10000653', 'นาง ปิยนุช สอนสุภาพ', 'ผู้อำนวยการฝ่ายทรัพยากรบุคคลและอำนวยการ /รักษาการผู้จัดการส่วนธุรการ ', '', 'HCD', '-', 'piyanuch.s@srtet.co.th', '', NULL, '1234567890', 'ผอฝ.ทอ / รก.สธก.', 'ทรัพยากรบุคคลและอำนวยการ', 'บริหาร', NULL, 1, 1),
(263, 5000, '10000654', 'นาง นริศรา ทองใบ', 'ผู้จัดการแผนกอำนวยการและงานสารบรรณ', 'ธุรการ', 'ADM', 'แผนกอำนวยการและงานสารบรรณ', NULL, NULL, NULL, '1234567890', '#N/A', 'ทรัพยากรบุคคลและอำนวยการ', 'บริหาร', NULL, 1, 1),
(264, 2000, '10000655', 'นาย ปราโมทย์ ลิมปิผล', 'รองกรรมการผู้อำนวยการใหญ่ กลุ่มสายงานปฏิบัติการ', '-', 'COO', '-', 'pramote.l@srtet.co.th', '', NULL, '1234567890', 'รอญ.ปก', '-', 'ปฏิบัติการ', 'CIS001', 1, 1),
(265, 7200, '10000656', 'นางสาว ฝน ยะก๊บ', 'เจ้าหน้าที่จัดซื้ออาวุโส', 'จัดซื้อ', 'PRO', 'แผนกจัดซื้อ', NULL, NULL, NULL, '1234567890', '#N/A', '-', 'บริหาร', NULL, 1, 1),
(266, 8000, '10000659', 'นาย ณัฐพงศ์ มั่นสกุล', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(267, 8000, '10000662', 'นางสาว ธนัตถ์ศรณ์ ชั้นดี', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(268, 7100, '10000664', 'นาย จิรเมธ โตเทศ', 'หัวหน้าเจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(269, 7100, '10000665', 'นาย กฤษณะ วรรณดี', 'หัวหน้าเจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(270, 7100, '10000666', 'นาย ศักดิ์ จักรชัย', 'หัวหน้าเจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(271, 7200, '10000673', 'นาย วุฒิชัย ถนอมสินรัตน์', 'เจ้าหน้าที่ควบคุมรถไฟฟ้าอาวุโส', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(272, 7200, '10000674', 'นาย เก่งกาจ ธัญญเจริญ', 'เจ้าหน้าที่ควบคุมรถไฟฟ้าอาวุโส', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(273, 7200, '10000675', 'นาย พิพัฒน์ เนตรสาณ', 'เจ้าหน้าที่บริหารงานทั่วไป', 'ระบบโครงสร้างพื้นฐาน', 'BES', 'แผนกระบบวิศวกรรมประกอบอาคาร', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(274, 8000, '10000677', 'นาย ประสาน วิริยะวัตร', 'วิศวกรระบบตู้รถไฟฟ้า', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(275, 8000, '10000678', 'นาย นพรัตน์ สรงสระแก้ว', 'วิศวกรระบบตู้รถไฟฟ้า', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(276, 8000, '10000679', 'นาย รัฐวุฒิ ศรีหา', 'วิศวกรระบบตู้รถไฟฟ้า', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(277, 5000, '10000680', 'นาย ชำนาญ จันทะราช', 'ผู้จัดการแผนกระบบตู้รถไฟฟ้า', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(278, 9000, '10000682', 'นาย ศุภักษร ซ่อมจันทึก', 'ช่างเทคนิคระบบตู้รถไฟฟ้าอาวุโส', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(279, 5000, '10000684', 'นางสาว ทิพย์สุพร สืบพันธ์', 'เจ้าหน้าที่บัญชีอาวุโส/รักษาการผู้จัดการแผนกบัญชี', 'งานบัญชีและการเงิน', 'ACC', 'แผนกบัญชี', NULL, NULL, NULL, '1234567890', '#N/A', 'บัญชีและการเงิน', 'บริหาร', NULL, 1, 1),
(280, 4000, '10000686', 'นางสาว วารุณี เอี่ยมประดิษฐ์ภัณ', 'ผู้จัดการส่วนระบบจัดการรายได้', 'ระบบจัดการรายได้', 'RED', '', 'varunee.a@srtet.co.th', '', NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(281, 8000, '10000687', 'นาง ติระยา เชื้อถาวร', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(282, 8000, '10000688', 'นาย วรวิทย์ ตั้งไพศาลกิจ', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(283, 8000, '10000690', 'นางสาว วิชญาดา แก้วโน', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(284, 8000, '10000691', 'นางสาว ดรุณี เหล่ากาสี', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(285, 8000, '10000692', 'นาย ไชยภพ โยธา', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(286, 8000, '10000700', 'นาง พินัญญา จันทะราช', 'วิศวกรระบบตู้รถไฟฟ้า', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(287, 9000, '10000703', 'นาย พินิจ ยางนอก', 'ช่างเทคนิคระบบรางและระบบจ่ายไฟเหนือรางอาวุโส', 'ระบบรางและจ่ายกำลังไฟฟ้า', 'TRW', 'แผนกระบบรางและระบบจ่ายไฟเหนือราง', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(288, 9000, '10000704', 'นาย ภัทรพล ปลอดแคล้ว', 'ช่างเทคนิคระบบจัดเก็บค่าโดยสารอัตโนมัติ', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'AFC', 'แผนกระบบจัดเก็บค่าโดยสารอัตโนมัติ', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(289, 9000, '10000707', 'นาย ระพิน นักใจธรรม', 'ช่างเทคนิคระบบตู้รถไฟฟ้า', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(290, 7200, '10000713', 'นางสาว ชนกนันท์ ชุ่มศิริ', 'เจ้าหน้าที่สื่อสารองค์กรและลูกค้าสัมพันธ์', 'สื่อสารองค์กรและลูกค้าสัมพันธ์', 'CCS', 'แผนกสื่อสารองค์กรและลูกค้าสัมพันธ์', NULL, NULL, NULL, '1234567890', '#N/A', 'ธุรกิจองค์กร', 'บริหาร', NULL, 1, 1),
(291, 4000, '10000715', 'นางสาว กฤฒติกา ทรงพลนภจร', 'ผู้จัดการแผนกกฎหมายและบริหารสัญญา/รักษาการผู้จัดการส่วนกฎหมาย', 'กฎหมาย', 'LGC', 'แผนกกฎหมายและบริหารสัญญา', 'kittika.s@srtet.co.th', '', NULL, '1234567890', '#N/A', 'สำนักกรรมการผู้อำนวยการใหญ่', 'ภายใต้กำกับกรรมการผู้อำนวยการใหญ่', NULL, 1, 1),
(292, 7000, '10000720', 'นางสาว อุทุมพร อินจินดา', 'ผู้ช่วยผู้จัดการแผนกกลยุทธ์การตลาดและพัฒนาธุรกิจ', 'การตลาดและพัฒนาธุรกิจ', 'SMB', 'แผนกกลยุทธ์การตลาดและพัฒนาธุรกิจ', NULL, NULL, NULL, '1234567890', '#N/A', 'ธุรกิจองค์กร', 'บริหาร', NULL, 1, 1),
(293, 8000, '10000724', 'นาย นาบีล ชูไทย', 'วิศวกรระบบจ่ายกำลังไฟฟ้าอาวุโส', 'ระบบรางและจ่ายกำลังไฟฟ้า', 'PSY', 'แผนกระบบจ่ายกำลังไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(294, 8000, '10000725', 'นาย ภาสกร บรรเทิงสุข', 'วิศวกรระบบจ่ายกำลังไฟฟ้าอาวุโส', 'ระบบรางและจ่ายกำลังไฟฟ้า', 'PSY', 'แผนกระบบจ่ายกำลังไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(295, 5000, '10000726', 'นาย ธนิต สุรินทร์วัฒนกุล', 'ผู้จัดการแผนกคอมพิวเตอร์และระบบงานสารสนเทศ', 'ระบบเทคโนโลยีสารสนเทศ', 'CIS', 'แผนกคอมพิวเตอร์และระบบงานสารสนเทศ', 'thanit.s@srtet.co.th', '42774', NULL, '1234567890', '#N/A', 'วางแผนและกลยุทธ์องค์กร', 'ภายใต้กำกับกรรมการผู้อำนวยการใหญ่', 'CIS001', 1, 1),
(296, 8000, '10000727', 'นาย สุลักษณ์ ปะวะเส', 'วิศวกรระบบอาณัติสัญญาณอาวุโส', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'SIG', 'แผนกระบบอาณัติสัญญาณ', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(297, 7200, '10000729', 'นาย ปฐวี บุญจันทร์', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(298, 8000, '10000731', 'นางสาว ปิยะณัฐดา คำร้อยแสน', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(299, 8000, '10000733', 'นางสาว สมินทรัตน์ มาลัย', 'เลขานุการผู้บริหาร', 'เลขานุการและการประชุม', 'EXO', '-', NULL, NULL, NULL, '1234567890', '#N/A', 'สำนักกรรมการผู้อำนวยการใหญ่', 'ภายใต้กำกับกรรมการผู้อำนวยการใหญ่', NULL, 1, 1),
(300, 7100, '10000735', 'นาย อานนท์ มนเล็ก', 'หัวหน้าเจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(301, 7200, '10000737', 'นาย กฤษดา ตันติพิมล', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า ', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(302, 2000, '10000743', 'นางสาว อรอนงค์ แจ้งพงศ์พันธ์', 'รองกรรมการผู้อำนวยการใหญ่ กลุ่มสายงานบริหาร', '-', 'CAO', '-', 'onanong.c@srtet.co.th', '', NULL, '1234567890', 'รอญ.บห.', '-', 'บริหาร', 'CIS001', 1, 1),
(303, 7200, '10000748', 'นาย อาทิตย์ บุญสุขศรี', 'เจ้าหน้าที่การเงิน', 'งานบัญชีและการเงิน', 'FIN', 'แผนกการเงิน', NULL, NULL, NULL, '1234567890', '#N/A', 'บัญชีและการเงิน', 'บริหาร', NULL, 1, 1),
(304, 8000, '10000750', 'นาย นิพนธ์ ยิ้มเจริญ', 'วิศวกรระบบวิศวกรรมประกอบอาคาร', 'ระบบโครงสร้างพื้นฐาน', 'BES', 'แผนกระบบวิศวกรรมประกอบอาคาร', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(305, 9000, '10000753', 'ว่าที่ ร.ต. อนันต์ แก้วมุกดา', 'ช่างเทคนิคระบบโทรคมนาคม', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'COM', 'แผนกระบบโทรคมนาคม', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(306, 9000, '10000754', 'นาย นิพนธ์ จ่านมาตร', 'ช่างเทคนิคระบบอุปกรณ์ในโรงซ่อมบำรุงอาวุโส', 'งานซ่อมบำรุงรถไฟฟ้า', 'DWS', 'แผนกระบบอุปกรณ์ในโรงซ่อมบำรุง', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(307, 9000, '10000755', 'นาย พีรยุทธ ฤาชา', 'ช่างเทคนิคระบบอาณัติสัญญาณ', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'SIG', 'แผนกระบบอาณัติสัญญาณ', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(308, 7200, '10000760', 'นาย ณัฏฐ์ อภิรูป', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(309, 8000, '10000761', 'นาย ประเสริฐ มาลีเลิศ', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(310, 8000, '10000762', 'นางสาว ศิรินภา ยาวระ', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(311, 8000, '10000764', 'นาง อุไรรัตน์ ปัญญามณี', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(312, 8000, '10000768', 'นาย เกรียงศักดิ์ ศรสูงเนิน', 'วิศวกรระบบตู้รถไฟฟ้า', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(313, 8000, '10000769', 'นาย สหะโชค ทองก่อ', 'วิศวกรระบบตู้รถไฟฟ้า', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(314, 9000, '10000770', 'นาย ติณณภพ อินทรสวาท', 'ช่างเทคนิคระบบตู้รถไฟฟ้า', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(315, 9000, '10000771', 'นาย อิทธิพล ผ่องใส', 'ช่างเทคนิคระบบตู้รถไฟฟ้า', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(316, 9000, '10000775', 'นาย พิทยา เกษละคร', 'ช่างเทคนิคระบบจัดเก็บค่าโดยสารอัตโนมัติอาวุโส', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'AFC', 'แผนกระบบจัดเก็บค่าโดยสารอัตโนมัติ', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(317, 2000, '10000776', 'นาย ศุภกร ยุทธวงษ์สุข', 'รองกรรมการผู้อำนวยการใหญ่ กลุ่มสายงานวิศวกรรม', '-', 'CNO', '-', 'supakorn.y@srtet.co.th', '', NULL, '1234567890', 'รอญ.วศ', '-', 'วิศวกรรม', 'CIS001', 1, 1),
(318, 8000, '10000786', 'นางสาว พรรณทิพา เมืองลือ', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(319, 8000, '10000787', 'นางสาว ธัญญา นันทะสีวะลี', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(320, 8000, '10000788', 'นางสาว รติพร เทียมอุทัย', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(321, 7200, '10000789', 'นาย นคร รักความซื่อ', 'เจ้าหน้าที่พัสดุ', 'พัสดุและบริหารทรัพย์สิน', 'STR', 'แผนกพัสดุ', NULL, NULL, NULL, '1234567890', '#N/A', 'บัญชีและการเงิน', 'บริหาร', NULL, 1, 1),
(322, 7200, '10000791', 'นาย วัชระ ศุภเกตุ', 'เจ้าหน้าที่จัดซื้อ', 'จัดซื้อ', 'PRO', 'แผนกจัดซื้อ', NULL, NULL, NULL, '1234567890', '#N/A', '-', 'บริหาร', NULL, 1, 1),
(323, 7200, '10000794', 'นาย ธงสะพัด พิมพ์เหลี่ยม', 'เจ้าหน้าที่พัสดุ', 'พัสดุและบริหารทรัพย์สิน', 'STR', 'แผนกพัสดุ', NULL, NULL, NULL, '1234567890', '#N/A', 'บัญชีและการเงิน', 'บริหาร', NULL, 1, 1),
(324, 7200, '10000800', 'นาย บัณฑิต ผลมะเดื่อ', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า ', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(325, 7100, '10000801', 'นาย ธีรวัฒน์ ปฏิสนธิ', 'หัวหน้าเจ้าหน้าที่ควบคุมรถไฟฟ้า ', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(326, 9000, '10000804', 'ว่าที่ ร.ต. โชติพงศ์ สุวรรณธารี', 'ช่างเทคนิคระบบจัดเก็บค่าโดยสารอัตโนมัติ', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'AFC', 'แผนกระบบจัดเก็บค่าโดยสารอัตโนมัติ', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(327, 8000, '10000807', 'นาย บัณฑิต ฝ่ายไทย', 'วิศวกรระบบอาณัติสัญญาณ', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'SIG', 'แผนกระบบอาณัติสัญญาณ', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(328, 3000, '10000810', 'นาย ยงยุทธ สังข์ชู', 'ผู้อำนวยการฝ่ายตรวจสอบภายใน', '-', 'IAD', '-', 'yongyuth.s@srtet.co.th', '', NULL, '1234567890', 'ผอฝ.ตน', 'ตรวจสอบภายใน', 'ภายใต้กำกับกรรมการผู้อำนวยการใหญ่', NULL, 1, 1),
(329, 4000, '10000811', 'ว่าที่ ร.ต. ทวีชัย พรมขันธ์', 'ผู้จัดการส่วนติดตามและประเมินผล', 'ติดตามและประเมินผล', 'MEV', '', 'taweechai.p@srtet.co.th', '42225', NULL, '1234567890', '#N/A', 'ตรวจสอบภายใน', 'ภายใต้กำกับกรรมการผู้อำนวยการใหญ่', NULL, 1, 1),
(330, 7200, '10000817', 'นาย นริฏฐ์ สละลภ', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า ', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(331, 7200, '10000818', 'นาย ชนินทร์ มาลัย', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า ', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(332, 7100, '10000819', 'นาย ปิยาภัสร์ สะสุนทร', 'หัวหน้าเจ้าหน้าที่ควบคุมรถไฟฟ้า ', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(333, 7200, '10000821', 'นาย นพัด อิศรางกูร ณ อยุธยา', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า ', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(334, 4000, '10000822', 'นาย สุรพงศ์ อิ่มเอิบธรรม', 'ผู้จัดการส่วนตรวจสอบภายใน', 'ตรวจสอบภายใน', 'IAV', '-', 'surapong.i@srtet.co.th', '42229', NULL, '1234567890', '#N/A', 'ตรวจสอบภายใน', 'ภายใต้กำกับกรรมการผู้อำนวยการใหญ่', NULL, 1, 1),
(335, 8000, '10000825', 'นางสาว นุชนาถ สินธำรงรักษ์', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(336, 8000, '10000827', 'นางสาว อรุณี รุ่งสิรินพคุณ', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(337, 7200, '10000831', 'นาย พิชาญ พลเสน', 'เจ้าหน้าที่รักษาความปลอดภัย', 'ปฏิบัติการรักษาความปลอดภัย', 'SES', 'แผนกรักษาความปลอดภัย', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(338, 8000, '10000832', 'นางสาว นุชนันท์ พูนกระโทก', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(339, 8000, '10000833', 'นาย ธีรบดี สินธำรงรักษ์', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(340, 8000, '10000834', 'นางสาว อิสสรียา จันต๊ะดุก', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(341, 8000, '10000835', 'นางสาว กมลชนก ไพรสันเทียะ', 'เลขานุการ', 'เลขานุการและการประชุม', 'EXO', '-', NULL, NULL, NULL, '1234567890', '#N/A', 'สำนักกรรมการผู้อำนวยการใหญ่', 'ภายใต้กำกับกรรมการผู้อำนวยการใหญ่', NULL, 1, 1),
(342, 4000, '10000836', 'นาง วิยดารัตน์ สถิรทัศน์', 'ผู้จัดการส่วนนโยบาย แผน และบริหารควารมเสี่ยง', 'นโยบาย แผนและบริหารความเสี่ยง', 'PPR', '', 'viyadarat.s@srtet.co.th', '', NULL, '1234567890', '#N/A', 'วางแผนและกลยุทธ์องค์กร', 'ภายใต้กำกับกรรมการผู้อำนวยการใหญ่', NULL, 1, 1),
(343, 8100, '10000838', 'นาย พรหมศิล ผ่องจิตต์', 'วิศวกรแผนกวิศวกรรมซ่อมบำรุงอาวุโส', 'วิศวกรรมซ่อมบำรุง', 'MMC', 'แผนกวิศวกรรมซ่อมบำรุง', NULL, NULL, NULL, '1234567890', '#N/A', '-', 'วิศวกรรม', NULL, 1, 1),
(344, 8000, '10000839', 'นางสาว ธวัลยา ไกรสุริยางกูร', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(345, 8000, '10000840', 'นาย วิชชาธร กางถิ่น', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(346, 7000, '10000842', 'นาย ประสิทธิ์ เมืองบุญมา', 'ผู้ช่วยผู้จัดการแผนกระบบอุปกรณ์ในโรงซ่อมบำรุง', 'งานซ่อมบำรุงรถไฟฟ้า', 'DWS', 'แผนกระบบอุปกรณ์ในโรงซ่อมบำรุง', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(347, 8000, '10000844', 'นาย ชัชวาล ปิยะวัฒน์', 'วิศวกรระบบตู้รถไฟฟ้า', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(348, 8000, '10000845', 'นาย คุณากร เพชรแต่ง', 'วิศวกรระบบวิศวกรรมประกอบอาคาร', 'ระบบโครงสร้างพื้นฐาน', 'BES', 'แผนกระบบวิศวกรรมประกอบอาคาร', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(349, 9000, '10000847', 'นาย พินิศพงศ์ เรือนใหม่', 'ช่างเทคนิคระบบรางและระบบจ่ายไฟเหนือรางอาวุโส', 'ระบบรางและจ่ายกำลังไฟฟ้า', 'TRW', 'แผนกระบบรางและระบบจ่ายไฟเหนือราง', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(350, 8100, '10000849', 'นาย ฤทธิชัย แสงเทพ', 'วิศวกรแผนกระบบอุปกรณ์ในโรงซ่อมบำรุง', 'งานซ่อมบำรุงรถไฟฟ้า', 'DWS', 'แผนกระบบอุปกรณ์ในโรงซ่อมบำรุง', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(351, 8000, '10000851', 'นาย วรวสุ ปิ่นทองคำ', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(352, 8000, '10000852', 'นาย พงศกร วิบูลย์วงศรี', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(353, 7200, '10000854', 'นาย พิษณุ อยู่ดี', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า ', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(354, 8000, '10000856', 'นางสาว ฐิตารีย์ เดชหนู', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(355, 8000, '10000857', 'นางสาว ชุติมา วิญญายงค์', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(356, 8000, '10000858', 'นางสาว พิมพ์อัมพร ธนิกมงคลกุล', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(357, 8000, '10000863', 'นาย วรวุฒิ นรสาร', 'วิศวกรระบบจ่ายกำลังไฟฟ้าอาวุโส', 'ระบบรางและจ่ายกำลังไฟฟ้า', 'PSY', 'แผนกระบบจ่ายกำลังไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(358, 8000, '10000864', 'นางสาว พาริดา คำใส', 'วิศวกรระบบรางและระบบจ่ายไฟเหนือราง', 'ระบบรางและจ่ายกำลังไฟฟ้า', 'TRW', 'แผนกระบบรางและระบบจ่ายไฟเหนือราง', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(359, 9000, '10000865', 'นาย ศิวะกานต์ สว่างเดือน', 'ช่างเทคนิคระบบอาณัติสัญญาณ', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'SIG', 'แผนกระบบอาณัติสัญญาณ', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(360, 8000, '10000867', 'นาย ณัฐกิตติ์ ชัยวงค์', 'วิศวกรระบบตู้รถไฟฟ้า', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(361, 8000, '10000868', 'นาย วัชรพงศ์ วิจิตรบรรจง', 'วิศวกรระบบรางและระบบจ่ายไฟเหนือรางอาวุโส', 'ระบบรางและจ่ายกำลังไฟฟ้า', 'TRW', 'แผนกระบบรางและระบบจ่ายไฟเหนือราง', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(362, 8000, '10000869', 'นางสาว วรางคณา พนาสัณท์', 'เลขานุการ', 'เลขานุการและการประชุม', 'EXO', '-', NULL, NULL, NULL, '1234567890', '#N/A', 'สำนักกรรมการผู้อำนวยการใหญ่', 'ภายใต้กำกับกรรมการผู้อำนวยการใหญ่', NULL, 1, 1),
(363, 7200, '10000871', 'นางสาว จิราภรณ์ ไพบูลย์', 'เจ้าหน้าที่ความปลอดภัย', 'ความปลอดภัยและควบคุมคุณภาพ', 'SAS', 'แผนกความปลอดภัย', NULL, NULL, NULL, '1234567890', '#N/A', '-', 'ภายใต้กำกับกรรมการผู้อำนวยการใหญ่', NULL, 1, 1),
(364, 7000, '10000875', 'นางสาว สิรินภา ผิวพรรณ', 'ผู้ช่วยผู้จัดการแผนกอำนวยการและงานสารบรรณ', 'ธุรการ', 'ADM', 'แผนกอำนวยการและงานสารบรรณ', NULL, NULL, NULL, '1234567890', '#N/A', 'ทรัพยากรบุคคลและอำนวยการ', 'บริหาร', NULL, 1, 1),
(365, 8000, '10000880', 'นาย สรวิทย์ หนิและ', 'วิศวกรระบบจัดเก็บค่าโดยสารอัตโนมัติ', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'AFC', 'แผนกระบบจัดเก็บค่าโดยสารอัตโนมัติ', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(366, 8000, '10000881', 'นางสาว เบญจมาศ กิตติวิทยารัตน์', 'วิศวกรระบบจัดเก็บค่าโดยสารอัตโนมัติอาวุโส', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'AFC', 'แผนกระบบจัดเก็บค่าโดยสารอัตโนมัติ', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(367, 5000, '10000883', 'นาย วชิระ เจริญศรี', 'ผู้จัดการแผนกระบบวิศวกรรมประกอบอาคาร', 'ระบบโครงสร้างพื้นฐาน', 'BES', 'แผนกระบบวิศวกรรมประกอบอาคาร', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(368, 2100, '10000886', 'นาง กฤษกร ญาณประภาส', 'ผู้ช่วยกรรมการผู้อำนวยการใหญ่', '-', 'ACEO', '-', 'kritsakorn.y@srtet.co.th', '', NULL, '1234567890', 'ผชญ.ตน', '-', 'ภายใต้กำกับกรรมการผู้อำนวยการใหญ่', NULL, 1, 1),
(369, 7200, '10000887', 'นาย ธนกฤต อาคมศาตนันท์', 'เจ้าหน้าที่พัสดุ', 'พัสดุและบริหารทรัพย์สิน', 'STR', 'แผนกพัสดุ', NULL, NULL, NULL, '1234567890', '#N/A', 'บัญชีและการเงิน', 'บริหาร', NULL, 1, 1),
(370, 7200, '10000888', 'นางสาว หนึ่งฤทัย ลิ้มสวัสดิ์', 'เจ้าหน้าที่สื่อสารองค์กรและลูกค้าสัมพันธ์', 'สื่อสารองค์กรและลูกค้าสัมพันธ์', 'CCS', 'แผนกสื่อสารองค์กรและลูกค้าสัมพันธ์', NULL, NULL, NULL, '1234567890', '#N/A', 'ธุรกิจองค์กร', 'บริหาร', NULL, 1, 1),
(371, 8000, '10000889', 'นางสาว เพ็ญนภา ชอบแต่ง', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(372, 8000, '10000890', 'นาย ดนุพัฒน์ เสียนขุนทด', 'วิศวกรระบบวิศวกรรมประกอบอาคาร', 'ระบบโครงสร้างพื้นฐาน', 'BES', 'แผนกระบบวิศวกรรมประกอบอาคาร', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(373, 7200, '10000891', 'นางสาว อาทิตยา หวันกะมา', 'เจ้าหน้าที่อำนวยการและงานสารบรรณอาวุโส', 'ธุรการ', 'ADM', 'แผนกอำนวยการและงานสารบรรณ', NULL, NULL, NULL, '1234567890', '#N/A', 'ทรัพยากรบุคคลและอำนวยการ', 'บริหาร', NULL, 1, 1),
(374, 7200, '10000897', 'นางสาว กมลทิพย์ เทพวัลย์', 'เจ้าหน้าที่บัญชี', 'งานบัญชีและการเงิน', 'ACC', 'แผนกบัญชี', NULL, NULL, NULL, '1234567890', '#N/A', 'บัญชีและการเงิน', 'บริหาร', NULL, 1, 1),
(375, 8100, '10000898', 'นาย ชัยธวัช ขำศรี', 'วิศวกรแผนกระบบอุปกรณ์ในโรงซ่อมบำรุง', 'งานซ่อมบำรุงรถไฟฟ้า', 'DWS', 'แผนกระบบอุปกรณ์ในโรงซ่อมบำรุง', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(376, 9000, '10000899', 'นาย ภูมิศักดิ์ สุขประเสริฐ', 'ช่างเทคนิคระบบรางและระบบจ่ายไฟเหนือรางอาวุโส', 'ระบบรางและจ่ายกำลังไฟฟ้า', 'TRW', 'แผนกระบบรางและระบบจ่ายไฟเหนือราง', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(377, 8000, '10000900', 'นาย สิทธิไกร ใจคำ', 'วิศวกรระบบจัดเก็บค่าโดยสารอัตโนมัติ', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'AFC', 'แผนกระบบจัดเก็บค่าโดยสารอัตโนมัติ', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(378, 8000, '10000901', 'นาย ประมาณ คงคุ้ม', 'วิศวกรระบบอาณัติสัญญาณ', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'SIG', 'แผนกระบบอาณัติสัญญาณ', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(379, 7200, '10000902', 'นางสาว อารดา สงวนสุข', 'เจ้าหน้าที่การเงิน', 'งานบัญชีและการเงิน', 'FIN', 'แผนกการเงิน', NULL, NULL, NULL, '1234567890', '#N/A', 'บัญชีและการเงิน', 'บริหาร', NULL, 1, 1),
(380, 7200, '10000904', 'นางสาว ปริชาติ ทาปัญญา', 'เจ้าหน้าที่จัดซื้อ', 'จัดซื้อ', 'PRO', 'แผนกจัดซื้อ', NULL, NULL, NULL, '1234567890', '#N/A', '-', 'บริหาร', NULL, 1, 1),
(381, 5000, '10000905', 'นางสาว เอมิกา อภิชาติวรนันท์', 'เจ้าหน้าที่พนักงานสัมพันธ์อาวุโส /รักษาการผู้จัดการแผนกพนักงานสัมพันธ์', 'ทรัพยากรบุคคล', 'HRR', 'แผนกพนักงานสัมพันธ์', NULL, NULL, NULL, '1234567890', '#N/A', 'ทรัพยากรบุคคลและอำนวยการ', 'บริหาร', NULL, 1, 1),
(382, 7200, '10000908', 'นาย อนวัช จิตตะทัต', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า ', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(383, 7200, '10000909', 'นางสาว นิตยาวรรณ ชื่นชม', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า ', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(384, 8000, '10000910', 'นาย โสภณ ยืนยัน', 'วิศวกรระบบอาณัติสัญญาณอาวุโส', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'SIG', 'แผนกระบบอาณัติสัญญาณ', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(385, 8000, '10000911', 'นางสาว ปาริฉัตร ยอดเศรณี', 'เลขานุการ', 'เลขานุการและการประชุม', 'EXO', '-', NULL, NULL, NULL, '1234567890', '#N/A', 'สำนักกรรมการผู้อำนวยการใหญ่', 'ภายใต้กำกับกรรมการผู้อำนวยการใหญ่', NULL, 1, 1),
(386, 9000, '10000912', 'นาย มนูรัช ศรีสุขล้อม', 'ช่างเทคนิคระบบโทรคมนาคม', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'COM', 'แผนกระบบโทรคมนาคม', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(387, 8100, '10000915', 'นาย ณัฐ จินดาสถาน', 'วิศวกรแผนกวิศวกรรมซ่อมบำรุง', 'วิศวกรรมซ่อมบำรุง', 'MMC', 'แผนกวิศวกรรมซ่อมบำรุง', NULL, NULL, NULL, '1234567890', '#N/A', '-', 'วิศวกรรม', NULL, 1, 1),
(388, 7200, '10000919', 'นางสาว ธิติยา ตันติวิญญูพงศ์', 'เจ้าหน้าที่สื่อสารองค์กรและลูกค้าสัมพันธ์', 'สื่อสารองค์กรและลูกค้าสัมพันธ์', 'CCS', 'แผนกสื่อสารองค์กรและลูกค้าสัมพันธ์', NULL, NULL, NULL, '1234567890', '#N/A', 'ธุรกิจองค์กร', 'บริหาร', NULL, 1, 1),
(389, 7200, '10000920', 'นาย สิทธิโชค สิงห์เจริญผล', 'เจ้าหน้าที่พนักงานสัมพันธ์', 'ทรัพยากรบุคคล', 'HRR', 'แผนกพนักงานสัมพันธ์', NULL, NULL, NULL, '1234567890', '#N/A', 'ทรัพยากรบุคคลและอำนวยการ', 'บริหาร', NULL, 1, 1),
(390, 7200, '10000921', 'นางสาว วิลาวัลย์ เส็งดอนไพร', 'เจ้าหน้าที่กฎหมายและบริหารสัญญา', 'กฎหมาย', 'LGC', 'แผนกกฎหมายและบริหารสัญญา', NULL, NULL, NULL, '1234567890', '#N/A', 'สำนักกรรมการผู้อำนวยการใหญ่', 'ภายใต้กำกับกรรมการผู้อำนวยการใหญ่', NULL, 1, 1),
(391, 7200, '10000924', 'นาย เจิดชัย เรือนแก้ว', 'เจ้าหน้าที่บัญชีทรัพย์สินอาวุโส', 'พัสดุและบริหารทรัพย์สิน', 'ASA', 'แผนกบัญชีทรัพย์สิน', NULL, NULL, NULL, '1234567890', '#N/A', 'บัญชีและการเงิน', 'บริหาร', NULL, 1, 1),
(392, 7100, '10000925', 'นางสาว ธัญพร อาชว์สุนทร', 'หัวหน้าเจ้าหน้าที่ควบคุมการเดินรถไฟฟ้า', 'ควบคุมการเดินรถ', 'OCC ', 'แผนกควบคุมการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(393, 7200, '10000927', 'นาย วรวุธร์ หวังสมาแอล', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า ', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(394, 7200, '10000929', 'นาย ธัชพล จอดขจรเกียรติ', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า ', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(395, 7200, '10000930', 'นางสาว ประภัสสร สิทธิสิริโสภณ', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า ', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(396, 7200, '10000932', 'นาย นิพิษฐา แจ่มกระจ่าง', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า ', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(397, 8000, '10000935', 'นางสาว สาธินี ไชยโก', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(398, 8000, '10000937', 'นางสาว วราภรณ์ เดชหนู', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(399, 8000, '10000938', 'นางสาว ปริชญา พวงมณี', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(400, 8000, '10000940', 'นางสาว สมฤดี แสงฤทธิ์', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(401, 8000, '10000941', 'นางสาว กรปรวรรณ ข่าทิพย์พาที', 'นายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(402, 7100, '10000942', 'นาย ธนศักดิ์ มาศประสิทธิ์', 'หัวหน้าเจ้าหน้าที่ควบคุมการเดินรถไฟฟ้า', 'ควบคุมการเดินรถ', 'OCC', 'แผนกควบคุมการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(403, 7200, '10000943', 'นาย เจตพล อำพันกาญจน์', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า ', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(404, 7200, '10000947', 'นางสาว อรวรรณ ฌานศรี', 'เจ้าหน้าที่นโยบาย แผน และบริหารความเสี่ยง', 'นโยบาย แผนและบริหารความเสี่ยง', 'PPM', 'แผนกนโยบาย แผน และบริหารความเสี่ยง', NULL, NULL, NULL, '1234567890', '#N/A', 'วางแผนและกลยุทธ์องค์กร', 'ภายใต้กำกับกรรมการผู้อำนวยการใหญ่', NULL, 1, 1),
(405, 3000, '10000950', 'นางสาว พิมพ์ สุนทรพิพัฒน์', 'ผู้อำนวยการฝ่ายบัญชีและการเงิน ', '', 'AFD', '-', 'pim.s@srtet.co.th', '', NULL, '1234567890', 'ผอฝ.บง', 'บัญชีและการเงิน', 'บริหาร', NULL, 1, 1),
(406, 8000, '10000953', 'นางสาว นิชานันท์ คำบรรจง', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(407, 7200, '10000954', 'นาย วิจักษณ์ งามเนตร', 'เจ้าหน้าที่สื่อสารองค์กรและลูกค้าสัมพันธ์', 'สื่อสารองค์กรและลูกค้าสัมพันธ์', 'CCS', 'แผนกสื่อสารองค์กรและลูกค้าสัมพันธ์', NULL, NULL, NULL, '1234567890', '#N/A', 'ธุรกิจองค์กร', 'บริหาร', NULL, 1, 1),
(408, 7200, '10000957', 'นางสาว ศิรินทรา ชาสมบัติ', 'เจ้าหน้าที่ติดตามและประเมินผลอาวุโส', 'ติดตามและประเมินผล', 'MES', 'แผนกติดตามประเมินผล', NULL, NULL, NULL, '1234567890', '#N/A', 'ตรวจสอบภายใน', 'ภายใต้กำกับกรรมการผู้อำนวยการใหญ่', NULL, 1, 1),
(409, 7200, '10000958', 'นาย ณัฐกิตติ์ เมธีภูวเสฏฐ์', 'เจ้าหน้าที่ควบคุมคุณภาพ', 'ความปลอดภัยและควบคุมคุณภาพ', 'QCS', 'แผนกควบคุมคุณภาพ', NULL, NULL, NULL, '1234567890', '#N/A', '-', 'ภายใต้กำกับกรรมการผู้อำนวยการใหญ่', NULL, 1, 1),
(410, 7200, '10000961', 'นางสาว กชวรรณ เล็กคล้าย', 'เจ้าหน้าที่บริหารทรัพยากรบุคคลอาวุโส', 'ทรัพยากรบุคคล', 'HRM', 'แผนกบริหารทรัพยากรบุคคล', NULL, NULL, NULL, '1234567890', '#N/A', 'ทรัพยากรบุคคลและอำนวยการ', 'บริหาร', NULL, 1, 1),
(411, 8000, '10000964', 'นางสาว อรอุมา นิตยสุข', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(412, 8000, '10000965', 'นางสาว ณภัทรวีร์ หลาวเลี่ยมทอง', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(413, 8000, '10000966', 'นางสาว ชนกนันท์ ชุมสง', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(414, 8000, '10000967', 'นางสาว ฉัตรภรณ์ วงศ์ไชยเสรี', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(415, 8000, '10000968', 'นางสาว ธนัชพร ทิตย์สีแสง', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(416, 7200, '10000969', 'นางสาว ดวงแก้ว กรวิจิตต์ศิลป์', 'เจ้าหน้าที่จัดซื้อ', 'จัดซื้อ', 'PRO', 'แผนกจัดซื้อ', NULL, NULL, NULL, '1234567890', '#N/A', '-', 'บริหาร', NULL, 1, 1),
(417, 7200, '10000970', 'นางสาว กณิษฐรินท์ รัญจวน', 'เจ้าหน้าที่จัดซื้อ', 'จัดซื้อ', 'PRO', 'แผนกจัดซื้อ', NULL, NULL, NULL, '1234567890', '#N/A', '-', 'บริหาร', NULL, 1, 1),
(418, 5000, '10000971', 'นาย ศุภนันท์ เหลี่ยมสมบุญ', 'ผู้จัดการแผนกปฏิบัติการสถานีรถไฟฟ้า 1', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(419, 5000, '10000973', 'นาย กานต์ สุวรรณเลิศ', 'ผู้จัดการแผนกวางแผนตารางการเดินรถ', '-', 'TPS', 'แผนกวางแผนการจัดการตารางเดินรถ', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(420, 3000, '10000974', 'นาย บัญชา สมานทรัพย์', 'ผู้อำนวยการฝ่ายควบคุมการเดินรถ', '-', 'OPG', '-', 'bancha.s@srtet.co.th', '42231', NULL, '1234567890', 'ผอฝ.คร', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(421, 5000, '10000975', 'นาย ทณัฐกร ดำรงค์คงชัย', 'ผู้จัดการแผนกปฏิบัติการสถานีรถไฟฟ้า 3', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(422, 5000, '10000978', 'นาย รัตนชัย ศรีพงศ์สุทธิ์', 'ผู้จัดการแผนกควบคุมระบบวิศวกรรมและข้อมูล', 'ควบคุมการเดินรถ', 'EIC', 'แผนกควบคุมการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(423, 5000, '10000979', 'นาย เพทาย สมภู่', 'ผู้จัดการแผนกควบคุมการเดินรถไฟฟ้า', 'ควบคุมการเดินรถ', 'OCC ', 'แผนกควบคุมการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(424, 7000, '10000980', 'นาย รัฐนันท์ ต่อปัญญา', 'ผู้ช่วยผู้จัดการแผนกวางแผนการจัดการตารางเดินรถ', '-', 'TPS', '-', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(425, 8000, '10000981', 'นาย กัญกฤตา รู้รักศรี', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(426, 8000, '10000985', 'นาย ภูริชสรัญญ์ จำนงการ', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(427, 8000, '10000987', 'นางสาว พิจารี จันทร์กลั่น', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(428, 8000, '10000991', 'นาย ธนาตย์ โรจน์สุนทรกิตติ', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(429, 8000, '10000997', 'นาย นภวิทย์ ศรีชาย', 'วิศวกรระบบตู้รถไฟฟ้า', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(430, 9000, '10000999', 'นาย ศุภชัย ศรีธรรมมา', 'ช่างเทคนิคระบบตู้รถไฟฟ้า', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(431, 8000, '10001001', 'นาย ชัยกร พวงทวี', 'วิศวกรระบบจัดเก็บค่าโดยสารอัตโนมัติ', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'AFC', 'แผนกระบบจัดเก็บค่าโดยสารอัตโนมัติ', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(432, 8000, '10001004', 'นาย อชิระ โชติวิสิทธิ์', 'วิศวกรระบบอาณัติสัญญาณ', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'SIG', 'แผนกระบบอาณัติสัญญาณ', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(433, 9000, '10001008', 'นาย รักษพงศ์ จิรจินดา', 'ช่างเทคนิคระบบจัดเก็บค่าโดยสารอัตโนมัติ', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'AFC', 'แผนกระบบจัดเก็บค่าโดยสารอัตโนมัติ', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(434, 9000, '10001010', 'นาย อนุรักษ์ บุญมา', 'ช่างเทคนิคระบบจัดเก็บค่าโดยสารอัตโนมัติ', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'AFC', 'แผนกระบบจัดเก็บค่าโดยสารอัตโนมัติ', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(435, 7200, '10001011', 'นางสาว กรรณิกา จรัสโชติพินิต', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(436, 7200, '10001013', 'นางสาว ปรัศนี ไชยวังเย็น', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(437, 7200, '10001014', 'นาย กมลภพ ประภารัตน์', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(438, 7200, '10001016', 'นาย สิรวุฒิ เรืองศาสตร์', 'เจ้าหน้าที่ควบคุมการเดินรถไฟฟ้า', 'ควบคุมการเดินรถ', 'OCC ', 'แผนกควบคุมการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(439, 7200, '10001018', 'นางสาว ธนภรณ์ ชุมนุ้ย', 'เจ้าหน้าที่ควบคุมการเดินรถไฟฟ้า', 'ควบคุมการเดินรถ', 'OCC ', 'แผนกควบคุมการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(440, 8000, '10001019', 'นาย นาราวิชฐ์ มีทรัพย์วัฒนา', 'เจ้าหน้าที่ควบคุมการเดินรถไฟฟ้า', 'ควบคุมการเดินรถ', 'OCC ', 'แผนกควบคุมการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(441, 7200, '10001020', 'นาย วิชยุตม์ ฤทธิไกร', 'เจ้าหน้าที่ควบคุมการเดินรถไฟฟ้า', 'ควบคุมการเดินรถ', 'OCC ', 'แผนกควบคุมการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(442, 7200, '10001021', 'นางสาว พิชญา บุญปู่', 'เจ้าหน้าที่ควบคุมการเดินรถไฟฟ้า', 'ควบคุมการเดินรถ', 'OCC ', 'แผนกควบคุมการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(443, 7200, '10001022', 'นางสาว รสรีรัตน์ คำเฉลียง', 'เจ้าหน้าที่ควบคุมการเดินรถไฟฟ้า', 'ควบคุมการเดินรถ', 'OCC ', 'แผนกควบคุมการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(444, 7200, '10001024', 'นาย รัฐธรรมนูญ เนียมหอม', 'เจ้าหน้าที่ควบคุมการเดินรถไฟฟ้า', 'ควบคุมการเดินรถ', 'OCC ', 'แผนกควบคุมการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(445, 7200, '10001025', 'นาย ยศภัทร แก้วแจ้ง', 'เจ้าหน้าที่ควบคุมการเดินรถไฟฟ้า', 'ควบคุมการเดินรถ', 'OCC ', 'แผนกควบคุมการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(446, 7200, '10001026', 'นาย นราธิป แสงน้อย', 'เจ้าหน้าที่ควบคุมการเดินรถไฟฟ้า', 'ควบคุมการเดินรถ', 'OCC ', 'แผนกควบคุมการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(447, 7200, '10001028', 'นาย กันตะพงศ์ จันทร', 'เจ้าหน้าที่ควบคุมการเดินรถไฟฟ้า', 'ควบคุมการเดินรถ', 'OCC ', 'แผนกควบคุมการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1);
INSERT INTO `staff` (`id`, `priority`, `id_no`, `staff_name`, `position`, `dept`, `id_sec`, `sec_name`, `email`, `tel`, `staff_img`, `password`, `position_th`, `division`, `work_group`, `assigned_group`, `rec_status`, `staff_status`) VALUES
(448, 7200, '10001029', 'นางสาว จงกลรัตน์ โพธิ์ทอง', 'เจ้าหน้าที่ควบคุมการเดินรถไฟฟ้า', 'ควบคุมการเดินรถ', 'OCC ', 'แผนกควบคุมการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(449, 7200, '10001030', 'นาย พงษ์ดนัย วงษ์หา', 'เจ้าหน้าที่ควบคุมการเดินรถไฟฟ้า', 'ควบคุมการเดินรถ', 'OCC ', 'แผนกควบคุมการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(450, 8000, '10001031', 'นางสาว ธนาภรณ์ นิ่มเรือง', 'วิศวกรระบบรางและระบบจ่ายไฟเหนือราง', 'ระบบรางและจ่ายกำลังไฟฟ้า', 'TRW', 'แผนกระบบรางและระบบจ่ายไฟเหนือราง', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(451, 7100, '10001032', 'นาย ศักย์ศรณ์ แจ้งนคร', 'หัวหน้าเจ้าหน้าที่ควบคุมการเดินรถไฟฟ้า', 'ควบคุมการเดินรถ', 'OCC ', 'แผนกควบคุมการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(452, 7200, '10001034', 'นาย ศุภกฤต สืบกินร', 'เจ้าหน้าที่ควบคุมการเดินรถด้านระบบวิศวกรรม', 'ควบคุมการเดินรถ', 'EIC', 'แผนกควบคุมระบบวิศวกรรมและข้อมูล', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(453, 4000, '10001035', 'นาง สิริมา บรรจุสุวรรณ', 'ผู้จัดการส่วนฝึกอบรมและพัฒนา', 'ฝึกอบรมและพัฒนา', 'TDD', '-', 'sirima.b@srtet.co.th', '', NULL, '1234567890', '#N/A', 'ทรัพยากรบุคคลและอำนวยการ', 'บริหาร', NULL, 1, 1),
(454, 8000, '10001037', 'นาย ฐนศร ภู่ช้าง', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(455, 7200, '10001041', 'นาย พากร จันทร์ดร', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(456, 8000, '10001042', 'นางสาว นภสร ทักษิณ', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(457, 8000, '10001043', 'นางสาว ศิรินาถ วิรัตน์เจษฎากุล', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(458, 8000, '10001045', 'นางสาว รัตติยา สมศรี', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(459, 7200, '10001046', 'นางสาว ภันทิลา ชนะค้า', 'เจ้าหน้าที่บริหารทรัพยากรบุคคล', 'ทรัพยากรบุคคล', 'HRM', 'แผนกบริหารทรัพยากรบุคคล', NULL, NULL, NULL, '1234567890', '#N/A', 'ทรัพยากรบุคคลและอำนวยการ', 'บริหาร', NULL, 1, 1),
(460, 7200, '10001047', 'นางสาว สุนทรีรักษ์ ชื่นครุฑ', 'เจ้าหน้าที่พัสดุ', 'พัสดุและบริหารทรัพย์สิน', 'STR', 'แผนกพัสดุ', NULL, NULL, NULL, '1234567890', '#N/A', 'บัญชีและการเงิน', 'บริหาร', NULL, 1, 1),
(461, 7200, '10001048', 'นางสาว เดือนเพ็ญ ทัพไทย', 'เจ้าหน้าที่ควบคุมการกระจายข้อมูลข่าวสาร', 'ควบคุมการเดินรถ', 'EIC', 'แผนกควบคุมระบบวิศวกรรมและข้อมูล', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(462, 7200, '10001049', 'นางสาว พรลภัส อุทิตะสาร', 'เจ้าหน้าที่ควบคุมการกระจายข้อมูลข่าวสาร', 'ควบคุมการเดินรถ', 'EIC', 'แผนกควบคุมระบบวิศวกรรมและข้อมูล', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(463, 7200, '10001050', 'นางสาว ชวิศา ฟองเพชร์', 'เจ้าหน้าที่ควบคุมการกระจายข้อมูลข่าวสาร', 'ควบคุมการเดินรถ', 'EIC', 'แผนกควบคุมระบบวิศวกรรมและข้อมูล', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(464, 9000, '10001051', 'นางสาว ปริณดา สีดามาตร์', 'ช่างเทคนิคระบบอาณัติสัญญาณ', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'SIG', 'แผนกระบบอาณัติสัญญาณ ', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(465, 9000, '10001052', 'นาย บรรพต บุญยัง', 'ช่างเทคนิคระบบจัดเก็บค่าโดยสารอัตโนมัติ', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'AFC', 'แผนกระบบจัดเก็บค่าโดยสารอัตโนมัติ', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(466, 9000, '10001053', 'นาย วชิรา เสรีรักษ์', 'ช่างเทคนิคระบบโทรคมนาคม', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'COM', 'แผนกระบบโทรคมนาคม ', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(467, 8000, '10001056', 'นาย จิรวัฒน์ ศรีเจริญโชติ', 'วิศวกรระบบจ่ายกำลังไฟฟ้า', 'ระบบรางและจ่ายกำลังไฟฟ้า', 'PSY', 'แผนกระบบจ่ายกำลังไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(468, 7200, '10001057', 'นาย ณัฐวุฒิ มะอาจเลิศ', 'เจ้าหน้าที่ควบคุมคุณภาพ', 'ความปลอดภัยและควบคุมคุณภาพ', 'QCS', 'แผนกควบคุมคุณภาพ', NULL, NULL, NULL, '1234567890', '#N/A', '-', 'ภายใต้กำกับกรรมการผู้อำนวยการใหญ่', NULL, 1, 1),
(469, 8100, '10001058', 'นาย ธนวิชญ์ คชเชนทร์', 'วิศวกรแผนกระบบจัดการรายได้', 'ระบบจัดการรายได้', 'REM', 'แผนกจัดการรายได้', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(470, 5000, '10001059', 'นางสาว เบญจวรรณ วิทยอภิบาลกุล', 'เจ้าหน้าที่งบประมาณอาวุโส/รักษาการผู้จัดการแผนกงบประมาณ', 'นโยบาย แผนและบริหารความเสี่ยง', 'BGS', 'แผนกงบประมาณ', NULL, NULL, NULL, '1234567890', '#N/A', 'วางแผนและกลยุทธ์องค์กร', 'ภายใต้กำกับกรรมการผู้อำนวยการใหญ่', NULL, 1, 1),
(471, 5000, '10001061', 'นางสาว ทัศนียา สุวรรณเกษร', 'ผู้จัดการแผนกการเงิน', 'งานบัญชีและการเงิน', 'FIN', 'แผนกการเงิน', NULL, NULL, NULL, '1234567890', '#N/A', 'บัญชีและการเงิน', 'บริหาร', NULL, 1, 1),
(472, 9000, '10001062', 'นาย ศรัณย์ ทรัพย์สอน', 'ช่างเทคนิคระบบอุปกรณ์ในโรงซ่อมบำรุงอาวุโส', 'งานซ่อมบำรุงรถไฟฟ้า', 'DWS', 'แผนกระบบอุปกรณ์ในโรงซ่อมบำรุง ', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(473, 7200, '10001064', 'นางสาว ภัทรา วัฒนาเรืองสกุล', 'เจ้าหน้าที่กฎหมายและบริหารสัญญา', 'กฎหมาย', 'LGC', 'แผนกกฎหมายและบริหารสัญญา', NULL, NULL, NULL, '1234567890', '#N/A', 'สำนักกรรมการผู้อำนวยการใหญ่', 'ภายใต้กำกับกรรมการผู้อำนวยการใหญ่', NULL, 1, 1),
(474, 8000, '10001067', 'นางสาว อนันตญา พัฒน์เจริญ', 'วิศวกรระบบอาณัติสัญญาณ', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'SIG', 'แผนกระบบอาณัติสัญญาณ', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(475, 7200, '10001071', 'นาย ทวีทรัพย์ ตุ้มทอง', 'เจ้าหน้าที่ควบคุมการเดินรถด้านระบบวิศวกรรม', 'ควบคุมการเดินรถ', 'EIC', 'แผนกควบคุมระบบวิศวกรรมและข้อมูล', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(476, 7200, '10001072', 'นาย วสันต์ จำปา', 'เจ้าหน้าที่ควบคุมการเดินรถด้านระบบวิศวกรรม', 'ควบคุมการเดินรถ', 'EIC', 'แผนกควบคุมระบบวิศวกรรมและข้อมูล', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(477, 8000, '10001074', 'นางสาว อริสรา เหล่าเขตกิจ', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(478, 8000, '10001075', 'นาย กิตติธัช ภิญโญ', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(479, 8000, '10001076', 'นางสาว ภรณ์ทิพย์ ตังสุรัตน์', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(480, 8000, '10001077', 'นาย วิทวัส ไพศาลพงศ์', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(481, 8000, '10001078', 'นางสาว กฤชนก ทองงาม', 'วิศวกรระบบโทรคมนาคม', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'COM', 'แผนกระบบโทรคมนาคม', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(482, 7200, '10001079', 'นางสาว ธัญญาภรณ์ อุทมล', 'เจ้าหน้าที่ควบคุมการเดินรถด้านระบบวิศวกรรม', 'ควบคุมการเดินรถ', 'EIC', 'แผนกควบคุมระบบวิศวกรรมและข้อมูล', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(483, 7200, '10001080', 'นาย พัฒนพล ผิวนวล', 'เจ้าหน้าที่ควบคุมการเดินรถไฟฟ้า', 'ควบคุมการเดินรถ', 'OCC', 'แผนกควบคุมการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(484, 7200, '10001082', 'นางสาว ณศิกานตร์ คล้ายทองคำ', 'เจ้าหน้าที่ควบคุมการเดินรถไฟฟ้า', 'ควบคุมการเดินรถ', 'OCC', 'แผนกควบคุมการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(485, 7200, '10001083', 'นางสาว อุษาวดี พรศรี', 'เจ้าหน้าที่บริหารทรัพยากรบุคคล', 'ทรัพยากรบุคคล', 'HRM', 'แผนกบริหารทรัพยากรบุคคล', NULL, NULL, NULL, '1234567890', '#N/A', 'ทรัพยากรบุคคลและอำนวยการ', 'บริหาร', NULL, 1, 1),
(486, 9000, '10001084', 'นาย ศิวกร มีชีพกิจ', 'ช่างเทคนิคระบบอุปกรณ์ในโรงซ่อมบำรุง', 'งานซ่อมบำรุงรถไฟฟ้า', 'DWS', 'แผนกระบบอุปกรณ์ในโรงซ่อมบำรุง', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(487, 9000, '10001085', 'นาย สหัส คลังบุญครอง', 'ช่างเทคนิคระบบอุปกรณ์ในโรงซ่อมบำรุง', 'งานซ่อมบำรุงรถไฟฟ้า', 'DWS', 'แผนกระบบอุปกรณ์ในโรงซ่อมบำรุง', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(488, 8100, '10001086', 'นาย เทิดพงศ์ ฤทธิไพโรจน์', 'วิศวกรแผนกวิศวกรรมซ่อมบำรุง', 'วิศวกรรมซ่อมบำรุง', 'MMC', 'แผนกวิศวกรรมซ่อมบำรุง', NULL, NULL, NULL, '1234567890', '#N/A', '-', 'วิศวกรรม', NULL, 1, 1),
(489, 9000, '10001087', 'นาย วีรภัทร ซิมทิม', 'ช่างเทคนิคระบบจัดเก็บค่าโดยสารอัตโนมัติ', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'AFC', 'แผนกระบบจัดเก็บค่าโดยสารอัตโนมัติ', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(490, 8100, '10001089', 'นางสาว ณฤภัค สุขสวัสดิ์', 'วิศวกรแผนกระบบอุปกรณ์ในโรงซ่อมบำรุงอาวุโส', 'งานซ่อมบำรุงรถไฟฟ้า', 'DWS', 'แผนกระบบอุปกรณ์ในโรงซ่อมบำรุง', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(491, 8000, '10001090', 'นาย องครักษ์ วุฒิเดช', 'วิศวกรระบบวิศวกรรมประกอบอาคาร', 'ระบบโครงสร้างพื้นฐาน', 'BES', 'แผนกระบบวิศวกรรมประกอบอาคาร', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(492, 8000, '10001092', 'นางสาว จิราพร เอื้อทาน', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(493, 8000, '10001093', 'นางสาว จตุพร จำลองพันธ์', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(494, 8100, '10001094', 'นาย ธนพล ตัณฑดิลก', 'วิศวกรแผนกวิศวกรรมซ่อมบำรุง', 'วิศวกรรมซ่อมบำรุง', 'MMC', 'แผนกวิศวกรรมซ่อมบำรุง', NULL, NULL, NULL, '1234567890', '#N/A', '', 'วิศวกรรม', NULL, 1, 1),
(495, 7200, '10001095', 'นางสาว เทพศิริขวัญ พันพอน', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(496, 7200, '10001096', 'นาย ณัฐนันท์ ชาบาง', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า ', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(497, 7200, '10001097', 'นางสาว วรรณวิลักษณ์ ฉิมพลี', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(498, 4000, '10001098', 'นางสาว ปรัชนัน จงเกษกรณ์', 'ผู้จัดการส่วนพัสดุและบริหารทรัพย์สิน', 'พัสดุและบริหารทรัพย์สิน', 'SMD', '-', 'Phratchanun.J@srtet.co.th', '', NULL, '1234567890', '#N/A', 'บัญชีและการเงิน', 'บริหาร', NULL, 1, 1),
(499, 7000, '10001099', 'นางสาว อิงค์วรา ทรวดทรง', 'ผู้ช่วยผู้จัดการแผนกจัดซื้อ', 'จัดซื้อ', 'PRO', 'แผนกจัดซื้อ', NULL, NULL, NULL, '1234567890', '#N/A', '-', 'บริหาร', NULL, 1, 1),
(500, 7200, '10001101', 'นาย ศุภกิจ สุขสงวน', 'เจ้าหน้าที่งบประมาณ', 'นโยบาย แผนและบริหารความเสี่ยง', 'BGS', 'แผนกงบประมาณ', NULL, NULL, NULL, '1234567890', '#N/A', 'วางแผนและกลยุทธ์องค์กร', 'ภายใต้กำกับกรรมการผู้อำนวยการใหญ่', NULL, 1, 1),
(501, 4000, '10001102', 'นางสาว ปาลิตา ตันมณี', 'ผู้จัดการส่วนทรัพยากรบุคคล', 'ทรัพยากรบุคคล', 'HUR', '-', 'Palita.T@srtet.co.th', '', NULL, '1234567890', '#N/A', 'ทรัพยากรบุคคลและอำนวยการ', 'บริหาร', NULL, 1, 1),
(502, 8000, '10001103', 'นาย ภาคภูมิ มุลินิล', 'วิศวกรระบบรางและระบบจ่ายไฟเหนือราง', 'ระบบรางและจ่ายกำลังไฟฟ้า', 'TRW', 'แผนกระบบรางและระบบจ่ายไฟเหนือราง ', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(503, 8000, '10001105', 'นางสาว ปวีณ ศิริตระกูล', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(504, 7200, '10001106', 'นางสาว รัชนก พรหมจิตร', 'เจ้าหน้าที่รักษาความปลอดภัย', 'ปฏิบัติการรักษาความปลอดภัย', 'SES', 'แผนกรักษาความปลอดภัย', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(505, 7200, '10001107', 'นางสาว ชนันธร ตันติวิรัชกุล', 'เจ้าหน้าที่ควบคุมการเดินรถไฟฟ้า', 'ควบคุมการเดินรถ', 'OCC', 'แผนกควบคุมการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(506, 7200, '10001109', 'นาย ชนกนันท์ ลีละผลิน', 'เจ้าหน้าที่ควบคุมการเดินรถไฟฟ้า', 'ควบคุมการเดินรถ', 'OCC', 'แผนกควบคุมการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(507, 8000, '10001111', 'นาย พงศกร เครือเพ็ชร', 'วิศวกรระบบวิศวกรรมประกอบอาคาร', 'ระบบโครงสร้างพื้นฐาน', 'BES', 'แผนกระบบวิศวกรรมประกอบอาคาร', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(508, 7200, '10001112', 'นาย ศรัณย์ภัทร เพ็ชรไชย', 'เจ้าหน้าที่กฎหมายและบริหารสัญญา', 'กฎหมาย', 'LGC', 'แผนกกฎหมายและบริหารสัญญา', NULL, NULL, NULL, '1234567890', '#N/A', 'สำนักกรรมการผู้อำนวยการใหญ่', 'ภายใต้กำกับกรรมการผู้อำนวยการใหญ่', NULL, 1, 1),
(509, 9000, '10001113', 'นางสาว นวลปรางค์ ศิรินัย', 'ช่างเทคนิคระบบตู้รถไฟฟ้า', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(510, 7200, '10001114', 'นางสาว อรวรรณ จันทรมุด', 'เจ้าหน้าที่บัญชีทรัพย์สิน', 'พัสดุและบริหารทรัพย์สิน', 'ASA', 'แผนกบัญชีทรัพย์สิน', NULL, NULL, NULL, '1234567890', '#N/A', 'บัญชีและการเงิน', 'บริหาร', NULL, 1, 1),
(511, 7200, '10001117', 'นาย มนวัต ชุ่มเย็น', 'เจ้าหน้าที่ควบคุมการเดินรถด้านระบบวิศวกรรม', 'ควบคุมการเดินรถ', 'EIC', 'แผนกควบคุมระบบวิศวกรรมและข้อมูล', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(512, 9000, '10001119', 'ว่าที่ร.ต. หญิง ปสุตา จันทร์รอด', 'ช่างเทคนิคระบบโครงสร้างพื้นฐาน ', 'ระบบโครงสร้างพื้นฐาน', 'CIV', 'แผนกระบบโครงสร้างพื้นฐาน', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(513, 7200, '10001120', 'นางสาว ณภัทร์สร ลิมปิผล', 'เจ้าหน้าที่ความปลอดภัย', 'ความปลอดภัยและควบคุมคุณภาพ', 'SAS', 'แผนกความปลอดภัย', NULL, NULL, NULL, '1234567890', '#N/A', '-', 'ภายใต้กำกับกรรมการผู้อำนวยการใหญ่', NULL, 1, 1),
(514, 7200, '10001121', 'นาย วรานนท์ ไทยสยาม', 'เจ้าหน้าที่ความปลอดภัย', 'ความปลอดภัยและควบคุมคุณภาพ', 'SAS', 'แผนกความปลอดภัย', NULL, NULL, NULL, '1234567890', '#N/A', '-', 'ภายใต้กำกับกรรมการผู้อำนวยการใหญ่', NULL, 1, 1),
(515, 7200, '10001122', 'นางสาว ชวิศา สถิรทัศน์', 'เจ้าหน้าที่ความปลอดภัย', 'ความปลอดภัยและควบคุมคุณภาพ', 'SAS', 'แผนกความปลอดภัย', NULL, NULL, NULL, '1234567890', '#N/A', '-', 'ภายใต้กำกับกรรมการผู้อำนวยการใหญ่', NULL, 1, 1),
(516, 7200, '10001123', 'ว่าที่ร.ต. ภัทรพงศ์ เกตุแก้ว', 'เจ้าหน้าที่แผนกคอมพิวเตอร์และระบบงานสารสนเทศ', 'ระบบเทคโนโลยีสารสนเทศ', 'CIS', 'แผนกคอมพิวเตอร์และระบบงานสารสนเทศ', 'pattaraphong.k@srtet.co.th', '42316', NULL, '1234567890', 'จนท.คส', 'วางแผนและกลยุทธ์องค์กร', 'ภายใต้กำกับกรรมการผู้อำนวยการใหญ่', 'CIS001', 1, 1),
(517, 7200, '10001124', 'นางสาว โชติมณี อโณทัยนาท', 'เจ้าหน้าที่ธุรการ', '', 'OCC', '', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(518, 7200, '10001125', 'นางสาว ปวีณา อาจสำอางค์', 'เจ้าหน้าที่ธุรการ', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(519, 7200, '10001126', 'นางสาว ธนพร ธรรมโกศล', 'เจ้าหน้าที่ธุรการ', '', 'ERD', '', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(520, 7200, '10001127', 'นางสาว ศศิธร อรุณแจ้ง', 'เจ้าหน้าที่ธุรการ', '', 'ERD', '', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(521, 7200, '10001128', 'นางสาว สุกัญญา บรรดิษฐ', 'เจ้าหน้าที่ธุรการ ', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(522, 7200, '10001129', 'นางสาว วรากรณ์ หมื่นศรี', 'เจ้าหน้าที่ธุรการ', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'COM', '-', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(523, 7200, '10001130', 'นางสาว ปาริชาต จันทร์หอม', 'เจ้าหน้าที่ธุรการ', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'COM', 'แผนกระบบโทรคมนาคม', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(524, 7200, '10001131', 'นาย ปภัส ณ นครพนม', 'เจ้าหน้าที่ธุรการ', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'AFC', 'แผนกระบบจัดเก็บค่าโดยสารอัตโนมัติ', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(525, 7200, '10001132', 'นางสาว ภาวพันธ์ พนาสัณท์', 'เจ้าหน้าที่ธุรการ', '-', 'IED', '-', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(526, 7200, '10001133', 'นางสาว ฐิติกิตติ์ คงเอียด', 'เจ้าหน้าที่ธุรการ', 'ธุรการ', 'ADM', 'แผนกอำนวยการและงานสารบรรณ', NULL, NULL, NULL, '1234567890', '#N/A', 'ทรัพยากรบุคคลและอำนวยการ', 'บริหาร', NULL, 1, 1),
(527, 7200, '10001134', 'นาย ภูมิพงศ์ พิมพะสาลี', 'เจ้าหน้าที่บริหารทรัพยากรบุคคล', 'ทรัพยากรบุคคล', 'HRM', 'แผนกบริหารทรัพยากรบุคคล', NULL, NULL, NULL, '1234567890', '#N/A', 'ทรัพยากรบุคคลและอำนวยการ', 'บริหาร', NULL, 1, 1),
(528, 7200, '10001136', 'นางสาว ฉัตรกมล ศรีเกิด', 'เจ้าหน้าที่ฝึกอบรมและพัฒนา', 'ฝึกอบรมและพัฒนา', 'TRD', 'แผนกฝึกอบรมและพัฒนา', NULL, NULL, NULL, '1234567890', '#N/A', 'ทรัพยากรบุคคลและอำนวยการ', 'บริหาร', NULL, 1, 1),
(529, 7200, '10001138', 'นางสาว ทัศนีย์ สร้อยหล้า', 'เจ้าหน้าที่การเงิน', 'งานบัญชีและการเงิน', 'FIN', 'แผนกการเงิน', NULL, NULL, NULL, '1234567890', '#N/A', 'บัญชีและการเงิน', 'บริหาร', NULL, 1, 1),
(530, 7200, '10001139', 'นางสาว จันทร์จิรา พวงมาลา', 'เจ้าหน้าที่แผนกระบบจัดการรายได้', 'ระบบจัดการรายได้', 'REM', 'แผนกระบบจัดการรายได้', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(531, 7200, '10001140', 'นางสาว พิณณัฐฐา ธรโรจน์วาณิช', 'เจ้าหน้าที่แผนกระบบจัดการรายได้', 'ระบบจัดการรายได้', 'REM', 'แผนกระบบจัดการรายได้', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(532, 7200, '10001141', 'นางสาว ทักษ์สิกา เสนีวงษ์ ณ อยุธยา', 'เจ้าหน้าที่แผนกระบบจัดการรายได้', 'ระบบจัดการรายได้', 'REM', 'แผนกระบบจัดการรายได้', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(533, 7200, '10001142', 'นางสาว ธรรศจรส กันประมูล', 'เจ้าหน้าที่แผนกระบบจัดการรายได้', 'ระบบจัดการรายได้', 'REM', 'แผนกระบบจัดการรายได้', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(534, 7200, '10001143', 'นาย ทินกฤต บุญศิริ', 'เจ้าหน้าที่ควบคุมการเดินรถไฟฟ้า', 'ควบคุมการเดินรถ', 'OCC', 'แผนกควบคุมการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(535, 7200, '10001144', 'นางสาว นภัสสลิล อุปถัมภานนท์', 'เจ้าหน้าที่วางแผนการจัดการตารางเดินรถ', '-', 'TPS', 'แผนกวางแผนการจัดการตารางเดินรถ', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(536, 7200, '10001145', 'นาย ภานุวัฒน์ เรืองเบญจสกุล', 'เจ้าหน้าที่วางแผนการจัดการตารางเดินรถ', '-', 'TPS', 'แผนกวางแผนการจัดการตารางเดินรถ', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(537, 7200, '10001146', 'นาย กันตชัย กลั่นไพฑูรย์', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(538, 7200, '10001147', 'นาย ณัฐพัชญ์ กิตติวราวัลย์', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(539, 7200, '10001148', 'นางสาว ณิชกานต์ บุญอยู่สุข', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(540, 7200, '10001149', 'นางสาว ปรัศนียา จันทะเนตร', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(541, 7200, '10001150', 'นาย วรวุฒิ กลิ่นวิชิต', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(542, 7200, '10001151', 'นาย สรัล กุณะ', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(543, 7200, '10001152', 'นางสาว วรางคณา บิลยะกาย', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(544, 7200, '10001153', 'นาย พลวัต จันทวดี', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(545, 7200, '10001154', 'นาย ธรรมวุฒิ เตมีศรีสุข', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(546, 7200, '10001156', 'นาย กษิตินาถ พุดปา', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(547, 7200, '10001157', 'นาย จิรวัฒน์ เพ็ชรแสง', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(548, 7200, '10001158', 'นาย ณัฐพงศ์ แซ่เฮ้ง', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(549, 7200, '10001159', 'นาย ธนวินท์ แอเรน', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(550, 7200, '10001160', 'นาย ธีรเดช คงเวียน', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(551, 7200, '10001161', 'นางสาว ธีรนันท์ แสงวิจิตร', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(552, 7200, '10001162', 'นาย นภากาศ เสมสามารถ', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(553, 7200, '10001163', 'นาย นันทสุข์ หวง', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(554, 7200, '10001164', 'นางสาว บุษกร ควรคิด', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(555, 7200, '10001165', 'นาย พัชระ สุทธิชาติ', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(556, 7200, '10001166', 'นาย พูนศักดิ์ นามทอง', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(557, 7200, '10001167', 'นาย วิทวัส มีโฉม', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(558, 7200, '10001168', 'นางสาว วิรุฬห์การ ขำเพ็ง', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(559, 7200, '10001169', 'นางสาว สวรส วิสุทธิกาญจน์', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(560, 7200, '10001170', 'นาย อัศม์เดช เหลืองวารินทรา', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(561, 7200, '10001171', 'นาย อากร ขำภู่', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(562, 7200, '10001172', 'นางสาว วรัศมน กันพร้อม', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(563, 7200, '10001173', 'นาย พงศ์ชนก อักษรมี', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(564, 7200, '10001174', 'นาย ราชพัฒน์ แก้วนาวี', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(565, 7200, '10001175', 'นาย บวรภัค ลากลาง', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(566, 7200, '10001176', 'นางสาว พรรณพิชา พันธ์สุโต', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า ', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(567, 7200, '10001177', 'นาย ศิลา คงมั่น', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า ', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(568, 7200, '10001178', 'นาย ศุภกร หงษ์ทอง', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า ', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(569, 7200, '10001179', 'นางสาว ชนัญชิดา อภิพันธุ์', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า ', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(570, 7200, '10001180', 'นาย นพพร บัวภา', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า ', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(571, 7200, '10001181', 'นาย วิชญ์ภาส ปานถาวร', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(572, 7200, '10001182', 'นางสาว โชติมา สืบสายลา', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(573, 7200, '10001183', 'นาย อัครพล อินทรปัญญา', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(574, 7200, '10001184', 'นาย เนติพงษ์ พลอยงาม', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(575, 7200, '10001186', 'นาย วิชญ์ภัชร กาญจนาศิริวรรณ', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(576, 7200, '10001187', 'นาย นิตินารถ เนติฤทธิ์', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(577, 7200, '10001188', 'นางสาว พิญญานิศร์ ศรีพรหมษา', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(578, 7200, '10001189', 'นางสาว ภาวิณี สุดใจ', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(579, 7200, '10001190', 'นางสาว จิรัชยา ชิดชัยโย', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(580, 7200, '10001191', 'นาย ชุติภาส สุวรรณมณี', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(581, 7200, '10001192', 'นางสาว ชุลีพร พันธ์ฤกษ์', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(582, 7200, '10001193', 'นาย ทรงพล บุตรงาม', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(583, 7200, '10001194', 'นาย ภัทรนันท์ ลิ่มวงศ์', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(584, 7200, '10001195', 'นางสาว พรพิมล อินทร์สอน', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(585, 7200, '10001196', 'นางสาว สิทธาพันธุ์ พันธุ์เพ็ง', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(586, 7200, '10001197', 'นาย พัฒน์ มากสวัสดิ์', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(587, 7200, '10001198', 'นางสาว ณิชกานต์ วิลาโพธิ์', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(588, 7200, '10001199', 'นาย อภิสิทธิ์ พนังแก้ว', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(589, 7200, '10001200', 'นาย เดชาวัต หงษ์ทอง', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(590, 7200, '10001201', 'นาย วิริทธิ์พล แสงทรัพย์', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(591, 7200, '10001202', 'นาย กิตติพงษ์ เข็มครุฑ', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(592, 7200, '10001203', 'นางสาว เสาวรัตน์ แกนภูเขียว', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(593, 7200, '10001204', 'นาย เมธาวิน เชื้อจาด', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(594, 7200, '10001205', 'นาย จักรกฤษณ์ ปิโย', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(595, 7200, '10001206', 'นาย ภคพร เย็นจิตร', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(596, 7200, '10001207', 'นาย นราธร แย้มพราย', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(597, 8000, '10001208', 'นางสาว พัชรี จันทร์เศรษฐี', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(598, 8000, '10001209', 'นางสาว ศิริลักษณ์ ทอกี่', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(599, 8000, '10001210', 'นางสาว ศุภิสรา แจ่มจำรัส', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(600, 8000, '10001211', 'นาย เทพทัต แซมลำเจียก', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(601, 8000, '10001212', 'นางสาว ภัทรพร รักที่พึ่ง', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(602, 8000, '10001213', 'นางสาว ศศิพิมพ์ สมบูรณ์มี', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(603, 8000, '10001214', 'นางสาว นริศรา สิงหรา ณ อยุธยา', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(604, 8000, '10001215', 'นางสาว นุสรา ดำยศ', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(605, 8000, '10001216', 'นางสาว สุขิตา จิรวัสตร์มงคล', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า ', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(606, 8000, '10001217', 'นางสาว ศดานันท์ ชูไกรลาศ', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า ', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(607, 8000, '10001218', 'นาย รัชภูมิ รัตนลาโภ', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า ', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(608, 8000, '10001219', 'นาย อานนท์ มินตรี', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า ', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(609, 8000, '10001220', 'นาย เอกศรัญญ์ ธิติวรากุลพัฒน์', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า ', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(610, 8000, '10001221', 'นาย ธนศร วิมลรัตนกิจ', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า ', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(611, 8000, '10001222', 'นาย นนท์ปวิธ อำนิด', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า ', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(612, 8000, '10001224', 'นาย อำนาจ ดีชาติ', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า ', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(613, 8000, '10001225', 'นางสาว สุรางคนา นาคทองอินทร์', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า ', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(614, 8000, '10001226', 'นางสาว ธัญณัฐ โสภิญนิวัติวงศ์', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า ', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(615, 8000, '10001227', 'นาย กฤติน ชูโต๊ะ', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(616, 8000, '10001228', 'นาย อรรถพงษ์ เตียรวงศ์ไพศาล', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(617, 8000, '10001229', 'นาย พงศจักร คงพงศา', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(618, 8000, '10001230', 'นาย วิวิธวินท์ รอดไสว', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(619, 7200, '10001231', 'นางสาว ปัณฑารีย์ เอี่ยมสกุล', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(620, 7200, '10001232', 'นางสาว ศศิวิมล อายุยืน', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(621, 7200, '10001233', 'นาย ธีรพงศ์ นะรินทร์', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(622, 7200, '10001234', 'นาย สราวุฒิ เนตรน้อย', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(623, 7200, '10001235', 'นางสาว เพ็ชรวชิราพร คุ้มเกตุ', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(624, 7200, '10001236', 'นางสาว เบญจมาศ บุญพงศ์ชัยยัญ', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(625, 7200, '10001237', 'นางสาว สุภาวดี สมัยแก้ว', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(626, 7200, '10001238', 'นางสาว พัชรวรินทร์ ชาญธัญกรรม', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(627, 7200, '10001239', 'นาย เสฎฐวุฒิ ประภาโส', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(628, 7200, '10001240', 'นาย ดิษฐรัช เจริญทรัพย์', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า ', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(629, 7200, '10001241', 'นาย สุทธิเกียรติ เพศประเสริฐ', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า ', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(630, 7200, '10001242', 'นางสาว พนิดา สภาพไทย', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า ', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(631, 8000, '10001243', 'นาง กรกนก หนูตุด', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า ', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(632, 7200, '10001244', 'นางสาว เกษศิณี โกสุม', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า ', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(633, 7200, '10001245', 'นางสาว สิริยากร บุญคุณ', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า ', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(634, 7200, '10001246', 'นาย อิศรา ใจงาม', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า ', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(635, 7200, '10001247', 'นางสาว ชนิกานต์ กิจไกรลาศ', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า ', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(636, 8000, '10001248', 'นางสาว มณฑาทิพย์ มีสัมฤทธิ์', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า ', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(637, 7200, '10001249', 'นางสาว ณฐปภัสร์ เดชจบ', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(638, 7200, '10001250', 'นางสาว นภัสวรรณ แสงทอง', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(639, 7200, '10001251', 'นางสาว อริสรา เอี่ยมศิริ', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(640, 7200, '10001252', 'นางสาว ณัฐณิชา มงคลเข็ม', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(641, 8000, '10001253', 'นางสาว นันทรัตน์ คำร้อย', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(642, 7200, '10001254', 'นางสาว ชลธิชา วิบูลย์วงศรี', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(643, 7200, '10001255', 'นางสาว ปราณปริยา อิวชาวนา', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(644, 7200, '10001256', 'ว่าที่ร.ต. ณัฐพล กรศิริวิภา', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(645, 7200, '10001257', 'นางสาว อัญธิญาน์ ธนโพธิชัยนนท์', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(646, 7200, '10001258', 'นาย ณัฐพงษ์ วรชิน', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(647, 7200, '10001259', 'นางสาว อินทุชญา เฉลิมศิลป', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(648, 7200, '10001260', 'นาย ศุภเสกข์ ศุภธนสินเขษม', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(649, 8000, '10001261', 'นางสาว รวิสรา หร่องบุตรศรี', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(650, 7200, '10001263', 'นางสาว ดวงพร ประจำถิ่น', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(651, 7200, '10001264', 'นาย ศตวรรษ ศิริวงศ์', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(652, 7200, '10001265', 'นางสาว อิสรีย์ ตัมพวิบูลย์', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(653, 7200, '10001266', 'นางสาว วรินทร์ธร เรืองเสรีอิสรา', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(654, 7200, '10001267', 'นางสาว ณิชาภา ปัญญานันทโชค', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(655, 7200, '10001268', 'นาย ธนวัฒน์ ประภาโส', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(656, 7200, '10001269', 'นางสาว อารียา บัวเชย', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(657, 7200, '10001270', 'นาย ชาตินันท์ สุดโต', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(658, 7200, '10001271', 'นางสาว นภวรรณ จำปาถิ่น', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(659, 7200, '10001272', 'นางสาว สุตาภัทร สายทอง', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(660, 7200, '10001273', 'นาย ธีร์ธนัฐ มะโนรัตน์', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(661, 7200, '10001274', 'นางสาว พัชราภรณ์ ละมูลพันธ์', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(662, 7200, '10001275', 'นาย ปวมินทร์ เล็บขาว', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(663, 7200, '10001276', 'นางสาว อารยา ไม้เขียว', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(664, 7200, '10001277', 'นางสาว ภัทรพร เขียนด้วง', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(665, 7200, '10001278', 'นาย วรวลัญช์ เพ็งทา', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(666, 7200, '10001279', 'นางสาว วรดา มงคลชื่น', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(667, 7200, '10001280', 'นาง ปภาพินท์ สัมพันธสิทธิ์', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1);
INSERT INTO `staff` (`id`, `priority`, `id_no`, `staff_name`, `position`, `dept`, `id_sec`, `sec_name`, `email`, `tel`, `staff_img`, `password`, `position_th`, `division`, `work_group`, `assigned_group`, `rec_status`, `staff_status`) VALUES
(668, 7200, '10001281', 'นางสาว พลอยไพลิน รัตนนิพนธ์', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(669, 7200, '10001282', 'นางสาว พาฝัน จันทร', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(670, 7200, '10001284', 'นางสาว ณภัทร ชูติวงษ์', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(671, 7200, '10001285', 'นาย ธิปไตย ละครชาตรี', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(672, 7200, '10001286', 'นางสาว ปัทมพร สุดแน่น', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(673, 7200, '10001287', 'นาย ณฐกร กาญจนอุบล', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(674, 7200, '10001288', 'นางสาว ณัฐนันท์ วงษ์สถิตย์', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(675, 7200, '10001289', 'นางสาว สิณีนาถ หลักเพชร', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(676, 7200, '10001290', 'นาย รักเกียรติ แสงส่อง', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(677, 7200, '10001291', 'นาย ณัฐดนัย บุณยรัตพันธุ์', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(678, 7200, '10001292', 'นาย เจษฎา ไชยวงค์', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(679, 7200, '10001293', 'นาย ปภาวิน ผิวอ่อน', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(680, 7200, '10001294', 'นาย วิชชากร เนียมคำ', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(681, 7200, '10001295', 'นางสาว พิมพ์มณี วิบุลยารุณ', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(682, 7200, '10001296', 'นางสาว รัตนาวดี ยงมาลี', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(683, 7200, '10001297', 'นางสาว พรพิมพ์ศิริ พิมพ์ศรี', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(684, 7200, '10001299', 'นาย สุรภัทร์ ประนอม', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(685, 7200, '10001300', 'นาย ชนกันต์ ชูกุล', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(686, 7200, '10001301', 'นาย ภูษณะภณ ภูสำเภา', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(687, 7200, '10001302', 'นาย เจริญศักดิ์ อนันต์สิริวิไล', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(688, 7200, '10001303', 'นางสาว ธนิดา ผาสุขธรรม', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(689, 7200, '10001304', 'นาย พิชญ เทาศิริ', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(690, 7200, '10001305', 'นางสาว กมลทิพย์ ผสมพร', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(691, 7200, '10001306', 'นางสาว พิมพ์ลภัส รัตนะวงษ์', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(692, 7200, '10001308', 'นางสาว อัญทิกา สมบูรณ์มี', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(693, 7200, '10001309', 'นางสาว จุฬารัตน์ บุขุนทด', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(694, 7200, '10001310', 'นาย ธนายุต ผาบัว', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(695, 7200, '10001311', 'นาย พฤฒินันท์ วิษณุรังสรรค์', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(696, 7200, '10001312', 'นางสาว อมลวรรณ นวลจันทร์', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(697, 7200, '10001313', 'นาย ทรงพล คำมูล', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(698, 7200, '10001314', 'นางสาว ธนพร ขำกมล', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(699, 7200, '10001315', 'นางสาว นิธิวดี ชมโลก', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(700, 7200, '10001316', 'นางสาว พิชญา บุตรชัย', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(701, 9000, '10001317', 'นางสาว กนกวรรณ ฤกษ์อ่อน', 'ช่างเทคนิคระบบโครงสร้างพื้นฐาน', 'ระบบโครงสร้างพื้นฐาน', 'CIV', 'แผนกระบบโครงสร้างพื้นฐาน', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(702, 9000, '10001318', 'นาย อดิกันต์ จันทรจิต', 'ช่างเทคนิคระบบโครงสร้างพื้นฐาน', 'ระบบโครงสร้างพื้นฐาน', 'CIV', 'แผนกระบบโครงสร้างพื้นฐาน', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(703, 8000, '10001320', 'นาย พฤศพล แสนวิทยากร', 'วิศวกรระบบจ่ายกำลังไฟฟ้า', 'ระบบรางและจ่ายกำลังไฟฟ้า', 'PSY', 'แผนกระบบจ่ายกำลังไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(704, 8000, '10001321', 'นาย พีรัตน์ ศรีปราโมช', 'วิศวกรระบบจ่ายกำลังไฟฟ้า', 'ระบบรางและจ่ายกำลังไฟฟ้า', 'PSY', 'แผนกระบบจ่ายกำลังไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(705, 8000, '10001322', 'นาย กิตติธัช พึ่งโพธิ์สภ', 'วิศวกรระบบรางและระบบจ่ายไฟเหนือราง', 'ระบบรางและจ่ายกำลังไฟฟ้า', 'TRW', 'แผนกระบบรางและระบบจ่ายไฟเหนือราง', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(706, 8000, '10001323', 'นาย ตะวันชัช ผิวงาม', 'วิศวกรระบบรางและระบบจ่ายไฟเหนือราง', 'ระบบรางและจ่ายกำลังไฟฟ้า', 'TRW', 'แผนกระบบรางและระบบจ่ายไฟเหนือราง', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(707, 8000, '10001324', 'นาย วีระชัย คิ้ววิจิตร', 'วิศวกรระบบรางและระบบจ่ายไฟเหนือราง', 'ระบบรางและจ่ายกำลังไฟฟ้า', 'TRW', 'แผนกระบบรางและระบบจ่ายไฟเหนือราง', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(708, 8000, '10001325', 'นาย ชลสิทธิ์ เลิศล้ำ', 'วิศวกรระบบรางและระบบจ่ายไฟเหนือราง', 'ระบบรางและจ่ายกำลังไฟฟ้า', 'TRW', 'แผนกระบบรางและระบบจ่ายไฟเหนือราง', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(709, 8000, '10001326', 'นาย ภูริวัจน์ นันทสิริสิทธิ์', 'วิศวกรระบบรางและระบบจ่ายไฟเหนือราง', 'ระบบรางและจ่ายกำลังไฟฟ้า', 'TRW', 'แผนกระบบรางและระบบจ่ายไฟเหนือราง', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(710, 9000, '10001327', 'นาย กฤษฎา อาลีอุสมาน', 'ช่างเทคนิคระบบจัดเก็บค่าโดยสารอัตโนมัติ', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'AFC', 'แผนกระบบจัดเก็บค่าโดยสารอัตโนมัติ', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(711, 9000, '10001329', 'นาย สาธิต บรรพตา', 'ช่างเทคนิคระบบอุปกรณ์ในโรงซ่อมบำรุง', 'งานซ่อมบำรุงรถไฟฟ้า', 'DWS', 'แผนกระบบอุปกรณ์ในโรงซ่อมบำรุง', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(712, 9000, '10001330', 'นางสาว ปรียาภรณ์ วงค์ษา', 'ช่างเทคนิคระบบอุปกรณ์ในโรงซ่อมบำรุง', 'งานซ่อมบำรุงรถไฟฟ้า', 'DWS', 'แผนกระบบอุปกรณ์ในโรงซ่อมบำรุง', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(713, 9000, '10001331', 'นาย ไพศาล ใจตรง', 'ช่างเทคนิคระบบอุปกรณ์ในโรงซ่อมบำรุง', 'งานซ่อมบำรุงรถไฟฟ้า', 'DWS', 'แผนกระบบอุปกรณ์ในโรงซ่อมบำรุง ', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(714, 9000, '10001332', 'นาย ชลชาติ บรรลือสินธุ์', 'ช่างเทคนิคระบบอุปกรณ์ในโรงซ่อมบำรุง', 'งานซ่อมบำรุงรถไฟฟ้า', 'DWS', 'แผนกระบบอุปกรณ์ในโรงซ่อมบำรุง ', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(715, 9000, '10001333', 'นาย เอกรินทร์ สุขล้อม', 'ช่างเทคนิคระบบอุปกรณ์ในโรงซ่อมบำรุง', 'งานซ่อมบำรุงรถไฟฟ้า', 'DWS', 'แผนกระบบอุปกรณ์ในโรงซ่อมบำรุง ', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(716, 8000, '10001334', 'นางสาว ชฎาพร มณีวรรณ', 'วิศวกรระบบตู้รถไฟฟ้า', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(717, 8000, '10001335', 'นาย สรศักดิ์ ปัญญาคำ', 'วิศวกรระบบตู้รถไฟฟ้า', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(718, 9000, '10001336', 'นาย เมธา ปุยงาม', 'ช่างเทคนิคระบบอาณัติสัญญาณ', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'SIG', 'แผนกระบบอาณัติสัญญาณ', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(719, 7200, '10001337', 'นางสาว ยศพร นาคสุข', 'เจ้าหน้าที่ฝึกอบรมและพัฒนา', 'ฝึกอบรมและพัฒนา', 'TRD', 'แผนกฝึกอบรมและพัฒนา', NULL, NULL, NULL, '1234567890', '#N/A', 'ทรัพยากรบุคคลและอำนวยการ', 'บริหาร', NULL, 1, 1),
(720, 8000, '10001338', 'นาย ธีรวัฒน์ วาทีกรุณา', 'วิศวกรระบบวิศวกรรมประกอบอาคาร', 'ระบบโครงสร้างพื้นฐาน', 'BES', 'แผนกระบบวิศวกรรมประกอบอาคาร', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(721, 8000, '10001339', 'นาย ปัทม์พล สุวรรณมณี', 'วิศวกรระบบวิศวกรรมประกอบอาคาร', 'ระบบโครงสร้างพื้นฐาน', 'BES', 'แผนกระบบวิศวกรรมประกอบอาคาร', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(722, 8000, '10001340', 'นาย พรนรินทร์ ฐานิตสรณ์', 'วิศวกรระบบวิศวกรรมประกอบอาคาร', 'ระบบโครงสร้างพื้นฐาน', 'BES', 'แผนกระบบวิศวกรรมประกอบอาคาร', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(723, 8000, '10001341', 'นางสาว รสธร สุวรรณวงศ์', 'วิศวกรระบบวิศวกรรมประกอบอาคาร', 'ระบบโครงสร้างพื้นฐาน', 'BES', 'แผนกระบบวิศวกรรมประกอบอาคาร', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(724, 7200, '10001342', 'นางสาว พิมพ์ชนก สว่างไธสง', 'เจ้าหน้าที่ควบคุมการเดินรถไฟฟ้า', 'ควบคุมการเดินรถ', 'OCC', 'แผนกควบคุมการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(725, 8000, '10001343', 'นางสาว พิชญาภา ศรียศ', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(726, 8000, '10001344', 'นางสาว กชมน วุฒิวงศ์', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(727, 8000, '10001345', 'นาย รณชิต ธุระกิจ', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(728, 8000, '10001346', 'นางสาว สุภณัฐ สุขใสย์', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(729, 8000, '10001347', 'นางสาว จีระนันท์ ภารไสว', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(730, 8000, '10001348', 'นางสาว กมลทิพย์ ชมโลก', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(731, 8000, '10001349', 'นาย+D720 พรชัย อารีพรพิมล', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(732, 8000, '10001350', 'นาย ชาญวิชา ชมเชย', 'ผู้ช่วยนายสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(733, 7200, '10001351', 'นางสาว จิรายุ คุ้มปรุ', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(734, 7200, '10001352', 'นางสาว กมลวรรณ เรืองโรจน์', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(735, 7200, '10001353', 'นางสาว มนฑกานติ์ โมสิกะ', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(736, 7200, '10001354', 'นางสาว ไพรรินทร์ ศรีกลางเมือง', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(737, 7200, '10001355', 'นาย กนต์ธร กองมณี', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(738, 7200, '10001357', 'นางสาว อรวรรณ เจาะดำ', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(739, 7200, '10001358', 'นางสาว พัชราภรณ์ ดวงจินดา', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(740, 7200, '10001359', 'นาย ทวีศักดิ์ ภูคำตา', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(741, 7200, '10001360', 'นางสาว ปิยะฉัตร สายศักดิ์', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(742, 7200, '10001361', 'นางสาว ภาพิชญ์สรา ลิมปสุตชัยพร', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(743, 7200, '10001362', 'นางสาว พรชิตา ดุเหว่าดำ', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(744, 8100, '10001363', 'นาย จิระศักดิ์ น้อยสะปุ๋ง', 'วิศวกรแผนกระบบอุปกรณ์ในโรงซ่อมบำรุง', 'งานซ่อมบำรุงรถไฟฟ้า', 'DWS', 'แผนกระบบอุปกรณ์ในโรงซ่อมบำรุง ', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(745, 8000, '10001364', 'นางสาว สุพัตรา ลาขุมเหล็ก', 'เลขานุการผู้บริหาร', 'เลขานุการและการประชุม', 'EXO', '-', NULL, NULL, NULL, '1234567890', '#N/A', 'สำนักกรรมการผู้อำนวยการใหญ่', 'ภายใต้กำกับกรรมการผู้อำนวยการใหญ่', NULL, 1, 1),
(746, 7200, '10001365', 'นางสาว วัชริตา กั้วพรม', 'เจ้าหน้าที่รักษาความปลอดภัย', 'ปฏิบัติการรักษาความปลอดภัย', 'SES', 'แผนกรักษาความปลอดภัย', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(747, 7200, '10001366', 'นาย วรัญญู ชูนาม', 'เจ้าหน้าที่รักษาความปลอดภัย', 'ปฏิบัติการรักษาความปลอดภัย', 'SES', 'แผนกรักษาความปลอดภัย', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(748, 9000, '10001367', 'นางสาว ณัฐมน ประเสริฐ', 'ช่างเทคนิคระบบรางและระบบจ่ายไฟเหนือราง', 'ระบบรางและจ่ายกำลังไฟฟ้า', 'TRW', 'แผนกระบบรางและระบบจ่ายไฟเหนือราง', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(749, 9000, '10001368', 'นางสาว จุฑารัตน์ เตยกระโทก', 'ช่างเทคนิคระบบรางและระบบจ่ายไฟเหนือราง', 'ระบบรางและจ่ายกำลังไฟฟ้า', 'TRW', 'แผนกระบบรางและระบบจ่ายไฟเหนือราง', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(750, 7200, '10001371', 'นาย ธนันวิชญ์ ชื่นตะโก', 'เจ้าหน้าที่ควบคุมการเดินรถไฟฟ้า', 'ควบคุมการเดินรถ', 'OCC', 'แผนกควบคุมการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(751, 7200, '10001372', 'นาย ฐณรัช เยาวละออง', 'เจ้าหน้าที่ควบคุมการเดินรถไฟฟ้า', 'ควบคุมการเดินรถ', 'OCC', 'แผนกควบคุมการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(752, 7200, '10001373', 'นาย เกษมสันต์ ร้อยสี', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(753, 7200, '10001374', 'นางสาว นฤมล รอดสุด', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(754, 8000, '10001376', 'นาย ธนาธิป กัณหาไชย', 'วิศวกรระบบตู้รถไฟฟ้า', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(755, 7200, '10001377', 'นางสาว รัตน์วรี เปลี่ยนไธสง', 'เจ้าหน้าที่ความปลอดภัย', 'ความปลอดภัยและควบคุมคุณภาพ', 'SAS', 'แผนกความปลอดภัย', NULL, NULL, NULL, '1234567890', '#N/A', '-', 'ภายใต้กำกับกรรมการผู้อำนวยการใหญ่', NULL, 1, 1),
(756, 9000, '10001379', 'นาย พันธกานต์ ผลเจริญ', 'ช่างเทคนิคระบบโทรคมนาคม', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'COM', 'แผนกระบบโทรคมนาคม', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(757, 9000, '10001380', 'นาย ธีรภัทร ปานแย้ม', 'ช่างเทคนิคระบบจัดเก็บค่าโดยสารอัตโนมัติ', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'AFC', 'แผนกระบบจัดเก็บค่าโดยสารอัตโนมัติ', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(758, 7200, '10001381', 'นางสาว กัญญารัตน์ เหรียญเจริญ', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(759, 7200, '10001382', 'นางสาว ชนิกานต์ โสวัณณะ', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(760, 7200, '10001383', 'นาย ชินกฤต การะเกตุ', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(761, 7200, '10001384', 'นางสาว ภวิตรา ชื่นเกษม', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(762, 7200, '10001385', 'นาย วรกานต์ โพธิธรรม', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(763, 7200, '10001386', 'นางสาว เอกสตรี คล้ายบรรจง', 'เจ้าหน้าที่ประจำสถานี', 'ปฏิบัติการสถานีรถไฟฟ้า', 'STN', 'แผนกปฏิบัติการสถานีรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ปฏิบัติการสถานีรถไฟฟ้า', 'ปฏิบัติการ', NULL, 1, 1),
(764, 7200, '10001388', 'นางสาว อัคริมา พลกำจัด', 'เจ้าหน้าที่พนักงานสัมพันธ์', 'ทรัพยากรบุคคล', 'HRR', 'แผนกพนักงานสัมพันธ์', NULL, NULL, NULL, '1234567890', '#N/A', 'ทรัพยากรบุคคลและอำนวยการ', 'บริหาร', NULL, 1, 1),
(765, 8000, '10001389', 'นาย ปานตะวัน หงิมดี', 'วิศวกรระบบจ่ายกำลังไฟฟ้า', 'ระบบรางและจ่ายกำลังไฟฟ้า', 'PSY', 'แผนกระบบจ่ายกำลังไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(766, 9000, '10001390', 'นาย ณฤดล ธรรมิกพงษ์', 'ช่างเทคนิคระบบรางและระบบจ่ายไฟเหนือราง', 'ระบบรางและจ่ายกำลังไฟฟ้า', 'TRW', 'แผนกระบบรางและระบบจ่ายไฟเหนือราง', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(767, 7200, '10001391', 'นาย กุณฑ์ กลับแสง', 'เจ้าหน้าที่กลยุทธ์การตลาดและพัฒนาธุรกิจ', 'การตลาดและพัฒนาธุรกิจ', 'SMB', 'แผนกกลยุทธ์การตลาดและพัฒนาธุรกิจ', NULL, NULL, NULL, '1234567890', '#N/A', 'ธุรกิจองค์กร', 'บริหาร', NULL, 1, 1),
(768, 7200, '10001392', 'นาย รัชพล วรเวชวิทยา', 'เจ้าหน้าที่กลยุทธ์การตลาดและพัฒนาธุรกิจ', 'การตลาดและพัฒนาธุรกิจ', 'SMB', 'แผนกกลยุทธ์การตลาดและพัฒนาธุรกิจ', NULL, NULL, NULL, '1234567890', '#N/A', 'ธุรกิจองค์กร', 'บริหาร', NULL, 1, 1),
(769, 9000, '10001393', 'นาย ศุภฤกษ์ บุญพิชัย', 'ช่างเทคนิคระบบอาณัติสัญญาณ', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'SIG', 'แผนกระบบอาณัติสัญญาณ', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(770, 8000, '10001394', 'นาย ธนพล บัวฮมบุรา', 'วิศวกรระบบโครงสร้างพื้นฐาน', 'ระบบโครงสร้างพื้นฐาน', 'CIV', 'แผนกระบบโครงสร้างพื้นฐาน', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(771, 8000, '10001395', 'นาย ณัฐดนัย ดาวสุวรรณ', 'วิศวกรระบบโครงสร้างพื้นฐาน', 'ระบบโครงสร้างพื้นฐาน', 'CIV', 'แผนกระบบโครงสร้างพื้นฐาน', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(772, 8000, '10001396', 'นาย ชยพัทธ์ ฐีรวัฒดรัณภพ', 'วิศวกรระบบตู้รถไฟฟ้า', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(773, 7200, '10001397', 'นางสาว อัณชนา มาลำโกน', 'เจ้าหน้าที่บัญชี', 'งานบัญชีและการเงิน', 'ACC', 'แผนกบัญชี', NULL, NULL, NULL, '1234567890', '#N/A', 'บัญชีและการเงิน', 'บริหาร', NULL, 1, 1),
(774, 7200, '10001398', 'นาย ภัทรพงษ์ จันพวง', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(775, 8000, '10001399', 'นาย วัชรวีร์ วัฒนาดิลกกุล', 'วิศวกรระบบโครงสร้างพื้นฐาน', 'ระบบโครงสร้างพื้นฐาน', 'CIV', 'แผนกระบบโครงสร้างพื้นฐาน', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(776, 8000, '10001400', 'นางสาว บุญญาพร วัลลภาทิตย์', 'วิศวกรระบบตู้รถไฟฟ้า', 'งานซ่อมบำรุงรถไฟฟ้า', 'RST', 'แผนกระบบตู้รถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(777, 7200, '10001401', 'นาย ธีรภัทร์ อินทรสุคนธ์', 'เจ้าหน้าที่พัสดุ', 'พัสดุและบริหารทรัพย์สิน', 'STR', 'แผนกพัสดุ', NULL, NULL, NULL, '1234567890', '#N/A', 'บัญชีและการเงิน', 'บริหาร', NULL, 1, 1),
(778, 5000, '10001402', 'นาย กิตติภพ นุชธานี', 'ผู้จัดการแผนกตรวจสอบภายใน', 'ตรวจสอบภายใน', 'IAV', 'แผนกตรวจสอบภายใน', NULL, NULL, NULL, '1234567890', '#N/A', 'ตรวจสอบภายใน', 'ภายใต้กำกับกรรมการผู้อำนวยการใหญ่', NULL, 1, 1),
(779, 7200, '10001403', 'นางสาว อัมรัตน์ กลิ่นทอง', 'เจ้าหน้าที่งบประมาณ', 'นโยบาย แผนและบริหารความเสี่ยง', 'BGS', 'แผนกงบประมาณ', NULL, NULL, NULL, '1234567890', '#N/A', 'วางแผนและกลยุทธ์องค์กร', 'ภายใต้กำกับกรรมการผู้อำนวยการใหญ่', NULL, 1, 1),
(780, 7200, '10001404', 'นางสาว นปภา ฟองเขียว', 'เจ้าหน้าที่ความปลอดภัย', 'ความปลอดภัยและควบคุมคุณภาพ', 'SAS', 'แผนกความปลอดภัย', NULL, NULL, NULL, '1234567890', '#N/A', '-', 'ภายใต้กำกับกรรมการผู้อำนวยการใหญ่', NULL, 1, 1),
(781, 7200, '10001405', 'นาย อุดมศักดิ์ เปรมกิจ', 'เจ้าหน้าที่พนักงานสัมพันธ์', 'ทรัพยากรบุคคล', 'HRR', 'แผนกพนักงานสัมพันธ์', NULL, NULL, NULL, '1234567890', '#N/A', 'ทรัพยากรบุคคลและอำนวยการ', 'บริหาร', NULL, 1, 1),
(782, 8000, '10001406', 'นางสาว ชนกนันท์ เสนาธรรม', 'วิศวกรระบบโทรคมนาคม', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'COM', 'แผนกระบบโทรคมนาคม', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(783, 9000, '10001407', 'นาย อัครเดช ผลิตกุล', 'ช่างเทคนิคระบบโทรคมนาคม', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'COM', 'แผนกระบบโทรคมนาคม', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(784, 9000, '10001408', 'นาย สรวง พงศ์ปัญจศีล', 'ช่างเทคนิคระบบโทรคมนาคม', 'งานระบบอุปกรณ์ระบบรถไฟฟ้า', 'COM', 'แผนกระบบโทรคมนาคม', NULL, NULL, NULL, '1234567890', '#N/A', 'ระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า', 'วิศวกรรม', NULL, 1, 1),
(785, 7200, '10001409', 'นาย พรภวิษย์ อมรฤทธิ์', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(786, 7200, '10001410', 'นางสาว กัญญ์ภัคสร ทองกุลศิริวัฒน์', 'เจ้าหน้าที่ควบคุมรถไฟฟ้า', 'ปฏิบัติการเดินรถไฟฟ้า', 'TCS', 'แผนกปฏิบัติการเดินรถไฟฟ้า', NULL, NULL, NULL, '1234567890', '#N/A', 'ควบคุมการเดินรถ', 'ปฏิบัติการ', NULL, 1, 1),
(787, 8000, '10001411', 'นาย พุฒิพัฒน์ อัครวงษ์โอฬาร', 'วิศวกรระบบโครงสร้างพื้นฐาน', 'ระบบโครงสร้างพื้นฐาน', 'CIV', 'แผนกระบบโครงสร้างพื้นฐาน', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(788, 8000, '10001412', 'นาย วัชระ โพธิ์ยี่', 'วิศวกรระบบโครงสร้างพื้นฐาน', 'ระบบโครงสร้างพื้นฐาน', 'CIV', 'แผนกระบบโครงสร้างพื้นฐาน', NULL, NULL, NULL, '1234567890', '#N/A', 'โครงสร้างพื้นฐาน', 'วิศวกรรม', NULL, 1, 1),
(790, 0, 'ADMIN001', 'System Super Admin', '', '', 'CIS', '', 'admin@srtet.co.th', '', NULL, 'srtet2026', '', '', '', 'super_admin', 1, 0);

-- --------------------------------------------------------

--
-- Table structure for table `system_pages`
--

CREATE TABLE `system_pages` (
  `id` int(11) NOT NULL,
  `file_name` varchar(100) NOT NULL COMMENT 'เช่น staff.php',
  `page_label` varchar(100) NOT NULL COMMENT 'เช่น จัดการข้อมูลพนักงาน'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `system_pages`
--

INSERT INTO `system_pages` (`id`, `file_name`, `page_label`) VALUES
(1, 'index.php', 'Dashboard'),
(2, 'staff.php', 'Staff Search'),
(3, 'video.php', 'Video'),
(4, 'holiday.php', 'วันหยุดประจำปี'),
(5, 'news_pr.php', 'ข่าวประชาสัมพันธ์'),
(6, 'news_media.php', 'ข่าวชี้แจงสื่อมวลชน'),
(7, 'news_daily.php', 'ข่าวตัดรายวัน'),
(8, 'it_manual.php', 'คู่มือระบบสารสนเทศ'),
(9, 'ess.php', 'ESS(eUnite) Manual'),
(10, 'cmms.php', 'CMMS(CIMCO) Manual'),
(11, 'sap.php', 'Budget&PR Manual'),
(12, 'po.php', 'PO Manual'),
(13, 'dms.php', 'DMS Manual(RED Line Document)'),
(14, 'log.php', 'Log Update Version'),
(15, 'iad.php', 'ฝ่ายตรวจสอบภายใน'),
(16, 'exd.php', 'ฝ่ายสำนักกรรมการผู้อำนวยการใหญ่'),
(17, 'pcd.php', 'ฝ่ายวางแผนและกลยุทธ์องค์กร'),
(18, 'sqd.php', 'ส่วนความปลอดภัยและควบคุมคุณภาพ'),
(19, 'hcd.php', 'ฝ่ายทรัพยากรบุคคลและอำนวยการ'),
(20, 'afd.php', 'ฝ่ายบัญชีและการเงิน'),
(21, 'cbd.php', 'ฝ่ายธุรกิจองค์กร'),
(22, 'scm.php', 'ส่วนจัดซื้อ'),
(23, 'opd.php', 'ฝ่ายควบคุมการเดินรถ'),
(24, 'sod.php', 'ฝ่ายปฏิบัติการสถานีรถไฟฟ้า'),
(25, 'cid.php', 'ฝ่ายโครงสร้างพื้นฐาน'),
(26, 'erd.php', 'ฝ่ายระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า'),
(27, 'mcd.php', 'ส่วนวิศวกรรมซ่อมบำรุง'),
(28, 'meeting_report.php', 'รายงานการประชุม'),
(29, 'report.php', 'รายงานสรุปข้อสั่งการ-คฟร'),
(30, 'fire_registration.php', 'ทะเบียนถังดับเพลิง'),
(31, 'fire_location.php', 'จัดการสถานที่ติดตั้งถัง'),
(32, 'fire_check.php', 'บันทึกการตรวจสอบถังดับเพลิง');

-- --------------------------------------------------------

--
-- Table structure for table `video_gallery`
--

CREATE TABLE `video_gallery` (
  `id` int(11) NOT NULL,
  `v_title` varchar(255) NOT NULL,
  `v_path` varchar(255) NOT NULL,
  `v_desc` text DEFAULT NULL,
  `id_sec` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `video_gallery`
--

INSERT INTO `video_gallery` (`id`, `v_title`, `v_path`, `v_desc`, `id_sec`, `created_at`) VALUES
(1, 'แนะนำ', 'uploads/gallery/VID_1773126167_69afc21708d24.mp4', 'test', 'CIS', '2026-03-10 07:02:47'),
(4, 'ts', 'uploads/gallery/VID_1775145396_69ce91b463d00.mp4', 'test', 'ACC', '2026-04-02 15:56:38');

-- --------------------------------------------------------

--
-- Table structure for table `web_counter`
--

CREATE TABLE `web_counter` (
  `id` int(11) NOT NULL,
  `visit_date` date NOT NULL,
  `visit_count` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `web_counter`
--

INSERT INTO `web_counter` (`id`, `visit_date`, `visit_count`) VALUES
(1, '2026-03-23', 2),
(2, '2026-03-24', 1),
(3, '2026-03-25', 1),
(4, '2026-03-26', 1),
(5, '2026-03-27', 2),
(6, '2026-03-30', 1),
(7, '2026-03-31', 1),
(8, '2026-04-01', 1),
(9, '2026-04-02', 1),
(10, '2026-04-03', 1),
(11, '2026-04-04', 1),
(12, '2026-04-06', 1),
(14, '2026-04-07', 1),
(15, '2026-04-08', 1),
(16, '2026-04-16', 1),
(17, '2026-04-17', 1),
(18, '2026-04-20', 1),
(19, '2026-04-21', 1),
(20, '2026-04-22', 1),
(21, '2026-04-23', 1),
(22, '2026-04-24', 1),
(23, '2026-04-28', 1),
(24, '2026-04-29', 1),
(25, '2026-04-30', 1),
(26, '2026-05-05', 1),
(27, '2026-05-11', 1),
(28, '2026-05-12', 1),
(29, '2026-05-14', 1),
(30, '2026-05-18', 1),
(31, '2026-05-19', 1),
(32, '2026-05-20', 1),
(33, '2026-05-21', 1),
(34, '2026-05-22', 1),
(35, '2026-05-23', 2),
(36, '2026-05-24', 2),
(37, '2026-05-25', 2),
(38, '2026-05-26', 1),
(39, '2026-05-27', 2),
(40, '2026-05-28', 3),
(41, '2026-05-29', 1),
(42, '2026-06-04', 1),
(43, '2026-06-05', 1);

-- --------------------------------------------------------

--
-- Table structure for table `web_counter_ips`
--

CREATE TABLE `web_counter_ips` (
  `id` int(11) NOT NULL,
  `ip_address` varchar(50) NOT NULL,
  `visit_date` date NOT NULL,
  `computer_name` varchar(100) DEFAULT NULL,
  `first_visit` datetime DEFAULT current_timestamp(),
  `last_activity` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `web_counter_ips`
--

INSERT INTO `web_counter_ips` (`id`, `ip_address`, `visit_date`, `computer_name`, `first_visit`, `last_activity`) VALUES
(1, '::1', '2026-03-23', NULL, '2026-04-03 00:47:25', '2026-04-03 00:47:25'),
(2, '10.11.101.175', '2026-03-23', NULL, '2026-04-03 00:47:25', '2026-04-03 00:47:25'),
(3, '::1', '2026-03-24', NULL, '2026-04-03 00:47:25', '2026-04-03 00:47:25'),
(4, '::1', '2026-03-25', NULL, '2026-04-03 00:47:25', '2026-04-03 00:47:25'),
(5, '::1', '2026-03-26', NULL, '2026-04-03 00:47:25', '2026-04-03 00:47:25'),
(6, '::1', '2026-03-27', NULL, '2026-04-03 00:47:25', '2026-04-03 00:47:25'),
(7, '10.11.104.2', '2026-03-27', NULL, '2026-04-03 00:47:25', '2026-04-03 00:47:25'),
(8, '::1', '2026-03-30', NULL, '2026-04-03 00:47:25', '2026-04-03 00:47:25'),
(9, '::1', '2026-03-31', NULL, '2026-04-03 00:47:25', '2026-04-03 00:47:25'),
(10, '::1', '2026-04-01', NULL, '2026-04-03 00:47:25', '2026-04-03 00:47:25'),
(21, '::1', '2026-04-02', 'NB06_0009.SRTET.CO.TH', '2026-04-03 01:02:58', '2026-04-03 01:55:31'),
(65, '::1', '2026-04-03', 'NB06_0009.SRTET.CO.TH', '2026-04-03 13:09:24', '2026-04-04 00:12:41'),
(263, '::1', '2026-04-04', 'NB06_0009.SRTET.CO.TH', '2026-04-04 17:59:39', '2026-04-04 18:05:14'),
(277, '::1', '2026-04-06', 'NB06_0009.SRTET.CO.TH', '2026-04-06 15:48:39', '2026-04-06 19:13:44'),
(278, '::1', '2026-04-07', 'NB06_0009.SRTET.CO.TH', '2026-04-07 15:08:34', '2026-04-07 15:11:38'),
(279, '::1', '2026-04-08', 'NB06_0009.SRTET.CO.TH', '2026-04-08 10:27:51', '2026-04-08 10:28:42'),
(280, '::1', '2026-04-16', 'NB06_0009.SRTET.CO.TH', '2026-04-16 09:11:13', '2026-04-16 16:37:50'),
(281, '::1', '2026-04-17', 'NB06_0009.SRTET.CO.TH', '2026-04-17 08:28:11', '2026-04-17 16:51:36'),
(282, '::1', '2026-04-20', 'NB06_0009.SRTET.CO.TH', '2026-04-20 08:55:37', '2026-04-20 16:41:46'),
(283, '::1', '2026-04-21', 'NB06_0009.SRTET.CO.TH', '2026-04-21 08:49:37', '2026-04-21 11:08:57'),
(284, '::1', '2026-04-22', 'NB06_0009.SRTET.CO.TH', '2026-04-22 10:36:49', '2026-04-22 15:59:09'),
(285, '::1', '2026-04-23', 'NB06_0009.SRTET.CO.TH', '2026-04-23 09:00:15', '2026-04-23 13:11:31'),
(286, '::1', '2026-04-24', 'NB06_0009.SRTET.CO.TH', '2026-04-24 13:15:59', '2026-04-24 15:29:50'),
(287, '::1', '2026-04-28', 'NB06_0009.SRTET.CO.TH', '2026-04-28 13:41:37', '2026-04-28 15:27:27'),
(288, '::1', '2026-04-29', 'NB06_0009.SRTET.CO.TH', '2026-04-29 08:49:39', '2026-04-29 16:13:58'),
(289, '::1', '2026-04-30', 'NB06_0009.SRTET.CO.TH', '2026-04-30 15:46:54', '2026-04-30 15:47:11'),
(290, '::1', '2026-05-05', 'NB06_0009.SRTET.CO.TH', '2026-05-05 10:11:13', '2026-05-05 10:11:13'),
(291, '::1', '2026-05-11', 'NB06_0009.SRTET.CO.TH', '2026-05-11 08:23:20', '2026-05-11 09:47:20'),
(292, '::1', '2026-05-12', 'NB06_0009.SRTET.CO.TH', '2026-05-12 09:06:50', '2026-05-12 16:37:02'),
(293, '::1', '2026-05-14', 'NB06_0009.SRTET.CO.TH', '2026-05-14 08:57:41', '2026-05-14 16:43:12'),
(294, '::1', '2026-05-18', 'NB06_0009.SRTET.CO.TH', '2026-05-18 09:06:02', '2026-05-18 15:39:06'),
(295, '::1', '2026-05-19', 'NB06_0009.SRTET.CO.TH', '2026-05-19 09:02:35', '2026-05-19 16:06:35'),
(296, '::1', '2026-05-20', 'NB06_0009.SRTET.CO.TH', '2026-05-20 08:47:26', '2026-05-21 04:49:28'),
(297, '::1', '2026-05-21', 'NB06_0009.SRTET.CO.TH', '2026-05-21 20:42:15', '2026-05-21 21:08:13'),
(298, '::1', '2026-05-22', 'NB06_0009.SRTET.CO.TH', '2026-05-22 09:38:48', '2026-05-23 01:14:25'),
(299, '::1', '2026-05-23', 'NB06_0009.SRTET.CO.TH', '2026-05-23 14:44:45', '2026-05-24 00:47:20'),
(300, '172.20.10.1', '2026-05-23', '172.20.10.1', '2026-05-23 18:23:06', '2026-05-24 00:47:12'),
(301, '::1', '2026-05-24', 'NB06_0009.SRTET.CO.TH', '2026-05-24 10:16:54', '2026-05-24 12:34:46'),
(302, '172.20.10.1', '2026-05-24', '172.20.10.1', '2026-05-24 10:20:46', '2026-05-24 10:44:19'),
(303, '::1', '2026-05-25', 'NB06_0009.SRTET.CO.TH', '2026-05-25 23:25:09', '2026-05-26 04:56:22'),
(304, '172.20.10.1', '2026-05-25', '172.20.10.1', '2026-05-25 23:32:32', '2026-05-26 04:54:18'),
(305, '::1', '2026-05-26', 'NB06_0009.SRTET.CO.TH', '2026-05-26 05:11:02', '2026-05-26 23:09:14'),
(306, '::1', '2026-05-27', 'NB06_0009.SRTET.CO.TH', '2026-05-27 09:12:48', '2026-05-27 15:39:34'),
(307, '172.20.10.1', '2026-05-27', '172.20.10.1', '2026-05-27 11:09:42', '2026-05-27 11:40:50'),
(308, '127.0.0.1', '2026-05-28', 'its.localhost', '2026-05-28 09:58:13', '2026-05-28 09:58:13'),
(309, '::1', '2026-05-28', 'NB06_0009.SRTET.CO.TH', '2026-05-28 09:58:31', '2026-05-29 02:03:35'),
(310, '172.20.10.1', '2026-05-28', '172.20.10.1', '2026-05-28 21:36:49', '2026-05-28 21:36:49'),
(311, '::1', '2026-05-29', 'NB06_0009.SRTET.CO.TH', '2026-05-29 09:21:40', '2026-05-29 14:14:33'),
(312, '::1', '2026-06-04', 'DESKTOP-O4H94P1', '2026-06-04 22:27:10', '2026-06-04 22:27:56'),
(313, '::1', '2026-06-05', 'DESKTOP-O4H94P1', '2026-06-05 11:31:19', '2026-06-05 11:36:38');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin_groups`
--
ALTER TABLE `admin_groups`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `afd_documents`
--
ALTER TABLE `afd_documents`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `announcements`
--
ALTER TABLE `announcements`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `banners`
--
ALTER TABLE `banners`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `calendar`
--
ALTER TABLE `calendar`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cbd_documents`
--
ALTER TABLE `cbd_documents`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cid_documents`
--
ALTER TABLE `cid_documents`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cmms_manual`
--
ALTER TABLE `cmms_manual`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `courses`
--
ALTER TABLE `courses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `course_access_groups`
--
ALTER TABLE `course_access_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_course_group` (`course_id`,`group_name`),
  ADD KEY `idx_course` (`course_id`);

--
-- Indexes for table `course_access_users`
--
ALTER TABLE `course_access_users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_course_user` (`course_id`,`staff_id`),
  ADD KEY `idx_course` (`course_id`);

--
-- Indexes for table `dms_manual`
--
ALTER TABLE `dms_manual`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `erd_documents`
--
ALTER TABLE `erd_documents`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ess_manual`
--
ALTER TABLE `ess_manual`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `exd_documents`
--
ALTER TABLE `exd_documents`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `fire_equipment_logs`
--
ALTER TABLE `fire_equipment_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `equipment_id` (`equipment_id`);

--
-- Indexes for table `fire_extinguishers`
--
ALTER TABLE `fire_extinguishers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `fire_locations`
--
ALTER TABLE `fire_locations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `hcd_documents`
--
ALTER TABLE `hcd_documents`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `holidays`
--
ALTER TABLE `holidays`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `iad_documents`
--
ALTER TABLE `iad_documents`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `it_manual`
--
ALTER TABLE `it_manual`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `lessons`
--
ALTER TABLE `lessons`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `lesson_notes`
--
ALTER TABLE `lesson_notes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_staff_lesson_date` (`staff_id`,`lesson_id`,`note_date`),
  ADD KEY `idx_staff_id` (`staff_id`),
  ADD KEY `idx_lesson_id` (`lesson_id`),
  ADD KEY `idx_note_date` (`note_date`);

--
-- Indexes for table `lesson_progress`
--
ALTER TABLE `lesson_progress`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `logs`
--
ALTER TABLE `logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `mcd_documents`
--
ALTER TABLE `mcd_documents`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `meeting_reports`
--
ALTER TABLE `meeting_reports`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `news_daily`
--
ALTER TABLE `news_daily`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `news_media`
--
ALTER TABLE `news_media`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `news_pr`
--
ALTER TABLE `news_pr`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `opd_documents`
--
ALTER TABLE `opd_documents`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pcd_documents`
--
ALTER TABLE `pcd_documents`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `po_manual`
--
ALTER TABLE `po_manual`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `reports`
--
ALTER TABLE `reports`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sap_manual`
--
ALTER TABLE `sap_manual`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `scm_documents`
--
ALTER TABLE `scm_documents`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sod_documents`
--
ALTER TABLE `sod_documents`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sqd_documents`
--
ALTER TABLE `sqd_documents`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `staff`
--
ALTER TABLE `staff`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id_no` (`id_no`),
  ADD UNIQUE KEY `id_no_2` (`id_no`),
  ADD UNIQUE KEY `id_no_3` (`id_no`),
  ADD UNIQUE KEY `id_no_4` (`id_no`);

--
-- Indexes for table `system_pages`
--
ALTER TABLE `system_pages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `video_gallery`
--
ALTER TABLE `video_gallery`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `web_counter`
--
ALTER TABLE `web_counter`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `visit_date` (`visit_date`);

--
-- Indexes for table `web_counter_ips`
--
ALTER TABLE `web_counter_ips`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ip_address` (`ip_address`,`visit_date`),
  ADD UNIQUE KEY `unique_ip_per_day` (`ip_address`,`visit_date`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin_groups`
--
ALTER TABLE `admin_groups`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=224;

--
-- AUTO_INCREMENT for table `afd_documents`
--
ALTER TABLE `afd_documents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `announcements`
--
ALTER TABLE `announcements`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `banners`
--
ALTER TABLE `banners`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `calendar`
--
ALTER TABLE `calendar`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `cbd_documents`
--
ALTER TABLE `cbd_documents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `cid_documents`
--
ALTER TABLE `cid_documents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `cmms_manual`
--
ALTER TABLE `cmms_manual`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `courses`
--
ALTER TABLE `courses`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `course_access_groups`
--
ALTER TABLE `course_access_groups`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `course_access_users`
--
ALTER TABLE `course_access_users`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `dms_manual`
--
ALTER TABLE `dms_manual`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `erd_documents`
--
ALTER TABLE `erd_documents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ess_manual`
--
ALTER TABLE `ess_manual`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `exd_documents`
--
ALTER TABLE `exd_documents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `fire_equipment_logs`
--
ALTER TABLE `fire_equipment_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;

--
-- AUTO_INCREMENT for table `fire_extinguishers`
--
ALTER TABLE `fire_extinguishers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=635;

--
-- AUTO_INCREMENT for table `fire_locations`
--
ALTER TABLE `fire_locations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=643;

--
-- AUTO_INCREMENT for table `hcd_documents`
--
ALTER TABLE `hcd_documents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `holidays`
--
ALTER TABLE `holidays`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT for table `iad_documents`
--
ALTER TABLE `iad_documents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `it_manual`
--
ALTER TABLE `it_manual`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `lessons`
--
ALTER TABLE `lessons`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `lesson_notes`
--
ALTER TABLE `lesson_notes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `lesson_progress`
--
ALTER TABLE `lesson_progress`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `logs`
--
ALTER TABLE `logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=204;

--
-- AUTO_INCREMENT for table `mcd_documents`
--
ALTER TABLE `mcd_documents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `meeting_reports`
--
ALTER TABLE `meeting_reports`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `news_daily`
--
ALTER TABLE `news_daily`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `news_media`
--
ALTER TABLE `news_media`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `news_pr`
--
ALTER TABLE `news_pr`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `opd_documents`
--
ALTER TABLE `opd_documents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `pcd_documents`
--
ALTER TABLE `pcd_documents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `po_manual`
--
ALTER TABLE `po_manual`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `reports`
--
ALTER TABLE `reports`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `sap_manual`
--
ALTER TABLE `sap_manual`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `scm_documents`
--
ALTER TABLE `scm_documents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `sessions`
--
ALTER TABLE `sessions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `sod_documents`
--
ALTER TABLE `sod_documents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `sqd_documents`
--
ALTER TABLE `sqd_documents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `staff`
--
ALTER TABLE `staff`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=791;

--
-- AUTO_INCREMENT for table `system_pages`
--
ALTER TABLE `system_pages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `video_gallery`
--
ALTER TABLE `video_gallery`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `web_counter`
--
ALTER TABLE `web_counter`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT for table `web_counter_ips`
--
ALTER TABLE `web_counter_ips`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=314;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
