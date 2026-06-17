-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 15, 2026 at 11:56 AM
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
-- Database: `im102_lab2`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `category_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`category_id`, `name`) VALUES
(1, 'food'),
(2, 'school supplies'),
(3, 'footwear'),
(4, 'electronics'),
(5, 'appliances');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `product_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `stock` int(11) NOT NULL,
  `category_id` int(11) DEFAULT NULL,
  `supplier_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`product_id`, `name`, `description`, `price`, `stock`, `category_id`, `supplier_id`, `created_at`) VALUES
(1, 'Headphones ', 'Headphones are audio devices worn over the ears for private listening.', 450.00, 25, 4, 1, '2026-06-15 09:52:00'),
(2, 'Digital Camera', 'A digital camera is used to capture high-quality photos and videos.', 550.00, 100, 4, 1, '2026-06-15 09:52:00'),
(3, 'Smartphone', 'A smartphone is a handheld device used for communication, apps, photos, and internet access.', 50.00, 30, 4, 1, '2026-06-15 09:52:00'),
(4, 'Notebook', 'A notebook is used for writing notes and school lessons.', 24.00, 150, 2, 2, '2026-06-15 09:52:00'),
(5, 'Backpack', 'A backpack is a bag used for carrying school materials.', 350.00, 160, 2, 2, '2026-06-15 09:52:00'),
(6, 'Ballpen', 'A ballpen is a writing tool used for everyday writing tasks.', 15.00, 250, 2, 2, '2026-06-15 09:52:00'),
(7, 'Refrigerator', 'A refrigerator keeps food and drinks cold to preserve freshness.', 60.00, 15, 5, 3, '2026-06-15 09:52:00'),
(8, 'Electric fan ', 'An electric fan circulates air to cool a room.', 25.00, 30, 5, 3, '2026-06-15 09:52:00'),
(9, 'Oven', 'An oven is used for baking, roasting, and cooking food.', 36.00, 10, 5, 3, '2026-06-15 09:52:00'),
(10, 'Chicken', 'Chicken is a popular meat used in many savory dishes.', 250.00, 50, 1, 1, '2026-06-15 09:52:00'),
(11, 'Sneakers', 'Sneakers are comfortable shoes used for sports and everyday wear.', 550.00, 60, 3, 2, '2026-06-15 09:52:00'),
(12, 'Hiking boots', 'Hiking boots are durable shoes designed for outdoor trekking and rough terrain.', 650.00, 10, 3, 3, '2026-06-15 09:52:00');

-- --------------------------------------------------------

--
-- Table structure for table `suppliers`
--

CREATE TABLE `suppliers` (
  `supplier_id` int(11) NOT NULL,
  `contact_person` varchar(100) DEFAULT NULL,
  `phone` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `suppliers`
--

INSERT INTO `suppliers` (`supplier_id`, `contact_person`, `phone`) VALUES
(1, 'Hazel Joyce Carzon', '09104226022'),
(2, 'Valerie Dimple Telmoso', '09383917031'),
(3, 'Rayhana Saripada', '09630749040');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`category_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`product_id`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `supplier_id` (`supplier_id`);

--
-- Indexes for table `suppliers`
--
ALTER TABLE `suppliers`
  ADD PRIMARY KEY (`supplier_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `product_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `suppliers`
--
ALTER TABLE `suppliers`
  MODIFY `supplier_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`),
  ADD CONSTRAINT `products_ibfk_2` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`supplier_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
