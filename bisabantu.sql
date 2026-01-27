-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Jan 27, 2026 at 03:22 AM
-- Server version: 9.1.0
-- PHP Version: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `bisabantu`
--

-- --------------------------------------------------------

--
-- Table structure for table `donations`
--

DROP TABLE IF EXISTS `donations`;
CREATE TABLE IF NOT EXISTS `donations` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci,
  `target` int NOT NULL,
  `gambar` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `donations`
--

INSERT INTO `donations` (`id`, `name`, `message`, `target`, `gambar`, `created_at`, `updated_at`) VALUES
(3, 'Banjir', 'Ayo bantu mereka', 1000000000, '1752757953_istockphoto-1327617934-612x612.jpg', '2025-07-17 06:12:33', '2025-07-17 06:12:33'),
(4, 'Anak Panti Asuhan', 'Ayo sumbangkan sedikit rezeki anda untuk anak-anak di panti asuhan!', 100000000, '1752758203_Gambar-WhatsApp-2025-03-09-pukul-15.16.11_c757c81a-scaled.jpg', '2025-07-17 06:16:43', '2025-07-17 06:16:43'),
(5, 'Pembangunan Sekolah di Papua', 'Ayo bantu anak-anak di papua agar bisa bersekolah!', 2000000000, '1752758517_6d5ec67fd60fce4241f64e6d2323e033-20180724062412.jpg', '2025-07-17 06:21:57', '2025-07-17 06:22:20');

-- --------------------------------------------------------

--
-- Table structure for table `donaturs`
--

DROP TABLE IF EXISTS `donaturs`;
CREATE TABLE IF NOT EXISTS `donaturs` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `donation_id` bigint UNSIGNED DEFAULT NULL,
  `nama` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pesan` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_donasi` bigint NOT NULL,
  `tipe_bayar` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `donaturs_donation_id_foreign` (`donation_id`)
) ENGINE=MyISAM AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `donaturs`
--

INSERT INTO `donaturs` (`id`, `donation_id`, `nama`, `pesan`, `total_donasi`, `tipe_bayar`, `created_at`, `updated_at`) VALUES
(11, 5, 'raffiakbar', 'semoga pendidikannya maju', 200000, 'Gopay', '2025-07-17 23:21:50', '2025-07-17 23:21:50'),
(12, 5, 'raffiakbar', 'aminn', 500000000, 'BCA Virtual Account', '2025-07-17 23:25:16', '2025-07-17 23:25:16'),
(13, 4, 'Arga11', 'tolong jangan sakit lagi ya', 1000000, 'Gopay', '2025-07-17 23:30:11', '2025-07-17 23:30:11'),
(14, 4, 'lialucu', 'mau nyoba', 1000000, 'Dana', '2025-07-17 23:34:24', '2025-07-17 23:34:24'),
(15, 3, 'lialucu', 'awas banjir', 1200000000, 'BCA Virtual Account', '2025-07-17 23:36:00', '2025-07-17 23:36:00'),
(16, 5, 'denis', 'semoga berkah', 100000, 'Dana', '2025-07-17 23:40:52', '2025-07-17 23:40:52'),
(17, 5, 'ijat', 'asdfghjk', 1, 'BCA Virtual Account', '2025-07-17 23:44:24', '2025-07-17 23:44:24'),
(18, 5, 'falrafa4', 'semoga sukses', 2500000, 'Dana', '2025-07-17 23:48:14', '2025-07-17 23:48:14'),
(19, 5, 'falrafa4', 'sukses', 300000000, 'Gopay', '2025-07-17 23:49:05', '2025-07-17 23:49:05'),
(20, 5, '123', 'sekolah', 40000000000, 'BCA Virtual Account', '2025-07-17 23:52:04', '2025-07-17 23:52:04'),
(21, 4, 'namey', 'semoga berkah', 1000000, 'BCA Virtual Account', '2025-07-17 23:57:15', '2025-07-17 23:57:15'),
(22, 4, 'lalaa', 'halo', 12000, 'Gopay', '2025-07-17 23:59:34', '2025-07-17 23:59:34'),
(23, 5, 'quin', 'semangat sekolahnya', 1000000, 'Dana', '2025-07-18 00:04:07', '2025-07-18 00:04:07'),
(24, 4, 'gabe', 'esdfgyhuijkopl', 11236544, 'Gopay', '2025-07-18 00:08:47', '2025-07-18 00:08:47'),
(25, 4, 'hhhteetheth', 'testt123', 16000, 'Dana', '2025-07-18 00:15:28', '2025-07-18 00:15:28');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `migration` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '2024_05_29_160306_create_donaturs_table', 1),
(3, '2025_07_15_022035_create_donations_table', 1),
(4, '2025_07_15_132601_add_donation_id_to_donaturs_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
CREATE TABLE IF NOT EXISTS `sessions` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('9eftRdCoAj4DRIOpOXwRgYDAE3uDvql0KM8kOHYI', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZnBpRG5Ob1JHaGpxY1liYUxZanVtRmNnVjhFZUFvUlJpaWw1OGNJcSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1754028743),
('kc0XPHESDXng5j42IYDBW8R1Q2xT8CvVH4kAoRza', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiclFpTmV0VkxxaW5GZVhpcG5vTml2b05zNjRDQkkxUEVkZHA2RXFuSSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1769484046);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `jenisAkun` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `username` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_username_unique` (`username`)
) ENGINE=MyISAM AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `jenisAkun`, `username`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'admin', NULL, '$2y$12$94tT7m87AhmQwe9MY5vAo.RQCeVf1hnfJ8LVvrblLE8VuEhvRgVlW', NULL, '2025-07-16 01:08:37', NULL),
(11, 'guest', 'denis', NULL, '$2y$12$R.Hrr4riEG3.Jc5wjdgm3OVnihXMGnrEbKXThGgMF/sDZjvyGgf7a', NULL, '2025-07-17 23:39:43', '2025-07-17 23:39:43'),
(8, 'guest', 'raffiakbar', NULL, '$2y$12$1sF1FHaBXUwfkLp6nMVQweFFKg7UA74MhtZjcu5YJkROrYBVrxDYC', NULL, '2025-07-17 23:20:39', '2025-07-17 23:20:39'),
(9, 'guest', 'Arga11', NULL, '$2y$12$8SSZUQhoqrEkTKLD3dPURu/PgSeFxQpbjgR0RIG5bZzG51A/sE4Zi', NULL, '2025-07-17 23:29:25', '2025-07-17 23:29:25'),
(10, 'guest', 'lialucu', NULL, '$2y$12$TJBKViK2UoKTFF8dMwFXROZbs28DstDCFiKvTq.DSAADdZYHDsGKe', NULL, '2025-07-17 23:33:20', '2025-07-17 23:33:20'),
(12, 'guest', 'ijat', NULL, '$2y$12$5n75E0DIQqxalR4Zh.nCIuM1OQfLG7hMvDyyj.19NhRSSNOh4NQpS', NULL, '2025-07-17 23:43:19', '2025-07-17 23:43:19'),
(13, 'guest', 'falrafa4', NULL, '$2y$12$MSgS7mwOo3LbmLQR01ic.eX5ZHF4kaqAu4vx77qqux6SaEut8Rno.', NULL, '2025-07-17 23:47:23', '2025-07-17 23:47:23'),
(14, 'guest', '123', NULL, '$2y$12$Ql16yAy3A2zPsc9AllMZr.9zVfvp0QqVIgCVqBRSb.w1IYXT6SRgS', NULL, '2025-07-17 23:51:06', '2025-07-17 23:51:06'),
(15, 'guest', 'namey', NULL, '$2y$12$eaurNwcWxEQQHFqYKDFvweiScYr7/Xxa5AjmDEb5ht/BuYScszJCO', NULL, '2025-07-17 23:55:11', '2025-07-17 23:55:11'),
(16, 'guest', 'lalaa', NULL, '$2y$12$lMWxOe/winkz/SD0XVeUv.q3XKPtsOpuDG10snIjVkDqxd0XErorS', NULL, '2025-07-17 23:58:44', '2025-07-17 23:58:44'),
(17, 'guest', 'quin', NULL, '$2y$12$nxzLz8wbXrz4R.ACrjagwOQI12Flqy5BZypXRD.eJCilrrsBw/kEW', NULL, '2025-07-18 00:02:53', '2025-07-18 00:02:53'),
(18, 'guest', 'gabe', NULL, '$2y$12$/ppoHPptl6wqhdScuFkvGOlSxmErL7syuXZNr.6iHsNfXTfYHIdkS', NULL, '2025-07-18 00:07:07', '2025-07-18 00:07:07');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
