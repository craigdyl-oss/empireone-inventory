-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 23, 2026 at 09:15 AM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.0.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `inventory_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `approval_requests`
--

CREATE TABLE `approval_requests` (
  `id` int(11) NOT NULL,
  `requested_by` varchar(150) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `action_type` enum('create','update','delete') NOT NULL,
  `resource_type` varchar(50) NOT NULL,
  `resource_id` int(11) DEFAULT NULL,
  `resource_name` varchar(255) DEFAULT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`payload`)),
  `notes` text DEFAULT NULL,
  `status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `reviewed_by` varchar(150) DEFAULT NULL,
  `review_notes` text DEFAULT NULL,
  `reviewed_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `approval_requests`
--

INSERT INTO `approval_requests` (`id`, `requested_by`, `user_id`, `action_type`, `resource_type`, `resource_id`, `resource_name`, `payload`, `notes`, `status`, `reviewed_by`, `review_notes`, `reviewed_at`, `created_at`, `updated_at`) VALUES
(1, 'Zen Angelo Palay', 10, 'create', 'Assignment', NULL, 'Inplay Headset → Saratos', '{\"product_id\":\"79\",\"assignee_name\":\"Saratos\",\"assigned_by\":\"Zen Angelo Palay\",\"due_back\":\"2027-06-05\",\"location_id\":2,\"notes\":\"Station: WEBY\"}', 'Deploy asset to Saratos (WEBY)', 'approved', 'Administrator', '', '2026-06-05 13:49:15', '2026-06-05 13:48:24', '2026-06-05 13:49:15'),
(2, 'Chowking', 8, 'create', 'Assignment', NULL, 'A4Tech → Carl P.', '{\"product_id\":\"83\",\"assignee_name\":\"Carl P.\",\"assigned_by\":\"Chowking\",\"due_back\":null,\"location_id\":1,\"notes\":\"Station: JTV\"}', 'Deploy asset to Carl P. (JTV)', 'approved', 'Administrator', '', '2026-06-05 14:46:19', '2026-06-05 14:45:10', '2026-06-05 14:46:19'),
(3, 'Chowking', 8, 'create', 'Assignment', NULL, 'A4Tech → Carl P.', '{\"product_id\":\"86\",\"assignee_name\":\"Carl P.\",\"assigned_by\":\"Chowking\",\"due_back\":null,\"location_id\":1,\"notes\":\"Station: JTV\"}', 'Deploy asset to Carl P. (JTV)', 'approved', 'Administrator', '', '2026-06-05 14:46:16', '2026-06-05 14:45:24', '2026-06-05 14:46:16'),
(4, 'Chowking', 8, 'create', 'Assignment', NULL, 'A4Tech → Bembang', '{\"product_id\":\"82\",\"assignee_name\":\"Bembang\",\"assigned_by\":\"Chowking\",\"due_back\":\"2026-06-05\",\"location_id\":2,\"notes\":\"Station: WEBY\"}', 'Deploy asset to Bembang (WEBY)', 'rejected', 'Administrator', '', '2026-06-05 14:59:00', '2026-06-05 14:54:18', '2026-06-05 14:59:00'),
(5, 'Chowking', 8, 'create', 'Assignment', NULL, 'A4Tech → Bembang', '{\"product_id\":\"82\",\"assignee_name\":\"Bembang\",\"assigned_by\":\"Chowking\",\"due_back\":\"2026-06-05\",\"location_id\":2,\"notes\":\"Station: WEBY\"}', 'Deploy asset to Bembang (WEBY)', 'approved', 'Administrator', '', '2026-06-05 15:00:22', '2026-06-05 15:00:02', '2026-06-05 15:00:22'),
(6, 'Chowking', 8, 'create', 'Assignment', NULL, 'A4Tech → Dasilay', '{\"product_id\":84,\"assignee_name\":\"Dasilay\",\"assigned_by\":\"Chowking\",\"due_back\":null,\"location_id\":1,\"notes\":\"Station: JTV\"}', 'Deploy asset to Dasilay', 'approved', 'Administrator', '', '2026-06-08 16:00:06', '2026-06-08 15:59:26', '2026-06-08 16:00:06'),
(7, 'Chowking', 8, 'create', 'Assignment', NULL, 'A4Tech → Raven O.', '{\"product_id\":\"85\",\"assignee_name\":\"Raven O.\",\"assigned_by\":\"Chowking\",\"due_back\":null,\"location_id\":1,\"notes\":\"Station: JTV\"}', 'Deploy asset to Raven O. (JTV)', 'rejected', 'Administrator', '', '2026-06-20 16:21:36', '2026-06-08 16:06:40', '2026-06-20 16:21:36'),
(8, 'Chowking', 8, 'create', 'Assignment', NULL, 'A4Tech → Raven O.', '{\"product_id\":\"85\",\"assignee_name\":\"Raven O.\",\"assigned_by\":\"Chowking\",\"due_back\":null,\"location_id\":1,\"notes\":\"Station: JTV\"}', 'Deploy asset to Raven O. (JTV)', 'rejected', 'Administrator', '', '2026-06-20 16:21:37', '2026-06-08 16:10:33', '2026-06-20 16:21:37'),
(9, 'Chowking', 8, 'create', 'Assignment', NULL, 'A4Tech → Bembang', '{\"product_id\":\"85\",\"assignee_name\":\"Bembang\",\"assigned_by\":\"Chowking\",\"due_back\":null,\"location_id\":2,\"notes\":\"Station: WEBY\"}', 'Deploy asset to Bembang (WEBY)', 'rejected', 'Administrator', '', '2026-06-20 16:21:41', '2026-06-09 08:32:14', '2026-06-20 16:21:41'),
(10, 'Chowking', 8, 'create', 'Assignment', NULL, 'A4Tech → Raven O.', '{\"product_id\":\"85\",\"assignee_name\":\"Raven O.\",\"assigned_by\":\"Chowking\",\"due_back\":null,\"location_id\":1,\"notes\":\"Station: JTV\"}', 'Deploy asset to Raven O. (JTV)', 'rejected', 'Administrator', '', '2026-06-20 16:21:49', '2026-06-09 08:49:54', '2026-06-20 16:21:49'),
(11, 'Chowking', 8, 'create', 'Assignment', NULL, 'A4Tech → Charles', '{\"product_id\":\"85\",\"assignee_name\":\"Charles\",\"assigned_by\":\"Chowking\",\"due_back\":null,\"location_id\":2,\"notes\":\"Station: WEBY\"}', 'Deploy asset to Charles (WEBY)', 'rejected', 'Administrator', '', '2026-06-20 16:21:48', '2026-06-09 08:53:39', '2026-06-20 16:21:48'),
(12, 'Chowking', 8, 'create', 'Assignment', NULL, 'A4Tech → Raven O.', '{\"product_id\":\"85\",\"assignee_name\":\"Raven O.\",\"assigned_by\":\"Chowking\",\"due_back\":null,\"location_id\":1,\"notes\":\"Station: JTV\"}', 'Deploy asset to Raven O. (JTV)', 'rejected', 'Administrator', '', '2026-06-20 16:21:46', '2026-06-09 08:59:00', '2026-06-20 16:21:46'),
(13, 'Chowking', 8, 'create', 'Assignment', NULL, 'A4Tech → Dasilay', '{\"product_id\":\"85\",\"assignee_name\":\"Dasilay\",\"assigned_by\":\"Chowking\",\"due_back\":null,\"location_id\":1,\"notes\":\"Station: JTV\"}', 'Deploy asset to Dasilay (JTV)', 'rejected', 'Administrator', '', '2026-06-20 16:21:44', '2026-06-09 09:32:23', '2026-06-20 16:21:44'),
(14, 'Zen Angelo Palay', 10, 'create', 'Assignment', NULL, 'A4Tech → Zen P.', '{\"product_id\":85,\"assignee_name\":\"Zen P.\",\"assigned_by\":\"Zen Angelo Palay\",\"due_back\":\"3001-03-03\",\"location_id\":1,\"notes\":\"Station: WEBY\"}', 'Deploy asset to Zen P.', 'rejected', 'Administrator', '', '2026-06-20 16:21:43', '2026-06-09 09:45:47', '2026-06-20 16:21:43'),
(15, 'Zen Angelo Palay', 10, 'create', 'Assignment', NULL, 'A4Tech → Zen P.', '{\"product_id\":85,\"assignee_name\":\"Zen P.\",\"assigned_by\":\"Zen Angelo Palay\",\"due_back\":\"2027-06-09\",\"location_id\":1,\"notes\":\"Station: WEBY\"}', 'Deploy asset to Zen P.', 'rejected', 'Administrator', '', '2026-06-20 16:21:34', '2026-06-09 09:49:25', '2026-06-20 16:21:34'),
(16, 'Zen Angelo Palay', 10, 'create', 'Assignment', NULL, 'A4Tech → Zen P.', '{\"product_id\":85,\"assignee_name\":\"Zen P.\",\"assigned_by\":\"Zen Angelo Palay\",\"due_back\":\"2027-03-23\",\"location_id\":1,\"notes\":\"Station: WEBY\"}', 'Deploy asset to Zen P.', 'rejected', 'Administrator', '', '2026-06-20 16:21:32', '2026-06-09 09:53:21', '2026-06-20 16:21:32'),
(17, 'Zen Angelo Palay', 10, 'create', 'Assignment', NULL, 'A4Tech → Zen P.', '{\"product_id\":85,\"assignee_name\":\"Zen P.\",\"assigned_by\":\"Zen Angelo Palay\",\"due_back\":\"2027-02-03\",\"location_id\":1,\"notes\":\"Station: WEBY\"}', 'Deploy asset to Zen P.', 'rejected', 'Administrator', '', '2026-06-20 16:21:30', '2026-06-10 09:51:24', '2026-06-20 16:21:30'),
(18, 'Zen Angelo Palay', 10, 'create', 'Assignment', NULL, 'A4Tech → Zen P.', '{\"product_id\":85,\"assignee_name\":\"Zen P.\",\"assigned_by\":\"Zen Angelo Palay\",\"due_back\":\"2027-03-03\",\"location_id\":1,\"notes\":\"Station: WEBY\"}', 'Deploy asset to Zen P.', 'rejected', 'Administrator', '', '2026-06-20 16:21:29', '2026-06-10 10:02:35', '2026-06-20 16:21:29'),
(19, 'Zen Angelo Palay', 10, 'create', 'Assignment', NULL, 'A4Tech → Zen P.', '{\"product_id\":85,\"assignee_name\":\"Zen P.\",\"assigned_by\":\"Zen Angelo Palay\",\"due_back\":\"2027-02-03\",\"location_id\":1,\"notes\":\"Station: WEBY\"}', 'Deploy asset to Zen P.', 'rejected', 'Administrator', '', '2026-06-11 09:13:17', '2026-06-10 12:00:31', '2026-06-11 09:13:17'),
(20, 'Zen Angelo Palay', 10, 'create', 'Assignment', NULL, 'A4Tech → Zen P.', '{\"product_id\":85,\"assignee_name\":\"Zen P.\",\"assigned_by\":\"Zen Angelo Palay\",\"due_back\":\"2027-03-03\",\"location_id\":1,\"notes\":\"Station: WEBY\"}', 'Deploy asset to Zen P.', 'rejected', 'Administrator', '', '2026-06-11 09:13:13', '2026-06-10 12:04:37', '2026-06-11 09:13:13'),
(21, 'Raven Ompar', 11, 'create', 'Assignment', NULL, 'A4Tech → Raven O.', '{\"product_id\":\"85\",\"assignee_name\":\"Raven O.\",\"assigned_by\":\"Raven Ompar\",\"due_back\":null,\"location_id\":1,\"notes\":\"Station: JTV\"}', 'Deploy asset to Raven O. (JTV)', 'rejected', 'Administrator', '', '2026-06-11 09:13:11', '2026-06-10 12:32:40', '2026-06-11 09:13:11'),
(22, 'Raven Ompar', 11, 'create', 'Assignment', NULL, 'A4Tech → Raven O.', '{\"product_id\":\"85\",\"assignee_name\":\"Raven O.\",\"assigned_by\":\"Raven Ompar\",\"due_back\":null,\"location_id\":1,\"notes\":\"Station: JTV\"}', 'Deploy asset to Raven O. (JTV)', 'rejected', 'Administrator', '', '2026-06-11 09:13:08', '2026-06-10 12:32:58', '2026-06-11 09:13:08'),
(23, 'Raven Ompar', 11, 'create', 'Assignment', NULL, 'A4Tech → Carl P.', '{\"product_id\":\"85\",\"assignee_name\":\"Carl P.\",\"assigned_by\":\"Raven Ompar\",\"due_back\":null,\"location_id\":1,\"notes\":\"Station: JTV\"}', 'Deploy asset to Carl P. (JTV)', 'rejected', 'Administrator', '', '2026-06-11 09:13:05', '2026-06-10 12:38:40', '2026-06-11 09:13:05'),
(24, 'Raven Ompar', 11, 'create', 'Assignment', NULL, 'A4Tech → Raven O.', '{\"product_id\":\"85\",\"assignee_name\":\"Raven O.\",\"assigned_by\":\"Raven Ompar\",\"due_back\":null,\"location_id\":1,\"notes\":\"Station: JTV\"}', 'Deploy asset to Raven O. (JTV)', 'approved', 'Administrator', '', '2026-06-10 16:11:37', '2026-06-10 12:49:41', '2026-06-10 16:11:37'),
(25, 'Raven Ompar', 11, 'create', 'Assignment', NULL, 'A4Tech → Carl P.', '{\"product_id\":\"85\",\"assignee_name\":\"Carl P.\",\"assigned_by\":\"Raven Ompar\",\"due_back\":null,\"location_id\":1,\"notes\":\"Station: JTV\"}', 'Deploy asset to Carl P. (JTV)', 'approved', 'Administrator', '', '2026-06-10 16:11:33', '2026-06-10 13:04:48', '2026-06-10 16:11:33'),
(26, 'Raven Ompar', 11, 'create', 'Assignment', NULL, 'A4Tech ? Raven O.', '{\"product_id\":\"85\",\"assignee_name\":\"Raven O.\",\"assigned_by\":\"Raven Ompar\",\"due_back\":null,\"location_id\":1,\"notes\":\"Station: JTV\"}', 'Deploy asset to Raven O. (JTV)', 'rejected', 'Administrator', '', '2026-06-10 16:11:20', '2026-06-10 13:24:15', '2026-06-10 16:11:20'),
(27, 'Zen Angelo Palay', 10, 'create', 'Assignment', NULL, 'A4Tech ? Zen P.', '{\"product_id\":85,\"assignee_name\":\"Zen P.\",\"assigned_by\":\"Zen Angelo Palay\",\"due_back\":\"2027-02-03\",\"location_id\":1,\"notes\":\"Station: WEBY\"}', 'Deploy asset to Zen P.', 'rejected', 'Administrator', '', '2026-06-10 15:50:13', '2026-06-10 13:48:13', '2026-06-10 15:50:13'),
(28, 'Zen Angelo Palay', 10, 'create', 'Assignment', NULL, 'A4Tech ? Zen P.', '{\"product_id\":85,\"assignee_name\":\"Zen P.\",\"assigned_by\":\"Zen Angelo Palay\",\"due_back\":\"2027-03-03\",\"location_id\":1,\"notes\":\"Station: WEBY\"}', 'Deploy asset to Zen P.', 'rejected', 'Administrator', '', '2026-06-10 15:50:10', '2026-06-10 13:50:37', '2026-06-10 15:50:10'),
(29, 'GayaxPalabs', 12, 'create', 'Assignment', NULL, 'Inplay → Bembang', '{\"product_id\":\"89\",\"assignee_name\":\"Bembang\",\"location_id\":\"2\",\"location_name\":\"Pantalan Site 4\",\"station\":\"WEBY\",\"category_id\":\"10\",\"category_name\":\"Keyboards\",\"asset_name\":\"Inplay\",\"serial_number\":\"CVBDERGFD\",\"quantity\":1,\"priority\":\"urgent\",\"date_needed\":\"2026-06-11\",\"due_back\":\"2026-06-11\",\"reason\":\"please\"}', 'please', 'approved', 'Administrator', '', '2026-06-11 09:10:42', '2026-06-11 09:10:01', '2026-06-11 09:10:42'),
(30, 'GayaxPalabs', 12, 'create', 'Assignment', NULL, 'Inplay → Saratos', '{\"product_id\":\"91\",\"assignee_name\":\"Saratos\",\"assigned_by\":\"GayaxPalabs\",\"location_id\":\"2\",\"location_name\":\"Pantalan Site 4\",\"station\":\"WEBY\",\"category_id\":\"10\",\"category_name\":\"Keyboards\",\"asset_name\":\"Inplay\",\"serial_number\":\"ERFDCSERF\",\"quantity\":1,\"priority\":\"urgent\",\"date_needed\":\"2026-06-11\",\"due_back\":\"2026-06-11\",\"notes\":\"Station: WEBY\",\"reason\":\"ss\"}', 'ss', 'approved', 'Administrator', '', '2026-06-11 09:17:56', '2026-06-11 09:17:19', '2026-06-11 09:17:56'),
(31, 'Juan Dela Cruz', 16, 'create', 'Assignment', NULL, 'Inplay Keyboard → Raven O.', '{\"product_id\":\"94\",\"assignee_name\":\"Raven O.\",\"assigned_by\":\"Juan Dela Cruz\",\"location_id\":\"1\",\"location_name\":\"Dungganon SIte 3\",\"station\":\"JTV\",\"category_id\":\"10\",\"category_name\":\"Keyboards\",\"asset_name\":\"Inplay Keyboard\",\"serial_number\":\"SF3\",\"quantity\":1,\"priority\":\"urgent\",\"date_needed\":\"2026-07-18\",\"due_back\":\"2026-07-18\",\"notes\":\"Station: JTV\",\"reason\":\"swap keyboard.\"}', 'swap keyboard.', 'approved', 'Administrator', '', '2026-06-11 14:53:24', '2026-06-11 14:52:59', '2026-06-11 14:53:24'),
(32, 'Zeno Sang', 13, 'create', 'Assignment', NULL, 'Inplay Keyboard → Raven O.', '{\"product_id\":\"92\",\"assignee_name\":\"Raven O.\",\"assigned_by\":\"Zeno Sang\",\"location_id\":\"1\",\"location_name\":\"Dungganon SIte 3\",\"station\":\"JTV\",\"category_id\":\"10\",\"category_name\":\"Keyboards\",\"asset_name\":\"Inplay Keyboard\",\"serial_number\":\"SF1\",\"quantity\":1,\"priority\":\"urgent\",\"date_needed\":\"2026-06-17\",\"due_back\":\"2026-06-17\",\"notes\":\"Station: JTV\",\"reason\":\"REPLACE\"}', 'REPLACE', 'approved', 'Administrator', '', '2026-06-17 10:13:09', '2026-06-17 08:47:19', '2026-06-17 10:13:09'),
(33, 'guy danielo', 24, 'create', 'Assignment', NULL, 'Havit → Saratos', '{\"product_id\":\"102\",\"assignee_name\":\"Saratos\",\"assigned_by\":\"guy danielo\",\"location_id\":\"2\",\"location_name\":\"Pantalan Site 4\",\"station\":\"WEBY\",\"category_id\":\"14\",\"category_name\":\"Mouse\",\"asset_name\":\"Havit\",\"serial_number\":\"ererer\",\"quantity\":1,\"priority\":\"normal\",\"date_needed\":\"2026-06-18\",\"due_back\":\"2026-06-18\",\"notes\":\"Station: WEBY\",\"reason\":\"need\"}', 'need', 'rejected', 'Administrator', '', '2026-06-20 16:21:27', '2026-06-18 12:46:26', '2026-06-20 16:21:27'),
(34, 'Zeno Sang', 13, 'create', 'Assignment', NULL, 'Inplay Keyboard → Zen P.', '{\"product_id\":\"101\",\"assignee_name\":\"Zen P.\",\"assigned_by\":\"Zeno Sang\",\"location_id\":\"1\",\"location_name\":\"Dungganon SIte 3\",\"station\":\"WEBY\",\"category_id\":\"10\",\"category_name\":\"Keyboards\",\"asset_name\":\"Inplay Keyboard\",\"serial_number\":\"SF10\",\"quantity\":1,\"priority\":\"urgent\",\"date_needed\":\"2026-06-19\",\"due_back\":\"2026-06-19\",\"notes\":\"Station: WEBY\",\"reason\":\"replacement\"}', 'replacement', 'approved', 'Administrator', '', '2026-06-19 08:24:29', '2026-06-19 08:24:01', '2026-06-19 08:24:29'),
(35, 'Zeno Sang', 13, 'create', 'Assignment', NULL, 'Inplay Keyboard → Zeno Sang', '{\"product_id\":\"96\",\"assignee_name\":\"Zeno Sang\",\"assigned_by\":\"Zeno Sang\",\"category_id\":\"10\",\"category_name\":\"Keyboards\",\"asset_name\":\"Inplay Keyboard\",\"serial_number\":\"SF5\",\"quantity\":1,\"priority\":\"normal\",\"date_needed\":\"2026-06-19\",\"due_back\":\"2026-06-19\",\"reason\":\"yes\"}', 'yes', 'approved', 'Administrator', '', '2026-06-19 10:59:12', '2026-06-19 10:58:26', '2026-06-19 10:59:12'),
(36, 'Zeno Sang', 13, 'create', 'Assignment', 100, 'Inplay Keyboard for Raven O.', '{\"product_id\":100,\"product_name\":\"Inplay Keyboard\",\"serial_number\":\"SF9\",\"assignee_name\":\"Raven O.\",\"assigned_by\":\"Zeno Sang\",\"category_id\":\"10\",\"category_name\":\"Keyboards\",\"priority\":\"urgent\",\"date_needed\":\"2026-07-11\",\"due_back\":\"2026-07-11\",\"reason\":\"yes\",\"on_behalf_of\":\"Raven O.\"}', 'On behalf of Raven O.: yes', 'approved', 'Administrator', '', '2026-06-20 11:40:45', '2026-06-20 11:38:43', '2026-06-20 11:40:45'),
(37, 'Zeno Sang', 13, 'delete', 'Assignment', 46, 'Inplay Keyboard — return by Zeno Sang', '{\"assignment_id\":\"46\",\"condition\":\"damaged\",\"return_method\":\"dropoff\",\"notes\":\"\"}', 'Return request: damaged', 'approved', 'Administrator', '', '2026-06-20 11:53:48', '2026-06-20 11:52:57', '2026-06-20 11:53:48'),
(38, 'Zeno Sang', 13, 'create', 'Assignment', NULL, 'Inplay Keyboard → Zeno Sang', '{\"product_id\":\"93\",\"assignee_name\":\"Zeno Sang\",\"assigned_by\":\"Zeno Sang\",\"category_id\":\"10\",\"category_name\":\"Keyboards\",\"asset_name\":\"Inplay Keyboard\",\"serial_number\":\"SF2\",\"quantity\":1,\"priority\":\"urgent\",\"date_needed\":\"2026-06-20\",\"due_back\":\"2026-06-20\",\"reason\":\"needed\",\"bulk\":true}', 'needed', 'approved', 'Administrator', '', '2026-06-20 12:03:37', '2026-06-20 12:03:15', '2026-06-20 12:03:37'),
(39, 'Zeno Sang', 13, 'create', 'Assignment', NULL, 'Inplay Keyboard → Zeno Sang', '{\"product_id\":\"95\",\"assignee_name\":\"Zeno Sang\",\"assigned_by\":\"Zeno Sang\",\"category_id\":\"10\",\"category_name\":\"Keyboards\",\"asset_name\":\"Inplay Keyboard\",\"serial_number\":\"SF4\",\"quantity\":1,\"priority\":\"urgent\",\"date_needed\":\"2026-06-20\",\"due_back\":\"2026-06-20\",\"reason\":\"needed\",\"bulk\":true}', 'needed', 'approved', 'Administrator', '', '2026-06-20 12:03:39', '2026-06-20 12:03:15', '2026-06-20 12:03:39'),
(40, 'Zeno Sang', 13, 'create', 'Assignment', NULL, 'Havit → Zeno Sang', '{\"product_id\":\"102\",\"assignee_name\":\"Zeno Sang\",\"assigned_by\":\"Zeno Sang\",\"category_id\":\"14\",\"category_name\":\"Mouse\",\"asset_name\":\"Havit\",\"serial_number\":\"ererer\",\"quantity\":1,\"priority\":\"urgent\",\"date_needed\":\"2026-06-20\",\"due_back\":\"2026-06-20\",\"reason\":\"needed\",\"bulk\":true}', 'needed', 'approved', 'Administrator', '', '2026-06-20 12:03:40', '2026-06-20 12:03:15', '2026-06-20 12:03:40'),
(41, 'Zeno Sang', 13, 'delete', 'Assignment', 50, 'Havit — return by Zeno Sang', '{\"assignment_id\":\"50\",\"product_id\":102,\"condition\":\"damaged\",\"return_method\":\"dropoff\",\"notes\":\"\"}', 'Return request: damaged', 'approved', 'Administrator', '', '2026-06-20 12:04:39', '2026-06-20 12:04:15', '2026-06-20 12:04:39'),
(42, 'Zeno Sang', 13, 'delete', 'Assignment', 49, 'Inplay Keyboard — return by Zeno Sang', '{\"assignment_id\":\"49\",\"product_id\":95,\"condition\":\"damaged\",\"return_method\":\"dropoff\",\"notes\":\"\"}', 'Return request: damaged', 'approved', 'Administrator', '', '2026-06-20 12:55:43', '2026-06-20 12:55:25', '2026-06-20 12:55:43'),
(43, 'Zeno Sang', 13, 'delete', 'Assignment', 48, 'Inplay Keyboard — return by Zeno Sang', '{\"assignment_id\":\"48\",\"product_id\":93,\"condition\":\"good\",\"return_method\":\"dropoff\",\"notes\":\"\"}', 'Return request: good', 'approved', 'Administrator', '', '2026-06-20 15:50:50', '2026-06-20 15:50:27', '2026-06-20 15:50:50'),
(44, 'Zeno Sang', 13, 'create', 'Assignment', NULL, 'Inplay Keyboard → Zeno Sang', '{\"product_id\":\"99\",\"assignee_name\":\"Zeno Sang\",\"assigned_by\":\"Zeno Sang\",\"category_id\":\"10\",\"category_name\":\"Keyboards\",\"asset_name\":\"Inplay Keyboard\",\"serial_number\":\"SF8\",\"quantity\":1,\"priority\":\"urgent\",\"date_needed\":\"2026-06-20\",\"due_back\":\"2026-06-20\",\"reason\":\"dd\"}', 'dd', 'approved', 'Administrator', '', '2026-06-20 16:21:18', '2026-06-20 16:21:00', '2026-06-20 16:21:18'),
(45, 'Gadwhen Dollente', 25, 'create', 'asset_request', NULL, 'Gadwhen Dollente', '{\"assignee\":\"Gadwhen Dollente\",\"department\":\"Leader\",\"purpose\":\"Replacement\",\"date_deployed\":\"June 23, 2026\",\"expected_return\":\"June 23, 2026\",\"remarks\":\"yes\",\"assets\":[{\"name\":\"Inplay Headset\",\"tag\":\"2222\",\"category\":\"Headsets\",\"condition\":\"\"}]}', 'Replacement', 'pending', NULL, NULL, NULL, '2026-06-23 11:32:10', '2026-06-23 11:32:10'),
(46, 'Gadwhen Dollente', 25, 'create', 'asset_request', NULL, 'Gadwhen Dollente', '{\"assignee\":\"Gadwhen Dollente\",\"department\":\"Leader\",\"purpose\":\"Replacement\",\"date_deployed\":\"June 23, 2026\",\"expected_return\":\"June 23, 2026\",\"remarks\":\"yes\",\"assets\":[{\"name\":\"Inplay Headset\",\"tag\":\"2222\",\"category\":\"Headsets\",\"condition\":\"\"}]}', 'Replacement', 'pending', NULL, NULL, NULL, '2026-06-23 11:32:13', '2026-06-23 11:32:13'),
(47, 'Gadwhen Dollente', 25, 'create', 'asset_request', NULL, 'Gadwhen Dollente', '{\"assignee\":\"Gadwhen Dollente\",\"department\":\"Leader\",\"purpose\":\"Replacement\",\"date_deployed\":\"June 23, 2026\",\"expected_return\":\"June 23, 2026\",\"remarks\":\"yes\",\"assets\":[{\"name\":\"Inplay Headset\",\"tag\":\"2222\",\"category\":\"Headsets\",\"condition\":\"\"}]}', 'Replacement', 'pending', NULL, NULL, NULL, '2026-06-23 11:32:14', '2026-06-23 11:32:14'),
(48, 'Gadwhen Dollente', 25, 'create', 'asset_request', NULL, 'Gadwhen Dollente', '{\"assignee\":\"Gadwhen Dollente\",\"department\":\"Leader\",\"purpose\":\"Replacement\",\"date_deployed\":\"June 23, 2026\",\"expected_return\":\"June 23, 2026\",\"remarks\":\"yes\",\"assets\":[{\"name\":\"Inplay Headset\",\"tag\":\"2222\",\"category\":\"Headsets\",\"condition\":\"\"}]}', 'Replacement', 'pending', NULL, NULL, NULL, '2026-06-23 11:32:14', '2026-06-23 11:32:14'),
(49, 'Gadwhen Dollente', 25, 'create', 'asset_request', NULL, 'Gadwhen Dollente', '{\"assignee\":\"Gadwhen Dollente\",\"department\":\"Leader\",\"purpose\":\"Replacement\",\"date_deployed\":\"June 23, 2026\",\"expected_return\":\"June 23, 2026\",\"remarks\":\"yes\",\"assets\":[{\"name\":\"Inplay Headset\",\"tag\":\"2222\",\"category\":\"Headsets\",\"condition\":\"\"}]}', 'Replacement', 'pending', NULL, NULL, NULL, '2026-06-23 11:32:14', '2026-06-23 11:32:14'),
(50, 'Gadwhen Dollente', 25, 'create', 'asset_request', NULL, 'Gadwhen Dollente', '{\"assignee\":\"Gadwhen Dollente\",\"department\":\"Leader\",\"purpose\":\"Replacement\",\"date_deployed\":\"June 23, 2026\",\"expected_return\":\"June 23, 2026\",\"remarks\":\"yes\",\"assets\":[{\"name\":\"Inplay Headset\",\"tag\":\"2222\",\"category\":\"Headsets\",\"condition\":\"\"}]}', 'Replacement', 'pending', NULL, NULL, NULL, '2026-06-23 11:32:14', '2026-06-23 11:32:14'),
(51, 'Gadwhen Dollente', 25, 'create', 'asset_request', NULL, 'Gadwhen Dollente', '{\"assignee\":\"Gadwhen Dollente\",\"department\":\"Leader\",\"purpose\":\"Replacement\",\"date_deployed\":\"June 23, 2026\",\"expected_return\":\"June 23, 2026\",\"remarks\":\"yes\",\"assets\":[{\"name\":\"Inplay Headset\",\"tag\":\"2222\",\"category\":\"Headsets\",\"condition\":\"\"}]}', 'Replacement', 'approved', 'Administrator', '', '2026-06-23 11:50:54', '2026-06-23 11:32:15', '2026-06-23 11:50:54'),
(52, 'Gadwhen Dollente', 25, 'create', 'asset_request', NULL, 'Gadwhen Dollente', '{\"assignee\":\"Gadwhen Dollente\",\"department\":\"Leader\",\"purpose\":\"Replacement\",\"date_deployed\":\"June 23, 2026\",\"expected_return\":\"June 23, 2026\",\"remarks\":\"yes\",\"assets\":[{\"name\":\"Inplay Headset\",\"tag\":\"2222\",\"category\":\"Headsets\",\"condition\":\"\"}]}', 'Replacement', 'approved', 'Administrator', '', '2026-06-23 11:51:05', '2026-06-23 11:32:15', '2026-06-23 11:51:05'),
(53, 'Gadwhen Dollente', 25, 'create', 'asset_request', NULL, 'Gadwhen Dollente', '{\"assignee\":\"Gadwhen Dollente\",\"department\":\"Leader\",\"purpose\":\"Replacement\",\"date_deployed\":\"June 23, 2026\",\"expected_return\":\"June 23, 2026\",\"remarks\":\"yes\",\"assets\":[{\"name\":\"Inplay Headset\",\"tag\":\"2222\",\"category\":\"Headsets\",\"condition\":\"\"}]}', 'Replacement', 'approved', 'Administrator', '', '2026-06-23 11:56:03', '2026-06-23 11:32:15', '2026-06-23 11:56:03'),
(54, 'Gadwhen Dollente', 25, 'create', 'asset_request', NULL, 'Gadwhen Dollente', '{\"assignee\":\"Gadwhen Dollente\",\"department\":\"Leader\",\"purpose\":\"Replacement\",\"date_deployed\":\"June 23, 2026\",\"expected_return\":\"June 23, 2026\",\"remarks\":\"yes\",\"assets\":[{\"name\":\"Inplay Headset\",\"tag\":\"2222\",\"category\":\"Headsets\",\"condition\":\"\"}]}', 'Replacement', 'pending', NULL, NULL, NULL, '2026-06-23 11:32:15', '2026-06-23 11:32:15'),
(55, 'Gadwhen Dollente', 25, 'create', 'asset_request', NULL, 'Gadwhen Dollente', '{\"assignee\":\"Gadwhen Dollente\",\"department\":\"Leader\",\"purpose\":\"Replacement\",\"date_deployed\":\"June 23, 2026\",\"expected_return\":\"June 23, 2026\",\"remarks\":\"yes\",\"assets\":[{\"name\":\"Inplay Headset\",\"tag\":\"2222\",\"category\":\"Headsets\",\"condition\":\"\"}]}', 'Replacement', 'pending', NULL, NULL, NULL, '2026-06-23 11:32:15', '2026-06-23 11:32:15'),
(56, 'Gadwhen Dollente', 25, 'create', 'asset_request', NULL, 'Gadwhen Dollente', '{\"assignee\":\"Gadwhen Dollente\",\"department\":\"Leader\",\"purpose\":\"Replacement\",\"date_deployed\":\"June 23, 2026\",\"expected_return\":\"June 23, 2026\",\"remarks\":\"yes\",\"assets\":[{\"name\":\"Inplay Headset\",\"tag\":\"2222\",\"category\":\"Headsets\",\"condition\":\"\"}]}', 'Replacement', 'pending', NULL, NULL, NULL, '2026-06-23 11:32:15', '2026-06-23 11:32:15'),
(57, 'Gadwhen Dollente', 25, 'create', 'asset_request', NULL, 'Gadwhen Dollente', '{\"assignee\":\"Gadwhen Dollente\",\"department\":\"Dungganon SIte 3\",\"purpose\":\"project.\",\"date_deployed\":\"06 \\/ 23 \\/ 2026\",\"expected_return\":\"07\\/23\\/2026\",\"remarks\":\"\",\"assets\":[{\"name\":\"Inplay Headset\",\"tag\":\"2222\",\"category\":\"Headsets\",\"condition\":\"\"},{\"name\":\"Inplay Keyboard\",\"tag\":\"SF2\",\"category\":\"Keyboards\",\"condition\":\"\"}]}', 'project.', 'approved', 'Administrator', '', '2026-06-23 13:05:16', '2026-06-23 13:04:38', '2026-06-23 13:05:16');

-- --------------------------------------------------------

--
-- Table structure for table `assignments`
--

CREATE TABLE `assignments` (
  `id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `assignee_name` varchar(150) NOT NULL,
  `assigned_by` varchar(150) NOT NULL,
  `assigned_at` datetime NOT NULL DEFAULT current_timestamp(),
  `due_back` date DEFAULT NULL,
  `returned_at` datetime DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `location_id` int(11) DEFAULT NULL,
  `status` enum('active','returned') NOT NULL DEFAULT 'active',
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `assignments`
--

INSERT INTO `assignments` (`id`, `product_id`, `assignee_name`, `assigned_by`, `assigned_at`, `due_back`, `returned_at`, `notes`, `location_id`, `status`, `created_at`, `updated_at`) VALUES
(29, 79, 'Raven O.', 'Administrator', '2026-06-04 10:45:16', NULL, '2026-06-05 13:48:02', 'Station: JTV', 1, 'returned', '2026-06-04 16:45:16', '2026-06-05 13:48:02'),
(31, 80, 'Dasilay', 'Administrator', '2026-06-05 02:35:02', NULL, '2026-06-22 14:15:14', 'Station: JTV', 1, 'returned', '2026-06-05 08:35:02', '2026-06-22 14:15:14'),
(32, 78, 'Zen P.', 'Administrator', '2026-06-05 02:48:30', '2027-06-12', '2026-06-22 14:15:06', 'Station: WEBY', 1, 'returned', '2026-06-05 08:48:30', '2026-06-22 14:15:06'),
(33, 81, 'Charles', 'Chowking', '2026-06-05 05:56:49', NULL, '2026-06-22 14:15:00', 'Station: WEBY', 2, 'returned', '2026-06-05 11:56:49', '2026-06-22 14:15:00'),
(34, 79, 'Saratos', 'Zen Angelo Palay', '2026-06-05 07:49:15', '2027-06-05', '2026-06-22 14:15:04', 'Station: WEBY', 2, 'returned', '2026-06-05 13:49:15', '2026-06-22 14:15:04'),
(35, 86, 'Carl P.', 'Chowking', '2026-06-05 08:46:17', NULL, '2026-06-22 14:15:11', 'Station: JTV', 1, 'returned', '2026-06-05 14:46:17', '2026-06-22 14:15:11'),
(36, 83, 'Carl P.', 'Chowking', '2026-06-05 08:46:19', NULL, '2026-06-22 14:15:11', 'Station: JTV', 1, 'returned', '2026-06-05 14:46:19', '2026-06-22 14:15:11'),
(37, 82, 'Bembang', 'Chowking', '2026-06-05 09:00:22', '2026-06-05', '2026-06-22 14:23:07', 'Station: WEBY', 2, 'returned', '2026-06-05 15:00:22', '2026-06-22 14:23:07'),
(38, 84, 'Dasilay', 'Chowking', '2026-06-08 10:00:07', NULL, '2026-06-22 14:15:14', 'Station: JTV', 1, 'returned', '2026-06-08 16:00:07', '2026-06-22 14:15:14'),
(39, 85, 'Carl P.', 'Raven Ompar', '2026-06-10 10:11:33', NULL, '2026-06-22 14:15:12', 'Station: JTV', 1, 'returned', '2026-06-10 16:11:33', '2026-06-22 14:15:12'),
(40, 91, 'Saratos', 'GayaxPalabs', '2026-06-11 03:17:56', '2026-06-11', '2026-06-22 14:15:03', 'Station: WEBY | Station: WEBY', 2, 'returned', '2026-06-11 09:17:56', '2026-06-22 14:15:03'),
(41, 94, 'Raven O.', 'Juan Dela Cruz', '2026-06-11 08:53:24', '2026-07-18', '2026-06-22 14:15:18', 'Station: JTV | Station: JTV', 1, 'returned', '2026-06-11 14:53:24', '2026-06-22 14:15:18'),
(42, 92, 'Raven O.', 'Zeno Sang', '2026-06-17 04:13:09', '2026-06-17', '2026-06-22 14:15:18', 'Station: JTV | Station: JTV', 1, 'returned', '2026-06-17 10:13:09', '2026-06-22 14:15:18'),
(44, 97, 'Raven O.', 'Admin', '2026-06-18 05:57:41', NULL, '2026-06-22 14:15:17', 'Station: JTV', 1, 'returned', '2026-06-18 11:57:41', '2026-06-22 14:15:17'),
(45, 101, 'Zen P.', 'Zeno Sang', '2026-06-19 02:24:29', '2026-06-19', '2026-06-22 14:15:06', 'Station: WEBY | Station: WEBY', 1, 'returned', '2026-06-19 08:24:29', '2026-06-22 14:15:06'),
(47, 100, 'Raven O.', 'Zeno Sang', '2026-06-20 05:40:45', '2026-07-11', '2026-06-22 14:15:17', 'yes', NULL, 'returned', '2026-06-20 11:40:45', '2026-06-22 14:15:17'),
(51, 99, 'Zeno Sang', 'Zeno Sang', '2026-06-20 10:21:18', '2026-06-20', '2026-06-22 14:23:11', 'dd', NULL, 'returned', '2026-06-20 16:21:18', '2026-06-22 14:23:11'),
(52, 93, 'Seat #2', 'Administrator', '2026-06-22 07:37:03', NULL, '2026-06-22 14:23:10', 'Deployed to cubicle Seat #2', NULL, 'returned', '2026-06-22 13:37:03', '2026-06-22 14:23:10'),
(53, 78, 'Gadwhen Dollente', 'Admin', '2026-06-23 05:56:03', '2026-06-23', NULL, 'Replacement', 1, 'active', '2026-06-23 11:56:03', '2026-06-23 11:56:03'),
(54, 93, 'Gadwhen Dollente', 'Admin', '2026-06-23 07:05:16', '2026-07-23', NULL, 'project.', 1, 'active', '2026-06-23 13:05:16', '2026-06-23 13:05:16');

-- --------------------------------------------------------

--
-- Table structure for table `audit_logs`
--

CREATE TABLE `audit_logs` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `user_name` varchar(150) NOT NULL DEFAULT 'System',
  `action` enum('created','updated','deleted','assigned','returned','imported','received','disposed','reported','approved','rejected','pending') NOT NULL,
  `entity_type` varchar(50) NOT NULL,
  `entity_id` int(11) DEFAULT NULL,
  `entity_name` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `meta` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`meta`)),
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `audit_logs`
--

INSERT INTO `audit_logs` (`id`, `user_id`, `user_name`, `action`, `entity_type`, `entity_id`, `entity_name`, `description`, `meta`, `created_at`) VALUES
(1, 1, 'Administrator', 'disposed', 'Asset', 7, 'Asus Monitor', 'Asset disposed: ', NULL, '2026-05-20 17:17:20'),
(2, 1, 'Administrator', 'updated', 'Asset', 2, 'HP Monitor', 'Asset donated to: ssss', NULL, '2026-05-22 10:17:11'),
(3, 1, 'Administrator', 'updated', 'Category', 14, 'Networking', 'Category updated: Networking', NULL, '2026-05-22 13:16:17'),
(4, 1, 'Administrator', 'updated', 'Category', 15, 'Power Equipment', 'Category updated: Power Equipment', NULL, '2026-05-22 13:20:23'),
(5, 1, 'Administrator', 'updated', 'Category', 13, 'Computers', 'Category updated: Computers', NULL, '2026-05-22 13:21:12'),
(6, 1, 'Administrator', 'updated', 'Category', 16, 'Cabling and Accessories', 'Category updated: Cabling and Accessories', NULL, '2026-05-22 13:21:34'),
(7, 1, 'Administrator', 'created', 'Category', 20, 'Other Assets', 'Category created: Other Assets', NULL, '2026-05-22 13:22:21'),
(8, 1, 'Administrator', 'reported', 'Asset', 27, 'RJ45', 'Damage reported: yes', NULL, '2026-05-22 13:23:10'),
(9, 1, 'Administrator', 'updated', 'Asset', 18, 'The Best Headset', 'Asset updated: The Best Headset', NULL, '2026-05-22 14:33:25'),
(10, 1, 'Administrator', 'updated', 'Asset', 18, 'The Best Headset', 'Asset updated: The Best Headset', NULL, '2026-05-22 14:33:44'),
(11, 1, 'Administrator', 'reported', 'Asset', 17, 'The Best Headset', 'Damage reported: sfad', NULL, '2026-05-22 14:34:48'),
(12, 1, 'Administrator', 'disposed', 'Asset', 17, 'The Best Headset', 'Asset disposed: ', NULL, '2026-05-22 16:20:45'),
(13, 1, 'Administrator', 'reported', 'Asset', 16, 'The Best Headset', 'Damage reported: not working', NULL, '2026-05-22 16:40:15'),
(14, 1, 'Administrator', 'disposed', 'Asset', 16, 'The Best Headset', 'Asset disposed: ', NULL, '2026-05-22 16:40:35'),
(15, 1, 'Administrator', 'reported', 'Asset', 18, 'The Best Headset', 'Damage reported: sxqsx', NULL, '2026-05-22 16:50:04'),
(16, 1, 'Administrator', 'assigned', 'Asset', 3, 'Logitech M100R', 'Assigned to Zen Kyuti by Administrator', NULL, '2026-05-25 09:12:45'),
(17, 1, 'Administrator', 'reported', 'Asset', 9, 'Asus Monitor', 'Damage reported: [Disposed] oo', NULL, '2026-05-26 09:44:52'),
(18, 1, 'Administrator', 'disposed', 'Asset', 9, 'Asus Monitor', 'Asset disposed: ', NULL, '2026-05-26 09:44:52'),
(19, 1, 'Administrator', 'reported', 'Asset', 5, 'Laptop', 'Damage reported: [Damaged] oo', NULL, '2026-05-26 09:47:47'),
(20, 1, 'Administrator', 'reported', 'Asset', 3, 'Logitech M100R', 'Damage reported: [Disposed] oko', NULL, '2026-05-26 09:49:39'),
(21, 1, 'Administrator', 'returned', 'Asset', 3, 'Logitech M100R', 'Returned by Zen Kyuti', NULL, '2026-05-26 09:49:39'),
(22, 1, 'Administrator', 'deleted', 'Asset', 3, 'Logitech M100R', 'Asset deleted: Logitech M100R', NULL, '2026-05-26 09:49:40'),
(23, 1, 'Administrator', 'reported', 'Asset', 4, 'Logitech M100R', 'Damage reported: [For Donation] ok', NULL, '2026-05-26 09:49:59'),
(24, 1, 'Administrator', 'returned', 'Asset', 4, 'Logitech M100R', 'Returned by Zen Kyuti', NULL, '2026-05-26 09:49:59'),
(25, 1, 'Administrator', 'deleted', 'Asset', 4, 'Logitech M100R', 'Asset deleted: Logitech M100R', NULL, '2026-05-26 09:49:59'),
(26, 1, 'Administrator', 'assigned', 'Asset', 14, 'HP Monitor', 'Assigned to Craig Dylan by Administrator', NULL, '2026-05-26 09:56:41'),
(27, 1, 'Administrator', 'assigned', 'Asset', 19, 'The Best Headset', 'Assigned to Craig Dylan by Administrator', NULL, '2026-05-26 09:57:00'),
(28, 1, 'Administrator', 'reported', 'Asset', 19, 'The Best Headset', 'Damage reported: [Disposed] koko', NULL, '2026-05-26 09:57:23'),
(29, 1, 'Administrator', 'disposed', 'Asset', 19, 'The Best Headset', 'Asset disposed: koko', NULL, '2026-05-26 09:57:24'),
(30, 1, 'Administrator', 'assigned', 'Asset', 26, 'LAN Cable', 'Assigned to Craig Dylan by Administrator', NULL, '2026-05-26 10:12:30'),
(31, 1, 'Administrator', 'reported', 'Asset', 26, 'LAN Cable', 'Damage reported: [Disposed] plopop', NULL, '2026-05-26 10:12:48'),
(32, 1, 'Administrator', 'disposed', 'Asset', 26, 'LAN Cable', 'Asset disposed: plopop', NULL, '2026-05-26 10:12:48'),
(33, 1, 'Administrator', 'reported', 'Asset', 14, 'HP Monitor', 'Damage reported: [Disposed] asdasd', NULL, '2026-05-26 10:19:11'),
(34, 1, 'Administrator', 'disposed', 'Asset', 14, 'HP Monitor', 'Asset disposed: asdasd', NULL, '2026-05-26 10:19:12'),
(35, 1, 'Administrator', 'returned', 'Asset', 5, 'Laptop', 'Returned by Craig Dylan', NULL, '2026-05-26 10:29:13'),
(36, 1, 'Administrator', 'assigned', 'Asset', 20, 'The Best Headset', 'Assigned to Maria Clara by Administrator', NULL, '2026-05-26 10:29:55'),
(37, 1, 'Administrator', 'assigned', 'Asset', 8, 'Monitor', 'Assigned to Maria Clara by Administrator', NULL, '2026-05-26 10:30:22'),
(38, 1, 'Administrator', 'assigned', 'Asset', 27, 'RJ45', 'Assigned to Maria Clara by Administrator', NULL, '2026-05-26 10:30:31'),
(39, 1, 'Administrator', 'reported', 'Asset', 27, 'RJ45', 'Damage reported: [Damaged] asd', NULL, '2026-05-26 10:30:42'),
(40, 1, 'Administrator', 'reported', 'Asset', 8, 'Monitor', 'Damage reported: [Disposed] asdasd', NULL, '2026-05-26 10:30:57'),
(41, 1, 'Administrator', 'disposed', 'Asset', 8, 'Monitor', 'Asset disposed: asdasd', NULL, '2026-05-26 10:30:57'),
(42, 1, 'Administrator', 'reported', 'Asset', 20, 'The Best Headset', 'Damage reported: [Disposed] asdasd', NULL, '2026-05-26 10:31:30'),
(43, 1, 'Administrator', 'disposed', 'Asset', 20, 'The Best Headset', 'Asset disposed: asdasd', NULL, '2026-05-26 10:31:30'),
(44, 1, 'Administrator', 'assigned', 'Asset', 21, 'The Best Headset', 'Assigned to Maria Clara by Administrator', NULL, '2026-05-26 10:32:04'),
(45, 1, 'Administrator', 'reported', 'Asset', 21, 'The Best Headset', 'Damage reported: [For Donation] asdasd', NULL, '2026-05-26 10:32:11'),
(46, 1, 'Administrator', 'updated', 'Asset', 21, 'The Best Headset', 'Asset donated to: Reported via Assignees', NULL, '2026-05-26 10:32:11'),
(47, 1, 'Administrator', 'updated', 'Asset', 27, 'RJ45', 'Damage resolved', NULL, '2026-05-26 12:22:47'),
(48, 1, 'Administrator', 'updated', 'Asset', 27, 'RJ45', 'Damage resolved', NULL, '2026-05-26 12:23:52'),
(49, 1, 'Administrator', 'returned', 'Asset', 27, 'RJ45', 'Returned by Maria Clara', NULL, '2026-05-29 10:15:50'),
(50, 1, 'Administrator', 'assigned', 'Asset', 27, 'RJ45', 'Assigned to Rven by Administrator', NULL, '2026-05-29 10:18:40'),
(51, 1, 'Administrator', 'updated', 'Asset', 22, 'The Best Headset', 'Asset updated: The Best Headset', NULL, '2026-05-29 10:22:23'),
(52, 1, 'Administrator', 'updated', 'Category', 14, 'Devices', 'Category updated: Devices', NULL, '2026-06-01 08:29:46'),
(53, 1, 'Administrator', 'updated', 'Category', 10, 'Peripherals', 'Category updated: Peripherals', NULL, '2026-06-01 08:32:10'),
(54, 1, 'Administrator', 'created', 'Category', 21, 'Headsets', 'Category created: Headsets', NULL, '2026-06-01 08:32:59'),
(55, 1, 'Administrator', 'created', 'Category', 22, 'UPS', 'Category created: UPS', NULL, '2026-06-01 08:34:06'),
(56, 1, 'Administrator', 'assigned', 'Asset', 44, 'Inplay Mouse', 'Assigned to Raven O. by Administrator', NULL, '2026-06-01 15:16:10'),
(57, 1, 'Administrator', 'created', 'Asset', 49, 'HP Monitor', 'Asset created: HP Monitor', NULL, '2026-06-02 09:10:00'),
(58, 1, 'Administrator', 'created', 'Asset', 50, 'HP Monitor', 'Asset created: HP Monitor', NULL, '2026-06-02 09:13:00'),
(59, 1, 'Administrator', 'created', 'Asset', 51, 'HP Monitor', 'Asset created: HP Monitor', NULL, '2026-06-02 09:37:03'),
(60, 1, 'Administrator', 'updated', 'Asset', 51, 'HP Monitor', 'Asset updated: HP Monitor', NULL, '2026-06-02 09:37:32'),
(61, 1, 'Administrator', 'received', 'PurchaseOrder', 8, 'PO-20260602-0001', 'Partial receive: 10 asset(s) added by Administrator', NULL, '2026-06-02 12:31:48'),
(62, 1, 'Administrator', 'received', 'PurchaseOrder', 8, 'PO-20260602-0001', 'Partial receive: 5 asset(s) added by Administrator', NULL, '2026-06-02 12:33:53'),
(63, 1, 'Administrator', 'assigned', 'Asset', 63, 'YES HEAD', 'Assigned to Raven Ompar by Administrator', NULL, '2026-06-04 09:06:18'),
(64, 1, 'Administrator', 'assigned', 'Asset', 52, 'dede', 'Assigned to Raven by Administrator', NULL, '2026-06-04 09:25:51'),
(65, 1, 'Administrator', 'assigned', 'Asset', 62, 'YES HEAD', 'Assigned to Raven by Administrator', NULL, '2026-06-04 12:46:11'),
(66, 1, 'Administrator', 'assigned', 'Asset', 39, 'Havit Keyboard', 'Assigned to Raven by Administrator', NULL, '2026-06-04 13:44:29'),
(67, 1, 'Administrator', 'reported', 'Asset', 45, 'Inplay Mouse', 'Damage reported: asfsdf', NULL, '2026-06-04 13:45:07'),
(68, 1, 'Administrator', 'disposed', 'Asset', 45, 'Inplay Mouse', 'Asset disposed: ', NULL, '2026-06-04 13:50:40'),
(69, 1, 'Administrator', 'reported', 'Asset', 49, 'HP Monitor', 'Damage reported: sdgsdg', NULL, '2026-06-04 14:00:32'),
(70, 1, 'Administrator', 'reported', 'Asset', 52, 'dede', 'Damage reported: oki', NULL, '2026-06-04 14:18:44'),
(71, 1, 'Administrator', 'assigned', 'Asset', 53, 'dede', 'Assigned to Raven by Administrator', NULL, '2026-06-04 16:16:22'),
(72, 1, 'Administrator', 'assigned', 'Asset', 55, 'dede', 'Assigned to Raven by Administrator', NULL, '2026-06-04 16:37:48'),
(73, 1, 'Administrator', 'assigned', 'Asset', 79, 'Inplay Headset', 'Assigned to Raven O. by Administrator', NULL, '2026-06-04 16:45:16'),
(74, 1, 'Administrator', 'assigned', 'Asset', 77, 'Inplay Headset', 'Assigned to Raven O. by Administrator', NULL, '2026-06-04 16:45:57'),
(75, 1, 'Administrator', 'reported', 'Asset', 77, 'Inplay Headset', 'Damage reported: [Damaged] not working', NULL, '2026-06-04 16:46:22'),
(76, 1, 'Administrator', 'updated', 'Asset', 77, 'Inplay Headset', 'Asset updated: Inplay Headset', NULL, '2026-06-04 16:47:29'),
(77, 1, 'Administrator', 'updated', 'Asset', 79, 'Inplay Headset', 'Asset updated: Inplay Headset', NULL, '2026-06-04 16:47:29'),
(78, 1, 'Administrator', 'updated', 'Asset', 78, 'Inplay Headset', 'Asset updated: Inplay Headset', NULL, '2026-06-04 16:47:29'),
(79, 1, 'Administrator', 'updated', 'Asset', 80, 'Inplay Headset', 'Asset updated: Inplay Headset', NULL, '2026-06-04 16:47:30'),
(80, 1, 'Administrator', 'updated', 'Asset', 81, 'Inplay Headset', 'Asset updated: Inplay Headset', NULL, '2026-06-04 16:47:30'),
(81, 1, 'Administrator', 'assigned', 'Asset', 80, 'Inplay Headset', 'Assigned to Dasilay by Administrator', NULL, '2026-06-05 08:35:02'),
(82, 1, 'Administrator', 'assigned', 'Asset', 78, 'Inplay Headset', 'Assigned to Zen P. by Administrator', NULL, '2026-06-05 08:48:30'),
(83, 8, 'Chowking', 'assigned', 'Asset', 81, 'Inplay Headset', 'Assigned to Charles by Chowking', NULL, '2026-06-05 11:56:49'),
(84, 8, 'Chowking', 'updated', 'Asset', 77, 'Inplay Headset', 'Asset updated: Inplay Headset', NULL, '2026-06-05 11:57:32'),
(85, 8, 'Chowking', 'updated', 'Asset', 78, 'Inplay Headset', 'Asset updated: Inplay Headset', NULL, '2026-06-05 11:57:32'),
(86, 8, 'Chowking', 'updated', 'Asset', 80, 'Inplay Headset', 'Asset updated: Inplay Headset', NULL, '2026-06-05 11:57:32'),
(87, 8, 'Chowking', 'updated', 'Asset', 79, 'Inplay Headset', 'Asset updated: Inplay Headset', NULL, '2026-06-05 11:57:33'),
(88, 8, 'Chowking', 'updated', 'Asset', 81, 'Inplay Headset', 'Asset updated: Inplay Headset', NULL, '2026-06-05 11:57:33'),
(89, 10, 'Zen Angelo Palay', 'returned', 'Asset', 79, 'Inplay Headset', 'Returned by Raven O.', NULL, '2026-06-05 13:48:02'),
(90, 10, 'Zen Angelo Palay', 'pending', 'Assignment', NULL, 'Inplay Headset → Saratos', 'Create request submitted by Zen Angelo Palay — awaiting approval', NULL, '2026-06-05 13:48:24'),
(91, 1, 'Administrator', 'assigned', 'Asset', 79, 'Inplay Headset', 'Assigned to Saratos by Zen Angelo Palay', NULL, '2026-06-05 13:49:15'),
(92, 1, 'Administrator', 'approved', 'Assignment', NULL, 'Inplay Headset → Saratos', 'Approved by Administrator: create on Assignment', NULL, '2026-06-05 13:49:15'),
(93, 8, 'Chowking', 'pending', 'Assignment', NULL, 'A4Tech → Carl P.', 'Create request submitted by Chowking — awaiting approval', NULL, '2026-06-05 14:45:10'),
(94, 8, 'Chowking', 'pending', 'Assignment', NULL, 'A4Tech → Carl P.', 'Create request submitted by Chowking — awaiting approval', NULL, '2026-06-05 14:45:24'),
(95, 1, 'Administrator', 'assigned', 'Asset', 86, 'A4Tech', 'Assigned to Carl P. by Chowking', NULL, '2026-06-05 14:46:17'),
(96, 1, 'Administrator', 'approved', 'Assignment', NULL, 'A4Tech → Carl P.', 'Approved by Administrator: create on Assignment', NULL, '2026-06-05 14:46:17'),
(97, 1, 'Administrator', 'assigned', 'Asset', 83, 'A4Tech', 'Assigned to Carl P. by Chowking', NULL, '2026-06-05 14:46:19'),
(98, 1, 'Administrator', 'approved', 'Assignment', NULL, 'A4Tech → Carl P.', 'Approved by Administrator: create on Assignment', NULL, '2026-06-05 14:46:19'),
(99, 8, 'Chowking', 'pending', 'Assignment', NULL, 'A4Tech → Bembang', 'Create request submitted by Chowking — awaiting approval', NULL, '2026-06-05 14:54:18'),
(100, 1, 'Administrator', 'rejected', 'Assignment', NULL, 'A4Tech → Bembang', 'Rejected by Administrator: No reason given', NULL, '2026-06-05 14:59:01'),
(101, 8, 'Chowking', 'pending', 'Assignment', NULL, 'A4Tech → Bembang', 'Create request submitted by Chowking — awaiting approval', NULL, '2026-06-05 15:00:02'),
(102, 1, 'Administrator', 'assigned', 'Asset', 82, 'A4Tech', 'Assigned to Bembang by Chowking', NULL, '2026-06-05 15:00:22'),
(103, 1, 'Administrator', 'approved', 'Assignment', NULL, 'A4Tech → Bembang', 'Approved by Administrator: create on Assignment', NULL, '2026-06-05 15:00:22'),
(104, 1, 'Administrator', 'updated', 'Asset', 82, 'A4Tech', 'Asset updated: A4Tech', NULL, '2026-06-08 12:01:52'),
(105, 8, 'Chowking', 'pending', 'Assignment', NULL, 'A4Tech → Dasilay', 'Create request submitted by Chowking — awaiting approval', NULL, '2026-06-08 15:59:27'),
(106, 1, 'Administrator', 'assigned', 'Asset', 84, 'A4Tech', 'Assigned to Dasilay by Chowking', NULL, '2026-06-08 16:00:07'),
(107, 1, 'Administrator', 'approved', 'Assignment', NULL, 'A4Tech → Dasilay', 'Approved by Administrator: create on Assignment', NULL, '2026-06-08 16:00:07'),
(108, 8, 'Chowking', 'pending', 'Assignment', NULL, 'A4Tech → Raven O.', 'Create request submitted by Chowking — awaiting approval', NULL, '2026-06-08 16:06:40'),
(109, 8, 'Chowking', 'pending', 'Assignment', NULL, 'A4Tech → Raven O.', 'Create request submitted by Chowking — awaiting approval', NULL, '2026-06-08 16:10:33'),
(110, 8, 'Chowking', 'pending', 'Assignment', NULL, 'A4Tech → Bembang', 'Create request submitted by Chowking — awaiting approval', NULL, '2026-06-09 08:32:14'),
(111, 8, 'Chowking', 'pending', 'Assignment', NULL, 'A4Tech → Raven O.', 'Create request submitted by Chowking — awaiting approval', NULL, '2026-06-09 08:49:54'),
(112, 8, 'Chowking', 'pending', 'Assignment', NULL, 'A4Tech → Charles', 'Create request submitted by Chowking — awaiting approval', NULL, '2026-06-09 08:53:39'),
(113, 8, 'Chowking', 'pending', 'Assignment', NULL, 'A4Tech → Raven O.', 'Create request submitted by Chowking — awaiting approval', NULL, '2026-06-09 08:59:00'),
(114, 8, 'Chowking', 'pending', 'Assignment', NULL, 'A4Tech → Dasilay', 'Create request submitted by Chowking — awaiting approval', NULL, '2026-06-09 09:32:24'),
(115, 10, 'Zen Angelo Palay', 'pending', 'Assignment', NULL, 'A4Tech → Zen P.', 'Create request submitted by Zen Angelo Palay — awaiting approval', NULL, '2026-06-09 09:45:47'),
(116, 10, 'Zen Angelo Palay', 'pending', 'Assignment', NULL, 'A4Tech → Zen P.', 'Create request submitted by Zen Angelo Palay — awaiting approval', NULL, '2026-06-09 09:49:25'),
(117, 10, 'Zen Angelo Palay', 'pending', 'Assignment', NULL, 'A4Tech → Zen P.', 'Create request submitted by Zen Angelo Palay — awaiting approval', NULL, '2026-06-09 09:53:21'),
(118, 10, 'Zen Angelo Palay', 'pending', 'Assignment', NULL, 'A4Tech → Zen P.', 'Create request submitted by Zen Angelo Palay — awaiting approval', NULL, '2026-06-10 09:51:24'),
(119, 10, 'Zen Angelo Palay', 'pending', 'Assignment', NULL, 'A4Tech → Zen P.', 'Create request submitted by Zen Angelo Palay — awaiting approval', NULL, '2026-06-10 10:02:35'),
(120, 10, 'Zen Angelo Palay', 'pending', 'Assignment', NULL, 'A4Tech → Zen P.', 'Create request submitted by Zen Angelo Palay — awaiting approval', NULL, '2026-06-10 12:00:31'),
(121, 10, 'Zen Angelo Palay', 'pending', 'Assignment', NULL, 'A4Tech → Zen P.', 'Create request submitted by Zen Angelo Palay — awaiting approval', NULL, '2026-06-10 12:04:37'),
(122, 1, 'Administrator', 'disposed', 'Asset', 77, 'Inplay Headset', 'Asset disposed: ', NULL, '2026-06-10 12:10:28'),
(123, 11, 'Raven Ompar', 'pending', 'Assignment', NULL, 'A4Tech → Raven O.', 'Create request submitted by Raven Ompar — awaiting approval', NULL, '2026-06-10 12:32:40'),
(124, 11, 'Raven Ompar', 'pending', 'Assignment', NULL, 'A4Tech → Raven O.', 'Create request submitted by Raven Ompar — awaiting approval', NULL, '2026-06-10 12:32:58'),
(125, 11, 'Raven Ompar', 'pending', 'Assignment', NULL, 'A4Tech → Carl P.', 'Create request submitted by Raven Ompar — awaiting approval', NULL, '2026-06-10 12:38:40'),
(126, 11, 'Raven Ompar', 'pending', 'Assignment', NULL, 'A4Tech → Raven O.', 'Create request submitted by Raven Ompar — awaiting approval', NULL, '2026-06-10 12:49:41'),
(127, 11, 'Raven Ompar', 'pending', 'Assignment', NULL, 'A4Tech → Carl P.', 'Create request submitted by Raven Ompar — awaiting approval', NULL, '2026-06-10 13:04:48'),
(128, 11, 'Raven Ompar', 'pending', 'Assignment', NULL, 'A4Tech ? Raven O.', 'Create request submitted by Raven Ompar — awaiting approval', NULL, '2026-06-10 13:24:15'),
(129, 10, 'Zen Angelo Palay', 'pending', 'Assignment', NULL, 'A4Tech ? Zen P.', 'Create request submitted by Zen Angelo Palay — awaiting approval', NULL, '2026-06-10 13:48:13'),
(130, 10, 'Zen Angelo Palay', 'pending', 'Assignment', NULL, 'A4Tech ? Zen P.', 'Create request submitted by Zen Angelo Palay — awaiting approval', NULL, '2026-06-10 13:50:37'),
(131, 1, 'Administrator', 'rejected', 'Assignment', NULL, 'A4Tech ? Zen P.', 'Rejected by Administrator: No reason given', NULL, '2026-06-10 15:50:10'),
(132, 1, 'Administrator', 'rejected', 'Assignment', NULL, 'A4Tech ? Zen P.', 'Rejected by Administrator: No reason given', NULL, '2026-06-10 15:50:13'),
(133, 1, 'Administrator', 'rejected', 'Assignment', NULL, 'A4Tech ? Raven O.', 'Rejected by Administrator: No reason given', NULL, '2026-06-10 16:11:20'),
(134, 1, 'Administrator', 'assigned', 'Asset', 85, 'A4Tech', 'Assigned to Carl P. by Raven Ompar', NULL, '2026-06-10 16:11:33'),
(135, 1, 'Administrator', 'approved', 'Assignment', NULL, 'A4Tech → Carl P.', 'Approved by Administrator: create on Assignment', NULL, '2026-06-10 16:11:33'),
(136, 12, 'GayaxPalabs', 'pending', 'Assignment', NULL, 'Inplay → Bembang', 'Create request submitted by GayaxPalabs — awaiting approval', NULL, '2026-06-11 09:10:01'),
(137, 1, 'Administrator', 'rejected', 'Assignment', NULL, 'A4Tech → Carl P.', 'Rejected by Administrator: No reason given', NULL, '2026-06-11 09:13:05'),
(138, 1, 'Administrator', 'rejected', 'Assignment', NULL, 'A4Tech → Raven O.', 'Rejected by Administrator: No reason given', NULL, '2026-06-11 09:13:08'),
(139, 1, 'Administrator', 'rejected', 'Assignment', NULL, 'A4Tech → Raven O.', 'Rejected by Administrator: No reason given', NULL, '2026-06-11 09:13:11'),
(140, 1, 'Administrator', 'rejected', 'Assignment', NULL, 'A4Tech → Zen P.', 'Rejected by Administrator: No reason given', NULL, '2026-06-11 09:13:13'),
(141, 1, 'Administrator', 'rejected', 'Assignment', NULL, 'A4Tech → Zen P.', 'Rejected by Administrator: No reason given', NULL, '2026-06-11 09:13:17'),
(142, 12, 'GayaxPalabs', 'pending', 'Assignment', NULL, 'Inplay → Saratos', 'Create request submitted by GayaxPalabs — awaiting approval', NULL, '2026-06-11 09:17:19'),
(143, 1, 'Administrator', 'assigned', 'Asset', 91, 'Inplay', 'Assigned to Saratos by GayaxPalabs', NULL, '2026-06-11 09:17:56'),
(144, 1, 'Administrator', 'approved', 'Assignment', NULL, 'Inplay → Saratos', 'Approved by Administrator: create on Assignment', NULL, '2026-06-11 09:17:56'),
(145, 15, 'Guy Carl Batomalaque Rentuaya', 'received', 'PurchaseOrder', 16, 'PO-20260611-0001', 'Partial receive: 10 asset(s) added by Guy Carl Batomalaque Rentuaya', NULL, '2026-06-11 14:46:52'),
(146, 15, 'Guy Carl Batomalaque Rentuaya', 'updated', 'Asset', 92, 'Inplay Keyboard', 'Asset updated: Inplay Keyboard', NULL, '2026-06-11 14:47:21'),
(147, 15, 'Guy Carl Batomalaque Rentuaya', 'updated', 'Asset', 93, 'Inplay Keyboard', 'Asset updated: Inplay Keyboard', NULL, '2026-06-11 14:47:21'),
(148, 15, 'Guy Carl Batomalaque Rentuaya', 'updated', 'Asset', 94, 'Inplay Keyboard', 'Asset updated: Inplay Keyboard', NULL, '2026-06-11 14:47:21'),
(149, 15, 'Guy Carl Batomalaque Rentuaya', 'updated', 'Asset', 95, 'Inplay Keyboard', 'Asset updated: Inplay Keyboard', NULL, '2026-06-11 14:47:21'),
(150, 15, 'Guy Carl Batomalaque Rentuaya', 'updated', 'Asset', 96, 'Inplay Keyboard', 'Asset updated: Inplay Keyboard', NULL, '2026-06-11 14:47:21'),
(151, 15, 'Guy Carl Batomalaque Rentuaya', 'updated', 'Asset', 97, 'Inplay Keyboard', 'Asset updated: Inplay Keyboard', NULL, '2026-06-11 14:47:21'),
(152, 15, 'Guy Carl Batomalaque Rentuaya', 'updated', 'Asset', 98, 'Inplay Keyboard', 'Asset updated: Inplay Keyboard', NULL, '2026-06-11 14:47:21'),
(153, 15, 'Guy Carl Batomalaque Rentuaya', 'updated', 'Asset', 99, 'Inplay Keyboard', 'Asset updated: Inplay Keyboard', NULL, '2026-06-11 14:47:21'),
(154, 15, 'Guy Carl Batomalaque Rentuaya', 'updated', 'Asset', 100, 'Inplay Keyboard', 'Asset updated: Inplay Keyboard', NULL, '2026-06-11 14:47:21'),
(155, 15, 'Guy Carl Batomalaque Rentuaya', 'updated', 'Asset', 101, 'Inplay Keyboard', 'Asset updated: Inplay Keyboard', NULL, '2026-06-11 14:47:21'),
(156, 16, 'Juan Dela Cruz', 'pending', 'Assignment', NULL, 'Inplay Keyboard → Raven O.', 'Create request submitted by Juan Dela Cruz — awaiting approval', NULL, '2026-06-11 14:52:59'),
(157, 1, 'Administrator', 'assigned', 'Asset', 94, 'Inplay Keyboard', 'Assigned to Raven O. by Juan Dela Cruz', NULL, '2026-06-11 14:53:24'),
(158, 1, 'Administrator', 'approved', 'Assignment', NULL, 'Inplay Keyboard → Raven O.', 'Approved by Administrator: create on Assignment', NULL, '2026-06-11 14:53:24'),
(159, 13, 'Zeno Sang', 'pending', 'Assignment', NULL, 'Inplay Keyboard → Raven O.', 'Create request submitted by Zeno Sang — awaiting approval', NULL, '2026-06-17 08:47:19'),
(160, 1, 'Administrator', 'updated', 'Asset', 102, 'Havit', 'Asset updated: Havit', NULL, '2026-06-17 10:12:47'),
(161, 1, 'Administrator', 'updated', 'Asset', 103, 'Havit', 'Asset updated: Havit', NULL, '2026-06-17 10:12:47'),
(162, 1, 'Administrator', 'updated', 'Asset', 105, 'Havit', 'Asset updated: Havit', NULL, '2026-06-17 10:12:47'),
(163, 1, 'Administrator', 'updated', 'Asset', 104, 'Havit', 'Asset updated: Havit', NULL, '2026-06-17 10:12:47'),
(164, 1, 'Administrator', 'updated', 'Asset', 106, 'Havit', 'Asset updated: Havit', NULL, '2026-06-17 10:12:47'),
(165, 1, 'Administrator', 'assigned', 'Asset', 92, 'Inplay Keyboard', 'Assigned to Raven O. by Zeno Sang', NULL, '2026-06-17 10:13:09'),
(166, 1, 'Administrator', 'approved', 'Assignment', NULL, 'Inplay Keyboard → Raven O.', 'Approved by Administrator: create on Assignment', NULL, '2026-06-17 10:13:09'),
(167, 24, 'guy danielo', 'assigned', 'Asset', 95, 'Inplay Keyboard', 'Assigned to Raven O. by Admin', NULL, '2026-06-18 11:50:16'),
(168, 24, 'guy danielo', 'returned', 'Asset', 95, 'Inplay Keyboard', 'Returned by Raven O.', NULL, '2026-06-18 11:50:20'),
(169, 24, 'guy danielo', 'assigned', 'Asset', 97, 'Inplay Keyboard', 'Assigned to Raven O. by Admin', NULL, '2026-06-18 11:57:41'),
(170, 24, 'guy danielo', 'pending', 'Assignment', NULL, 'Havit → Saratos', 'Create request submitted by guy danielo — awaiting approval', NULL, '2026-06-18 12:46:26'),
(171, 13, 'Zeno Sang', 'pending', 'Assignment', NULL, 'Inplay Keyboard → Zen P.', 'Create request submitted by Zeno Sang — awaiting approval', NULL, '2026-06-19 08:24:01'),
(172, 1, 'Administrator', 'assigned', 'Asset', 101, 'Inplay Keyboard', 'Assigned to Zen P. by Zeno Sang', NULL, '2026-06-19 08:24:29'),
(173, 1, 'Administrator', 'approved', 'Assignment', NULL, 'Inplay Keyboard → Zen P.', 'Approved by Administrator: create on Assignment', NULL, '2026-06-19 08:24:29'),
(174, 13, 'Zeno Sang', 'pending', 'Assignment', NULL, 'Inplay Keyboard → Zeno Sang', 'Create request submitted by Zeno Sang — awaiting approval', NULL, '2026-06-19 10:58:26'),
(175, 1, 'Administrator', 'assigned', 'Asset', 96, 'Inplay Keyboard', 'Assigned to Zeno Sang by Zeno Sang', NULL, '2026-06-19 10:59:12'),
(176, 1, 'Administrator', 'approved', 'Assignment', NULL, 'Inplay Keyboard → Zeno Sang', 'Approved by Administrator: create on Assignment', NULL, '2026-06-19 10:59:12'),
(177, 13, 'Zeno Sang', 'pending', 'Assignment', 100, 'Inplay Keyboard for Raven O.', 'Create request submitted by Zeno Sang — awaiting approval', NULL, '2026-06-20 11:38:43'),
(178, 1, 'Administrator', 'assigned', 'Asset', 100, 'Inplay Keyboard', 'Assigned to Raven O. by Zeno Sang', NULL, '2026-06-20 11:40:45'),
(179, 1, 'Administrator', 'approved', 'Assignment', 100, 'Inplay Keyboard for Raven O.', 'Approved by Administrator: create on Assignment', NULL, '2026-06-20 11:40:45'),
(180, 1, 'Administrator', 'updated', 'Asset', 100, 'Inplay Keyboard', 'Asset updated: Inplay Keyboard', NULL, '2026-06-20 11:42:27'),
(181, 13, 'Zeno Sang', 'pending', 'Assignment', 46, 'Inplay Keyboard — return by Zeno Sang', 'Delete request submitted by Zeno Sang — awaiting approval', NULL, '2026-06-20 11:52:57'),
(182, 1, 'Administrator', 'approved', 'Assignment', 46, 'Inplay Keyboard — return by Zeno Sang', 'Approved by Administrator: delete on Assignment', NULL, '2026-06-20 11:53:48'),
(183, 13, 'Zeno Sang', 'pending', 'Assignment', NULL, 'Inplay Keyboard → Zeno Sang', 'Create request submitted by Zeno Sang — awaiting approval', NULL, '2026-06-20 12:03:15'),
(184, 13, 'Zeno Sang', 'pending', 'Assignment', NULL, 'Inplay Keyboard → Zeno Sang', 'Create request submitted by Zeno Sang — awaiting approval', NULL, '2026-06-20 12:03:15'),
(185, 13, 'Zeno Sang', 'pending', 'Assignment', NULL, 'Havit → Zeno Sang', 'Create request submitted by Zeno Sang — awaiting approval', NULL, '2026-06-20 12:03:15'),
(186, 1, 'Administrator', 'assigned', 'Asset', 93, 'Inplay Keyboard', 'Assigned to Zeno Sang by Zeno Sang', NULL, '2026-06-20 12:03:37'),
(187, 1, 'Administrator', 'approved', 'Assignment', NULL, 'Inplay Keyboard → Zeno Sang', 'Approved by Administrator: create on Assignment', NULL, '2026-06-20 12:03:37'),
(188, 1, 'Administrator', 'assigned', 'Asset', 95, 'Inplay Keyboard', 'Assigned to Zeno Sang by Zeno Sang', NULL, '2026-06-20 12:03:39'),
(189, 1, 'Administrator', 'approved', 'Assignment', NULL, 'Inplay Keyboard → Zeno Sang', 'Approved by Administrator: create on Assignment', NULL, '2026-06-20 12:03:39'),
(190, 1, 'Administrator', 'assigned', 'Asset', 102, 'Havit', 'Assigned to Zeno Sang by Zeno Sang', NULL, '2026-06-20 12:03:40'),
(191, 1, 'Administrator', 'approved', 'Assignment', NULL, 'Havit → Zeno Sang', 'Approved by Administrator: create on Assignment', NULL, '2026-06-20 12:03:40'),
(192, 13, 'Zeno Sang', 'pending', 'Assignment', 50, 'Havit — return by Zeno Sang', 'Delete request submitted by Zeno Sang — awaiting approval', NULL, '2026-06-20 12:04:15'),
(193, 1, 'Administrator', 'reported', 'Asset', 102, 'Havit', 'Damage reported: Damaged — needs repair', NULL, '2026-06-20 12:04:39'),
(194, 1, 'Administrator', 'approved', 'Assignment', 50, 'Havit — return by Zeno Sang', 'Approved by Administrator: delete on Assignment', NULL, '2026-06-20 12:04:39'),
(195, 13, 'Zeno Sang', 'pending', 'Assignment', 49, 'Inplay Keyboard — return by Zeno Sang', 'Delete request submitted by Zeno Sang — awaiting approval', NULL, '2026-06-20 12:55:25'),
(196, 1, 'Administrator', 'reported', 'Asset', 95, 'Inplay Keyboard', 'Damage reported: Damaged — needs repair', NULL, '2026-06-20 12:55:43'),
(197, 1, 'Administrator', 'approved', 'Assignment', 49, 'Inplay Keyboard — return by Zeno Sang', 'Approved by Administrator: delete on Assignment', NULL, '2026-06-20 12:55:43'),
(198, 13, 'Zeno Sang', 'pending', 'Assignment', 48, 'Inplay Keyboard — return by Zeno Sang', 'Delete request submitted by Zeno Sang — awaiting approval', NULL, '2026-06-20 15:50:27'),
(199, 1, 'Administrator', 'approved', 'Assignment', 48, 'Inplay Keyboard — return by Zeno Sang', 'Approved by Administrator: delete on Assignment', NULL, '2026-06-20 15:50:50'),
(200, 13, 'Zeno Sang', 'pending', 'Assignment', NULL, 'Inplay Keyboard → Zeno Sang', 'Create request submitted by Zeno Sang — awaiting approval', NULL, '2026-06-20 16:21:00'),
(201, 1, 'Administrator', 'assigned', 'Asset', 99, 'Inplay Keyboard', 'Assigned to Zeno Sang by Zeno Sang', NULL, '2026-06-20 16:21:18'),
(202, 1, 'Administrator', 'approved', 'Assignment', NULL, 'Inplay Keyboard → Zeno Sang', 'Approved by Administrator: create on Assignment', NULL, '2026-06-20 16:21:18'),
(203, 1, 'Administrator', 'rejected', 'Assignment', NULL, 'Havit → Saratos', 'Rejected by Administrator: No reason given', NULL, '2026-06-20 16:21:27'),
(204, 1, 'Administrator', 'rejected', 'Assignment', NULL, 'A4Tech → Zen P.', 'Rejected by Administrator: No reason given', NULL, '2026-06-20 16:21:29'),
(205, 1, 'Administrator', 'rejected', 'Assignment', NULL, 'A4Tech → Zen P.', 'Rejected by Administrator: No reason given', NULL, '2026-06-20 16:21:30'),
(206, 1, 'Administrator', 'rejected', 'Assignment', NULL, 'A4Tech → Zen P.', 'Rejected by Administrator: No reason given', NULL, '2026-06-20 16:21:32'),
(207, 1, 'Administrator', 'rejected', 'Assignment', NULL, 'A4Tech → Zen P.', 'Rejected by Administrator: No reason given', NULL, '2026-06-20 16:21:34'),
(208, 1, 'Administrator', 'rejected', 'Assignment', NULL, 'A4Tech → Raven O.', 'Rejected by Administrator: No reason given', NULL, '2026-06-20 16:21:36'),
(209, 1, 'Administrator', 'rejected', 'Assignment', NULL, 'A4Tech → Raven O.', 'Rejected by Administrator: No reason given', NULL, '2026-06-20 16:21:37'),
(210, 1, 'Administrator', 'rejected', 'Assignment', NULL, 'A4Tech → Bembang', 'Rejected by Administrator: No reason given', NULL, '2026-06-20 16:21:41'),
(211, 1, 'Administrator', 'rejected', 'Assignment', NULL, 'A4Tech → Zen P.', 'Rejected by Administrator: No reason given', NULL, '2026-06-20 16:21:43'),
(212, 1, 'Administrator', 'rejected', 'Assignment', NULL, 'A4Tech → Dasilay', 'Rejected by Administrator: No reason given', NULL, '2026-06-20 16:21:44'),
(213, 1, 'Administrator', 'rejected', 'Assignment', NULL, 'A4Tech → Raven O.', 'Rejected by Administrator: No reason given', NULL, '2026-06-20 16:21:46'),
(214, 1, 'Administrator', 'rejected', 'Assignment', NULL, 'A4Tech → Charles', 'Rejected by Administrator: No reason given', NULL, '2026-06-20 16:21:48'),
(215, 1, 'Administrator', 'rejected', 'Assignment', NULL, 'A4Tech → Raven O.', 'Rejected by Administrator: No reason given', NULL, '2026-06-20 16:21:49'),
(216, 1, 'Administrator', 'disposed', 'Asset', 95, 'Inplay Keyboard', 'Asset disposed: not working', NULL, '2026-06-20 16:29:51'),
(217, 1, 'Administrator', 'disposed', 'Asset', 102, 'Havit', 'Asset disposed: not working', NULL, '2026-06-20 16:30:03'),
(218, 1, 'Administrator', 'reported', 'Asset', 84, 'A4Tech', 'Damage reported: not working', NULL, '2026-06-22 08:47:36'),
(219, 1, 'Administrator', 'updated', 'Asset', 84, 'A4Tech', 'Damage resolved', NULL, '2026-06-22 08:48:02'),
(220, 1, 'Administrator', 'assigned', 'Asset', 93, 'Inplay Keyboard', 'Assigned to Seat #2 by Administrator', NULL, '2026-06-22 13:37:03'),
(221, 1, 'Administrator', 'returned', 'Asset', 81, 'Inplay Headset', 'Returned by Charles', NULL, '2026-06-22 14:15:00'),
(222, 1, 'Administrator', 'returned', 'Asset', 91, 'Inplay', 'Returned by Saratos', NULL, '2026-06-22 14:15:03'),
(223, 1, 'Administrator', 'returned', 'Asset', 79, 'Inplay Headset', 'Returned by Saratos', NULL, '2026-06-22 14:15:04'),
(224, 1, 'Administrator', 'returned', 'Asset', 101, 'Inplay Keyboard', 'Returned by Zen P.', NULL, '2026-06-22 14:15:06'),
(225, 1, 'Administrator', 'returned', 'Asset', 78, 'Inplay Headset', 'Returned by Zen P.', NULL, '2026-06-22 14:15:06'),
(226, 1, 'Administrator', 'returned', 'Asset', 86, 'A4Tech', 'Returned by Carl P.', NULL, '2026-06-22 14:15:11'),
(227, 1, 'Administrator', 'returned', 'Asset', 83, 'A4Tech', 'Returned by Carl P.', NULL, '2026-06-22 14:15:11'),
(228, 1, 'Administrator', 'returned', 'Asset', 85, 'A4Tech', 'Returned by Carl P.', NULL, '2026-06-22 14:15:12'),
(229, 1, 'Administrator', 'returned', 'Asset', 84, 'A4Tech', 'Returned by Dasilay', NULL, '2026-06-22 14:15:14'),
(230, 1, 'Administrator', 'returned', 'Asset', 80, 'Inplay Headset', 'Returned by Dasilay', NULL, '2026-06-22 14:15:15'),
(231, 1, 'Administrator', 'returned', 'Asset', 100, 'Inplay Keyboard', 'Returned by Raven O.', NULL, '2026-06-22 14:15:17'),
(232, 1, 'Administrator', 'returned', 'Asset', 97, 'Inplay Keyboard', 'Returned by Raven O.', NULL, '2026-06-22 14:15:17'),
(233, 1, 'Administrator', 'returned', 'Asset', 92, 'Inplay Keyboard', 'Returned by Raven O.', NULL, '2026-06-22 14:15:18'),
(234, 1, 'Administrator', 'returned', 'Asset', 94, 'Inplay Keyboard', 'Returned by Raven O.', NULL, '2026-06-22 14:15:18'),
(235, 1, 'Administrator', 'returned', 'Asset', 82, 'A4Tech', 'Returned by Bembang', NULL, '2026-06-22 14:23:07'),
(236, 1, 'Administrator', 'returned', 'Asset', 93, 'Inplay Keyboard', 'Returned by Seat #2', NULL, '2026-06-22 14:23:10'),
(237, 1, 'Administrator', 'returned', 'Asset', 99, 'Inplay Keyboard', 'Returned by Zeno Sang', NULL, '2026-06-22 14:23:11'),
(238, 25, 'Gadwhen Dollente', 'pending', 'asset_request', NULL, 'Gadwhen Dollente', 'Create request submitted by Gadwhen Dollente — awaiting approval', NULL, '2026-06-23 11:32:10'),
(239, 25, 'Gadwhen Dollente', 'pending', 'asset_request', NULL, 'Gadwhen Dollente', 'Create request submitted by Gadwhen Dollente — awaiting approval', NULL, '2026-06-23 11:32:13'),
(240, 25, 'Gadwhen Dollente', 'pending', 'asset_request', NULL, 'Gadwhen Dollente', 'Create request submitted by Gadwhen Dollente — awaiting approval', NULL, '2026-06-23 11:32:14'),
(241, 25, 'Gadwhen Dollente', 'pending', 'asset_request', NULL, 'Gadwhen Dollente', 'Create request submitted by Gadwhen Dollente — awaiting approval', NULL, '2026-06-23 11:32:14'),
(242, 25, 'Gadwhen Dollente', 'pending', 'asset_request', NULL, 'Gadwhen Dollente', 'Create request submitted by Gadwhen Dollente — awaiting approval', NULL, '2026-06-23 11:32:14'),
(243, 25, 'Gadwhen Dollente', 'pending', 'asset_request', NULL, 'Gadwhen Dollente', 'Create request submitted by Gadwhen Dollente — awaiting approval', NULL, '2026-06-23 11:32:14'),
(244, 25, 'Gadwhen Dollente', 'pending', 'asset_request', NULL, 'Gadwhen Dollente', 'Create request submitted by Gadwhen Dollente — awaiting approval', NULL, '2026-06-23 11:32:15'),
(245, 25, 'Gadwhen Dollente', 'pending', 'asset_request', NULL, 'Gadwhen Dollente', 'Create request submitted by Gadwhen Dollente — awaiting approval', NULL, '2026-06-23 11:32:15'),
(246, 25, 'Gadwhen Dollente', 'pending', 'asset_request', NULL, 'Gadwhen Dollente', 'Create request submitted by Gadwhen Dollente — awaiting approval', NULL, '2026-06-23 11:32:15'),
(247, 25, 'Gadwhen Dollente', 'pending', 'asset_request', NULL, 'Gadwhen Dollente', 'Create request submitted by Gadwhen Dollente — awaiting approval', NULL, '2026-06-23 11:32:15'),
(248, 25, 'Gadwhen Dollente', 'pending', 'asset_request', NULL, 'Gadwhen Dollente', 'Create request submitted by Gadwhen Dollente — awaiting approval', NULL, '2026-06-23 11:32:15'),
(249, 25, 'Gadwhen Dollente', 'pending', 'asset_request', NULL, 'Gadwhen Dollente', 'Create request submitted by Gadwhen Dollente — awaiting approval', NULL, '2026-06-23 11:32:15'),
(250, 1, 'Administrator', 'approved', 'asset_request', NULL, 'Gadwhen Dollente', 'Approved by Administrator: create on asset_request', NULL, '2026-06-23 11:50:54'),
(251, 1, 'Administrator', 'approved', 'asset_request', NULL, 'Gadwhen Dollente', 'Approved by Administrator: create on asset_request', NULL, '2026-06-23 11:51:05'),
(252, 1, 'Administrator', 'assigned', 'Asset', 78, 'Inplay Headset', 'Assigned to Gadwhen Dollente by Admin', NULL, '2026-06-23 11:56:03'),
(253, 1, 'Administrator', 'approved', 'asset_request', NULL, 'Gadwhen Dollente', 'Approved by Administrator: create on asset_request', NULL, '2026-06-23 11:56:03'),
(254, 25, 'Gadwhen Dollente', 'pending', 'asset_request', NULL, 'Gadwhen Dollente', 'Create request submitted by Gadwhen Dollente — awaiting approval', NULL, '2026-06-23 13:04:38'),
(255, 1, 'Administrator', 'assigned', 'Asset', 93, 'Inplay Keyboard', 'Assigned to Gadwhen Dollente by Admin', NULL, '2026-06-23 13:05:16'),
(256, 1, 'Administrator', 'approved', 'asset_request', NULL, 'Gadwhen Dollente', 'Approved by Administrator: create on asset_request', NULL, '2026-06-23 13:05:16'),
(257, 1, 'Administrator', 'received', 'PurchaseOrder', 16, 'PO-20260611-0001', 'Partial receive: 5 asset(s) added by Administrator', NULL, '2026-06-23 13:37:08');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `parent_id` int(11) DEFAULT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `parent_id`, `name`, `description`, `created_at`, `updated_at`) VALUES
(10, NULL, 'Keyboards', 'Is an input device used to enter text, numbers, and commands into a computer or other electronic device.', '2026-05-12 15:24:08', '2026-06-01 08:32:09'),
(13, NULL, 'Monitors', 'A monitor is an output device that displays visual information such as text, images, and videos from a computer.', '2026-05-13 10:29:20', '2026-05-22 13:21:12'),
(14, NULL, 'Mouse', 'Is an input device used to control the cursor on a computer screen and perform actions such as clicking, selecting, and dragging items.', '2026-05-13 10:30:19', '2026-06-01 08:29:45'),
(15, NULL, 'System Units', 'A system unit is the main computer case that contains the essential internal components that process data and run programs.', '2026-05-13 10:31:23', '2026-05-22 13:20:23'),
(16, NULL, 'Parts and Accessories', 'e.g (Ethernet cables, HDMI/Display cables, Adapters, etc.)', '2026-05-13 10:34:15', '2026-05-22 13:21:34'),
(20, NULL, 'Other Assets', 'Additional resources or items of value owned by a person or organization that are not classified under main asset categories.', '2026-05-22 13:22:21', '2026-05-22 13:22:21'),
(21, NULL, 'Headsets', 'Is an audio device that combines headphones and a microphone, allowing users to listen to sound and communicate hands-free.', '2026-06-01 08:32:59', '2026-06-01 08:32:59'),
(22, NULL, 'UPS', 'A UPS (Uninterruptible Power Supply) is a device that provides temporary backup power during power outages or voltage fluctuations.', '2026-06-01 08:34:06', '2026-06-01 08:34:06');

-- --------------------------------------------------------

--
-- Table structure for table `damages`
--

CREATE TABLE `damages` (
  `id` int(11) NOT NULL,
  `product_id` int(11) DEFAULT NULL,
  `category_id` int(11) DEFAULT NULL,
  `location_id` int(11) DEFAULT NULL,
  `reported_by` varchar(150) NOT NULL,
  `issue` text NOT NULL,
  `status` enum('damaged','resolved','disposed','donated') NOT NULL DEFAULT 'damaged',
  `disposal_reason` text DEFAULT NULL,
  `disposed_at` datetime DEFAULT NULL,
  `donated_to` varchar(255) DEFAULT NULL,
  `donated_at` datetime DEFAULT NULL,
  `product_name_cache` varchar(255) DEFAULT NULL,
  `product_sku_cache` varchar(100) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `damages`
--

INSERT INTO `damages` (`id`, `product_id`, `category_id`, `location_id`, `reported_by`, `issue`, `status`, `disposal_reason`, `disposed_at`, `donated_to`, `donated_at`, `product_name_cache`, `product_sku_cache`, `created_at`, `updated_at`) VALUES
(19, NULL, 21, 1, 'Administrator', '[Damaged] not working', 'disposed', '', '2026-06-10 06:10:28', NULL, NULL, 'Inplay Headset', '1111', '2026-06-04 16:46:22', '2026-06-10 12:10:28'),
(20, NULL, 14, 2, 'Zeno Sang', 'Damaged — needs repair', 'disposed', 'not working', '2026-06-20 10:30:03', NULL, NULL, 'Havit', 'ererer', '2026-06-20 12:04:39', '2026-06-20 16:30:03'),
(21, NULL, 10, 1, 'Zeno Sang', 'Damaged — needs repair', 'disposed', 'not working', '2026-06-20 10:29:50', NULL, NULL, 'Inplay Keyboard', 'SF4', '2026-06-20 12:55:43', '2026-06-20 16:29:50'),
(22, 84, 14, 1, 'Dasilay', 'not working', 'resolved', '', NULL, '', NULL, 'A4Tech', 'fggggggg', '2026-06-22 08:47:36', '2026-06-22 08:48:02');

-- --------------------------------------------------------

--
-- Table structure for table `employees`
--

CREATE TABLE `employees` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL,
  `station` varchar(150) NOT NULL DEFAULT '',
  `seat_number` varchar(50) NOT NULL DEFAULT '',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `location_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `employees`
--

INSERT INTO `employees` (`id`, `name`, `station`, `seat_number`, `created_at`, `updated_at`, `location_id`) VALUES
(3, 'Raven O.', 'JTV', '1', '2026-06-04 16:42:27', '2026-06-04 16:42:27', 1),
(4, 'Zen P.', 'WEBY', '45', '2026-06-04 16:57:19', '2026-06-04 16:57:33', 1),
(5, 'Carl P.', 'JTV', '20', '2026-06-05 08:23:01', '2026-06-05 08:23:31', 1),
(6, 'Saratos', 'WEBY', '4', '2026-06-05 08:31:39', '2026-06-05 08:33:10', 2),
(7, 'Dasilay', 'JTV', '2', '2026-06-05 08:31:39', '2026-06-05 08:33:05', 1),
(8, 'Bembang', 'WEBY', '6', '2026-06-05 08:34:01', '2026-06-05 08:34:01', 2),
(9, 'Charles', 'WEBY', '8', '2026-06-05 11:56:49', '2026-06-05 11:56:49', 2);

-- --------------------------------------------------------

--
-- Table structure for table `locations`
--

CREATE TABLE `locations` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `building` varchar(100) DEFAULT NULL,
  `floor` varchar(50) DEFAULT NULL,
  `room` varchar(100) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `locations`
--

INSERT INTO `locations` (`id`, `name`, `building`, `floor`, `room`, `created_at`, `updated_at`) VALUES
(1, 'Dungganon SIte 3', 'Dungganon', NULL, NULL, '2026-06-01 08:54:33', '2026-06-01 12:41:52'),
(2, 'Pantalan Site 4', 'Pantalan', NULL, NULL, '2026-06-01 08:54:33', '2026-06-05 08:32:53'),
(8, 'Carcar Site 1', NULL, NULL, NULL, '2026-06-09 12:39:47', '2026-06-09 12:39:47');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int(11) NOT NULL,
  `for_role` enum('admin','staff','all') NOT NULL DEFAULT 'admin',
  `for_user_id` int(11) DEFAULT NULL,
  `type` enum('approval_submitted','approval_approved','approval_rejected') NOT NULL,
  `title` varchar(255) NOT NULL,
  `body` text DEFAULT NULL,
  `link` varchar(255) DEFAULT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `meta` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`meta`)),
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `for_role`, `for_user_id`, `type`, `title`, `body`, `link`, `is_read`, `meta`, `created_at`) VALUES
(2, 'staff', 10, 'approval_approved', '✅ Your request was approved', 'Create Assignment: Inplay Headset → Saratos', 'items.html', 1, '{\"approval_id\":1,\"decision\":\"approved\"}', '2026-06-05 13:49:15'),
(5, 'staff', 8, 'approval_approved', '✅ Your request was approved', 'Create Assignment: A4Tech → Carl P.', 'items.html', 1, '{\"approval_id\":3,\"decision\":\"approved\"}', '2026-06-05 14:46:17'),
(6, 'staff', 8, 'approval_approved', '✅ Your request was approved', 'Create Assignment: A4Tech → Carl P.', 'items.html', 1, '{\"approval_id\":2,\"decision\":\"approved\"}', '2026-06-05 14:46:19'),
(8, 'staff', 8, 'approval_rejected', '✖ Your request was rejected', 'Create Assignment: A4Tech → Bembang', 'items.html', 1, '{\"approval_id\":4,\"decision\":\"rejected\"}', '2026-06-05 14:59:01'),
(10, 'staff', 8, 'approval_approved', '✅ Your request was approved', 'Create Assignment: A4Tech → Bembang', 'items.html', 1, '{\"approval_id\":5,\"decision\":\"approved\"}', '2026-06-05 15:00:22'),
(13, 'staff', 8, 'approval_approved', '✅ Your request was approved', 'Create Assignment: A4Tech → Dasilay', 'items.html', 1, '{\"approval_id\":6,\"decision\":\"approved\"}', '2026-06-08 16:00:07'),
(36, 'staff', 10, 'approval_rejected', '✖ Your request was rejected', 'Create Assignment: A4Tech ? Zen P.', 'items.html', 0, '{\"approval_id\":28,\"decision\":\"rejected\"}', '2026-06-10 15:50:10'),
(37, 'staff', 10, 'approval_rejected', '✖ Your request was rejected', 'Create Assignment: A4Tech ? Zen P.', 'items.html', 0, '{\"approval_id\":27,\"decision\":\"rejected\"}', '2026-06-10 15:50:13'),
(38, 'staff', 11, 'approval_rejected', '✖ Your request was rejected', 'Create Assignment: A4Tech ? Raven O.', 'items.html', 0, '{\"approval_id\":26,\"decision\":\"rejected\"}', '2026-06-10 16:11:20'),
(39, 'staff', 11, 'approval_approved', '✅ Your request was approved', 'Create Assignment: A4Tech → Carl P.', 'items.html', 0, '{\"approval_id\":25,\"decision\":\"approved\"}', '2026-06-10 16:11:33'),
(41, 'staff', 11, 'approval_rejected', '✖ Your request was rejected', 'Create Assignment: A4Tech → Carl P.', 'requests.html', 0, '{\"approval_id\":23,\"decision\":\"rejected\"}', '2026-06-11 09:13:05'),
(42, 'staff', 11, 'approval_rejected', '✖ Your request was rejected', 'Create Assignment: A4Tech → Raven O.', 'requests.html', 0, '{\"approval_id\":22,\"decision\":\"rejected\"}', '2026-06-11 09:13:08'),
(43, 'staff', 11, 'approval_rejected', '✖ Your request was rejected', 'Create Assignment: A4Tech → Raven O.', 'requests.html', 0, '{\"approval_id\":21,\"decision\":\"rejected\"}', '2026-06-11 09:13:11'),
(44, 'staff', 10, 'approval_rejected', '✖ Your request was rejected', 'Create Assignment: A4Tech → Zen P.', 'requests.html', 0, '{\"approval_id\":20,\"decision\":\"rejected\"}', '2026-06-11 09:13:13'),
(45, 'staff', 10, 'approval_rejected', '✖ Your request was rejected', 'Create Assignment: A4Tech → Zen P.', 'requests.html', 0, '{\"approval_id\":19,\"decision\":\"rejected\"}', '2026-06-11 09:13:17'),
(47, 'staff', 12, 'approval_approved', '✅ Your request was approved', 'Create Assignment: Inplay → Saratos', 'requests.html', 1, '{\"approval_id\":30,\"decision\":\"approved\"}', '2026-06-11 09:17:56'),
(49, 'staff', 16, 'approval_approved', '✅ Your request was approved', 'Create Assignment: Inplay Keyboard → Raven O.', 'requests.html', 1, '{\"approval_id\":31,\"decision\":\"approved\"}', '2026-06-11 14:53:24'),
(52, 'staff', 13, 'approval_approved', '✅ Your request was approved', 'Create Assignment: Inplay Keyboard → Raven O.', 'requests.html', 1, '{\"approval_id\":32,\"decision\":\"approved\"}', '2026-06-17 10:13:09'),
(56, 'staff', 13, 'approval_approved', '✅ Your request was approved', 'Create Assignment: Inplay Keyboard → Zen P.', 'requests.html', 1, '{\"approval_id\":34,\"decision\":\"approved\"}', '2026-06-19 08:24:29'),
(58, 'staff', 13, 'approval_approved', '✅ Your request was approved', 'Create Assignment: Inplay Keyboard → Zeno Sang', 'requests.html', 1, '{\"approval_id\":35,\"decision\":\"approved\"}', '2026-06-19 10:59:12'),
(60, 'staff', 13, 'approval_approved', '✅ Your request was approved', 'Create Assignment: Inplay Keyboard for Raven O.', 'requests.html', 1, '{\"approval_id\":36,\"decision\":\"approved\"}', '2026-06-20 11:40:45'),
(62, 'staff', 13, 'approval_approved', '✅ Your request was approved', 'Delete Assignment: Inplay Keyboard — return by Zeno Sang', 'requests.html', 1, '{\"approval_id\":37,\"decision\":\"approved\"}', '2026-06-20 11:53:48'),
(66, 'staff', 13, 'approval_approved', '✅ Your request was approved', 'Create Assignment: Inplay Keyboard → Zeno Sang', 'requests.html', 0, '{\"approval_id\":38,\"decision\":\"approved\"}', '2026-06-20 12:03:37'),
(67, 'staff', 13, 'approval_approved', '✅ Your request was approved', 'Create Assignment: Inplay Keyboard → Zeno Sang', 'requests.html', 0, '{\"approval_id\":39,\"decision\":\"approved\"}', '2026-06-20 12:03:39'),
(68, 'staff', 13, 'approval_approved', '✅ Your request was approved', 'Create Assignment: Havit → Zeno Sang', 'requests.html', 0, '{\"approval_id\":40,\"decision\":\"approved\"}', '2026-06-20 12:03:40'),
(70, 'staff', 13, 'approval_approved', '✅ Your request was approved', 'Delete Assignment: Havit — return by Zeno Sang', 'requests.html', 0, '{\"approval_id\":41,\"decision\":\"approved\"}', '2026-06-20 12:04:39'),
(72, 'staff', 13, 'approval_approved', '✅ Your request was approved', 'Delete Assignment: Inplay Keyboard — return by Zeno Sang', 'requests.html', 0, '{\"approval_id\":42,\"decision\":\"approved\"}', '2026-06-20 12:55:43'),
(74, 'staff', 13, 'approval_approved', '✅ Your request was approved', 'Delete Assignment: Inplay Keyboard — return by Zeno Sang', 'requests.html', 0, '{\"approval_id\":43,\"decision\":\"approved\"}', '2026-06-20 15:50:50'),
(76, 'staff', 13, 'approval_approved', '✅ Your request was approved', 'Create Assignment: Inplay Keyboard → Zeno Sang', 'requests.html', 0, '{\"approval_id\":44,\"decision\":\"approved\"}', '2026-06-20 16:21:18'),
(77, 'staff', 24, 'approval_rejected', '✖ Your request was rejected', 'Create Assignment: Havit → Saratos', 'requests.html', 0, '{\"approval_id\":33,\"decision\":\"rejected\"}', '2026-06-20 16:21:27'),
(78, 'staff', 10, 'approval_rejected', '✖ Your request was rejected', 'Create Assignment: A4Tech → Zen P.', 'requests.html', 0, '{\"approval_id\":18,\"decision\":\"rejected\"}', '2026-06-20 16:21:29'),
(79, 'staff', 10, 'approval_rejected', '✖ Your request was rejected', 'Create Assignment: A4Tech → Zen P.', 'requests.html', 0, '{\"approval_id\":17,\"decision\":\"rejected\"}', '2026-06-20 16:21:30'),
(80, 'staff', 10, 'approval_rejected', '✖ Your request was rejected', 'Create Assignment: A4Tech → Zen P.', 'requests.html', 0, '{\"approval_id\":16,\"decision\":\"rejected\"}', '2026-06-20 16:21:32'),
(81, 'staff', 10, 'approval_rejected', '✖ Your request was rejected', 'Create Assignment: A4Tech → Zen P.', 'requests.html', 0, '{\"approval_id\":15,\"decision\":\"rejected\"}', '2026-06-20 16:21:34'),
(82, 'staff', 8, 'approval_rejected', '✖ Your request was rejected', 'Create Assignment: A4Tech → Raven O.', 'requests.html', 0, '{\"approval_id\":7,\"decision\":\"rejected\"}', '2026-06-20 16:21:36'),
(83, 'staff', 8, 'approval_rejected', '✖ Your request was rejected', 'Create Assignment: A4Tech → Raven O.', 'requests.html', 0, '{\"approval_id\":8,\"decision\":\"rejected\"}', '2026-06-20 16:21:37'),
(84, 'staff', 8, 'approval_rejected', '✖ Your request was rejected', 'Create Assignment: A4Tech → Bembang', 'requests.html', 0, '{\"approval_id\":9,\"decision\":\"rejected\"}', '2026-06-20 16:21:41'),
(85, 'staff', 10, 'approval_rejected', '✖ Your request was rejected', 'Create Assignment: A4Tech → Zen P.', 'requests.html', 0, '{\"approval_id\":14,\"decision\":\"rejected\"}', '2026-06-20 16:21:43'),
(86, 'staff', 8, 'approval_rejected', '✖ Your request was rejected', 'Create Assignment: A4Tech → Dasilay', 'requests.html', 0, '{\"approval_id\":13,\"decision\":\"rejected\"}', '2026-06-20 16:21:44'),
(87, 'staff', 8, 'approval_rejected', '✖ Your request was rejected', 'Create Assignment: A4Tech → Raven O.', 'requests.html', 0, '{\"approval_id\":12,\"decision\":\"rejected\"}', '2026-06-20 16:21:46'),
(88, 'staff', 8, 'approval_rejected', '✖ Your request was rejected', 'Create Assignment: A4Tech → Charles', 'requests.html', 0, '{\"approval_id\":11,\"decision\":\"rejected\"}', '2026-06-20 16:21:48'),
(89, 'staff', 8, 'approval_rejected', '✖ Your request was rejected', 'Create Assignment: A4Tech → Raven O.', 'requests.html', 0, '{\"approval_id\":10,\"decision\":\"rejected\"}', '2026-06-20 16:21:49'),
(90, 'admin', NULL, 'approval_submitted', 'New approval request from Gadwhen Dollente', 'Create asset_request: Gadwhen Dollente', 'approvals.html', 0, '{\"approval_id\":45,\"action_type\":\"create\"}', '2026-06-23 11:32:10'),
(91, 'admin', NULL, 'approval_submitted', 'New approval request from Gadwhen Dollente', 'Create asset_request: Gadwhen Dollente', 'approvals.html', 0, '{\"approval_id\":46,\"action_type\":\"create\"}', '2026-06-23 11:32:13'),
(92, 'admin', NULL, 'approval_submitted', 'New approval request from Gadwhen Dollente', 'Create asset_request: Gadwhen Dollente', 'approvals.html', 0, '{\"approval_id\":47,\"action_type\":\"create\"}', '2026-06-23 11:32:14'),
(93, 'admin', NULL, 'approval_submitted', 'New approval request from Gadwhen Dollente', 'Create asset_request: Gadwhen Dollente', 'approvals.html', 0, '{\"approval_id\":48,\"action_type\":\"create\"}', '2026-06-23 11:32:14'),
(94, 'admin', NULL, 'approval_submitted', 'New approval request from Gadwhen Dollente', 'Create asset_request: Gadwhen Dollente', 'approvals.html', 0, '{\"approval_id\":49,\"action_type\":\"create\"}', '2026-06-23 11:32:14'),
(95, 'admin', NULL, 'approval_submitted', 'New approval request from Gadwhen Dollente', 'Create asset_request: Gadwhen Dollente', 'approvals.html', 0, '{\"approval_id\":50,\"action_type\":\"create\"}', '2026-06-23 11:32:14'),
(96, 'admin', NULL, 'approval_submitted', 'New approval request from Gadwhen Dollente', 'Create asset_request: Gadwhen Dollente', 'approvals.html', 1, '{\"approval_id\":51,\"action_type\":\"create\"}', '2026-06-23 11:32:15'),
(97, 'admin', NULL, 'approval_submitted', 'New approval request from Gadwhen Dollente', 'Create asset_request: Gadwhen Dollente', 'approvals.html', 1, '{\"approval_id\":52,\"action_type\":\"create\"}', '2026-06-23 11:32:15'),
(98, 'admin', NULL, 'approval_submitted', 'New approval request from Gadwhen Dollente', 'Create asset_request: Gadwhen Dollente', 'approvals.html', 1, '{\"approval_id\":53,\"action_type\":\"create\"}', '2026-06-23 11:32:15'),
(99, 'admin', NULL, 'approval_submitted', 'New approval request from Gadwhen Dollente', 'Create asset_request: Gadwhen Dollente', 'approvals.html', 0, '{\"approval_id\":54,\"action_type\":\"create\"}', '2026-06-23 11:32:15'),
(100, 'admin', NULL, 'approval_submitted', 'New approval request from Gadwhen Dollente', 'Create asset_request: Gadwhen Dollente', 'approvals.html', 0, '{\"approval_id\":55,\"action_type\":\"create\"}', '2026-06-23 11:32:15'),
(101, 'admin', NULL, 'approval_submitted', 'New approval request from Gadwhen Dollente', 'Create asset_request: Gadwhen Dollente', 'approvals.html', 0, '{\"approval_id\":56,\"action_type\":\"create\"}', '2026-06-23 11:32:15'),
(102, 'staff', 25, 'approval_approved', '✅ Your request was approved', 'Create Asset Request: Gadwhen Dollente', 'requests.html', 1, '{\"approval_id\":51,\"decision\":\"approved\"}', '2026-06-23 11:50:54'),
(103, 'staff', 25, 'approval_approved', '✅ Your request was approved', 'Create Asset Request: Gadwhen Dollente', 'requests.html', 1, '{\"approval_id\":52,\"decision\":\"approved\"}', '2026-06-23 11:51:05'),
(104, 'staff', 25, 'approval_approved', '✅ Your request was approved', 'Create Asset Request: Gadwhen Dollente', 'requests.html', 1, '{\"approval_id\":53,\"decision\":\"approved\"}', '2026-06-23 11:56:03'),
(105, 'admin', NULL, 'approval_submitted', 'New approval request from Gadwhen Dollente', 'Create asset_request: Gadwhen Dollente', 'approvals.html', 1, '{\"approval_id\":57,\"action_type\":\"create\"}', '2026-06-23 13:04:38'),
(106, 'staff', 25, 'approval_approved', '✅ Your request was approved', 'Create Asset Request: Gadwhen Dollente', 'requests.html', 1, '{\"approval_id\":57,\"decision\":\"approved\"}', '2026-06-23 13:05:16');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL,
  `sku` varchar(100) NOT NULL,
  `brand_model` varchar(150) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `category_id` int(11) DEFAULT NULL,
  `supplier_id` int(11) DEFAULT NULL,
  `location_id` int(11) DEFAULT NULL,
  `quantity` int(11) NOT NULL DEFAULT 0,
  `asset_status` enum('available','assigned','checked_out','under_repair') NOT NULL DEFAULT 'available',
  `image_path` varchar(255) DEFAULT NULL,
  `serial_number` varchar(150) DEFAULT NULL,
  `po_id` int(11) DEFAULT NULL,
  `po_item_id` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `sku`, `brand_model`, `description`, `category_id`, `supplier_id`, `location_id`, `quantity`, `asset_status`, `image_path`, `serial_number`, `po_id`, `po_item_id`, `created_at`, `updated_at`) VALUES
(78, 'Inplay Headset', '2222', 'InPlay', '', 21, 1, 1, 1, 'assigned', NULL, '2222', 10, 9, '2026-06-04 16:44:10', '2026-06-23 11:56:03'),
(79, 'Inplay Headset', '3333', 'InPlay', '', 21, 1, 1, 1, 'available', NULL, '3333', 10, 9, '2026-06-04 16:44:11', '2026-06-22 14:15:04'),
(80, 'Inplay Headset', '4444', 'InPlay', '', 21, 1, 1, 1, 'available', NULL, '4444', 10, 9, '2026-06-04 16:44:11', '2026-06-22 14:15:14'),
(81, 'Inplay Headset', '5555', 'InPlay', '', 21, 1, 1, 1, 'available', NULL, '5555', 10, 9, '2026-06-04 16:44:11', '2026-06-22 14:15:00'),
(82, 'A4Tech', 'ssssssss', NULL, '', 14, 1, 1, 1, 'available', 'uploads/products/product_6a263eaea82c87.91189128.png', 'ssssssss', 11, 10, '2026-06-05 14:44:45', '2026-06-22 14:23:07'),
(83, 'A4Tech', 'dddddddd', NULL, '', 14, 1, 1, 1, 'available', NULL, 'dddddddd', 11, 10, '2026-06-05 14:44:45', '2026-06-22 14:15:11'),
(84, 'A4Tech', 'fggggggg', NULL, '', 14, 1, 1, 1, 'available', NULL, 'fggggggg', 11, 10, '2026-06-05 14:44:45', '2026-06-22 08:48:02'),
(85, 'A4Tech', 'bbbbbbb', NULL, '', 14, 1, 1, 1, 'available', NULL, 'bbbbbbb', 11, 10, '2026-06-05 14:44:45', '2026-06-22 14:15:12'),
(86, 'A4Tech', 'wwwwww', NULL, '', 14, 1, 1, 1, 'available', NULL, 'wwwwww', 11, 10, '2026-06-05 14:44:46', '2026-06-22 14:15:11'),
(87, 'Inplay', 'ASDASDASD', NULL, '', 10, 1, 2, 1, 'available', NULL, 'ASDASDASD', 15, 14, '2026-06-10 16:17:50', '2026-06-10 16:17:50'),
(88, 'Inplay', 'DSVDFD', NULL, '', 10, 1, 2, 1, 'available', NULL, 'DSVDFD', 15, 14, '2026-06-10 16:17:50', '2026-06-10 16:17:50'),
(89, 'Inplay', 'CVBDERGFD', NULL, '', 10, 1, 2, 1, 'available', NULL, 'CVBDERGFD', 15, 14, '2026-06-10 16:17:50', '2026-06-10 16:17:50'),
(90, 'Inplay', 'RFDSERFCDD', NULL, '', 10, 1, 2, 1, 'available', NULL, 'RFDSERFCDD', 15, 14, '2026-06-10 16:17:50', '2026-06-10 16:17:50'),
(91, 'Inplay', 'ERFDCSERF', NULL, '', 10, 1, 2, 1, 'available', NULL, 'ERFDCSERF', 15, 14, '2026-06-10 16:17:50', '2026-06-22 14:15:03'),
(92, 'Inplay Keyboard', 'SF1', 'iNPLAY', '', 10, 1, 1, 1, 'available', NULL, 'SF1', 16, 15, '2026-06-11 14:46:52', '2026-06-22 14:15:18'),
(93, 'Inplay Keyboard', 'SF2', 'iNPLAY', '', 10, 1, 1, 1, 'assigned', NULL, 'SF2', 16, 15, '2026-06-11 14:46:52', '2026-06-23 13:05:16'),
(94, 'Inplay Keyboard', 'SF3', 'iNPLAY', '', 10, 1, 1, 1, 'available', NULL, 'SF3', 16, 15, '2026-06-11 14:46:52', '2026-06-22 14:15:18'),
(96, 'Inplay Keyboard', 'SF5', 'iNPLAY', '', 10, 1, 1, 1, 'available', NULL, 'SF5', 16, 15, '2026-06-11 14:46:52', '2026-06-20 11:53:48'),
(97, 'Inplay Keyboard', 'SF6', 'iNPLAY', '', 10, 1, 1, 1, 'available', NULL, 'SF6', 16, 15, '2026-06-11 14:46:52', '2026-06-22 14:15:17'),
(98, 'Inplay Keyboard', 'SF7', 'iNPLAY', '', 10, 1, 1, 1, 'available', NULL, 'SF7', 16, 15, '2026-06-11 14:46:52', '2026-06-11 14:47:21'),
(99, 'Inplay Keyboard', 'SF8', 'iNPLAY', '', 10, 1, 1, 1, 'available', NULL, 'SF8', 16, 15, '2026-06-11 14:46:52', '2026-06-22 14:23:11'),
(100, 'Inplay Keyboard', 'SF9', 'iNPLAY', '', 10, 1, 1, 1, 'available', NULL, 'SF9', 16, 15, '2026-06-11 14:46:52', '2026-06-22 14:15:17'),
(101, 'Inplay Keyboard', 'SF10', 'iNPLAY', '', 10, 1, 1, 1, 'available', NULL, 'SF10', 16, 15, '2026-06-11 14:46:52', '2026-06-22 14:15:06'),
(103, 'Havit', 'dfdfdf', 'Havit', '', 14, 1, 2, 1, 'available', NULL, 'dfdfdf', 17, 16, '2026-06-17 10:11:27', '2026-06-17 10:12:47'),
(104, 'Havit', 'ghghgh', 'Havit', '', 14, 1, 2, 1, 'available', NULL, 'ghghgh', 17, 16, '2026-06-17 10:11:27', '2026-06-17 10:12:47'),
(105, 'Havit', 'nbnbnb', 'Havit', '', 14, 1, 2, 1, 'available', NULL, 'nbnbnb', 17, 16, '2026-06-17 10:11:27', '2026-06-17 10:12:47'),
(106, 'Havit', 'hhhjjj', 'Havit', '', 14, 1, 2, 1, 'available', NULL, 'hhhjjj', 17, 16, '2026-06-17 10:11:27', '2026-06-17 10:12:47'),
(107, 'Inplay Keyboard', '090909', NULL, '', 10, 1, 1, 1, 'available', NULL, '090909', 16, 15, '2026-06-23 13:37:08', '2026-06-23 13:37:08'),
(108, 'Inplay Keyboard', 'opopopop', NULL, '', 10, 1, 1, 1, 'available', NULL, 'opopopop', 16, 15, '2026-06-23 13:37:08', '2026-06-23 13:37:08'),
(109, 'Inplay Keyboard', 'kjkjkjk', NULL, '', 10, 1, 1, 1, 'available', NULL, 'kjkjkjk', 16, 15, '2026-06-23 13:37:08', '2026-06-23 13:37:08'),
(110, 'Inplay Keyboard', 'hjhjhj', NULL, '', 10, 1, 1, 1, 'available', NULL, 'hjhjhj', 16, 15, '2026-06-23 13:37:08', '2026-06-23 13:37:08'),
(111, 'Inplay Keyboard', 'hjhjhjgggg', NULL, '', 10, 1, 1, 1, 'available', NULL, 'hjhjhjgggg', 16, 15, '2026-06-23 13:37:08', '2026-06-23 13:37:08');

-- --------------------------------------------------------

--
-- Table structure for table `purchase_orders`
--

CREATE TABLE `purchase_orders` (
  `id` int(11) NOT NULL,
  `po_number` varchar(30) NOT NULL,
  `supplier_id` int(11) NOT NULL,
  `order_date` date NOT NULL,
  `expected_date` date DEFAULT NULL,
  `total_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `status` enum('pending','pending_receive','received','cancelled') NOT NULL DEFAULT 'pending',
  `notes` text DEFAULT NULL,
  `location_id` int(11) DEFAULT NULL,
  `created_by` varchar(150) DEFAULT NULL,
  `received_by` varchar(150) DEFAULT NULL,
  `received_date` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `purchase_orders`
--

INSERT INTO `purchase_orders` (`id`, `po_number`, `supplier_id`, `order_date`, `expected_date`, `total_amount`, `status`, `notes`, `location_id`, `created_by`, `received_by`, `received_date`, `created_at`, `updated_at`) VALUES
(10, 'PO-20260604-0001', 1, '2026-06-04', '2026-06-04', 1000.00, 'received', NULL, 1, 'Administrator', 'Administrator', '2026-06-04 16:44:10', '2026-06-04 16:43:44', '2026-06-04 16:44:10'),
(11, 'PO-20260605-0001', 1, '2026-06-05', '2026-06-05', 1250.00, 'received', NULL, 1, 'Administrator', 'Administrator', '2026-06-05 14:44:45', '2026-06-05 14:44:27', '2026-06-05 14:44:45'),
(12, 'PO-20260608-0001', 1, '2026-06-08', '2026-06-08', 30000.00, 'pending_receive', NULL, 1, 'Chowking', NULL, NULL, '2026-06-08 12:27:28', '2026-06-08 13:41:14'),
(13, 'PO-20260608-0002', 1, '2026-06-08', '2026-06-08', 10000.00, 'pending_receive', NULL, 1, 'Chowking', NULL, NULL, '2026-06-08 13:42:18', '2026-06-08 13:42:58'),
(14, 'PO-20260608-0003', 1, '2026-06-08', '2026-06-08', 9000.00, 'pending_receive', NULL, 1, 'Administrator', NULL, NULL, '2026-06-08 13:44:10', '2026-06-08 13:44:19'),
(15, 'PO-20260608-0004', 1, '2026-06-08', '2026-06-08', 1500.00, 'received', NULL, 2, 'Administrator', 'Administrator', '2026-06-10 16:17:50', '2026-06-08 13:47:29', '2026-06-10 16:17:50'),
(16, 'PO-20260611-0001', 1, '2026-06-11', '2026-07-17', 14000.00, 'pending_receive', NULL, 1, 'Guy Carl Batomalaque Rentuaya', NULL, NULL, '2026-06-11 14:45:04', '2026-06-11 14:45:56'),
(17, 'PO-20260617-0001', 1, '2026-06-17', '2026-06-17', 1500.00, 'received', NULL, 2, 'Zeno Sang', 'Administrator', '2026-06-17 10:11:27', '2026-06-17 10:10:21', '2026-06-17 10:11:27'),
(18, 'PO-20260618-0001', 1, '2026-06-18', '2026-06-30', 16000.00, 'pending', NULL, 1, 'guy danielo', NULL, NULL, '2026-06-18 11:49:37', '2026-06-18 11:49:37');

-- --------------------------------------------------------

--
-- Table structure for table `purchase_order_items`
--

CREATE TABLE `purchase_order_items` (
  `id` int(11) NOT NULL,
  `po_id` int(11) NOT NULL,
  `product_name` varchar(200) NOT NULL,
  `sku` varchar(100) DEFAULT NULL,
  `category_id` int(11) DEFAULT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `unit_price` decimal(12,2) NOT NULL DEFAULT 0.00,
  `total_price` decimal(12,2) NOT NULL DEFAULT 0.00,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `purchase_order_items`
--

INSERT INTO `purchase_order_items` (`id`, `po_id`, `product_name`, `sku`, `category_id`, `quantity`, `unit_price`, `total_price`, `created_at`) VALUES
(9, 10, 'Inplay Headset', NULL, 21, 5, 200.00, 1000.00, '2026-06-04 16:43:44'),
(10, 11, 'A4Tech', NULL, 14, 5, 250.00, 1250.00, '2026-06-05 14:44:27'),
(11, 12, 'Trendsonic', NULL, 15, 10, 3000.00, 30000.00, '2026-06-08 12:27:28'),
(12, 13, 'N Vision', NULL, 13, 5, 2000.00, 10000.00, '2026-06-08 13:42:19'),
(13, 14, 'Secure Comp', NULL, 22, 3, 3000.00, 9000.00, '2026-06-08 13:44:10'),
(14, 15, 'Inplay', NULL, 10, 5, 300.00, 1500.00, '2026-06-08 13:47:30'),
(15, 16, 'Inplay Keyboard', NULL, 10, 40, 350.00, 14000.00, '2026-06-11 14:45:04'),
(16, 17, 'Havit', NULL, NULL, 5, 300.00, 1500.00, '2026-06-17 10:10:21'),
(17, 18, 'A4Tech', NULL, 10, 20, 800.00, 16000.00, '2026-06-18 11:49:37');

-- --------------------------------------------------------

--
-- Table structure for table `recurring_requests`
--

CREATE TABLE `recurring_requests` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `employee_id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `location_id` int(11) DEFAULT NULL,
  `station` varchar(150) NOT NULL DEFAULT '',
  `priority` varchar(20) NOT NULL DEFAULT 'normal',
  `cadence` varchar(50) NOT NULL,
  `reason` text DEFAULT NULL,
  `last_run` datetime DEFAULT NULL,
  `next_run` datetime DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'active',
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `suppliers`
--

CREATE TABLE `suppliers` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL,
  `contact_name` varchar(150) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `suppliers`
--

INSERT INTO `suppliers` (`id`, `name`, `contact_name`, `email`, `phone`, `address`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Empire One', 'Raven Carl', 'carl@mail.com', '0912345678', 'SCC., Neg. Occ.', 'active', '2026-05-12 11:09:45', '2026-05-12 11:09:45');

-- --------------------------------------------------------

--
-- Table structure for table `team_structure`
--

CREATE TABLE `team_structure` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `employee_id` int(11) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `team_structure`
--

INSERT INTO `team_structure` (`id`, `user_id`, `employee_id`, `created_at`) VALUES
(1, 13, 5, '2026-06-20 09:47:54'),
(2, 13, 7, '2026-06-20 09:47:54'),
(3, 13, 3, '2026-06-20 09:47:54'),
(4, 7, 6, '2026-06-20 11:27:11'),
(5, 7, 4, '2026-06-20 11:27:11'),
(7, 7, 9, '2026-06-20 11:27:11'),
(8, 23, 8, '2026-06-22 14:17:26');

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `type` enum('IN','OUT') NOT NULL,
  `quantity` int(11) NOT NULL,
  `note` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `username` varchar(60) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','manager','staff','viewer') NOT NULL DEFAULT 'staff',
  `email` varchar(191) DEFAULT NULL,
  `contact_number` varchar(30) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `username`, `password`, `role`, `email`, `contact_number`, `created_at`) VALUES
(1, 'Administrator', 'admin', '$2y$12$FdA5C5NYevN7TSiifC33PuO3tJlBRzEgp66xinQyBOiizYvCtBBo6', 'admin', NULL, NULL, '2026-05-13 06:52:48'),
(3, 'Raven', 'raven', '$2y$12$Bq0LXagE.Xsx2kMTqNHoQ.UIHfgbzlsDxmda/SkROkJczt48sJ6XC', 'admin', NULL, NULL, '2026-05-14 05:00:59'),
(4, 'Zen P.', 'zen', '$2y$12$ZxqhYXWm8Mjx5HaCs43o0uSppEHxb0HTJYFOU9gvtj4SgxahFsWNW', 'staff', NULL, NULL, '2026-05-14 05:03:18'),
(5, 'Ven V', 'Vennn', '$2y$12$ZWmGjYgKhKjJkRLwRpo6fuwjzvdhbehg8mdc1ycMe2.2BV6FFOa32', 'viewer', NULL, NULL, '2026-05-19 04:30:31'),
(6, 'Carl V', 'carltzy', '$2y$12$v2Omp6kAZvuHb6FLdDkeVuMcfFG7jDJHLaOKq5TfmXctO/69XELgm', 'admin', NULL, NULL, '2026-06-02 07:04:29'),
(7, 'Gayo', 'gayo', '$2y$12$T6L6b59Tc0dd5OZlLMAED.Vq3UMcyYLqlC5aPMuf0I5Xjmxgs9Cwi', 'viewer', NULL, NULL, '2026-06-05 00:52:05'),
(8, 'Chowking', 'chowk', '$2y$12$IHuvEkz24Bu/GdDaunAReO9AOBkXYVlJWIf3WmxPz1CSqh/BgAJ9S', 'staff', NULL, NULL, '2026-06-05 00:52:32'),
(9, 'Zen Angelo Palay', 'zenzen', '$2y$12$bsPdLk4v2SeklATADcvPiezLmi8lee4tXUz7nZ.yJVp8Pqn.zkZUa', 'viewer', NULL, NULL, '2026-06-05 05:05:38'),
(10, 'Zen Angelo Palay', 'zenstaff', '$2y$12$WXE41KE.cq8M4qATJ87y9.1QRduXV9LWJ79FbFjDBXIgwIyPsrdgO', 'staff', NULL, NULL, '2026-06-05 05:11:20'),
(11, 'Raven Ompar', 'ven', '$2y$12$ANcfAkj7vMNIx/gQmpPot.nsrA69G3BCCNidMLLFUEKmqWUsouFz.', 'staff', NULL, NULL, '2026-06-10 04:32:14'),
(12, 'GayaxPalabs', 'gayax', '$2y$12$Yv3A.hCDtGZYgiDJpssJte1NVA.ATnhFy1jo0l5pWYj0g5eNP1y96', 'staff', NULL, NULL, '2026-06-11 00:54:22'),
(13, 'Zeno Sang', 'zeno', '$2y$12$a9p5crxSMBeN/c7sXOJMROpDVqh/nLhFdK9BsrXYdwvK5vPy5xrIW', 'viewer', NULL, NULL, '2026-06-11 03:32:59'),
(14, 'Zen Angelo Palay', 'zenadmin', '$2y$12$kAjRgYRuhU4f87GWvptU7e3yOi221kpCQhRFZk3iAwbc0lQN7rWD.', 'viewer', NULL, NULL, '2026-06-11 06:40:27'),
(15, 'Guy Carl Batomalaque Rentuaya', 'guyadmin', '$2y$12$nJThXrcoplk0vIKkBJ4pW.LNZK6mHEO4EELOThQuaXt54N00ljO1i', 'admin', NULL, NULL, '2026-06-11 06:41:32'),
(16, 'Juan Dela Cruz', 'juan', '$2y$12$gFg8xAcHv7JhYU7VZmZk1.Q9xOBVp8Wtlfto8V6Z1nXUdwECOPMeu', 'staff', NULL, NULL, '2026-06-11 06:51:08'),
(20, 'Ompar Kah', 'ompar', '$2y$12$OvVUVy4GF1JuQ4u3XJ6lUO7uj/B4zI.qtwQIGxXAY.EEWMdQrsXNW', 'viewer', NULL, NULL, '2026-06-17 06:13:01'),
(21, 'Bembem', 'bembem', '$2y$12$6eXuvnJ8ZAXn20jtocSI7eixM1.MRJlogbdsIDDt/MuZJFuclwwLa', 'manager', NULL, NULL, '2026-06-18 02:58:09'),
(22, 'guy dan', 'guystaff', '$2y$12$vtHRpVewzH5kVqQVetHHTemuaISvKjaTR7zLArs4O1CEIpYGFtVt6', 'staff', NULL, NULL, '2026-06-18 03:28:54'),
(23, 'guy daniel', 'guysv', '$2y$12$1Xd3nutDTVYuYhMZMcBpFeDF4PsJQKR1YbD0MxSLylvVNzVlOUBDO', 'viewer', NULL, NULL, '2026-06-18 03:29:18'),
(24, 'guy danielo', 'guymanager', '$2y$12$nAj/MuQpqE02oxGhV7ZAGOuBPNhgdVUWcPzQd7pGkMGaQCgWu94Ia', 'manager', NULL, NULL, '2026-06-18 03:29:38'),
(25, 'Gadwhen Dollente', 'gadwhen', '$2y$12$6z8yhq/vBRPMmKA5d8ZV2eQMW7f2/A5xLwroAW8R.IDyejs8DsENK', 'staff', 'gadwhen@mail.com', '0945678909876', '2026-06-23 03:02:22');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `approval_requests`
--
ALTER TABLE `approval_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_resource_type` (`resource_type`),
  ADD KEY `idx_requested_by` (`requested_by`),
  ADD KEY `idx_created_at` (`created_at`);

--
-- Indexes for table `assignments`
--
ALTER TABLE `assignments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_product_id` (`product_id`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_due_back` (`due_back`),
  ADD KEY `fk_assign_location` (`location_id`);

--
-- Indexes for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_action` (`action`),
  ADD KEY `idx_entity` (`entity_type`),
  ADD KEY `idx_created` (`created_at`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`),
  ADD KEY `parent_id` (`parent_id`);

--
-- Indexes for table `damages`
--
ALTER TABLE `damages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_id` (`product_id`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `fk_damage_location` (`location_id`);

--
-- Indexes for table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_station` (`station`),
  ADD KEY `idx_seat_number` (`seat_number`),
  ADD KEY `idx_location_id` (`location_id`);

--
-- Indexes for table `locations`
--
ALTER TABLE `locations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_for_role` (`for_role`),
  ADD KEY `idx_for_user_id` (`for_user_id`),
  ADD KEY `idx_is_read` (`is_read`),
  ADD KEY `idx_created_at` (`created_at`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `sku` (`sku`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `supplier_id` (`supplier_id`),
  ADD KEY `fk_product_location` (`location_id`);

--
-- Indexes for table `purchase_orders`
--
ALTER TABLE `purchase_orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `po_number` (`po_number`),
  ADD KEY `supplier_id` (`supplier_id`),
  ADD KEY `fk_po_location` (`location_id`);

--
-- Indexes for table `purchase_order_items`
--
ALTER TABLE `purchase_order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `po_id` (`po_id`);

--
-- Indexes for table `recurring_requests`
--
ALTER TABLE `recurring_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_next_run` (`next_run`),
  ADD KEY `idx_status` (`status`);

--
-- Indexes for table `suppliers`
--
ALTER TABLE `suppliers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `team_structure`
--
ALTER TABLE `team_structure`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_user_emp` (`user_id`,`employee_id`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_employee_id` (`employee_id`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `approval_requests`
--
ALTER TABLE `approval_requests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=58;

--
-- AUTO_INCREMENT for table `assignments`
--
ALTER TABLE `assignments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=55;

--
-- AUTO_INCREMENT for table `audit_logs`
--
ALTER TABLE `audit_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=258;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `damages`
--
ALTER TABLE `damages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `employees`
--
ALTER TABLE `employees`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `locations`
--
ALTER TABLE `locations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=107;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=112;

--
-- AUTO_INCREMENT for table `purchase_orders`
--
ALTER TABLE `purchase_orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `purchase_order_items`
--
ALTER TABLE `purchase_order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `recurring_requests`
--
ALTER TABLE `recurring_requests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `suppliers`
--
ALTER TABLE `suppliers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `team_structure`
--
ALTER TABLE `team_structure`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `assignments`
--
ALTER TABLE `assignments`
  ADD CONSTRAINT `fk_assign_location` FOREIGN KEY (`location_id`) REFERENCES `locations` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_assign_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `categories`
--
ALTER TABLE `categories`
  ADD CONSTRAINT `categories_ibfk_1` FOREIGN KEY (`parent_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `damages`
--
ALTER TABLE `damages`
  ADD CONSTRAINT `damages_ibfk_2` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `damages_product_fk` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_damage_location` FOREIGN KEY (`location_id`) REFERENCES `locations` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `fk_product_location` FOREIGN KEY (`location_id`) REFERENCES `locations` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `products_ibfk_2` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `purchase_orders`
--
ALTER TABLE `purchase_orders`
  ADD CONSTRAINT `fk_po_location` FOREIGN KEY (`location_id`) REFERENCES `locations` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_po_supplier` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `purchase_order_items`
--
ALTER TABLE `purchase_order_items`
  ADD CONSTRAINT `fk_poi_po` FOREIGN KEY (`po_id`) REFERENCES `purchase_orders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `transactions_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
