-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 07, 2025 at 09:25 AM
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
-- Database: `stay`
--

-- --------------------------------------------------------

--
-- Table structure for table `college`
--

CREATE TABLE `college` (
  `cid` varchar(55) NOT NULL,
  `cname` varchar(255) NOT NULL,
  `add1` varchar(255) NOT NULL,
  `add2` varchar(255) NOT NULL,
  `city` varchar(100) NOT NULL,
  `state` varchar(100) NOT NULL,
  `pcode` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `college`
--

INSERT INTO `college` (`cid`, `cname`, `add1`, `add2`, `city`, `state`, `pcode`) VALUES
('1234', 'Interface', 'MCC B Block', 'Davanagere', 'Davanagere', 'Karnataka', '577007'),
('1304', 'Bapuji Institute of Hi-Tech Education (BIHE)', 'MBA College,Lake view campus', 'SS Layout', 'Davanagere', 'Karnataka', '577004'),
('3308', 'Davan', 'MCC B Block', 'Davanagere', 'Davanagere', 'Karnataka', '577007'),
('5678', 'AVK College', 'P J Extension', 'Akkamahadevi Road', 'Davanagere', 'Karnataka', '577002'),
('569', 'GMIT', 'PB Road ', 'DEVRAJ ARAS LAYOUT', 'Davanagere', 'Karnataka', '577006');

-- --------------------------------------------------------

--
-- Table structure for table `jay`
--

CREATE TABLE `jay` (
  `pgid` varchar(50) DEFAULT NULL,
  `pname` varchar(250) DEFAULT NULL,
  `state` varchar(150) DEFAULT NULL,
  `city` varchar(150) DEFAULT NULL,
  `college` varchar(250) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `jay`
--

INSERT INTO `jay` (`pgid`, `pname`, `state`, `city`, `college`) VALUES
('retet', 'etet', 'Karnataka', 'Davanagere', 'Bapuji Institute of Hi-Tech Education (BIHE)'),
('123r', 'Raju', 'Karnataka', 'Davanagere', 'Bapuji Institute of Hi-Tech Education (BIHE)'),
('b123', 'ba', 'Karnataka', 'Davanagere', 'Davan');

-- --------------------------------------------------------

--
-- Table structure for table `registration`
--

CREATE TABLE `registration` (
  `id` int(55) NOT NULL,
  `username` varchar(155) NOT NULL,
  `name` varchar(155) NOT NULL,
  `email` varchar(155) NOT NULL,
  `phone` int(10) NOT NULL,
  `gender` varchar(10) NOT NULL,
  `role` varchar(155) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `registration`
--

INSERT INTO `registration` (`id`, `username`, `name`, `email`, `phone`, `gender`, `role`) VALUES
(1, '', '', 'sanjays8139@gmail.com', 2147483647, 'M', ''),
(2, 'sanjay1', 'sanjay', 'sanjays8139@gmail.com', 2147483647, 'M', 'student'),
(3, 'sanju', 'sanj', 'sanjays8139@gmail.com', 2147483647, 'M', 'woner'),
(4, 'sanjay1', 'sanj', 'sanjays8139@gmail.com', 2147483647, 'M', 'student'),
(5, '123', 'abcd', 'abcd@gmal.com', 374309797, 'M', 'student'),
(6, '57', 'xyz', 'xyz@gmal.com', 723239009, 'F', 'woner'),
(7, 'sanjay1', 'Sanjay s', 'sanjay8139@gmail.com', 2147483647, 'M', 'student'),
(8, 'sanju', 'Sanjay s', 'sanjay8139@gmail.com', 2147483647, 'M', 'woner'),
(9, 'jay', 'Sanjay s', 'sanjay8139@gmail.com', 2147483647, 'M', 'woner');

-- --------------------------------------------------------

--
-- Table structure for table `security`
--

CREATE TABLE `security` (
  `username` varchar(155) NOT NULL,
  `password` varchar(155) NOT NULL,
  `role` varchar(155) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `security`
--

INSERT INTO `security` (`username`, `password`, `role`) VALUES
('123', '123', 'student'),
('57', '57', 'woner'),
('DVG_BIHE123', 'DVG@2004', 'admin'),
('DVG_BIHE456', 'DVG@2005', 'admin'),
('jay', 'jay', 'woner'),
('sanjay1', '123', 'student'),
('sanjay1', 'jay', 'student'),
('sanju', '543', 'woner'),
('sanju', 'ju', 'woner');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `college`
--
ALTER TABLE `college`
  ADD PRIMARY KEY (`cid`);

--
-- Indexes for table `registration`
--
ALTER TABLE `registration`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `security`
--
ALTER TABLE `security`
  ADD UNIQUE KEY `username` (`username`,`password`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `registration`
--
ALTER TABLE `registration`
  MODIFY `id` int(55) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
