-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 20, 2026 at 03:22 PM
-- Server version: 8.0.30
-- PHP Version: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_pwd_2611500071`
--

-- --------------------------------------------------------

--
-- Table structure for table `tbl_kontak_2611500071`
--

CREATE TABLE `tbl_kontak_2611500071` (
  `id` int NOT NULL,
  `nama` varchar(50) NOT NULL,
  `email` varchar(255) NOT NULL,
  `semester` tinyint NOT NULL,
  `tanggal` date NOT NULL,
  `jenis_pesan` varchar(20) NOT NULL,
  `minat` varchar(50) NOT NULL,
  `prodi` varchar(2) NOT NULL,
  `pesan` varchar(300) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tbl_kontak_2611500071`
--

INSERT INTO `tbl_kontak_2611500071` (`id`, `nama`, `email`, `semester`, `tanggal`, `jenis_pesan`, `minat`, `prodi`, `pesan`) VALUES
(1, 'Jordi Prayuda', 'jordi@gmail.com', 2, '2026-11-20', 'saran', 'HTML, CSS', 'TI', 'Halo, ini data contoh P10'),
(2, 'Jordi Prayuda', 'jordibly@gmail.com', 2, '2026-12-06', 'saran', 'HTML', 'TI', 'tes update P14'),
(3, 'Jordi Prayuda', 'jordi@gmail.com', 14, '2026-12-06', 'pertanyaan', 'HTML, CSS', 'TI', 'mabar sampe mampus'),
(4, 'Jordi Prayuda', 'jordi@gmail.com', 2, '2026-12-13', 'pertanyaan', 'CSS', 'TI', 'vftftf'),
(5, 'Jordi Prayuda', 'jordi@gmail.com', 2, '2026-02-20', 'pertanyaan', 'HTML', 'TI', 'jbhgg'),
(6, 'Jordi Prayuda', 'jordi@gmail.com', 2, '2026-12-06', 'pertanyaan', 'HTML, CSS', 'TI', 'yahaha hayuk mending mabar'),
(7, 'Jordi Prayuda', 'jordi@gmail.com', 2, '2026-12-06', 'pertanyaan', 'HTML, CSS', 'TI', 'ff game burik'),
(8, 'Jordi Prayuda', 'jordibly@gmail.com', 2, '2026-12-06', 'saran', 'HTML', 'TI', 'aku mau nasi padang'),
(9, 'Jordi Prayuda', 'jordi@gmail.com', 2, '2026-12-13', 'pertanyaan', 'CSS', 'TI', 'mending mabar yakan\r\nHayyuk');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tbl_kontak_2611500071`
--
ALTER TABLE `tbl_kontak_2611500071`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tbl_kontak_2611500071`
--
ALTER TABLE `tbl_kontak_2611500071`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
