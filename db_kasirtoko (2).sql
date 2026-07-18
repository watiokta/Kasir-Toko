-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 18, 2026 at 07:11 AM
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
-- Database: `db_kasirtoko`
--

-- --------------------------------------------------------

--
-- Table structure for table `detil_penjualans`
--

CREATE TABLE `detil_penjualans` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `penjualan_id` bigint(20) UNSIGNED NOT NULL,
  `produk_id` bigint(20) UNSIGNED NOT NULL,
  `jumlah` int(10) UNSIGNED NOT NULL,
  `harga_produk` int(10) UNSIGNED NOT NULL,
  `subtotal` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `detil_penjualans`
--

INSERT INTO `detil_penjualans` (`id`, `penjualan_id`, `produk_id`, `jumlah`, `harga_produk`, `subtotal`) VALUES
(1, 1, 1, 1, 5000, 5000),
(2, 1, 2, 1, 3500, 3500),
(3, 2, 1, 1, 5000, 10000),
(4, 2, 2, 1, 3500, 3500),
(5, 4, 2, 3, 3500, 10500),
(6, 4, 1, 2, 5000, 10000),
(8, 5, 2, 2, 3500, 7000),
(9, 5, 1, 3, 5000, 15000),
(10, 6, 1, 1, 5000, 5000),
(11, 7, 2, 1, 3500, 3500),
(12, 8, 7, 1, 5000, 5000),
(13, 8, 2, 1, 3500, 3500),
(14, 8, 1, 1, 5000, 5000),
(15, 9, 2, 1, 3500, 3500),
(16, 10, 1, 5, 5000, 25000),
(17, 11, 1, 1, 5000, 5000),
(18, 12, 2, 1, 3500, 3500),
(19, 18, 2, 1, 3500, 3500),
(20, 19, 1, 1, 5000, 5000),
(21, 20, 1, 1, 5000, 5000),
(22, 20, 6, 1, 2000, 2000),
(23, 20, 7, 1, 5000, 5000),
(24, 21, 1, 1, 5000, 5000),
(25, 22, 1, 1, 5000, 5000),
(26, 22, 6, 1, 2000, 2000),
(27, 23, 1, 1, 5000, 5000),
(28, 24, 1, 1, 5000, 5000),
(29, 25, 7, 1, 5000, 5000);

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `kategoris`
--

CREATE TABLE `kategoris` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama_kategori` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kategoris`
--

INSERT INTO `kategoris` (`id`, `nama_kategori`) VALUES
(1, 'Makanan'),
(2, 'Minuman'),
(4, 'Barang');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2026_01_25_143434_create_pelanggans_table', 1),
(6, '2026_01_26_095940_create_kategoris_table', 1),
(7, '2026_01_27_162853_create_produks_table', 1),
(8, '2026_01_31_103957_create_stoks_table', 1),
(9, '2026_01_31_132938_create_penjualans_table', 1),
(10, '2026_01_31_133017_create_detil_penjualans_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pelanggans`
--

CREATE TABLE `pelanggans` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama` varchar(255) NOT NULL,
  `alamat` tinytext DEFAULT NULL,
  `nomor_tlp` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pelanggans`
--

INSERT INTO `pelanggans` (`id`, `nama`, `alamat`, `nomor_tlp`) VALUES
(1, 'Dodo Sidodo', 'Padaherang', '082288877766'),
(2, 'Hanifah', 'Kalipucang', '082288866677'),
(4, 'Wati Oktaviani', 'Padaherang', '0823456780'),
(5, 'Umum', '', '');

-- --------------------------------------------------------

--
-- Table structure for table `penjualans`
--

CREATE TABLE `penjualans` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `pelanggan_id` bigint(20) UNSIGNED DEFAULT NULL,
  `nomor_transaksi` varchar(255) NOT NULL,
  `tanggal` datetime NOT NULL,
  `subtotal` int(10) UNSIGNED NOT NULL,
  `pajak` int(10) UNSIGNED NOT NULL,
  `total` int(10) UNSIGNED NOT NULL,
  `tunai` int(10) UNSIGNED NOT NULL,
  `kembalian` bigint(20) UNSIGNED NOT NULL,
  `status` enum('selesai','batal') NOT NULL DEFAULT 'selesai'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `penjualans`
--

INSERT INTO `penjualans` (`id`, `user_id`, `pelanggan_id`, `nomor_transaksi`, `tanggal`, `subtotal`, `pajak`, `total`, `tunai`, `kembalian`, `status`) VALUES
(1, 1, 1, '202603270001', '2026-03-27 15:11:47', 8500, 850, 9350, 10000, 650, 'selesai'),
(2, 2, 2, '202603270002', '2026-03-27 15:11:47', 13500, 1350, 14850, 20000, 5150, 'selesai'),
(3, 1, 1, '202603280003', '2026-03-28 09:17:15', 22000, 2200, 24200, 24200, 0, 'batal'),
(4, 1, 1, '202603280004', '2026-03-28 09:19:17', 22000, 2200, 24200, 24200, 0, 'batal'),
(5, 1, 1, '202604130005', '2026-04-13 13:28:38', 22000, 2200, 24200, 30000, 5800, 'selesai'),
(6, 1, 1, '202604130006', '2026-04-13 13:36:36', 5000, 500, 5500, 30000, 24500, 'selesai'),
(7, 1, NULL, '202604190007', '2026-04-19 10:14:25', 3500, 700, 4200, 24200, 20000, 'selesai'),
(8, 1, 5, '202604190008', '2026-04-19 10:49:02', 13500, 2700, 16200, 20000, 3800, 'selesai'),
(9, 1, 5, '202604190009', '2026-04-19 11:06:19', 3500, 700, 4200, 5000, 800, 'selesai'),
(10, 1, 5, '202604190010', '2026-04-19 11:26:17', 25000, 5000, 30000, 30000, 0, 'batal'),
(11, 1, 5, '202604190011', '2026-04-19 12:46:06', 5000, 1000, 6000, 7000, 1000, 'selesai'),
(12, 1, 5, '202604190012', '2026-04-19 13:00:44', 3500, 700, 4200, 5000, 800, 'selesai'),
(13, 1, 5, '202604190013', '2026-04-19 13:00:45', 0, 0, 0, 5000, 5000, 'selesai'),
(14, 1, 5, '202604190014', '2026-04-19 13:00:45', 0, 0, 0, 5000, 5000, 'selesai'),
(15, 1, 5, '202604190015', '2026-04-19 13:00:45', 0, 0, 0, 5000, 5000, 'selesai'),
(16, 1, 5, '202604190016', '2026-04-19 13:00:46', 0, 0, 0, 5000, 5000, 'selesai'),
(17, 1, 5, '202604190017', '2026-04-19 13:00:46', 0, 0, 0, 5000, 5000, 'selesai'),
(18, 1, 5, '202604190018', '2026-04-19 13:01:23', 3500, 700, 4200, 5000, 800, 'selesai'),
(19, 1, 1, '202604190019', '2026-04-19 13:02:19', 5000, 1000, 6000, 7000, 1000, 'batal'),
(20, 1, 5, '202604190020', '2026-04-19 13:10:58', 12000, 2400, 14400, 15000, 600, 'selesai'),
(21, 1, 5, '202604200021', '2026-04-20 13:23:44', 5000, 1000, 6000, 7000, 1000, 'batal'),
(22, 1, 5, '202604200022', '2026-04-20 13:33:50', 7000, 840, 7840, 10000, 2160, 'selesai'),
(23, 1, 5, '202605110023', '2026-05-11 10:39:41', 5000, 600, 5600, 7000, 1400, 'selesai'),
(24, 1, 5, '202605110024', '2026-05-11 10:41:51', 5000, 600, 5600, 7000, 1400, 'selesai'),
(25, 1, 5, '202605110025', '2026-05-11 10:42:57', 5000, 600, 5600, 7000, 1400, 'selesai');

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `produks`
--

CREATE TABLE `produks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `kategori_id` bigint(20) UNSIGNED NOT NULL,
  `kode_produk` varchar(255) NOT NULL,
  `nama_produk` varchar(255) NOT NULL,
  `harga` int(10) UNSIGNED NOT NULL,
  `stok` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `produks`
--

INSERT INTO `produks` (`id`, `kategori_id`, `kode_produk`, `nama_produk`, `harga`, `stok`) VALUES
(1, 1, '1001', 'Chiki Taro', 5000, 295),
(2, 2, '1002', 'Le Mineral', 3500, 2098),
(6, 1, '1003', 'coki - coki', 2000, 48),
(7, 1, '1004', 'Sari Roti', 5000, 98);

-- --------------------------------------------------------

--
-- Table structure for table `stoks`
--

CREATE TABLE `stoks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `produk_id` bigint(20) UNSIGNED NOT NULL,
  `nama_suplier` varchar(255) NOT NULL,
  `jumlah` int(10) UNSIGNED NOT NULL,
  `tanggal` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `stoks`
--

INSERT INTO `stoks` (`id`, `produk_id`, `nama_suplier`, `jumlah`, `tanggal`) VALUES
(1, 1, 'Toko Haji Usman', 250, '2026-03-20'),
(2, 2, 'Agen Le Mineral', 100, '2026-03-20'),
(3, 2, 'Agen Le Mineral', 2000, '2026-04-13'),
(4, 1, 'Agen Le Mineral', 50, '2026-04-13'),
(5, 6, 'Warung Bi Nok', 50, '2026-04-19'),
(6, 7, 'PT Nippon Indosari Corpindo Tbk', 100, '2026-04-19');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama` varchar(255) NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','petugas') NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `nama`, `username`, `password`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Administrator', 'admin', '$2y$10$wZhDgWb9KVkT0Gtp2fakI.Isqfa1K/hUp9K0lYy0bOs9QDuOMMJu2', 'admin', NULL, '2026-03-27 08:11:47', '2026-03-27 08:11:47'),
(2, 'Petugas', 'petugas', '$2y$10$o8p9FnPyqzbA/G6tFNewLuimC8uqYsXsAeXXOWV/Q30Wa5g57z19O', 'petugas', NULL, '2026-03-27 08:11:47', '2026-03-27 08:11:47');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `detil_penjualans`
--
ALTER TABLE `detil_penjualans`
  ADD PRIMARY KEY (`id`),
  ADD KEY `detil_penjualans_penjualan_id_foreign` (`penjualan_id`),
  ADD KEY `detil_penjualans_produk_id_foreign` (`produk_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `kategoris`
--
ALTER TABLE `kategoris`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `pelanggans`
--
ALTER TABLE `pelanggans`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `penjualans`
--
ALTER TABLE `penjualans`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `penjualans_nomor_transaksi_unique` (`nomor_transaksi`),
  ADD KEY `penjualans_user_id_foreign` (`user_id`),
  ADD KEY `penjualans_pelanggan_id_foreign` (`pelanggan_id`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `produks`
--
ALTER TABLE `produks`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `produks_kode_produk_unique` (`kode_produk`),
  ADD KEY `produks_kategori_id_foreign` (`kategori_id`);

--
-- Indexes for table `stoks`
--
ALTER TABLE `stoks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `stoks_produk_id_foreign` (`produk_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_username_unique` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `detil_penjualans`
--
ALTER TABLE `detil_penjualans`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `kategoris`
--
ALTER TABLE `kategoris`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `pelanggans`
--
ALTER TABLE `pelanggans`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `penjualans`
--
ALTER TABLE `penjualans`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `produks`
--
ALTER TABLE `produks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `stoks`
--
ALTER TABLE `stoks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `detil_penjualans`
--
ALTER TABLE `detil_penjualans`
  ADD CONSTRAINT `detil_penjualans_penjualan_id_foreign` FOREIGN KEY (`penjualan_id`) REFERENCES `penjualans` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION,
  ADD CONSTRAINT `detil_penjualans_produk_id_foreign` FOREIGN KEY (`produk_id`) REFERENCES `produks` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION;

--
-- Constraints for table `penjualans`
--
ALTER TABLE `penjualans`
  ADD CONSTRAINT `penjualans_pelanggan_id_foreign` FOREIGN KEY (`pelanggan_id`) REFERENCES `pelanggans` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION,
  ADD CONSTRAINT `penjualans_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION;

--
-- Constraints for table `produks`
--
ALTER TABLE `produks`
  ADD CONSTRAINT `produks_kategori_id_foreign` FOREIGN KEY (`kategori_id`) REFERENCES `kategoris` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION;

--
-- Constraints for table `stoks`
--
ALTER TABLE `stoks`
  ADD CONSTRAINT `stoks_produk_id_foreign` FOREIGN KEY (`produk_id`) REFERENCES `produks` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
