-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 10, 2026 at 06:34 PM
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
-- Database: `gym`
--

-- --------------------------------------------------------

--
-- Table structure for table `content`
--

CREATE TABLE `content` (
  `id` int(11) NOT NULL,
  `type` varchar(25) NOT NULL,
  `alt` varchar(100) NOT NULL,
  `body` varchar(500) NOT NULL,
  `url` varchar(40) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `content`
--

INSERT INTO `content` (`id`, `type`, `alt`, `body`, `url`) VALUES
(1, 'logo', 'Elite Fitness', '.', 'images/logo.webp'),
(4, 'power', 'Stringth Training', 'Building muscle and increasing strength using free weights and gym equipment, suitable for all levels', 'images/power.jpeg'),
(5, 'yoga', 'YOGA', 'A practice combining physical postures, breathing, and meditation to improve flexibility, balance, and mental relaxation', 'images/yoga.jpeg'),
(6, 'boxing', 'Boxing', 'A combat sport based on punches and quick movement, excellent for improving heart health, agility, and burning calories', 'images/boxing.jpeg'),
(7, 'cardio', 'Cardio Exercises', 'Aerobic exercises that increase heart rate to improve heart and lung health and burn fat (such as running and cycling)', 'images/cardio.jpeg'),
(8, 'zumba', 'Zumba', 'A fitness program blending Latin dance with upbeat music, a fun way to burn calories and boost mood', 'images/zomba.jpeg'),
(9, 'pilates', 'Pilates', 'Focuses on core strength, flexibility, and balance, improves posture, and strengthens the muscles supporting the back', 'images/bilats.jpeg'),
(10, 'spinning', 'Spinning', 'Intensive indoor cycling workouts led by an instructor, burns high calories and strengthens leg muscles', 'images/spinning.jpeg'),
(11, 'crossFit', 'CrossFit', 'An intense training program combining strength, cardio, and gymnastics exercises, develops overall fitness in motivating group sessions', 'images/krosfit.jpeg'),
(12, 'img', 'packground', '.', 'images/foto.jpeg');

-- --------------------------------------------------------

--
-- Table structure for table `manager`
--

CREATE TABLE `manager` (
  `id` int(11) NOT NULL,
  `name` varchar(15) NOT NULL,
  `email` varchar(25) NOT NULL,
  `password` varchar(20) NOT NULL,
  `phone` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `manager`
--

INSERT INTO `manager` (`id`, `name`, `email`, `password`, `phone`) VALUES
(1, 'Nirmin Diab', 'nirmin@gmail.com', 'nirmin123', '0924225322');

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` int(11) NOT NULL,
  `sub_id` int(10) NOT NULL,
  `amount` varchar(20) NOT NULL,
  `payment_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id`, `sub_id`, `amount`, `payment_date`) VALUES
(1, 1, '150$', '2026-02-07'),
(2, 2, '70$', '2026-02-07'),
(3, 3, '70$', '2026-02-07'),
(4, 4, '550$', '2026-02-07'),
(5, 5, '400$', '2026-02-07'),
(6, 6, '900$', '2026-02-07'),
(7, 7, '150$', '2026-02-07'),
(8, 8, '900$', '2026-02-07'),
(9, 9, '100$', '2026-02-07'),
(10, 1, '150$', '2025-10-30'),
(11, 2, '70$', '2026-01-07'),
(12, 3, '70$', '2026-01-09'),
(13, 4, '550$', '2024-03-10'),
(14, 5, '400$', '2025-10-09'),
(15, 6, '900$', '2025-05-10'),
(16, 7, '150$', '2025-02-01'),
(17, 8, '900$', '2025-04-29'),
(18, 9, '100$', '2026-01-12'),
(20, 12, '300', '2026-02-10'),
(21, 13, '120', '2026-02-10'),
(24, 11, '150$', '2025-10-30'),
(25, 14, '70', '2026-02-10'),
(26, 15, '120', '2026-02-10');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` int(11) NOT NULL,
  `trainer_id` int(11) NOT NULL,
  `duration` varchar(15) NOT NULL,
  `sport_type` varchar(25) NOT NULL,
  `hall_number` int(10) NOT NULL,
  `sessions_count` int(3) NOT NULL,
  `day` varchar(25) NOT NULL,
  `time` time NOT NULL,
  `session_fees` varchar(20) NOT NULL,
  `max_participants` int(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `trainer_id`, `duration`, `sport_type`, `hall_number`, `sessions_count`, `day`, `time`, `session_fees`, `max_participants`) VALUES
(17, 1, '1 Year', 'strength', 115, 144, 'sunday,monday,friday', '19:30:00', '900$', 25),
(18, 3, '1 Month', 'boxing', 210, 15, 'Friday,Saturday,Monday', '19:30:00', '300$', 20),
(19, 2, '3 Months', 'yoga', 117, 42, 'Thues,wednes,Thurs', '09:15:00', '700$', 15),
(20, 4, '6 Months', 'cardio', 204, 48, 'Friday', '10:15:00', '550$', 10),
(21, 4, '1 Month', 'zumba', 207, 16, 'Monday', '15:45:00', '120$', 15),
(22, 2, '1 Month', 'pilates', 415, 12, 'Wednesday', '08:22:00', '100$', 10),
(23, 3, '6 Months', 'spinning', 110, 60, 'Thues,wednes,Thurs', '16:18:00', '600$', 25),
(24, 1, '2 Months', 'crossfit', 171, 12, 'Sunday,Thursday', '14:00:00', '400$', 15);

-- --------------------------------------------------------

--
-- Table structure for table `sessions_attendance`
--

CREATE TABLE `sessions_attendance` (
  `id` int(11) NOT NULL,
  `session_id` int(10) NOT NULL,
  `subscribers_id` int(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `sessions_attendance`
--

INSERT INTO `sessions_attendance` (`id`, `session_id`, `subscribers_id`) VALUES
(6, 17, 7),
(3, 18, 3),
(10, 18, 12),
(1, 19, 1),
(7, 19, 8),
(9, 19, 11),
(8, 21, 9),
(11, 21, 13),
(2, 22, 2),
(4, 23, 4),
(5, 24, 5);

-- --------------------------------------------------------

--
-- Table structure for table `sttaf`
--

CREATE TABLE `sttaf` (
  `id` int(11) NOT NULL,
  `user_id` int(20) NOT NULL,
  `name` varchar(25) NOT NULL,
  `phone` varchar(10) NOT NULL,
  `shift_hours` varchar(10) NOT NULL,
  `hire_date` date NOT NULL,
  `salary` varchar(25) NOT NULL,
  `status` varchar(10) NOT NULL,
  `position` varchar(25) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `sttaf`
--

INSERT INTO `sttaf` (`id`, `user_id`, `name`, `phone`, `shift_hours`, `hire_date`, `salary`, `status`, `position`) VALUES
(1, 3, 'Saleh Baloul', '0997395488', 'morning', '2025-12-28', '500', 'active', 'reseption'),
(2, 28, 'Reem Anas', '0965258263', 'evening', '2026-02-10', '500', 'active', 'reception');

-- --------------------------------------------------------

--
-- Table structure for table `subscribers`
--

CREATE TABLE `subscribers` (
  `id` int(11) NOT NULL,
  `user_id` int(10) NOT NULL,
  `name` varchar(20) NOT NULL,
  `phone` varchar(10) NOT NULL,
  `sub_type` varchar(25) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `payment_status` varchar(25) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `subscribers`
--

INSERT INTO `subscribers` (`id`, `user_id`, `name`, `phone`, `sub_type`, `start_date`, `end_date`, `payment_status`) VALUES
(1, 12, 'lara Omar', '0987347105', 'yoga', '2025-12-24', '2026-03-24', 'active'),
(2, 13, 'Maya Rahma', '0948712046', 'pilates', '2026-01-10', '2026-02-09', 'active'),
(3, 14, 'Fadi Ashqar', '0978134582', 'boxing', '2025-06-13', '2026-01-09', 'not active'),
(4, 15, 'Katya Badr', '0948712046', 'spinning', '2026-01-09', '2026-03-17', 'active'),
(5, 16, 'Baraa Nasef', '0978134582', 'crossfit', '2025-10-18', '2025-12-17', 'not active'),
(6, 17, 'Tea Jamil', '0949733801', 'strength ', '2025-05-14', '2026-05-14', 'active'),
(7, 18, 'Mohamad Hashim', '0948761147', 'strength', '2025-11-05', '2025-11-04', 'active'),
(8, 19, 'Naya Taje', '0971364852', 'yoga', '2025-11-18', '2026-02-17', 'active'),
(9, 20, 'Omran Ibrahem', '0947831563', 'zumba', '2026-01-03', '2026-02-02', 'active'),
(11, 4, 'Shaza Sharqatle', '0932874188', 'yoga', '2025-12-24', '2026-03-23', 'active'),
(12, 29, 'Yousof Aswad', '0948353064', 'boxing', '2026-02-10', '2026-05-10', 'active'),
(13, 30, 'Bayan Khalil', '0921651561', 'zumba', '2026-02-10', '2026-05-10', 'active'),
(14, 31, 'Leen Bash', '0948353064', 'cardio', '2026-02-10', '2026-05-10', 'active'),
(15, 32, 'Maya omar', '0991552244', 'cardio', '2026-02-10', '2026-05-10', 'active');

-- --------------------------------------------------------

--
-- Table structure for table `trainer`
--

CREATE TABLE `trainer` (
  `id` int(11) NOT NULL,
  `user_id` int(10) NOT NULL,
  `name` varchar(20) NOT NULL,
  `phone` varchar(10) NOT NULL,
  `specialization` varchar(25) NOT NULL,
  `profile_image` varchar(100) NOT NULL,
  `bio` varchar(500) NOT NULL,
  `salary` varchar(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `trainer`
--

INSERT INTO `trainer` (`id`, `user_id`, `name`, `phone`, `specialization`, `profile_image`, `bio`, `salary`) VALUES
(1, 6, 'Ahmad Alkhateb', '0987347105', 'Bodybuilding Fitness', 'images\\kotsh2.png', '                    Certified fitness trainer with over 7 years of experience in bodybuilding and muscle building, helping trainees achieve their goals in a healthy and safe manner with customized training programs                        ', '1500$'),
(2, 7, 'Sara Alali', '0934189076', 'Yoga and Flexibility', 'images/kotsh4.png', 'Certified yoga instructor, focused on improving balance and flexibility and reducing stress, offering sessions suitable for all ages and levels', '1200$'),
(3, 8, 'Khaled Mansour', '0948751015', 'Boxing Martial Arts', 'images/kotsh1.jpeg', 'Professional boxing coach, focusing on developing strength, speed, and discipline, with experience in training both beginners and professionals', '1300$'),
(4, 9, 'Amro Houseen', '0948712046', 'Cardio Weight Loss', 'images/kotsh3.png', 'A specialized trainer in fat-burning programs and improving cardiovascular fitness, helping participants lose weight in a gradual and healthy manner', '2000$'),
(5, 10, 'Nour Abdallah', '0978134582', 'Functional Workouts ', 'images/kotsh5.jpeg', '                                                                                    A specialized trainer in functional exercises, focused on strengthening the entire body, improving daily performance, and reducing injuries                                                                                                    ', '1300$');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(20) NOT NULL,
  `email` varchar(25) NOT NULL,
  `password` varchar(25) NOT NULL,
  `role` varchar(10) NOT NULL,
  `phone` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `role`, `phone`) VALUES
(1, 'Nirmin Diab', 'nirmin@gmail.com', 'nirmin123', 'admin', '0924225322'),
(3, 'Saleh Baloul', 'saleh@gmail.com', 'saleh123', 'employee', '0997395488'),
(4, 'Shaza Sharqatle', 'shaza@gmail.com', 'shaza123', 'subscriber', '0932874188'),
(6, 'Ahmad Alkhateb', 'ahmad@gmail.com', 'ahmad123', 'trainer', '0987347105'),
(7, 'Sara Alali', 'sara@gmail.com', 'sara123', 'trainer', '0934189076'),
(8, 'Khaled Mansour', 'khaled@gmail.com', 'khaled123', 'trainer', '0948751015'),
(9, 'Amro Houseen', 'amro@gmail.com', 'amro123', 'trainer', '0948712046'),
(10, 'Nour Abdallah', 'nour@gmail.com', 'nour123', 'trainer', '0978134582'),
(11, 'Ali Dalate', 'ali@gmail.com', 'ali123', 'subscriber', '0911883366'),
(12, 'Lara Omar', 'lara@gmail.com', 'lara123', 'subscriber', '0945319420'),
(13, 'Maya Rahma', 'maya@gmail.com', 'maya123', 'subscriber', '0988441537'),
(14, 'Fadi Ashqar', 'fadi@gmail.com', 'fadi123', 'subscriber', '0978436502'),
(15, 'Katya Badr', 'katya@gmail.com', 'katya123', 'subscriber', '0977881133'),
(16, 'Baraa Nasef', 'baraa@gmail.com', 'baraa123', 'subscriber', '0988991123'),
(17, 'Tea Jamil', 'tea@gmail.com', 'tea123', 'subscriber', '0944551028'),
(18, 'mohamad Hashim', 'mohamad@gmail.com', 'mohamad123', 'subscriber', '0997395488'),
(19, 'Naya Taje', 'naya@gmail.com', 'naya123', 'subscriber', '0943187024'),
(20, 'Omran Ibrahem', 'omran@gmail.com', 'omran123', 'subscriber', '0911883304'),
(23, 'Ameer Mansour', 'ameer@gmail.com', '', 'trainer', '0932552214'),
(28, 'Reem Anas', ' reem@gmail.com', '$2y$10$bSq4NXixbtx3FZrb8t', 'employee', ''),
(29, 'Yousof Aswad', 'yousof@gmail.com', '$2y$10$KH2ZuxHKMlJYtIxHul', 'subscriber', ''),
(30, 'Bayan Khalil', 'bayan@gmail.com', '$2y$10$UA2xRAd9eZrsPWQ5Bx', 'subscriber', ''),
(31, 'Leen Bash', 'leen@gmail.com', '$2y$10$zcDuHR0euZWo9x7GG8', 'subscriber', ''),
(32, 'Maya omar', 'maya2@gmail.com', '$2y$10$NE7Nnc81bu66s3mjbi', 'subscriber', '');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `content`
--
ALTER TABLE `content`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `manager`
--
ALTER TABLE `manager`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sub_id` (`sub_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `trainer_id` (`trainer_id`);

--
-- Indexes for table `sessions_attendance`
--
ALTER TABLE `sessions_attendance`
  ADD PRIMARY KEY (`id`),
  ADD KEY `session_id` (`session_id`,`subscribers_id`),
  ADD KEY `subscribers_id` (`subscribers_id`);

--
-- Indexes for table `sttaf`
--
ALTER TABLE `sttaf`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `subscribers`
--
ALTER TABLE `subscribers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `trainer`
--
ALTER TABLE `trainer`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `content`
--
ALTER TABLE `content`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `manager`
--
ALTER TABLE `manager`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `sessions`
--
ALTER TABLE `sessions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `sessions_attendance`
--
ALTER TABLE `sessions_attendance`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `sttaf`
--
ALTER TABLE `sttaf`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `subscribers`
--
ALTER TABLE `subscribers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `trainer`
--
ALTER TABLE `trainer`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`sub_id`) REFERENCES `subscribers` (`id`);

--
-- Constraints for table `sessions`
--
ALTER TABLE `sessions`
  ADD CONSTRAINT `sessions_ibfk_1` FOREIGN KEY (`trainer_id`) REFERENCES `trainer` (`id`);

--
-- Constraints for table `sessions_attendance`
--
ALTER TABLE `sessions_attendance`
  ADD CONSTRAINT `sessions_attendance_ibfk_1` FOREIGN KEY (`session_id`) REFERENCES `sessions` (`id`),
  ADD CONSTRAINT `sessions_attendance_ibfk_2` FOREIGN KEY (`subscribers_id`) REFERENCES `subscribers` (`id`);

--
-- Constraints for table `sttaf`
--
ALTER TABLE `sttaf`
  ADD CONSTRAINT `sttaf_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `subscribers`
--
ALTER TABLE `subscribers`
  ADD CONSTRAINT `subscribers_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `trainer`
--
ALTER TABLE `trainer`
  ADD CONSTRAINT `user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
