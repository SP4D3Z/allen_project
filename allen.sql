-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 26, 2025 at 01:36 PM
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
-- Database: `allen`
--

DELIMITER $$
--
-- Procedures
--
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_add_employee` (IN `p_firstname` VARCHAR(50), IN `p_lastname` VARCHAR(50), IN `p_gender` VARCHAR(10), IN `p_email` VARCHAR(100), IN `p_password` VARCHAR(255))   BEGIN
    DECLARE generated_username VARCHAR(50);
    
    -- Validate password length
    IF LENGTH(p_password) < 8 THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Password must be at least 8 characters';
    END IF;
    
    -- Validate email format
    IF p_email NOT LIKE '%@%.%' THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Invalid email format';
    END IF;
    
    -- Generate username (first 3 of lastname + first 2 of firstname)
    SET generated_username = CONCAT(
        LOWER(SUBSTRING(p_lastname, 1, 3)), 
        LOWER(SUBSTRING(p_firstname, 1, 2))
    );
    
    -- Insert with SHA1 password
    INSERT INTO R (firstname, lastname, username, gender, email, password)
    VALUES (
        p_firstname, 
        p_lastname, 
        generated_username, 
        p_gender, 
        p_email, 
        SHA1(p_password)
    );
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `r`
--

CREATE TABLE `r` (
  `id` int(11) NOT NULL,
  `emp_id` varchar(10) DEFAULT NULL,
  `firstname` varchar(50) NOT NULL,
  `lastname` varchar(50) NOT NULL,
  `username` varchar(50) DEFAULT NULL,
  `gender` enum('Male','Female','Other') NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `r`
--

INSERT INTO `r` (`id`, `emp_id`, `firstname`, `lastname`, `username`, `gender`, `email`, `password`, `created_at`) VALUES
(1, 'EMP00001', 'Allen', 'Briones', 'brial', 'Male', 'allengabrielbriones@gmail.com', '9fde6ce8535874291c97037fbb61114bb46509f6', '2025-05-28 06:50:35');

--
-- Triggers `r`
--
DELIMITER $$
CREATE TRIGGER `before_R_insert` BEFORE INSERT ON `r` FOR EACH ROW BEGIN
    -- Get the next auto-increment value
    DECLARE next_id INT;
    SELECT AUTO_INCREMENT INTO next_id
    FROM information_schema.TABLES
    WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'R';
    
    -- Set the emp_id
    SET NEW.emp_id = CONCAT('EMP', LPAD(next_id, 5, '0'));
END
$$
DELIMITER ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `r`
--
ALTER TABLE `r`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `r`
--
ALTER TABLE `r`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
