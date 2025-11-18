-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 18, 2025 at 04:16 AM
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
-- Database: `the_brew_cafe`
--

-- --------------------------------------------------------

--
-- Table structure for table `archived_ingredients`
--

CREATE TABLE `archived_ingredients` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `unit` varchar(50) NOT NULL,
  `stock_quantity` decimal(10,2) NOT NULL,
  `minimum_threshold` decimal(10,2) NOT NULL,
  `category` varchar(100) NOT NULL,
  `date_archived` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `archived_items`
--

CREATE TABLE `archived_items` (
  `id` int(11) NOT NULL,
  `product_id` int(11) DEFAULT NULL,
  `deleted_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `archived_materials`
--

CREATE TABLE `archived_materials` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `category` varchar(100) NOT NULL,
  `stock_quantity` decimal(10,2) NOT NULL DEFAULT 0.00,
  `minimum_threshold` decimal(10,2) NOT NULL DEFAULT 0.00,
  `date_archived` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `archived_products`
--

CREATE TABLE `archived_products` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `category` enum('Coffee','Hot & Cold Coffee Based','Matcha Series','Non-Coffee','Iced Blended','Refreshers','Cakes & Pastries','Starters') NOT NULL,
  `price` double NOT NULL,
  `date_archived` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ingredients`
--

CREATE TABLE `ingredients` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `unit` varchar(50) NOT NULL,
  `stock_quantity` decimal(10,2) NOT NULL DEFAULT 0.00,
  `minimum_threshold` decimal(10,2) NOT NULL DEFAULT 0.00,
  `category` enum('Core Ingredients','Dairy & Alternatives','Flavoring & Sweeteners','Food Items') NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ingredients`
--

INSERT INTO `ingredients` (`id`, `name`, `unit`, `stock_quantity`, `minimum_threshold`, `category`, `created_at`) VALUES
(13, 'Milk', 'L', 20.00, 10.00, 'Dairy & Alternatives', '2025-09-28 03:49:32'),
(16, 'Espresso', 'ml', 1300.00, 500.00, 'Core Ingredients', '2025-09-30 16:00:33'),
(17, 'Chocolate syrup', 'ml', 2000.00, 500.00, 'Flavoring & Sweeteners', '2025-09-30 16:01:42'),
(19, 'Milk foam', 'ml', 3500.00, 500.00, 'Dairy & Alternatives', '2025-09-30 16:10:45'),
(20, 'Whipping cream', 'g', 1000.00, 500.00, 'Dairy & Alternatives', '2025-09-30 16:11:21'),
(21, 'Sugar', 'g', 3500.00, 500.00, 'Flavoring & Sweeteners', '2025-09-30 16:11:48'),
(22, 'Brown sugar syrup', 'ml', 2000.00, 500.00, 'Flavoring & Sweeteners', '2025-09-30 16:12:10'),
(23, 'Sugar syrup', 'ml', 2000.00, 500.00, 'Flavoring & Sweeteners', '2025-09-30 16:12:30'),
(24, 'Honey syrup', 'ml', 2000.00, 500.00, 'Flavoring & Sweeteners', '2025-09-30 16:12:45'),
(25, 'Cinnamon syrup', 'ml', 2500.00, 500.00, 'Flavoring & Sweeteners', '2025-09-30 16:13:11'),
(26, 'Hazelnut syrup', 'ml', 2500.00, 500.00, 'Flavoring & Sweeteners', '2025-09-30 16:14:43'),
(27, 'Toffee syrup', 'ml', 2500.00, 500.00, 'Flavoring & Sweeteners', '2025-09-30 16:15:03'),
(28, 'Caramel syrup', 'ml', 2500.00, 500.00, 'Flavoring & Sweeteners', '2025-09-30 16:15:33'),
(29, 'Mint syrup', 'ml', 2500.00, 500.00, 'Flavoring & Sweeteners', '2025-09-30 16:15:44'),
(30, 'Chocolate sauce', 'ml', 2500.00, 500.00, 'Flavoring & Sweeteners', '2025-09-30 16:16:14'),
(31, 'Strawberry sauce', 'ml', 2500.00, 500.00, 'Flavoring & Sweeteners', '2025-09-30 16:16:29'),
(32, 'Matcha powder', 'g', 3000.00, 500.00, 'Flavoring & Sweeteners', '2025-09-30 16:16:50'),
(33, 'Cinnamon powder', 'g', 2500.00, 500.00, 'Flavoring & Sweeteners', '2025-09-30 16:17:22'),
(34, 'Himalayan salt', 'g', 2500.00, 500.00, 'Flavoring & Sweeteners', '2025-09-30 16:17:32'),
(35, 'Frappe powder', 'g', 2500.00, 500.00, 'Flavoring & Sweeteners', '2025-09-30 16:17:46'),
(36, 'Chocolate chips', 'g', 2500.00, 500.00, 'Flavoring & Sweeteners', '2025-09-30 16:17:57'),
(40, 'Coffee Beans', 'kg', 130.00, 10.00, 'Core Ingredients', '2025-11-10 10:20:54'),
(41, 'Orange juice', 'L', 53.00, 1.00, 'Core Ingredients', '2025-11-10 10:20:55'),
(42, 'Ice', 'g', 3600.00, 50.00, 'Food Items', '2025-11-18 01:56:54'),
(43, 'Water', 'ml', 8100.00, 1000.00, 'Food Items', '2025-11-18 01:57:28');

-- --------------------------------------------------------

--
-- Table structure for table `inventory_log`
--

CREATE TABLE `inventory_log` (
  `id` int(11) NOT NULL,
  `item_type` enum('ingredient','material') NOT NULL,
  `item_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `quantity_used` decimal(10,2) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `inventory_log`
--

INSERT INTO `inventory_log` (`id`, `item_type`, `item_id`, `product_id`, `order_id`, `quantity_used`, `created_at`) VALUES
(1, 'ingredient', 16, 88, 50, 300.00, '2025-11-18 10:53:51'),
(2, 'ingredient', 42, 88, 50, 300.00, '2025-11-18 10:53:51'),
(3, 'ingredient', 43, 88, 50, 300.00, '2025-11-18 10:53:51'),
(4, 'material', 17, 88, 50, 3.00, '2025-11-18 10:53:51'),
(5, 'material', 15, 88, 50, 3.00, '2025-11-18 10:53:51');

-- --------------------------------------------------------

--
-- Table structure for table `materials`
--

CREATE TABLE `materials` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `category` enum('Cups & Lids','Drink Accessories','Takeout Food Packaging') NOT NULL,
  `stock_quantity` decimal(10,2) NOT NULL DEFAULT 0.00,
  `minumum_threshold` decimal(10,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `minimum_threshold` decimal(10,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `materials`
--

INSERT INTO `materials` (`id`, `name`, `category`, `stock_quantity`, `minumum_threshold`, `created_at`, `minimum_threshold`) VALUES
(15, 'Straws', 'Drink Accessories', 84.00, 0.00, '2025-11-10 10:06:58', 45.00),
(16, 'Hot cups', 'Cups & Lids', 100.00, 0.00, '2025-11-10 10:21:07', 45.00),
(17, 'Cold cups', 'Cups & Lids', 84.00, 0.00, '2025-11-18 01:56:02', 50.00);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `order_date` datetime DEFAULT current_timestamp(),
  `status` varchar(20) DEFAULT 'Completed',
  `customer_name` varchar(100) DEFAULT NULL,
  `discount_type` varchar(10) DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `total_amount`, `order_date`, `status`, `customer_name`, `discount_type`) VALUES
(1, 120.00, '2025-07-17 12:00:20', 'Cancelled', NULL, ''),
(2, 445.00, '2025-07-17 12:01:02', 'Cancelled', NULL, ''),
(3, 95.00, '2025-07-17 12:02:22', 'Cancelled', NULL, ''),
(4, 95.00, '2025-07-17 12:16:27', 'Cancelled', NULL, ''),
(5, 95.00, '2025-07-17 12:19:49', 'Cancelled', NULL, ''),
(6, 120.00, '2025-07-17 12:19:53', 'Cancelled', NULL, ''),
(7, 95.00, '2025-07-17 12:32:02', 'Cancelled', NULL, ''),
(8, 275.00, '2025-07-17 13:08:34', 'Cancelled', NULL, ''),
(9, 95.00, '2025-07-17 13:09:28', 'Cancelled', NULL, ''),
(10, 95.00, '2025-07-17 13:35:28', 'Cancelled', '', ''),
(11, 360.00, '2025-07-17 13:35:57', 'Cancelled', '', ''),
(12, 275.00, '2025-07-17 13:39:37', 'Cancelled', 'gene marc', ''),
(13, 95.00, '2025-07-17 13:46:19', 'Cancelled', 'gene', ''),
(14, 95.00, '2025-07-17 13:47:50', 'Cancelled', 'gene', ''),
(15, 180.00, '2025-07-17 13:48:42', 'Cancelled', 'geneee', ''),
(16, 95.00, '2025-07-17 13:55:35', 'Cancelled', 'genee mr', ''),
(17, 275.00, '2025-07-17 14:06:14', 'Cancelled', 'mr j', ''),
(18, 275.00, '2025-07-17 14:11:44', 'Cancelled', 'Jakjak', ''),
(19, 190.00, '2025-07-17 14:13:15', 'Cancelled', 'gg', ''),
(20, 190.00, '2025-07-17 14:13:48', 'Cancelled', 'hehe', ''),
(21, 180.00, '2025-07-17 14:17:12', 'Cancelled', 'she', ''),
(22, 550.00, '2025-07-17 14:32:10', 'Cancelled', 'gene marc llagas', ''),
(23, 1611.00, '2025-07-17 14:36:12', 'Cancelled', 'Mr. Gene Marc Llagas', ''),
(24, 834.00, '2025-07-17 14:45:42', 'Cancelled', 'Mr. Gene Marc Llagas', ''),
(25, 798.00, '2025-07-17 14:56:44', 'Cancelled', 'Mr. Gene Marc Llagas', ''),
(26, 578.00, '2025-07-22 10:50:21', 'Completed', 'Ma\'am Rosiell', ''),
(27, 736.00, '2025-08-09 12:17:03', 'Completed', 'Chris Allen Llagas', ''),
(28, 1905.00, '2025-08-09 12:38:14', 'Completed', 'Allenboy', ''),
(29, 375.00, '2025-08-10 22:55:00', 'Completed', 'gene', ''),
(30, 665.00, '2025-08-18 10:42:16', 'Completed', 'Gene', ''),
(31, 95.00, '2025-08-18 10:54:32', 'Completed', 'G', ''),
(32, 285.00, '2025-08-18 10:57:38', 'Completed', 'gene', ''),
(33, 630.00, '2025-08-18 11:22:02', 'Completed', 'Shailyn', ''),
(34, 450.00, '2025-09-28 11:50:25', 'Completed', 'koy', ''),
(35, 175.00, '2025-09-28 12:36:32', 'Completed', 'gg', ''),
(36, 370.00, '2025-09-28 12:39:16', 'Completed', 'swsw', ''),
(37, 1360.00, '2025-09-29 00:33:34', 'Completed', 'Gene Marc', ''),
(38, 75.00, '2025-11-10 16:41:02', 'Completed', 'gene', ''),
(39, 436.00, '2025-11-10 17:02:00', 'Completed', 'lola nid', 'senior'),
(40, 2255.00, '2025-11-10 17:09:06', 'Completed', 'Gene Marc B. Llagas', ''),
(41, 60.00, '2025-11-10 17:56:01', 'Completed', 'gg', 'senior'),
(42, 225.00, '2025-11-18 10:04:34', 'Completed', 'Gene Marc', ''),
(43, 225.00, '2025-11-18 10:04:37', 'Completed', 'Gene Marc', ''),
(44, 225.00, '2025-11-18 10:16:06', 'Completed', 'Gene Marc', ''),
(45, 300.00, '2025-11-18 10:27:23', 'Completed', 'Gene Again', ''),
(46, 300.00, '2025-11-18 10:30:27', 'Completed', 'Gene Again', ''),
(47, 300.00, '2025-11-18 10:31:31', 'Completed', 'Gene Again', ''),
(48, 225.00, '2025-11-18 10:33:09', 'Completed', 'gagas', ''),
(49, 450.00, '2025-11-18 10:50:06', 'Completed', 'Hina', ''),
(50, 225.00, '2025-11-18 10:53:51', 'Completed', 'Hey', '');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `quantity`, `price`) VALUES
(1, 1, 22, 1, 120.00),
(2, 2, 24, 1, 95.00),
(3, 2, 23, 1, 95.00),
(4, 2, 25, 3, 85.00),
(5, 3, 17, 1, 95.00),
(6, 4, 24, 1, 95.00),
(7, 5, 17, 1, 95.00),
(8, 6, 22, 1, 120.00),
(9, 7, 17, 1, 95.00),
(10, 8, 38, 1, 95.00),
(11, 8, 40, 1, 95.00),
(12, 8, 39, 1, 85.00),
(13, 9, 38, 1, 95.00),
(14, 10, 38, 1, 95.00),
(15, 11, 39, 2, 85.00),
(16, 11, 40, 2, 95.00),
(17, 12, 38, 1, 95.00),
(18, 12, 40, 1, 95.00),
(19, 12, 39, 1, 85.00),
(20, 13, 42, 1, 95.00),
(21, 14, 42, 1, 95.00),
(22, 15, 39, 1, 85.00),
(23, 15, 40, 1, 95.00),
(24, 16, 42, 1, 95.00),
(25, 17, 42, 1, 95.00),
(26, 17, 40, 1, 95.00),
(27, 17, 39, 1, 85.00),
(28, 18, 39, 1, 85.00),
(29, 18, 40, 1, 95.00),
(30, 18, 42, 1, 95.00),
(31, 19, 42, 1, 95.00),
(32, 19, 40, 1, 95.00),
(33, 20, 42, 1, 95.00),
(34, 20, 40, 1, 95.00),
(35, 21, 40, 1, 95.00),
(36, 21, 39, 1, 85.00),
(37, 22, 42, 1, 95.00),
(38, 22, 40, 3, 95.00),
(39, 22, 39, 2, 85.00),
(40, 23, 42, 2, 95.00),
(41, 23, 43, 3, 120.00),
(42, 23, 44, 1, 95.00),
(43, 23, 47, 2, 99.00),
(44, 23, 48, 2, 99.00),
(45, 23, 40, 1, 95.00),
(46, 23, 46, 2, 60.00),
(47, 23, 39, 3, 85.00),
(48, 23, 45, 2, 50.00),
(49, 24, 42, 1, 95.00),
(50, 24, 48, 2, 99.00),
(51, 24, 39, 1, 85.00),
(52, 24, 46, 1, 60.00),
(53, 24, 47, 4, 99.00),
(54, 25, 50, 1, 95.00),
(55, 25, 43, 1, 120.00),
(56, 25, 44, 1, 95.00),
(57, 25, 47, 1, 99.00),
(58, 25, 48, 1, 99.00),
(59, 25, 40, 1, 95.00),
(60, 25, 49, 1, 60.00),
(61, 25, 51, 1, 85.00),
(62, 25, 45, 1, 50.00),
(63, 26, 44, 4, 95.00),
(64, 26, 47, 2, 99.00),
(65, 27, 55, 2, 120.00),
(66, 27, 47, 2, 99.00),
(67, 27, 58, 2, 99.00),
(68, 27, 45, 2, 50.00),
(69, 28, 47, 2, 99.00),
(70, 28, 58, 3, 99.00),
(71, 28, 40, 3, 95.00),
(72, 28, 45, 3, 50.00),
(73, 28, 56, 3, 85.00),
(74, 28, 49, 2, 60.00),
(75, 28, 44, 1, 120.00),
(76, 28, 57, 1, 120.00),
(77, 28, 50, 1, 120.00),
(78, 28, 55, 1, 120.00),
(79, 28, 52, 1, 120.00),
(80, 29, 67, 5, 75.00),
(81, 30, 1, 1, 75.00),
(82, 30, 3, 1, 95.00),
(83, 30, 2, 3, 165.00),
(84, 31, 6, 1, 95.00),
(85, 32, 6, 3, 95.00),
(86, 33, 70, 4, 75.00),
(87, 33, 54, 2, 165.00),
(88, 34, 66, 2, 225.00),
(89, 35, 78, 1, 75.00),
(90, 35, 22, 1, 100.00),
(91, 36, 78, 2, 75.00),
(92, 36, 26, 2, 110.00),
(93, 37, 79, 1, 75.00),
(94, 37, 15, 1, 90.00),
(95, 37, 41, 1, 135.00),
(96, 37, 50, 1, 100.00),
(97, 37, 54, 1, 165.00),
(98, 37, 59, 1, 200.00),
(99, 37, 62, 1, 185.00),
(100, 37, 66, 1, 225.00),
(101, 37, 69, 1, 185.00),
(102, 38, 88, 1, 75.00),
(103, 39, 73, 1, 100.00),
(104, 39, 50, 1, 100.00),
(105, 39, 53, 1, 120.00),
(106, 39, 66, 1, 225.00),
(107, 40, 88, 1, 75.00),
(108, 40, 15, 1, 90.00),
(109, 40, 74, 2, 150.00),
(110, 40, 44, 1, 150.00),
(111, 40, 61, 1, 185.00),
(112, 40, 54, 1, 165.00),
(113, 40, 55, 1, 175.00),
(114, 40, 56, 1, 175.00),
(115, 40, 58, 1, 190.00),
(116, 40, 65, 1, 185.00),
(117, 40, 66, 1, 225.00),
(118, 40, 67, 1, 185.00),
(119, 40, 68, 1, 155.00),
(120, 41, 88, 1, 75.00),
(121, 42, 88, 3, 75.00),
(122, 43, 88, 3, 75.00),
(123, 44, 88, 3, 75.00),
(124, 45, 88, 4, 75.00),
(125, 46, 88, 4, 75.00),
(126, 47, 88, 4, 75.00),
(127, 48, 88, 3, 75.00),
(128, 49, 88, 6, 75.00),
(129, 50, 88, 3, 75.00);

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `category` enum('Coffee','Hot & Cold Coffee Based','Matcha Series','Non-Coffee','Iced Blended','Refreshers','Cakes & Pastries','Starters') NOT NULL,
  `price` double NOT NULL,
  `status` enum('Active','Archived','','') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `category`, `price`, `status`) VALUES
(11, 'Hazelnut Americano', 'Coffee', 95, 'Active'),
(14, 'Orange Cappuccino', 'Hot & Cold Coffee Based', 95, 'Active'),
(15, 'Cappuccino', 'Hot & Cold Coffee Based', 90, 'Active'),
(16, 'Cafe Latte', 'Hot & Cold Coffee Based', 85, 'Active'),
(17, 'Hazelnut Latte', 'Hot & Cold Coffee Based', 100, 'Active'),
(18, 'Toffee Latte', 'Hot & Cold Coffee Based', 110, 'Active'),
(19, 'Spanish Latte', 'Hot & Cold Coffee Based', 95, 'Active'),
(20, 'Brown Sugar Latte', 'Hot & Cold Coffee Based', 100, 'Active'),
(21, 'Cafe Mocha', 'Hot & Cold Coffee Based', 95, 'Active'),
(22, 'Minty Mocha', 'Hot & Cold Coffee Based', 100, 'Active'),
(23, 'Mocha Caramel', 'Hot & Cold Coffee Based', 100, 'Active'),
(25, 'Sea Salt Caramel', 'Hot & Cold Coffee Based', 130, 'Active'),
(26, 'Caramel Macchiato', 'Hot & Cold Coffee Based', 110, 'Active'),
(27, 'Cinnamon Latte', 'Hot & Cold Coffee Based', 100, 'Active'),
(28, 'Honey Latte', 'Hot & Cold Coffee Based', 100, 'Active'),
(29, 'Vanilla Latte', 'Hot & Cold Coffee Based', 130, 'Active'),
(30, 'Mocha Cinnamon Latte', 'Hot & Cold Coffee Based', 100, 'Active'),
(31, 'Matcha Latte', 'Matcha Series', 120, 'Active'),
(32, 'Sea Salt Matcha', 'Matcha Series', 135, 'Active'),
(33, 'Minty Matcha', 'Matcha Series', 140, 'Active'),
(35, 'Dirty Matcha', 'Matcha Series', 150, 'Active'),
(36, 'Brown Sugar Matcha', 'Matcha Series', 150, 'Active'),
(37, 'Chocolate', 'Non-Coffee', 95, 'Active'),
(38, 'Minty Choco', 'Non-Coffee', 100, 'Active'),
(39, 'Choco Caramel', 'Non-Coffee', 100, 'Active'),
(40, 'Milky Strawberry', 'Non-Coffee', 100, 'Active'),
(41, 'Brown Sugar (W/Coffee)', 'Iced Blended', 135, 'Active'),
(42, 'Java Chips (W/Coffee)', 'Iced Blended', 140, 'Active'),
(43, 'Mocha Cinnamon (W/Coffee)', 'Iced Blended', 140, 'Active'),
(44, 'White Mocha (W/Coffee)', 'Iced Blended', 150, 'Active'),
(45, 'Vanilla Bean (W/Coffee)', 'Iced Blended', 175, 'Active'),
(46, 'Chocolate Milkshake', 'Iced Blended', 135, 'Active'),
(47, 'Choco Cinnamon', 'Iced Blended', 135, 'Active'),
(48, 'Strawberry N Cream', 'Iced Blended', 145, 'Active'),
(49, 'Matcha Frappe', 'Iced Blended', 170, 'Active'),
(50, 'Fizzy lemon', 'Refreshers', 100, 'Active'),
(51, 'Virgin Mojito', 'Refreshers', 110, 'Active'),
(52, 'Strawberry Basil Lemon', 'Refreshers', 115, 'Active'),
(53, 'Blue Strawberry Soda', 'Refreshers', 120, 'Active'),
(54, 'Basq', 'Cakes & Pastries', 165, 'Active'),
(55, 'Blueberry Cheesecake', 'Cakes & Pastries', 175, 'Active'),
(56, 'Carrot Cake', 'Cakes & Pastries', 175, 'Active'),
(57, 'Crème Brulèe', 'Cakes & Pastries', 195, 'Active'),
(58, 'Chocolate Ganache', 'Cakes & Pastries', 190, 'Active'),
(59, 'Double Chocolate Cake', 'Cakes & Pastries', 200, 'Active'),
(60, 'Dulce de Leche', 'Cakes & Pastries', 195, 'Active'),
(61, 'Red Velvet Cake', 'Cakes & Pastries', 185, 'Active'),
(62, 'Ube Macapuno Cake', 'Cakes & Pastries', 185, 'Active'),
(63, 'White Choco Matcha Cheesecake', 'Cakes & Pastries', 185, 'Active'),
(64, 'Cinnamon Rolls', 'Cakes & Pastries', 85, 'Active'),
(65, 'Nachos Solo', 'Starters', 185, 'Active'),
(66, 'Nachos Grande', 'Starters', 225, 'Active'),
(67, 'Onion Rings', 'Starters', 185, 'Active'),
(68, 'Plain Fries', 'Starters', 155, 'Active'),
(69, 'Sour & Cream Fries', 'Starters', 185, 'Active'),
(73, 'Blanco', 'Hot & Cold Coffee Based', 100, 'Active'),
(74, 'Strawberry Matcha', 'Matcha Series', 150, 'Active'),
(75, 'White Mocha', 'Hot & Cold Coffee Based', 130, 'Active'),
(81, 'Brown Sugar Americano', 'Coffee', 95, 'Active'),
(84, 'Toffee Americano', 'Coffee', 95, 'Active'),
(85, 'Orange Americano', 'Coffee', 95, 'Active'),
(86, 'Sea Salt Americano', 'Coffee', 95, 'Active'),
(87, 'Americano Condensato', 'Coffee', 85, 'Active'),
(88, 'Americano', 'Coffee', 75, 'Active');

-- --------------------------------------------------------

--
-- Table structure for table `product_ingredients`
--

CREATE TABLE `product_ingredients` (
  `id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `ingredient_id` int(11) NOT NULL,
  `quantity` decimal(10,2) NOT NULL DEFAULT 0.00,
  `unit` varchar(50) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product_ingredients`
--

INSERT INTO `product_ingredients` (`id`, `product_id`, `ingredient_id`, `quantity`, `unit`) VALUES
(1, 88, 16, 100.00, ''),
(2, 88, 42, 100.00, ''),
(3, 88, 43, 100.00, '');

-- --------------------------------------------------------

--
-- Table structure for table `product_materials`
--

CREATE TABLE `product_materials` (
  `id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `material_id` int(11) NOT NULL,
  `quantity` decimal(10,2) NOT NULL DEFAULT 0.00,
  `unit` varchar(50) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product_materials`
--

INSERT INTO `product_materials` (`id`, `product_id`, `material_id`, `quantity`, `unit`) VALUES
(1, 88, 17, 1.00, ''),
(2, 88, 15, 1.00, '');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','cashier') DEFAULT 'admin'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `role`) VALUES
(3, 'admin', 'c93ccd78b2076528346216b3b2f701e6', 'admin'),
(7, 'cashier1', '2128e681b001cc5e1d5d5f1ffa5ed9e8', 'cashier');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `archived_ingredients`
--
ALTER TABLE `archived_ingredients`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `archived_items`
--
ALTER TABLE `archived_items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `archived_materials`
--
ALTER TABLE `archived_materials`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `archived_products`
--
ALTER TABLE `archived_products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ingredients`
--
ALTER TABLE `ingredients`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `inventory_log`
--
ALTER TABLE `inventory_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_id` (`product_id`),
  ADD KEY `order_id` (`order_id`);

--
-- Indexes for table `materials`
--
ALTER TABLE `materials`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `product_ingredients`
--
ALTER TABLE `product_ingredients`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_id` (`product_id`),
  ADD KEY `ingredient_id` (`ingredient_id`);

--
-- Indexes for table `product_materials`
--
ALTER TABLE `product_materials`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_id` (`product_id`),
  ADD KEY `material_id` (`material_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `archived_ingredients`
--
ALTER TABLE `archived_ingredients`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `archived_items`
--
ALTER TABLE `archived_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `archived_materials`
--
ALTER TABLE `archived_materials`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `archived_products`
--
ALTER TABLE `archived_products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ingredients`
--
ALTER TABLE `ingredients`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT for table `inventory_log`
--
ALTER TABLE `inventory_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `materials`
--
ALTER TABLE `materials`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=130;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=89;

--
-- AUTO_INCREMENT for table `product_ingredients`
--
ALTER TABLE `product_ingredients`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `product_materials`
--
ALTER TABLE `product_materials`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `inventory_log`
--
ALTER TABLE `inventory_log`
  ADD CONSTRAINT `inventory_log_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`),
  ADD CONSTRAINT `inventory_log_ibfk_2` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`);

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`);

--
-- Constraints for table `product_ingredients`
--
ALTER TABLE `product_ingredients`
  ADD CONSTRAINT `product_ingredients_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `product_ingredients_ibfk_2` FOREIGN KEY (`ingredient_id`) REFERENCES `ingredients` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_materials`
--
ALTER TABLE `product_materials`
  ADD CONSTRAINT `product_materials_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `product_materials_ibfk_2` FOREIGN KEY (`material_id`) REFERENCES `materials` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
