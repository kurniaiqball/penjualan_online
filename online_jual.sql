-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Feb 24, 2026 at 03:25 AM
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
-- Database: `online_jual`
--

-- --------------------------------------------------------

--
-- Table structure for table `brg`
--

CREATE TABLE `brg` (
  `kode_brg` varchar(6) NOT NULL,
  `nama_brg` varchar(100) NOT NULL,
  `merk` varchar(30) NOT NULL,
  `harga` bigint NOT NULL,
  `jumlah` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `brg`
--

INSERT INTO `brg` (`kode_brg`, `nama_brg`, `merk`, `harga`, `jumlah`) VALUES
('10', 'hgfhfghg', 'fgfdg', 1, 2),
('11', 'gdg', 'rgefrg', 3, 4),
('2', 'gfbngfn', 'asus', 345342543, 45),
('3', 'hggfj', 'jh', 7876, 78),
('4', 'laptop', 'ff', 543, 5),
('5', 'trhtrh', 'tyhreth', 656, 7),
('6', 'laptop rog', 'asus', 2, 6),
('7', 'abc', 'def', 123, 456),
('8', 'gfhfgh', 'hgfhgfh', 5546, 1),
('9', 'ghfgdh', 'trytr', 1, 2);

-- --------------------------------------------------------

--
-- Table structure for table `trnsksi`
--

CREATE TABLE `trnsksi` (
  `kode_transaksi` varchar(10) NOT NULL,
  `kode_brg` varchar(6) NOT NULL,
  `nama_brg` varchar(100) NOT NULL,
  `harga` bigint NOT NULL,
  `jumlah` int NOT NULL,
  `total_bayar` bigint NOT NULL,
  `tanggal` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `trnsksi`
--

INSERT INTO `trnsksi` (`kode_transaksi`, `kode_brg`, `nama_brg`, `harga`, `jumlah`, `total_bayar`, `tanggal`) VALUES
('1', '2', 'sepeda', 2, 3, 4, '2026-02-02'),
('2', '6', 'laptop', 4, 2, 3, '2026-02-01'),
('3', '5', 'lighl', 1, 2, 3, '2026-02-03'),
('4', '3', 'ynyu', 8, 7, 6, '2026-02-01'),
('5', '7', 'abcdefghi', 321, 654, 987, '2026-02-01'),
('6', '11', 'gdg', 3, 1, 3, '2026-02-24');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `brg`
--
ALTER TABLE `brg`
  ADD PRIMARY KEY (`kode_brg`);

--
-- Indexes for table `trnsksi`
--
ALTER TABLE `trnsksi`
  ADD PRIMARY KEY (`kode_transaksi`),
  ADD UNIQUE KEY `kode_brg` (`kode_brg`) USING BTREE;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `trnsksi`
--
ALTER TABLE `trnsksi`
  ADD CONSTRAINT `trnsksi_ibfk_1` FOREIGN KEY (`kode_brg`) REFERENCES `brg` (`kode_brg`) ON DELETE RESTRICT ON UPDATE RESTRICT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
