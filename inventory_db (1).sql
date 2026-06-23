-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 28, 2026 at 02:18 AM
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
-- Database: `inventory_db`
--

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
  `status` enum('active','returned') NOT NULL DEFAULT 'active',
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `assignments`
--

INSERT INTO `assignments` (`id`, `product_id`, `assignee_name`, `assigned_by`, `assigned_at`, `due_back`, `returned_at`, `notes`, `status`, `created_at`, `updated_at`) VALUES
(5, 5, 'Craig Dylan', 'Raven', '2026-05-15 04:42:24', '2026-05-31', '2026-05-26 10:29:13', 'Station: WEBY', 'returned', '2026-05-15 10:42:24', '2026-05-26 10:29:13'),
(19, 27, 'Maria Clara', 'Administrator', '2026-05-26 04:30:31', NULL, NULL, 'Station: Station 5', 'active', '2026-05-26 10:30:31', '2026-05-26 10:30:31');

-- --------------------------------------------------------

--
-- Table structure for table `audit_logs`
--

CREATE TABLE `audit_logs` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `user_name` varchar(150) NOT NULL DEFAULT 'System',
  `action` enum('created','updated','deleted','assigned','returned','imported','received','disposed','reported') NOT NULL,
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
(48, 1, 'Administrator', 'updated', 'Asset', 27, 'RJ45', 'Damage resolved', NULL, '2026-05-26 12:23:52');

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
(10, NULL, 'Peripherals', 'e.g (Keyboard, Mouse, Webcam, Headset, etc.)', '2026-05-12 15:24:08', '2026-05-13 10:27:12'),
(13, NULL, 'Monitors', 'A monitor is an output device that displays visual information such as text, images, and videos from a computer.', '2026-05-13 10:29:20', '2026-05-22 13:21:12'),
(14, NULL, 'Devices', 'A device is a tool or electronic equipment designed to perform a specific function or task.', '2026-05-13 10:30:19', '2026-05-22 13:16:17'),
(15, NULL, 'System Units', 'A system unit is the main computer case that contains the essential internal components that process data and run programs.', '2026-05-13 10:31:23', '2026-05-22 13:20:23'),
(16, NULL, 'Parts and Accessories', 'e.g (Ethernet cables, HDMI/Display cables, Adapters, etc.)', '2026-05-13 10:34:15', '2026-05-22 13:21:34'),
(20, NULL, 'Other Assets', 'Additional resources or items of value owned by a person or organization that are not classified under main asset categories like cash, inventory, or equipment.', '2026-05-22 13:22:21', '2026-05-22 13:22:21');

-- --------------------------------------------------------

--
-- Table structure for table `damages`
--

CREATE TABLE `damages` (
  `id` int(11) NOT NULL,
  `product_id` int(11) DEFAULT NULL,
  `category_id` int(11) DEFAULT NULL,
  `reported_by` varchar(150) NOT NULL,
  `issue` text NOT NULL,
  `status` enum('damaged','resolved','disposed','donated') NOT NULL DEFAULT 'damaged',
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `disposed_at` datetime DEFAULT NULL,
  `disposal_reason` text DEFAULT NULL,
  `donated_to` varchar(255) DEFAULT NULL,
  `donated_at` datetime DEFAULT NULL,
  `product_name_cache` varchar(255) DEFAULT NULL,
  `product_sku_cache` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `damages`
--

INSERT INTO `damages` (`id`, `product_id`, `category_id`, `reported_by`, `issue`, `status`, `created_at`, `updated_at`, `disposed_at`, `disposal_reason`, `donated_to`, `donated_at`, `product_name_cache`, `product_sku_cache`) VALUES
(6, 27, 14, 'Raven', 'yes', 'resolved', '2026-05-22 13:23:10', '2026-05-26 12:23:52', NULL, '', '', NULL, 'RJ45', 'SSS2232323'),
(9, 18, 10, 'wqsx', 'sxqsx', 'disposed', '2026-05-22 16:50:04', '2026-05-22 16:50:04', NULL, NULL, NULL, NULL, 'The Best Headset', '5555555'),
(11, 5, 13, 'Administrator', '[Damaged] oo', 'damaged', '2026-05-26 09:47:47', '2026-05-26 10:11:34', NULL, NULL, NULL, NULL, 'Laptop', 'SS3452G6'),
(12, 27, 14, 'Administrator', '[Damaged] asd', 'resolved', '2026-05-26 10:30:42', '2026-05-26 12:22:47', NULL, '', '', NULL, 'RJ45', 'SSS2232323'),
(13, NULL, 13, 'Administrator', '[Disposed] asdasd', 'disposed', '2026-05-26 10:30:57', '2026-05-26 10:30:57', '2026-05-26 04:30:57', 'asdasd', NULL, NULL, 'Monitor', 'HRSHHD6468'),
(14, NULL, 10, 'Administrator', '[Disposed] asdasd', 'disposed', '2026-05-26 10:31:30', '2026-05-26 10:31:30', '2026-05-26 04:31:30', 'asdasd', NULL, NULL, 'The Best Headset', '05'),
(15, NULL, 10, 'Administrator', '[For Donation] asdasd', 'donated', '2026-05-26 10:32:11', '2026-05-26 10:32:11', NULL, NULL, 'Reported via Assignees', '2026-05-26 04:32:11', 'The Best Headset', '06');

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
  `quantity` int(11) NOT NULL DEFAULT 0,
  `asset_status` enum('available','assigned','checked_out','under_repair') NOT NULL DEFAULT 'available',
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `image_path` varchar(255) DEFAULT NULL,
  `serial_number` varchar(150) DEFAULT NULL,
  `po_id` int(11) DEFAULT NULL,
  `po_item_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `sku`, `brand_model`, `description`, `category_id`, `supplier_id`, `quantity`, `asset_status`, `created_at`, `updated_at`, `image_path`, `serial_number`, `po_id`, `po_item_id`) VALUES
(5, 'Laptop', 'SS3452G6', 'Huawei', '', 13, NULL, 0, 'available', '2026-05-13 11:29:39', '2026-05-26 10:29:13', NULL, NULL, NULL, NULL),
(6, 'Table', 'SFGS3434G', 'Lamisa', '', NULL, NULL, 0, 'available', '2026-05-13 15:16:18', '2026-05-15 10:54:12', NULL, NULL, NULL, NULL),
(15, 'Mouse FanTech', 'PO-2-6a0bb6513ca94', NULL, '', NULL, 1, 10, 'available', '2026-05-19 09:01:05', '2026-05-19 09:01:05', NULL, NULL, NULL, NULL),
(18, 'The Best Headset', '5555555', 'The Best', '', 10, 1, 1, 'available', '2026-05-19 10:18:16', '2026-05-26 10:15:15', NULL, '03', 3, 2),
(22, 'The Best Headset', '07', 'The Best', '', 10, 1, 1, 'available', '2026-05-19 10:18:16', '2026-05-19 10:49:46', NULL, '07', 3, 2),
(23, 'The Best Headset', '08', 'The Best', '', 10, 1, 1, 'available', '2026-05-19 10:18:16', '2026-05-19 10:49:46', NULL, '08', 3, 2),
(24, 'The Best Headset', '09', 'The Best', '', 10, 1, 1, 'available', '2026-05-19 10:18:16', '2026-05-19 10:49:47', NULL, '09', 3, 2),
(25, 'The Best Headset', '10', 'The Best', '', 10, 1, 1, 'available', '2026-05-19 10:18:16', '2026-05-19 10:49:47', NULL, '10', 3, 2),
(27, 'RJ45', 'SSS2232323', 'Comlink', '', 14, NULL, 1, 'available', '2026-05-19 15:53:29', '2026-05-26 12:22:47', NULL, NULL, NULL, NULL),
(28, 'saasasassas', 'sss2222', 'ahahaha', 'Office laptop', 13, 1, 1, 'available', '2026-05-20 15:35:49', '2026-05-20 15:35:49', NULL, 'sss2222', NULL, NULL);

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
  `created_by` varchar(150) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `received_by` varchar(150) DEFAULT NULL,
  `received_date` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `purchase_orders`
--

INSERT INTO `purchase_orders` (`id`, `po_number`, `supplier_id`, `order_date`, `expected_date`, `total_amount`, `status`, `notes`, `created_by`, `created_at`, `updated_at`, `received_by`, `received_date`) VALUES
(1, 'PO-20260518-0001', 1, '2026-05-18', '2027-02-23', 10000.00, 'received', NULL, 'Raven', '2026-05-18 09:11:45', '2026-05-18 10:27:24', 'Raven', '2026-05-18 10:27:24'),
(2, 'PO-20260519-0001', 1, '2026-05-19', '2026-05-19', 2000.00, 'received', NULL, 'Administrator', '2026-05-19 09:00:44', '2026-05-19 09:01:05', 'Administrator', '2026-05-19 09:01:05'),
(3, 'PO-20260519-0002', 1, '2026-05-19', NULL, 2000.00, 'received', NULL, 'Administrator', '2026-05-19 09:19:05', '2026-05-19 10:18:16', 'Administrator', '2026-05-19 10:18:16');

-- --------------------------------------------------------

--
-- Table structure for table `purchase_order_items`
--

CREATE TABLE `purchase_order_items` (
  `id` int(11) NOT NULL,
  `po_id` int(11) NOT NULL,
  `product_name` varchar(200) NOT NULL,
  `sku` varchar(100) DEFAULT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `unit_price` decimal(12,2) NOT NULL DEFAULT 0.00,
  `total_price` decimal(12,2) NOT NULL DEFAULT 0.00,
  `created_at` datetime DEFAULT current_timestamp(),
  `category_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `purchase_order_items`
--

INSERT INTO `purchase_order_items` (`id`, `po_id`, `product_name`, `sku`, `quantity`, `unit_price`, `total_price`, `created_at`, `category_id`) VALUES
(1, 2, 'Mouse FanTech', NULL, 10, 200.00, 2000.00, '2026-05-19 09:00:44', NULL),
(2, 3, 'The Best Headset', NULL, 10, 200.00, 2000.00, '2026-05-19 09:19:05', NULL);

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
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `status` enum('active','inactive') NOT NULL DEFAULT 'active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `suppliers`
--

INSERT INTO `suppliers` (`id`, `name`, `contact_name`, `email`, `phone`, `address`, `created_at`, `updated_at`, `status`) VALUES
(1, 'Empire One', 'Raven Carl', 'carl@mail.com', '0912345678', 'SCC., Neg. Occ.', '2026-05-12 11:09:45', '2026-05-12 11:09:45', 'active');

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
  `role` enum('admin','staff','viewer') NOT NULL DEFAULT 'staff',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `username`, `password`, `role`, `created_at`) VALUES
(1, 'Administrator', 'admin', '$2y$12$FdA5C5NYevN7TSiifC33PuO3tJlBRzEgp66xinQyBOiizYvCtBBo6', 'admin', '2026-05-13 06:52:48'),
(3, 'Raven', 'raven', '$2y$12$Bq0LXagE.Xsx2kMTqNHoQ.UIHfgbzlsDxmda/SkROkJczt48sJ6XC', 'admin', '2026-05-14 05:00:59'),
(4, 'Zen P.', 'zen', '$2y$12$ZxqhYXWm8Mjx5HaCs43o0uSppEHxb0HTJYFOU9gvtj4SgxahFsWNW', 'staff', '2026-05-14 05:03:18'),
(5, 'Ven V', 'Vennn', '$2y$12$ZWmGjYgKhKjJkRLwRpo6fuwjzvdhbehg8mdc1ycMe2.2BV6FFOa32', 'viewer', '2026-05-19 04:30:31');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `assignments`
--
ALTER TABLE `assignments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_product_id` (`product_id`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_due_back` (`due_back`);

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
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `sku` (`sku`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `supplier_id` (`supplier_id`);

--
-- Indexes for table `purchase_orders`
--
ALTER TABLE `purchase_orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `po_number` (`po_number`),
  ADD KEY `supplier_id` (`supplier_id`);

--
-- Indexes for table `purchase_order_items`
--
ALTER TABLE `purchase_order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `po_id` (`po_id`);

--
-- Indexes for table `suppliers`
--
ALTER TABLE `suppliers`
  ADD PRIMARY KEY (`id`);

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
-- AUTO_INCREMENT for table `assignments`
--
ALTER TABLE `assignments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `audit_logs`
--
ALTER TABLE `audit_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `damages`
--
ALTER TABLE `damages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `purchase_orders`
--
ALTER TABLE `purchase_orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `purchase_order_items`
--
ALTER TABLE `purchase_order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `suppliers`
--
ALTER TABLE `suppliers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `assignments`
--
ALTER TABLE `assignments`
  ADD CONSTRAINT `fk_assign_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `categories`
--
ALTER TABLE `categories`
  ADD CONSTRAINT `categories_ibfk_1` FOREIGN KEY (`parent_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `categories_ibfk_2` FOREIGN KEY (`parent_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `categories_ibfk_3` FOREIGN KEY (`parent_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `damages`
--
ALTER TABLE `damages`
  ADD CONSTRAINT `damages_ibfk_2` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `damages_product_fk` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `products_ibfk_2` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `purchase_orders`
--
ALTER TABLE `purchase_orders`
  ADD CONSTRAINT `purchase_orders_ibfk_1` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `purchase_order_items`
--
ALTER TABLE `purchase_order_items`
  ADD CONSTRAINT `purchase_order_items_ibfk_1` FOREIGN KEY (`po_id`) REFERENCES `purchase_orders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `transactions_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
