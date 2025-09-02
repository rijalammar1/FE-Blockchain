-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 02, 2025 at 04:11 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `laravel1`
--

-- --------------------------------------------------------

--
-- Table structure for table `campaigns`
--

CREATE TABLE `campaigns` (
  `id` char(36) NOT NULL,
  `project_id` char(36) NOT NULL,
  `campaign_code` varchar(255) NOT NULL,
  `approved_amount` decimal(20,2) NOT NULL,
  `offered_token_amount` decimal(20,0) NOT NULL,
  `price_per_unit` decimal(20,2) NOT NULL,
  `minimum_purchase` decimal(20,0) NOT NULL,
  `maximum_purchase` decimal(20,0) NOT NULL,
  `fundraising_period_start` date DEFAULT NULL,
  `fundraising_period_end` date DEFAULT NULL,
  `on_going_period_start` date DEFAULT NULL,
  `on_going_period_end` date DEFAULT NULL,
  `sold_token_amount` decimal(20,0) NOT NULL DEFAULT 0,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `campaigns`
--

INSERT INTO `campaigns` (`id`, `project_id`, `campaign_code`, `approved_amount`, `offered_token_amount`, `price_per_unit`, `minimum_purchase`, `maximum_purchase`, `fundraising_period_start`, `fundraising_period_end`, `on_going_period_start`, `on_going_period_end`, `sold_token_amount`, `status`, `created_at`, `updated_at`) VALUES
('9c88bf02-0b89-418d-b599-0918535f65ed', '9c88be9d-e2b9-4c38-a1a5-a8456f7d1e04', 'C20240716-1', 10000000.00, 100, 100000.00, 1, 10, '2024-07-16', '2024-10-20', '2024-11-25', '2024-12-25', 0, 'closed', '2024-07-16 06:29:00', '2025-07-30 01:58:33'),
('9c88ec5f-dfe2-4fbb-bbbb-8747923defd1', '9c88ec12-e5f9-412d-a89a-7ff9b5213386', 'C20240716-2', 10000000.00, 100, 100000.00, 1, 10, '2024-07-16', '2024-10-16', '2024-11-20', '2024-12-20', 0, 'closed', '2024-07-16 08:35:51', '2025-07-30 01:58:33'),
('9c89649e-d82a-40bc-b508-5d79581b6d86', '9c896460-f6e7-4bef-9296-44c4ba221fc5', 'C20240716-3', 10000000.00, 100, 100000.00, 5, 10, '2024-07-16', '2024-10-16', '2024-11-25', '2024-12-25', 0, 'closed', '2024-07-16 14:12:05', '2025-07-30 01:58:33'),
('9c897e57-044f-4ac0-9285-e0f3201d62cf', '9c897e1b-d589-4b03-b1a2-2929d66096ba', 'C20240716-4', 20000000.00, 200, 100000.00, 5, 10, '2024-07-16', '2024-10-16', '2024-11-20', '2024-12-20', 55, 'closed', '2024-07-16 15:24:00', '2025-07-30 01:58:33'),
('9c8ae123-ace2-41f5-8273-d9295ab86b5c', '9c8add5d-7be5-4a95-a761-7060d4ffa4e4', 'C20240717-5', 10000000.00, 100, 100000.00, 5, 10, '2024-07-17', '2024-10-17', '2024-11-20', '2024-12-20', 5, 'closed', '2024-07-17 07:56:06', '2025-07-30 01:58:33'),
('9c8f299a-c41f-48c7-859d-0d8c43ab54bb', '9c8f28c6-6b8c-4010-b072-ecf759576ed3', 'C20240719-6', 10000000.00, 100, 100000.00, 5, 10, '2024-07-19', '2024-10-19', '2024-11-29', '2024-12-29', 25, 'closed', '2024-07-19 11:02:02', '2025-07-30 01:58:33'),
('9cc6b083-73dd-4971-92b7-ed4178266ca9', '9cc6af29-8ea4-430a-bc1a-d94adfee8be3', 'C20240816-7', 20000000.00, 200, 100000.00, 1, 10, '2024-08-16', '2024-10-16', '2024-11-16', '2024-12-16', 19, 'closed', '2024-08-16 01:29:48', '2025-07-30 01:58:33'),
('9cc760ac-7c59-401f-9420-6f4f374d2ee8', '9cc75fb6-421f-414f-a764-ea82ff845d12', 'C20240816-8', 20000000.00, 200, 100000.00, 1, 10, '2024-08-16', '2024-10-16', '2024-11-20', '2024-12-20', 32, 'closed', '2024-08-16 09:42:23', '2025-07-30 01:58:33'),
('9ced9d62-3aa9-4987-91ce-c9b211e1189f', '9ced9cc4-2433-4427-ab69-d51e5e3e286e', 'C20240904-9', 20000000.00, 200, 100000.00, 5, 10, '2024-09-04', '2024-10-04', '2024-11-10', '2024-12-20', 5, 'closed', '2024-09-04 09:53:36', '2025-07-30 01:58:33'),
('9ceda0af-cb32-46aa-9d51-d836a3d90bf2', '9ced9f25-cdcd-4a6a-98fd-cbe04dbea778', 'C20240904-10', 20000000.00, 200, 100000.00, 5, 10, NULL, NULL, NULL, NULL, 0, 'pending', '2024-09-04 10:02:50', '2024-09-04 10:02:50'),
('9d75ffe0-b39b-42d7-a12a-b2f2525f5a3f', '9d75ff80-5690-4e27-ba73-ecbf1fef48e5', 'C20241111-11', 20000000.00, 100, 200000.00, 5, 10, '2024-11-11', '2024-11-21', '2024-11-25', '2024-11-30', 5, 'closed', '2024-11-11 05:01:36', '2025-07-30 01:58:33'),
('9e1f44ff-ab3d-4c00-940d-bc59d72b0153', '9e1f44a3-4f51-428b-bec8-55c268b15025', 'C20250203-12', 200000000.00, 100, 2000000.00, 5, 10, '2025-03-10', '2025-03-20', '2025-04-12', '2025-04-20', 0, 'closed', '2025-02-03 08:29:47', '2025-07-30 01:58:33'),
('9f72d79c-9984-40e7-9065-c7d96bd5c743', '9f72d73c-0348-4f88-91ec-adc292d9e6e5', 'C20250722-13', 10000000.00, 100, 100000.00, 1, 10, '2025-07-01', '2025-07-15', '2025-07-22', '2025-07-31', 0, 'closed', '2025-07-22 03:45:24', '2025-08-22 02:43:07'),
('9f72d917-598b-4cdf-bfaa-e9219f38f2d9', '9f72d8e4-70d1-4526-abfd-60aa34ed5ce8', 'C20250722-14', 1000000.00, 100, 10000.00, 5, 10, '2025-07-22', '2025-07-31', '2025-08-01', '2025-08-09', 10, 'closed', '2025-07-22 03:49:32', '2025-08-22 02:43:07'),
('9f82c4a5-5996-4e69-b667-325be825a510', '9f82c46a-26a6-4167-a41f-ef3476cd4f9e', 'C20250730-15', 10000000.00, 100, 100000.00, 5, 10, '2025-07-01', '2025-07-15', '2025-07-22', '2025-07-31', 0, 'closed', '2025-07-30 01:45:37', '2025-08-22 02:43:08'),
('9f82c97c-fbcd-4239-b6bc-7db3e6806ce8', '9f82c939-f250-4125-87a3-28bd72da5406', 'C20250730-16', 10000000.00, 100, 100000.00, 5, 10, '2025-07-30', '2025-08-06', '2025-08-13', '2025-08-20', 20, 'closed', '2025-07-30 01:59:09', '2025-08-22 02:43:08'),
('9fb11e26-cf4d-4f95-be50-8b30e10f732f', '9fb11dc6-8e75-4f98-b500-7781b2ae47a8', 'C20250822-17', 1000000.00, 10, 100000.00, 5, 10, '2025-08-22', '2025-08-29', '2025-09-05', '2025-09-12', 10, 'on_fundraising', '2025-08-22 02:43:58', '2025-09-02 12:34:44'),
('9fb16c56-f0dd-4d16-86c7-b346c3fbfba9', '9fb16bfc-13d9-4b68-a7a2-bfbac976e0f8', 'C20250822-18', 1000000.00, 10, 100000.00, 5, 10, '2025-08-22', '2025-08-29', '2025-09-05', '2025-09-12', 10, 'on_fundraising', '2025-08-22 06:22:36', '2025-08-22 06:33:58');

-- --------------------------------------------------------

--
-- Table structure for table `campaign_tokens`
--

CREATE TABLE `campaign_tokens` (
  `id` char(36) NOT NULL,
  `campaign_id` char(36) NOT NULL,
  `transaction_code` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `status` enum('available','sold','pending') NOT NULL DEFAULT 'pending',
  `sold_to` char(36) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `category_project_submission_statuses`
--

CREATE TABLE `category_project_submission_statuses` (
  `id` char(36) NOT NULL,
  `name` varchar(150) NOT NULL,
  `icon` varchar(150) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `category_project_submission_statuses`
--

INSERT INTO `category_project_submission_statuses` (`id`, `name`, `icon`, `created_at`, `updated_at`) VALUES
('9c88bce0-55a2-4618-91b1-2db69deddaa8', 'Proposal Project Terkirim', 'fa-paper-plane', '2024-07-16 06:23:03', '2024-07-16 06:23:03'),
('9c88bce0-5623-4aec-9eff-962988fc0ac7', 'Peninjauan Proposal', 'fa-eye', '2024-07-16 06:23:03', '2024-07-16 06:23:03'),
('9c88bce0-5684-4848-9c77-c42f3ab7f1ec', 'Proses Approval Komitee', 'fa-check', '2024-07-16 06:23:03', '2024-07-16 06:23:03'),
('9c88bce0-56f3-417c-bb62-66e382491dfc', 'Proses Tanda Tangan Kontrak', 'fa-signature', '2024-07-16 06:23:03', '2024-07-16 06:23:03'),
('9c88bce0-575d-45ba-9cc4-15e5e3e1b055', 'Proses Penggalangan Dana', 'fa-hand-holding-usd', '2024-07-16 06:23:03', '2024-07-16 06:23:03'),
('9c88bce0-57c0-4395-a813-89670055c69e', 'Proses Penjalanan Projek', 'fa-running', '2024-07-16 06:23:03', '2024-07-16 06:23:03'),
('9c88bce0-588c-43cb-89ad-11dd9976a558', 'Selesai', 'fa-check-circle', '2024-07-16 06:23:03', '2024-07-16 06:23:03'),
('9c88bce0-58f3-4163-ad54-56d75aa94c4d', 'Ditolak', 'fa-circle-xmark', '2024-07-16 06:23:03', '2024-07-16 06:23:03');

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
-- Table structure for table `media`
--

CREATE TABLE `media` (
  `id` char(36) NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` char(36) NOT NULL,
  `uuid` char(36) DEFAULT NULL,
  `collection_name` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `file_name` varchar(255) NOT NULL,
  `mime_type` varchar(255) DEFAULT NULL,
  `disk` varchar(255) NOT NULL,
  `conversions_disk` varchar(255) DEFAULT NULL,
  `size` bigint(20) UNSIGNED NOT NULL,
  `manipulations` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`manipulations`)),
  `custom_properties` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`custom_properties`)),
  `generated_conversions` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`generated_conversions`)),
  `responsive_images` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`responsive_images`)),
  `order_column` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `media`
--

INSERT INTO `media` (`id`, `model_type`, `model_id`, `uuid`, `collection_name`, `name`, `file_name`, `mime_type`, `disk`, `conversions_disk`, `size`, `manipulations`, `custom_properties`, `generated_conversions`, `responsive_images`, `order_column`, `created_at`, `updated_at`) VALUES
('9c88be9d-ea86-4a2e-ba3b-dfee42455ceb', 'App\\Models\\Project', '9c88be9d-e2b9-4c38-a1a5-a8456f7d1e04', '31ed0a20-ad68-406e-9184-56c12a3cd72f', 'project_supporting_documents', 'swipe-sqkx0xW_xbY-unsplash', 'swipe-sqkx0xW_xbY-unsplash.jpg', 'image/jpeg', 'public', 'public', 713797, '[]', '[]', '[]', '[]', 1, '2024-07-16 06:27:55', '2024-07-16 06:27:55'),
('9c88be9d-f220-4461-a15b-ed50d89880c9', 'App\\Models\\Project', '9c88be9d-e2b9-4c38-a1a5-a8456f7d1e04', '5a097274-8cb6-4367-beb0-d78153262d8c', 'project_product_catalog', 'swipe-sqkx0xW_xbY-unsplash', 'swipe-sqkx0xW_xbY-unsplash.jpg', 'image/jpeg', 'public', 'public', 713797, '[]', '[]', '[]', '[]', 2, '2024-07-16 06:27:55', '2024-07-16 06:27:55'),
('9c88bf21-a238-4849-89c6-49bb22cdf145', 'App\\Models\\Project', '9c88be9d-e2b9-4c38-a1a5-a8456f7d1e04', '7b52114d-35f2-4ad3-a8f9-8cc4bee9013a', 'project_contract_document', 'Berita_Acara-Sidang_Skripsi', 'Berita_Acara-Sidang_Skripsi.pdf', 'application/pdf', 'public', 'public', 16081, '[]', '[]', '[]', '[]', 3, '2024-07-16 06:29:21', '2024-07-16 06:29:21'),
('9c88ec13-e9ba-4096-b505-a4a5cbdf72d6', 'App\\Models\\Project', '9c88ec12-e5f9-412d-a89a-7ff9b5213386', '42a5d68b-e68b-4e90-9984-29668de08d81', 'project_supporting_documents', 'Berita_Acara-Sidang_Skripsi', 'Berita_Acara-Sidang_Skripsi.pdf', 'application/pdf', 'public', 'public', 16081, '[]', '[]', '[]', '[]', 1, '2024-07-16 08:35:02', '2024-07-16 08:35:02'),
('9c88ec14-2549-4eb2-8875-e8517d9eb721', 'App\\Models\\Project', '9c88ec12-e5f9-412d-a89a-7ff9b5213386', '92f81595-a022-42ef-9349-b628d426e198', 'project_product_catalog', 'Berita_Acara-Sidang_Skripsi', 'Berita_Acara-Sidang_Skripsi.pdf', 'application/pdf', 'public', 'public', 16081, '[]', '[]', '[]', '[]', 2, '2024-07-16 08:35:02', '2024-07-16 08:35:02'),
('9c88ec80-dc9e-4f80-a8e2-c48f30d7c38d', 'App\\Models\\Project', '9c88ec12-e5f9-412d-a89a-7ff9b5213386', '01786b77-75bb-40b5-be89-7e9afff55af4', 'project_contract_document', 'Berita_Acara-Sidang_Skripsi', 'Berita_Acara-Sidang_Skripsi.pdf', 'application/pdf', 'public', 'public', 16081, '[]', '[]', '[]', '[]', 3, '2024-07-16 08:36:13', '2024-07-16 08:36:13'),
('9c896461-06e1-4b2b-a059-314ae892958d', 'App\\Models\\Project', '9c896460-f6e7-4bef-9296-44c4ba221fc5', 'c21dd1d0-2f91-410c-bfa1-ddac52ac903a', 'project_supporting_documents', 'Berita_Acara-Sidang_Skripsi', 'Berita_Acara-Sidang_Skripsi.pdf', 'application/pdf', 'public', 'public', 16081, '[]', '[]', '[]', '[]', 1, '2024-07-16 14:11:25', '2024-07-16 14:11:25'),
('9c896461-1864-42d0-974a-0fcfa8d495f2', 'App\\Models\\Project', '9c896460-f6e7-4bef-9296-44c4ba221fc5', '12f5c1be-9b6b-48d3-b3bd-0e913c8e78ab', 'project_product_catalog', 'Berita_Acara-Sidang_Skripsi', 'Berita_Acara-Sidang_Skripsi.pdf', 'application/pdf', 'public', 'public', 16081, '[]', '[]', '[]', '[]', 2, '2024-07-16 14:11:25', '2024-07-16 14:11:25'),
('9c8964bb-69cb-46d0-afa5-4418fb38e04a', 'App\\Models\\Project', '9c896460-f6e7-4bef-9296-44c4ba221fc5', 'd1d22b12-7471-4cce-ae28-b404034bbb78', 'project_contract_document', 'Berita_Acara-Sidang_Skripsi', 'Berita_Acara-Sidang_Skripsi.pdf', 'application/pdf', 'public', 'public', 16081, '[]', '[]', '[]', '[]', 3, '2024-07-16 14:12:24', '2024-07-16 14:12:24'),
('9c897e1c-5164-400b-ad2c-be9172001b2d', 'App\\Models\\Project', '9c897e1b-d589-4b03-b1a2-2929d66096ba', '5f9f4233-8770-4dd9-8316-09b718b9237b', 'project_supporting_documents', '8c38b023ee3f56dfb4a35a35fd39b31b', '8c38b023ee3f56dfb4a35a35fd39b31b.jpg', 'image/jpeg', 'public', 'public', 29669, '[]', '[]', '[]', '[]', 1, '2024-07-16 15:23:22', '2024-07-16 15:23:22'),
('9c897e1c-e7b3-4b69-a18f-a8fc87e1a655', 'App\\Models\\Project', '9c897e1b-d589-4b03-b1a2-2929d66096ba', 'ef99be64-edb0-4c53-a7fe-18fbd3dcf2b4', 'project_supporting_documents', 'a5f35f545e6f12fc344f29361f3bd1a7', 'a5f35f545e6f12fc344f29361f3bd1a7.jpg', 'image/jpeg', 'public', 'public', 87683, '[]', '[]', '[]', '[]', 2, '2024-07-16 15:23:22', '2024-07-16 15:23:22'),
('9c897e1c-ed7e-43cb-94d7-2d013f12c5b7', 'App\\Models\\Project', '9c897e1b-d589-4b03-b1a2-2929d66096ba', 'd0a4b392-1fe7-4cc1-9b2f-2ef2eb8291b4', 'project_supporting_documents', 'app_icon', 'app_icon.jpg', 'image/jpeg', 'public', 'public', 63861, '[]', '[]', '[]', '[]', 3, '2024-07-16 15:23:22', '2024-07-16 15:23:22'),
('9c897e1c-f180-4ef2-8071-824482285095', 'App\\Models\\Project', '9c897e1b-d589-4b03-b1a2-2929d66096ba', 'a34a6522-7907-4680-ae72-38959130c303', 'project_product_catalog', 'app_icon', 'app_icon.jpg', 'image/jpeg', 'public', 'public', 63861, '[]', '[]', '[]', '[]', 4, '2024-07-16 15:23:22', '2024-07-16 15:23:22'),
('9c897e1c-f65b-434d-b763-acc0ed35da53', 'App\\Models\\Project', '9c897e1b-d589-4b03-b1a2-2929d66096ba', '741a54ef-56c6-4c78-92cc-fde8ef4a341c', 'project_product_catalog', '872499', '872499.jpg', 'image/png', 'public', 'public', 718438, '[]', '[]', '[]', '[]', 5, '2024-07-16 15:23:22', '2024-07-16 15:23:22'),
('9c897e1c-fabf-48ac-86ca-d4bdc00f3606', 'App\\Models\\Project', '9c897e1b-d589-4b03-b1a2-2929d66096ba', 'd36423e6-c0a6-4580-b983-0fd70f30e8f5', 'project_product_catalog', '938304', '938304.jpg', 'image/jpeg', 'public', 'public', 525884, '[]', '[]', '[]', '[]', 6, '2024-07-16 15:23:22', '2024-07-16 15:23:22'),
('9c897e6e-276d-485d-9315-a343983252c9', 'App\\Models\\Project', '9c897e1b-d589-4b03-b1a2-2929d66096ba', 'c9960623-a7c9-44b8-af78-5a532ba823c1', 'project_contract_document', 'Berita_Acara-Sidang_Skripsi', 'Berita_Acara-Sidang_Skripsi.pdf', 'application/pdf', 'public', 'public', 16081, '[]', '[]', '[]', '[]', 7, '2024-07-16 15:24:16', '2024-07-16 15:24:16'),
('9c8a9c6b-455c-409b-8216-415c896ed9cc', 'App\\Models\\Project', '9c8a9c69-ee29-4024-a7e4-bf01ca4f10af', 'a1024889-9721-4178-aa47-ff6e11aaff40', 'project_supporting_documents', 'Berita_Acara-Sidang_Skripsi', 'Berita_Acara-Sidang_Skripsi.pdf', 'application/pdf', 'public', 'public', 16081, '[]', '[]', '[]', '[]', 1, '2024-07-17 04:43:57', '2024-07-17 04:43:57'),
('9c8a9c6b-f221-4300-bb0c-d05646d1255b', 'App\\Models\\Project', '9c8a9c69-ee29-4024-a7e4-bf01ca4f10af', '5ed9c601-3ea8-45a0-b87b-077f7293440d', 'project_product_catalog', 'RijalAmmar_Presentasi_Skripsi', 'RijalAmmar_Presentasi_Skripsi.pptx', 'application/vnd.openxmlformats-officedocument.presentationml.presentation', 'public', 'public', 922761, '[]', '[]', '[]', '[]', 2, '2024-07-17 04:43:57', '2024-07-17 04:43:57'),
('9c8add5d-85cf-4061-9489-87c412ac871e', 'App\\Models\\Project', '9c8add5d-7be5-4a95-a761-7060d4ffa4e4', '02990737-762f-42b0-a20c-8aaa53a02c9b', 'project_supporting_documents', 'Berita_Acara-Sidang_Skripsi', 'Berita_Acara-Sidang_Skripsi.pdf', 'application/pdf', 'public', 'public', 16081, '[]', '[]', '[]', '[]', 1, '2024-07-17 07:45:33', '2024-07-17 07:45:33'),
('9c8add5d-8cac-42ae-b458-7670f8cca67e', 'App\\Models\\Project', '9c8add5d-7be5-4a95-a761-7060d4ffa4e4', 'a669a270-ca0f-4642-99a0-3ba9a719e525', 'project_product_catalog', 'Berita_Acara-Sidang_Skripsi', 'Berita_Acara-Sidang_Skripsi.pdf', 'application/pdf', 'public', 'public', 16081, '[]', '[]', '[]', '[]', 2, '2024-07-17 07:45:33', '2024-07-17 07:45:33'),
('9c8ae179-928d-48e0-aeae-c18b8939da00', 'App\\Models\\Project', '9c8add5d-7be5-4a95-a761-7060d4ffa4e4', '266c2bc1-c47e-485e-a023-77f86793841b', 'project_contract_document', '2024___Conference___Blockchain___Crowdfunding_Management', '2024___Conference___Blockchain___Crowdfunding_Management.pdf', 'application/pdf', 'public', 'public', 779316, '[]', '[]', '[]', '[]', 3, '2024-07-17 07:57:02', '2024-07-17 07:57:02'),
('9c8f28c7-2a7d-4db3-a75c-526fa6c37367', 'App\\Models\\Project', '9c8f28c6-6b8c-4010-b072-ecf759576ed3', '9814ab85-18ce-40ac-bec9-e97e4898d6e2', 'project_supporting_documents', 'Berita_Acara-Sidang_Skripsi', 'Berita_Acara-Sidang_Skripsi.pdf', 'application/pdf', 'public', 'public', 16081, '[]', '[]', '[]', '[]', 1, '2024-07-19 10:59:44', '2024-07-19 10:59:44'),
('9c8f28c7-a435-4a48-b522-2b4399f2cf40', 'App\\Models\\Project', '9c8f28c6-6b8c-4010-b072-ecf759576ed3', '422ddf6d-8435-4f33-89c8-f977faaa8d80', 'project_product_catalog', 'Berita_Acara-Sidang_Skripsi', 'Berita_Acara-Sidang_Skripsi.pdf', 'application/pdf', 'public', 'public', 16081, '[]', '[]', '[]', '[]', 2, '2024-07-19 10:59:44', '2024-07-19 10:59:44'),
('9c8f29d0-238e-4a69-a5c9-2bfc01b871ab', 'App\\Models\\Project', '9c8f28c6-6b8c-4010-b072-ecf759576ed3', '805bddba-5867-4d29-82c5-682e9c0c08ee', 'project_contract_document', 'Berita_Acara-Sidang_Skripsi', 'Berita_Acara-Sidang_Skripsi.pdf', 'application/pdf', 'public', 'public', 16081, '[]', '[]', '[]', '[]', 3, '2024-07-19 11:02:37', '2024-07-19 11:02:37'),
('9cc6af2b-42e2-404e-b0ca-7e7316e4726c', 'App\\Models\\Project', '9cc6af29-8ea4-430a-bc1a-d94adfee8be3', '744b00f1-8521-473b-978d-22957c087788', 'project_supporting_documents', 'STNK', 'STNK.png', 'image/png', 'public', 'public', 782500, '[]', '[]', '[]', '[]', 1, '2024-08-16 01:26:03', '2024-08-16 01:26:03'),
('9cc6af2c-7711-46ad-a94f-76fe293474dc', 'App\\Models\\Project', '9cc6af29-8ea4-430a-bc1a-d94adfee8be3', '6ff4e13b-cfdb-420a-9656-02360ca8b039', 'project_supporting_documents', 'KTP', 'KTP.png', 'image/png', 'public', 'public', 577799, '[]', '[]', '[]', '[]', 2, '2024-08-16 01:26:03', '2024-08-16 01:26:03'),
('9cc6af2c-7dfe-4f25-aff9-9206fd0a540c', 'App\\Models\\Project', '9cc6af29-8ea4-430a-bc1a-d94adfee8be3', '54dbea83-72e8-4f01-878b-816f6da3ac24', 'project_product_catalog', 'Produk', 'Produk.png', 'image/png', 'public', 'public', 1491646, '[]', '[]', '[]', '[]', 3, '2024-08-16 01:26:03', '2024-08-16 01:26:03'),
('9cc6b0ba-aa11-4a81-a6e9-d0fb9629d89f', 'App\\Models\\Project', '9cc6af29-8ea4-430a-bc1a-d94adfee8be3', '5b07f5c8-8010-4430-9b57-148cf382b079', 'project_contract_document', 'Draft Artikel Jurnal', 'Draft-Artikel-Jurnal.pdf', 'application/pdf', 'public', 'public', 778101, '[]', '[]', '[]', '[]', 4, '2024-08-16 01:30:24', '2024-08-16 01:30:24'),
('9cc75fb6-fc2b-4de0-b934-15a7767a502c', 'App\\Models\\Project', '9cc75fb6-421f-414f-a764-ea82ff845d12', 'aab5f7b5-05b5-4d2a-9958-a4772c995d33', 'project_supporting_documents', 'KTP', 'KTP.png', 'image/png', 'public', 'public', 577799, '[]', '[]', '[]', '[]', 1, '2024-08-16 09:39:42', '2024-08-16 09:39:42'),
('9cc75fb7-84db-4e31-8223-2fb25fc04a82', 'App\\Models\\Project', '9cc75fb6-421f-414f-a764-ea82ff845d12', '31ebca90-b699-4b69-8cec-e5ed37d8c0bf', 'project_product_catalog', 'Produk', 'Produk.png', 'image/png', 'public', 'public', 1491646, '[]', '[]', '[]', '[]', 2, '2024-08-16 09:39:42', '2024-08-16 09:39:42'),
('9cc760e1-f325-47a1-aa56-109b4c567be6', 'App\\Models\\Project', '9cc75fb6-421f-414f-a764-ea82ff845d12', '783cee66-331d-481b-9e25-0fa53aa91eb1', 'project_contract_document', 'Draft Artikel Jurnal', 'Draft-Artikel-Jurnal.pdf', 'application/pdf', 'public', 'public', 778101, '[]', '[]', '[]', '[]', 3, '2024-08-16 09:42:58', '2024-08-16 09:42:58'),
('9ced9cc5-1bdd-43d7-8015-e0d38711e469', 'App\\Models\\Project', '9ced9cc4-2433-4427-ab69-d51e5e3e286e', '50350864-51a8-4399-86ef-090d35a8fd48', 'project_supporting_documents', 'KTP', 'KTP.png', 'image/png', 'public', 'public', 577799, '[]', '[]', '[]', '[]', 1, '2024-09-04 09:51:53', '2024-09-04 09:51:53'),
('9ced9cc6-732f-4055-b2ef-c11915d3d422', 'App\\Models\\Project', '9ced9cc4-2433-4427-ab69-d51e5e3e286e', '4733b1fe-6eb1-4da0-987d-5bd2b4125e0c', 'project_product_catalog', 'Produk', 'Produk.png', 'image/png', 'public', 'public', 1491646, '[]', '[]', '[]', '[]', 2, '2024-09-04 09:51:54', '2024-09-04 09:51:54'),
('9ced9d96-4975-48f4-839f-1e2066c78381', 'App\\Models\\Project', '9ced9cc4-2433-4427-ab69-d51e5e3e286e', '65fb0fdf-c4be-4cd4-9bbc-b6c6475d7a50', 'project_contract_document', 'rev-laporan_c90796c132c74ae3bf581f9b299ff065', 'rev-laporan_c90796c132c74ae3bf581f9b299ff065.pdf', 'application/pdf', 'public', 'public', 1757589, '[]', '[]', '[]', '[]', 3, '2024-09-04 09:54:10', '2024-09-04 09:54:10'),
('9ceda038-fe48-44f3-afb0-10fe2500b4f1', 'App\\Models\\Project', '9ced9f25-cdcd-4a6a-98fd-cbe04dbea778', '204107bb-905c-4adf-ab7e-d9129125e8bf', 'project_supporting_documents', 'KTP', 'KTP.png', 'image/png', 'public', 'public', 577799, '[]', '[]', '[]', '[]', 3, '2024-09-04 10:01:32', '2024-09-04 10:01:32'),
('9ceda039-0ae8-43a9-9294-911fd292251d', 'App\\Models\\Project', '9ced9f25-cdcd-4a6a-98fd-cbe04dbea778', '4c38170c-7418-42b5-8f62-881dcbb1537d', 'project_product_catalog', 'Produk', 'Produk.png', 'image/png', 'public', 'public', 1491646, '[]', '[]', '[]', '[]', 4, '2024-09-04 10:01:32', '2024-09-04 10:01:32'),
('9ceda140-c281-425a-a7c7-e23bff2b18dd', 'App\\Models\\Project', '9ced9f25-cdcd-4a6a-98fd-cbe04dbea778', '405dc0fb-8eea-4aa4-990c-acb1fb24a5e6', 'project_contract_document', '2024___Conference___Blockchain___Crowdfunding_Management (1)', '2024___Conference___Blockchain___Crowdfunding_Management-(1).pdf', 'application/pdf', 'public', 'public', 523562, '[]', '[]', '[]', '[]', 5, '2024-09-04 10:04:25', '2024-09-04 10:04:25'),
('9d75ff81-196d-4f3e-86c8-72f403c00900', 'App\\Models\\Project', '9d75ff80-5690-4e27-ba73-ecbf1fef48e5', 'd0600344-5a91-4550-b0ed-f9488dc432a6', 'project_supporting_documents', 'Contoh_KTP', 'Contoh_KTP.webp', 'image/webp', 'public', 'public', 44652, '[]', '[]', '[]', '[]', 1, '2024-11-11 05:00:33', '2024-11-11 05:00:33'),
('9d75ff81-6bf1-4df5-9274-c9cb19ec6e35', 'App\\Models\\Project', '9d75ff80-5690-4e27-ba73-ecbf1fef48e5', 'b8b26e8f-542c-4659-96a7-4598613928db', 'project_product_catalog', 'cd9016d08a02a84d59ee4c4cceb122e1', 'cd9016d08a02a84d59ee4c4cceb122e1.jpg', 'image/jpeg', 'public', 'public', 41555, '[]', '[]', '[]', '[]', 2, '2024-11-11 05:00:34', '2024-11-11 05:00:34'),
('9d760008-a672-4720-ad13-ed3d7a739e4b', 'App\\Models\\Project', '9d75ff80-5690-4e27-ba73-ecbf1fef48e5', 'e6160a43-694d-4367-a547-f12e12e59dba', 'project_contract_document', 'CV_RijalAmmar', 'CV_RijalAmmar.pdf', 'application/pdf', 'public', 'public', 140402, '[]', '[]', '[]', '[]', 3, '2024-11-11 05:02:02', '2024-11-11 05:02:02'),
('9e1f44a5-caac-48ab-940b-af850918a869', 'App\\Models\\Project', '9e1f44a3-4f51-428b-bec8-55c268b15025', '3fd0f2f9-f02b-4292-b930-975b0ad9bcb9', 'project_supporting_documents', 'SKLA_RijalAmmar', 'SKLA_RijalAmmar.pdf', 'application/pdf', 'public', 'public', 298093, '[]', '[]', '[]', '[]', 1, '2025-02-03 08:28:49', '2025-02-03 08:28:49'),
('9e1f44a6-d0f5-4881-8b04-1428a3f49ea4', 'App\\Models\\Project', '9e1f44a3-4f51-428b-bec8-55c268b15025', 'fc1490f7-143b-453a-b8db-f6ff4d281c43', 'project_product_catalog', '4922c910c34f34165cfe3469426ed9a4', '4922c910c34f34165cfe3469426ed9a4.jpg', 'image/jpeg', 'public', 'public', 76214, '[]', '[]', '[]', '[]', 2, '2025-02-03 08:28:49', '2025-02-03 08:28:49'),
('9e1f451b-cdf1-46ee-8c86-6bf15a9ddefa', 'App\\Models\\Project', '9e1f44a3-4f51-428b-bec8-55c268b15025', '2201d499-51fb-49e0-97a7-36a963882f77', 'project_contract_document', 'SKLA_RijalAmmar', 'SKLA_RijalAmmar.pdf', 'application/pdf', 'public', 'public', 298093, '[]', '[]', '[]', '[]', 3, '2025-02-03 08:30:06', '2025-02-03 08:30:06'),
('9f72d73d-946f-4781-8c45-92fa9d1a3399', 'App\\Models\\Project', '9f72d73c-0348-4f88-91ec-adc292d9e6e5', 'cdeaf5c8-c37e-46a7-ba5b-0daf09b8be2c', 'project_supporting_documents', 'cd9016d08a02a84d59ee4c4cceb122e1', 'cd9016d08a02a84d59ee4c4cceb122e1.jpg', 'image/jpeg', 'public', 'public', 41555, '[]', '[]', '[]', '[]', 1, '2025-07-22 03:44:22', '2025-07-22 03:44:22'),
('9f72d73e-741d-48fb-871c-1f5ce533eeb0', 'App\\Models\\Project', '9f72d73c-0348-4f88-91ec-adc292d9e6e5', '1e44ebfd-b431-4217-ba7a-52ff5f5f18be', 'project_product_catalog', 'qr_00001', 'qr_00001.png', 'image/png', 'public', 'public', 5703, '[]', '[]', '[]', '[]', 2, '2025-07-22 03:44:22', '2025-07-22 03:44:22'),
('9f72d7b8-413f-4ee8-a354-2fbd65443e4e', 'App\\Models\\Project', '9f72d73c-0348-4f88-91ec-adc292d9e6e5', 'c95d48b8-6ae5-48b7-8767-3f63e77065de', 'project_contract_document', 'SKLA_RijalAmmar', 'SKLA_RijalAmmar.pdf', 'application/pdf', 'public', 'public', 298093, '[]', '[]', '[]', '[]', 3, '2025-07-22 03:45:42', '2025-07-22 03:45:42'),
('9f72d8e4-7592-44f1-a74c-b7357c1f90bb', 'App\\Models\\Project', '9f72d8e4-70d1-4526-abfd-60aa34ed5ce8', 'b3656607-8e3d-4089-aa61-2e9722c307c8', 'project_supporting_documents', 'qr_00001 (13)', 'qr_00001-(13).png', 'image/png', 'public', 'public', 29566, '[]', '[]', '[]', '[]', 1, '2025-07-22 03:48:59', '2025-07-22 03:48:59'),
('9f72d8e4-7aa5-44db-9bfe-8861733a3fad', 'App\\Models\\Project', '9f72d8e4-70d1-4526-abfd-60aa34ed5ce8', '4220ab13-0394-40e8-83be-b50d92e8e949', 'project_product_catalog', 'qr_00001 (5)', 'qr_00001-(5).png', 'image/png', 'public', 'public', 10998, '[]', '[]', '[]', '[]', 2, '2025-07-22 03:48:59', '2025-07-22 03:48:59'),
('9f72d92d-e482-4673-b62f-4fec277dbc4e', 'App\\Models\\Project', '9f72d8e4-70d1-4526-abfd-60aa34ed5ce8', 'dfffa64b-ece6-4c86-a43d-0a213afffe10', 'project_contract_document', 'CV_RijalAmmar', 'CV_RijalAmmar.pdf', 'application/pdf', 'public', 'public', 140402, '[]', '[]', '[]', '[]', 3, '2025-07-22 03:49:47', '2025-07-22 03:49:47'),
('9f82c46b-ee8e-49e8-891f-4ec5377c77e6', 'App\\Models\\Project', '9f82c46a-26a6-4167-a41f-ef3476cd4f9e', 'bf4d515a-4d8c-43d8-9a8a-01ee3c53ca19', 'project_supporting_documents', 'qr_00001 (10)', 'qr_00001-(10).png', 'image/png', 'public', 'public', 30570, '[]', '[]', '[]', '[]', 1, '2025-07-30 01:44:59', '2025-07-30 01:44:59'),
('9f82c46c-f753-4a25-be83-785df5b3fbdf', 'App\\Models\\Project', '9f82c46a-26a6-4167-a41f-ef3476cd4f9e', '85a41c6d-0413-4c60-86aa-a12610e8086c', 'project_product_catalog', 'qr_00003', 'qr_00003.png', 'image/png', 'public', 'public', 25676, '[]', '[]', '[]', '[]', 2, '2025-07-30 01:45:00', '2025-07-30 01:45:00'),
('9f82c4c0-b9c3-48cb-8d12-0208ac9f6844', 'App\\Models\\Project', '9f82c46a-26a6-4167-a41f-ef3476cd4f9e', '560aaf36-101b-44d6-9f2b-68d58e71afb7', 'project_contract_document', 'SKLA_RijalAmmar', 'SKLA_RijalAmmar.pdf', 'application/pdf', 'public', 'public', 298093, '[]', '[]', '[]', '[]', 3, '2025-07-30 01:45:55', '2025-07-30 01:45:55'),
('9f82c939-f6f4-4861-81f9-bb8ae608f764', 'App\\Models\\Project', '9f82c939-f250-4125-87a3-28bd72da5406', '1bcfaf26-eb20-4062-8cd1-94679a3d81c9', 'project_supporting_documents', 'qr_00004', 'qr_00004.png', 'image/png', 'public', 'public', 27843, '[]', '[]', '[]', '[]', 1, '2025-07-30 01:58:25', '2025-07-30 01:58:25'),
('9f82c939-fc59-4ed0-b396-fa1ede0719f5', 'App\\Models\\Project', '9f82c939-f250-4125-87a3-28bd72da5406', '5d896a0f-42ed-4271-a2de-208b092fb6e6', 'project_product_catalog', 'qr_00003', 'qr_00003.png', 'image/png', 'public', 'public', 25676, '[]', '[]', '[]', '[]', 2, '2025-07-30 01:58:25', '2025-07-30 01:58:25'),
('9f82c9a8-43df-4341-ad24-49f9947c110c', 'App\\Models\\Project', '9f82c939-f250-4125-87a3-28bd72da5406', '97e7e6b5-245e-4abd-95a4-beddbfa023ee', 'project_contract_document', 'SKLA_RijalAmmar', 'SKLA_RijalAmmar.pdf', 'application/pdf', 'public', 'public', 298093, '[]', '[]', '[]', '[]', 3, '2025-07-30 01:59:38', '2025-07-30 01:59:38'),
('9fb11dc8-1c31-4807-bc02-42ce89e03840', 'App\\Models\\Project', '9fb11dc6-8e75-4f98-b500-7781b2ae47a8', 'c309e9ad-7799-4e14-92c3-deec95f34c61', 'project_supporting_documents', 'Dokumen Pendukung', 'Dokumen-Pendukung.webp', 'image/webp', 'public', 'public', 44652, '[]', '[]', '[]', '[]', 1, '2025-08-22 02:42:56', '2025-08-22 02:42:56'),
('9fb11dc8-de99-4982-91a1-31e3ac203819', 'App\\Models\\Project', '9fb11dc6-8e75-4f98-b500-7781b2ae47a8', '10e124e4-1ba8-45bd-af72-f60178d22af8', 'project_product_catalog', 'Katalog Produk', 'Katalog-Produk.webp', 'image/webp', 'public', 'public', 122028, '[]', '[]', '[]', '[]', 2, '2025-08-22 02:42:57', '2025-08-22 02:42:57'),
('9fb1209d-a58a-4193-bb8a-1cdc41936dec', 'App\\Models\\Project', '9fb11dc6-8e75-4f98-b500-7781b2ae47a8', 'eb1badcf-3093-4283-adab-22ffefe197e2', 'project_contract_document', 'Form_Tanda_Tangan_Kontrak', 'Form_Tanda_Tangan_Kontrak.pdf', 'application/pdf', 'public', 'public', 2201, '[]', '[]', '[]', '[]', 3, '2025-08-22 02:50:52', '2025-08-22 02:50:52'),
('9fb16bfd-bd92-45b6-80d4-2d211250d989', 'App\\Models\\Project', '9fb16bfc-13d9-4b68-a7a2-bfbac976e0f8', '99eb6ca0-ba42-4dc6-aa86-650fa3446235', 'project_supporting_documents', 'Dokumen Pendukung', 'Dokumen-Pendukung.webp', 'image/webp', 'public', 'public', 44652, '[]', '[]', '[]', '[]', 1, '2025-08-22 06:21:38', '2025-08-22 06:21:38'),
('9fb16bfe-9eec-47b0-ab2d-42085a09b77b', 'App\\Models\\Project', '9fb16bfc-13d9-4b68-a7a2-bfbac976e0f8', '85921031-5b4b-4174-9a5e-fddf3b14a6e6', 'project_product_catalog', 'Katalog Produk', 'Katalog-Produk.webp', 'image/webp', 'public', 'public', 122028, '[]', '[]', '[]', '[]', 2, '2025-08-22 06:21:38', '2025-08-22 06:21:38'),
('9fb16c7c-06b8-4155-9c41-3b2e6516ea19', 'App\\Models\\Project', '9fb16bfc-13d9-4b68-a7a2-bfbac976e0f8', 'cfa26ab7-fe89-4a81-8302-08759a76f011', 'project_contract_document', 'Form_Tanda_Tangan_Kontrak', 'Form_Tanda_Tangan_Kontrak.pdf', 'application/pdf', 'public', 'public', 2201, '[]', '[]', '[]', '[]', 3, '2025-08-22 06:23:00', '2025-08-22 06:23:00'),
('9fb16f46-abe5-4d54-bda0-cef6f6c034e4', 'App\\Models\\Project', '9fb16f46-a6fa-499e-9168-52427980c4be', '5ea18b26-340f-492f-8c15-eb5166aa97a2', 'project_supporting_documents', 'Dokumen Pendukung', 'Dokumen-Pendukung.webp', 'image/webp', 'public', 'public', 44652, '[]', '[]', '[]', '[]', 1, '2025-08-22 06:30:49', '2025-08-22 06:30:49'),
('9fb16f46-b0ea-4a6e-afa4-f85765c2cf2d', 'App\\Models\\Project', '9fb16f46-a6fa-499e-9168-52427980c4be', '713bb23d-48f9-4521-b91f-afa08773ec9e', 'project_product_catalog', 'Katalog Produk', 'Katalog-Produk.webp', 'image/webp', 'public', 'public', 122028, '[]', '[]', '[]', '[]', 2, '2025-08-22 06:30:49', '2025-08-22 06:30:49');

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
(5, '2024_05_09_234429_create_permission_tables', 1),
(6, '2024_05_10_004224_create_project_categories_table', 1),
(7, '2024_05_10_004531_create_projects_table', 1),
(8, '2024_05_10_020912_create_category_project_submission_statuses_table', 1),
(9, '2024_05_10_025311_project_to_category_submission', 1),
(10, '2024_05_10_042656_create_progress_status_of_project_submissions_table', 1),
(11, '2024_05_11_040757_create_sub_category_project_submissions_table', 1),
(12, '2024_05_11_042447_progress_submission_to_sub_category', 1),
(13, '2024_05_13_010442_create_media_table', 1),
(14, '2024_05_28_142419_create_campaigns_table', 1),
(15, '2024_05_30_201831_create_wallet_tables', 1),
(16, '2024_05_30_220113_create_payment_methods_table', 1),
(17, '2024_05_30_220736_create_payment_method_details_table', 1),
(18, '2024_06_03_210443_create_campaign_tokens_table', 1),
(19, '2024_06_18_175631_create_jobs_table', 1),
(20, '2024_07_04_033159_create_wallet_transaction_users_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` char(36) NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` char(36) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` char(36) NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` char(36) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
('9c88bcdc-b706-4779-bc61-338ef813bc08', 'App\\Models\\User', '9c88bcdd-0e9c-499a-90cc-5b82a88f10a1'),
('9c88bcdc-b9b4-4ab5-9146-1445a801b209', 'App\\Models\\User', '9c88bcdd-65b5-4b65-a824-0cdaf7b463a5'),
('9c88bcdc-b9b4-4ab5-9146-1445a801b209', 'App\\Models\\User', '9c88bcdd-b4a4-4d6f-902e-ea6e640db1a2'),
('9c88bcdc-b9b4-4ab5-9146-1445a801b209', 'App\\Models\\User', '9c88bcde-0697-4e00-ac49-be11c6821fe1'),
('9c88bcdc-b9b4-4ab5-9146-1445a801b209', 'App\\Models\\User', '9c88bcde-5946-4579-99f8-4c25dbe38073'),
('9c88bcdc-b9b4-4ab5-9146-1445a801b209', 'App\\Models\\User', '9c88bcde-ac20-479d-9bb8-ce8851a7ad86'),
('9c88bcdc-b9b4-4ab5-9146-1445a801b209', 'App\\Models\\User', '9c88bcde-ff7e-48a5-a00d-f80bdcf1596e'),
('9c88bcdc-b9b4-4ab5-9146-1445a801b209', 'App\\Models\\User', '9c88bcdf-52fb-48c0-a567-23253faed5d6'),
('9c88bcdc-b9b4-4ab5-9146-1445a801b209', 'App\\Models\\User', '9c88bcdf-a5dc-43f1-943f-8d16ce1d1437'),
('9c88bcdc-b9b4-4ab5-9146-1445a801b209', 'App\\Models\\User', '9c88bcdf-fa5e-4352-91a4-32f97eceec7e'),
('9c88bcdc-b9b4-4ab5-9146-1445a801b209', 'App\\Models\\User', '9c88bce0-4cb0-4e47-947d-c25937d7c393');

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
-- Table structure for table `payment_methods`
--

CREATE TABLE `payment_methods` (
  `id` char(36) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payment_methods`
--

INSERT INTO `payment_methods` (`id`, `name`, `description`, `created_at`, `updated_at`) VALUES
('9c88bce0-67c8-4183-9780-59d76837c22d', 'Bank Transfer', 'Transfer money from your bank account to our bank account', '2024-07-16 06:23:03', '2024-07-16 06:23:03');

-- --------------------------------------------------------

--
-- Table structure for table `payment_method_details`
--

CREATE TABLE `payment_method_details` (
  `id` char(36) NOT NULL,
  `payment_method_id` char(36) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` longtext DEFAULT NULL,
  `user_id` char(36) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payment_method_details`
--

INSERT INTO `payment_method_details` (`id`, `payment_method_id`, `name`, `description`, `user_id`, `created_at`, `updated_at`) VALUES
('9c88bce0-68a7-436d-a6d7-7bf5da35d939', '9c88bce0-67c8-4183-9780-59d76837c22d', 'Bank Mandiri', '<h4>Payment via Bank Mandiri Teller</h4><p>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</p><ol><li>Come to Mandiri bank teller</li><li>Please provide the number in the <strong>VA NUMBER </strong>column to the teller clerk as the transfer destination along with the money in accordance with the bill amount</li><li>The teller will check the data and make a payment to the virtual account number. After the transaction is successful, then you will get proof of deposit from the teller.</li><li>Payment confirmation to ADMIN payway.uns.ac.id can be done at least 1 day after payment is made</li></ol><p>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</p><h4>Payments by Mandiri ATM</h4><p>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</p><ol><li>Insert an ATM card</li><li>Then select <strong>LANGUAGE INDONESIA</strong></li><li>Type ATM card PIN, then press Enter</li><li>Select the <strong>PAY / BUY </strong>menu</li><li>Select the <strong>EDUCATION </strong>menu</li><li>Type in the company code, which is <strong>\"88576\" </strong>(UNS VA), press <strong>TRUE</strong></li><li>Enter <strong>VA NUMBER </strong>which is listed on <i><strong>invoice </strong></i>from payway.uns.ac.id</li><li>Will confirm the customer data. <strong>Make sure </strong>there is <i>prefix </i><strong>\"UNSVA -\" </strong>before your name. Then press <strong>YES</strong></li><li>Confirm payment appears, press <strong>YES </strong>to make payment</li><li>After the transaction is successful, it will exit STRUK which can be saved as payment proof</li><li>Payment confirmation to admin payway.uns.ac.id can be done at least 1 day after payment is made</li></ol><p>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</p><h4>Payment via ATM Other Bank</h4><p>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</p><ol><li>In the main menu, select the <strong>Transfer </strong>menu</li><li>Select a transaction destination to <strong>Other Bank Account</strong></li><li>Enter <strong>Mandiri bank code </strong>and <strong>virtual account number (VA Number) </strong>as payment destination</li><li>Enter <strong>nominal to be transferred </strong>. Make sure you enter the same nominal amount as the bill</li><li>Confirmation of customer data and nominal transfer will appear. If it is correct, please press <strong>YES</strong></li><li>After the transaction is successful, it will exit STRUK which can be saved as payment proof</li><li>Payment confirmation to admin payway.uns.ac.id can be done at least 1 day after payment is made</li></ol>', NULL, '2024-07-16 06:23:03', '2024-07-16 06:23:03'),
('9c88bce0-6987-43d2-bd7f-4f069fc2bbd6', '9c88bce0-67c8-4183-9780-59d76837c22d', 'Bank BCA', '<h4>BCA mobile</h4><ol><li>Open BCA mobile, select “m-Transfer”</li><li>Select “BCA Virtual Account”</li><li>Enter the BCA Virtual Account number and click “Send”</li><li>Check the amount that shows</li><li>Enter m-BCA PIN</li><li>Transaction is successful</li></ol><p>&nbsp;</p>', NULL, '2024-07-16 06:23:03', '2024-07-16 06:23:03');

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `uuid` char(36) NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL DEFAULT 'web',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
-- Table structure for table `progress_status_of_project_submissions`
--

CREATE TABLE `progress_status_of_project_submissions` (
  `id` char(36) NOT NULL,
  `project_id` char(36) NOT NULL,
  `category_project_submission_status_id` char(36) NOT NULL,
  `sub_category_project_submission_id` char(36) NOT NULL,
  `note` mediumtext DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `progress_status_of_project_submissions`
--

INSERT INTO `progress_status_of_project_submissions` (`id`, `project_id`, `category_project_submission_status_id`, `sub_category_project_submission_id`, `note`, `created_at`, `updated_at`) VALUES
('9c88be9d-fc52-4116-be2f-1c84f5c583f1', '9c88be9d-e2b9-4c38-a1a5-a8456f7d1e04', '9c88bce0-55a2-4618-91b1-2db69deddaa8', '9c88bce0-5af8-4289-94ae-83a847cd412a', NULL, '2024-07-16 06:27:55', '2024-07-16 06:27:55'),
('9c88beb1-4839-4789-a67c-10b55c40beb3', '9c88be9d-e2b9-4c38-a1a5-a8456f7d1e04', '9c88bce0-5623-4aec-9eff-962988fc0ac7', '9c88bce0-5bde-409e-8485-8a8e9fdb02b1', NULL, '2024-07-16 06:28:07', '2024-07-16 06:28:07'),
('9c88bec6-bdc0-454e-9e07-3bc0c095a8b2', '9c88be9d-e2b9-4c38-a1a5-a8456f7d1e04', '9c88bce0-5623-4aec-9eff-962988fc0ac7', '9c88bce0-5f62-4bee-be72-1facf886c6e8', NULL, '2024-07-16 06:28:21', '2024-07-16 06:28:21'),
('9c88bec6-c5b8-4419-a7aa-db4af90d15c6', '9c88be9d-e2b9-4c38-a1a5-a8456f7d1e04', '9c88bce0-5684-4848-9c77-c42f3ab7f1ec', '9c88bce0-6015-46e4-945e-e2594660a365', NULL, '2024-07-16 06:28:21', '2024-07-16 06:28:21'),
('9c88bf01-f9f7-495b-940e-3fb9a45083c9', '9c88be9d-e2b9-4c38-a1a5-a8456f7d1e04', '9c88bce0-5684-4848-9c77-c42f3ab7f1ec', '9c88bce0-60c4-48ad-a4c3-b99b88ae2d7f', NULL, '2024-07-16 06:29:00', '2024-07-16 06:29:00'),
('9c88bf02-0236-4f6f-8464-65ce7ac9b468', '9c88be9d-e2b9-4c38-a1a5-a8456f7d1e04', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-6229-40e4-ad0c-a11d24c09db9', NULL, '2024-07-16 06:29:00', '2024-07-16 06:29:00'),
('9c88bf21-b052-47e3-acf3-25f805f1b323', '9c88be9d-e2b9-4c38-a1a5-a8456f7d1e04', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-62b2-4413-a3f8-3b97b59d66ae', NULL, '2024-07-16 06:29:21', '2024-07-16 06:29:21'),
('9c88bf54-af5e-4397-9f9b-64408bd9dab7', '9c88be9d-e2b9-4c38-a1a5-a8456f7d1e04', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-633a-4e19-bf9a-0c0411d85a3c', NULL, '2024-07-16 06:29:54', '2024-07-16 06:29:54'),
('9c88bf54-c370-4a5d-8c15-85bb4e91ef9b', '9c88be9d-e2b9-4c38-a1a5-a8456f7d1e04', '9c88bce0-575d-45ba-9cc4-15e5e3e1b055', '9c88bce0-6467-4f4f-a6f5-15070f1df02f', NULL, '2024-07-16 06:29:54', '2024-07-16 06:29:54'),
('9c88ec14-4022-401d-bd83-4a31135ae960', '9c88ec12-e5f9-412d-a89a-7ff9b5213386', '9c88bce0-55a2-4618-91b1-2db69deddaa8', '9c88bce0-5af8-4289-94ae-83a847cd412a', NULL, '2024-07-16 08:35:02', '2024-07-16 08:35:02'),
('9c88ec26-8cc6-468f-8e94-26ad6c757662', '9c88ec12-e5f9-412d-a89a-7ff9b5213386', '9c88bce0-5623-4aec-9eff-962988fc0ac7', '9c88bce0-5bde-409e-8485-8a8e9fdb02b1', NULL, '2024-07-16 08:35:14', '2024-07-16 08:35:14'),
('9c88ec31-97cf-4c58-b338-284b0580c6a4', '9c88ec12-e5f9-412d-a89a-7ff9b5213386', '9c88bce0-5623-4aec-9eff-962988fc0ac7', '9c88bce0-5f62-4bee-be72-1facf886c6e8', NULL, '2024-07-16 08:35:21', '2024-07-16 08:35:21'),
('9c88ec31-9e40-43a7-9b7e-03ff68efaab6', '9c88ec12-e5f9-412d-a89a-7ff9b5213386', '9c88bce0-5684-4848-9c77-c42f3ab7f1ec', '9c88bce0-6015-46e4-945e-e2594660a365', NULL, '2024-07-16 08:35:21', '2024-07-16 08:35:21'),
('9c88ec5f-cf8e-48a0-8190-3847b6da22a1', '9c88ec12-e5f9-412d-a89a-7ff9b5213386', '9c88bce0-5684-4848-9c77-c42f3ab7f1ec', '9c88bce0-60c4-48ad-a4c3-b99b88ae2d7f', NULL, '2024-07-16 08:35:51', '2024-07-16 08:35:51'),
('9c88ec5f-d738-4706-8c16-b324ea27243f', '9c88ec12-e5f9-412d-a89a-7ff9b5213386', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-6229-40e4-ad0c-a11d24c09db9', NULL, '2024-07-16 08:35:51', '2024-07-16 08:35:51'),
('9c88ec80-f862-48a1-9e66-b7c548934355', '9c88ec12-e5f9-412d-a89a-7ff9b5213386', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-62b2-4413-a3f8-3b97b59d66ae', NULL, '2024-07-16 08:36:13', '2024-07-16 08:36:13'),
('9c88ecae-a945-4d96-b226-760672233fd3', '9c88ec12-e5f9-412d-a89a-7ff9b5213386', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-633a-4e19-bf9a-0c0411d85a3c', NULL, '2024-07-16 08:36:43', '2024-07-16 08:36:43'),
('9c88ecae-c2f9-4a46-b0b1-08ef59efe88e', '9c88ec12-e5f9-412d-a89a-7ff9b5213386', '9c88bce0-575d-45ba-9cc4-15e5e3e1b055', '9c88bce0-6467-4f4f-a6f5-15070f1df02f', NULL, '2024-07-16 08:36:43', '2024-07-16 08:36:43'),
('9c896461-288b-4c3b-b4ac-2c52fcc87c9c', '9c896460-f6e7-4bef-9296-44c4ba221fc5', '9c88bce0-55a2-4618-91b1-2db69deddaa8', '9c88bce0-5af8-4289-94ae-83a847cd412a', NULL, '2024-07-16 14:11:25', '2024-07-16 14:11:25'),
('9c896474-4066-47e1-bac6-338fa2b50f00', '9c896460-f6e7-4bef-9296-44c4ba221fc5', '9c88bce0-5623-4aec-9eff-962988fc0ac7', '9c88bce0-5bde-409e-8485-8a8e9fdb02b1', NULL, '2024-07-16 14:11:37', '2024-07-16 14:11:37'),
('9c89647f-3e72-470a-a03e-6fd81525f61b', '9c896460-f6e7-4bef-9296-44c4ba221fc5', '9c88bce0-5623-4aec-9eff-962988fc0ac7', '9c88bce0-5f62-4bee-be72-1facf886c6e8', NULL, '2024-07-16 14:11:45', '2024-07-16 14:11:45'),
('9c89647f-460e-450d-9abb-4c11ec7de642', '9c896460-f6e7-4bef-9296-44c4ba221fc5', '9c88bce0-5684-4848-9c77-c42f3ab7f1ec', '9c88bce0-6015-46e4-945e-e2594660a365', NULL, '2024-07-16 14:11:45', '2024-07-16 14:11:45'),
('9c89649e-c696-463a-868d-1b66ac73c818', '9c896460-f6e7-4bef-9296-44c4ba221fc5', '9c88bce0-5684-4848-9c77-c42f3ab7f1ec', '9c88bce0-60c4-48ad-a4c3-b99b88ae2d7f', NULL, '2024-07-16 14:12:05', '2024-07-16 14:12:05'),
('9c89649e-ce3a-4309-b8ae-6d87440c0de9', '9c896460-f6e7-4bef-9296-44c4ba221fc5', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-6229-40e4-ad0c-a11d24c09db9', NULL, '2024-07-16 14:12:05', '2024-07-16 14:12:05'),
('9c8964bb-8271-4a5a-82d1-d2a4d2808efa', '9c896460-f6e7-4bef-9296-44c4ba221fc5', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-62b2-4413-a3f8-3b97b59d66ae', NULL, '2024-07-16 14:12:24', '2024-07-16 14:12:24'),
('9c8964e3-66e6-42b1-9768-5e8612071101', '9c896460-f6e7-4bef-9296-44c4ba221fc5', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-633a-4e19-bf9a-0c0411d85a3c', NULL, '2024-07-16 14:12:50', '2024-07-16 14:12:50'),
('9c8964e3-7cfa-42ee-aaec-94d52aad45d7', '9c896460-f6e7-4bef-9296-44c4ba221fc5', '9c88bce0-575d-45ba-9cc4-15e5e3e1b055', '9c88bce0-6467-4f4f-a6f5-15070f1df02f', NULL, '2024-07-16 14:12:50', '2024-07-16 14:12:50'),
('9c897e1d-1cee-4658-9659-8f5657e8ff73', '9c897e1b-d589-4b03-b1a2-2929d66096ba', '9c88bce0-55a2-4618-91b1-2db69deddaa8', '9c88bce0-5af8-4289-94ae-83a847cd412a', NULL, '2024-07-16 15:23:22', '2024-07-16 15:23:22'),
('9c897e28-4e9d-455c-8997-fabb565f8080', '9c897e1b-d589-4b03-b1a2-2929d66096ba', '9c88bce0-5623-4aec-9eff-962988fc0ac7', '9c88bce0-5bde-409e-8485-8a8e9fdb02b1', NULL, '2024-07-16 15:23:30', '2024-07-16 15:23:30'),
('9c897e40-3ea5-46dc-9d3e-e9821db69615', '9c897e1b-d589-4b03-b1a2-2929d66096ba', '9c88bce0-5623-4aec-9eff-962988fc0ac7', '9c88bce0-5f62-4bee-be72-1facf886c6e8', NULL, '2024-07-16 15:23:45', '2024-07-16 15:23:45'),
('9c897e40-4725-42cf-acea-68c1af714812', '9c897e1b-d589-4b03-b1a2-2929d66096ba', '9c88bce0-5684-4848-9c77-c42f3ab7f1ec', '9c88bce0-6015-46e4-945e-e2594660a365', NULL, '2024-07-16 15:23:45', '2024-07-16 15:23:45'),
('9c897e56-f6d1-456b-93c7-83ec27cf83b4', '9c897e1b-d589-4b03-b1a2-2929d66096ba', '9c88bce0-5684-4848-9c77-c42f3ab7f1ec', '9c88bce0-60c4-48ad-a4c3-b99b88ae2d7f', NULL, '2024-07-16 15:24:00', '2024-07-16 15:24:00'),
('9c897e56-fd7a-48a1-831d-9ce29c47b253', '9c897e1b-d589-4b03-b1a2-2929d66096ba', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-6229-40e4-ad0c-a11d24c09db9', NULL, '2024-07-16 15:24:00', '2024-07-16 15:24:00'),
('9c897e6e-4e30-4229-9bcf-e58f7d5b9ea9', '9c897e1b-d589-4b03-b1a2-2929d66096ba', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-62b2-4413-a3f8-3b97b59d66ae', NULL, '2024-07-16 15:24:16', '2024-07-16 15:24:16'),
('9c897e94-951e-4106-a81c-a68811b6f23b', '9c897e1b-d589-4b03-b1a2-2929d66096ba', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-633a-4e19-bf9a-0c0411d85a3c', NULL, '2024-07-16 15:24:41', '2024-07-16 15:24:41'),
('9c897e94-a982-45e1-a77e-a7bbf0de4bd5', '9c897e1b-d589-4b03-b1a2-2929d66096ba', '9c88bce0-575d-45ba-9cc4-15e5e3e1b055', '9c88bce0-6467-4f4f-a6f5-15070f1df02f', NULL, '2024-07-16 15:24:41', '2024-07-16 15:24:41'),
('9c8a9c6c-0404-446a-ab23-d20b319b6783', '9c8a9c69-ee29-4024-a7e4-bf01ca4f10af', '9c88bce0-55a2-4618-91b1-2db69deddaa8', '9c88bce0-5af8-4289-94ae-83a847cd412a', NULL, '2024-07-17 04:43:57', '2024-07-17 04:43:57'),
('9c8add5d-9766-45c1-adb9-9cffa54f6cd7', '9c8add5d-7be5-4a95-a761-7060d4ffa4e4', '9c88bce0-55a2-4618-91b1-2db69deddaa8', '9c88bce0-5af8-4289-94ae-83a847cd412a', NULL, '2024-07-17 07:45:33', '2024-07-17 07:45:33'),
('9c8add91-64e9-415d-8e57-59cb43b60d18', '9c8add5d-7be5-4a95-a761-7060d4ffa4e4', '9c88bce0-5623-4aec-9eff-962988fc0ac7', '9c88bce0-5bde-409e-8485-8a8e9fdb02b1', NULL, '2024-07-17 07:46:07', '2024-07-17 07:46:07'),
('9c8adf2e-2095-4d51-998b-9d174b19d22a', '9c8add5d-7be5-4a95-a761-7060d4ffa4e4', '9c88bce0-5623-4aec-9eff-962988fc0ac7', '9c88bce0-5f62-4bee-be72-1facf886c6e8', NULL, '2024-07-17 07:50:37', '2024-07-17 07:50:37'),
('9c8adf2e-2476-49c2-ae4c-f3fb3d0cb4d4', '9c8add5d-7be5-4a95-a761-7060d4ffa4e4', '9c88bce0-5684-4848-9c77-c42f3ab7f1ec', '9c88bce0-6015-46e4-945e-e2594660a365', NULL, '2024-07-17 07:50:37', '2024-07-17 07:50:37'),
('9c8ae123-a0b3-4bf4-93fe-359bd62a56ff', '9c8add5d-7be5-4a95-a761-7060d4ffa4e4', '9c88bce0-5684-4848-9c77-c42f3ab7f1ec', '9c88bce0-60c4-48ad-a4c3-b99b88ae2d7f', NULL, '2024-07-17 07:56:06', '2024-07-17 07:56:06'),
('9c8ae123-a56a-465c-bcc4-8b4cbbc46a7b', '9c8add5d-7be5-4a95-a761-7060d4ffa4e4', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-6229-40e4-ad0c-a11d24c09db9', NULL, '2024-07-17 07:56:06', '2024-07-17 07:56:06'),
('9c8ae179-a68c-4c2b-aa14-a58037231ee6', '9c8add5d-7be5-4a95-a761-7060d4ffa4e4', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-62b2-4413-a3f8-3b97b59d66ae', NULL, '2024-07-17 07:57:02', '2024-07-17 07:57:02'),
('9c8ae1da-4bc7-4454-bc6f-d3ee322fcc7a', '9c8add5d-7be5-4a95-a761-7060d4ffa4e4', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-633a-4e19-bf9a-0c0411d85a3c', NULL, '2024-07-17 07:58:06', '2024-07-17 07:58:06'),
('9c8ae1da-57c8-4d4a-b320-8ffd0976e9e5', '9c8add5d-7be5-4a95-a761-7060d4ffa4e4', '9c88bce0-575d-45ba-9cc4-15e5e3e1b055', '9c88bce0-6467-4f4f-a6f5-15070f1df02f', NULL, '2024-07-17 07:58:06', '2024-07-17 07:58:06'),
('9c8f28c7-d3ca-4327-8e3e-8f86562fed5a', '9c8f28c6-6b8c-4010-b072-ecf759576ed3', '9c88bce0-55a2-4618-91b1-2db69deddaa8', '9c88bce0-5af8-4289-94ae-83a847cd412a', NULL, '2024-07-19 10:59:44', '2024-07-19 10:59:44'),
('9c8f28d6-309b-4726-84cc-238bdd8c693d', '9c8f28c6-6b8c-4010-b072-ecf759576ed3', '9c88bce0-5623-4aec-9eff-962988fc0ac7', '9c88bce0-5bde-409e-8485-8a8e9fdb02b1', NULL, '2024-07-19 10:59:53', '2024-07-19 10:59:53'),
('9c8f28e8-0617-49b7-8104-dbe923f8c5d4', '9c8f28c6-6b8c-4010-b072-ecf759576ed3', '9c88bce0-5623-4aec-9eff-962988fc0ac7', '9c88bce0-5f62-4bee-be72-1facf886c6e8', NULL, '2024-07-19 11:00:05', '2024-07-19 11:00:05'),
('9c8f28e8-0d3f-4e6f-879b-ebaf452d901a', '9c8f28c6-6b8c-4010-b072-ecf759576ed3', '9c88bce0-5684-4848-9c77-c42f3ab7f1ec', '9c88bce0-6015-46e4-945e-e2594660a365', NULL, '2024-07-19 11:00:05', '2024-07-19 11:00:05'),
('9c8f299a-b163-458d-8290-5eeb1884fdfa', '9c8f28c6-6b8c-4010-b072-ecf759576ed3', '9c88bce0-5684-4848-9c77-c42f3ab7f1ec', '9c88bce0-60c4-48ad-a4c3-b99b88ae2d7f', NULL, '2024-07-19 11:02:02', '2024-07-19 11:02:02'),
('9c8f299a-bb6d-483c-b6ea-683d0f36a764', '9c8f28c6-6b8c-4010-b072-ecf759576ed3', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-6229-40e4-ad0c-a11d24c09db9', NULL, '2024-07-19 11:02:02', '2024-07-19 11:02:02'),
('9c8f29d0-3e0b-4e90-9ce0-9d957241a5a7', '9c8f28c6-6b8c-4010-b072-ecf759576ed3', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-62b2-4413-a3f8-3b97b59d66ae', NULL, '2024-07-19 11:02:37', '2024-07-19 11:02:37'),
('9c8f2a1f-3737-452c-ad5a-e8eef7ec0ddf', '9c8f28c6-6b8c-4010-b072-ecf759576ed3', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-633a-4e19-bf9a-0c0411d85a3c', NULL, '2024-07-19 11:03:29', '2024-07-19 11:03:29'),
('9c8f2a1f-4b48-45c8-a879-5c762b47b44d', '9c8f28c6-6b8c-4010-b072-ecf759576ed3', '9c88bce0-575d-45ba-9cc4-15e5e3e1b055', '9c88bce0-6467-4f4f-a6f5-15070f1df02f', NULL, '2024-07-19 11:03:29', '2024-07-19 11:03:29'),
('9cc6af2c-bbfc-48af-918e-2b6d47dea089', '9cc6af29-8ea4-430a-bc1a-d94adfee8be3', '9c88bce0-55a2-4618-91b1-2db69deddaa8', '9c88bce0-5af8-4289-94ae-83a847cd412a', NULL, '2024-08-16 01:26:04', '2024-08-16 01:26:04'),
('9cc6af46-79d5-49bd-b2ea-c99166c1394d', '9cc6af29-8ea4-430a-bc1a-d94adfee8be3', '9c88bce0-5623-4aec-9eff-962988fc0ac7', '9c88bce0-5bde-409e-8485-8a8e9fdb02b1', NULL, '2024-08-16 01:26:20', '2024-08-16 01:26:20'),
('9cc6af92-2712-480d-a808-c7bc2bffc059', '9cc6af29-8ea4-430a-bc1a-d94adfee8be3', '9c88bce0-5623-4aec-9eff-962988fc0ac7', '9c88bce0-5f62-4bee-be72-1facf886c6e8', NULL, '2024-08-16 01:27:10', '2024-08-16 01:27:10'),
('9cc6af92-2dfd-4a5e-aebb-760cfb8fd3fd', '9cc6af29-8ea4-430a-bc1a-d94adfee8be3', '9c88bce0-5684-4848-9c77-c42f3ab7f1ec', '9c88bce0-6015-46e4-945e-e2594660a365', NULL, '2024-08-16 01:27:10', '2024-08-16 01:27:10'),
('9cc6b083-6112-4ea9-aa7b-05b88309f179', '9cc6af29-8ea4-430a-bc1a-d94adfee8be3', '9c88bce0-5684-4848-9c77-c42f3ab7f1ec', '9c88bce0-60c4-48ad-a4c3-b99b88ae2d7f', NULL, '2024-08-16 01:29:48', '2024-08-16 01:29:48'),
('9cc6b083-6a38-46bf-ac65-70b1f0add34f', '9cc6af29-8ea4-430a-bc1a-d94adfee8be3', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-6229-40e4-ad0c-a11d24c09db9', NULL, '2024-08-16 01:29:48', '2024-08-16 01:29:48'),
('9cc6b0ba-c475-4b23-9172-96c94b6fc95f', '9cc6af29-8ea4-430a-bc1a-d94adfee8be3', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-62b2-4413-a3f8-3b97b59d66ae', NULL, '2024-08-16 01:30:24', '2024-08-16 01:30:24'),
('9cc6b0f7-7c5c-4d03-bbcf-447cea253358', '9cc6af29-8ea4-430a-bc1a-d94adfee8be3', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-633a-4e19-bf9a-0c0411d85a3c', NULL, '2024-08-16 01:31:04', '2024-08-16 01:31:04'),
('9cc6b0f7-9cec-4941-a478-f302adebfab0', '9cc6af29-8ea4-430a-bc1a-d94adfee8be3', '9c88bce0-575d-45ba-9cc4-15e5e3e1b055', '9c88bce0-6467-4f4f-a6f5-15070f1df02f', NULL, '2024-08-16 01:31:04', '2024-08-16 01:31:04'),
('9cc75fb7-9367-40c6-b2dc-9a1b790dd46a', '9cc75fb6-421f-414f-a764-ea82ff845d12', '9c88bce0-55a2-4618-91b1-2db69deddaa8', '9c88bce0-5af8-4289-94ae-83a847cd412a', NULL, '2024-08-16 09:39:42', '2024-08-16 09:39:42'),
('9cc75fd2-fa43-4d83-be51-1627e09b4da4', '9cc75fb6-421f-414f-a764-ea82ff845d12', '9c88bce0-5623-4aec-9eff-962988fc0ac7', '9c88bce0-5bde-409e-8485-8a8e9fdb02b1', NULL, '2024-08-16 09:40:00', '2024-08-16 09:40:00'),
('9cc76059-a073-4349-9f53-d02083b2260f', '9cc75fb6-421f-414f-a764-ea82ff845d12', '9c88bce0-5623-4aec-9eff-962988fc0ac7', '9c88bce0-5f62-4bee-be72-1facf886c6e8', NULL, '2024-08-16 09:41:29', '2024-08-16 09:41:29'),
('9cc76059-a494-4ee3-b618-3e051b80c046', '9cc75fb6-421f-414f-a764-ea82ff845d12', '9c88bce0-5684-4848-9c77-c42f3ab7f1ec', '9c88bce0-6015-46e4-945e-e2594660a365', NULL, '2024-08-16 09:41:29', '2024-08-16 09:41:29'),
('9cc760ac-7207-42ec-b0cd-af33a895d582', '9cc75fb6-421f-414f-a764-ea82ff845d12', '9c88bce0-5684-4848-9c77-c42f3ab7f1ec', '9c88bce0-60c4-48ad-a4c3-b99b88ae2d7f', NULL, '2024-08-16 09:42:23', '2024-08-16 09:42:23'),
('9cc760ac-7526-408e-a0d9-d9149921197e', '9cc75fb6-421f-414f-a764-ea82ff845d12', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-6229-40e4-ad0c-a11d24c09db9', NULL, '2024-08-16 09:42:23', '2024-08-16 09:42:23'),
('9cc760e2-01e5-436b-b3d6-e641fc4cb0ab', '9cc75fb6-421f-414f-a764-ea82ff845d12', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-62b2-4413-a3f8-3b97b59d66ae', NULL, '2024-08-16 09:42:58', '2024-08-16 09:42:58'),
('9cc7611d-9e2f-4c34-aa3a-7955fe3184bd', '9cc75fb6-421f-414f-a764-ea82ff845d12', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-633a-4e19-bf9a-0c0411d85a3c', NULL, '2024-08-16 09:43:37', '2024-08-16 09:43:37'),
('9cc7611d-a7f7-42ba-8eec-30edce483099', '9cc75fb6-421f-414f-a764-ea82ff845d12', '9c88bce0-575d-45ba-9cc4-15e5e3e1b055', '9c88bce0-6467-4f4f-a6f5-15070f1df02f', NULL, '2024-08-16 09:43:37', '2024-08-16 09:43:37'),
('9ced9cc6-9996-44be-b49f-09d5dff623c2', '9ced9cc4-2433-4427-ab69-d51e5e3e286e', '9c88bce0-55a2-4618-91b1-2db69deddaa8', '9c88bce0-5af8-4289-94ae-83a847cd412a', NULL, '2024-09-04 09:51:54', '2024-09-04 09:51:54'),
('9ced9cdf-a76e-412a-aa2b-b209591c01d3', '9ced9cc4-2433-4427-ab69-d51e5e3e286e', '9c88bce0-5623-4aec-9eff-962988fc0ac7', '9c88bce0-5bde-409e-8485-8a8e9fdb02b1', NULL, '2024-09-04 09:52:10', '2024-09-04 09:52:10'),
('9ced9cfb-d132-46bf-b360-02016e4c102a', '9ced9cc4-2433-4427-ab69-d51e5e3e286e', '9c88bce0-5623-4aec-9eff-962988fc0ac7', '9c88bce0-5f62-4bee-be72-1facf886c6e8', NULL, '2024-09-04 09:52:29', '2024-09-04 09:52:29'),
('9ced9cfb-d6cc-493f-85c2-a719b6a5d9f0', '9ced9cc4-2433-4427-ab69-d51e5e3e286e', '9c88bce0-5684-4848-9c77-c42f3ab7f1ec', '9c88bce0-6015-46e4-945e-e2594660a365', NULL, '2024-09-04 09:52:29', '2024-09-04 09:52:29'),
('9ced9d62-2c6b-443c-b5e6-99556fc51592', '9ced9cc4-2433-4427-ab69-d51e5e3e286e', '9c88bce0-5684-4848-9c77-c42f3ab7f1ec', '9c88bce0-60c4-48ad-a4c3-b99b88ae2d7f', NULL, '2024-09-04 09:53:36', '2024-09-04 09:53:36'),
('9ced9d62-3236-4b5c-b980-ccb11692635a', '9ced9cc4-2433-4427-ab69-d51e5e3e286e', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-6229-40e4-ad0c-a11d24c09db9', NULL, '2024-09-04 09:53:36', '2024-09-04 09:53:36'),
('9ced9d96-69ac-4506-8fbf-db313bb8b54c', '9ced9cc4-2433-4427-ab69-d51e5e3e286e', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-62b2-4413-a3f8-3b97b59d66ae', NULL, '2024-09-04 09:54:10', '2024-09-04 09:54:10'),
('9ced9ddf-43a0-4e3e-94cc-8d1f05c562ce', '9ced9cc4-2433-4427-ab69-d51e5e3e286e', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-633a-4e19-bf9a-0c0411d85a3c', NULL, '2024-09-04 09:54:58', '2024-09-04 09:54:58'),
('9ced9ddf-5a31-48ef-9713-53c416651080', '9ced9cc4-2433-4427-ab69-d51e5e3e286e', '9c88bce0-575d-45ba-9cc4-15e5e3e1b055', '9c88bce0-6467-4f4f-a6f5-15070f1df02f', NULL, '2024-09-04 09:54:58', '2024-09-04 09:54:58'),
('9ced9f25-e4dc-480c-8fd5-893064bbf30f', '9ced9f25-cdcd-4a6a-98fd-cbe04dbea778', '9c88bce0-55a2-4618-91b1-2db69deddaa8', '9c88bce0-5af8-4289-94ae-83a847cd412a', NULL, '2024-09-04 09:58:32', '2024-09-04 09:58:32'),
('9ced9f34-512d-4832-b9b2-d3cb5769e9cc', '9ced9f25-cdcd-4a6a-98fd-cbe04dbea778', '9c88bce0-5623-4aec-9eff-962988fc0ac7', '9c88bce0-5bde-409e-8485-8a8e9fdb02b1', NULL, '2024-09-04 09:58:41', '2024-09-04 09:58:41'),
('9ced9f6c-932e-4526-ba48-b5b31dd98db6', '9ced9f25-cdcd-4a6a-98fd-cbe04dbea778', '9c88bce0-5623-4aec-9eff-962988fc0ac7', '9c88bce0-5d39-48bb-8e98-be64509185e2', '<p>Test</p>', '2024-09-04 09:59:18', '2024-09-04 09:59:18'),
('9ceda039-1764-45c5-831e-dfe7aed3857e', '9ced9f25-cdcd-4a6a-98fd-cbe04dbea778', '9c88bce0-5623-4aec-9eff-962988fc0ac7', '9c88bce0-5dee-4fb0-9855-ee7ca78b34e5', NULL, '2024-09-04 10:01:32', '2024-09-04 10:01:32'),
('9ceda04c-b4a3-4ba8-86ea-04740a463f27', '9ced9f25-cdcd-4a6a-98fd-cbe04dbea778', '9c88bce0-5623-4aec-9eff-962988fc0ac7', '9c88bce0-5e9c-4fa6-90e1-f93a77733d0f', NULL, '2024-09-04 10:01:45', '2024-09-04 10:01:45'),
('9ceda04c-bec7-4109-9a6b-0c2820bcb4b8', '9ced9f25-cdcd-4a6a-98fd-cbe04dbea778', '9c88bce0-5684-4848-9c77-c42f3ab7f1ec', '9c88bce0-6015-46e4-945e-e2594660a365', NULL, '2024-09-04 10:01:45', '2024-09-04 10:01:45'),
('9ceda0af-bc8e-43c9-a14d-7e5438309289', '9ced9f25-cdcd-4a6a-98fd-cbe04dbea778', '9c88bce0-5684-4848-9c77-c42f3ab7f1ec', '9c88bce0-60c4-48ad-a4c3-b99b88ae2d7f', NULL, '2024-09-04 10:02:50', '2024-09-04 10:02:50'),
('9ceda0af-c1fd-4ff5-b496-8b483d4e8b7a', '9ced9f25-cdcd-4a6a-98fd-cbe04dbea778', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-6229-40e4-ad0c-a11d24c09db9', NULL, '2024-09-04 10:02:50', '2024-09-04 10:02:50'),
('9ceda140-dd9c-4dd1-81d7-2cd8f934b397', '9ced9f25-cdcd-4a6a-98fd-cbe04dbea778', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-62b2-4413-a3f8-3b97b59d66ae', NULL, '2024-09-04 10:04:25', '2024-09-04 10:04:25'),
('9d75ff81-7bc4-4f30-82c6-7a29c3b89733', '9d75ff80-5690-4e27-ba73-ecbf1fef48e5', '9c88bce0-55a2-4618-91b1-2db69deddaa8', '9c88bce0-5af8-4289-94ae-83a847cd412a', NULL, '2024-11-11 05:00:34', '2024-11-11 05:00:34'),
('9d75ff95-6d6c-4b62-a747-4cdccecae2cf', '9d75ff80-5690-4e27-ba73-ecbf1fef48e5', '9c88bce0-5623-4aec-9eff-962988fc0ac7', '9c88bce0-5bde-409e-8485-8a8e9fdb02b1', NULL, '2024-11-11 05:00:47', '2024-11-11 05:00:47'),
('9d75ffbf-22a9-46cc-97a3-3d49a847921d', '9d75ff80-5690-4e27-ba73-ecbf1fef48e5', '9c88bce0-5623-4aec-9eff-962988fc0ac7', '9c88bce0-5f62-4bee-be72-1facf886c6e8', NULL, '2024-11-11 05:01:14', '2024-11-11 05:01:14'),
('9d75ffbf-2636-4531-be5a-bac491dac498', '9d75ff80-5690-4e27-ba73-ecbf1fef48e5', '9c88bce0-5684-4848-9c77-c42f3ab7f1ec', '9c88bce0-6015-46e4-945e-e2594660a365', NULL, '2024-11-11 05:01:14', '2024-11-11 05:01:14'),
('9d75ffe0-ace1-412e-b7d9-3240c6eaec8b', '9d75ff80-5690-4e27-ba73-ecbf1fef48e5', '9c88bce0-5684-4848-9c77-c42f3ab7f1ec', '9c88bce0-60c4-48ad-a4c3-b99b88ae2d7f', NULL, '2024-11-11 05:01:36', '2024-11-11 05:01:36'),
('9d75ffe0-afe9-4f25-af0a-d37dc657314b', '9d75ff80-5690-4e27-ba73-ecbf1fef48e5', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-6229-40e4-ad0c-a11d24c09db9', NULL, '2024-11-11 05:01:36', '2024-11-11 05:01:36'),
('9d760008-b9ab-4447-a7f1-1fb41577685b', '9d75ff80-5690-4e27-ba73-ecbf1fef48e5', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-62b2-4413-a3f8-3b97b59d66ae', NULL, '2024-11-11 05:02:02', '2024-11-11 05:02:02'),
('9d76003b-1222-44bb-b8ff-085992a549cf', '9d75ff80-5690-4e27-ba73-ecbf1fef48e5', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-633a-4e19-bf9a-0c0411d85a3c', NULL, '2024-11-11 05:02:35', '2024-11-11 05:02:35'),
('9d76003b-1fc6-45fa-8354-55e496529c3c', '9d75ff80-5690-4e27-ba73-ecbf1fef48e5', '9c88bce0-575d-45ba-9cc4-15e5e3e1b055', '9c88bce0-6467-4f4f-a6f5-15070f1df02f', NULL, '2024-11-11 05:02:35', '2024-11-11 05:02:35'),
('9e1f44a7-5094-45fa-b6a7-b37fba295ca4', '9e1f44a3-4f51-428b-bec8-55c268b15025', '9c88bce0-55a2-4618-91b1-2db69deddaa8', '9c88bce0-5af8-4289-94ae-83a847cd412a', NULL, '2025-02-03 08:28:49', '2025-02-03 08:28:49'),
('9e1f44bf-c319-4d29-8dff-c7f71204f2d4', '9e1f44a3-4f51-428b-bec8-55c268b15025', '9c88bce0-5623-4aec-9eff-962988fc0ac7', '9c88bce0-5bde-409e-8485-8a8e9fdb02b1', NULL, '2025-02-03 08:29:05', '2025-02-03 08:29:05'),
('9e1f44df-71a5-4ae7-b34e-bad14c04bd15', '9e1f44a3-4f51-428b-bec8-55c268b15025', '9c88bce0-5623-4aec-9eff-962988fc0ac7', '9c88bce0-5f62-4bee-be72-1facf886c6e8', NULL, '2025-02-03 08:29:26', '2025-02-03 08:29:26'),
('9e1f44df-7a68-405b-a214-603f5ffc85ce', '9e1f44a3-4f51-428b-bec8-55c268b15025', '9c88bce0-5684-4848-9c77-c42f3ab7f1ec', '9c88bce0-6015-46e4-945e-e2594660a365', NULL, '2025-02-03 08:29:26', '2025-02-03 08:29:26'),
('9e1f44ff-980f-4bf6-86b4-8be65b60f1d3', '9e1f44a3-4f51-428b-bec8-55c268b15025', '9c88bce0-5684-4848-9c77-c42f3ab7f1ec', '9c88bce0-60c4-48ad-a4c3-b99b88ae2d7f', NULL, '2025-02-03 08:29:47', '2025-02-03 08:29:47'),
('9e1f44ff-a041-4947-95c6-18b8b9395d73', '9e1f44a3-4f51-428b-bec8-55c268b15025', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-6229-40e4-ad0c-a11d24c09db9', NULL, '2025-02-03 08:29:47', '2025-02-03 08:29:47'),
('9e1f451b-f61e-40e9-8e74-fc972766de87', '9e1f44a3-4f51-428b-bec8-55c268b15025', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-62b2-4413-a3f8-3b97b59d66ae', NULL, '2025-02-03 08:30:06', '2025-02-03 08:30:06'),
('9e1f457a-e842-4b96-9aab-07f591447769', '9e1f44a3-4f51-428b-bec8-55c268b15025', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-633a-4e19-bf9a-0c0411d85a3c', NULL, '2025-02-03 08:31:08', '2025-02-03 08:31:08'),
('9e1f457a-fdb5-4522-b1a1-231bdb5515c6', '9e1f44a3-4f51-428b-bec8-55c268b15025', '9c88bce0-575d-45ba-9cc4-15e5e3e1b055', '9c88bce0-6467-4f4f-a6f5-15070f1df02f', NULL, '2025-02-03 08:31:08', '2025-02-03 08:31:08'),
('9f72d73e-a49d-442b-a0c6-a35a8e0c0756', '9f72d73c-0348-4f88-91ec-adc292d9e6e5', '9c88bce0-55a2-4618-91b1-2db69deddaa8', '9c88bce0-5af8-4289-94ae-83a847cd412a', NULL, '2025-07-22 03:44:22', '2025-07-22 03:44:22'),
('9f72d74e-33b4-4439-8919-480f06f81b4a', '9f72d73c-0348-4f88-91ec-adc292d9e6e5', '9c88bce0-5623-4aec-9eff-962988fc0ac7', '9c88bce0-5bde-409e-8485-8a8e9fdb02b1', NULL, '2025-07-22 03:44:33', '2025-07-22 03:44:33'),
('9f72d76b-0a45-4fea-9282-0376f6b03bca', '9f72d73c-0348-4f88-91ec-adc292d9e6e5', '9c88bce0-5623-4aec-9eff-962988fc0ac7', '9c88bce0-5f62-4bee-be72-1facf886c6e8', NULL, '2025-07-22 03:44:52', '2025-07-22 03:44:52'),
('9f72d76b-0d92-4c46-8976-0f0873891f99', '9f72d73c-0348-4f88-91ec-adc292d9e6e5', '9c88bce0-5684-4848-9c77-c42f3ab7f1ec', '9c88bce0-6015-46e4-945e-e2594660a365', NULL, '2025-07-22 03:44:52', '2025-07-22 03:44:52'),
('9f72d79c-9264-4064-a6ff-ba6c24a720ea', '9f72d73c-0348-4f88-91ec-adc292d9e6e5', '9c88bce0-5684-4848-9c77-c42f3ab7f1ec', '9c88bce0-60c4-48ad-a4c3-b99b88ae2d7f', NULL, '2025-07-22 03:45:24', '2025-07-22 03:45:24'),
('9f72d79c-96a4-4d6e-b48f-2a527fa7e3b6', '9f72d73c-0348-4f88-91ec-adc292d9e6e5', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-6229-40e4-ad0c-a11d24c09db9', NULL, '2025-07-22 03:45:24', '2025-07-22 03:45:24'),
('9f72d7b8-5430-41d0-850a-6b75ce879953', '9f72d73c-0348-4f88-91ec-adc292d9e6e5', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-62b2-4413-a3f8-3b97b59d66ae', NULL, '2025-07-22 03:45:42', '2025-07-22 03:45:42'),
('9f72d7ec-e66f-4206-abca-2db643d2334e', '9f72d73c-0348-4f88-91ec-adc292d9e6e5', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-633a-4e19-bf9a-0c0411d85a3c', NULL, '2025-07-22 03:46:17', '2025-07-22 03:46:17'),
('9f72d7ec-ed24-4720-b727-3c8cf1074725', '9f72d73c-0348-4f88-91ec-adc292d9e6e5', '9c88bce0-575d-45ba-9cc4-15e5e3e1b055', '9c88bce0-6467-4f4f-a6f5-15070f1df02f', NULL, '2025-07-22 03:46:17', '2025-07-22 03:46:17'),
('9f72d8e4-7feb-46a8-93dc-a2b4d04a9aaf', '9f72d8e4-70d1-4526-abfd-60aa34ed5ce8', '9c88bce0-55a2-4618-91b1-2db69deddaa8', '9c88bce0-5af8-4289-94ae-83a847cd412a', NULL, '2025-07-22 03:48:59', '2025-07-22 03:48:59'),
('9f72d8f5-bb68-4de0-aaa4-e3a4b89ad140', '9f72d8e4-70d1-4526-abfd-60aa34ed5ce8', '9c88bce0-5623-4aec-9eff-962988fc0ac7', '9c88bce0-5bde-409e-8485-8a8e9fdb02b1', NULL, '2025-07-22 03:49:10', '2025-07-22 03:49:10'),
('9f72d903-1467-4587-a52c-9888d21c1e73', '9f72d8e4-70d1-4526-abfd-60aa34ed5ce8', '9c88bce0-5623-4aec-9eff-962988fc0ac7', '9c88bce0-5f62-4bee-be72-1facf886c6e8', NULL, '2025-07-22 03:49:19', '2025-07-22 03:49:19'),
('9f72d903-188e-4319-8e39-b0ce749f5af6', '9f72d8e4-70d1-4526-abfd-60aa34ed5ce8', '9c88bce0-5684-4848-9c77-c42f3ab7f1ec', '9c88bce0-6015-46e4-945e-e2594660a365', NULL, '2025-07-22 03:49:19', '2025-07-22 03:49:19'),
('9f72d917-4c09-41db-9681-4275e18b67ee', '9f72d8e4-70d1-4526-abfd-60aa34ed5ce8', '9c88bce0-5684-4848-9c77-c42f3ab7f1ec', '9c88bce0-60c4-48ad-a4c3-b99b88ae2d7f', NULL, '2025-07-22 03:49:32', '2025-07-22 03:49:32'),
('9f72d917-502f-4972-8ed2-3c54116a8335', '9f72d8e4-70d1-4526-abfd-60aa34ed5ce8', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-6229-40e4-ad0c-a11d24c09db9', NULL, '2025-07-22 03:49:32', '2025-07-22 03:49:32'),
('9f72d92d-f536-4c21-b8ce-3aa3eb3fd75d', '9f72d8e4-70d1-4526-abfd-60aa34ed5ce8', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-62b2-4413-a3f8-3b97b59d66ae', NULL, '2025-07-22 03:49:47', '2025-07-22 03:49:47'),
('9f72d950-d632-4ca4-828b-388989ddfeeb', '9f72d8e4-70d1-4526-abfd-60aa34ed5ce8', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-633a-4e19-bf9a-0c0411d85a3c', NULL, '2025-07-22 03:50:10', '2025-07-22 03:50:10'),
('9f72d950-dccd-481f-82d3-cfc56dea2921', '9f72d8e4-70d1-4526-abfd-60aa34ed5ce8', '9c88bce0-575d-45ba-9cc4-15e5e3e1b055', '9c88bce0-6467-4f4f-a6f5-15070f1df02f', NULL, '2025-07-22 03:50:10', '2025-07-22 03:50:10'),
('9f82c46d-167e-4e36-96eb-e2af337b9620', '9f82c46a-26a6-4167-a41f-ef3476cd4f9e', '9c88bce0-55a2-4618-91b1-2db69deddaa8', '9c88bce0-5af8-4289-94ae-83a847cd412a', NULL, '2025-07-30 01:45:00', '2025-07-30 01:45:00'),
('9f82c479-999c-4e66-8ace-c26474d383c8', '9f82c46a-26a6-4167-a41f-ef3476cd4f9e', '9c88bce0-5623-4aec-9eff-962988fc0ac7', '9c88bce0-5bde-409e-8485-8a8e9fdb02b1', NULL, '2025-07-30 01:45:08', '2025-07-30 01:45:08'),
('9f82c48f-2c60-4631-9af5-cd8db6f923fc', '9f82c46a-26a6-4167-a41f-ef3476cd4f9e', '9c88bce0-5623-4aec-9eff-962988fc0ac7', '9c88bce0-5f62-4bee-be72-1facf886c6e8', NULL, '2025-07-30 01:45:22', '2025-07-30 01:45:22'),
('9f82c48f-3289-4e3f-b9e7-1f56fe3a6e60', '9f82c46a-26a6-4167-a41f-ef3476cd4f9e', '9c88bce0-5684-4848-9c77-c42f3ab7f1ec', '9c88bce0-6015-46e4-945e-e2594660a365', NULL, '2025-07-30 01:45:22', '2025-07-30 01:45:22'),
('9f82c4a5-492d-44cc-9996-f6640074577f', '9f82c46a-26a6-4167-a41f-ef3476cd4f9e', '9c88bce0-5684-4848-9c77-c42f3ab7f1ec', '9c88bce0-60c4-48ad-a4c3-b99b88ae2d7f', NULL, '2025-07-30 01:45:37', '2025-07-30 01:45:37'),
('9f82c4a5-545e-4d45-a5e0-50155c4cbdb0', '9f82c46a-26a6-4167-a41f-ef3476cd4f9e', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-6229-40e4-ad0c-a11d24c09db9', NULL, '2025-07-30 01:45:37', '2025-07-30 01:45:37'),
('9f82c4c0-d862-438d-8e08-506650137048', '9f82c46a-26a6-4167-a41f-ef3476cd4f9e', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-62b2-4413-a3f8-3b97b59d66ae', NULL, '2025-07-30 01:45:55', '2025-07-30 01:45:55'),
('9f82c4e1-58c1-4000-876a-03d454e7297d', '9f82c46a-26a6-4167-a41f-ef3476cd4f9e', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-633a-4e19-bf9a-0c0411d85a3c', NULL, '2025-07-30 01:46:16', '2025-07-30 01:46:16'),
('9f82c4e1-6a27-406a-85d8-45fe6dcd1f7e', '9f82c46a-26a6-4167-a41f-ef3476cd4f9e', '9c88bce0-575d-45ba-9cc4-15e5e3e1b055', '9c88bce0-6467-4f4f-a6f5-15070f1df02f', NULL, '2025-07-30 01:46:16', '2025-07-30 01:46:16'),
('9f82c93a-01ae-4faa-aec0-7c51cc16bb84', '9f82c939-f250-4125-87a3-28bd72da5406', '9c88bce0-55a2-4618-91b1-2db69deddaa8', '9c88bce0-5af8-4289-94ae-83a847cd412a', NULL, '2025-07-30 01:58:25', '2025-07-30 01:58:25'),
('9f82c945-fef0-4878-82dc-71fc720eafca', '9f72d73c-0348-4f88-91ec-adc292d9e6e5', '9c88bce0-57c0-4395-a813-89670055c69e', '9c88bce0-6544-46ec-a4ff-b1b617b9ba21', NULL, '2025-07-30 01:58:33', '2025-07-30 01:58:33'),
('9f82c946-0467-4668-be91-d35783d7dca8', '9f82c46a-26a6-4167-a41f-ef3476cd4f9e', '9c88bce0-57c0-4395-a813-89670055c69e', '9c88bce0-6544-46ec-a4ff-b1b617b9ba21', NULL, '2025-07-30 01:58:33', '2025-07-30 01:58:33'),
('9f82c946-0862-40b0-a644-33e8596081c6', '9c88be9d-e2b9-4c38-a1a5-a8456f7d1e04', '9c88bce0-588c-43cb-89ad-11dd9976a558', '9c88bce0-65e8-4e1d-80e3-5bb0cdbe5378', NULL, '2025-07-30 01:58:33', '2025-07-30 01:58:33'),
('9f82c946-0c38-4f5f-b2a0-2c64f46e73ac', '9c88ec12-e5f9-412d-a89a-7ff9b5213386', '9c88bce0-588c-43cb-89ad-11dd9976a558', '9c88bce0-65e8-4e1d-80e3-5bb0cdbe5378', NULL, '2025-07-30 01:58:33', '2025-07-30 01:58:33'),
('9f82c946-0fc8-4f53-b015-02797a821d92', '9c896460-f6e7-4bef-9296-44c4ba221fc5', '9c88bce0-588c-43cb-89ad-11dd9976a558', '9c88bce0-65e8-4e1d-80e3-5bb0cdbe5378', NULL, '2025-07-30 01:58:33', '2025-07-30 01:58:33'),
('9f82c946-135a-490a-a56c-350091c83c72', '9c897e1b-d589-4b03-b1a2-2929d66096ba', '9c88bce0-588c-43cb-89ad-11dd9976a558', '9c88bce0-65e8-4e1d-80e3-5bb0cdbe5378', NULL, '2025-07-30 01:58:33', '2025-07-30 01:58:33'),
('9f82c946-1708-459c-9990-b7dfcda097c5', '9c8add5d-7be5-4a95-a761-7060d4ffa4e4', '9c88bce0-588c-43cb-89ad-11dd9976a558', '9c88bce0-65e8-4e1d-80e3-5bb0cdbe5378', NULL, '2025-07-30 01:58:33', '2025-07-30 01:58:33'),
('9f82c946-1aaa-4702-951d-b5d703d2f402', '9c8f28c6-6b8c-4010-b072-ecf759576ed3', '9c88bce0-588c-43cb-89ad-11dd9976a558', '9c88bce0-65e8-4e1d-80e3-5bb0cdbe5378', NULL, '2025-07-30 01:58:33', '2025-07-30 01:58:33'),
('9f82c946-1e67-4dff-bcb3-03f93775887d', '9cc6af29-8ea4-430a-bc1a-d94adfee8be3', '9c88bce0-588c-43cb-89ad-11dd9976a558', '9c88bce0-65e8-4e1d-80e3-5bb0cdbe5378', NULL, '2025-07-30 01:58:33', '2025-07-30 01:58:33'),
('9f82c946-220f-4c3a-8288-e809201251a3', '9cc75fb6-421f-414f-a764-ea82ff845d12', '9c88bce0-588c-43cb-89ad-11dd9976a558', '9c88bce0-65e8-4e1d-80e3-5bb0cdbe5378', NULL, '2025-07-30 01:58:33', '2025-07-30 01:58:33'),
('9f82c946-25b8-4039-806f-06d04b178def', '9ced9cc4-2433-4427-ab69-d51e5e3e286e', '9c88bce0-588c-43cb-89ad-11dd9976a558', '9c88bce0-65e8-4e1d-80e3-5bb0cdbe5378', NULL, '2025-07-30 01:58:33', '2025-07-30 01:58:33'),
('9f82c946-2913-4ae1-9d7b-d3f06baf4c68', '9d75ff80-5690-4e27-ba73-ecbf1fef48e5', '9c88bce0-588c-43cb-89ad-11dd9976a558', '9c88bce0-65e8-4e1d-80e3-5bb0cdbe5378', NULL, '2025-07-30 01:58:33', '2025-07-30 01:58:33'),
('9f82c946-2b23-4e79-8b60-da70a795b071', '9e1f44a3-4f51-428b-bec8-55c268b15025', '9c88bce0-588c-43cb-89ad-11dd9976a558', '9c88bce0-65e8-4e1d-80e3-5bb0cdbe5378', NULL, '2025-07-30 01:58:33', '2025-07-30 01:58:33'),
('9f82c94a-8f4c-4a2f-8ac3-eae7e0606d94', '9f82c939-f250-4125-87a3-28bd72da5406', '9c88bce0-5623-4aec-9eff-962988fc0ac7', '9c88bce0-5bde-409e-8485-8a8e9fdb02b1', NULL, '2025-07-30 01:58:36', '2025-07-30 01:58:36'),
('9f82c959-31cc-4b19-beb2-c1ced47a3dc6', '9f82c939-f250-4125-87a3-28bd72da5406', '9c88bce0-5623-4aec-9eff-962988fc0ac7', '9c88bce0-5f62-4bee-be72-1facf886c6e8', NULL, '2025-07-30 01:58:46', '2025-07-30 01:58:46'),
('9f82c959-3547-4c9f-86f0-49c263fde50b', '9f82c939-f250-4125-87a3-28bd72da5406', '9c88bce0-5684-4848-9c77-c42f3ab7f1ec', '9c88bce0-6015-46e4-945e-e2594660a365', NULL, '2025-07-30 01:58:46', '2025-07-30 01:58:46'),
('9f82c97c-f671-4922-ad96-dc6d9fb169d2', '9f82c939-f250-4125-87a3-28bd72da5406', '9c88bce0-5684-4848-9c77-c42f3ab7f1ec', '9c88bce0-60c4-48ad-a4c3-b99b88ae2d7f', NULL, '2025-07-30 01:59:09', '2025-07-30 01:59:09'),
('9f82c97c-f9c8-40d3-a144-30805b4bb9c0', '9f82c939-f250-4125-87a3-28bd72da5406', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-6229-40e4-ad0c-a11d24c09db9', NULL, '2025-07-30 01:59:09', '2025-07-30 01:59:09'),
('9f82c9a8-5572-4558-9d77-531a3668b1be', '9f82c939-f250-4125-87a3-28bd72da5406', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-62b2-4413-a3f8-3b97b59d66ae', NULL, '2025-07-30 01:59:38', '2025-07-30 01:59:38'),
('9f82c9e4-60a1-45ca-9dc5-42f2d6cacb69', '9f82c939-f250-4125-87a3-28bd72da5406', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-633a-4e19-bf9a-0c0411d85a3c', NULL, '2025-07-30 02:00:17', '2025-07-30 02:00:17'),
('9f82c9e4-66a7-4ad2-9a48-0efd1348c266', '9f82c939-f250-4125-87a3-28bd72da5406', '9c88bce0-575d-45ba-9cc4-15e5e3e1b055', '9c88bce0-6467-4f4f-a6f5-15070f1df02f', NULL, '2025-07-30 02:00:17', '2025-07-30 02:00:17'),
('9fb11dc8-fb5a-48d7-a652-716d57434351', '9fb11dc6-8e75-4f98-b500-7781b2ae47a8', '9c88bce0-55a2-4618-91b1-2db69deddaa8', '9c88bce0-5af8-4289-94ae-83a847cd412a', NULL, '2025-08-22 02:42:57', '2025-08-22 02:42:57'),
('9fb11dd9-2967-4bd1-890f-e8e3d957e072', '9f72d73c-0348-4f88-91ec-adc292d9e6e5', '9c88bce0-588c-43cb-89ad-11dd9976a558', '9c88bce0-65e8-4e1d-80e3-5bb0cdbe5378', NULL, '2025-08-22 02:43:07', '2025-08-22 02:43:07'),
('9fb11dd9-2e3c-4719-b5db-8a162235334e', '9f72d8e4-70d1-4526-abfd-60aa34ed5ce8', '9c88bce0-588c-43cb-89ad-11dd9976a558', '9c88bce0-65e8-4e1d-80e3-5bb0cdbe5378', NULL, '2025-08-22 02:43:08', '2025-08-22 02:43:08'),
('9fb11dd9-3176-45b5-9d96-764ea53b76d2', '9f82c46a-26a6-4167-a41f-ef3476cd4f9e', '9c88bce0-588c-43cb-89ad-11dd9976a558', '9c88bce0-65e8-4e1d-80e3-5bb0cdbe5378', NULL, '2025-08-22 02:43:08', '2025-08-22 02:43:08'),
('9fb11dd9-3462-46cf-b9f7-89f6d17fd001', '9f82c939-f250-4125-87a3-28bd72da5406', '9c88bce0-588c-43cb-89ad-11dd9976a558', '9c88bce0-65e8-4e1d-80e3-5bb0cdbe5378', NULL, '2025-08-22 02:43:08', '2025-08-22 02:43:08'),
('9fb11ddd-f2e2-41a1-8705-fbe6b888a269', '9fb11dc6-8e75-4f98-b500-7781b2ae47a8', '9c88bce0-5623-4aec-9eff-962988fc0ac7', '9c88bce0-5bde-409e-8485-8a8e9fdb02b1', NULL, '2025-08-22 02:43:11', '2025-08-22 02:43:11'),
('9fb11df7-1895-4fb8-93e1-9062cebddbaf', '9fb11dc6-8e75-4f98-b500-7781b2ae47a8', '9c88bce0-5623-4aec-9eff-962988fc0ac7', '9c88bce0-5f62-4bee-be72-1facf886c6e8', NULL, '2025-08-22 02:43:27', '2025-08-22 02:43:27'),
('9fb11df7-1ce4-4b8a-a4e3-b4e816ecb106', '9fb11dc6-8e75-4f98-b500-7781b2ae47a8', '9c88bce0-5684-4848-9c77-c42f3ab7f1ec', '9c88bce0-6015-46e4-945e-e2594660a365', NULL, '2025-08-22 02:43:27', '2025-08-22 02:43:27'),
('9fb11e26-ca2d-4b00-9a79-7b04a2756ad4', '9fb11dc6-8e75-4f98-b500-7781b2ae47a8', '9c88bce0-5684-4848-9c77-c42f3ab7f1ec', '9c88bce0-60c4-48ad-a4c3-b99b88ae2d7f', NULL, '2025-08-22 02:43:58', '2025-08-22 02:43:58'),
('9fb11e26-cd0d-4db5-99a1-3318533df41e', '9fb11dc6-8e75-4f98-b500-7781b2ae47a8', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-6229-40e4-ad0c-a11d24c09db9', NULL, '2025-08-22 02:43:58', '2025-08-22 02:43:58'),
('9fb1209d-bd72-4753-b839-1a0b2539a863', '9fb11dc6-8e75-4f98-b500-7781b2ae47a8', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-62b2-4413-a3f8-3b97b59d66ae', NULL, '2025-08-22 02:50:52', '2025-08-22 02:50:52'),
('9fb120d7-12cf-4362-b966-bb7e0ec659e1', '9fb11dc6-8e75-4f98-b500-7781b2ae47a8', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-633a-4e19-bf9a-0c0411d85a3c', NULL, '2025-08-22 02:51:29', '2025-08-22 02:51:29'),
('9fb120d7-1977-4ab5-940a-b458ad1ac07c', '9fb11dc6-8e75-4f98-b500-7781b2ae47a8', '9c88bce0-575d-45ba-9cc4-15e5e3e1b055', '9c88bce0-6467-4f4f-a6f5-15070f1df02f', NULL, '2025-08-22 02:51:29', '2025-08-22 02:51:29'),
('9fb16bfe-c123-4f62-af72-d1b79b8c34b6', '9fb16bfc-13d9-4b68-a7a2-bfbac976e0f8', '9c88bce0-55a2-4618-91b1-2db69deddaa8', '9c88bce0-5af8-4289-94ae-83a847cd412a', NULL, '2025-08-22 06:21:38', '2025-08-22 06:21:38'),
('9fb16c15-0e8d-4451-bb43-801317286a8e', '9fb16bfc-13d9-4b68-a7a2-bfbac976e0f8', '9c88bce0-5623-4aec-9eff-962988fc0ac7', '9c88bce0-5bde-409e-8485-8a8e9fdb02b1', NULL, '2025-08-22 06:21:53', '2025-08-22 06:21:53'),
('9fb16c28-2b63-43d3-ad20-5c06143b3e65', '9fb16bfc-13d9-4b68-a7a2-bfbac976e0f8', '9c88bce0-5623-4aec-9eff-962988fc0ac7', '9c88bce0-5f62-4bee-be72-1facf886c6e8', NULL, '2025-08-22 06:22:06', '2025-08-22 06:22:06'),
('9fb16c28-2f8a-40a9-aa1c-08356df662b1', '9fb16bfc-13d9-4b68-a7a2-bfbac976e0f8', '9c88bce0-5684-4848-9c77-c42f3ab7f1ec', '9c88bce0-6015-46e4-945e-e2594660a365', NULL, '2025-08-22 06:22:06', '2025-08-22 06:22:06'),
('9fb16c56-eb1f-4d0b-b561-86fb948ad5c2', '9fb16bfc-13d9-4b68-a7a2-bfbac976e0f8', '9c88bce0-5684-4848-9c77-c42f3ab7f1ec', '9c88bce0-60c4-48ad-a4c3-b99b88ae2d7f', NULL, '2025-08-22 06:22:36', '2025-08-22 06:22:36'),
('9fb16c56-eeb4-4df4-a353-0ca18d9c518e', '9fb16bfc-13d9-4b68-a7a2-bfbac976e0f8', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-6229-40e4-ad0c-a11d24c09db9', NULL, '2025-08-22 06:22:36', '2025-08-22 06:22:36'),
('9fb16c7c-12f4-484f-b120-fe447f704754', '9fb16bfc-13d9-4b68-a7a2-bfbac976e0f8', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-62b2-4413-a3f8-3b97b59d66ae', NULL, '2025-08-22 06:23:00', '2025-08-22 06:23:00'),
('9fb16ce9-1526-4c94-b848-b190bd09ed9e', '9fb16bfc-13d9-4b68-a7a2-bfbac976e0f8', '9c88bce0-56f3-417c-bb62-66e382491dfc', '9c88bce0-633a-4e19-bf9a-0c0411d85a3c', NULL, '2025-08-22 06:24:12', '2025-08-22 06:24:12'),
('9fb16ce9-1d22-4fb2-8e3f-81b8605bc556', '9fb16bfc-13d9-4b68-a7a2-bfbac976e0f8', '9c88bce0-575d-45ba-9cc4-15e5e3e1b055', '9c88bce0-6467-4f4f-a6f5-15070f1df02f', NULL, '2025-08-22 06:24:12', '2025-08-22 06:24:12'),
('9fb16f46-b5cd-4871-9cee-e8ab112a794a', '9fb16f46-a6fa-499e-9168-52427980c4be', '9c88bce0-55a2-4618-91b1-2db69deddaa8', '9c88bce0-5af8-4289-94ae-83a847cd412a', NULL, '2025-08-22 06:30:49', '2025-08-22 06:30:49'),
('9fb16f50-b456-4ae1-85ce-17a07af8d36c', '9fb16f46-a6fa-499e-9168-52427980c4be', '9c88bce0-5623-4aec-9eff-962988fc0ac7', '9c88bce0-5bde-409e-8485-8a8e9fdb02b1', NULL, '2025-08-22 06:30:55', '2025-08-22 06:30:55'),
('9fb16f92-419a-493e-9787-858777dbec75', '9fb16f46-a6fa-499e-9168-52427980c4be', '9c88bce0-58f3-4163-ad54-56d75aa94c4d', '9c88bce0-668c-45d5-a4ce-44a44076709a', '<p>Test</p>', '2025-08-22 06:31:38', '2025-08-22 06:31:38');

-- --------------------------------------------------------

--
-- Table structure for table `projects`
--

CREATE TABLE `projects` (
  `id` char(36) NOT NULL,
  `user_id` char(36) NOT NULL,
  `project_category_id` char(36) NOT NULL,
  `category_project_submission_status_id` char(36) NOT NULL,
  `title` varchar(100) NOT NULL,
  `description` text NOT NULL,
  `nominal_required` decimal(15,2) NOT NULL,
  `description_of_use_of_funds` longtext NOT NULL,
  `collateral_assets` varchar(150) NOT NULL,
  `collateral_value` decimal(15,2) NOT NULL,
  `business_location_province_id` varchar(255) NOT NULL,
  `business_location_city_id` varchar(255) NOT NULL,
  `business_location_subdistrict_id` varchar(255) NOT NULL,
  `details_of_business_location` varchar(200) NOT NULL,
  `income_per_month` decimal(15,2) NOT NULL,
  `projected_revenue_per_month` longtext NOT NULL,
  `expenses_per_month` decimal(15,2) NOT NULL,
  `projected_monthly_expenses` longtext NOT NULL,
  `income_statement_upload_every` int(11) NOT NULL,
  `description_of_profit_sharing` longtext NOT NULL,
  `profit_sharing_percentage` double NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `projects`
--

INSERT INTO `projects` (`id`, `user_id`, `project_category_id`, `category_project_submission_status_id`, `title`, `description`, `nominal_required`, `description_of_use_of_funds`, `collateral_assets`, `collateral_value`, `business_location_province_id`, `business_location_city_id`, `business_location_subdistrict_id`, `details_of_business_location`, `income_per_month`, `projected_revenue_per_month`, `expenses_per_month`, `projected_monthly_expenses`, `income_statement_upload_every`, `description_of_profit_sharing`, `profit_sharing_percentage`, `created_at`, `updated_at`) VALUES
('9c88be9d-e2b9-4c38-a1a5-a8456f7d1e04', '9c88bcdd-65b5-4b65-a824-0cdaf7b463a5', '9c88bce0-5396-4126-9b12-0c879404aa99', '9c88bce0-588c-43cb-89ad-11dd9976a558', 'Nihil sapiente quis', '<p>abc</p>', 9.00, '<p>abc</p>', 'Ex reprehenderit sed', 41.00, '2', '2', '2', 'Consectetur animi', 433.00, '<p>abc</p>', 6.00, '<p>abc</p>', 12, '<p>abc</p>', 4, '2024-07-16 06:27:55', '2025-07-30 01:58:33'),
('9c88ec12-e5f9-412d-a89a-7ff9b5213386', '9c88bcdd-b4a4-4d6f-902e-ea6e640db1a2', '9c88bce0-5487-49a5-b975-a62de360a869', '9c88bce0-588c-43cb-89ad-11dd9976a558', 'Test', '<p>abc</p>', 10000000.00, '<p>abc</p>', 'KTP', 10000000.00, '3', '2', '2', 'Alias deleniti dolor', 1000000.00, '<p>abc</p>', 100000.00, '<p>abc</p>', 3, '<p>abc</p>', 10, '2024-07-16 08:35:01', '2025-07-30 01:58:33'),
('9c896460-f6e7-4bef-9296-44c4ba221fc5', '9c88bcdd-65b5-4b65-a824-0cdaf7b463a5', '9c88bce0-5396-4126-9b12-0c879404aa99', '9c88bce0-588c-43cb-89ad-11dd9976a558', 'Explicabo Rerum cul', '<p>abc</p>', 1000000.00, '<p>abc</p>', 'Quo quia nisi proide', 48.00, '1', '2', '1', 'Deserunt qui dolor v', 1000000.00, '<p>abc</p>', 500000.00, '<p>abc</p>', 3, '<p>abc</p>', 27, '2024-07-16 14:11:25', '2025-07-30 01:58:33'),
('9c897e1b-d589-4b03-b1a2-2929d66096ba', '9c88bcde-0697-4e00-ac49-be11c6821fe1', '9c88bce0-5487-49a5-b975-a62de360a869', '9c88bce0-588c-43cb-89ad-11dd9976a558', 'Atque qui perspiciat', '<p>abc</p>', 25000000.00, '<p>abc</p>', 'Sint similique inven', 10000000.00, '3', '2', '2', 'Qui adipisicing qui', 15000000.00, '<p>abc</p>', 80000000.00, '<p>abc</p>', 3, '<p>abc</p>', 31, '2024-07-16 15:23:22', '2025-07-30 01:58:33'),
('9c8a9c69-ee29-4024-a7e4-bf01ca4f10af', '9c88bcdf-a5dc-43f1-943f-8d16ce1d1437', '9c88bce0-5487-49a5-b975-a62de360a869', '9c88bce0-55a2-4618-91b1-2db69deddaa8', 'Consequatur omnis pa', '<p>abc</p>', 44.00, '<p>abc</p>', 'Sed laboris blanditi', 77.00, '2', '1', '3', 'Perspiciatis adipis', 604.00, '<p>abc</p>', 11.00, '<p>abc</p>', 6, '<p>abc</p>', 17, '2024-07-17 04:43:56', '2024-07-17 04:43:56'),
('9c8add5d-7be5-4a95-a761-7060d4ffa4e4', '9c88bcdd-65b5-4b65-a824-0cdaf7b463a5', '9c88bce0-5396-4126-9b12-0c879404aa99', '9c88bce0-588c-43cb-89ad-11dd9976a558', 'Stand Pisang Naga', '<p><strong>Lorem Ipsum</strong> is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.</p>', 100000.00, '<p><strong>Lorem Ipsum</strong> is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.</p>', 'KTP', 100000.00, '1', '1', '2', 'Malang', 100000.00, '<p><strong>Lorem Ipsum</strong> is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.</p>', 100000.00, '<p><strong>Lorem Ipsum</strong> is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.</p>', 3, '<p><strong>Lorem Ipsum</strong> is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.</p>', 10, '2024-07-17 07:45:33', '2025-07-30 01:58:33'),
('9c8f28c6-6b8c-4010-b072-ecf759576ed3', '9c88bcdd-65b5-4b65-a824-0cdaf7b463a5', '9c88bce0-5487-49a5-b975-a62de360a869', '9c88bce0-588c-43cb-89ad-11dd9976a558', 'Cillum eius laborios', '<p>abc</p>', 94.00, '<p>abc</p>', 'Veritatis ullam eu e', 27.00, '3', '2', '1', 'Voluptatem mollit is', 424.00, '<p>abc</p>', 10.00, '<p>abc</p>', 3, '<p>abc</p>', 90, '2024-07-19 10:59:43', '2025-07-30 01:58:33'),
('9cc6af29-8ea4-430a-bc1a-d94adfee8be3', '9c88bcdd-65b5-4b65-a824-0cdaf7b463a5', '9c88bce0-5396-4126-9b12-0c879404aa99', '9c88bce0-588c-43cb-89ad-11dd9976a558', 'Stand Pisan Nugget', '<p>Kami memperkenalkan proyek terbaru kami, \"Stand Pisang Nugget,\" sebuah usaha kuliner yang bertujuan untuk menghadirkan cita rasa lezat dan unik dari pisang nugget kepada masyarakat luas. Pisang nugget adalah kudapan yang populer, terbuat dari pisang yang dibalut tepung, digoreng hingga garing, dan disajikan dengan berbagai topping menarik. Proyek ini akan mendirikan stand pisang nugget di berbagai lokasi strategis, memungkinkan lebih banyak orang untuk menikmati kelezatan pisang nugget kapan saja dan di mana saja.</p>', 20.00, '<p>Dana digunakan untuk pembangunan dan pembelian peralatan dan bahan baku</p>', 'Mobil', 150000000.00, '1', '3', '2', 'Jl Pajajaran 31, Dki Jakarta, Jakarta, 15417', 5600000.00, '<p><strong>Proyeksi Pendapatan Bulanan untuk \"Stand Pisang Nugget\"</strong></p><ol><li><strong>Penjualan Harian: Rp 200,000</strong><ul><li>Estimasi penjualan nugget pisang per hari adalah sekitar Rp 200,000.</li></ul></li><li><strong>Penjualan Mingguan: Rp 200,000 x 7 hari = Rp 1,400,000</strong><ul><li>Total pendapatan dalam satu minggu.</li></ul></li><li><strong>Penjualan Bulanan: Rp 1,400,000 x 4 minggu = Rp 5,600,000</strong><ul><li>Total pendapatan dalam satu bulan dari penjualan nugget pisang.</li></ul></li></ol>', 2000000.00, '<p><strong>Proyeksi Pengeluaran Bulanan untuk \"Stand Pisang Nugget\"</strong></p><ol><li><strong>Bahan Baku: Rp 700,000</strong><ul><li>Pisang, tepung, gula, minyak goreng, dan bahan-bahan lainnya.</li></ul></li><li><strong>Gaji Karyawan: Rp 500,000</strong><ul><li>Gaji untuk dua karyawan part-time yang membantu di stand.</li></ul></li><li><strong>Sewa Tempat: Rp 400,000</strong><ul><li>Biaya sewa lokasi stand per bulan.</li></ul></li><li><strong>Listrik dan Air: Rp 200,000</strong><ul><li>Biaya utilitas bulanan untuk operasional stand.</li></ul></li><li><strong>Kemasan dan Promosi: Rp 100,000</strong><ul><li>Biaya kemasan untuk nugget pisang dan biaya promosi seperti brosur dan iklan online.</li></ul></li><li><strong>Transportasi: Rp 50,000</strong><ul><li>Biaya transportasi untuk pengadaan bahan baku dan pengiriman pesanan online.</li></ul></li><li><strong>Biaya Tak Terduga: Rp 50,000</strong><ul><li>Alokasi untuk pengeluaran tak terduga atau kebutuhan mendesak lainnya.</li></ul></li></ol>', 3, '<p>Sebagai bagian dari komitmen kami untuk memberikan keuntungan kepada para pendukung proyek \"Stand Pisang Nugget,\" kami menawarkan skema bagi hasil yang menarik. Setiap investor yang berpartisipasi dalam pendanaan proyek ini akan menerima bagi hasil sebesar 20% dari total keuntungan bersih yang dihasilkan oleh proyek ini.</p>', 20, '2024-08-16 01:26:02', '2025-07-30 01:58:33'),
('9cc75fb6-421f-414f-a764-ea82ff845d12', '9c88bcdd-65b5-4b65-a824-0cdaf7b463a5', '9c88bce0-5396-4126-9b12-0c879404aa99', '9c88bce0-588c-43cb-89ad-11dd9976a558', 'Stand Pisang Nugget', '<p>Kami memperkenalkan proyek terbaru kami yaitu “Stand Pisang Nugget”. Pisang Nugget adalah kudapan yanng populer</p>', 20000000.00, '<ol><li>Pembangunan Stand : 6.600.0000</li><li>Penbuatan dan Instalasi : 700.000</li></ol>', 'Mobil', 15000000.00, '1', '1', '2', 'Jalan Jakarta', 65000000.00, '<p>Penjualan Harian: Rp200000</p>', 15000000.00, '<p>Pembelian Bahan Baku: Rp 3000000</p>', 3, '<p>Pembuat dan Investor bagi hasil sebesar 20%</p>', 20, '2024-08-16 09:39:42', '2025-07-30 01:58:33'),
('9ced9cc4-2433-4427-ab69-d51e5e3e286e', '9c88bcde-5946-4579-99f8-4c25dbe38073', '9c88bce0-5396-4126-9b12-0c879404aa99', '9c88bce0-588c-43cb-89ad-11dd9976a558', 'Stand Pisan Nugget', '<p>Kami memperkenalkan proyek terbaru kami, Stand Pisan Nugget, sebuah usaha kuliner</p>', 20000000.00, '<p>Desain dan dekorasi stand: Rp 3.000.000</p><p>Pembuatan dan Instalasi stand: 3.000.000</p>', 'Mobil', 15000000.00, '1', '1', '1', 'Jl Pajajaran 31, Dki Jakarta, Jakarta, 15417', 56000000.00, '<p>Perjualan Harian: Rp 200000</p><p>Penjualan minguan : 14000000</p><p>Penjualan Bulanan : 56000000</p>', 2000000.00, '<ol><li><strong>Bahan Baku: Rp 700,000</strong><ul><li>Pisang, tepung, gula, minyak goreng, dan bahan-bahan lainnya.</li></ul></li><li><strong>Gaji Karyawan: Rp 500,000</strong><ul><li>Gaji untuk dua karyawan part-time yang membantu di stand.</li></ul></li><li><strong>Sewa Tempat: Rp 400,000</strong><ul><li>Biaya sewa lokasi stand per bulan.</li></ul></li><li><strong>Listrik dan Air: Rp 200,000</strong><ul><li>Biaya utilitas bulanan untuk operasional stand.</li></ul></li><li><strong>Kemasan dan Promosi: Rp 100,000</strong><ul><li>Biaya kemasan untuk nugget pisang dan biaya promosi seperti brosur dan iklan online.</li></ul></li><li><strong>Transportasi: Rp 50,000</strong><ul><li>Biaya transportasi untuk pengadaan bahan baku dan pengiriman pesanan online.</li></ul></li><li><strong>Biaya Tak Terduga: Rp 50,000</strong><ul><li>Alokasi untuk pengeluaran tak terduga atau kebutuhan mendesak lainnya.</li></ul></li></ol>', 3, '<p>Sebagai bagian dari komitmen kami untuk memberikan keuntungan kepada para pendukung proyek \"Stand Pisang Nugget,\" kami menawarkan skema bagi hasil yang menarik. Setiap investor yang berpartisipasi dalam pendanaan proyek ini akan menerima bagi hasil sebesar 20% dari total keuntungan bersih yang dihasilkan oleh proyek ini.</p><p><strong>Detail Bagi Hasil:</strong></p><ul><li><strong>Persentase Bagi Hasil:</strong> 20%</li><li><strong>Proses Pengembalian Dana dan Bagi Hasil:</strong> 1 bulan setelah penjalanan proyek selama 1 tahun</li><li><strong>Cara Pembayaran:</strong> Bagi hasil akan ditransfer ke rekening bank atau dompet digital yang didaftarkan oleh investor</li></ul>', 20, '2024-09-04 09:51:53', '2025-07-30 01:58:33'),
('9ced9f25-cdcd-4a6a-98fd-cbe04dbea778', '9c88bcdf-fa5e-4352-91a4-32f97eceec7e', '9c88bce0-5396-4126-9b12-0c879404aa99', '9c88bce0-56f3-417c-bb62-66e382491dfc', 'Stand Pisang Nugget', '<p>Kami memperkenalkan proyek terbaru kami, \"Stand Pisang Nugget,\" sebuah usaha kuliner yang bertujuan untuk menghadirkan cita rasa lezat dan unik dari pisang nugget kepada masyarakat luas. Pisang nugget adalah kudapan yang populer, terbuat dari pisang yang dibalut tepung, digoreng hingga garing, dan disajikan dengan berbagai topping menarik. Proyek ini akan mendirikan stand pisang nugget di berbagai lokasi strategis, memungkinkan lebih banyak orang untuk menikmati kelezatan pisang nugget kapan saja dan di mana saja.</p>', 20.00, '<p>asas</p>', 'Mobil', 150000.00, '1', '2', '2', 'Jl Pajajaran 31, Dki Jakarta, Jakarta, 15417', 2000000.00, '<p>sasas</p>', 1500000.00, '<p>asasas</p>', 3, '<p>asasasas</p>', 20, '2024-09-04 09:58:32', '2024-09-04 10:02:50'),
('9d75ff80-5690-4e27-ba73-ecbf1fef48e5', '9c88bcdf-fa5e-4352-91a4-32f97eceec7e', '9c88bce0-5396-4126-9b12-0c879404aa99', '9c88bce0-588c-43cb-89ad-11dd9976a558', 'Stand Pisang Nugget', '<p>Kami memperkenalkan proyek terbaru kami, \"Stand Pisang Nugget,\" sebuah usaha kuliner yang bertujuan untuk menghadirkan cita rasa lezat dan unik dari pisang nugget kepada masyarakat luas. Pisang nugget adalah kudapan yang populer, terbuat dari pisang yang dibalut tepung, digoreng hingga garing, dan disajikan dengan berbagai topping menarik. Proyek ini akan mendirikan stand pisang nugget di berbagai lokasi strategis, memungkinkan lebih banyak orang untuk menikmati kelezatan pisang nugget kapan saja dan di mana saja.</p><p><strong>Visi dan Misi:</strong></p><ul><li><strong>Visi:</strong> Menjadi pilihan utama bagi pecinta kuliner yang mencari camilan sehat, lezat, dan inovatif.</li><li><strong>Misi:</strong> Menyediakan pisang nugget berkualitas tinggi dengan berbagai varian rasa dan topping, serta memberikan pengalaman kuliner yang menyenangkan dan memuaskan bagi pelanggan.</li></ul>', 20.00, '<ol><li><strong>Pembangunan Stand: Rp 6.000.000</strong><ul><li><strong>Desain dan Dekorasi Stand:</strong> Rp 3.000.000<ul><li>Pembuatan desain menarik dan dekorasi stand untuk menarik perhatian pelanggan.</li></ul></li><li><strong>Pembuatan dan Instalasi Stand:</strong> Rp 3.000.000<ul><li>Biaya bahan bangunan dan instalasi stand di lokasi yang strategis.</li></ul></li></ul></li><li><strong>Bahan Baku: Rp 5.000.000</strong><ul><li><strong>Pembelian Pisang Berkualitas Tinggi:</strong> Rp 2.000.000<ul><li>Pembelian pisang segar dari petani lokal.</li></ul></li><li><strong>Tepung, Minyak, dan Bahan Lainnya:</strong> Rp 1.500.000<ul><li>Pembelian bahan baku seperti tepung, minyak goreng, dan bahan tambahan lainnya.</li></ul></li><li><strong>Topping dan Saus Berbagai Varian:</strong> Rp 1.500.000<ul><li>Pembelian berbagai macam topping dan saus untuk variasi rasa.</li></ul></li></ul></li></ol>', 'Mobil', 150000000.00, '1', '1', '1', 'Jl Pajajaran 31, Dki Jakarta, Jakarta, 15417', 5600000.00, '<p><strong>Proyeksi Pendapatan Bulanan untuk \"Stand Pisang Nugget\"</strong></p><ol><li><strong>Penjualan Harian: Rp 200,000</strong><ul><li>Estimasi penjualan nugget pisang per hari adalah sekitar Rp 200,000.</li></ul></li><li><strong>Penjualan Mingguan: Rp 200,000 x 7 hari = Rp 1,400,000</strong><ul><li>Total pendapatan dalam satu minggu.</li></ul></li><li><strong>Penjualan Bulanan: Rp 1,400,000 x 4 minggu = Rp 5,600,000</strong><ul><li>Total pendapatan dalam satu bulan dari penjualan nugget pisang.</li></ul></li></ol>', 2000000.00, '<ol><li><strong>Bahan Baku: Rp 700,000</strong><ul><li>Pisang, tepung, gula, minyak goreng, dan bahan-bahan lainnya.</li></ul></li><li><strong>Gaji Karyawan: Rp 500,000</strong><ul><li>Gaji untuk dua karyawan part-time yang membantu di stand.</li></ul></li><li><strong>Sewa Tempat: Rp 400,000</strong><ul><li>Biaya sewa lokasi stand per bulan.</li></ul></li></ol>', 3, '<p>Sebagai bagian dari komitmen kami untuk memberikan keuntungan kepada para pendukung proyek \"Stand Pisang Nugget,\" kami menawarkan skema bagi hasil yang menarik. Setiap investor yang berpartisipasi dalam pendanaan proyek ini akan menerima bagi hasil sebesar 20% dari total keuntungan bersih yang dihasilkan oleh proyek ini.</p><p><strong>Detail Bagi Hasil:</strong></p><ul><li><strong>Persentase Bagi Hasil:</strong> 20%</li><li><strong>Proses Pengembalian Dana dan Bagi Hasil:</strong> 1 bulan setelah penjalanan proyek selama 1 tahun</li><li><strong>Cara Pembayaran:</strong> Bagi hasil akan ditransfer ke rekening bank atau dompet digital yang didaftarkan oleh investor</li></ul>', 20, '2024-11-11 05:00:33', '2025-07-30 01:58:33'),
('9e1f44a3-4f51-428b-bec8-55c268b15025', '9c88bcdf-fa5e-4352-91a4-32f97eceec7e', '9c88bce0-5396-4126-9b12-0c879404aa99', '9c88bce0-588c-43cb-89ad-11dd9976a558', 'Vel modi facilis est', '<p>asdfghjkl;</p>', 790000000.00, '<p>sdfghjkl;\'</p>', 'Cumque soluta illum', 4600000000.00, '2', '2', '1', 'Fuga Aut quos dolor', 468000000.00, '<p>dfghjkl;</p>', 10000000000.00, '<p>sdfgyhujikol;</p>', 3, '<p>dfghjkl;\'</p>', 26, '2025-02-03 08:28:48', '2025-07-30 01:58:33'),
('9f72d73c-0348-4f88-91ec-adc292d9e6e5', '9c88bcdf-fa5e-4352-91a4-32f97eceec7e', '9c88bce0-5396-4126-9b12-0c879404aa99', '9c88bce0-588c-43cb-89ad-11dd9976a558', 'Stand Pisang Nugget', '<p>Kami memperkenalkan proyek terbaru kami, \"Stand Pisang Nugget,\" sebuah usaha kuliner yang bertujuan untuk menghadirkan cita rasa lezat dan unik dari pisang nugget kepada masyarakat luas. Pisang nugget adalah kudapan yang populer, terbuat dari pisang yang dibalut tepung, digoreng hingga garing, dan disajikan dengan berbagai topping menarik. Proyek ini akan mendirikan stand pisang nugget di berbagai lokasi strategis, memungkinkan lebih banyak orang untuk menikmati kelezatan pisang nugget kapan saja dan di mana saja.</p><p><strong>Visi dan Misi:</strong></p><ul><li><strong>Visi:</strong> Menjadi pilihan utama bagi pecinta kuliner yang mencari camilan sehat, lezat, dan inovatif.</li><li><strong>Misi:</strong> Menyediakan pisang nugget berkualitas tinggi dengan berbagai varian rasa dan topping, serta memberikan pengalaman kuliner yang menyenangkan dan memuaskan bagi pelanggan.</li></ul>', 20000000.00, '<ol><li><strong>Pembangunan Stand: Rp 6.000.000</strong><ul><li><strong>Desain dan Dekorasi Stand:</strong> Rp 3.000.000<ul><li>Pembuatan desain menarik dan dekorasi stand untuk menarik perhatian pelanggan.</li></ul></li><li><strong>Pembuatan dan Instalasi Stand:</strong> Rp 3.000.000<ul><li>Biaya bahan bangunan dan instalasi stand di lokasi yang strategis.</li></ul></li></ul></li><li><strong>Bahan Baku: Rp 5.000.000</strong><ul><li><strong>Pembelian Pisang Berkualitas Tinggi:</strong> Rp 2.000.000<ul><li>Pembelian pisang segar dari petani lokal.</li></ul></li><li><strong>Tepung, Minyak, dan Bahan Lainnya:</strong> Rp 1.500.000<ul><li>Pembelian bahan baku seperti tepung, minyak goreng, dan bahan tambahan lainnya.</li></ul></li><li><strong>Topping dan Saus Berbagai Varian:</strong> Rp 1.500.000<ul><li>Pembelian berbagai macam topping dan saus untuk variasi rasa.</li></ul></li></ul></li><li><strong>Peralatan: Rp 3.000.000</strong><ul><li><strong>Peralatan Memasak dan Menggoreng:</strong> Rp 1.500.000<ul><li>Pembelian kompor, penggorengan, dan peralatan dapur lainnya.</li></ul></li><li><strong>Peralatan Penyajian:</strong> Rp 1.000.000<ul><li>Pembelian piring, wadah saji, dan peralatan penyajian lainnya.</li></ul></li><li><strong>Peralatan Kebersihan:</strong> Rp 500.000<ul><li>Pembelian alat-alat kebersihan untuk menjaga stand tetap higienis.</li></ul></li></ul></li><li><strong>Kampanye Pemasaran: Rp 3.000.000</strong><ul><li><strong>Promosi Media Sosial:</strong> Rp 1.500.000<ul><li>Biaya iklan di platform media sosial seperti Instagram, Facebook, dan Twitter.</li></ul></li><li><strong>Kerjasama dengan Influencer:</strong> Rp 1.000.000<ul><li>Biaya kerjasama dengan influencer lokal untuk meningkatkan visibilitas.</li><li><strong>Operasional Harian: Rp 2.000.000</strong><ul><li><strong>Gaji Karyawan:</strong> Rp 1.000.000<ul><li>Pembayaran gaji karyawan yang akan bekerja di stand.</li></ul></li><li><strong>Listrik dan Air:</strong> Rp 500.000<ul><li>Biaya utilitas harian seperti listrik dan air.</li></ul></li><li><strong>Biaya Tak Terduga:</strong> Rp 500.000<ul><li>Dana cadangan untuk keperluan operasional yang tidak terduga.</li></ul></li></ul></li><li><strong>Merchandise dan Apresiasi Pendukung: Rp 1.000.000</strong><ul><li><strong>Pembuatan Merchandise:</strong> Rp 500.000<ul><li>Pembuatan kaos, tas, dan merchandise lainnya dengan logo Stand Pisang Nugget.</li></ul></li><li><strong>Penghargaan Pendukung:</strong> Rp 500.000<ul><li>Biaya untuk memberikan penghargaan dan ucapan terima kasih kepada para pendukung.</li></ul></li></ul></li></ul></li></ul></li></ol>', 'Mobil', 150000000.00, '1', '1', '2', 'Jl Pajajaran 31, Dki Jakarta, Jakarta, 15417', 5600000.00, '<p>— Proyeksi Pendapatan perbulan</p><p><strong>Proyeksi Pendapatan Bulanan untuk \"Stand Pisang Nugget\"</strong></p><ol><li><strong>Penjualan Harian: Rp 200,000</strong><ul><li>Estimasi penjualan nugget pisang per hari adalah sekitar Rp 200,000.</li></ul></li><li><strong>Penjualan Mingguan: Rp 200,000 x 7 hari = Rp 1,400,000</strong><ul><li>Total pendapatan dalam satu minggu.</li></ul></li><li><strong>Penjualan Bulanan: Rp 1,400,000 x 4 minggu = Rp 5,600,000</strong><ul><li>Total pendapatan dalam satu bulan dari penjualan nugget pisang.</li></ul></li></ol><p><strong>Rincian Pendapatan Bulanan:</strong></p><ol><li><strong>Penjualan di Tempat: Rp 3,000,000</strong><ul><li>Penjualan langsung di lokasi stand setiap hari.</li></ul></li><li><strong>Penjualan Online: Rp 1,500,000</strong><ul><li>Penjualan melalui platform online seperti Instagram, WhatsApp, dan marketplace lokal.</li></ul></li><li><strong>Penjualan Grosir: Rp 1,100,000</strong><ul><li>Penjualan dalam jumlah besar ke toko-toko atau reseller.</li></ul></li></ol><p><strong>Total Pendapatan Bulanan: Rp 5,600,000</strong></p>', 2000000.00, '<p>— Proyeksi Pengeluaran perbulan</p><p><strong>Proyeksi Pengeluaran Bulanan untuk \"Stand Pisang Nugget\"</strong></p><ol><li><strong>Bahan Baku: Rp 700,000</strong><ul><li>Pisang, tepung, gula, minyak goreng, dan bahan-bahan lainnya.</li></ul></li><li><strong>Gaji Karyawan: Rp 500,000</strong><ul><li>Gaji untuk dua karyawan part-time yang membantu di stand.</li></ul></li><li><strong>Sewa Tempat: Rp 400,000</strong><ul><li>Biaya sewa lokasi stand per bulan.</li></ul></li><li><strong>Listrik dan Air: Rp 200,000</strong><ul><li>Biaya utilitas bulanan untuk operasional stand.</li></ul></li><li><strong>Kemasan dan Promosi: Rp 100,000</strong><ul><li>Biaya kemasan untuk nugget pisang dan biaya promosi seperti brosur dan iklan online.</li></ul></li><li><strong>Transportasi: Rp 50,000</strong><ul><li>Biaya transportasi untuk pengadaan bahan baku dan pengiriman pesanan online.</li></ul></li><li><strong>Biaya Tak Terduga: Rp 50,000</strong><ul><li>Alokasi untuk pengeluaran tak terduga atau kebutuhan mendesak lainnya.</li></ul></li></ol>', 3, '<p>— Deskripsi Bagi Hasil</p><p>Sebagai bagian dari komitmen kami untuk memberikan keuntungan kepada para pendukung proyek \"Stand Pisang Nugget,\" kami menawarkan skema bagi hasil yang menarik. Setiap investor yang berpartisipasi dalam pendanaan proyek ini akan menerima bagi hasil sebesar 20% dari total keuntungan bersih yang dihasilkan oleh proyek ini.</p><p><strong>Detail Bagi Hasil:</strong></p><ul><li><strong>Persentase Bagi Hasil:</strong> 20%</li><li><strong>Proses Pengembalian Dana dan Bagi Hasil:</strong> 1 bulan setelah penjalanan proyek selama 1 tahun</li><li><strong>Cara Pembayaran:</strong> Bagi hasil akan ditransfer ke rekening bank atau dompet digital yang didaftarkan oleh investor</li></ul><p>Kami berkomitmen untuk memastikan bahwa semua investor menerima bagi hasil mereka secara adil dan tepat waktu, sebagai apresiasi atas dukungan mereka dalam mewujudkan proyek \"Stand Pisang Nugget.\" Kami percaya bahwa kolaborasi ini akan membawa manfaat besar bagi kedua belah pihak, baik dalam hal keuntungan finansial maupun dalam pengembangan usaha kuliner yang inovatif dan berkualitas.</p>', 20, '2025-07-22 03:44:21', '2025-08-22 02:43:07'),
('9f72d8e4-70d1-4526-abfd-60aa34ed5ce8', '9c88bcdf-a5dc-43f1-943f-8d16ce1d1437', '9c88bce0-5396-4126-9b12-0c879404aa99', '9c88bce0-588c-43cb-89ad-11dd9976a558', 'Magna aut ipsam prae', '<p>sasasasasasas</p>', 92000000.00, '<p>asasasasasas</p>', 'Earum aut voluptate', 90000000.00, '2', '3', '1', 'Sit alias officia nu', 628.00, '<p>asasasasasasas</p>', 20000000.00, '<p>asasasasasasasasa</p>', 12, '<p>asasasasasasasasasa</p>', 44, '2025-07-22 03:48:59', '2025-08-22 02:43:08'),
('9f82c46a-26a6-4167-a41f-ef3476cd4f9e', '9c88bcdd-65b5-4b65-a824-0cdaf7b463a5', '9c88bce0-5396-4126-9b12-0c879404aa99', '9c88bce0-588c-43cb-89ad-11dd9976a558', 'Voluptates qui maxim', '<p>wwdsdsadasdasdasdda</p>', 65000000.00, '<p>asdsadsadasdsadas</p>', 'Fugit iure officiis', 500000000.00, '2', '3', '2', 'Voluptas commodi nih', 833000000.00, '<p>asddasdsadasdsadsadasd</p>', 6000000.00, '<p>adadsadasdsadasdsadasd</p>', 3, '<p>asdasdsadsadsadsadsadas</p>', 5, '2025-07-30 01:44:59', '2025-08-22 02:43:08'),
('9f82c939-f250-4125-87a3-28bd72da5406', '9c88bcdd-65b5-4b65-a824-0cdaf7b463a5', '9c88bce0-5396-4126-9b12-0c879404aa99', '9c88bce0-588c-43cb-89ad-11dd9976a558', 'Stand Pisang Nugget', '<p><strong>Pendahuluan:</strong> Kami memperkenalkan proyek terbaru kami, \"Stand Pisang Nugget,\" sebuah usaha kuliner yang bertujuan untuk menghadirkan cita rasa lezat dan unik dari pisang nugget kepada masyarakat luas. Pisang nugget adalah kudapan yang populer, terbuat dari pisang yang dibalut tepung, digoreng hingga garing, dan disajikan dengan berbagai topping menarik. Proyek ini akan mendirikan stand pisang nugget di berbagai lokasi strategis, memungkinkan lebih banyak orang untuk menikmati kelezatan pisang nugget kapan saja dan di mana saja.</p><p><strong>Visi dan Misi:</strong></p><ul><li><strong>Visi:</strong> Menjadi pilihan utama bagi pecinta kuliner yang mencari camilan sehat, lezat, dan inovatif.</li><li><strong>Misi:</strong> Menyediakan pisang nugget berkualitas tinggi dengan berbagai varian rasa dan topping, serta memberikan pengalaman kuliner yang menyenangkan dan memuaskan bagi pelanggan.</li></ul>', 20000000.00, '<p>— Deskripsi penggunaan dana</p><ol><li><strong>Pembangunan Stand: Rp 6.000.000</strong><ul><li><strong>Desain dan Dekorasi Stand:</strong> Rp 3.000.000<ul><li>Pembuatan desain menarik dan dekorasi stand untuk menarik perhatian pelanggan.</li></ul></li><li><strong>Pembuatan dan Instalasi Stand:</strong> Rp 3.000.000<ul><li>Biaya bahan bangunan dan instalasi stand di lokasi yang strategis.</li></ul></li></ul></li><li><strong>Bahan Baku: Rp 5.000.000</strong><ul><li><strong>Pembelian Pisang Berkualitas Tinggi:</strong> Rp 2.000.000<ul><li>Pembelian pisang segar dari petani lokal.</li></ul></li><li><strong>Tepung, Minyak, dan Bahan Lainnya:</strong> Rp 1.500.000<ul><li>Pembelian bahan baku seperti tepung, minyak goreng, dan bahan tambahan lainnya.</li></ul></li><li><strong>Topping dan Saus Berbagai Varian:</strong> Rp 1.500.000<ul><li>Pembelian berbagai macam topping dan saus untuk variasi rasa.</li></ul></li></ul></li><li><strong>Peralatan: Rp 3.000.000</strong><ul><li><strong>Peralatan Memasak dan Menggoreng:</strong> Rp 1.500.000<ul><li>Pembelian kompor, penggorengan, dan peralatan dapur lainnya.</li></ul></li><li><strong>Peralatan Penyajian:</strong> Rp 1.000.000<ul><li>Pembelian piring, wadah saji, dan peralatan penyajian lainnya.</li></ul></li><li><strong>Peralatan Kebersihan:</strong> Rp 500.000<ul><li>Pembelian alat-alat kebersihan untuk menjaga stand tetap higienis.</li></ul></li></ul></li><li><strong>Kampanye Pemasaran: Rp 3.000.000</strong><ul><li><strong>Promosi Media Sosial:</strong> Rp 1.500.000<ul><li>Biaya iklan di platform media sosial seperti Instagram, Facebook, dan Twitter.</li></ul></li></ul></li></ol>', 'Mobil', 150000000.00, '1', '1', '2', 'Jl Pajajaran 31, Dki Jakarta, Jakarta, 15417', 5600000.00, '<p><strong>Proyeksi Pendapatan Bulanan untuk \"Stand Pisang Nugget\"</strong></p><ol><li><strong>Penjualan Harian: Rp 200,000</strong><ul><li>Estimasi penjualan nugget pisang per hari adalah sekitar Rp 200,000.</li></ul></li><li><strong>Penjualan Mingguan: Rp 200,000 x 7 hari = Rp 1,400,000</strong><ul><li>Total pendapatan dalam satu minggu.</li></ul></li><li><strong>Penjualan Bulanan: Rp 1,400,000 x 4 minggu = Rp 5,600,000</strong><ul><li>Total pendapatan dalam satu bulan dari penjualan nugget pisang.</li></ul></li></ol><p><strong>Rincian Pendapatan Bulanan:</strong></p><ol><li><strong>Penjualan di Tempat: Rp 3,000,000</strong><ul><li>Penjualan langsung di lokasi stand setiap hari.</li></ul></li><li><strong>Penjualan Online: Rp 1,500,000</strong><ul><li>Penjualan melalui platform online seperti Instagram, WhatsApp, dan marketplace lokal.</li></ul></li><li><strong>Penjualan Grosir: Rp 1,100,000</strong><ul><li>Penjualan dalam jumlah besar ke toko-toko atau reseller.</li></ul></li></ol>', 2000000.00, '<p><strong>Proyeksi Pengeluaran Bulanan untuk \"Stand Pisang Nugget\"</strong></p><ol><li><strong>Bahan Baku: Rp 700,000</strong><ul><li>Pisang, tepung, gula, minyak goreng, dan bahan-bahan lainnya.</li></ul></li><li><strong>Gaji Karyawan: Rp 500,000</strong><ul><li>Gaji untuk dua karyawan part-time yang membantu di stand.</li></ul></li><li><strong>Sewa Tempat: Rp 400,000</strong><ul><li>Biaya sewa lokasi stand per bulan.</li></ul></li><li><strong>Listrik dan Air: Rp 200,000</strong><ul><li>Biaya utilitas bulanan untuk operasional stand.</li></ul></li><li><strong>Kemasan dan Promosi: Rp 100,000</strong><ul><li>Biaya kemasan untuk nugget pisang dan biaya promosi seperti brosur dan iklan online.</li></ul></li><li><strong>Transportasi: Rp 50,000</strong><ul><li>Biaya transportasi untuk pengadaan bahan baku dan pengiriman pesanan online.</li></ul></li><li><strong>Biaya Tak Terduga: Rp 50,000</strong><ul><li>Alokasi untuk pengeluaran tak terduga atau kebutuhan mendesak lainnya.</li></ul></li></ol>', 3, '<p>Deskripsi Bagi Hasil</p><p>Sebagai bagian dari komitmen kami untuk memberikan keuntungan kepada para pendukung proyek \"Stand Pisang Nugget,\" kami menawarkan skema bagi hasil yang menarik. Setiap investor yang berpartisipasi dalam pendanaan proyek ini akan menerima bagi hasil sebesar 20% dari total keuntungan bersih yang dihasilkan oleh proyek ini.</p><p><strong>Detail Bagi Hasil:</strong></p><ul><li><strong>Persentase Bagi Hasil:</strong> 20%</li><li><strong>Proses Pengembalian Dana dan Bagi Hasil:</strong> 1 bulan setelah penjalanan proyek selama 1 tahun</li><li><strong>Cara Pembayaran:</strong> Bagi hasil akan ditransfer ke rekening bank atau dompet digital yang didaftarkan oleh investor</li></ul><p>Kami berkomitmen untuk memastikan bahwa semua investor menerima bagi hasil mereka secara adil dan tepat waktu, sebagai apresiasi atas dukungan mereka dalam mewujudkan proyek \"Stand Pisang Nugget.\" Kami percaya bahwa kolaborasi ini akan membawa manfaat besar bagi kedua belah pihak, baik dalam hal keuntungan finansial maupun dalam pengembangan usaha kuliner yang inovatif dan berkualitas.</p>', 20, '2025-07-30 01:58:25', '2025-08-22 02:43:08'),
('9fb11dc6-8e75-4f98-b500-7781b2ae47a8', '9c88bcde-ff7e-48a5-a00d-f80bdcf1596e', '9c88bce0-5396-4126-9b12-0c879404aa99', '9c88bce0-575d-45ba-9cc4-15e5e3e1b055', 'Stand Pisang Nugget', '<p>Kami memperkenalkan proyek terbaru kami, \"Stand Pisang Nugget,\" sebuah usaha kuliner yang bertujuan untuk menghadirkan cita rasa lezat dan unik dari pisang nugget kepada masyarakat luas. Pisang nugget adalah kudapan yang populer, terbuat dari pisang yang dibalut tepung, digoreng hingga garing, dan disajikan dengan berbagai topping menarik. Proyek ini akan mendirikan stand pisang nugget di berbagai lokasi strategis, memungkinkan lebih banyak orang untuk menikmati kelezatan pisang nugget kapan saja dan di mana saja.</p>', 14000000.00, '<p>- Pembangunan Stand: Rp 6.000.000<br>- Bahan Baku: Rp 5.000.000<br>- Peralatan: Rp 3.000.000</p>', 'Mobil', 150000000.00, '1', '1', '2', 'Jl Pajajaran 31, Dki Jakarta, Jakarta, 15417', 5600000.00, '<p>- Penjualan Harian: Rp 200,000<br>- Penjualan Mingguan: Rp 200,000 x 7 hari = Rp 1,400,000<br>- Penjualan Bulanan: Rp 1,400,000 x 4 minggu = Rp 5,600,000</p>', 2000000.00, '<p>- Bahan Baku: Rp 700,000<br>- Gaji Karyawan: Rp 500,000<br>- Sewa Tempat: Rp 400,000<br>- Listrik dan Air: Rp 200,000<br>- Kemasan dan Promosi: Rp 100,000<br>- Transportasi: Rp 50,000<br>- Biaya Tak Terduga: Rp 50,000</p>', 3, '<p>Sebagai bagian dari komitmen kami untuk memberikan keuntungan kepada para pendukung proyek \"Stand Pisang Nugget,\" kami menawarkan skema bagi hasil yang menarik. Setiap investor yang berpartisipasi dalam pendanaan proyek ini akan menerima bagi hasil sebesar 20% dari total keuntungan bersih yang dihasilkan oleh proyek ini.</p>', 20, '2025-08-22 02:42:56', '2025-08-22 02:51:29'),
('9fb16bfc-13d9-4b68-a7a2-bfbac976e0f8', '9c88bcde-ff7e-48a5-a00d-f80bdcf1596e', '9c88bce0-5396-4126-9b12-0c879404aa99', '9c88bce0-575d-45ba-9cc4-15e5e3e1b055', 'Stan Pisan Nugget', '<p>Stand Pisan Nugget adalah sebuah umkm yang bergerak di bidan fnb yang menjual berbagai jenis makanan olahan dari pisang diantaranya pisang goreng, pisang cokleat dan pisang keju</p>', 2000000.00, '<p>Pembangunan Stand Pisang Nugget : Rp 500.000</p><p>Pembelian Bahan dan Alat Masak : 1.000.000</p><p>Biaya Operasional: 1.500.000</p>', 'Mobil', 5000000.00, '1', '1', '2', 'Jl Pajajaran 31, Dki Jakarta, Jakarta, 15417', 200000.00, '<p>Pembelian Pisang Nugget Offline: 1.000.0000</p><p>Pembelian Pisang Nugget Online: 1.000.000</p>', 2000000.00, '<p>Pemeliharaan Stand Makanan: 2.000.000</p>', 3, '<p>Deskripsi Bagi Hasil adalah &nbsp;20%</p>', 20, '2025-08-22 06:21:37', '2025-08-22 06:24:12'),
('9fb16f46-a6fa-499e-9168-52427980c4be', '9c88bcdf-a5dc-43f1-943f-8d16ce1d1437', '9c88bce0-5396-4126-9b12-0c879404aa99', '9c88bce0-58f3-4163-ad54-56d75aa94c4d', 'Bakso Malang', '<p>Bakso Malang adalah makanan yang enak disantap pada malam hari</p>', 2000000.00, '<p>Pembelian Grobak Bakso : 1.000.000</p><p>Pembelian Bahan Makanan: 1.000.000</p>', 'Mobil', 5000000.00, '1', '1', '1', 'Jl Pajajaran 31, Dki Jakarta, Jakarta, 15417', 2000000.00, '<p>Pemebelian Bakso Secara Online : 1.000.000</p><p>Pembelian&nbsp;</p>', 2000000.00, '<p>Test</p>', 3, '<p>Test</p>', 20, '2025-08-22 06:30:49', '2025-08-22 06:31:38');

-- --------------------------------------------------------

--
-- Table structure for table `project_categories`
--

CREATE TABLE `project_categories` (
  `id` char(36) NOT NULL,
  `name` varchar(100) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `project_categories`
--

INSERT INTO `project_categories` (`id`, `name`, `created_at`, `updated_at`) VALUES
('9c88bce0-5396-4126-9b12-0c879404aa99', 'UMKM', '2024-07-16 06:23:03', '2024-07-16 06:23:03'),
('9c88bce0-5487-49a5-b975-a62de360a869', 'Startup', '2024-07-16 06:23:03', '2024-07-16 06:23:03');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `uuid` char(36) NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL DEFAULT 'web',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`uuid`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
('9c88bcdc-b706-4779-bc61-338ef813bc08', 'Admin', 'web', '2024-07-16 06:23:00', '2024-07-16 06:23:00'),
('9c88bcdc-b9b4-4ab5-9146-1445a801b209', 'Platinum Member', 'web', '2024-07-16 06:23:00', '2024-07-16 06:23:00'),
('9c88bcdc-bb11-4b3e-b554-144e2bdf8512', 'Regular Member', 'web', '2024-07-16 06:23:00', '2024-07-16 06:23:00');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` char(36) NOT NULL,
  `role_id` char(36) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sub_category_project_submissions`
--

CREATE TABLE `sub_category_project_submissions` (
  `id` char(36) NOT NULL,
  `category_project_submission_status_id` char(36) NOT NULL,
  `name` varchar(255) NOT NULL,
  `notes` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sub_category_project_submissions`
--

INSERT INTO `sub_category_project_submissions` (`id`, `category_project_submission_status_id`, `name`, `notes`, `created_at`, `updated_at`) VALUES
('9c88bce0-5af8-4289-94ae-83a847cd412a', '9c88bce0-55a2-4618-91b1-2db69deddaa8', 'submitted', 'Proposal project Anda berhasil terkirim dan akan diperiksa oleh Tim Kami', '2024-07-16 06:23:03', '2024-07-16 06:23:03'),
('9c88bce0-5bde-409e-8485-8a8e9fdb02b1', '9c88bce0-5623-4aec-9eff-962988fc0ac7', 'on_review', 'Proposal project Anda sedang dalam tahap peninjauan oleh Tim Kami', '2024-07-16 06:23:03', '2024-07-16 06:23:03'),
('9c88bce0-5d39-48bb-8e98-be64509185e2', '9c88bce0-5623-4aec-9eff-962988fc0ac7', 'need_revision', 'Proposal project Anda memerlukan revisi', '2024-07-16 06:23:03', '2024-07-16 06:23:03'),
('9c88bce0-5dee-4fb0-9855-ee7ca78b34e5', '9c88bce0-5623-4aec-9eff-962988fc0ac7', 'revised', 'Proposal project Anda sudah direvisi', '2024-07-16 06:23:03', '2024-07-16 06:23:03'),
('9c88bce0-5e9c-4fa6-90e1-f93a77733d0f', '9c88bce0-5623-4aec-9eff-962988fc0ac7', 'revision_approved', 'Proposal project Anda sudah direvisi dan disetujui', '2024-07-16 06:23:03', '2024-07-16 06:23:03'),
('9c88bce0-5f62-4bee-be72-1facf886c6e8', '9c88bce0-5623-4aec-9eff-962988fc0ac7', 'review_approved', 'Proposal project Anda sudah disetujui', '2024-07-16 06:23:03', '2024-07-16 06:23:03'),
('9c88bce0-6015-46e4-945e-e2594660a365', '9c88bce0-5684-4848-9c77-c42f3ab7f1ec', 'on_approving_committee', 'Proposal project Anda sedang dalam tahap persetujuan oleh Komite', '2024-07-16 06:23:03', '2024-07-16 06:23:03'),
('9c88bce0-60c4-48ad-a4c3-b99b88ae2d7f', '9c88bce0-5684-4848-9c77-c42f3ab7f1ec', 'approved_by_committee', 'Proposal project Anda sudah disetujui oleh Komite', '2024-07-16 06:23:03', '2024-07-16 06:23:03'),
('9c88bce0-617a-4480-be1f-425089524242', '9c88bce0-5684-4848-9c77-c42f3ab7f1ec', 'rejected_by_committee', 'Proposal project Anda ditolak oleh Komite', '2024-07-16 06:23:03', '2024-07-16 06:23:03'),
('9c88bce0-6229-40e4-ad0c-a11d24c09db9', '9c88bce0-56f3-417c-bb62-66e382491dfc', 'on_contract_signing', 'Proposal project Anda sedang dalam tahap penandatanganan kontrak', '2024-07-16 06:23:03', '2024-07-16 06:23:03'),
('9c88bce0-62b2-4413-a3f8-3b97b59d66ae', '9c88bce0-56f3-417c-bb62-66e382491dfc', 'contract_signed', 'Kontrak project Anda sudah ditandatangani', '2024-07-16 06:23:03', '2024-07-16 06:23:03'),
('9c88bce0-633a-4e19-bf9a-0c0411d85a3c', '9c88bce0-56f3-417c-bb62-66e382491dfc', 'contract_signed_accepted', 'Kontrak project Anda sudah ditandatangani dan disetujui', '2024-07-16 06:23:03', '2024-07-16 06:23:03'),
('9c88bce0-63c5-45a3-ad33-bc8fb818e3bf', '9c88bce0-56f3-417c-bb62-66e382491dfc', 'contract_signed_need_revision', 'Kontrak project Anda memerlukan revisi', '2024-07-16 06:23:03', '2024-07-16 06:23:03'),
('9c88bce0-6467-4f4f-a6f5-15070f1df02f', '9c88bce0-575d-45ba-9cc4-15e5e3e1b055', 'on_fundraising', 'Proposal project Anda sedang dalam tahap penggalangan dana', '2024-07-16 06:23:03', '2024-07-16 06:23:03'),
('9c88bce0-6544-46ec-a4ff-b1b617b9ba21', '9c88bce0-57c0-4395-a813-89670055c69e', 'on_going', 'Projek Sedang Berjalan', '2024-07-16 06:23:03', '2024-07-16 06:23:03'),
('9c88bce0-65e8-4e1d-80e3-5bb0cdbe5378', '9c88bce0-588c-43cb-89ad-11dd9976a558', 'closed', 'Projek Selesai', '2024-07-16 06:23:03', '2024-07-16 06:23:03'),
('9c88bce0-668c-45d5-a4ce-44a44076709a', '9c88bce0-58f3-4163-ad54-56d75aa94c4d', 'rejected', '-', '2024-07-16 06:23:03', '2024-07-16 06:23:03');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` char(36) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `date_of_birth` date NOT NULL,
  `place_of_birth` varchar(100) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `province_id` varchar(100) NOT NULL,
  `city_id` varchar(100) NOT NULL,
  `subdistrict_id` varchar(100) NOT NULL,
  `address_detail` varchar(100) NOT NULL,
  `number_id` varchar(16) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `phone`, `date_of_birth`, `place_of_birth`, `email_verified_at`, `password`, `province_id`, `city_id`, `subdistrict_id`, `address_detail`, `number_id`, `remember_token`, `created_at`, `updated_at`) VALUES
('9c88bcdd-0e9c-499a-90cc-5b82a88f10a1', 'Admin Ferdy', 'admin@admin.com', '0893 350 051', '1970-11-30', 'Bandung', '2024-07-16 06:23:00', '$2y$12$uAJfvKYVJHzf.oGozCeoZ.KXO8HHwSQqxtqHklWfMp8muNzEviAQC', '33568', '59', '41383', 'Dk. Jakarta No. 556, Palangka Raya 78497, Babel', '2', NULL, '2024-07-16 06:23:00', '2024-07-16 06:23:00'),
('9c88bcdd-65b5-4b65-a824-0cdaf7b463a5', 'Ayu Wahyuni', 'kezia56@puspasari.tv', '(+62) 442 3585 574', '2020-11-15', 'Tangerang Selatan', '2024-07-16 06:26:00', '$2y$12$hnW8LfmuGH/KJKCoGipe2uBQ.5dGaVVdT5z0lrI1r0TQZNfikCAiq', '55', '29', '313981', 'Jr. Perintis Kemerdekaan No. 893, Banda Aceh 56421, Sultra', '94579767', NULL, '2024-07-16 06:23:01', '2024-07-16 06:26:00'),
('9c88bcdd-b4a4-4d6f-902e-ea6e640db1a2', 'Kayla Farida S.T.', 'fitria03@gmail.co.id', '(+62) 657 5178 439', '1984-03-14', 'Batu', '2024-07-16 06:26:04', '$2y$12$nk3SeoG6uURDvmwpQufsJONh7bEzl5iwPJ.9OmiAYAmQObeHXexc.', '4886', '3609751', '7606', 'Dk. Pasir Koja No. 507, Ternate 42374, DIY', '41927', NULL, '2024-07-16 06:23:01', '2024-07-16 06:26:04'),
('9c88bcde-0697-4e00-ac49-be11c6821fe1', 'Hesti Hariyah', 'dwi95@gmail.com', '(+62) 29 0560 339', '1980-07-01', 'Pontianak', '2024-07-16 15:21:14', '$2y$12$7y9c7Sia7S4K2YHEuL72NuapigT.TXXCa52WZWsttqSvCYB8.Phmu', '803290295', '7938156', '27650', 'Dk. Yosodipuro No. 32, Bau-Bau 98116, Babel', '7', NULL, '2024-07-16 06:23:01', '2024-07-16 15:21:14'),
('9c88bcde-5946-4579-99f8-4c25dbe38073', 'Edi Raihan Tamba M.M.', 'calista55@wibowo.ac.id', '(+62) 694 3094 476', '2004-02-05', 'Dumai', '2024-07-16 15:21:18', '$2y$12$uisbJKt06HNzyHZ5j.qDqOB1cWzZNGVLOOXuJSxhcT8oLIQp0A7rW', '9', '613', '121295', 'Psr. Balikpapan No. 706, Serang 90738, Sultra', '833276867', NULL, '2024-07-16 06:23:01', '2024-07-16 15:21:18'),
('9c88bcde-ac20-479d-9bb8-ce8851a7ad86', 'Padmi Vivi Usada', 'nainggolan.gantar@yahoo.com', '(+62) 444 6827 404', '1980-10-16', 'Subulussalam', '2025-08-22 00:14:21', '$2y$12$9LuaZbAnZJPfoYQqyu3nqOG/VpM1fZB.UiI8H.T8U8hAn9heSJCee', '5', '3300', '9830881', 'Dk. Adisumarmo No. 794, Gunungsitoli 90022, Papua', '2777364', NULL, '2024-07-16 06:23:01', '2025-08-22 00:14:21'),
('9c88bcde-ff7e-48a5-a00d-f80bdcf1596e', 'Cindy Purwanti S.Gz', 'martana.andriani@sirait.net', '0861 4720 945', '2023-07-13', 'Malang', '2025-08-22 00:14:25', '$2y$12$w6voy.eNlDQ7vhZM6nfn2.0SeTr6uIHZgg391dhHpbQw3c2XMxaJS', '73753', '19626', '855068516', 'Gg. Moch. Toha No. 986, Bontang 60882, Jateng', '262', NULL, '2024-07-16 06:23:02', '2025-08-22 00:14:25'),
('9c88bcdf-52fb-48c0-a567-23253faed5d6', 'Almira Anggraini', 'xrajata@yahoo.com', '0462 2392 0170', '2004-02-18', 'Kotamobagu', NULL, '$2y$12$5CQb8Gn3m/j41Rkbi9u8k.aTUQON9ae7hOcOlvJUi79NLerly7.vW', '7', '507101', '81820558', 'Psr. Abdul Muis No. 19, Tebing Tinggi 53957, Jateng', '972217187', NULL, '2024-07-16 06:23:02', '2024-07-16 06:23:02'),
('9c88bcdf-a5dc-43f1-943f-8d16ce1d1437', 'Okta Bagas Waluyo', 'putra.safina@permadi.name', '0645 3048 2632', '1988-05-31', 'Serang', '2024-07-17 04:37:15', '$2y$12$EMoYWQ1gD2XZr2CKlsSHDe2UbfWaYThujV4AWVKOQWfilsqHxnlUa', '8899', '4290', '924526378', 'Kpg. Bakau No. 966, Jambi 80625, Papua', '8251685', NULL, '2024-07-16 06:23:02', '2024-07-17 04:37:16'),
('9c88bcdf-fa5e-4352-91a4-32f97eceec7e', 'Fitria Haryanti M.Kom.', 'tari31@gmail.com', '(+62) 666 2445 3656', '1984-01-22', 'Pariaman', '2024-07-17 04:37:18', '$2y$12$ZMkRvTS42J4rxiuxrD4TNuT3J1Sg8UiEZ1b1yGDWmH9LkXqIig1da', '5', '7731', '910318791', 'Kpg. Sukajadi No. 124, Bontang 41864, Pabar', '4973', NULL, '2024-07-16 06:23:02', '2024-07-17 04:37:18'),
('9c88bce0-4cb0-4e47-947d-c25937d7c393', 'Yosef Mahendra', 'ibun93@gmail.com', '(+62) 915 0243 9768', '1999-07-02', 'Bitung', NULL, '$2y$12$p9tQNPqYN57FgsElPmpHTOqxHl/k43jYwLxoFynzYYKOBPmInxKQ2', '31', '2040', '1676103', 'Jr. Banceng Pondok No. 395, Samarinda 98237, Sulut', '2788807', NULL, '2024-07-16 06:23:03', '2024-07-16 06:23:03');

-- --------------------------------------------------------

--
-- Table structure for table `wallets`
--

CREATE TABLE `wallets` (
  `id` int(10) UNSIGNED NOT NULL,
  `owner_id` varchar(255) DEFAULT NULL,
  `owner_type` varchar(255) DEFAULT NULL,
  `balance` decimal(20,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `wallets`
--

INSERT INTO `wallets` (`id`, `owner_id`, `owner_type`, `balance`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, '9c88bf02-0b89-418d-b599-0918535f65ed', 'App\\Models\\Campaign', 0.00, '2024-07-16 06:29:00', '2024-07-16 06:29:00', NULL),
(5, '9c88bcdd-b4a4-4d6f-902e-ea6e640db1a2', 'App\\Models\\User', 1600000.00, '2024-07-16 06:32:58', '2024-08-16 10:41:18', NULL),
(6, '9c88ec5f-dfe2-4fbb-bbbb-8747923defd1', 'App\\Models\\Campaign', 0.00, '2024-07-16 08:35:51', '2024-07-16 08:35:51', NULL),
(7, '9c88bcdd-65b5-4b65-a824-0cdaf7b463a5', 'App\\Models\\User', 7000000.00, '2024-07-16 08:38:10', '2024-11-11 05:04:38', NULL),
(8, '9c89649e-d82a-40bc-b508-5d79581b6d86', 'App\\Models\\Campaign', 0.00, '2024-07-16 14:12:05', '2024-07-16 14:12:05', NULL),
(9, '9c897e57-044f-4ac0-9285-e0f3201d62cf', 'App\\Models\\Campaign', 5500000.00, '2024-07-16 15:24:00', '2024-08-16 10:05:46', NULL),
(10, '9c88bcdf-fa5e-4352-91a4-32f97eceec7e', 'App\\Models\\User', 7400000.00, '2024-07-17 04:45:13', '2025-07-30 02:02:06', NULL),
(11, '9c8ae123-ace2-41f5-8273-d9295ab86b5c', 'App\\Models\\Campaign', 500000.00, '2024-07-17 07:56:06', '2024-07-17 08:03:07', NULL),
(12, '9c88bcde-0697-4e00-ac49-be11c6821fe1', 'App\\Models\\User', 1000000.00, '2024-07-17 08:00:43', '2024-08-16 10:45:11', NULL),
(13, '9c8f299a-c41f-48c7-859d-0d8c43ab54bb', 'App\\Models\\Campaign', 2500000.00, '2024-07-19 11:02:02', '2024-08-16 06:31:44', NULL),
(14, '9cc6b083-73dd-4971-92b7-ed4178266ca9', 'App\\Models\\Campaign', 1900000.00, '2024-08-16 01:29:48', '2024-08-16 06:06:28', NULL),
(15, '9cc760ac-7c59-401f-9420-6f4f374d2ee8', 'App\\Models\\Campaign', 3200000.00, '2024-08-16 09:42:23', '2024-09-04 06:13:22', NULL),
(19, '9c88bcdf-a5dc-43f1-943f-8d16ce1d1437', 'App\\Models\\User', 6000000.00, '2024-09-04 05:59:03', '2025-09-02 12:34:44', NULL),
(20, '9c88bcde-5946-4579-99f8-4c25dbe38073', 'App\\Models\\User', 9900000.00, '2024-09-04 06:13:00', '2024-09-04 06:13:22', NULL),
(21, '9ced9d62-3aa9-4987-91ce-c9b211e1189f', 'App\\Models\\Campaign', 500000.00, '2024-09-04 09:53:36', '2024-09-04 09:56:03', NULL),
(22, '9ceda0af-cb32-46aa-9d51-d836a3d90bf2', 'App\\Models\\Campaign', 0.00, '2024-09-04 10:02:50', '2024-09-04 10:02:50', NULL),
(23, '9d75ffe0-b39b-42d7-a12a-b2f2525f5a3f', 'App\\Models\\Campaign', 1000000.00, '2024-11-11 05:01:36', '2024-11-11 05:04:38', NULL),
(24, '9e1f44ff-ab3d-4c00-940d-bc59d72b0153', 'App\\Models\\Campaign', 0.00, '2025-02-03 08:29:47', '2025-02-03 08:29:47', NULL),
(25, '9f72d79c-9984-40e7-9065-c7d96bd5c743', 'App\\Models\\Campaign', 0.00, '2025-07-22 03:45:24', '2025-07-22 03:45:24', NULL),
(26, '9f72d917-598b-4cdf-bfaa-e9219f38f2d9', 'App\\Models\\Campaign', 100000.00, '2025-07-22 03:49:32', '2025-07-29 12:08:53', NULL),
(27, '9f82c4a5-5996-4e69-b667-325be825a510', 'App\\Models\\Campaign', 0.00, '2025-07-30 01:45:37', '2025-07-30 01:45:37', NULL),
(28, '9f82c97c-fbcd-4239-b6bc-7db3e6806ce8', 'App\\Models\\Campaign', 2000000.00, '2025-07-30 01:59:09', '2025-07-31 02:42:08', NULL),
(29, '9fb11e26-cf4d-4f95-be50-8b30e10f732f', 'App\\Models\\Campaign', 1000000.00, '2025-08-22 02:43:58', '2025-09-02 12:34:44', NULL),
(30, '9fb16c56-f0dd-4d16-86c7-b346c3fbfba9', 'App\\Models\\Campaign', 1000000.00, '2025-08-22 06:22:36', '2025-08-22 06:33:58', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `wallet_transactions`
--

CREATE TABLE `wallet_transactions` (
  `id` int(10) UNSIGNED NOT NULL,
  `wallet_id` int(10) UNSIGNED NOT NULL,
  `amount` decimal(12,4) NOT NULL,
  `hash` varchar(60) NOT NULL,
  `type` varchar(30) NOT NULL,
  `meta` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`meta`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `wallet_transactions`
--

INSERT INTO `wallet_transactions` (`id`, `wallet_id`, `amount`, `hash`, `type`, `meta`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 0.0000, '6696132caa213', 'deposit', '{\"description\":\"Initiate campaign for project\"}', '2024-07-16 06:29:00', '2024-07-16 06:29:00', NULL),
(2, 5, 1000000.0000, '6696141a71823', 'deposit', '{\"description\":\"Topup wallet\"}', '2024-07-16 06:32:58', '2024-07-16 06:32:58', NULL),
(3, 6, 0.0000, '669630e7eaf03', 'deposit', '{\"description\":\"Initiate campaign for project\"}', '2024-07-16 08:35:51', '2024-07-16 08:35:51', NULL),
(4, 7, 1000000.0000, '669631720d9a5', 'deposit', '{\"description\":\"Topup wallet\"}', '2024-07-16 08:38:10', '2024-07-16 08:38:10', NULL),
(5, 8, 0.0000, '66967fb5d2db0', 'deposit', '{\"description\":\"Initiate campaign for project\"}', '2024-07-16 14:12:05', '2024-07-16 14:12:05', NULL),
(6, 9, 0.0000, '66969090d9f15', 'deposit', '{\"description\":\"Initiate campaign for project\"}', '2024-07-16 15:24:00', '2024-07-16 15:24:00', NULL),
(7, 5, 500000.0000, '66969a051da61', 'withdraw', '{\"description\":\"Buy token for campaign\"}', '2024-07-16 16:04:21', '2024-07-16 16:04:21', NULL),
(8, 5, 500000.0000, '66969d3185a2d', 'withdraw', '{\"description\":\"Buy token for campaign\"}', '2024-07-16 16:17:53', '2024-07-16 16:17:53', NULL),
(9, 5, 1000000.0000, '66969e1f39a27', 'deposit', '{\"description\":\"Topup wallet\"}', '2024-07-16 16:21:51', '2024-07-16 16:21:51', NULL),
(10, 5, 500000.0000, '66969e391efbc', 'withdraw', '{\"description\":\"Buy token for campaign\"}', '2024-07-16 16:22:17', '2024-07-16 16:22:17', NULL),
(11, 7, 500000.0000, '6696a40e069e6', 'withdraw', '{\"description\":\"Buy token for campaign\"}', '2024-07-16 16:47:10', '2024-07-16 16:47:10', NULL),
(12, 10, 10000000.0000, '66974c594206a', 'deposit', '{\"description\":\"Topup wallet\"}', '2024-07-17 04:45:13', '2024-07-17 04:45:13', NULL),
(13, 10, 500000.0000, '66974c6f58af9', 'withdraw', '{\"description\":\"Buy token for campaign\"}', '2024-07-17 04:45:35', '2024-07-17 04:45:35', NULL),
(14, 10, 500000.0000, '66974ca1b742c', 'withdraw', '{\"description\":\"Buy token for campaign\"}', '2024-07-17 04:46:25', '2024-07-17 04:46:25', NULL),
(15, 11, 0.0000, '6697791650782', 'deposit', '{\"description\":\"Initiate campaign for project\"}', '2024-07-17 07:56:06', '2024-07-17 07:56:06', NULL),
(16, 12, 100000.0000, '66977a2b6a8ba', 'deposit', '{\"description\":\"Topup wallet\"}', '2024-07-17 08:00:43', '2024-07-17 08:00:43', NULL),
(17, 12, 4000000.0000, '66977aa8e8840', 'deposit', '{\"description\":\"Topup wallet\"}', '2024-07-17 08:02:48', '2024-07-17 08:02:48', NULL),
(18, 12, 500000.0000, '66977abb3aae0', 'withdraw', '{\"description\":\"Buy token for campaign\"}', '2024-07-17 08:03:07', '2024-07-17 08:03:07', NULL),
(19, 7, 500000.0000, '669a3701dfc61', 'withdraw', '{\"description\":\"Buy token for campaign\"}', '2024-07-19 09:50:57', '2024-07-19 09:50:57', NULL),
(20, 7, 10000000.0000, '669a37548f1af', 'deposit', '{\"description\":\"Topup wallet\"}', '2024-07-19 09:52:20', '2024-07-19 09:52:20', NULL),
(21, 7, 500000.0000, '669a3792eb512', 'withdraw', '{\"description\":\"Buy token for campaign\"}', '2024-07-19 09:53:22', '2024-07-19 09:53:22', NULL),
(22, 7, 500000.0000, '669a38c814180', 'withdraw', '{\"description\":\"Buy token for campaign\"}', '2024-07-19 09:58:32', '2024-07-19 09:58:32', NULL),
(23, 13, 0.0000, '669a47aaac333', 'deposit', '{\"description\":\"Initiate campaign for project\"}', '2024-07-19 11:02:02', '2024-07-19 11:02:02', NULL),
(24, 5, 500000.0000, '669a484925f49', 'withdraw', '{\"description\":\"Buy token for campaign\"}', '2024-07-19 11:04:41', '2024-07-19 11:04:41', NULL),
(25, 5, 5000000.0000, '669a547e5b4b3', 'deposit', '{\"description\":\"Topup wallet\"}', '2024-07-19 11:56:46', '2024-07-19 11:56:46', NULL),
(26, 5, 500000.0000, '669a551b0f891', 'withdraw', '{\"description\":\"Buy token for campaign\"}', '2024-07-19 11:59:23', '2024-07-19 11:59:23', NULL),
(27, 5, 500000.0000, '66ae47debc853', 'withdraw', '{\"description\":\"Buy token for campaign\"}', '2024-08-03 15:08:14', '2024-08-03 15:08:14', NULL),
(28, 12, 500000.0000, '66bcade1b1c66', 'withdraw', '{\"description\":\"Buy token for campaign\"}', '2024-08-14 13:15:13', '2024-08-14 13:15:13', NULL),
(29, 14, 0.0000, '66beab8ca9a5b', 'deposit', '{\"description\":\"Initiate campaign for project\"}', '2024-08-16 01:29:48', '2024-08-16 01:29:48', NULL),
(30, 5, 400000.0000, '66beac66ae1e8', 'withdraw', '{\"description\":\"Buy token for campaign\"}', '2024-08-16 01:33:26', '2024-08-16 01:33:26', NULL),
(31, 5, 1000000.0000, '66beb94339e54', 'withdraw', '{\"description\":\"Buy token for campaign\"}', '2024-08-16 02:28:19', '2024-08-16 02:28:19', NULL),
(32, 12, 500000.0000, '66beec644b48a', 'withdraw', '{\"description\":\"Buy token for campaign\"}', '2024-08-16 06:06:28', '2024-08-16 06:06:28', NULL),
(33, 12, 500000.0000, '66bef2501083e', 'withdraw', '{\"description\":\"Buy token for campaign\"}', '2024-08-16 06:31:44', '2024-08-16 06:31:44', NULL),
(34, 15, 0.0000, '66bf1eff67b80', 'deposit', '{\"description\":\"Initiate campaign for project\"}', '2024-08-16 09:42:23', '2024-08-16 09:42:23', NULL),
(35, 7, 500000.0000, '66bf21b90be66', 'withdraw', '{\"description\":\"Buy token for campaign\"}', '2024-08-16 09:54:01', '2024-08-16 09:54:01', NULL),
(36, 7, 500000.0000, '66bf247aab443', 'withdraw', '{\"description\":\"Buy token for campaign\"}', '2024-08-16 10:05:46', '2024-08-16 10:05:46', NULL),
(37, 5, 500000.0000, '66bf265da4ec4', 'withdraw', '{\"description\":\"Buy token for campaign\"}', '2024-08-16 10:13:49', '2024-08-16 10:13:49', NULL),
(38, 5, 500000.0000, '66bf2cce5cc18', 'withdraw', '{\"description\":\"Buy token for campaign\"}', '2024-08-16 10:41:18', '2024-08-16 10:41:18', NULL),
(39, 12, 1000000.0000, '66bf2d88c36a2', 'withdraw', '{\"description\":\"Buy token for campaign\"}', '2024-08-16 10:44:24', '2024-08-16 10:44:24', NULL),
(40, 12, 100000.0000, '66bf2db71e317', 'withdraw', '{\"description\":\"Buy token for campaign\"}', '2024-08-16 10:45:11', '2024-08-16 10:45:11', NULL),
(41, 19, 10000000.0000, '66d7f72727707', 'deposit', '{\"description\":\"Topup wallet\"}', '2024-09-04 05:59:03', '2024-09-04 05:59:03', NULL),
(42, 19, 500000.0000, '66d7f74720a15', 'withdraw', '{\"description\":\"Buy token for campaign\"}', '2024-09-04 05:59:35', '2024-09-04 05:59:35', NULL),
(43, 19, 500000.0000, '66d7f7668832a', 'withdraw', '{\"description\":\"Buy token for campaign\"}', '2024-09-04 06:00:06', '2024-09-04 06:00:06', NULL),
(44, 20, 10000000.0000, '66d7fa6c974e4', 'deposit', '{\"description\":\"Topup wallet\"}', '2024-09-04 06:13:00', '2024-09-04 06:13:00', NULL),
(45, 20, 100000.0000, '66d7fa82039c8', 'withdraw', '{\"description\":\"Buy token for campaign\"}', '2024-09-04 06:13:22', '2024-09-04 06:13:22', NULL),
(46, 21, 0.0000, '66d82e207359d', 'deposit', '{\"description\":\"Initiate campaign for project\"}', '2024-09-04 09:53:36', '2024-09-04 09:53:36', NULL),
(47, 10, 500000.0000, '66d82eb3c0599', 'withdraw', '{\"description\":\"Buy token for campaign\"}', '2024-09-04 09:56:03', '2024-09-04 09:56:03', NULL),
(48, 22, 0.0000, '66d8304a8ff3c', 'deposit', '{\"description\":\"Initiate campaign for project\"}', '2024-09-04 10:02:50', '2024-09-04 10:02:50', NULL),
(49, 23, 0.0000, '67318fb085781', 'deposit', '{\"description\":\"Initiate campaign for project\"}', '2024-11-11 05:01:36', '2024-11-11 05:01:36', NULL),
(50, 7, 1000000.0000, '6731906657b11', 'withdraw', '{\"description\":\"Buy token for campaign\"}', '2024-11-11 05:04:38', '2024-11-11 05:04:38', NULL),
(51, 24, 0.0000, '67a07e7bdc051', 'deposit', '{\"description\":\"Initiate campaign for project\"}', '2025-02-03 08:29:47', '2025-02-03 08:29:47', NULL),
(52, 25, 0.0000, '687f095487d85', 'deposit', '{\"description\":\"Initiate campaign for project\"}', '2025-07-22 03:45:24', '2025-07-22 03:45:24', NULL),
(53, 26, 0.0000, '687f0a4cb77a1', 'deposit', '{\"description\":\"Initiate campaign for project\"}', '2025-07-22 03:49:32', '2025-07-22 03:49:32', NULL),
(54, 10, 100000.0000, '6888b9d58fdcc', 'withdraw', '{\"description\":\"Buy token for campaign\"}', '2025-07-29 12:08:53', '2025-07-29 12:08:53', NULL),
(55, 27, 0.0000, '688979417053c', 'deposit', '{\"description\":\"Initiate campaign for project\"}', '2025-07-30 01:45:37', '2025-07-30 01:45:37', NULL),
(56, 28, 0.0000, '68897c6dbbad3', 'deposit', '{\"description\":\"Initiate campaign for project\"}', '2025-07-30 01:59:09', '2025-07-30 01:59:09', NULL),
(57, 10, 1000000.0000, '68897d1e5ade9', 'withdraw', '{\"description\":\"Buy token for campaign\"}', '2025-07-30 02:02:06', '2025-07-30 02:02:06', NULL),
(58, 19, 1000000.0000, '688ad800d7446', 'withdraw', '{\"description\":\"Buy token for campaign\"}', '2025-07-31 02:42:08', '2025-07-31 02:42:08', NULL),
(59, 29, 0.0000, '68a7d96ee12f5', 'deposit', '{\"description\":\"Initiate campaign for project\"}', '2025-08-22 02:43:58', '2025-08-22 02:43:58', NULL),
(60, 19, 500000.0000, '68a7db7706947', 'withdraw', '{\"description\":\"Buy token for campaign\"}', '2025-08-22 02:52:39', '2025-08-22 02:52:39', NULL),
(61, 30, 0.0000, '68a80cacabf81', 'deposit', '{\"description\":\"Initiate campaign for project\"}', '2025-08-22 06:22:36', '2025-08-22 06:22:36', NULL),
(62, 19, 500000.0000, '68a80d6af2db2', 'withdraw', '{\"description\":\"Buy token for campaign\"}', '2025-08-22 06:25:46', '2025-08-22 06:25:46', NULL),
(63, 19, 500000.0000, '68a80f562937e', 'withdraw', '{\"description\":\"Buy token for campaign\"}', '2025-08-22 06:33:58', '2025-08-22 06:33:58', NULL),
(64, 19, 500000.0000, '68b6e4640789a', 'withdraw', '{\"description\":\"Buy token for campaign\"}', '2025-09-02 12:34:44', '2025-09-02 12:34:44', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `wallet_transaction_users`
--

CREATE TABLE `wallet_transaction_users` (
  `id` char(36) NOT NULL,
  `walletable_id` char(36) NOT NULL,
  `walletable_type` varchar(255) NOT NULL,
  `payment_method_detail_id` char(36) NOT NULL,
  `code` varchar(255) NOT NULL,
  `status` varchar(255) NOT NULL,
  `type` enum('topup','withdraw','withdraw_campaign','topup_campaign','profit_sharing_payment') NOT NULL,
  `payment_proof` varchar(255) DEFAULT NULL,
  `description` longtext DEFAULT NULL,
  `amount` decimal(16,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `wallet_transaction_users`
--

INSERT INTO `wallet_transaction_users` (`id`, `walletable_id`, `walletable_type`, `payment_method_detail_id`, `code`, `status`, `type`, `payment_proof`, `description`, `amount`, `created_at`, `updated_at`) VALUES
('9c88bff6-509d-445a-8b43-29b3f70a5a71', '9c88bcdd-b4a4-4d6f-902e-ea6e640db1a2', 'App\\Models\\User', '9c88bce0-68a7-436d-a6d7-7bf5da35d939', 'TP202407161331403763', 'rejected', 'topup', 'storage/wallet_transaction_user/payment_proof/ba143f98-f16e-448e-b11d-2186d910b2d2.jpg', '-', 10000000000.00, '2024-07-16 06:31:40', '2024-07-16 06:32:31'),
('9c88c058-a4ee-4c06-9755-4b02f6606694', '9c88bcdd-b4a4-4d6f-902e-ea6e640db1a2', 'App\\Models\\User', '9c88bce0-68a7-436d-a6d7-7bf5da35d939', 'TP202407161332451588', 'accepted', 'topup', 'storage/wallet_transaction_user/payment_proof/1c72780d-3766-41e1-9c37-e6b46f7689f8.jpg', '-', 1000000.00, '2024-07-16 06:32:45', '2024-07-16 06:32:58'),
('9c88ed15-afad-4a20-a99c-dbd23b7806e8', '9c88bcdd-65b5-4b65-a824-0cdaf7b463a5', 'App\\Models\\User', '9c88bce0-68a7-436d-a6d7-7bf5da35d939', 'TP202407161537513973', 'accepted', 'topup', 'storage/wallet_transaction_user/payment_proof/82f42638-c1e6-44d1-9601-57d5c8d42992.jpg', '-', 1000000.00, '2024-07-16 08:37:51', '2024-07-16 08:38:10'),
('9c8992dd-ab3b-4a2e-8922-5de291bec050', '9c88bcdd-b4a4-4d6f-902e-ea6e640db1a2', 'App\\Models\\User', '9c88bce0-68a7-436d-a6d7-7bf5da35d939', 'TP202407162321244792', 'accepted', 'topup', 'storage/wallet_transaction_user/payment_proof/1955179c-c856-497b-b5d5-5d22de4b5215.jpg', '-', 1000000.00, '2024-07-16 16:21:24', '2024-07-16 16:21:51'),
('9c8a9cb2-a2dc-4a55-adb8-838e5c0cce1a', '9c88bcdf-fa5e-4352-91a4-32f97eceec7e', 'App\\Models\\User', '9c88bce0-68a7-436d-a6d7-7bf5da35d939', 'TP202407171144434355', 'accepted', 'topup', 'storage/wallet_transaction_user/payment_proof/8299e7bc-7f04-4fdd-ac83-9a84c4987a9d.jpg', '-', 10000000.00, '2024-07-17 04:44:43', '2024-07-17 04:45:13'),
('9c8ae26c-8934-47a9-a8ad-d92029419b55', '9c88bcde-0697-4e00-ac49-be11c6821fe1', 'App\\Models\\User', '9c88bce0-68a7-436d-a6d7-7bf5da35d939', 'TP202407171459411937', 'accepted', 'topup', 'storage/wallet_transaction_user/payment_proof/07439a75-3b51-4de1-bafb-57347a2c4049.jpg', '-', 100000.00, '2024-07-17 07:59:41', '2024-07-17 08:00:43'),
('9c8ae34d-72da-4add-bac2-62d86bc941b1', '9c88bcde-0697-4e00-ac49-be11c6821fe1', 'App\\Models\\User', '9c88bce0-68a7-436d-a6d7-7bf5da35d939', 'TP202407171502094310', 'accepted', 'topup', 'storage/wallet_transaction_user/payment_proof/26ef227c-d38d-4cef-a9d6-fffcc7ce2829.jpg', '-', 4000000.00, '2024-07-17 08:02:09', '2024-07-17 08:02:48'),
('9c8f1084-d4c3-473e-a4a6-d8800c9f5e80', '9c88bcdd-65b5-4b65-a824-0cdaf7b463a5', 'App\\Models\\User', '9c88bce0-68a7-436d-a6d7-7bf5da35d939', 'TP202407191651536453', 'accepted', 'topup', 'storage/wallet_transaction_user/payment_proof/df0f1eb3-645c-4a25-8409-7a5eb58b2945.jpg', '-', 10000000.00, '2024-07-19 09:51:54', '2024-07-19 09:52:20'),
('9c8f3d0b-8c8c-4ccf-aec0-32d9de7f9da8', '9c88bcdd-b4a4-4d6f-902e-ea6e640db1a2', 'App\\Models\\User', '9c88bce0-68a7-436d-a6d7-7bf5da35d939', 'TP202407191856248323', 'accepted', 'topup', 'storage/wallet_transaction_user/payment_proof/167c93dd-b4d2-46ff-bcff-0435475ce26f.jpg', '-', 5000000.00, '2024-07-19 11:56:24', '2024-07-19 11:56:46'),
('9ced4911-bb23-4baf-bc5c-04994b10515a', '9c88bcdf-a5dc-43f1-943f-8d16ce1d1437', 'App\\Models\\User', '9c88bce0-68a7-436d-a6d7-7bf5da35d939', 'TP202409041257504697', 'rejected', 'topup', 'storage/wallet_transaction_user/payment_proof/5c7a3ab8-2c58-43f6-8152-04e7dde285b1.jpg', '-', 100000000.00, '2024-09-04 05:57:51', '2024-09-04 05:58:29'),
('9ced4960-fb24-4111-8619-4cfe7f355880', '9c88bcdf-a5dc-43f1-943f-8d16ce1d1437', 'App\\Models\\User', '9c88bce0-68a7-436d-a6d7-7bf5da35d939', 'TP202409041258423984', 'accepted', 'topup', 'storage/wallet_transaction_user/payment_proof/190a7f1c-45e9-463e-8f6d-8f0ca0755b1f.jpg', '-', 10000000.00, '2024-09-04 05:58:42', '2024-09-04 05:59:03'),
('9ced4e5e-8f63-4a1a-a6e5-6fde50cd9366', '9c88bcde-5946-4579-99f8-4c25dbe38073', 'App\\Models\\User', '9c88bce0-68a7-436d-a6d7-7bf5da35d939', 'TP202409041312394728', 'accepted', 'topup', 'storage/wallet_transaction_user/payment_proof/1b8257d3-da74-4892-80aa-dddeca34574e.jpg', '-', 10000000.00, '2024-09-04 06:12:40', '2024-09-04 06:13:00');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `campaigns`
--
ALTER TABLE `campaigns`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `campaigns_campaign_code_unique` (`campaign_code`),
  ADD KEY `campaigns_project_id_foreign` (`project_id`);

--
-- Indexes for table `campaign_tokens`
--
ALTER TABLE `campaign_tokens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `campaign_tokens_campaign_id_foreign` (`campaign_id`),
  ADD KEY `campaign_tokens_sold_to_foreign` (`sold_to`);

--
-- Indexes for table `category_project_submission_statuses`
--
ALTER TABLE `category_project_submission_statuses`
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
-- Indexes for table `media`
--
ALTER TABLE `media`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `media_uuid_unique` (`uuid`),
  ADD KEY `media_model_type_model_id_index` (`model_type`,`model_id`),
  ADD KEY `media_order_column_index` (`order_column`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `payment_methods`
--
ALTER TABLE `payment_methods`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `payment_method_details`
--
ALTER TABLE `payment_method_details`
  ADD PRIMARY KEY (`id`),
  ADD KEY `payment_method_details_payment_method_id_foreign` (`payment_method_id`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`uuid`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `progress_status_of_project_submissions`
--
ALTER TABLE `progress_status_of_project_submissions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `progress_status_of_project_submissions_project_id_foreign` (`project_id`);

--
-- Indexes for table `projects`
--
ALTER TABLE `projects`
  ADD PRIMARY KEY (`id`),
  ADD KEY `projects_user_id_foreign` (`user_id`),
  ADD KEY `projects_project_category_id_foreign` (`project_category_id`),
  ADD KEY `projects_category_project_submission_status_id_foreign` (`category_project_submission_status_id`);

--
-- Indexes for table `project_categories`
--
ALTER TABLE `project_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`uuid`),
  ADD UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Indexes for table `sub_category_project_submissions`
--
ALTER TABLE `sub_category_project_submissions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD UNIQUE KEY `users_phone_unique` (`phone`),
  ADD UNIQUE KEY `users_number_id_unique` (`number_id`);

--
-- Indexes for table `wallets`
--
ALTER TABLE `wallets`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `wallet_transactions`
--
ALTER TABLE `wallet_transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `wallet_transactions_wallet_id_foreign` (`wallet_id`);

--
-- Indexes for table `wallet_transaction_users`
--
ALTER TABLE `wallet_transaction_users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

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
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wallets`
--
ALTER TABLE `wallets`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `wallet_transactions`
--
ALTER TABLE `wallet_transactions`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=65;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `campaigns`
--
ALTER TABLE `campaigns`
  ADD CONSTRAINT `campaigns_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `campaign_tokens`
--
ALTER TABLE `campaign_tokens`
  ADD CONSTRAINT `campaign_tokens_campaign_id_foreign` FOREIGN KEY (`campaign_id`) REFERENCES `campaigns` (`id`),
  ADD CONSTRAINT `campaign_tokens_sold_to_foreign` FOREIGN KEY (`sold_to`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`uuid`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`uuid`) ON DELETE CASCADE;

--
-- Constraints for table `payment_method_details`
--
ALTER TABLE `payment_method_details`
  ADD CONSTRAINT `payment_method_details_payment_method_id_foreign` FOREIGN KEY (`payment_method_id`) REFERENCES `payment_methods` (`id`);

--
-- Constraints for table `progress_status_of_project_submissions`
--
ALTER TABLE `progress_status_of_project_submissions`
  ADD CONSTRAINT `progress_status_of_project_submissions_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`);

--
-- Constraints for table `projects`
--
ALTER TABLE `projects`
  ADD CONSTRAINT `projects_category_project_submission_status_id_foreign` FOREIGN KEY (`category_project_submission_status_id`) REFERENCES `category_project_submission_statuses` (`id`),
  ADD CONSTRAINT `projects_project_category_id_foreign` FOREIGN KEY (`project_category_id`) REFERENCES `project_categories` (`id`),
  ADD CONSTRAINT `projects_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`uuid`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`uuid`) ON DELETE CASCADE;

--
-- Constraints for table `wallet_transactions`
--
ALTER TABLE `wallet_transactions`
  ADD CONSTRAINT `wallet_transactions_wallet_id_foreign` FOREIGN KEY (`wallet_id`) REFERENCES `wallets` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
