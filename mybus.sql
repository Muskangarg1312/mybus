-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 29, 2025 at 02:35 PM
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
-- Database: `mybus`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `admin_name` varchar(150) NOT NULL,
  `admin_pass` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `admin_name`, `admin_pass`) VALUES
(1, 'admin', '123');

-- --------------------------------------------------------

--
-- Table structure for table `booking`
--

CREATE TABLE `booking` (
  `booking_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `payment_id` int(11) DEFAULT NULL,
  `bus_id` int(11) NOT NULL,
  `user_name` varchar(100) NOT NULL,
  `phonenum` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `source` varchar(100) NOT NULL,
  `destination` varchar(100) NOT NULL,
  `travel_date` varchar(100) NOT NULL,
  `seat_number` varchar(100) NOT NULL,
  `status` varchar(100) NOT NULL DEFAULT 'pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `booking`
--

INSERT INTO `booking` (`booking_id`, `user_id`, `payment_id`, `bus_id`, `user_name`, `phonenum`, `email`, `source`, `destination`, `travel_date`, `seat_number`, `status`) VALUES
(2, 2, 1, 1, 'satish surani', '9876543211', 'PS1507677@gmail.com', 'gandhinagar', 'morbi', '2025-02-20', '1', 'cancelled'),
(3, 2, NULL, 1, 'satish surani', '9876543211', 'PS1507677@gmail.com', 'gandhinagar', 'morbi', '2025-02-20', '2', 'pending'),
(4, 2, 3, 1, 'satish surani', '9876543211', 'PS1507677@gmail.com', 'gandhinagar', 'morbi', '2025-02-20', '2', 'confirmed'),
(5, 3, NULL, 1, 'Muskan Garg', '9068784414', 'muskan@gmail.com', 'gandhinagar', 'morbi', '2025-09-27', '20,19', 'pending'),
(6, 3, NULL, 1, 'Muskan Garg', '9068784414', 'muskan@gmail.com', 'gandhinagar', 'morbi', '2025-09-27', '19,20', 'pending'),
(7, 3, NULL, 1, 'Muskan Garg', '9068784414', 'muskan@gmail.com', 'gandhinagar', 'morbi', '2025-09-27', '19,20', 'pending'),
(8, 3, NULL, 1, 'Muskan Garg', '9068784414', 'muskan@gmail.com', 'gandhinagar', 'morbi', '2025-09-27', '19,20', 'pending'),
(9, 3, 8, 1, 'Muskan Garg', '9068784414', 'muskan@gmail.com', 'gandhinagar', 'morbi', '2025-09-27', '19,20', 'confirmed'),
(10, 3, NULL, 1, 'Muskan Garg', '9068784414', 'muskan@gmail.com', 'gandhinagar', 'morbi', '2025-10-05', '1,5,6', 'pending'),
(11, 3, NULL, 1, 'Muskan Garg', '9068784414', 'muskan@gmail.com', 'gandhinagar', 'morbi', '2025-10-05', '1,5,6', 'pending'),
(12, 3, NULL, 1, 'Muskan Garg', '9068784414', 'muskan@gmail.com', 'gandhinagar', 'morbi', '2025-10-05', '1,5,6', 'pending'),
(13, 3, 12, 1, 'Muskan Garg', '9068784414', 'muskan@gmail.com', 'gandhinagar', 'morbi', '2025-10-05', '1,16,21', 'cancelled'),
(14, 3, 13, 2, 'Muskan Garg', '9068784414', 'muskan@gmail.com', 'Delhi', 'Chandigarh', '2025-10-05', '3,4', 'confirmed'),
(15, 3, 14, 3, 'Muskan Garg', '9068784414', 'muskan@gmail.com', 'ssa', 'delhi', '2025-10-05', '1,2,3,4,5', 'confirmed'),
(16, 3, 15, 3, 'Muskan Garg', '9068784414', 'muskan@gmail.com', 'ssa', 'delhi', '2025-10-05', '6,7,8,9,10', 'confirmed'),
(17, 3, NULL, 2, 'Muskan Garg', '8755996723', 'muskan@gmail.com', 'Delhi', 'Chandigarh', '2025-10-23', '1,2,5,6,11,7,8,12,10', 'pending'),
(18, 3, NULL, 2, 'Muskan Garg', '9068784414', 'muskan@gmail.com', 'Delhi', 'Chandigarh', '2025-10-23', '9,5,6,10,1,2,13,14,17', 'pending'),
(19, 3, NULL, 2, 'Muskan Garg', '9068784414', 'muskan@gmail.com', 'Delhi', 'Chandigarh', '2025-10-26', '1', 'pending'),
(20, 3, 19, 4, 'Muskan Garg', '9068784414', 'muskan@gmail.com', 'Delhi', 'Chandigarh', '2025-10-27', '1,2', 'confirmed'),
(21, 9, 20, 4, 'Muskan Goyal', '9877543210', 'muskangarg.131201@gmail.com', 'Delhi', 'Chandigarh', '2025-10-27', '3', 'cancelled'),
(22, 9, 21, 2, 'Muskan Goyal', '9877543210', 'muskangarg.131201@gmail.com', 'Delhi', 'Chandigarh', '2025-10-27', '1', 'confirmed');

-- --------------------------------------------------------

--
-- Table structure for table `buses`
--

CREATE TABLE `buses` (
  `id` int(11) NOT NULL,
  `bus_name` varchar(150) NOT NULL,
  `price` int(11) NOT NULL,
  `capacity` int(11) NOT NULL,
  `source` varchar(100) NOT NULL,
  `destination` varchar(100) NOT NULL,
  `arrivaltime` varchar(100) NOT NULL,
  `departuretime` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `buses`
--

INSERT INTO `buses` (`id`, `bus_name`, `price`, `capacity`, `source`, `destination`, `arrivaltime`, `departuretime`) VALUES
(1, 'Patidar Travelles', 400, 24, 'gandhinagar', 'morbi', '09:00', '13:00'),
(2, 'CU Bus', 300, 40, 'Delhi', 'Chandigarh', '06:00', '10:00'),
(3, 'Abhimanyu Express', 1000, 50, 'Sirsa', 'Delhi', '00:00', '06:00'),
(4, 'CU Bus', 300, 40, 'Delhi', 'Chandigarh', '09:00', '13:00'),
(5, 'Delhi Roadways', 100, 50, 'Meerut', 'Delhi', '07:00', '08:00');

-- --------------------------------------------------------

--
-- Table structure for table `payment`
--

CREATE TABLE `payment` (
  `payment_id` int(11) NOT NULL,
  `booking_id` int(11) DEFAULT NULL,
  `order_id` varchar(150) NOT NULL,
  `trans_amt` int(11) NOT NULL,
  `trans_status` varchar(100) NOT NULL DEFAULT 'pending',
  `datentime` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payment`
--

INSERT INTO `payment` (`payment_id`, `booking_id`, `order_id`, `trans_amt`, `trans_status`, `datentime`) VALUES
(1, 2, 'ORD_67b755067c8d0', 400, 'cancelled', '2025-02-20 21:45:02'),
(2, 3, 'ORD_67b757d43b2b1', 400, 'pending', '2025-02-20 21:57:00'),
(3, 4, 'ORD_67b75828dbefb', 400, 'success', '2025-02-20 21:58:24'),
(4, 5, 'ORD_68d7c65d0b408', 800, 'pending', '2025-09-27 16:41:25'),
(5, 6, 'ORD_68d7c6af73fd9', 800, 'pending', '2025-09-27 16:42:47'),
(6, 7, 'ORD_68d7c6c1e6c44', 800, 'pending', '2025-09-27 16:43:06'),
(7, 8, 'ORD_68d7c6d62903c', 800, 'pending', '2025-09-27 16:43:26'),
(8, 9, 'ORD_68d7cb90762ba', 800, 'success', '2025-09-27 17:03:36'),
(9, 10, 'ORD_68e254cdd4054', 1200, 'pending', '2025-10-05 16:51:51'),
(10, 11, 'ORD_68e254f2a049c', 1200, 'pending', '2025-10-05 16:52:26'),
(11, 12, 'ORD_68e254f34b94a', 1200, 'pending', '2025-10-05 16:52:27'),
(12, 13, 'ORD_68e257c82f0c9', 1200, 'cancelled', '2025-10-05 17:04:32'),
(13, 14, 'ORD_68e259cea305f', 600, 'success', '2025-10-05 17:13:10'),
(14, 15, 'ORD_68e25cdf99964', 500, 'success', '2025-10-05 17:26:15'),
(15, 16, 'ORD_68e25d260ae66', 500, 'success', '2025-10-05 17:27:26'),
(16, 17, 'ORD_68fa08ff215c5', 2700, 'pending', '2025-10-23 16:22:47'),
(17, 18, 'ORD_68fb65d89eda4', 2700, 'pending', '2025-10-24 17:11:13'),
(18, 19, 'ORD_68fe252c088df', 300, 'pending', '2025-10-26 19:12:04'),
(19, 20, 'ORD_68ff4f2b2157a', 600, 'success', '2025-10-27 16:23:32'),
(20, 21, 'ORD_68ff51f353c4d', 300, 'cancelled', '2025-10-27 16:35:23'),
(21, 22, 'ORD_68ff546b5738f', 300, 'success', '2025-10-27 16:45:55');

-- --------------------------------------------------------

--
-- Table structure for table `seats`
--

CREATE TABLE `seats` (
  `id` int(11) NOT NULL,
  `bus_id` int(11) NOT NULL,
  `booking_id` int(11) DEFAULT NULL,
  `seat_number` int(11) NOT NULL,
  `status` varchar(100) NOT NULL DEFAULT 'available'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `seats`
--

INSERT INTO `seats` (`id`, `bus_id`, `booking_id`, `seat_number`, `status`) VALUES
(1, 1, NULL, 1, 'available'),
(2, 1, 4, 2, 'booked'),
(3, 1, NULL, 3, 'available'),
(4, 1, NULL, 4, 'available'),
(5, 1, NULL, 5, 'available'),
(6, 1, NULL, 6, 'available'),
(7, 1, NULL, 7, 'available'),
(8, 1, NULL, 8, 'available'),
(9, 1, NULL, 9, 'available'),
(10, 1, NULL, 10, 'available'),
(11, 1, NULL, 11, 'available'),
(12, 1, NULL, 12, 'available'),
(13, 1, NULL, 13, 'available'),
(14, 1, NULL, 14, 'available'),
(15, 1, NULL, 15, 'available'),
(16, 1, NULL, 16, 'available'),
(17, 1, NULL, 17, 'available'),
(18, 1, NULL, 18, 'available'),
(19, 1, 9, 19, 'booked'),
(20, 1, 9, 20, 'booked'),
(21, 1, NULL, 21, 'available'),
(22, 1, NULL, 22, 'available'),
(23, 1, NULL, 23, 'available'),
(24, 1, NULL, 24, 'available'),
(25, 2, 22, 1, 'booked'),
(26, 2, NULL, 2, 'available'),
(27, 2, 14, 3, 'booked'),
(28, 2, 14, 4, 'booked'),
(29, 2, NULL, 5, 'available'),
(30, 2, NULL, 6, 'available'),
(31, 2, NULL, 7, 'available'),
(32, 2, NULL, 8, 'available'),
(33, 2, NULL, 9, 'available'),
(34, 2, NULL, 10, 'available'),
(35, 2, NULL, 11, 'available'),
(36, 2, NULL, 12, 'available'),
(37, 2, NULL, 13, 'available'),
(38, 2, NULL, 14, 'available'),
(39, 2, NULL, 15, 'available'),
(40, 2, NULL, 16, 'available'),
(41, 2, NULL, 17, 'available'),
(42, 2, NULL, 18, 'available'),
(43, 2, NULL, 19, 'available'),
(44, 2, NULL, 20, 'available'),
(45, 2, NULL, 21, 'available'),
(46, 2, NULL, 22, 'available'),
(47, 2, NULL, 23, 'available'),
(48, 2, NULL, 24, 'available'),
(49, 2, NULL, 25, 'available'),
(50, 2, NULL, 26, 'available'),
(51, 2, NULL, 27, 'available'),
(52, 2, NULL, 28, 'available'),
(53, 2, NULL, 29, 'available'),
(54, 2, NULL, 30, 'available'),
(55, 2, NULL, 31, 'available'),
(56, 2, NULL, 32, 'available'),
(57, 2, NULL, 33, 'available'),
(58, 2, NULL, 34, 'available'),
(59, 2, NULL, 35, 'available'),
(60, 2, NULL, 36, 'available'),
(61, 2, NULL, 37, 'available'),
(62, 2, NULL, 38, 'available'),
(63, 2, NULL, 39, 'available'),
(64, 2, NULL, 40, 'available'),
(65, 3, 15, 1, 'booked'),
(66, 3, 15, 2, 'booked'),
(67, 3, 15, 3, 'booked'),
(68, 3, 15, 4, 'booked'),
(69, 3, 15, 5, 'booked'),
(70, 3, 16, 6, 'booked'),
(71, 3, 16, 7, 'booked'),
(72, 3, 16, 8, 'booked'),
(73, 3, 16, 9, 'booked'),
(74, 3, 16, 10, 'booked'),
(75, 4, 20, 1, 'booked'),
(76, 4, 20, 2, 'booked'),
(77, 4, NULL, 3, 'available'),
(78, 4, NULL, 4, 'available'),
(79, 4, NULL, 5, 'available'),
(80, 4, NULL, 6, 'available'),
(81, 4, NULL, 7, 'available'),
(82, 4, NULL, 8, 'available'),
(83, 4, NULL, 9, 'available'),
(84, 4, NULL, 10, 'available'),
(85, 4, NULL, 11, 'available'),
(86, 4, NULL, 12, 'available'),
(87, 4, NULL, 13, 'available'),
(88, 4, NULL, 14, 'available'),
(89, 4, NULL, 15, 'available'),
(90, 4, NULL, 16, 'available'),
(91, 4, NULL, 17, 'available'),
(92, 4, NULL, 18, 'available'),
(93, 4, NULL, 19, 'available'),
(94, 4, NULL, 20, 'available'),
(95, 4, NULL, 21, 'available'),
(96, 4, NULL, 22, 'available'),
(97, 4, NULL, 23, 'available'),
(98, 4, NULL, 24, 'available'),
(99, 4, NULL, 25, 'available'),
(100, 4, NULL, 26, 'available'),
(101, 4, NULL, 27, 'available'),
(102, 4, NULL, 28, 'available'),
(103, 4, NULL, 29, 'available'),
(104, 4, NULL, 30, 'available'),
(105, 4, NULL, 31, 'available'),
(106, 4, NULL, 32, 'available'),
(107, 4, NULL, 33, 'available'),
(108, 4, NULL, 34, 'available'),
(109, 4, NULL, 35, 'available'),
(110, 4, NULL, 36, 'available'),
(111, 4, NULL, 37, 'available'),
(112, 4, NULL, 38, 'available'),
(113, 4, NULL, 39, 'available'),
(114, 4, NULL, 40, 'available'),
(115, 5, NULL, 1, 'available'),
(116, 5, NULL, 2, 'available'),
(117, 5, NULL, 3, 'available'),
(118, 5, NULL, 4, 'available'),
(119, 5, NULL, 5, 'available'),
(120, 5, NULL, 6, 'available'),
(121, 5, NULL, 7, 'available'),
(122, 5, NULL, 8, 'available'),
(123, 5, NULL, 9, 'available'),
(124, 5, NULL, 10, 'available'),
(125, 5, NULL, 11, 'available'),
(126, 5, NULL, 12, 'available'),
(127, 5, NULL, 13, 'available'),
(128, 5, NULL, 14, 'available'),
(129, 5, NULL, 15, 'available'),
(130, 5, NULL, 16, 'available'),
(131, 5, NULL, 17, 'available'),
(132, 5, NULL, 18, 'available'),
(133, 5, NULL, 19, 'available'),
(134, 5, NULL, 20, 'available'),
(135, 5, NULL, 21, 'available'),
(136, 5, NULL, 22, 'available'),
(137, 5, NULL, 23, 'available'),
(138, 5, NULL, 24, 'available'),
(139, 5, NULL, 25, 'available'),
(140, 5, NULL, 26, 'available'),
(141, 5, NULL, 27, 'available'),
(142, 5, NULL, 28, 'available'),
(143, 5, NULL, 29, 'available'),
(144, 5, NULL, 30, 'available'),
(145, 5, NULL, 31, 'available'),
(146, 5, NULL, 32, 'available'),
(147, 5, NULL, 33, 'available'),
(148, 5, NULL, 34, 'available'),
(149, 5, NULL, 35, 'available'),
(150, 5, NULL, 36, 'available'),
(151, 5, NULL, 37, 'available'),
(152, 5, NULL, 38, 'available'),
(153, 5, NULL, 39, 'available'),
(154, 5, NULL, 40, 'available'),
(155, 5, NULL, 41, 'available'),
(156, 5, NULL, 42, 'available'),
(157, 5, NULL, 43, 'available'),
(158, 5, NULL, 44, 'available'),
(159, 5, NULL, 45, 'available'),
(160, 5, NULL, 46, 'available'),
(161, 5, NULL, 47, 'available'),
(162, 5, NULL, 48, 'available'),
(163, 5, NULL, 49, 'available'),
(164, 5, NULL, 50, 'available');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `password` varchar(150) NOT NULL,
  `phonenum` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `phonenum`) VALUES
(1, 'satish', 'satish@gmail.com', '$2y$10$oVKwvIU1tt90oMG4gDeQQulcj0KO6/orucXqhoVdse0tPoOL44NOK', 9876543210),
(2, 'satish surani', 'PS1507677@gmail.com', '$2y$10$kwFn/Q0M.l0KmGaFrfsLY.2JAmo0jCEAxjRZub9dGt4IKSZt4hkGy', 9876543211),
(3, 'Muskan Garg', 'muskan@gmail.com', '$2y$10$okv3y59DgPDluoiGaer0seHbMn.wKeELLlm35etwKCyFCPRgCK5qC', 9068784414),
(9, 'Muskan Goyal', 'muskangarg.131201@gmail.com', '$2y$10$OzJw/a9igC1/rvNwtJjGh.XfiIzBByPZSOrj/5tACu3x6ES68o7U6', 9877543210);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `booking`
--
ALTER TABLE `booking`
  ADD PRIMARY KEY (`booking_id`),
  ADD KEY `payment_id` (`payment_id`),
  ADD KEY `bus_id` (`bus_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `buses`
--
ALTER TABLE `buses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `payment`
--
ALTER TABLE `payment`
  ADD PRIMARY KEY (`payment_id`),
  ADD KEY `booking_id` (`booking_id`);

--
-- Indexes for table `seats`
--
ALTER TABLE `seats`
  ADD PRIMARY KEY (`id`),
  ADD KEY `bus_id` (`bus_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `booking`
--
ALTER TABLE `booking`
  MODIFY `booking_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `buses`
--
ALTER TABLE `buses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `payment`
--
ALTER TABLE `payment`
  MODIFY `payment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `seats`
--
ALTER TABLE `seats`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=165;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `booking`
--
ALTER TABLE `booking`
  ADD CONSTRAINT `booking_fk_bus` FOREIGN KEY (`bus_id`) REFERENCES `buses` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `booking_fk_payment` FOREIGN KEY (`payment_id`) REFERENCES `payment` (`payment_id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `booking_fk_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Constraints for table `payment`
--
ALTER TABLE `payment`
  ADD CONSTRAINT `payment_fk_booking` FOREIGN KEY (`booking_id`) REFERENCES `booking` (`booking_id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Constraints for table `seats`
--
ALTER TABLE `seats`
  ADD CONSTRAINT `seats_fk_bus` FOREIGN KEY (`bus_id`) REFERENCES `buses` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
