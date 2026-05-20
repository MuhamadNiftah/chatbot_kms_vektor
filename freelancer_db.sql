-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 20, 2026 at 11:34 AM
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
-- Database: `freelancer_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `agents`
--

CREATE TABLE `agents` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama` varchar(255) NOT NULL,
  `hp` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `agents`
--

INSERT INTO `agents` (`id`, `nama`, `hp`, `email`, `foto`, `created_at`, `updated_at`) VALUES
(1, 'Budi Santoso', '081234567890', 'budi@prop2go.com', NULL, '2026-04-29 08:20:03', '2026-04-29 08:20:03'),
(2, 'Siti Aminah', '081299998888', 'siti@prop2go.com', NULL, '2026-04-29 08:20:03', '2026-04-29 08:20:03'),
(3, 'Andi Wijaya', '081122223333', 'andi@prop2go.com', NULL, '2026-04-29 08:20:03', '2026-04-29 08:20:03'),
(4, 'Maya Sari', '081344445555', 'maya@prop2go.com', NULL, '2026-04-29 08:20:03', '2026-04-29 08:20:03');

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `booking_date` date NOT NULL,
  `booking_time` varchar(255) NOT NULL,
  `duration` int(11) NOT NULL,
  `total_price` decimal(8,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bookings`
--

INSERT INTO `bookings` (`id`, `name`, `email`, `booking_date`, `booking_time`, `duration`, `total_price`, `created_at`, `updated_at`) VALUES
(1, 'Test User', 'test@example.com', '2026-05-04', '09:00', 1, 120.00, '2026-05-04 00:41:08', '2026-05-04 00:41:08'),
(2, 'Test User', 'test@example.com', '2026-05-04', '09:00', 1, 120.00, '2026-05-04 00:42:53', '2026-05-04 00:42:53');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `contacts`
--

CREATE TABLE `contacts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama` varchar(255) NOT NULL,
  `hp` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `pesan` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_04_29_063456_create_work_listings_table', 1),
(5, '2026_04_29_063456_create_work_proposals_table', 1),
(6, '2026_04_29_090722_add_google_id_to_users_table', 2),
(7, '2026_04_29_151435_create_properties_table', 3),
(8, '2026_04_29_151445_create_agents_table', 3),
(9, '2026_04_29_151501_create_news_table', 3),
(10, '2026_04_29_151511_create_contacts_table', 3),
(11, '2026_05_04_073625_create_modules_table', 4),
(12, '2026_05_04_073626_create_bookings_table', 4),
(13, '2026_05_04_073626_create_stories_table', 4),
(14, '2026_05_04_074414_create_orders_table', 5);

-- --------------------------------------------------------

--
-- Table structure for table `modules`
--

CREATE TABLE `modules` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `type` enum('free','paid') NOT NULL DEFAULT 'free',
  `price` decimal(8,2) NOT NULL DEFAULT 0.00,
  `downloads` int(11) NOT NULL DEFAULT 0,
  `icon` varchar(255) NOT NULL DEFAULT '?',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `modules`
--

INSERT INTO `modules` (`id`, `title`, `description`, `type`, `price`, `downloads`, `icon`, `created_at`, `updated_at`) VALUES
(1, 'Panduan Solat Lengkap', 'Rujukan lengkap solat fardhu & sunat beserta doa-doa pilihan.', 'free', 0.00, 1250, '📖', '2026-05-04 00:38:17', '2026-05-04 00:38:17'),
(2, 'Fiqh Wanita Modern', 'Panduan praktikal fiqh untuk wanita Muslimah di era kontemporari.', 'paid', 45.00, 450, '📚', '2026-05-04 00:38:17', '2026-05-04 00:38:17'),
(3, 'Tafsir Juzuk Amma', 'Tafsir ringkas yang mudah difahami untuk seisi keluarga.', 'paid', 80.00, 320, '🌙', '2026-05-04 00:38:17', '2026-05-04 00:38:17'),
(4, 'Updated Module', 'Test Desc', 'paid', 99.00, 0, '📖T', '2026-05-04 01:02:27', '2026-05-04 01:02:54');

-- --------------------------------------------------------

--
-- Table structure for table `news`
--

CREATE TABLE `news` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `judul` varchar(255) NOT NULL,
  `isi` text NOT NULL,
  `gambar` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `news`
--

INSERT INTO `news` (`id`, `judul`, `isi`, `gambar`, `created_at`, `updated_at`) VALUES
(1, 'Tips Membeli Rumah Pertama untuk Milenial', 'Membeli rumah pertama adalah langkah besar. Berikut adalah beberapa tips untuk membantu Anda menavigasi prosesnya...', NULL, '2026-04-29 08:20:03', '2026-04-29 08:20:03'),
(2, 'Perkembangan Pasar Properti Indonesia 2024', 'Pasar properti di Indonesia terus menunjukkan tren positif pasca pandemi. Investasi di Bali dan Jakarta tetap menjadi primadona...', NULL, '2026-04-29 08:20:03', '2026-04-29 08:20:03'),
(3, 'Cara Menghitung KPR agar Tidak Membebani Keuangan', 'Penting untuk mengetahui batasan finansial Anda sebelum mengambil cicilan jangka panjang. Simak perhitungannya di sini...', NULL, '2026-04-29 08:20:03', '2026-04-29 08:20:03');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `module_id` bigint(20) UNSIGNED NOT NULL,
  `customer_name` varchar(255) DEFAULT NULL,
  `customer_email` varchar(255) NOT NULL,
  `amount` decimal(8,2) NOT NULL,
  `currency` varchar(255) NOT NULL DEFAULT 'MYR',
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `module_id`, `customer_name`, `customer_email`, `amount`, `currency`, `status`, `created_at`, `updated_at`) VALUES
(1, 2, NULL, 'test@example.com', 45.00, 'MYR', 'completed', '2026-05-04 00:48:08', '2026-05-04 00:48:08'),
(2, 2, NULL, 'test@example.com', 45.00, 'MYR', 'completed', '2026-05-04 00:49:53', '2026-05-04 00:49:53');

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
-- Table structure for table `properties`
--

CREATE TABLE `properties` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `judul` varchar(255) NOT NULL,
  `harga` decimal(15,2) NOT NULL,
  `lokasi` varchar(255) NOT NULL,
  `tipe` varchar(255) NOT NULL,
  `deskripsi` text NOT NULL,
  `luas_tanah` int(11) NOT NULL,
  `luas_bangunan` int(11) NOT NULL,
  `kamar_tidur` int(11) NOT NULL,
  `kamar_mandi` int(11) NOT NULL,
  `gambar` varchar(255) DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `properties`
--

INSERT INTO `properties` (`id`, `judul`, `harga`, `lokasi`, `tipe`, `deskripsi`, `luas_tanah`, `luas_bangunan`, `kamar_tidur`, `kamar_mandi`, `gambar`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 'Rumah Mewah Minimalis di Pondok Indah', 15000000000.00, 'Jakarta Selatan', 'rumah', 'Rumah mewah dengan desain minimalis modern di kawasan elit Pondok Indah. Dekat dengan mall, sekolah internasional, dan rumah sakit.', 400, 350, 5, 4, NULL, 1, '2026-04-29 08:20:03', '2026-04-29 08:20:03'),
(2, 'Apartemen View Laut di Seminyak', 3500000000.00, 'Bali', 'apartemen', 'Nikmati sunset setiap hari dari balkon apartemen Anda. Fasilitas kolam renang infinity dan gym.', 80, 80, 2, 2, NULL, 1, '2026-04-29 08:20:03', '2026-04-29 08:20:03'),
(3, 'Ruko Strategis di Pusat Kota Medan', 2500000000.00, 'Medan', 'ruko', 'Ruko 3 lantai sangat cocok untuk kantor atau usaha kuliner. Parkir luas dan keamanan 24 jam.', 100, 250, 0, 3, NULL, 1, '2026-04-29 08:20:03', '2026-04-29 08:20:03'),
(4, 'Tanah Kavling di Canggu', 5000000000.00, 'Bali', 'tanah', 'Tanah kavling siap bangun di kawasan populer Canggu. Sangat cocok untuk investasi villa.', 1000, 0, 0, 0, NULL, 1, '2026-04-29 08:20:03', '2026-04-29 08:20:03');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('LqOyFt1x9fyeje5RGtJXzNIvfUBVYdJwUYarqG7f', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:150.0) Gecko/20100101 Firefox/150.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTUR4NTF3OWhLQjhSWk0zcGt4amhvU3pYZ1AzTVZGYUJ5aXNwY3ZPTSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7czo0OiJob21lIjt9fQ==', 1777882968),
('qNuh75hFG4xLF5n2UHit6fBzNfgRAtdXYoLLJYpd', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoicFZOOHdvdzhydDJVWkJmUzVyR2ZFdklmMjNyZmdzeWZ2NWh0b21YZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9yZWdpc3RlciI7czo1OiJyb3V0ZSI7czo4OiJyZWdpc3RlciI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjQ7fQ==', 1777882385);

-- --------------------------------------------------------

--
-- Table structure for table `stories`
--

CREATE TABLE `stories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `category` varchar(255) NOT NULL,
  `excerpt` text NOT NULL,
  `content` text DEFAULT NULL,
  `icon` varchar(255) NOT NULL DEFAULT '✨',
  `published_at` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `stories`
--

INSERT INTO `stories` (`id`, `title`, `category`, `excerpt`, `content`, `icon`, `published_at`, `created_at`, `updated_at`) VALUES
(1, 'Keajaiban Syukur', 'Tazkirah', 'Bagaimana kesyukuran mampu mengubah perspektif hidup kita...', NULL, '🤲', '2025-04-28', '2026-05-04 00:38:17', '2026-05-04 00:38:17'),
(2, 'Disiplin Menuntut Ilmu', 'Motivasi', 'Tips mengekalkan momentum dalam mencari keredhaan Allah...', NULL, '✨', '2025-04-22', '2026-05-04 00:38:17', '2026-05-04 00:38:17');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `google_id` varchar(255) DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `google_id`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'John Client', 'client@example.com', NULL, NULL, '$2y$12$0oKGztvyeXBDy1MAC1kg1ur6CYhv8JZxXjtSQOpEW6wpQLJg0Ea8.', NULL, '2026-04-28 23:37:00', '2026-04-28 23:37:00'),
(2, 'Jane Freelancer', 'freelancer@example.com', NULL, NULL, '$2y$12$ETjRhAaLups4Cr7DqTIv0uXUM2aHhcRbQ7YGHHXqnLm.bInlVdrri', NULL, '2026-04-28 23:37:01', '2026-04-28 23:37:01'),
(3, 'User Simulasi Sribu', 'simulasi@sribu.com', NULL, NULL, '$2y$12$WLCzbxLJnuewcSi1pSQU3.7A/Lo9TenT5tii90o0oYMrleZiSZCaW', NULL, '2026-04-29 02:12:20', '2026-04-29 02:12:20'),
(4, 'Admin', 'admin@gmail.com', NULL, NULL, '$2y$12$jSrm8u8U19BiHYgYEWrC6u2tWBSKEXCVmMYsOzuk5D79fftGv5yRq', NULL, '2026-05-04 00:54:15', '2026-05-04 00:54:15');

-- --------------------------------------------------------

--
-- Table structure for table `work_listings`
--

CREATE TABLE `work_listings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `budget` int(11) NOT NULL,
  `deadline` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `work_listings`
--

INSERT INTO `work_listings` (`id`, `user_id`, `title`, `description`, `budget`, `deadline`, `created_at`, `updated_at`) VALUES
(1, 1, 'Mobile App Design for E-commerce', 'We are looking for a creative UI/UX designer to create a modern and intuitive mobile app design for our new e-commerce platform. Requirements include 10+ screens, high-fidelity prototypes, and a full design system.', 1200, '2026-05-29', '2026-04-28 23:37:01', '2026-04-28 23:37:01'),
(2, 1, 'Laravel Backend Developer for API Integration', 'Need an expert Laravel developer to integrate several third-party APIs (Stripe, Twilio, SendGrid) into our existing application. Must be proficient with Eloquent, Service Patterns, and RESTful API best practices.', 2500, '2026-05-13', '2026-04-28 23:37:01', '2026-04-28 23:37:01'),
(3, 1, 'Social Media Manager for Tech Startup', 'Help us grow our brand on Twitter, LinkedIn, and Instagram. We need 3 posts per week per platform, community engagement, and monthly performance reports.', 800, '2026-06-28', '2026-04-28 23:37:01', '2026-04-28 23:37:01');

-- --------------------------------------------------------

--
-- Table structure for table `work_proposals`
--

CREATE TABLE `work_proposals` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `work_listing_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `proposal_text` text NOT NULL,
  `bid_amount` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `work_proposals`
--

INSERT INTO `work_proposals` (`id`, `work_listing_id`, `user_id`, `proposal_text`, `bid_amount`, `created_at`, `updated_at`) VALUES
(1, 1, 2, 'I have 5 years of experience in UI/UX design and have completed over 20 e-commerce projects. I can provide a high-quality design that converts.', 1100, '2026-04-28 23:37:01', '2026-04-28 23:37:01');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `agents`
--
ALTER TABLE `agents`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `agents_email_unique` (`email`);

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `modules`
--
ALTER TABLE `modules`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `news`
--
ALTER TABLE `news`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `orders_module_id_foreign` (`module_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `properties`
--
ALTER TABLE `properties`
  ADD PRIMARY KEY (`id`),
  ADD KEY `properties_user_id_foreign` (`user_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `stories`
--
ALTER TABLE `stories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `work_listings`
--
ALTER TABLE `work_listings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `work_listings_user_id_foreign` (`user_id`);

--
-- Indexes for table `work_proposals`
--
ALTER TABLE `work_proposals`
  ADD PRIMARY KEY (`id`),
  ADD KEY `work_proposals_work_listing_id_foreign` (`work_listing_id`),
  ADD KEY `work_proposals_user_id_foreign` (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `agents`
--
ALTER TABLE `agents`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `contacts`
--
ALTER TABLE `contacts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `modules`
--
ALTER TABLE `modules`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `news`
--
ALTER TABLE `news`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `properties`
--
ALTER TABLE `properties`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `stories`
--
ALTER TABLE `stories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `work_listings`
--
ALTER TABLE `work_listings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `work_proposals`
--
ALTER TABLE `work_proposals`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_module_id_foreign` FOREIGN KEY (`module_id`) REFERENCES `modules` (`id`);

--
-- Constraints for table `properties`
--
ALTER TABLE `properties`
  ADD CONSTRAINT `properties_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `work_listings`
--
ALTER TABLE `work_listings`
  ADD CONSTRAINT `work_listings_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `work_proposals`
--
ALTER TABLE `work_proposals`
  ADD CONSTRAINT `work_proposals_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `work_proposals_work_listing_id_foreign` FOREIGN KEY (`work_listing_id`) REFERENCES `work_listings` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
