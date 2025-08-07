-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Aug 06, 2025 at 01:52 AM
-- Server version: 10.6.22-MariaDB-cll-lve
-- PHP Version: 8.3.22

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `hmssaas`
--

-- --------------------------------------------------------

--
-- Table structure for table `accountants`
--

CREATE TABLE `accountants` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `accountants`
--

INSERT INTO `accountants` (`id`, `user_id`, `tenant_id`, `created_at`, `updated_at`) VALUES
(1, 27, 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-29 11:05:01', '2025-06-29 11:05:01'),
(2, 34, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-23 21:08:37', '2025-07-23 21:08:37'),
(3, 39, '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-23 23:03:43', '2025-07-23 23:03:43');

-- --------------------------------------------------------

--
-- Table structure for table `accounts`
--

CREATE TABLE `accounts` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(160) NOT NULL,
  `type` tinyint(4) NOT NULL,
  `description` text DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 0,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `accounts`
--

INSERT INTO `accounts` (`id`, `name`, `type`, `description`, `status`, `tenant_id`, `created_at`, `updated_at`) VALUES
(1, 'Account 1', 1, NULL, 1, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-25 11:11:42', '2025-07-25 11:11:42');

-- --------------------------------------------------------

--
-- Table structure for table `addresses`
--

CREATE TABLE `addresses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `owner_id` int(11) DEFAULT NULL,
  `owner_type` varchar(255) DEFAULT NULL,
  `address1` varchar(255) DEFAULT NULL,
  `address2` varchar(255) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `zip` varchar(255) DEFAULT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `addresses`
--

INSERT INTO `addresses` (`id`, `owner_id`, `owner_type`, `address1`, `address2`, `city`, `zip`, `tenant_id`, `created_at`, `updated_at`) VALUES
(1, 1, 'App\\Models\\Doctor', 'New ext colony in front of bhuragir mandir', 'Rasulpur road', 'Palwal', '121102', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 12:37:43', '2025-06-23 12:37:43'),
(2, 1, 'App\\Models\\Accountant', 'House No 3446, Cambridge Road', 'Palwal', 'Palwal', '145623', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-29 11:05:01', '2025-06-29 11:05:01'),
(3, 1, 'App\\Models\\Nurse', 'CK Birla Hospital', 'Flat No 313', 'Gurugram ', '122017', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-29 11:08:28', '2025-06-29 11:08:28'),
(4, 6, 'App\\Models\\Patient', 'H no 123', 'Nirvana Country ', 'Gurugram', '122001', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-29 11:41:22', '2025-06-29 11:41:22');

-- --------------------------------------------------------

--
-- Table structure for table `admin_testimonials`
--

CREATE TABLE `admin_testimonials` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `position` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admin_testimonials`
--

INSERT INTO `admin_testimonials` (`id`, `name`, `position`, `description`, `created_at`, `updated_at`) VALUES
(1, 'Jasse Lynn', 'Founder of Sassaht', 'Eeque porro quisquam est, qui dolorem ipsum quia dolor sit amet, consectetur,\n                                                adipisci velit, sed quia non numquam eius modi tempora incidunt contact\n                                                me.', '2025-03-28 04:35:00', '2025-03-28 04:35:00'),
(2, 'Thomas James', 'CEO of Sassaht', 'Reasonable porro quisquam est, qui dolorem ipsum quia dolor sit amet,\n                                                consectetur, adipisci velit, sed quia non numquam eius modi tempora incidunt\n                                                looks.', '2025-03-28 04:35:01', '2025-03-28 04:35:01'),
(3, 'Ceathy White', 'Founder of Sassaht', 'On the other hand, we denounce with righteous indignation and dislike men who\n                                                are so beguiled and demoralized by the charms of pleasure of the momen\n                                                words.', '2025-03-28 04:35:01', '2025-03-28 04:35:01');

-- --------------------------------------------------------

--
-- Table structure for table `advanced_payments`
--

CREATE TABLE `advanced_payments` (
  `id` int(10) UNSIGNED NOT NULL,
  `patient_id` bigint(20) UNSIGNED NOT NULL,
  `receipt_no` varchar(255) NOT NULL,
  `amount` double NOT NULL,
  `date` date NOT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ambulances`
--

CREATE TABLE `ambulances` (
  `id` int(10) UNSIGNED NOT NULL,
  `vehicle_number` varchar(160) NOT NULL,
  `vehicle_model` varchar(255) NOT NULL,
  `year_made` varchar(255) NOT NULL,
  `driver_name` varchar(255) NOT NULL,
  `driver_license` varchar(255) NOT NULL,
  `driver_contact` varchar(255) NOT NULL,
  `note` text DEFAULT NULL,
  `is_available` tinyint(1) NOT NULL DEFAULT 1,
  `vehicle_type` int(11) NOT NULL DEFAULT 1,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ambulance_calls`
--

CREATE TABLE `ambulance_calls` (
  `id` int(10) UNSIGNED NOT NULL,
  `patient_id` int(10) UNSIGNED NOT NULL,
  `ambulance_id` int(10) UNSIGNED NOT NULL,
  `driver_name` varchar(255) NOT NULL,
  `date` date NOT NULL,
  `amount` double NOT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `appointments`
--

CREATE TABLE `appointments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `patient_id` int(10) UNSIGNED NOT NULL,
  `doctor_id` bigint(20) UNSIGNED NOT NULL,
  `department_id` bigint(20) UNSIGNED NOT NULL,
  `opd_date` datetime NOT NULL,
  `problem` text DEFAULT NULL,
  `is_completed` tinyint(1) NOT NULL DEFAULT 0,
  `payment_status` tinyint(1) NOT NULL DEFAULT 0,
  `payment_type` int(11) DEFAULT NULL,
  `custom_field` longtext DEFAULT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `appointments`
--

INSERT INTO `appointments` (`id`, `patient_id`, `doctor_id`, `department_id`, `opd_date`, `problem`, `is_completed`, `payment_status`, `payment_type`, `custom_field`, `tenant_id`, `created_at`, `updated_at`) VALUES
(1, 5, 1, 11, '2025-06-23 16:00:00', 'chest pain', 1, 1, NULL, NULL, '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 12:44:06', '2025-06-23 12:45:33'),
(2, 8, 3, 14, '2025-07-25 12:00:00', NULL, 1, 1, 6, NULL, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-23 22:08:49', '2025-07-23 22:08:49'),
(3, 8, 4, 16, '2025-07-24 13:00:00', NULL, 1, 1, 4, NULL, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-23 23:03:25', '2025-07-23 23:03:25'),
(4, 8, 5, 14, '2025-07-26 14:00:00', NULL, 1, 1, 4, NULL, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-23 23:11:35', '2025-07-23 23:11:35'),
(5, 9, 6, 13, '2025-07-27 14:00:00', NULL, 1, 1, 4, NULL, '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-24 00:23:09', '2025-07-24 00:23:09');

-- --------------------------------------------------------

--
-- Table structure for table `appointment_transactions`
--

CREATE TABLE `appointment_transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `appointment_id` bigint(20) UNSIGNED NOT NULL,
  `transaction_type` int(11) NOT NULL,
  `transaction_id` varchar(255) NOT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `beds`
--

CREATE TABLE `beds` (
  `id` int(10) UNSIGNED NOT NULL,
  `bed_type` int(10) UNSIGNED NOT NULL,
  `bed_id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `charge` double NOT NULL,
  `is_available` tinyint(1) NOT NULL DEFAULT 1,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `beds`
--

INSERT INTO `beds` (`id`, `bed_type`, `bed_id`, `name`, `description`, `charge`, `is_available`, `tenant_id`, `created_at`, `updated_at`) VALUES
(1, 1, 'WFQZMSSK', '123', 'new', 2334, 1, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-23 22:13:44', '2025-07-23 22:13:44'),
(2, 1, 'M6TINUIX', '123', '3', 1234, 1, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-23 22:15:03', '2025-07-23 22:15:03'),
(3, 1, '8LOKGED8', '12', NULL, 123, 1, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-23 22:22:10', '2025-07-23 22:22:10'),
(4, 1, 'MRKBDHYN', 'B1', NULL, 1234, 0, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-23 22:41:11', '2025-07-23 22:51:24'),
(5, 1, 'JWYTF9TP', 'B2', NULL, 123, 1, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-23 22:41:11', '2025-07-23 22:41:11'),
(6, 1, 'G77Z5DLN', 'B3', '3', 234, 1, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-23 22:41:11', '2025-07-23 22:41:11'),
(7, 1, 'IATYZLRA', 'B4', NULL, 67, 1, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-23 22:41:11', '2025-07-23 22:41:11'),
(8, 2, 'EGFFGAPP', 'pawan', NULL, 10, 1, '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-24 00:26:10', '2025-07-24 00:26:10');

-- --------------------------------------------------------

--
-- Table structure for table `bed_assigns`
--

CREATE TABLE `bed_assigns` (
  `id` int(10) UNSIGNED NOT NULL,
  `bed_id` int(10) UNSIGNED NOT NULL,
  `ipd_patient_department_id` int(10) UNSIGNED DEFAULT NULL,
  `patient_id` int(10) UNSIGNED NOT NULL,
  `case_id` varchar(255) NOT NULL,
  `assign_date` datetime NOT NULL,
  `discharge_date` datetime DEFAULT NULL,
  `description` text DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 0,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bed_assigns`
--

INSERT INTO `bed_assigns` (`id`, `bed_id`, `ipd_patient_department_id`, `patient_id`, `case_id`, `assign_date`, `discharge_date`, `description`, `status`, `tenant_id`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 8, 'G5SY9UQ9', '2025-07-23 00:00:00', NULL, NULL, 1, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-23 22:51:24', '2025-07-23 22:53:18');

-- --------------------------------------------------------

--
-- Table structure for table `bed_types`
--

CREATE TABLE `bed_types` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` varchar(160) NOT NULL,
  `description` text DEFAULT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bed_types`
--

INSERT INTO `bed_types` (`id`, `title`, `description`, `tenant_id`, `created_at`, `updated_at`) VALUES
(1, 'full', 'large', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-23 22:10:47', '2025-07-23 22:10:47'),
(2, 'semi-electric', NULL, '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-24 00:25:22', '2025-07-24 00:25:22');

-- --------------------------------------------------------

--
-- Table structure for table `bills`
--

CREATE TABLE `bills` (
  `id` int(10) UNSIGNED NOT NULL,
  `bill_id` varchar(255) NOT NULL,
  `patient_id` int(10) UNSIGNED NOT NULL,
  `bill_date` datetime NOT NULL,
  `amount` decimal(16,2) DEFAULT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `patient_admission_id` varchar(255) NOT NULL,
  `status` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `bill_items`
--

CREATE TABLE `bill_items` (
  `id` int(10) UNSIGNED NOT NULL,
  `item_name` varchar(255) NOT NULL,
  `bill_id` int(10) UNSIGNED NOT NULL,
  `qty` int(10) UNSIGNED NOT NULL,
  `price` decimal(16,2) NOT NULL,
  `amount` decimal(16,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `bill_transactions`
--

CREATE TABLE `bill_transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `transaction_id` varchar(255) NOT NULL,
  `payment_type` int(11) NOT NULL COMMENT '1 = Stripe, 2 = Manual',
  `amount` decimal(16,2) NOT NULL,
  `bill_id` int(10) UNSIGNED NOT NULL,
  `status` varchar(255) NOT NULL,
  `meta` text DEFAULT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `is_manual_payment` int(11) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `birth_reports`
--

CREATE TABLE `birth_reports` (
  `id` int(10) UNSIGNED NOT NULL,
  `patient_id` int(10) UNSIGNED NOT NULL,
  `case_id` varchar(255) NOT NULL,
  `doctor_id` bigint(20) UNSIGNED NOT NULL,
  `date` datetime NOT NULL,
  `description` text DEFAULT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `blood_banks`
--

CREATE TABLE `blood_banks` (
  `id` int(10) UNSIGNED NOT NULL,
  `blood_group` varchar(255) NOT NULL,
  `remained_bags` bigint(20) NOT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `blood_banks`
--

INSERT INTO `blood_banks` (`id`, `blood_group`, `remained_bags`, `tenant_id`, `created_at`, `updated_at`) VALUES
(1, 'B Positive', 10, '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 12:34:27', '2025-06-23 12:34:27'),
(2, 'A+', 125, 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-29 11:28:25', '2025-06-29 11:28:25'),
(3, 'O', 0, '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-24 00:11:29', '2025-07-24 00:11:29'),
(4, 'AB', 1, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-25 11:19:54', '2025-07-25 11:19:54');

-- --------------------------------------------------------

--
-- Table structure for table `blood_donations`
--

CREATE TABLE `blood_donations` (
  `id` int(10) UNSIGNED NOT NULL,
  `blood_donor_id` int(10) UNSIGNED NOT NULL,
  `bags` int(11) NOT NULL DEFAULT 1,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `blood_donors`
--

CREATE TABLE `blood_donors` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `age` int(11) NOT NULL,
  `gender` int(11) NOT NULL,
  `blood_group` varchar(255) NOT NULL,
  `last_donate_date` datetime NOT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `blood_donors`
--

INSERT INTO `blood_donors` (`id`, `name`, `age`, `gender`, `blood_group`, `last_donate_date`, `tenant_id`, `created_at`, `updated_at`) VALUES
(1, 'aryan', 18, 1, 'O', '2025-07-05 00:00:00', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-24 00:11:52', '2025-07-24 00:11:52');

-- --------------------------------------------------------

--
-- Table structure for table `blood_issues`
--

CREATE TABLE `blood_issues` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `issue_date` datetime NOT NULL,
  `doctor_id` bigint(20) UNSIGNED NOT NULL,
  `donor_id` int(10) UNSIGNED NOT NULL,
  `patient_id` int(10) UNSIGNED NOT NULL,
  `amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `remarks` text DEFAULT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `blood_issues`
--

INSERT INTO `blood_issues` (`id`, `issue_date`, `doctor_id`, `donor_id`, `patient_id`, `amount`, `remarks`, `tenant_id`, `created_at`, `updated_at`) VALUES
(1, '2025-07-23 17:12:22', 6, 1, 9, 100.00, NULL, '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-24 00:13:28', '2025-07-24 00:13:28');

-- --------------------------------------------------------

--
-- Table structure for table `brands`
--

CREATE TABLE `brands` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(160) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `brands`
--

INSERT INTO `brands` (`id`, `name`, `email`, `phone`, `tenant_id`, `created_at`, `updated_at`) VALUES
(1, 'CIPLA', 'aad@gmail.com', '088234 55676', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-24 00:15:16', '2025-07-24 00:15:16'),
(2, 'Viable ', NULL, NULL, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-25 11:26:12', '2025-07-25 11:26:12');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('022a9818513dd73c9162e0ae4988a824dbbea75a', 'i:1;', 1753028427),
('022a9818513dd73c9162e0ae4988a824dbbea75a:timer', 'i:1753028427;', 1753028427),
('04267f1a87a12053158f9c576e7a3c105faba4d2', 'i:2;', 1751188148),
('04267f1a87a12053158f9c576e7a3c105faba4d2:timer', 'i:1751188148;', 1751188148),
('0731a4c1bc1200f57961a40ae2c6faf6c57f3a9e', 'i:1;', 1753028446),
('0731a4c1bc1200f57961a40ae2c6faf6c57f3a9e:timer', 'i:1753028446;', 1753028446),
('0a4fe3ee15558f72712f33e713e4a1680b3a97a9', 'i:3;', 1753028587),
('0a4fe3ee15558f72712f33e713e4a1680b3a97a9:timer', 'i:1753028587;', 1753028587),
('1574bddb75c78a6fd2251d61e2993b5146201319', 'i:1;', 1750563342),
('1574bddb75c78a6fd2251d61e2993b5146201319:timer', 'i:1750563342;', 1750563342),
('1aed9eb35918a9203b487e5bd8a76fe9634fb88f', 'i:1;', 1750743236),
('1aed9eb35918a9203b487e5bd8a76fe9634fb88f:timer', 'i:1750743236;', 1750743236),
('24b26f6ea2e384888e472a056267a17d5d0d8c99', 'i:1;', 1750521258),
('24b26f6ea2e384888e472a056267a17d5d0d8c99:timer', 'i:1750521258;', 1750521258),
('2aacfb033792149f3f0b304c74262dfeae85d83e', 'i:1;', 1753877672),
('2aacfb033792149f3f0b304c74262dfeae85d83e:timer', 'i:1753877672;', 1753877672),
('31eb5724ff19e249c0d68e83ece8f9422f1af178', 'i:1;', 1753416686),
('31eb5724ff19e249c0d68e83ece8f9422f1af178:timer', 'i:1753416686;', 1753416686),
('369f6c961b4f5200e7642fb9a4a4ef3ec571a883', 'i:1;', 1753029900),
('369f6c961b4f5200e7642fb9a4a4ef3ec571a883:timer', 'i:1753029900;', 1753029900),
('384200749b3807e08c44d5200394dfb4873cb396', 'i:1;', 1750752084),
('384200749b3807e08c44d5200394dfb4873cb396:timer', 'i:1750752084;', 1750752084),
('472b07b9fcf2c2451e8781e944bf5f77cd8457c8', 'i:1;', 1750657037),
('472b07b9fcf2c2451e8781e944bf5f77cd8457c8:timer', 'i:1750657037;', 1750657037),
('4e5f04c93b650b3ceca768512ec46105e6a9c189', 'i:1;', 1753030187),
('4e5f04c93b650b3ceca768512ec46105e6a9c189:timer', 'i:1753030187;', 1753030187),
('511a418e72591eb7e33f703f04c3fa16df6c90bd', 'i:2;', 1753877620),
('511a418e72591eb7e33f703f04c3fa16df6c90bd:timer', 'i:1753877620;', 1753877620),
('531c3b3940cac9cc4a8d48bca02dfc998298b3a9', 'i:1;', 1753028390),
('531c3b3940cac9cc4a8d48bca02dfc998298b3a9:timer', 'i:1753028390;', 1753028390),
('5b3f9990278ed709a430db6f6e4950f5604b3b66', 'i:1;', 1753028378),
('5b3f9990278ed709a430db6f6e4950f5604b3b66:timer', 'i:1753028378;', 1753028378),
('5cc36da7d3126f8860e9af62f6fbee83fefd3e3e', 'i:1;', 1750564702),
('5cc36da7d3126f8860e9af62f6fbee83fefd3e3e:timer', 'i:1750564702;', 1750564702),
('61a46cca6cff53d4cea30ba94fe09d06cbfe503a', 'i:1;', 1750323785),
('61a46cca6cff53d4cea30ba94fe09d06cbfe503a:timer', 'i:1750323785;', 1750323785),
('632667547e7cd3e0466547863e1207a8c0c0c549', 'i:1;', 1753289728),
('632667547e7cd3e0466547863e1207a8c0c0c549:timer', 'i:1753289728;', 1753289728),
('65fa24f5f13fc9fb24f2f54e44a0446ea876af1a', 'i:1;', 1750491706),
('65fa24f5f13fc9fb24f2f54e44a0446ea876af1a:timer', 'i:1750491706;', 1750491706),
('686d031a7db54eac378b26e3364b2bc7ff4581a3', 'i:1;', 1750657335),
('686d031a7db54eac378b26e3364b2bc7ff4581a3:timer', 'i:1750657335;', 1750657335),
('887309d048beef83ad3eabf2a79a64a389ab1c9f', 'i:1;', 1750936636),
('887309d048beef83ad3eabf2a79a64a389ab1c9f:timer', 'i:1750936636;', 1750936636),
('8c5d7543dc9b85ccbfc88a1ae3317a55da942d5c', 'i:1;', 1750743040),
('8c5d7543dc9b85ccbfc88a1ae3317a55da942d5c:timer', 'i:1750743040;', 1750743040),
('97884dc9762d61a1ca50c2c665954252bdf6dbf6', 'i:1;', 1750525786),
('97884dc9762d61a1ca50c2c665954252bdf6dbf6:timer', 'i:1750525786;', 1750525786),
('a23cd22d3a4ab44d09896e05c9bcc9fe89359953', 'i:1;', 1753279143),
('a23cd22d3a4ab44d09896e05c9bcc9fe89359953:timer', 'i:1753279143;', 1753279143),
('a3671cf5a27c826f5e160890cf1bfc7d93193630', 'i:1;', 1750744152),
('a3671cf5a27c826f5e160890cf1bfc7d93193630:timer', 'i:1750744152;', 1750744152),
('ab49d73d9c779d8e4f36334e913a075521878b03', 'i:1;', 1750937589),
('ab49d73d9c779d8e4f36334e913a075521878b03:timer', 'i:1750937589;', 1750937589),
('b0bba30af1521c0ea84a2f21c38ca01720eca491', 'i:1;', 1753289419),
('b0bba30af1521c0ea84a2f21c38ca01720eca491:timer', 'i:1753289419;', 1753289419),
('b2636e3635f88db4471b1943c99023864806527c', 'i:1;', 1750178510),
('b2636e3635f88db4471b1943c99023864806527c:timer', 'i:1750178510;', 1750178510),
('b3a474f88dd60f535fc9cc7a20f5238e545bab6e', 'i:1;', 1753457270),
('b3a474f88dd60f535fc9cc7a20f5238e545bab6e:timer', 'i:1753457270;', 1753457270),
('b5127e52c626f24b3186639ccd423c2acee38ea2', 'i:1;', 1750221380),
('b5127e52c626f24b3186639ccd423c2acee38ea2:timer', 'i:1750221380;', 1750221380),
('b51878288b04705811d82faa65f7db6399a4c0c5', 'i:1;', 1750245382),
('b51878288b04705811d82faa65f7db6399a4c0c5:timer', 'i:1750245382;', 1750245382),
('b6692ea5df920cad691c20319a6fffd7a4a766b8', 'i:1;', 1753029990),
('b6692ea5df920cad691c20319a6fffd7a4a766b8:timer', 'i:1753029990;', 1753029990),
('c1f070426b8c5a77a935d435abb9fb7979e8503a', 'i:1;', 1750563338),
('c1f070426b8c5a77a935d435abb9fb7979e8503a:timer', 'i:1750563338;', 1750563338),
('c432181d79aa42171d2b5c0bb2bbdaf3223088c1', 'i:1;', 1750220519),
('c432181d79aa42171d2b5c0bb2bbdaf3223088c1:timer', 'i:1750220519;', 1750220519),
('c808228e0a1ec696d1a4bbc02f3a35e346256a32', 'i:2;', 1753876276),
('c808228e0a1ec696d1a4bbc02f3a35e346256a32:timer', 'i:1753876276;', 1753876276),
('c8c6b659abbee236e360b972a8a963748d002c5d', 'i:1;', 1750157506),
('c8c6b659abbee236e360b972a8a963748d002c5d:timer', 'i:1750157506;', 1750157506),
('caf33be91679d8836a57004d1a9c1c8aa767e4ed', 'i:1;', 1750648332),
('caf33be91679d8836a57004d1a9c1c8aa767e4ed:timer', 'i:1750648332;', 1750648332),
('cc04c80747135eb6dbde940dd57a3eda16b3f589', 'i:1;', 1753028617),
('cc04c80747135eb6dbde940dd57a3eda16b3f589:timer', 'i:1753028617;', 1753028617),
('cc2d4cb68db3c27995a300b79bc5df61b2a06ae0', 'i:1;', 1750524005),
('cc2d4cb68db3c27995a300b79bc5df61b2a06ae0:timer', 'i:1750524005;', 1750524005),
('da503f0b1fa72bd43ec035109f8493c6242fa79e', 'i:1;', 1751170997),
('da503f0b1fa72bd43ec035109f8493c6242fa79e:timer', 'i:1751170997;', 1751170997),
('de38aab856391fd1925d3a758fb66e7a20e9eedc', 'i:1;', 1750171368),
('de38aab856391fd1925d3a758fb66e7a20e9eedc:timer', 'i:1750171368;', 1750171368),
('f40ec02bb3ad522e0e4c963172bcc1aeb8d32626', 'i:1;', 1753279365),
('f40ec02bb3ad522e0e4c963172bcc1aeb8d32626:timer', 'i:1753279365;', 1753279365),
('f6e1126cedebf23e1463aee73f9df08783640400', 'i:1;', 1750743746),
('f6e1126cedebf23e1463aee73f9df08783640400:timer', 'i:1750743746;', 1750743746),
('f72a23fea578620e10ccbff9e4e6f6e8b077e697', 'i:1;', 1750743894),
('f72a23fea578620e10ccbff9e4e6f6e8b077e697:timer', 'i:1750743894;', 1750743894),
('f8a1de1cfa68f582bfaa163b8e32af0c102d154e', 'i:3;', 1752064875),
('f8a1de1cfa68f582bfaa163b8e32af0c102d154e:timer', 'i:1752064875;', 1752064875),
('spatie.permission.cache', 'a:3:{s:5:\"alias\";a:5:{s:1:\"a\";s:2:\"id\";s:1:\"b\";s:4:\"name\";s:1:\"c\";s:10:\"guard_name\";s:1:\"r\";s:5:\"roles\";s:1:\"j\";s:9:\"is_active\";}s:11:\"permissions\";a:24:{i:0;a:4:{s:1:\"a\";i:1;s:1:\"b\";s:12:\"manage_users\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:10;}}i:1;a:4:{s:1:\"a\";i:2;s:1:\"b\";s:11:\"manage_beds\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:4;i:2;i:5;i:3;i:10;}}i:2;a:4:{s:1:\"a\";i:3;s:1:\"b\";s:12:\"manage_wards\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:4;i:2;i:5;i:3;i:10;}}i:3;a:4:{s:1:\"a\";i:4;s:1:\"b\";s:19:\"manage_appointments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:5;i:5;i:10;}}i:4;a:4:{s:1:\"a\";i:5;s:1:\"b\";s:20:\"manage_prescriptions\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:10;}}i:5;a:4:{s:1:\"a\";i:6;s:1:\"b\";s:15:\"manage_patients\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:4;i:3;i:5;i:4;i:10;}}i:6;a:4:{s:1:\"a\";i:7;s:1:\"b\";s:17:\"manage_blood_bank\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:5;i:5;i:10;}}i:7;a:4:{s:1:\"a\";i:8;s:1:\"b\";s:14:\"manage_reports\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:5;i:5;i:10;}}i:8;a:4:{s:1:\"a\";i:9;s:1:\"b\";s:15:\"manage_payrolls\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:10;}}i:9;a:4:{s:1:\"a\";i:10;s:1:\"b\";s:15:\"manage_settings\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:10;}}i:10;a:4:{s:1:\"a\";i:11;s:1:\"b\";s:19:\"manage_notice_board\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:8:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:5;i:5;i:6;i:6;i:7;i:7;i:10;}}i:11;a:4:{s:1:\"a\";i:12;s:1:\"b\";s:14:\"manage_doctors\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:5;i:5;i:10;}}i:12;a:4:{s:1:\"a\";i:13;s:1:\"b\";s:13:\"manage_nurses\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:5;i:5;i:10;}}i:13;a:4:{s:1:\"a\";i:14;s:1:\"b\";s:20:\"manage_receptionists\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:5;i:5;i:10;}}i:14;a:4:{s:1:\"a\";i:15;s:1:\"b\";s:18:\"manage_pharmacists\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:8:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:5;i:5;i:6;i:6;i:7;i:7;i:10;}}i:15;a:4:{s:1:\"a\";i:16;s:1:\"b\";s:18:\"manage_accountants\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:10;}}i:16;a:4:{s:1:\"a\";i:17;s:1:\"b\";s:15:\"manage_invoices\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:10;}}i:17;a:4:{s:1:\"a\";i:18;s:1:\"b\";s:25:\"manage_operations_history\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:4;i:3;i:5;i:4;i:10;}}i:18;a:4:{s:1:\"a\";i:19;s:1:\"b\";s:20:\"manage_admit_history\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:3;i:2;i:5;i:3;i:10;}}i:19;a:4:{s:1:\"a\";i:20;s:1:\"b\";s:18:\"manage_blood_donor\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:4;i:3;i:5;i:4;i:10;}}i:20;a:4:{s:1:\"a\";i:21;s:1:\"b\";s:16:\"manage_medicines\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:7:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:6;i:5;i:7;i:6;i:10;}}i:21;a:4:{s:1:\"a\";i:22;s:1:\"b\";s:17:\"manage_department\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:4;i:3;i:5;i:4;i:10;}}i:22;a:4:{s:1:\"a\";i:23;s:1:\"b\";s:25:\"manage_doctor_departments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:10;}}i:23;a:4:{s:1:\"a\";i:24;s:1:\"b\";s:22:\"manage_lab_technicians\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:5;}}}s:5:\"roles\";a:8:{i:0;a:4:{s:1:\"a\";i:1;s:1:\"b\";s:5:\"Admin\";s:1:\"j\";i:1;s:1:\"c\";s:3:\"web\";}i:1;a:4:{s:1:\"a\";i:10;s:1:\"b\";s:11:\"Super Admin\";s:1:\"j\";i:1;s:1:\"c\";s:3:\"web\";}i:2;a:4:{s:1:\"a\";i:4;s:1:\"b\";s:5:\"Nurse\";s:1:\"j\";i:1;s:1:\"c\";s:3:\"web\";}i:3;a:4:{s:1:\"a\";i:5;s:1:\"b\";s:12:\"Receptionist\";s:1:\"j\";i:1;s:1:\"c\";s:3:\"web\";}i:4;a:4:{s:1:\"a\";i:2;s:1:\"b\";s:6:\"Doctor\";s:1:\"j\";i:1;s:1:\"c\";s:3:\"web\";}i:5;a:4:{s:1:\"a\";i:3;s:1:\"b\";s:7:\"Patient\";s:1:\"j\";i:1;s:1:\"c\";s:3:\"web\";}i:6;a:4:{s:1:\"a\";i:6;s:1:\"b\";s:10:\"Pharmacist\";s:1:\"j\";i:1;s:1:\"c\";s:3:\"web\";}i:7;a:4:{s:1:\"a\";i:7;s:1:\"b\";s:10:\"Accountant\";s:1:\"j\";i:1;s:1:\"c\";s:3:\"web\";}}}', 1753961244);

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
-- Table structure for table `call_logs`
--

CREATE TABLE `call_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `date` date DEFAULT NULL,
  `follow_up_date` date DEFAULT NULL,
  `note` text DEFAULT NULL,
  `call_type` int(11) NOT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `case_handlers`
--

CREATE TABLE `case_handlers` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `case_handlers`
--

INSERT INTO `case_handlers` (`id`, `user_id`, `tenant_id`, `created_at`, `updated_at`) VALUES
(1, 41, '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-23 23:06:20', '2025-07-23 23:06:20');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(160) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 0,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `is_active`, `tenant_id`, `created_at`, `updated_at`) VALUES
(1, 'HEAD PAIN', 1, '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-24 00:14:47', '2025-07-24 00:14:47'),
(2, 'Eye', 1, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-25 11:25:51', '2025-07-25 11:25:51');

-- --------------------------------------------------------

--
-- Table structure for table `charges`
--

CREATE TABLE `charges` (
  `id` int(10) UNSIGNED NOT NULL,
  `charge_type` int(11) NOT NULL,
  `charge_category_id` int(10) UNSIGNED NOT NULL,
  `code` varchar(160) NOT NULL,
  `standard_charge` double NOT NULL,
  `description` text DEFAULT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `charge_categories`
--

CREATE TABLE `charge_categories` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(160) NOT NULL,
  `description` text DEFAULT NULL,
  `charge_type` int(11) NOT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `currency_settings`
--

CREATE TABLE `currency_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `currency_name` varchar(255) NOT NULL,
  `currency_code` varchar(255) NOT NULL,
  `currency_icon` varchar(255) NOT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `custom_fields`
--

CREATE TABLE `custom_fields` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `module_name` varchar(255) NOT NULL,
  `field_type` varchar(255) NOT NULL,
  `field_name` varchar(255) NOT NULL,
  `is_required` tinyint(1) NOT NULL,
  `values` text DEFAULT NULL,
  `grid` int(11) NOT NULL DEFAULT 12,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `death_reports`
--

CREATE TABLE `death_reports` (
  `id` int(10) UNSIGNED NOT NULL,
  `patient_id` int(10) UNSIGNED NOT NULL,
  `case_id` varchar(255) NOT NULL,
  `doctor_id` bigint(20) UNSIGNED NOT NULL,
  `date` datetime NOT NULL,
  `description` text DEFAULT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `departments`
--

CREATE TABLE `departments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 0,
  `guard_name` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `departments`
--

INSERT INTO `departments` (`id`, `name`, `is_active`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 1, 'web', '2025-03-28 04:34:51', '2025-03-28 04:34:51'),
(2, 'Doctor', 1, 'web', '2025-03-28 04:34:51', '2025-03-28 04:34:51'),
(3, 'Patient', 1, 'web', '2025-03-28 04:34:51', '2025-03-28 04:34:51'),
(4, 'Nurse', 1, 'web', '2025-03-28 04:34:51', '2025-03-28 04:34:51'),
(5, 'Receptionist', 1, 'web', '2025-03-28 04:34:51', '2025-03-28 04:34:51'),
(6, 'Pharmacist', 1, 'web', '2025-03-28 04:34:51', '2025-03-28 04:34:51'),
(7, 'Accountant', 1, 'web', '2025-03-28 04:34:51', '2025-03-28 04:34:51'),
(8, 'Case Manager', 1, 'web', '2025-03-28 04:34:51', '2025-03-28 04:34:51'),
(9, 'Lab Technician', 1, 'web', '2025-03-28 04:34:51', '2025-03-28 04:34:51'),
(10, 'Super Admin', 1, 'web', '2025-03-28 04:34:51', '2025-03-28 04:34:51');

-- --------------------------------------------------------

--
-- Table structure for table `diagnosis_categories`
--

CREATE TABLE `diagnosis_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(160) NOT NULL,
  `description` text DEFAULT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `diagnosis_categories`
--

INSERT INTO `diagnosis_categories` (`id`, `name`, `description`, `tenant_id`, `created_at`, `updated_at`) VALUES
(1, 'Heart Rate', 'Need to check the Heart Rate of customers', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-29 11:38:19', '2025-06-29 11:38:19'),
(2, 'blood', NULL, '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-24 00:28:05', '2025-07-24 00:28:05');

-- --------------------------------------------------------

--
-- Table structure for table `doctors`
--

CREATE TABLE `doctors` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `doctor_department_id` bigint(20) UNSIGNED NOT NULL,
  `specialist` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `appointment_charge` double NOT NULL,
  `google_json_file_path` longtext DEFAULT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `doctors`
--

INSERT INTO `doctors` (`id`, `user_id`, `doctor_department_id`, `specialist`, `description`, `appointment_charge`, `google_json_file_path`, `tenant_id`, `created_at`, `updated_at`) VALUES
(1, 22, 11, 'Heart', 'nice', 1000, NULL, '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 12:37:43', '2025-06-23 12:37:43'),
(2, 29, 12, 'Heart Surgery', 'Prikshit is an expert surgeon in multiple fields and has been able to get the necessary and complex heart surgery with aplomb', 1500, NULL, 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-29 11:33:35', '2025-06-29 11:33:35'),
(3, 37, 14, 'rwe', NULL, 5423, NULL, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-23 21:27:55', '2025-07-23 21:27:55'),
(4, 38, 16, 'Nn', NULL, 0, NULL, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-23 21:49:33', '2025-07-23 23:02:41'),
(5, 42, 14, 'd', NULL, 0, NULL, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-23 23:10:12', '2025-07-23 23:10:12'),
(6, 60, 13, 'EYE', NULL, 0, NULL, '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-24 00:08:05', '2025-07-24 00:08:05');

-- --------------------------------------------------------

--
-- Table structure for table `doctor_departments`
--

CREATE TABLE `doctor_departments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(160) NOT NULL,
  `description` text DEFAULT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `doctor_departments`
--

INSERT INTO `doctor_departments` (`id`, `title`, `description`, `tenant_id`, `created_at`, `updated_at`) VALUES
(1, 'Doctor', NULL, '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:26', '2025-06-04 22:03:26'),
(2, 'Doctor', NULL, '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:00', '2025-06-05 23:11:00'),
(3, 'Doctor', NULL, '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(4, 'Doctor', NULL, '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(5, 'Doctor', NULL, 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:31', '2025-06-05 23:58:31'),
(6, 'Doctor', NULL, 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(7, 'Doctor', NULL, 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(8, 'Doctor', NULL, '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(9, 'Doctor', NULL, 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(10, 'Doctor', NULL, '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(11, 'Doctor', NULL, '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(12, 'Doctor', NULL, 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(13, 'Doctor', NULL, '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(14, 'ENT', NULL, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-23 21:14:31'),
(15, 'Doctor', NULL, 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:00', '2025-07-20 23:44:00'),
(16, 'Heart', NULL, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-23 22:36:01', '2025-07-23 22:36:01'),
(17, 'Doctor', NULL, 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:22', '2025-07-30 19:11:22');

-- --------------------------------------------------------

--
-- Table structure for table `doctor_holidays`
--

CREATE TABLE `doctor_holidays` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `doctor_id` bigint(20) UNSIGNED NOT NULL,
  `date` varchar(255) NOT NULL,
  `tenant_id` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `doctor_holidays`
--

INSERT INTO `doctor_holidays` (`id`, `name`, `doctor_id`, `date`, `tenant_id`, `created_at`, `updated_at`) VALUES
(1, 'ill', 4, '2025-07-31', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-23 21:51:28', '2025-07-23 21:51:28'),
(2, 'ill', 3, '2025-07-24', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-23 22:07:35', '2025-07-23 22:07:35'),
(3, 'health issues', 6, '2025-07-24', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-24 00:08:43', '2025-07-24 00:08:43');

-- --------------------------------------------------------

--
-- Table structure for table `doctor_opd_charges`
--

CREATE TABLE `doctor_opd_charges` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `doctor_id` bigint(20) UNSIGNED NOT NULL,
  `standard_charge` double NOT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `doctor_opd_charges`
--

INSERT INTO `doctor_opd_charges` (`id`, `doctor_id`, `standard_charge`, `tenant_id`, `created_at`, `updated_at`) VALUES
(1, 3, 2000, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-25 11:29:28', '2025-07-25 11:29:28');

-- --------------------------------------------------------

--
-- Table structure for table `documents`
--

CREATE TABLE `documents` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `document_type_id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `uploaded_by` bigint(20) UNSIGNED NOT NULL,
  `notes` text DEFAULT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `document_types`
--

CREATE TABLE `document_types` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(160) NOT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `domains`
--

CREATE TABLE `domains` (
  `id` int(10) UNSIGNED NOT NULL,
  `domain` varchar(191) NOT NULL,
  `tenant_id` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `employee_payrolls`
--

CREATE TABLE `employee_payrolls` (
  `id` int(10) UNSIGNED NOT NULL,
  `sr_no` bigint(20) NOT NULL,
  `payroll_id` varchar(255) NOT NULL,
  `type` int(11) NOT NULL,
  `owner_id` int(11) NOT NULL,
  `owner_type` varchar(255) NOT NULL,
  `month` varchar(255) NOT NULL,
  `year` int(11) NOT NULL,
  `net_salary` double NOT NULL,
  `status` int(11) NOT NULL,
  `basic_salary` double NOT NULL,
  `allowance` double NOT NULL,
  `deductions` double NOT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `employee_payrolls`
--

INSERT INTO `employee_payrolls` (`id`, `sr_no`, `payroll_id`, `type`, `owner_id`, `owner_type`, `month`, `year`, `net_salary`, `status`, `basic_salary`, `allowance`, `deductions`, `tenant_id`, `created_at`, `updated_at`) VALUES
(1, 1, 'ZYFQEJSI', 2, 3, 'App\\Models\\Doctor', 'October', 2025, 49980000, 1, 50000000, 20000, 40000, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-25 11:13:15', '2025-07-25 11:13:34');

-- --------------------------------------------------------

--
-- Table structure for table `enquiries`
--

CREATE TABLE `enquiries` (
  `id` int(10) UNSIGNED NOT NULL,
  `full_name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `contact_no` varchar(255) DEFAULT NULL,
  `type` tinyint(4) DEFAULT NULL,
  `message` text NOT NULL,
  `viewed_by` bigint(20) UNSIGNED DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 0,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `event_google_calendars`
--

CREATE TABLE `event_google_calendars` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `google_calendar_list_id` bigint(20) UNSIGNED NOT NULL,
  `google_calendar_id` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `expenses`
--

CREATE TABLE `expenses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `expense_head` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `invoice_number` varchar(255) DEFAULT NULL,
  `date` datetime NOT NULL,
  `amount` double NOT NULL,
  `description` text DEFAULT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `expenses`
--

INSERT INTO `expenses` (`id`, `expense_head`, `name`, `invoice_number`, `date`, `amount`, `description`, `tenant_id`, `created_at`, `updated_at`) VALUES
(1, 1, 'anand', 'RMC123990', '1999-03-20 00:00:00', 4668, NULL, '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-23 23:55:14', '2025-07-23 23:55:14');

-- --------------------------------------------------------

--
-- Table structure for table `exports`
--

CREATE TABLE `exports` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `completed_at` timestamp NULL DEFAULT NULL,
  `file_disk` varchar(255) NOT NULL,
  `file_name` varchar(255) DEFAULT NULL,
  `exporter` varchar(255) NOT NULL,
  `processed_rows` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `total_rows` int(10) UNSIGNED NOT NULL,
  `successful_rows` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) DEFAULT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `faqs`
--

CREATE TABLE `faqs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `question` varchar(255) NOT NULL,
  `answer` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `faqs`
--

INSERT INTO `faqs` (`id`, `question`, `answer`, `created_at`, `updated_at`) VALUES
(1, 'Is My Electronic Health Record Kept Private?', 'Health records are kept totally private and we employ robust encryption methods to protect your personal information. You determine who can see the information in your record.', '2025-03-28 04:35:00', '2025-03-28 04:35:00'),
(2, 'Can Doctor 24x7 Handle My Emergency Situations?', 'Doctor 24×7 is designed to handle non-emergent medical problems. You should NOT use it if you are experiencing a medical emergency.', '2025-03-28 04:35:00', '2025-03-28 04:35:00'),
(3, 'Can I Call Doctor 24x7 Outside Of India?', 'Doctor 24×7 consults are unavailable outside of India. However, if you are travelling outside India, you can use our service from a mobile phone using a SIM card issued in India.', '2025-03-28 04:35:00', '2025-03-28 04:35:00'),
(4, 'Is my electronic health record kept private?', 'Health records are kept totally private and we employ robust encryption methods to protect your personal information. You determine who can see the information in your record.', '2025-03-28 04:35:00', '2025-03-28 04:35:00'),
(5, 'How much does a consult cost?', 'The cost of a Doctor consult varies, depending on your choice of consulting the 1st available Doctor OR requesting a call back from a specific Doctor.', '2025-03-28 04:35:00', '2025-03-28 04:35:00'),
(6, 'Do I Talk to \"real doctors\"?', 'Yes. Doctor 24×7 subscribers only talk to reputed Doctors/Experts attached with top hospitals/private practice who are Licensed practitioners. Each Doctor/Expert on our network is qualified.', '2025-03-28 04:35:00', '2025-03-28 04:35:00');

-- --------------------------------------------------------

--
-- Table structure for table `features`
--

CREATE TABLE `features` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(160) NOT NULL,
  `submenu` int(11) DEFAULT 0,
  `route` longtext DEFAULT NULL,
  `has_parent` int(11) DEFAULT 0,
  `is_default` int(11) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `features`
--

INSERT INTO `features` (`id`, `name`, `submenu`, `route`, `has_parent`, `is_default`, `created_at`, `updated_at`) VALUES
(1, 'Appointments', 0, '{\"route_name\":[\"appointments.index\",\"appointments.create\",\"appointments.store\",\"appointments.edit\",\"appointments.update\",\"doctors.list\",\"doctor-schedule-list\",\"get.booking.slot\",\"patient.appointment.update\",\"appointments.show\",\"appointments.destroy\",\"appointments.excel\",\"appointment.status\"]}', 0, 0, '2025-03-28 04:35:01', '2025-03-28 04:35:01'),
(2, 'Appointment Calendar', 0, '{\"route_name\":[\"appointment-calendars.index\",\"calendar-list\",\"appointment.details\"]}', 1, 0, '2025-03-28 04:35:01', '2025-03-28 04:35:01'),
(3, 'Blood Banks', 4, '{\"route_name\":[\"blood-banks.index\",\"blood-banks.create\",\"blood-banks.store\",\"blood-banks.edit\",\"blood-banks.update\",\"blood-banks.destroy\",\"blood.banks.excel\"]}', 0, 0, '2025-03-28 04:35:01', '2025-03-28 04:35:01'),
(4, 'Blood Donors', 0, '{\"route_name\":[\"blood-donors.index\",\"blood-donors.create\",\"blood-donors.store\",\"blood-donors.edit\",\"blood-donors.update\",\"blood-donors.destroy\",\"blood.donors.excel\"]}', 3, 0, '2025-03-28 04:35:01', '2025-03-28 04:35:01'),
(5, 'Blood Donations', 0, '{\"route_name\":[\"blood-donations.index\",\"blood-donations.create\",\"blood-donations.store\",\"blood-donations.edit\",\"blood-donations.update\",\"blood-donations.destroy\",\"blood.donations.excel\"]}', 3, 0, '2025-03-28 04:35:01', '2025-03-28 04:35:01'),
(6, 'Blood Issues', 0, '{\"route_name\":[\"blood-issues.index\",\"blood-issues.create\",\"blood-issues.store\",\"blood-issues.edit\",\"blood-issues.update\",\"blood-issues.destroy\",\"blood-issues.list\",\"blood.issues.excel\"]}', 3, 0, '2025-03-28 04:35:01', '2025-03-28 04:35:01'),
(7, 'Documents', 2, '{\"route_name\":[\"documents.index\",\"documents.create\",\"documents.store\",\"documents.edit\",\"documents.update\",\"documents.destroy\",\"document.download\"]}', 0, 0, '2025-03-28 04:35:01', '2025-03-28 04:35:01'),
(8, 'Document Types', 0, '{\"route_name\":[\"document-types.index\",\"document-types.create\",\"document-types.store\",\"document-types.edit\",\"document-types.show\",\"document-types.update\",\"document-types.destroy\"]}', 7, 0, '2025-03-28 04:35:01', '2025-03-28 04:35:01'),
(9, 'Live Consultations', 2, '{\"route_name\":[\"live.consultation.index\",\"live.consultation.create\",\"live.consultation.store\",\"live.consultation.edit\",\"live.consultation.show\",\"live.consultation.update\",\"live.consultation.destroy\",\"live.consultation.list\",\"live.consultation.change.status\",\"live.consultation.get.live.status\",\"zoom.credential\",\"zoom.credential.create\"]}', 0, 0, '2025-03-28 04:35:01', '2025-03-28 04:35:01'),
(10, 'Live Meetings', 0, '{\"route_name\":[\"live.meeting.index\",\"live.meeting.store\",\"live.meeting.change.status\",\"live.meeting.get.live.status\",\"live.meeting.show\",\"live.meeting.edit\",\"live.meeting.update\",\"live.meeting.destroy\"]}', 9, 0, '2025-03-28 04:35:01', '2025-03-28 04:35:01'),
(11, 'Inventory', 4, '{\"route_name\":[\"item-categories.index\",\"item-categories.store\",\"item-categories.edit\",\"item-categories.update\",\"item-categories.destroy\"]}', 0, 0, '2025-03-28 04:35:01', '2025-03-28 04:35:01'),
(12, 'Items', 0, '{\"route_name\":[\"items.index\",\"items.create\",\"items.store\",\"items.edit\",\"items.show\",\"items.update\",\"items.destroy\"]}', 11, 0, '2025-03-28 04:35:01', '2025-03-28 04:35:01'),
(13, 'Item Stocks', 0, '{\"route_name\":[\"item.stock.index\",\"item.stock.create\",\"item.stock.store\",\"item.stock.edit\",\"item.stock.show\",\"item.stock.update\",\"item.stock.destroy\",\"item.stock.download\",\"items.list\"]}', 11, 0, '2025-03-28 04:35:01', '2025-03-28 04:35:01'),
(14, 'Issued Items', 0, '{\"route_name\":[\"issued.item.index\",\"issued.item.create\",\"users.list\",\"item.available.qty\",\"return.issued.item\",\"issued.item.store\",\"issued.item.show\",\"issued.item.destroy\"]}', 11, 0, '2025-03-28 04:35:01', '2025-03-28 04:35:01'),
(15, 'Vaccinations', 2, '{\"route_name\":[\"vaccinated-patients.index\",\"vaccinated-patients.create\",\"vaccinated-patients.store\",\"vaccinated-patients.edit\",\"vaccinated-patients.show\",\"vaccinated-patients.update\",\"vaccinated-patients.destroy\",\"vaccinated-patients.excel\"]}', 0, 0, '2025-03-28 04:35:01', '2025-03-28 04:35:01'),
(16, 'Vaccination', 0, '{\"route_name\":[\"vaccinations.index\",\"vaccinations.create\",\"vaccinations.store\",\"vaccinations.edit\",\"vaccinations.show\",\"vaccinations.update\",\"vaccinations.destroy\",\"vaccinations.excel\"]}', 15, 0, '2025-03-28 04:35:01', '2025-03-28 04:35:01'),
(17, 'SMS / Mail', 2, '{\"route_name\":[\"sms.index\",\"sms.store\",\"sms.show\",\"sms.show.modal\",\"sms.destroy\",\"sms.users.lists\"]}', 0, 0, '2025-03-28 04:35:01', '2025-03-28 04:35:01'),
(18, 'Mail', 0, '{\"route_name\":[\"mail\",\"mail.send\"]}', 17, 0, '2025-03-28 04:35:01', '2025-03-28 04:35:01'),
(19, 'Radiology', 2, '{\"route_name\":[\"radiology.category.index\",\"radiology.category.create\",\"radiology.category.store\",\"radiology.category.edit\",\"radiology.category.update\",\"radiology.category.destroy\"]}', 0, 0, '2025-03-28 04:35:01', '2025-03-28 04:35:01'),
(20, 'Radiology Tests', 0, '{\"route_name\":[\"radiology.test.index\",\"radiology.test.create\",\"radiology.test.store\",\"radiology.test.edit\",\"radiology.test.show\",\"radiology.test.show.modal\",\"radiology.test.update\",\"radiology.test.destroy\",\"radiology.test.standard.charge\",\"radiology.tests.excel\"]}', 19, 0, '2025-03-28 04:35:01', '2025-03-28 04:35:01'),
(21, 'Reports', 4, '{\"route_name\":[\"birth-reports.index\",\"birth-reports.create\",\"birth-reports.store\",\"birth-reports.edit\",\"birth-reports.show\",\"birth-reports.update\",\"birth-reports.destroy\"]}', 0, 0, '2025-03-28 04:35:01', '2025-03-28 04:35:01'),
(22, 'Death Reports', 0, '{\"route_name\":[\"death-reports.index\",\"death-reports.create\",\"death-reports.store\",\"death-reports.edit\",\"death-reports.show\",\"death-reports.update\",\"death-reports.destroy\"]}', 21, 0, '2025-03-28 04:35:01', '2025-03-28 04:35:01'),
(23, 'Investigation Reports', 0, '{\"route_name\":[\"investigation-reports.index\",\"investigation-reports.create\",\"investigation-reports.store\",\"investigation-reports.edit\",\"investigation-reports.show\",\"investigation-reports.update\",\"investigation-reports.destroy\",\"investigation.reports.download\"]}', 21, 0, '2025-03-28 04:35:01', '2025-03-28 04:35:01'),
(24, 'Operation Reports', 0, '{\"route_name\":[\"operation-reports.index\",\"operation-reports.create\",\"operation-reports.store\",\"operation-reports.edit\",\"operation-reports.show\",\"operation-reports.update\",\"operation-reports.destroy\"]}', 21, 0, '2025-03-28 04:35:01', '2025-03-28 04:35:01'),
(25, 'Pathology', 2, '{\"route_name\":[\"pathology.category.index\",\"pathology.category.create\",\"pathology.category.store\",\"pathology.category.edit\",\"pathology.category.show\",\"pathology.category.update\",\"pathology.category.destroy\"]}', 0, 0, '2025-03-28 04:35:01', '2025-03-28 04:35:01'),
(26, 'Pathology Tests', 0, '{\"route_name\":[\"pathology.test.index\",\"pathology.test.create\",\"pathology.test.store\",\"pathology.test.edit\",\"pathology.test.show\",\"pathology.test.show.modal\",\"pathology.test.update\",\"pathology.test.destroy\",\"pathology.test.standard.charge\",\"pathology.tests.excel\"]}', 25, 0, '2025-03-28 04:35:01', '2025-03-28 04:35:01'),
(27, 'Immunization', 2, '{\"route_name\":[\"Immunization.index\",\"Immunization.create\",\"Immunization.store\",\"Immunization.edit\",\"Immunization.show\",\"Immunization.update\",\"Immunization.destroy\",\"Immunization.excel\"]}', 0, 0, '2025-03-28 04:35:01', '2025-03-28 04:35:01'),
(28, 'Immunisation', 0, '{\"route_name\":[\"Immunisation.index\",\"Immunisation.create\",\"Immunisation.store\",\"Immunisation.edit\",\"Immunisation.show\",\"Immunisation.update\",\"Immunisation.destroy\",\"Immunisation.excel\"]}', 15, 0, '2025-03-28 04:35:01', '2025-03-28 04:35:01');

-- --------------------------------------------------------

--
-- Table structure for table `feature_subscriptionplan`
--

CREATE TABLE `feature_subscriptionplan` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `feature_id` bigint(20) UNSIGNED NOT NULL,
  `subscription_plan_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `feature_subscriptionplan`
--

INSERT INTO `feature_subscriptionplan` (`id`, `feature_id`, `subscription_plan_id`, `created_at`, `updated_at`) VALUES
(1, 1, 1, '2025-03-28 04:35:01', '2025-03-28 04:35:01'),
(2, 3, 1, '2025-03-28 04:35:01', '2025-03-28 04:35:01'),
(3, 7, 1, '2025-03-28 04:35:01', '2025-03-28 04:35:01'),
(4, 9, 1, '2025-03-28 04:35:01', '2025-03-28 04:35:01'),
(5, 11, 1, '2025-03-28 04:35:01', '2025-03-28 04:35:01'),
(6, 15, 1, '2025-03-28 04:35:01', '2025-03-28 04:35:01'),
(7, 17, 1, '2025-03-28 04:35:01', '2025-03-28 04:35:01'),
(8, 19, 1, '2025-03-28 04:35:01', '2025-03-28 04:35:01'),
(9, 21, 1, '2025-03-28 04:35:01', '2025-03-28 04:35:01'),
(10, 25, 1, '2025-03-28 04:35:01', '2025-03-28 04:35:01'),
(11, 1, 2, '2025-06-24 16:15:50', '2025-06-24 16:15:50'),
(12, 3, 2, '2025-06-24 16:15:50', '2025-06-24 16:15:50'),
(13, 7, 2, '2025-06-24 16:15:50', '2025-06-24 16:15:50'),
(14, 27, 2, '2025-06-24 16:15:50', '2025-06-24 16:15:50'),
(15, 11, 2, '2025-06-24 16:15:50', '2025-06-24 16:15:50'),
(16, 9, 2, '2025-06-24 16:15:50', '2025-06-24 16:15:50'),
(17, 25, 2, '2025-06-24 16:15:50', '2025-06-24 16:15:50'),
(18, 19, 2, '2025-06-24 16:15:50', '2025-06-24 16:15:50'),
(19, 21, 2, '2025-06-24 16:15:50', '2025-06-24 16:15:50'),
(20, 17, 2, '2025-06-24 16:15:50', '2025-06-24 16:15:50'),
(21, 15, 2, '2025-06-24 16:15:50', '2025-06-24 16:15:50');

-- --------------------------------------------------------

--
-- Table structure for table `front_services`
--

CREATE TABLE `front_services` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `short_description` text NOT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `front_services`
--

INSERT INTO `front_services` (`id`, `name`, `short_description`, `tenant_id`, `created_at`, `updated_at`) VALUES
(1, 'Cardiology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(2, 'Orthopedics', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(3, 'Pulmonology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(4, 'Dental Care', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(5, 'Medicine', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(6, 'Ambulance', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(7, 'Ophthalmology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(8, 'Neurology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(9, 'Cardiology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(10, 'Orthopedics', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(11, 'Pulmonology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(12, 'Dental Care', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(13, 'Medicine', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(14, 'Ambulance', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(15, 'Ophthalmology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(16, 'Neurology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(17, 'Cardiology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:02', '2025-06-05 23:11:02'),
(18, 'Orthopedics', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:02', '2025-06-05 23:11:02'),
(19, 'Pulmonology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:02', '2025-06-05 23:11:02'),
(20, 'Dental Care', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:02', '2025-06-05 23:11:02'),
(21, 'Medicine', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:02', '2025-06-05 23:11:02'),
(22, 'Ambulance', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:02', '2025-06-05 23:11:02'),
(23, 'Ophthalmology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:02', '2025-06-05 23:11:02'),
(24, 'Neurology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:02', '2025-06-05 23:11:02'),
(25, 'Cardiology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:54', '2025-06-05 23:21:54'),
(26, 'Orthopedics', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:54', '2025-06-05 23:21:54'),
(27, 'Pulmonology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:54', '2025-06-05 23:21:54'),
(28, 'Dental Care', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:54', '2025-06-05 23:21:54'),
(29, 'Medicine', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:54', '2025-06-05 23:21:54'),
(30, 'Ambulance', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:54', '2025-06-05 23:21:54'),
(31, 'Ophthalmology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:54', '2025-06-05 23:21:54'),
(32, 'Neurology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:54', '2025-06-05 23:21:54'),
(33, 'Cardiology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(34, 'Orthopedics', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(35, 'Pulmonology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(36, 'Dental Care', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(37, 'Medicine', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(38, 'Ambulance', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(39, 'Ophthalmology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(40, 'Neurology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(41, 'Cardiology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(42, 'Orthopedics', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(43, 'Pulmonology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(44, 'Dental Care', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(45, 'Medicine', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(46, 'Ambulance', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(47, 'Ophthalmology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(48, 'Neurology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(49, 'Cardiology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(50, 'Orthopedics', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(51, 'Pulmonology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(52, 'Dental Care', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(53, 'Medicine', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(54, 'Ambulance', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(55, 'Ophthalmology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(56, 'Neurology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(57, 'Cardiology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(58, 'Orthopedics', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(59, 'Pulmonology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(60, 'Dental Care', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(61, 'Medicine', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(62, 'Ambulance', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(63, 'Ophthalmology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(64, 'Neurology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(65, 'Cardiology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(66, 'Orthopedics', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(67, 'Pulmonology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(68, 'Dental Care', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(69, 'Medicine', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(70, 'Ambulance', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(71, 'Ophthalmology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(72, 'Neurology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(73, 'Cardiology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(74, 'Orthopedics', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(75, 'Pulmonology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(76, 'Dental Care', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(77, 'Medicine', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(78, 'Ambulance', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(79, 'Ophthalmology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(80, 'Neurology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(81, 'Cardiology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(82, 'Orthopedics', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(83, 'Pulmonology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(84, 'Dental Care', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(85, 'Medicine', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(86, 'Ambulance', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(87, 'Ophthalmology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(88, 'Neurology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(89, 'Cardiology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(90, 'Orthopedics', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(91, 'Pulmonology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(92, 'Dental Care', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(93, 'Medicine', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(94, 'Ambulance', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(95, 'Ophthalmology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(96, 'Neurology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(97, 'Cardiology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(98, 'Orthopedics', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(99, 'Pulmonology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(100, 'Dental Care', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(101, 'Medicine', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(102, 'Ambulance', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(103, 'Ophthalmology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(104, 'Neurology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(105, 'Cardiology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(106, 'Orthopedics', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(107, 'Pulmonology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(108, 'Dental Care', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(109, 'Medicine', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(110, 'Ambulance', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(111, 'Ophthalmology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(112, 'Neurology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(113, 'Cardiology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(114, 'Orthopedics', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(115, 'Pulmonology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(116, 'Dental Care', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(117, 'Medicine', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(118, 'Ambulance', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(119, 'Ophthalmology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:47', '2025-07-20 23:19:47'),
(120, 'Neurology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:47', '2025-07-20 23:19:47'),
(121, 'Cardiology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(122, 'Orthopedics', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(123, 'Pulmonology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(124, 'Dental Care', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(125, 'Medicine', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(126, 'Ambulance', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(127, 'Ophthalmology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(128, 'Neurology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(129, 'Cardiology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(130, 'Orthopedics', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(131, 'Pulmonology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(132, 'Dental Care', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(133, 'Medicine', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(134, 'Ambulance', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(135, 'Ophthalmology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(136, 'Neurology', 'image Cardiology Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor.', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23');

-- --------------------------------------------------------

--
-- Table structure for table `front_settings`
--

CREATE TABLE `front_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `key` varchar(255) NOT NULL,
  `value` text NOT NULL,
  `type` text NOT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `front_settings`
--

INSERT INTO `front_settings` (`id`, `key`, `value`, `type`, `tenant_id`, `created_at`, `updated_at`) VALUES
(1, 'about_us_title', 'About For HMS', '1', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(2, 'about_us_description', 'HMS will teach physicians and nurses from around the world the principles of blood management, as well as how to manage their own blood conservation programs. The hospital was chosen based on the reputation its bloodless program has established in the medical community and because of its nationally recognized results.\n\nWe are a group of creative nerds making awesome stuff for Web and Mobile. We just love to contribute to open source technologies. We always try to build something which helps developers to save their time. so they can spend a bit more time with their friends And family.', '1', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(3, 'about_us_mission', 'We are providing advanced emergency services. We have well-equipped emergency and trauma center with facilities.', '1', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(4, 'about_us_image', 'front-assets/img/default_image.jpg', '1', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(5, 'home_page_experience', '10', '2', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(6, 'home_page_title', 'Find Local Specialists Best Services', '2', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(7, 'home_page_description', 'Our medical clinic provides quality care for the entire family while maintaining a personable atmosphere best services.', '2', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(8, 'home_page_image', 'web_front/images/doctors/doctor.png', '2', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(9, 'terms_conditions', 'terms_conditions', '2', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(10, 'privacy_policy', 'privacy_policy', '2', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(11, 'home_page_certified_doctor_image', 'web_front/images/healthcare-doctor/doctor-1.png', '2', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(12, 'home_page_certified_doctor_text', 'Quality Healthcare', '2', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(13, 'home_page_certified_doctor_title', 'Have Certified and High Quality Doctor For You', '2', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(14, 'home_page_certified_doctor_description', 'Our medical clinic provides quality care for the entire family while maintaining a personable atmosphere best services. Our medical clinic provides quality. Our medical clinic provides quality care for the entire family while maintaining lizam a personable atmosphere best services. Our medical clinic provides.', '2', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(15, 'home_page_box_title', 'Free Consulting', '2', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(16, 'home_page_box_description', 'Proin gravida nibh vel velit auctor aliquet.', '2', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(17, 'home_page_step_1_title', 'Check Doctor Profile', '2', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(18, 'home_page_step_1_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(19, 'home_page_step_2_title', 'Request Consulting', '2', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(20, 'home_page_step_2_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(21, 'home_page_step_3_title', 'Receive Consulting', '2', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(22, 'home_page_step_3_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(23, 'home_page_step_4_title', 'Get Your Solution', '2', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(24, 'home_page_step_4_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(25, 'home_page_certified_box_title', 'Certified Doctor', '2', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(26, 'home_page_certified_box_description', 'Proin gravida nibh vel velit auctor aliquet.', '2', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(27, 'appointment_title', 'Contact Now and Get the Best Doctor Service Today', '3', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(28, 'appointment_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit consequat ipsum nec sagittis.', '3', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(29, 'home_page_experience', '10', '2', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(30, 'home_page_title', 'Find Local Specialists Best Services', '2', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(31, 'home_page_description', 'Our medical clinic provides quality care for the entire family while maintaining a personable atmosphere best services.', '2', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(32, 'home_page_image', 'web_front/images/doctors/doctor.png', '2', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(33, 'terms_conditions', 'terms_conditions', '2', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(34, 'privacy_policy', 'privacy_policy', '2', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(35, 'about_us_title', 'About For HMS', '1', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(36, 'about_us_description', 'HMS will teach physicians and nurses from around the world the principles of blood management, as well as how to manage their own blood conservation programs. The hospital was chosen based on the reputation its bloodless program has established in the medical community and because of its nationally recognized results.\n\nWe are a group of creative nerds making awesome stuff for Web and Mobile. We just love to contribute to open source technologies. We always try to build something which helps developers to save their time. so they can spend a bit more time with their friends And family.', '1', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(37, 'about_us_mission', 'We are providing advanced emergency services. We have well-equipped emergency and trauma center with facilities.', '1', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(38, 'about_us_image', 'front-assets/img/default_image.jpg', '1', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(39, 'appointment_title', 'Contact Now and Get the Best Doctor Service Today', '3', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(40, 'appointment_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit consequat ipsum nec sagittis.', '3', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(41, 'home_page_box_title', 'Free Consulting', '2', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(42, 'home_page_box_description', 'Proin gravida nibh vel velit auctor aliquet.', '2', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(43, 'home_page_step_1_title', 'Check Doctor Profile', '2', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(44, 'home_page_step_1_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(45, 'home_page_step_2_title', 'Request Consulting', '2', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(46, 'home_page_step_2_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(47, 'home_page_step_3_title', 'Receive Consulting', '2', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(48, 'home_page_step_3_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(49, 'home_page_step_4_title', 'Get Your Solution', '2', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(50, 'home_page_step_4_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(51, 'home_page_certified_box_title', 'Certified Doctor', '2', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(52, 'home_page_certified_box_description', 'Proin gravida nibh vel velit auctor aliquet.', '2', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(53, 'home_page_certified_doctor_image', 'web_front/images/healthcare-doctor/doctor-1.png', '2', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(54, 'home_page_certified_doctor_text', 'Quality Healthcare', '2', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(55, 'home_page_certified_doctor_title', 'Have Certified and High Quality Doctor For You', '2', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(56, 'home_page_certified_doctor_description', 'Our medical clinic provides quality care for the entire family while maintaining a personable atmosphere best services. Our medical clinic provides quality. Our medical clinic provides quality care for the entire family while maintaining lizam a personable atmosphere best services. Our medical clinic provides.', '2', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(57, 'home_page_experience', '10', '2', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:02', '2025-06-05 23:11:02'),
(58, 'home_page_title', 'Find Local Specialists Best Services', '2', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:02', '2025-06-05 23:11:02'),
(59, 'home_page_description', 'Our medical clinic provides quality care for the entire family while maintaining a personable atmosphere best services.', '2', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:02', '2025-06-05 23:11:02'),
(60, 'home_page_image', 'web_front/images/doctors/doctor.png', '2', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:02', '2025-06-05 23:11:02'),
(61, 'terms_conditions', 'terms_conditions', '2', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:02', '2025-06-05 23:11:02'),
(62, 'privacy_policy', 'privacy_policy', '2', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:02', '2025-06-05 23:11:02'),
(63, 'about_us_title', 'About For HMS', '1', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:02', '2025-06-05 23:11:02'),
(64, 'about_us_description', 'HMS will teach physicians and nurses from around the world the principles of blood management, as well as how to manage their own blood conservation programs. The hospital was chosen based on the reputation its bloodless program has established in the medical community and because of its nationally recognized results.\n\nWe are a group of creative nerds making awesome stuff for Web and Mobile. We just love to contribute to open source technologies. We always try to build something which helps developers to save their time. so they can spend a bit more time with their friends And family.', '1', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:02', '2025-06-05 23:11:02'),
(65, 'about_us_mission', 'We are providing advanced emergency services. We have well-equipped emergency and trauma center with facilities.', '1', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:02', '2025-06-05 23:11:02'),
(66, 'about_us_image', 'front-assets/img/default_image.jpg', '1', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:02', '2025-06-05 23:11:02'),
(67, 'appointment_title', 'Contact Now and Get the Best Doctor Service Today', '3', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:02', '2025-06-05 23:11:02'),
(68, 'appointment_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit consequat ipsum nec sagittis.', '3', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:02', '2025-06-05 23:11:02'),
(69, 'home_page_box_title', 'Free Consulting', '2', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:02', '2025-06-05 23:11:02'),
(70, 'home_page_box_description', 'Proin gravida nibh vel velit auctor aliquet.', '2', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:02', '2025-06-05 23:11:02'),
(71, 'home_page_step_1_title', 'Check Doctor Profile', '2', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:02', '2025-06-05 23:11:02'),
(72, 'home_page_step_1_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:02', '2025-06-05 23:11:02'),
(73, 'home_page_step_2_title', 'Request Consulting', '2', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:02', '2025-06-05 23:11:02'),
(74, 'home_page_step_2_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:02', '2025-06-05 23:11:02'),
(75, 'home_page_step_3_title', 'Receive Consulting', '2', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:02', '2025-06-05 23:11:02'),
(76, 'home_page_step_3_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:02', '2025-06-05 23:11:02'),
(77, 'home_page_step_4_title', 'Get Your Solution', '2', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:02', '2025-06-05 23:11:02'),
(78, 'home_page_step_4_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:02', '2025-06-05 23:11:02'),
(79, 'home_page_certified_box_title', 'Certified Doctor', '2', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:02', '2025-06-05 23:11:02'),
(80, 'home_page_certified_box_description', 'Proin gravida nibh vel velit auctor aliquet.', '2', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:02', '2025-06-05 23:11:02'),
(81, 'home_page_certified_doctor_image', 'web_front/images/healthcare-doctor/doctor-1.png', '2', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:02', '2025-06-05 23:11:02'),
(82, 'home_page_certified_doctor_text', 'Quality Healthcare', '2', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:02', '2025-06-05 23:11:02'),
(83, 'home_page_certified_doctor_title', 'Have Certified and High Quality Doctor For You', '2', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:02', '2025-06-05 23:11:02'),
(84, 'home_page_certified_doctor_description', 'Our medical clinic provides quality care for the entire family while maintaining a personable atmosphere best services. Our medical clinic provides quality. Our medical clinic provides quality care for the entire family while maintaining lizam a personable atmosphere best services. Our medical clinic provides.', '2', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:02', '2025-06-05 23:11:02'),
(85, 'home_page_experience', '10', '2', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(86, 'home_page_title', 'Find Local Specialists Best Services', '2', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(87, 'home_page_description', 'Our medical clinic provides quality care for the entire family while maintaining a personable atmosphere best services.', '2', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(88, 'home_page_image', 'web_front/images/doctors/doctor.png', '2', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(89, 'terms_conditions', 'terms_conditions', '2', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(90, 'privacy_policy', 'privacy_policy', '2', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(91, 'about_us_title', 'About For HMS', '1', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(92, 'about_us_description', 'HMS will teach physicians and nurses from around the world the principles of blood management, as well as how to manage their own blood conservation programs. The hospital was chosen based on the reputation its bloodless program has established in the medical community and because of its nationally recognized results.\n\nWe are a group of creative nerds making awesome stuff for Web and Mobile. We just love to contribute to open source technologies. We always try to build something which helps developers to save their time. so they can spend a bit more time with their friends And family.', '1', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(93, 'about_us_mission', 'We are providing advanced emergency services. We have well-equipped emergency and trauma center with facilities.', '1', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(94, 'about_us_image', 'front-assets/img/default_image.jpg', '1', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(95, 'appointment_title', 'Contact Now and Get the Best Doctor Service Today', '3', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(96, 'appointment_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit consequat ipsum nec sagittis.', '3', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(97, 'home_page_box_title', 'Free Consulting', '2', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(98, 'home_page_box_description', 'Proin gravida nibh vel velit auctor aliquet.', '2', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(99, 'home_page_step_1_title', 'Check Doctor Profile', '2', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(100, 'home_page_step_1_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(101, 'home_page_step_2_title', 'Request Consulting', '2', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(102, 'home_page_step_2_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(103, 'home_page_step_3_title', 'Receive Consulting', '2', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(104, 'home_page_step_3_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(105, 'home_page_step_4_title', 'Get Your Solution', '2', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:54', '2025-06-05 23:21:54'),
(106, 'home_page_step_4_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:54', '2025-06-05 23:21:54'),
(107, 'home_page_certified_box_title', 'Certified Doctor', '2', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:54', '2025-06-05 23:21:54'),
(108, 'home_page_certified_box_description', 'Proin gravida nibh vel velit auctor aliquet.', '2', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:54', '2025-06-05 23:21:54'),
(109, 'home_page_certified_doctor_image', 'web_front/images/healthcare-doctor/doctor-1.png', '2', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:54', '2025-06-05 23:21:54'),
(110, 'home_page_certified_doctor_text', 'Quality Healthcare', '2', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:54', '2025-06-05 23:21:54'),
(111, 'home_page_certified_doctor_title', 'Have Certified and High Quality Doctor For You', '2', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:54', '2025-06-05 23:21:54'),
(112, 'home_page_certified_doctor_description', 'Our medical clinic provides quality care for the entire family while maintaining a personable atmosphere best services. Our medical clinic provides quality. Our medical clinic provides quality care for the entire family while maintaining lizam a personable atmosphere best services. Our medical clinic provides.', '2', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:54', '2025-06-05 23:21:54'),
(113, 'home_page_experience', '10', '2', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(114, 'home_page_title', 'Find Local Specialists Best Services', '2', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(115, 'home_page_description', 'Our medical clinic provides quality care for the entire family while maintaining a personable atmosphere best services.', '2', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(116, 'home_page_image', 'web_front/images/doctors/doctor.png', '2', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(117, 'terms_conditions', 'terms_conditions', '2', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(118, 'privacy_policy', 'privacy_policy', '2', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(119, 'about_us_title', 'About For HMS', '1', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(120, 'about_us_description', 'HMS will teach physicians and nurses from around the world the principles of blood management, as well as how to manage their own blood conservation programs. The hospital was chosen based on the reputation its bloodless program has established in the medical community and because of its nationally recognized results.\n\nWe are a group of creative nerds making awesome stuff for Web and Mobile. We just love to contribute to open source technologies. We always try to build something which helps developers to save their time. so they can spend a bit more time with their friends And family.', '1', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(121, 'about_us_mission', 'We are providing advanced emergency services. We have well-equipped emergency and trauma center with facilities.', '1', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(122, 'about_us_image', 'front-assets/img/default_image.jpg', '1', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(123, 'appointment_title', 'Contact Now and Get the Best Doctor Service Today', '3', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(124, 'appointment_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit consequat ipsum nec sagittis.', '3', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(125, 'home_page_box_title', 'Free Consulting', '2', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(126, 'home_page_box_description', 'Proin gravida nibh vel velit auctor aliquet.', '2', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(127, 'home_page_step_1_title', 'Check Doctor Profile', '2', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(128, 'home_page_step_1_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(129, 'home_page_step_2_title', 'Request Consulting', '2', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(130, 'home_page_step_2_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(131, 'home_page_step_3_title', 'Receive Consulting', '2', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(132, 'home_page_step_3_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(133, 'home_page_step_4_title', 'Get Your Solution', '2', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(134, 'home_page_step_4_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(135, 'home_page_certified_box_title', 'Certified Doctor', '2', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(136, 'home_page_certified_box_description', 'Proin gravida nibh vel velit auctor aliquet.', '2', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(137, 'home_page_certified_doctor_image', 'web_front/images/healthcare-doctor/doctor-1.png', '2', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(138, 'home_page_certified_doctor_text', 'Quality Healthcare', '2', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(139, 'home_page_certified_doctor_title', 'Have Certified and High Quality Doctor For You', '2', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(140, 'home_page_certified_doctor_description', 'Our medical clinic provides quality care for the entire family while maintaining a personable atmosphere best services. Our medical clinic provides quality. Our medical clinic provides quality care for the entire family while maintaining lizam a personable atmosphere best services. Our medical clinic provides.', '2', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(141, 'home_page_experience', '10', '2', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(142, 'home_page_title', 'Find Local Specialists Best Services', '2', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(143, 'home_page_description', 'Our medical clinic provides quality care for the entire family while maintaining a personable atmosphere best services.', '2', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(144, 'home_page_image', 'web_front/images/doctors/doctor.png', '2', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(145, 'terms_conditions', 'terms_conditions', '2', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(146, 'privacy_policy', 'privacy_policy', '2', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(147, 'about_us_title', 'About For HMS', '1', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(148, 'about_us_description', 'HMS will teach physicians and nurses from around the world the principles of blood management, as well as how to manage their own blood conservation programs. The hospital was chosen based on the reputation its bloodless program has established in the medical community and because of its nationally recognized results.\n\nWe are a group of creative nerds making awesome stuff for Web and Mobile. We just love to contribute to open source technologies. We always try to build something which helps developers to save their time. so they can spend a bit more time with their friends And family.', '1', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(149, 'about_us_mission', 'We are providing advanced emergency services. We have well-equipped emergency and trauma center with facilities.', '1', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(150, 'about_us_image', 'front-assets/img/default_image.jpg', '1', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(151, 'appointment_title', 'Contact Now and Get the Best Doctor Service Today', '3', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(152, 'appointment_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit consequat ipsum nec sagittis.', '3', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(153, 'home_page_box_title', 'Free Consulting', '2', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(154, 'home_page_box_description', 'Proin gravida nibh vel velit auctor aliquet.', '2', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(155, 'home_page_step_1_title', 'Check Doctor Profile', '2', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(156, 'home_page_step_1_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(157, 'home_page_step_2_title', 'Request Consulting', '2', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(158, 'home_page_step_2_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(159, 'home_page_step_3_title', 'Receive Consulting', '2', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(160, 'home_page_step_3_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(161, 'home_page_step_4_title', 'Get Your Solution', '2', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(162, 'home_page_step_4_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(163, 'home_page_certified_box_title', 'Certified Doctor', '2', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(164, 'home_page_certified_box_description', 'Proin gravida nibh vel velit auctor aliquet.', '2', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(165, 'home_page_certified_doctor_image', 'web_front/images/healthcare-doctor/doctor-1.png', '2', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(166, 'home_page_certified_doctor_text', 'Quality Healthcare', '2', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(167, 'home_page_certified_doctor_title', 'Have Certified and High Quality Doctor For You', '2', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(168, 'home_page_certified_doctor_description', 'Our medical clinic provides quality care for the entire family while maintaining a personable atmosphere best services. Our medical clinic provides quality. Our medical clinic provides quality care for the entire family while maintaining lizam a personable atmosphere best services. Our medical clinic provides.', '2', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(169, 'home_page_experience', '10', '2', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(170, 'home_page_title', 'Find Local Specialists Best Services', '2', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(171, 'home_page_description', 'Our medical clinic provides quality care for the entire family while maintaining a personable atmosphere best services.', '2', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(172, 'home_page_image', 'web_front/images/doctors/doctor.png', '2', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(173, 'terms_conditions', 'terms_conditions', '2', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(174, 'privacy_policy', 'privacy_policy', '2', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(175, 'about_us_title', 'About For HMS', '1', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(176, 'about_us_description', 'HMS will teach physicians and nurses from around the world the principles of blood management, as well as how to manage their own blood conservation programs. The hospital was chosen based on the reputation its bloodless program has established in the medical community and because of its nationally recognized results.\n\nWe are a group of creative nerds making awesome stuff for Web and Mobile. We just love to contribute to open source technologies. We always try to build something which helps developers to save their time. so they can spend a bit more time with their friends And family.', '1', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(177, 'about_us_mission', 'We are providing advanced emergency services. We have well-equipped emergency and trauma center with facilities.', '1', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(178, 'about_us_image', 'front-assets/img/default_image.jpg', '1', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(179, 'appointment_title', 'Contact Now and Get the Best Doctor Service Today', '3', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(180, 'appointment_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit consequat ipsum nec sagittis.', '3', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(181, 'home_page_box_title', 'Free Consulting', '2', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(182, 'home_page_box_description', 'Proin gravida nibh vel velit auctor aliquet.', '2', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(183, 'home_page_step_1_title', 'Check Doctor Profile', '2', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(184, 'home_page_step_1_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(185, 'home_page_step_2_title', 'Request Consulting', '2', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(186, 'home_page_step_2_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(187, 'home_page_step_3_title', 'Receive Consulting', '2', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(188, 'home_page_step_3_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(189, 'home_page_step_4_title', 'Get Your Solution', '2', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(190, 'home_page_step_4_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(191, 'home_page_certified_box_title', 'Certified Doctor', '2', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(192, 'home_page_certified_box_description', 'Proin gravida nibh vel velit auctor aliquet.', '2', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(193, 'home_page_certified_doctor_image', 'web_front/images/healthcare-doctor/doctor-1.png', '2', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(194, 'home_page_certified_doctor_text', 'Quality Healthcare', '2', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(195, 'home_page_certified_doctor_title', 'Have Certified and High Quality Doctor For You', '2', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(196, 'home_page_certified_doctor_description', 'Our medical clinic provides quality care for the entire family while maintaining a personable atmosphere best services. Our medical clinic provides quality. Our medical clinic provides quality care for the entire family while maintaining lizam a personable atmosphere best services. Our medical clinic provides.', '2', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(197, 'home_page_experience', '10', '2', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(198, 'home_page_title', 'Find Local Specialists Best Services', '2', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(199, 'home_page_description', 'Our medical clinic provides quality care for the entire family while maintaining a personable atmosphere best services.', '2', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(200, 'home_page_image', 'web_front/images/doctors/doctor.png', '2', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(201, 'terms_conditions', 'terms_conditions', '2', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(202, 'privacy_policy', 'privacy_policy', '2', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(203, 'about_us_title', 'About For HMS', '1', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(204, 'about_us_description', 'HMS will teach physicians and nurses from around the world the principles of blood management, as well as how to manage their own blood conservation programs. The hospital was chosen based on the reputation its bloodless program has established in the medical community and because of its nationally recognized results.\n\nWe are a group of creative nerds making awesome stuff for Web and Mobile. We just love to contribute to open source technologies. We always try to build something which helps developers to save their time. so they can spend a bit more time with their friends And family.', '1', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(205, 'about_us_mission', 'We are providing advanced emergency services. We have well-equipped emergency and trauma center with facilities.', '1', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(206, 'about_us_image', 'front-assets/img/default_image.jpg', '1', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(207, 'appointment_title', 'Contact Now and Get the Best Doctor Service Today', '3', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(208, 'appointment_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit consequat ipsum nec sagittis.', '3', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(209, 'home_page_box_title', 'Free Consulting', '2', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(210, 'home_page_box_description', 'Proin gravida nibh vel velit auctor aliquet.', '2', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(211, 'home_page_step_1_title', 'Check Doctor Profile', '2', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(212, 'home_page_step_1_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(213, 'home_page_step_2_title', 'Request Consulting', '2', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(214, 'home_page_step_2_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(215, 'home_page_step_3_title', 'Receive Consulting', '2', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(216, 'home_page_step_3_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(217, 'home_page_step_4_title', 'Get Your Solution', '2', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(218, 'home_page_step_4_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(219, 'home_page_certified_box_title', 'Certified Doctor', '2', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(220, 'home_page_certified_box_description', 'Proin gravida nibh vel velit auctor aliquet.', '2', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(221, 'home_page_certified_doctor_image', 'web_front/images/healthcare-doctor/doctor-1.png', '2', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(222, 'home_page_certified_doctor_text', 'Quality Healthcare', '2', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(223, 'home_page_certified_doctor_title', 'Have Certified and High Quality Doctor For You', '2', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(224, 'home_page_certified_doctor_description', 'Our medical clinic provides quality care for the entire family while maintaining a personable atmosphere best services. Our medical clinic provides quality. Our medical clinic provides quality care for the entire family while maintaining lizam a personable atmosphere best services. Our medical clinic provides.', '2', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(225, 'home_page_experience', '10', '2', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(226, 'home_page_title', 'Find Local Specialists Best Services', '2', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(227, 'home_page_description', 'Our medical clinic provides quality care for the entire family while maintaining a personable atmosphere best services.', '2', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(228, 'home_page_image', 'web_front/images/doctors/doctor.png', '2', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(229, 'terms_conditions', 'terms_conditions', '2', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(230, 'privacy_policy', 'privacy_policy', '2', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(231, 'about_us_title', 'About For HMS', '1', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(232, 'about_us_description', 'HMS will teach physicians and nurses from around the world the principles of blood management, as well as how to manage their own blood conservation programs. The hospital was chosen based on the reputation its bloodless program has established in the medical community and because of its nationally recognized results.\n\nWe are a group of creative nerds making awesome stuff for Web and Mobile. We just love to contribute to open source technologies. We always try to build something which helps developers to save their time. so they can spend a bit more time with their friends And family.', '1', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(233, 'about_us_mission', 'We are providing advanced emergency services. We have well-equipped emergency and trauma center with facilities.', '1', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(234, 'about_us_image', 'front-assets/img/default_image.jpg', '1', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(235, 'appointment_title', 'Contact Now and Get the Best Doctor Service Today', '3', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(236, 'appointment_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit consequat ipsum nec sagittis.', '3', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(237, 'home_page_box_title', 'Free Consulting', '2', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(238, 'home_page_box_description', 'Proin gravida nibh vel velit auctor aliquet.', '2', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(239, 'home_page_step_1_title', 'Check Doctor Profile', '2', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(240, 'home_page_step_1_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(241, 'home_page_step_2_title', 'Request Consulting', '2', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(242, 'home_page_step_2_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(243, 'home_page_step_3_title', 'Receive Consulting', '2', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(244, 'home_page_step_3_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(245, 'home_page_step_4_title', 'Get Your Solution', '2', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(246, 'home_page_step_4_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(247, 'home_page_certified_box_title', 'Certified Doctor', '2', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(248, 'home_page_certified_box_description', 'Proin gravida nibh vel velit auctor aliquet.', '2', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(249, 'home_page_certified_doctor_image', 'web_front/images/healthcare-doctor/doctor-1.png', '2', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20');
INSERT INTO `front_settings` (`id`, `key`, `value`, `type`, `tenant_id`, `created_at`, `updated_at`) VALUES
(250, 'home_page_certified_doctor_text', 'Quality Healthcare', '2', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(251, 'home_page_certified_doctor_title', 'Have Certified and High Quality Doctor For You', '2', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(252, 'home_page_certified_doctor_description', 'Our medical clinic provides quality care for the entire family while maintaining a personable atmosphere best services. Our medical clinic provides quality. Our medical clinic provides quality care for the entire family while maintaining lizam a personable atmosphere best services. Our medical clinic provides.', '2', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(253, 'home_page_experience', '10', '2', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(254, 'home_page_title', 'Find Local Specialists Best Services', '2', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(255, 'home_page_description', 'Our medical clinic provides quality care for the entire family while maintaining a personable atmosphere best services.', '2', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(256, 'home_page_image', 'web_front/images/doctors/doctor.png', '2', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(257, 'terms_conditions', 'terms_conditions', '2', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(258, 'privacy_policy', 'privacy_policy', '2', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(259, 'about_us_title', 'About For HMS', '1', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(260, 'about_us_description', 'HMS will teach physicians and nurses from around the world the principles of blood management, as well as how to manage their own blood conservation programs. The hospital was chosen based on the reputation its bloodless program has established in the medical community and because of its nationally recognized results.\n\nWe are a group of creative nerds making awesome stuff for Web and Mobile. We just love to contribute to open source technologies. We always try to build something which helps developers to save their time. so they can spend a bit more time with their friends And family.', '1', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(261, 'about_us_mission', 'We are providing advanced emergency services. We have well-equipped emergency and trauma center with facilities.', '1', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(262, 'about_us_image', 'front-assets/img/default_image.jpg', '1', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(263, 'appointment_title', 'Contact Now and Get the Best Doctor Service Today', '3', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(264, 'appointment_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit consequat ipsum nec sagittis.', '3', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(265, 'home_page_box_title', 'Free Consulting', '2', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(266, 'home_page_box_description', 'Proin gravida nibh vel velit auctor aliquet.', '2', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(267, 'home_page_step_1_title', 'Check Doctor Profile', '2', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(268, 'home_page_step_1_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(269, 'home_page_step_2_title', 'Request Consulting', '2', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(270, 'home_page_step_2_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(271, 'home_page_step_3_title', 'Receive Consulting', '2', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(272, 'home_page_step_3_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(273, 'home_page_step_4_title', 'Get Your Solution', '2', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(274, 'home_page_step_4_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(275, 'home_page_certified_box_title', 'Certified Doctor', '2', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(276, 'home_page_certified_box_description', 'Proin gravida nibh vel velit auctor aliquet.', '2', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(277, 'home_page_certified_doctor_image', 'web_front/images/healthcare-doctor/doctor-1.png', '2', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(278, 'home_page_certified_doctor_text', 'Quality Healthcare', '2', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(279, 'home_page_certified_doctor_title', 'Have Certified and High Quality Doctor For You', '2', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(280, 'home_page_certified_doctor_description', 'Our medical clinic provides quality care for the entire family while maintaining a personable atmosphere best services. Our medical clinic provides quality. Our medical clinic provides quality care for the entire family while maintaining lizam a personable atmosphere best services. Our medical clinic provides.', '2', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(281, 'home_page_experience', '10', '2', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(282, 'home_page_title', 'Find Local Specialists Best Services', '2', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(283, 'home_page_description', 'Our medical clinic provides quality care for the entire family while maintaining a personable atmosphere best services.', '2', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(284, 'home_page_image', 'web_front/images/doctors/doctor.png', '2', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(285, 'terms_conditions', 'terms_conditions', '2', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(286, 'privacy_policy', 'privacy_policy', '2', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(287, 'about_us_title', 'About For HMS', '1', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(288, 'about_us_description', 'HMS will teach physicians and nurses from around the world the principles of blood management, as well as how to manage their own blood conservation programs. The hospital was chosen based on the reputation its bloodless program has established in the medical community and because of its nationally recognized results.\n\nWe are a group of creative nerds making awesome stuff for Web and Mobile. We just love to contribute to open source technologies. We always try to build something which helps developers to save their time. so they can spend a bit more time with their friends And family.', '1', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(289, 'about_us_mission', 'We are providing advanced emergency services. We have well-equipped emergency and trauma center with facilities.', '1', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(290, 'about_us_image', 'front-assets/img/default_image.jpg', '1', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(291, 'appointment_title', 'Contact Now and Get the Best Doctor Service Today', '3', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(292, 'appointment_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit consequat ipsum nec sagittis.', '3', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(293, 'home_page_box_title', 'Free Consulting', '2', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(294, 'home_page_box_description', 'Proin gravida nibh vel velit auctor aliquet.', '2', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(295, 'home_page_step_1_title', 'Check Doctor Profile', '2', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(296, 'home_page_step_1_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(297, 'home_page_step_2_title', 'Request Consulting', '2', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(298, 'home_page_step_2_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(299, 'home_page_step_3_title', 'Receive Consulting', '2', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(300, 'home_page_step_3_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(301, 'home_page_step_4_title', 'Get Your Solution', '2', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(302, 'home_page_step_4_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(303, 'home_page_certified_box_title', 'Certified Doctor', '2', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(304, 'home_page_certified_box_description', 'Proin gravida nibh vel velit auctor aliquet.', '2', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(305, 'home_page_certified_doctor_image', 'web_front/images/healthcare-doctor/doctor-1.png', '2', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(306, 'home_page_certified_doctor_text', 'Quality Healthcare', '2', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(307, 'home_page_certified_doctor_title', 'Have Certified and High Quality Doctor For You', '2', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(308, 'home_page_certified_doctor_description', 'Our medical clinic provides quality care for the entire family while maintaining a personable atmosphere best services. Our medical clinic provides quality. Our medical clinic provides quality care for the entire family while maintaining lizam a personable atmosphere best services. Our medical clinic provides.', '2', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(309, 'home_page_experience', '10', '2', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(310, 'home_page_title', 'Find Local Specialists Best Services', '2', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(311, 'home_page_description', 'Our medical clinic provides quality care for the entire family while maintaining a personable atmosphere best services.', '2', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(312, 'home_page_image', 'web_front/images/doctors/doctor.png', '2', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(313, 'terms_conditions', 'terms_conditions', '2', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(314, 'privacy_policy', 'privacy_policy', '2', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(315, 'about_us_title', 'About For HMS', '1', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(316, 'about_us_description', 'HMS will teach physicians and nurses from around the world the principles of blood management, as well as how to manage their own blood conservation programs. The hospital was chosen based on the reputation its bloodless program has established in the medical community and because of its nationally recognized results.\n\nWe are a group of creative nerds making awesome stuff for Web and Mobile. We just love to contribute to open source technologies. We always try to build something which helps developers to save their time. so they can spend a bit more time with their friends And family.', '1', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(317, 'about_us_mission', 'We are providing advanced emergency services. We have well-equipped emergency and trauma center with facilities.', '1', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(318, 'about_us_image', 'front-assets/img/default_image.jpg', '1', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(319, 'appointment_title', 'Contact Now and Get the Best Doctor Service Today', '3', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(320, 'appointment_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit consequat ipsum nec sagittis.', '3', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(321, 'home_page_box_title', 'Free Consulting', '2', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(322, 'home_page_box_description', 'Proin gravida nibh vel velit auctor aliquet.', '2', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(323, 'home_page_step_1_title', 'Check Doctor Profile', '2', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(324, 'home_page_step_1_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(325, 'home_page_step_2_title', 'Request Consulting', '2', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(326, 'home_page_step_2_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(327, 'home_page_step_3_title', 'Receive Consulting', '2', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(328, 'home_page_step_3_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(329, 'home_page_step_4_title', 'Get Your Solution', '2', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(330, 'home_page_step_4_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(331, 'home_page_certified_box_title', 'Certified Doctor', '2', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(332, 'home_page_certified_box_description', 'Proin gravida nibh vel velit auctor aliquet.', '2', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(333, 'home_page_certified_doctor_image', 'web_front/images/healthcare-doctor/doctor-1.png', '2', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(334, 'home_page_certified_doctor_text', 'Quality Healthcare', '2', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(335, 'home_page_certified_doctor_title', 'Have Certified and High Quality Doctor For You', '2', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(336, 'home_page_certified_doctor_description', 'Our medical clinic provides quality care for the entire family while maintaining a personable atmosphere best services. Our medical clinic provides quality. Our medical clinic provides quality care for the entire family while maintaining lizam a personable atmosphere best services. Our medical clinic provides.', '2', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(337, 'home_page_experience', '10', '2', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(338, 'home_page_title', 'Find Local Specialists Best Services', '2', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(339, 'home_page_description', 'Our medical clinic provides quality care for the entire family while maintaining a personable atmosphere best services.', '2', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(340, 'home_page_image', 'web_front/images/doctors/doctor.png', '2', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(341, 'terms_conditions', 'terms_conditions', '2', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(342, 'privacy_policy', 'privacy_policy', '2', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(343, 'about_us_title', 'About For HMS', '1', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(344, 'about_us_description', 'HMS will teach physicians and nurses from around the world the principles of blood management, as well as how to manage their own blood conservation programs. The hospital was chosen based on the reputation its bloodless program has established in the medical community and because of its nationally recognized results.\n\nWe are a group of creative nerds making awesome stuff for Web and Mobile. We just love to contribute to open source technologies. We always try to build something which helps developers to save their time. so they can spend a bit more time with their friends And family.', '1', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(345, 'about_us_mission', 'We are providing advanced emergency services. We have well-equipped emergency and trauma center with facilities.', '1', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(346, 'about_us_image', 'front-assets/img/default_image.jpg', '1', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(347, 'appointment_title', 'Contact Now and Get the Best Doctor Service Today', '3', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(348, 'appointment_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit consequat ipsum nec sagittis.', '3', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(349, 'home_page_box_title', 'Free Consulting', '2', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(350, 'home_page_box_description', 'Proin gravida nibh vel velit auctor aliquet.', '2', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(351, 'home_page_step_1_title', 'Check Doctor Profile', '2', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(352, 'home_page_step_1_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(353, 'home_page_step_2_title', 'Request Consulting', '2', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(354, 'home_page_step_2_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(355, 'home_page_step_3_title', 'Receive Consulting', '2', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(356, 'home_page_step_3_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(357, 'home_page_step_4_title', 'Get Your Solution', '2', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(358, 'home_page_step_4_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(359, 'home_page_certified_box_title', 'Certified Doctor', '2', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(360, 'home_page_certified_box_description', 'Proin gravida nibh vel velit auctor aliquet.', '2', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(361, 'home_page_certified_doctor_image', 'web_front/images/healthcare-doctor/doctor-1.png', '2', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(362, 'home_page_certified_doctor_text', 'Quality Healthcare', '2', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(363, 'home_page_certified_doctor_title', 'Have Certified and High Quality Doctor For You', '2', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(364, 'home_page_certified_doctor_description', 'Our medical clinic provides quality care for the entire family while maintaining a personable atmosphere best services. Our medical clinic provides quality. Our medical clinic provides quality care for the entire family while maintaining lizam a personable atmosphere best services. Our medical clinic provides.', '2', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(365, 'home_page_experience', '10', '2', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(366, 'home_page_title', 'Find Local Specialists Best Services', '2', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(367, 'home_page_description', 'Our medical clinic provides quality care for the entire family while maintaining a personable atmosphere best services.', '2', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(368, 'home_page_image', 'web_front/images/doctors/doctor.png', '2', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(369, 'terms_conditions', 'terms_conditions', '2', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(370, 'privacy_policy', 'privacy_policy', '2', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(371, 'about_us_title', 'About For HMS', '1', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(372, 'about_us_description', 'HMS will teach physicians and nurses from around the world the principles of blood management, as well as how to manage their own blood conservation programs. The hospital was chosen based on the reputation its bloodless program has established in the medical community and because of its nationally recognized results.\n\nWe are a group of creative nerds making awesome stuff for Web and Mobile. We just love to contribute to open source technologies. We always try to build something which helps developers to save their time. so they can spend a bit more time with their friends And family.', '1', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(373, 'about_us_mission', 'We are providing advanced emergency services. We have well-equipped emergency and trauma center with facilities.', '1', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(374, 'about_us_image', 'front-assets/img/default_image.jpg', '1', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(375, 'appointment_title', 'Contact Now and Get the Best Doctor Service Today', '3', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(376, 'appointment_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit consequat ipsum nec sagittis.', '3', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(377, 'home_page_box_title', 'Free Consulting', '2', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(378, 'home_page_box_description', 'Proin gravida nibh vel velit auctor aliquet.', '2', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(379, 'home_page_step_1_title', 'Check Doctor Profile', '2', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(380, 'home_page_step_1_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(381, 'home_page_step_2_title', 'Request Consulting', '2', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(382, 'home_page_step_2_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(383, 'home_page_step_3_title', 'Receive Consulting', '2', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(384, 'home_page_step_3_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(385, 'home_page_step_4_title', 'Get Your Solution', '2', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(386, 'home_page_step_4_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(387, 'home_page_certified_box_title', 'Certified Doctor', '2', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(388, 'home_page_certified_box_description', 'Proin gravida nibh vel velit auctor aliquet.', '2', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(389, 'home_page_certified_doctor_image', 'web_front/images/healthcare-doctor/doctor-1.png', '2', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(390, 'home_page_certified_doctor_text', 'Quality Healthcare', '2', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(391, 'home_page_certified_doctor_title', 'Have Certified and High Quality Doctor For You', '2', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(392, 'home_page_certified_doctor_description', 'Our medical clinic provides quality care for the entire family while maintaining a personable atmosphere best services. Our medical clinic provides quality. Our medical clinic provides quality care for the entire family while maintaining lizam a personable atmosphere best services. Our medical clinic provides.', '2', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(393, 'home_page_experience', '10', '2', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(394, 'home_page_title', 'Find Local Specialists Best Services', '2', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(395, 'home_page_description', 'Our medical clinic provides quality care for the entire family while maintaining a personable atmosphere best services.', '2', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(396, 'home_page_image', 'web_front/images/doctors/doctor.png', '2', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(397, 'terms_conditions', 'terms_conditions', '2', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(398, 'privacy_policy', 'privacy_policy', '2', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(399, 'about_us_title', 'About For HMS', '1', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(400, 'about_us_description', 'HMS will teach physicians and nurses from around the world the principles of blood management, as well as how to manage their own blood conservation programs. The hospital was chosen based on the reputation its bloodless program has established in the medical community and because of its nationally recognized results.\n\nWe are a group of creative nerds making awesome stuff for Web and Mobile. We just love to contribute to open source technologies. We always try to build something which helps developers to save their time. so they can spend a bit more time with their friends And family.', '1', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(401, 'about_us_mission', 'We are providing advanced emergency services. We have well-equipped emergency and trauma center with facilities.', '1', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(402, 'about_us_image', 'front-assets/img/default_image.jpg', '1', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(403, 'appointment_title', 'Contact Now and Get the Best Doctor Service Today', '3', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(404, 'appointment_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit consequat ipsum nec sagittis.', '3', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(405, 'home_page_box_title', 'Free Consulting', '2', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(406, 'home_page_box_description', 'Proin gravida nibh vel velit auctor aliquet.', '2', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(407, 'home_page_step_1_title', 'Check Doctor Profile', '2', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(408, 'home_page_step_1_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(409, 'home_page_step_2_title', 'Request Consulting', '2', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(410, 'home_page_step_2_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(411, 'home_page_step_3_title', 'Receive Consulting', '2', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(412, 'home_page_step_3_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(413, 'home_page_step_4_title', 'Get Your Solution', '2', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(414, 'home_page_step_4_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(415, 'home_page_certified_box_title', 'Certified Doctor', '2', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(416, 'home_page_certified_box_description', 'Proin gravida nibh vel velit auctor aliquet.', '2', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(417, 'home_page_certified_doctor_image', 'web_front/images/healthcare-doctor/doctor-1.png', '2', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(418, 'home_page_certified_doctor_text', 'Quality Healthcare', '2', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(419, 'home_page_certified_doctor_title', 'Have Certified and High Quality Doctor For You', '2', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(420, 'home_page_certified_doctor_description', 'Our medical clinic provides quality care for the entire family while maintaining a personable atmosphere best services. Our medical clinic provides quality. Our medical clinic provides quality care for the entire family while maintaining lizam a personable atmosphere best services. Our medical clinic provides.', '2', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(421, 'home_page_experience', '10', '2', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(422, 'home_page_title', 'Find Local Specialists Best Services', '2', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(423, 'home_page_description', 'Our medical clinic provides quality care for the entire family while maintaining a personable atmosphere best services.', '2', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(424, 'home_page_image', 'web_front/images/doctors/doctor.png', '2', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(425, 'terms_conditions', 'terms_conditions', '2', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(426, 'privacy_policy', 'privacy_policy', '2', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(427, 'about_us_title', 'About For HMS', '1', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(428, 'about_us_description', 'HMS will teach physicians and nurses from around the world the principles of blood management, as well as how to manage their own blood conservation programs. The hospital was chosen based on the reputation its bloodless program has established in the medical community and because of its nationally recognized results.\n\nWe are a group of creative nerds making awesome stuff for Web and Mobile. We just love to contribute to open source technologies. We always try to build something which helps developers to save their time. so they can spend a bit more time with their friends And family.', '1', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(429, 'about_us_mission', 'We are providing advanced emergency services. We have well-equipped emergency and trauma center with facilities.', '1', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(430, 'about_us_image', 'front-assets/img/default_image.jpg', '1', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(431, 'appointment_title', 'Contact Now and Get the Best Doctor Service Today', '3', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(432, 'appointment_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit consequat ipsum nec sagittis.', '3', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(433, 'home_page_box_title', 'Free Consulting', '2', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(434, 'home_page_box_description', 'Proin gravida nibh vel velit auctor aliquet.', '2', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(435, 'home_page_step_1_title', 'Check Doctor Profile', '2', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(436, 'home_page_step_1_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(437, 'home_page_step_2_title', 'Request Consulting', '2', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(438, 'home_page_step_2_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(439, 'home_page_step_3_title', 'Receive Consulting', '2', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(440, 'home_page_step_3_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(441, 'home_page_step_4_title', 'Get Your Solution', '2', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(442, 'home_page_step_4_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(443, 'home_page_certified_box_title', 'Certified Doctor', '2', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(444, 'home_page_certified_box_description', 'Proin gravida nibh vel velit auctor aliquet.', '2', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(445, 'home_page_certified_doctor_image', 'web_front/images/healthcare-doctor/doctor-1.png', '2', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(446, 'home_page_certified_doctor_text', 'Quality Healthcare', '2', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(447, 'home_page_certified_doctor_title', 'Have Certified and High Quality Doctor For You', '2', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(448, 'home_page_certified_doctor_description', 'Our medical clinic provides quality care for the entire family while maintaining a personable atmosphere best services. Our medical clinic provides quality. Our medical clinic provides quality care for the entire family while maintaining lizam a personable atmosphere best services. Our medical clinic provides.', '2', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(449, 'home_page_experience', '10', '2', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(450, 'home_page_title', 'Find Local Specialists Best Services', '2', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(451, 'home_page_description', 'Our medical clinic provides quality care for the entire family while maintaining a personable atmosphere best services.', '2', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(452, 'home_page_image', 'web_front/images/doctors/doctor.png', '2', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(453, 'terms_conditions', 'terms_conditions', '2', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(454, 'privacy_policy', 'privacy_policy', '2', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(455, 'about_us_title', 'About For HMS', '1', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(456, 'about_us_description', 'HMS will teach physicians and nurses from around the world the principles of blood management, as well as how to manage their own blood conservation programs. The hospital was chosen based on the reputation its bloodless program has established in the medical community and because of its nationally recognized results.\n\nWe are a group of creative nerds making awesome stuff for Web and Mobile. We just love to contribute to open source technologies. We always try to build something which helps developers to save their time. so they can spend a bit more time with their friends And family.', '1', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(457, 'about_us_mission', 'We are providing advanced emergency services. We have well-equipped emergency and trauma center with facilities.', '1', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(458, 'about_us_image', 'front-assets/img/default_image.jpg', '1', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(459, 'appointment_title', 'Contact Now and Get the Best Doctor Service Today', '3', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(460, 'appointment_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit consequat ipsum nec sagittis.', '3', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(461, 'home_page_box_title', 'Free Consulting', '2', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(462, 'home_page_box_description', 'Proin gravida nibh vel velit auctor aliquet.', '2', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(463, 'home_page_step_1_title', 'Check Doctor Profile', '2', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(464, 'home_page_step_1_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(465, 'home_page_step_2_title', 'Request Consulting', '2', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(466, 'home_page_step_2_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(467, 'home_page_step_3_title', 'Receive Consulting', '2', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(468, 'home_page_step_3_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(469, 'home_page_step_4_title', 'Get Your Solution', '2', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(470, 'home_page_step_4_description', 'Proin gravida nibh vel velit auctor aliquet. Aenean sollicitudin lorem quis bibendum auctor nisi elit.', '2', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(471, 'home_page_certified_box_title', 'Certified Doctor', '2', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(472, 'home_page_certified_box_description', 'Proin gravida nibh vel velit auctor aliquet.', '2', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(473, 'home_page_certified_doctor_image', 'web_front/images/healthcare-doctor/doctor-1.png', '2', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(474, 'home_page_certified_doctor_text', 'Quality Healthcare', '2', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(475, 'home_page_certified_doctor_title', 'Have Certified and High Quality Doctor For You', '2', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(476, 'home_page_certified_doctor_description', 'Our medical clinic provides quality care for the entire family while maintaining a personable atmosphere best services. Our medical clinic provides quality. Our medical clinic provides quality care for the entire family while maintaining lizam a personable atmosphere best services. Our medical clinic provides.', '2', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23');

-- --------------------------------------------------------

--
-- Table structure for table `google_calendar_integrations`
--

CREATE TABLE `google_calendar_integrations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `access_token` text NOT NULL,
  `meta` text NOT NULL,
  `last_used_at` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `google_calendar_lists`
--

CREATE TABLE `google_calendar_lists` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `calendar_name` varchar(255) NOT NULL,
  `google_calendar_id` varchar(255) NOT NULL,
  `meta` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `hospital_schedules`
--

CREATE TABLE `hospital_schedules` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `day_of_week` varchar(255) NOT NULL,
  `start_time` varchar(255) NOT NULL,
  `end_time` varchar(255) NOT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `hospital_schedules`
--

INSERT INTO `hospital_schedules` (`id`, `day_of_week`, `start_time`, `end_time`, `tenant_id`, `created_at`, `updated_at`) VALUES
(1, '1', '00:00', '23:45', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:26:43', '2025-06-23 10:26:43'),
(2, '2', '00:00', '23:45', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:26:43', '2025-06-23 10:26:43'),
(3, '3', '00:00', '23:45', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:26:43', '2025-06-23 10:26:43');

-- --------------------------------------------------------

--
-- Table structure for table `hospital_type`
--

CREATE TABLE `hospital_type` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `hospital_type`
--

INSERT INTO `hospital_type` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Government Funded', '2025-06-04 11:02:10', '2025-06-04 11:02:10'),
(2, 'Private', '2025-06-04 11:02:36', '2025-06-04 11:02:36');

-- --------------------------------------------------------

--
-- Table structure for table `Immunisation`
--

CREATE TABLE `Immunisation` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `manufactured_by` varchar(255) NOT NULL,
  `brand` varchar(255) NOT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `Immunization`
--

CREATE TABLE `Immunization` (
  `id` int(10) UNSIGNED NOT NULL,
  `patient_id` int(10) UNSIGNED NOT NULL,
  `vaccination_id` int(10) UNSIGNED NOT NULL,
  `vaccination_serial_number` varchar(255) DEFAULT NULL,
  `dose_number` varchar(255) NOT NULL,
  `dose_given_date` datetime NOT NULL,
  `description` text DEFAULT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `incomes`
--

CREATE TABLE `incomes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `income_head` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `invoice_number` varchar(255) DEFAULT NULL,
  `date` datetime NOT NULL,
  `amount` double NOT NULL,
  `description` text DEFAULT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `incomes`
--

INSERT INTO `incomes` (`id`, `income_head`, `name`, `invoice_number`, `date`, `amount`, `description`, `tenant_id`, `created_at`, `updated_at`) VALUES
(1, 1, 'pawan', 'RMC12345', '2001-04-15 00:00:00', 58898, NULL, '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-23 23:54:30', '2025-07-23 23:54:30');

-- --------------------------------------------------------

--
-- Table structure for table `insurances`
--

CREATE TABLE `insurances` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(160) NOT NULL,
  `service_tax` double NOT NULL,
  `discount` double DEFAULT NULL,
  `remark` text DEFAULT NULL,
  `insurance_no` varchar(255) NOT NULL,
  `insurance_code` varchar(255) NOT NULL,
  `hospital_rate` double NOT NULL,
  `total` double NOT NULL,
  `status` tinyint(1) NOT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `insurance_diseases`
--

CREATE TABLE `insurance_diseases` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `insurance_id` int(10) UNSIGNED NOT NULL,
  `disease_name` varchar(255) NOT NULL,
  `disease_charge` double NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `investigation_reports`
--

CREATE TABLE `investigation_reports` (
  `id` int(10) UNSIGNED NOT NULL,
  `patient_id` int(10) UNSIGNED NOT NULL,
  `date` datetime NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `doctor_id` bigint(20) UNSIGNED NOT NULL,
  `status` int(11) NOT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `invoices`
--

CREATE TABLE `invoices` (
  `id` int(10) UNSIGNED NOT NULL,
  `invoice_id` varchar(255) NOT NULL,
  `patient_id` int(10) UNSIGNED NOT NULL,
  `invoice_date` date NOT NULL,
  `amount` double NOT NULL DEFAULT 0,
  `discount` double NOT NULL DEFAULT 0,
  `status` tinyint(1) NOT NULL DEFAULT 0,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `invoices`
--

INSERT INTO `invoices` (`id`, `invoice_id`, `patient_id`, `invoice_date`, `amount`, `discount`, `status`, `tenant_id`, `created_at`, `updated_at`) VALUES
(1, '49TLQJ', 8, '2025-07-05', 400000, 2, 0, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-25 11:15:30', '2025-07-25 11:15:30');

-- --------------------------------------------------------

--
-- Table structure for table `invoice_items`
--

CREATE TABLE `invoice_items` (
  `id` int(10) UNSIGNED NOT NULL,
  `account_id` int(10) UNSIGNED NOT NULL,
  `invoice_id` int(10) UNSIGNED NOT NULL,
  `description` text NOT NULL,
  `quantity` int(11) NOT NULL,
  `price` double NOT NULL,
  `total` double NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `invoice_items`
--

INSERT INTO `invoice_items` (`id`, `account_id`, `invoice_id`, `description`, `quantity`, `price`, `total`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'Good ', 2, 200000, 400000, '2025-07-25 11:15:30', '2025-07-25 11:15:30');

-- --------------------------------------------------------

--
-- Table structure for table `ipd_bills`
--

CREATE TABLE `ipd_bills` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `ipd_patient_department_id` int(10) UNSIGNED NOT NULL,
  `total_charges` double NOT NULL,
  `total_payments` double NOT NULL,
  `gross_total` double NOT NULL,
  `discount_in_percentage` int(11) NOT NULL,
  `tax_in_percentage` int(11) NOT NULL,
  `other_charges` double NOT NULL,
  `net_payable_amount` double NOT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ipd_charges`
--

CREATE TABLE `ipd_charges` (
  `id` int(10) UNSIGNED NOT NULL,
  `ipd_patient_department_id` int(10) UNSIGNED NOT NULL,
  `date` date NOT NULL,
  `charge_type_id` int(11) NOT NULL,
  `charge_category_id` int(10) UNSIGNED NOT NULL,
  `charge_id` int(10) UNSIGNED NOT NULL,
  `standard_charge` double DEFAULT NULL,
  `applied_charge` double NOT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ipd_consultant_registers`
--

CREATE TABLE `ipd_consultant_registers` (
  `id` int(10) UNSIGNED NOT NULL,
  `ipd_patient_department_id` int(10) UNSIGNED NOT NULL,
  `applied_date` datetime NOT NULL,
  `doctor_id` bigint(20) UNSIGNED NOT NULL,
  `instruction` text NOT NULL,
  `instruction_date` date NOT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ipd_diagnoses`
--

CREATE TABLE `ipd_diagnoses` (
  `id` int(10) UNSIGNED NOT NULL,
  `ipd_patient_department_id` int(10) UNSIGNED NOT NULL,
  `report_type` varchar(255) NOT NULL,
  `report_date` datetime NOT NULL,
  `description` text DEFAULT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ipd_patient_departments`
--

CREATE TABLE `ipd_patient_departments` (
  `id` int(10) UNSIGNED NOT NULL,
  `patient_id` int(10) UNSIGNED NOT NULL,
  `ipd_number` varchar(255) NOT NULL,
  `height` varchar(255) DEFAULT NULL,
  `weight` varchar(255) DEFAULT NULL,
  `bp` varchar(255) DEFAULT NULL,
  `symptoms` text DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `admission_date` datetime NOT NULL,
  `is_discharge` tinyint(1) DEFAULT 0,
  `case_id` int(10) UNSIGNED NOT NULL,
  `is_old_patient` tinyint(1) DEFAULT 0,
  `doctor_id` bigint(20) UNSIGNED DEFAULT NULL,
  `bed_type_id` int(10) UNSIGNED DEFAULT NULL,
  `bed_id` int(10) UNSIGNED NOT NULL,
  `custom_field` longtext DEFAULT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `bill_status` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `ipd_patient_departments`
--

INSERT INTO `ipd_patient_departments` (`id`, `patient_id`, `ipd_number`, `height`, `weight`, `bp`, `symptoms`, `notes`, `admission_date`, `is_discharge`, `case_id`, `is_old_patient`, `doctor_id`, `bed_type_id`, `bed_id`, `custom_field`, `tenant_id`, `created_at`, `updated_at`, `bill_status`) VALUES
(1, 8, 'GOKHBOFQ', NULL, NULL, NULL, NULL, NULL, '2025-07-23 15:51:00', 0, 1, 1, 3, 1, 4, NULL, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-23 22:51:24', '2025-07-23 22:51:24', 0);

-- --------------------------------------------------------

--
-- Table structure for table `ipd_payments`
--

CREATE TABLE `ipd_payments` (
  `id` int(10) UNSIGNED NOT NULL,
  `ipd_patient_department_id` int(10) UNSIGNED NOT NULL,
  `amount` double NOT NULL,
  `date` date NOT NULL,
  `payment_mode` tinyint(4) NOT NULL,
  `notes` text DEFAULT NULL,
  `transaction_id` int(11) DEFAULT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ipd_prescriptions`
--

CREATE TABLE `ipd_prescriptions` (
  `id` int(10) UNSIGNED NOT NULL,
  `ipd_patient_department_id` int(10) UNSIGNED NOT NULL,
  `header_note` text DEFAULT NULL,
  `footer_note` text DEFAULT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ipd_prescription_items`
--

CREATE TABLE `ipd_prescription_items` (
  `id` int(10) UNSIGNED NOT NULL,
  `ipd_prescription_id` int(10) UNSIGNED NOT NULL,
  `category_id` int(10) UNSIGNED NOT NULL,
  `medicine_id` int(10) UNSIGNED NOT NULL,
  `dosage` varchar(255) NOT NULL,
  `dose_interval` int(11) NOT NULL,
  `day` varchar(255) DEFAULT NULL,
  `time` varchar(255) DEFAULT NULL,
  `instruction` text NOT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ipd_timelines`
--

CREATE TABLE `ipd_timelines` (
  `id` int(10) UNSIGNED NOT NULL,
  `ipd_patient_department_id` int(10) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `date` date NOT NULL,
  `description` text DEFAULT NULL,
  `visible_to_person` tinyint(1) NOT NULL DEFAULT 1,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `issued_items`
--

CREATE TABLE `issued_items` (
  `id` int(10) UNSIGNED NOT NULL,
  `department_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `issued_by` varchar(255) NOT NULL,
  `issued_date` date NOT NULL,
  `return_date` date DEFAULT NULL,
  `item_category_id` int(10) UNSIGNED NOT NULL,
  `item_id` int(10) UNSIGNED NOT NULL,
  `quantity` int(11) NOT NULL,
  `description` text DEFAULT NULL,
  `status` tinyint(1) DEFAULT 0,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `items`
--

CREATE TABLE `items` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `item_category_id` int(10) UNSIGNED NOT NULL,
  `unit` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `available_quantity` int(11) NOT NULL DEFAULT 0,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `item_categories`
--

CREATE TABLE `item_categories` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `item_stocks`
--

CREATE TABLE `item_stocks` (
  `id` int(10) UNSIGNED NOT NULL,
  `item_category_id` int(10) UNSIGNED NOT NULL,
  `item_id` int(10) UNSIGNED NOT NULL,
  `supplier_name` varchar(255) DEFAULT NULL,
  `store_name` varchar(255) DEFAULT NULL,
  `quantity` int(11) NOT NULL,
  `purchase_price` double NOT NULL,
  `description` text DEFAULT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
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
-- Table structure for table `lab_technicians`
--

CREATE TABLE `lab_technicians` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `lab_technicians`
--

INSERT INTO `lab_technicians` (`id`, `user_id`, `tenant_id`, `created_at`, `updated_at`) VALUES
(1, 48, '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-23 23:17:58', '2025-07-23 23:17:58'),
(2, 49, '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-23 23:21:49', '2025-07-23 23:21:49');

-- --------------------------------------------------------

--
-- Table structure for table `landing_about_us`
--

CREATE TABLE `landing_about_us` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `text_main` varchar(20) NOT NULL,
  `card_img_one` varchar(255) NOT NULL,
  `card_img_two` varchar(255) NOT NULL,
  `card_img_three` varchar(255) NOT NULL,
  `main_img_one` varchar(255) NOT NULL,
  `main_img_two` varchar(255) NOT NULL,
  `card_one_text` varchar(20) NOT NULL,
  `card_two_text` varchar(20) NOT NULL,
  `card_three_text` varchar(20) NOT NULL,
  `card_one_text_secondary` varchar(135) NOT NULL,
  `card_two_text_secondary` varchar(135) NOT NULL,
  `card_three_text_secondary` varchar(135) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `landing_about_us`
--

INSERT INTO `landing_about_us` (`id`, `text_main`, `card_img_one`, `card_img_two`, `card_img_three`, `main_img_one`, `main_img_two`, `card_one_text`, `card_two_text`, `card_three_text`, `card_one_text_secondary`, `card_two_text_secondary`, `card_three_text_secondary`, `created_at`, `updated_at`) VALUES
(1, 'How It Work', 'https://hms-saas.nyc3.digitaloceanspaces.com/19/about_us.png', 'https://hms-saas.nyc3.digitaloceanspaces.com/20/check-circle-regular.svg', 'https://hms-saas.nyc3.digitaloceanspaces.com/21/credit-card-solid.svg', 'https://hms-saas.nyc3.digitaloceanspaces.com/22/12.png', 'https://hms-saas.nyc3.digitaloceanspaces.com/23/14.png', 'Research', 'HMS Customization', 'Cost Effective', 'HMS specialises in developing innovative, efficient and smart healthcare solutions.', 'We offer complete HMS customization solutions. We are staffed by eLearning experts and we know how to get the most from HMS.', 'HMS not only saves time in the hospital but also is cost-effective in decreasing the number of people working on the Paper work.', '2025-03-28 04:34:57', '2025-03-28 04:34:59');

-- --------------------------------------------------------

--
-- Table structure for table `live_consultations`
--

CREATE TABLE `live_consultations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `doctor_id` bigint(20) UNSIGNED NOT NULL,
  `patient_id` int(10) UNSIGNED NOT NULL,
  `consultation_title` varchar(255) NOT NULL,
  `consultation_date` datetime NOT NULL,
  `host_video` tinyint(1) NOT NULL,
  `participant_video` tinyint(1) NOT NULL,
  `consultation_duration_minutes` varchar(255) NOT NULL,
  `type` varchar(255) NOT NULL,
  `type_number` varchar(255) NOT NULL,
  `created_by` varchar(255) NOT NULL,
  `status` int(11) NOT NULL,
  `description` text DEFAULT NULL,
  `meeting_id` varchar(255) NOT NULL,
  `meta` text DEFAULT NULL,
  `time_zone` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `platform_type` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `live_meetings`
--

CREATE TABLE `live_meetings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `consultation_title` varchar(255) NOT NULL,
  `consultation_date` datetime NOT NULL,
  `consultation_duration_minutes` varchar(255) NOT NULL,
  `host_video` tinyint(1) NOT NULL,
  `participant_video` tinyint(1) NOT NULL,
  `description` text DEFAULT NULL,
  `created_by` varchar(255) NOT NULL,
  `meta` text DEFAULT NULL,
  `meeting_id` varchar(255) NOT NULL,
  `time_zone` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `status` int(11) NOT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `live_meetings_candidates`
--

CREATE TABLE `live_meetings_candidates` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `live_meeting_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `lunch_breaks`
--

CREATE TABLE `lunch_breaks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `doctor_id` bigint(20) UNSIGNED NOT NULL,
  `break_from` time NOT NULL,
  `break_to` time NOT NULL,
  `every_day` tinyint(1) DEFAULT NULL,
  `date` varchar(255) DEFAULT NULL,
  `tenant_id` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `lunch_breaks`
--

INSERT INTO `lunch_breaks` (`id`, `doctor_id`, `break_from`, `break_to`, `every_day`, `date`, `tenant_id`, `created_at`, `updated_at`) VALUES
(1, 4, '12:30:00', '13:00:00', 1, NULL, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-23 21:50:46', '2025-07-23 21:50:46'),
(3, 3, '12:01:00', '12:59:00', 1, NULL, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-23 22:03:23', '2025-07-23 22:03:23'),
(4, 5, '02:02:00', '02:59:00', 1, NULL, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-23 23:10:59', '2025-07-23 23:10:59'),
(5, 6, '00:00:00', '00:00:00', 1, NULL, '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-24 00:09:08', '2025-07-24 00:09:08');

-- --------------------------------------------------------

--
-- Table structure for table `mails`
--

CREATE TABLE `mails` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `to` varchar(255) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `attachments` varchar(255) DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `mails`
--

INSERT INTO `mails` (`id`, `to`, `subject`, `message`, `attachments`, `user_id`, `tenant_id`, `created_at`, `updated_at`) VALUES
(1, 'rahulbalhararkb@gmail.com', 'test ', 'dufhuice', 'https://drqure.in/uploads/36/WhatsApp-Image-2025-06-21-at-10.51.02.jpg', 21, '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:29:05', '2025-06-23 10:29:05');

-- --------------------------------------------------------

--
-- Table structure for table `media`
--

CREATE TABLE `media` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL,
  `collection_name` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `file_name` varchar(255) NOT NULL,
  `mime_type` varchar(255) DEFAULT NULL,
  `disk` varchar(255) NOT NULL,
  `size` bigint(20) UNSIGNED NOT NULL,
  `manipulations` text NOT NULL,
  `custom_properties` text NOT NULL,
  `responsive_images` text NOT NULL,
  `order_column` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `conversions_disk` varchar(255) DEFAULT NULL,
  `uuid` char(36) DEFAULT NULL,
  `generated_conversions` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `media`
--

INSERT INTO `media` (`id`, `model_type`, `model_id`, `collection_name`, `name`, `file_name`, `mime_type`, `disk`, `size`, `manipulations`, `custom_properties`, `responsive_images`, `order_column`, `created_at`, `updated_at`, `conversions_disk`, `uuid`, `generated_conversions`) VALUES
(2, 'App\\Models\\SuperAdminSetting', 32, 'super_admin_settings', 'hms-saas-favicon', 'hms-saas-favicon.ico', 'image/vnd.microsoft.icon', 'public', 4958, '[]', '[]', '[]', 1, '2025-03-28 04:34:52', '2025-03-28 04:34:52', 's3', '74d19fa1-f393-4c44-9c40-23b1dd3c1b4b', '[]'),
(4, 'App\\Models\\SectionTwo', 1, 'section_two_card_one_image', 'appointment_schedule', 'appointment_schedule.png', 'image/png', 'public', 80890, '[]', '[]', '[]', 1, '2025-03-28 04:34:53', '2025-03-28 04:34:53', 's3', '6f63d53c-524e-42f9-957d-55043ea92cce', '[]'),
(5, 'App\\Models\\SectionTwo', 1, 'section_two_card_two_image', 'ipd_manage', 'ipd_manage.png', 'image/png', 'public', 152136, '[]', '[]', '[]', 2, '2025-03-28 04:34:54', '2025-03-28 04:34:54', 's3', '53c2e8ed-5b5b-4fcd-9e57-0b55fae770e9', '[]'),
(6, 'App\\Models\\SectionTwo', 1, 'section_two_card_third_image', 'opd_manage', 'opd_manage.png', 'image/png', 'public', 143712, '[]', '[]', '[]', 3, '2025-03-28 04:34:54', '2025-03-28 04:34:54', 's3', '7c309456-b14d-4fa2-b69d-82dc38b645ab', '[]'),
(7, 'App\\Models\\SectionThree', 1, 'section_three', 'section_three_sass', 'section_three_sass.png', 'image/png', 'public', 26353, '[]', '[]', '[]', 1, '2025-03-28 04:34:54', '2025-03-28 04:34:54', 's3', 'c767c069-f23a-44dc-9552-3e077621dae8', '[]'),
(8, 'App\\Models\\SectionFour', 1, 'section_four_card_one_path', 'bulit_seo', 'bulit_seo.png', 'image/png', 'public', 2257, '[]', '[]', '[]', 1, '2025-03-28 04:34:54', '2025-03-28 04:34:54', 's3', '9f61f5ba-2698-4f4c-b83f-07b32b8ac38e', '[]'),
(9, 'App\\Models\\SectionFour', 1, 'section_four_card_two_path', 'hospital_profile', 'hospital_profile.png', 'image/png', 'public', 1182, '[]', '[]', '[]', 2, '2025-03-28 04:34:55', '2025-03-28 04:34:55', 's3', '48c9100e-62ee-483c-83da-2cb8b3d8c4e4', '[]'),
(10, 'App\\Models\\SectionFour', 1, 'section_four_card_three_path', 'online_appointment', 'online_appointment.png', 'image/png', 'public', 1625, '[]', '[]', '[]', 3, '2025-03-28 04:34:55', '2025-03-28 04:34:55', 's3', 'e154155f-3fba-4faa-8e28-ed2e8409b4b5', '[]'),
(11, 'App\\Models\\SectionFour', 1, 'section_four_card_four_path', 'articles', 'articles.png', 'image/png', 'public', 744, '[]', '[]', '[]', 4, '2025-03-28 04:34:55', '2025-03-28 04:34:55', 's3', '6e95b184-de84-4e10-a3bb-ee1da459ccfb', '[]'),
(12, 'App\\Models\\SectionFour', 1, 'section_four_card_five_path', 'easy_to_use', 'easy_to_use.png', 'image/png', 'public', 1489, '[]', '[]', '[]', 5, '2025-03-28 04:34:55', '2025-03-28 04:34:55', 's3', 'd9e93d42-0729-4182-bc53-02aa98fd6eda', '[]'),
(13, 'App\\Models\\SectionFour', 1, 'section_four_card_six_path', 'support', 'support.jpeg', 'image/jpeg', 'public', 7572, '[]', '[]', '[]', 6, '2025-03-28 04:34:56', '2025-03-28 04:34:56', 's3', '1185f4f1-a535-4fe9-8125-87ba23f1ed6c', '[]'),
(14, 'App\\Models\\SectionFive', 1, 'section_five_main_img_path', '07', '07.png', 'image/png', 'public', 61097, '[]', '[]', '[]', 1, '2025-03-28 04:34:56', '2025-03-28 04:34:56', 's3', 'fd33b197-7bb8-438d-9ee4-7abd64c5cccc', '[]'),
(15, 'App\\Models\\SectionFive', 1, 'section_five_card_one_path', 'card_img_url_one', 'card_img_url_one.png', 'image/png', 'public', 1629, '[]', '[]', '[]', 2, '2025-03-28 04:34:56', '2025-03-28 04:34:56', 's3', '22e02b27-e85c-43c7-8c38-06fc9eb121c1', '[]'),
(16, 'App\\Models\\SectionFive', 1, 'section_five_card_two_path', 'card_img_url_two', 'card_img_url_two.png', 'image/png', 'public', 1567, '[]', '[]', '[]', 3, '2025-03-28 04:34:57', '2025-03-28 04:34:57', 's3', 'c44d02d5-b41a-4df7-946a-9428374d6f65', '[]'),
(17, 'App\\Models\\SectionFive', 1, 'section_five_card_three_path', 'card_img_url_three', 'card_img_url_three.png', 'image/png', 'public', 1510, '[]', '[]', '[]', 4, '2025-03-28 04:34:57', '2025-03-28 04:34:57', 's3', 'fc9958eb-04fd-4d70-ad3d-68f84f8117c1', '[]'),
(18, 'App\\Models\\SectionFive', 1, 'section_five_card_four_path', 'card_imf_url_four', 'card_imf_url_four.png', 'image/png', 'public', 1967, '[]', '[]', '[]', 5, '2025-03-28 04:34:57', '2025-03-28 04:34:57', 's3', 'e54b2807-eedf-463f-8ebe-4b5d00963031', '[]'),
(19, 'App\\Models\\LandingAboutUs', 1, 'landing_about_us_card_img_one', 'about_us', 'about_us.png', 'image/png', 'public', 312, '[]', '[]', '[]', 1, '2025-03-28 04:34:57', '2025-03-28 04:34:57', 's3', 'bb4a9680-0c41-4137-b737-52741e14afea', '[]'),
(20, 'App\\Models\\LandingAboutUs', 1, 'landing_about_us_card_img_two', 'check-circle-regular', 'check-circle-regular.svg', 'image/svg+xml', 'public', 741, '[]', '[]', '[]', 2, '2025-03-28 04:34:58', '2025-03-28 04:34:58', 's3', '0d192cf3-b037-4f37-a2ae-48e92a782d6f', '[]'),
(21, 'App\\Models\\LandingAboutUs', 1, 'landing_about_us_card_img_three', 'credit-card-solid', 'credit-card-solid.svg', 'image/svg+xml', 'public', 561, '[]', '[]', '[]', 3, '2025-03-28 04:34:58', '2025-03-28 04:34:58', 's3', '2a4128ac-57ee-4030-a8b8-eb56e1a827dc', '[]'),
(22, 'App\\Models\\LandingAboutUs', 1, 'landing_about_us_main_img_one', '12', '12.png', 'image/png', 'public', 27209, '[]', '[]', '[]', 4, '2025-03-28 04:34:58', '2025-03-28 04:34:58', 's3', '00299627-8f4f-4a05-89c7-7ebb3db847cc', '[]'),
(23, 'App\\Models\\LandingAboutUs', 1, 'landing_about_us_main_img_two', '14', '14.png', 'image/png', 'public', 49699, '[]', '[]', '[]', 5, '2025-03-28 04:34:58', '2025-03-28 04:34:58', 's3', 'c057701c-5ba3-4c71-925b-339223d74253', '[]'),
(24, 'App\\Models\\ServiceSlider', 1, 'service_slider', 'treatment', 'treatment.png', 'image/png', 'public', 1820, '[]', '[]', '[]', 1, '2025-03-28 04:34:59', '2025-03-28 04:34:59', 's3', '73b71be7-8423-41fe-9bf2-b383696ea9d3', '[]'),
(25, 'App\\Models\\ServiceSlider', 2, 'service_slider', 'diagnostics', 'diagnostics.png', 'image/png', 'public', 2964, '[]', '[]', '[]', 1, '2025-03-28 04:34:59', '2025-03-28 04:34:59', 's3', 'f40cc269-c76b-4e80-a527-b8957bd2684e', '[]'),
(26, 'App\\Models\\ServiceSlider', 3, 'service_slider', 'emergency', 'emergency.png', 'image/png', 'public', 1959, '[]', '[]', '[]', 1, '2025-03-28 04:34:59', '2025-03-28 04:34:59', 's3', '2a12a7dc-2828-4ce0-9762-296a19cb4db4', '[]'),
(27, 'App\\Models\\ServiceSlider', 4, 'service_slider', 'qualified_doctors', 'qualified_doctors.png', 'image/png', 'public', 2039, '[]', '[]', '[]', 1, '2025-03-28 04:34:59', '2025-03-28 04:34:59', 's3', '8038a643-d982-4946-b3f3-1a3750893098', '[]'),
(28, 'App\\Models\\ServiceSlider', 5, 'service_slider', 'anasthesia', 'anasthesia.jpeg', 'image/jpeg', 'public', 14197, '[]', '[]', '[]', 1, '2025-03-28 04:35:00', '2025-03-28 04:35:00', 's3', '063e3ad2-1084-43b2-a52f-b3300551679e', '[]'),
(29, 'App\\Models\\ServiceSlider', 6, 'service_slider', 'injection', 'injection.png', 'image/png', 'public', 2230, '[]', '[]', '[]', 1, '2025-03-28 04:35:00', '2025-03-28 04:35:00', 's3', 'da01eaf8-cfe6-4c5e-90de-d03d448c9c17', '[]'),
(30, 'App\\Models\\ServiceSlider', 7, 'service_slider', 'slider_img_seven', 'slider_img_seven.png', 'image/png', 'public', 3154, '[]', '[]', '[]', 1, '2025-03-28 04:35:00', '2025-03-28 04:35:00', 's3', 'adcc706c-8481-4b74-8bd3-0ac99b5439dc', '[]'),
(31, 'App\\Models\\AdminTestimonial', 1, 'testimonials', 'thomas-james', 'thomas-james.png', 'image/png', 'public', 120110, '[]', '[]', '[]', 1, '2025-03-28 04:35:00', '2025-03-28 04:35:00', 's3', 'd054af9a-c4b6-47b4-b035-2587ecd198be', '[]'),
(32, 'App\\Models\\AdminTestimonial', 2, 'testimonials', 'thomas-james', 'thomas-james.png', 'image/png', 'public', 120110, '[]', '[]', '[]', 1, '2025-03-28 04:35:01', '2025-03-28 04:35:01', 's3', '8f99305d-d499-46f1-8a99-0c1037dac045', '[]'),
(33, 'App\\Models\\AdminTestimonial', 3, 'testimonials', 'thomas-james', 'thomas-james.png', 'image/png', 'public', 120110, '[]', '[]', '[]', 1, '2025-03-28 04:35:01', '2025-03-28 04:35:01', 's3', 'dd26727e-f0ba-427f-95da-c76ae0db0a2c', '[]'),
(34, 'App\\Models\\SectionOne', 1, 'section_one', 'dr-qure-high-resolution-logo', '01JXAWFJB2796ZWAEEJVX4NKP7.png', 'image/png', 'public', 27573, '[]', '[]', '[]', 1, '2025-06-10 00:40:46', '2025-06-10 00:40:46', 'public', 'db549dae-39fc-4103-ade5-f6fdc9cc2ce4', '[]'),
(35, 'App\\Models\\SuperAdminSetting', 31, 'super_admin_settings', 'dr-qure-high-resolution-logo', '01JXAWQNFBX8JN5EBS57DZ47BB.png', 'image/png', 'public', 27573, '[]', '[]', '[]', 1, '2025-06-10 00:45:11', '2025-06-10 00:45:11', 'public', '9454be77-7e45-4cf1-95d1-2e34d0fcf4db', '[]'),
(36, 'App\\Models\\User', 21, 'mail_attachments', 'WhatsApp Image 2025-06-21 at 10.51.02', 'WhatsApp-Image-2025-06-21-at-10.51.02.jpg', 'image/jpeg', 'public', 34497, '[]', '[]', '[]', 1, '2025-06-23 10:29:05', '2025-06-23 10:29:05', 'public', '5f8fce16-db8d-49e1-9af8-08f215f24362', '[]'),
(37, 'App\\Models\\User', 22, 'profile', 'Photo', '01JYDMNPKKDZKK7HQWEBMRT1PT.jpg', 'image/jpeg', 'public', 32090, '[]', '[]', '[]', 1, '2025-06-23 12:37:43', '2025-06-23 12:37:43', 'public', 'bc3e0ccc-1c17-4872-9856-0a8f0137ce24', '[]'),
(38, 'App\\Models\\User', 55, 'profile', 'Screenshot 2025-07-23 at 8.43.37 PM', '01K0W2AF90EVVE3BNH20Y36G5Q.png', 'image/png', 'public', 207372, '[]', '[]', '[]', 1, '2025-07-23 23:37:01', '2025-07-23 23:37:01', 'public', '8b2452f8-bffc-42cf-9fc3-b59b96dfd066', '[]'),
(39, 'App\\Models\\Income', 1, 'default', 'Screenshot 2025-07-23 at 8.43.37 PM', '01K0W3AGAZVVWTGKNGTNNZB4QF.png', 'image/png', 'public', 1793926, '[]', '[]', '[]', 1, '2025-07-23 23:54:31', '2025-07-23 23:54:31', 'public', 'ae479f23-3b7c-43d3-975a-637ba98fdd76', '[]');

-- --------------------------------------------------------

--
-- Table structure for table `medicines`
--

CREATE TABLE `medicines` (
  `id` int(10) UNSIGNED NOT NULL,
  `category_id` int(10) UNSIGNED DEFAULT NULL,
  `brand_id` int(10) UNSIGNED DEFAULT NULL,
  `name` varchar(160) NOT NULL,
  `selling_price` double NOT NULL,
  `buying_price` double NOT NULL,
  `quantity` int(11) NOT NULL,
  `available_quantity` int(11) NOT NULL,
  `salt_composition` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `side_effects` text DEFAULT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `medicines`
--

INSERT INTO `medicines` (`id`, `category_id`, `brand_id`, `name`, `selling_price`, `buying_price`, `quantity`, `available_quantity`, `salt_composition`, `description`, `side_effects`, `tenant_id`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'CROCIN', 18, 10, 16, 14, '12', NULL, NULL, '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-24 00:16:03', '2025-07-24 00:21:49'),
(2, 2, 2, 'Eye drops viable', 20000, 200, 0, 0, 'Yes', NULL, NULL, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-25 11:27:35', '2025-07-25 11:27:35');

-- --------------------------------------------------------

--
-- Table structure for table `medicine_bills`
--

CREATE TABLE `medicine_bills` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` varchar(255) NOT NULL,
  `bill_number` varchar(255) NOT NULL,
  `patient_id` int(10) UNSIGNED NOT NULL,
  `doctor_id` int(10) UNSIGNED DEFAULT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` varchar(255) NOT NULL,
  `discount` double NOT NULL,
  `net_amount` double NOT NULL,
  `total` double NOT NULL,
  `tax_amount` double NOT NULL,
  `payment_status` int(11) NOT NULL,
  `payment_type` int(11) NOT NULL,
  `note` varchar(255) DEFAULT NULL,
  `bill_date` datetime NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `medicine_bills`
--

INSERT INTO `medicine_bills` (`id`, `tenant_id`, `bill_number`, `patient_id`, `doctor_id`, `model_type`, `model_id`, `discount`, `net_amount`, `total`, `tax_amount`, `payment_status`, `payment_type`, `note`, `bill_date`, `created_at`, `updated_at`) VALUES
(1, '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', 'BIL2476', 9, NULL, 'App\\Models\\MedicineBill', '1', 0, 41.8, 38, 3.8, 1, 0, NULL, '2025-07-23 17:19:00', '2025-07-24 00:20:57', '2025-07-24 00:20:57');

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
(1, '0001_01_01_000001_create_cache_table', 1),
(2, '2014_09_15_000010_create_tenants_table', 1),
(3, '2014_09_15_000020_create_domains_table', 1),
(4, '2014_10_12_000000_create_users_table', 1),
(5, '2014_10_12_063910_create_users_tenant_table', 1),
(6, '2014_10_12_100000_create_password_resets_table', 1),
(7, '2019_08_19_000000_create_failed_jobs_table', 1),
(8, '2020_02_06_031618_create_categories_table', 1),
(9, '2020_02_12_053840_create_doctor_departments_table', 1),
(10, '2020_02_12_053932_create_departments_table', 1),
(11, '2020_02_13_042835_create_brands_table', 1),
(12, '2020_02_13_053840_create_doctors_table', 1),
(13, '2020_02_13_054103_create_patients_table', 1),
(14, '2020_02_13_094724_create_bills_table', 1),
(15, '2020_02_13_095024_create_medicines_table', 1),
(16, '2020_02_13_095125_create_bill_items_table', 1),
(17, '2020_02_13_111857_create_nurses_table', 1),
(18, '2020_02_13_125601_create_addresses_table', 1),
(19, '2020_02_13_141104_create_media_table', 1),
(20, '2020_02_14_051650_create_lab_technicians_table', 1),
(21, '2020_02_14_055353_create_appointments_table', 1),
(22, '2020_02_14_091441_create_receptionists_table', 1),
(23, '2020_02_14_093246_create_pharmacists_table', 1),
(24, '2020_02_17_053450_create_accountants_table', 1),
(25, '2020_02_17_080856_create_bed_types_table', 1),
(26, '2020_02_17_092326_create_blood_banks_table', 1),
(27, '2020_02_17_105627_create_beds_table', 1),
(28, '2020_02_17_110620_create_blood_donors_table', 1),
(29, '2020_02_17_135716_create_permission_tables', 1),
(30, '2020_02_18_042327_create_notice_boards_table', 1),
(31, '2020_02_18_042442_create_document_types_table', 1),
(32, '2020_02_18_060222_create_patient_cases_table', 1),
(33, '2020_02_18_060223_create_operation_reports_table', 1),
(34, '2020_02_18_064953_create_bed_assigns_table', 1),
(35, '2020_02_18_092202_create_documents_table', 1),
(36, '2020_02_18_094758_create_birth_reports_table', 1),
(37, '2020_02_18_111020_create_death_reports_table', 1),
(38, '2020_02_19_080336_create_employee_payrolls_table', 1),
(39, '2020_02_19_134502_create_settings_table', 1),
(40, '2020_02_21_090236_create_investigation_reports_table', 1),
(41, '2020_02_21_095439_create_accounts_table', 1),
(42, '2020_02_22_070658_create_payments_table', 1),
(43, '2020_02_22_090112_create_insurances_table', 1),
(44, '2020_02_22_091537_create_insurance_disease_table', 1),
(45, '2020_02_24_055136_create_invoices_table', 1),
(46, '2020_02_24_055518_create_schedules_table', 1),
(47, '2020_02_24_055702_create_invoice_items_table', 1),
(48, '2020_02_25_105042_create_services_table', 1),
(49, '2020_02_25_131030_create_packages_table', 1),
(50, '2020_02_25_131108_create_package_services_table', 1),
(51, '2020_02_27_120948_create_patient_admissions_table', 1),
(52, '2020_02_28_031410_create_case_handlers_table', 1),
(53, '2020_03_02_043813_create_advanced_payments_table', 1),
(54, '2020_03_02_065845_add_patient_admission_id_to_bills', 1),
(55, '2020_03_03_062243_add_patient_id_to_bills', 1),
(56, '2020_03_03_113334_create_schedule_day_table', 1),
(57, '2020_03_26_052336_create_ambulances_table', 1),
(58, '2020_03_26_081157_create_mails_table', 1),
(59, '2020_03_27_061641_create_enquiries_table', 1),
(60, '2020_03_27_063148_create_ambulance_calls_table', 1),
(61, '2020_03_31_122219_create_prescriptions_table', 1),
(62, '2020_04_11_052629_create_charge_categories_table', 1),
(63, '2020_04_11_053929_create_pathology_categories_table', 1),
(64, '2020_04_11_070859_create_radiology_categories_table', 1),
(65, '2020_04_11_090903_create_charges_table', 1),
(66, '2020_04_13_050643_create_radiology_tests_table', 1),
(67, '2020_04_14_093339_create_pathology_tests_table', 1),
(68, '2020_04_24_111205_create_doctor_opd_charge_table', 1),
(69, '2020_04_28_094118_create_expenses_table', 1),
(70, '2020_05_01_055137_create_incomes_table', 1),
(71, '2020_05_11_083050_add_notes_documents_table', 1),
(72, '2020_05_12_075825_create_sms_table', 1),
(73, '2020_06_22_071531_add_index_to_accounts_table', 1),
(74, '2020_06_22_071943_add_index_to_doctor_opd_charges_table', 1),
(75, '2020_06_22_072921_add_index_to_bed_assigns_table', 1),
(76, '2020_06_22_073042_add_index_to_medicines_table', 1),
(77, '2020_06_22_073457_add_index_to_employee_payrolls_table', 1),
(78, '2020_06_22_074937_add_index_to_notice_boards_table', 1),
(79, '2020_06_22_075222_add_index_to_blood_donors_table', 1),
(80, '2020_06_22_075359_add_index_to_packages_table', 1),
(81, '2020_06_22_075506_add_index_to_bed_types_table', 1),
(82, '2020_06_22_075725_add_index_to_services_table', 1),
(83, '2020_06_22_080944_add_index_to_invoices_table', 1),
(84, '2020_06_22_081601_add_index_to_payments_table', 1),
(85, '2020_06_22_081802_add_index_to_advanced_payments_table', 1),
(86, '2020_06_22_081909_add_index_to_bills_table', 1),
(87, '2020_06_22_082548_add_index_to_beds_table', 1),
(88, '2020_06_22_082942_add_index_to_blood_banks_table', 1),
(89, '2020_06_22_083511_add_index_to_users_table', 1),
(90, '2020_06_22_084750_add_index_to_patient_cases_table', 1),
(91, '2020_06_22_084912_add_index_to_patient_admissions_table', 1),
(92, '2020_06_22_085036_add_index_to_document_types_table', 1),
(93, '2020_06_22_085128_add_index_to_insurances_table', 1),
(94, '2020_06_22_085317_add_index_to_ambulances_table', 1),
(95, '2020_06_22_090509_add_index_to_ambulance_calls_table', 1),
(96, '2020_06_22_091253_add_index_to_doctor_departments_table', 1),
(97, '2020_06_22_091455_add_index_to_appointments_table', 1),
(98, '2020_06_22_091617_add_index_to_birth_reports_table', 1),
(99, '2020_06_22_091632_add_index_to_death_reports_table', 1),
(100, '2020_06_22_091651_add_index_to_investigation_reports_table', 1),
(101, '2020_06_22_091828_add_index_to_operation_reports_table', 1),
(102, '2020_06_22_092018_add_index_to_categories_table', 1),
(103, '2020_06_22_092149_add_index_to_brands_table', 1),
(104, '2020_06_22_092324_add_index_to_pathology_tests_table', 1),
(105, '2020_06_22_092338_add_index_to_pathology_categories_table', 1),
(106, '2020_06_22_092347_add_index_to_radiology_tests_table', 1),
(107, '2020_06_22_092357_add_index_to_radiology_categories_table', 1),
(108, '2020_06_22_092651_add_index_to_expenses_table', 1),
(109, '2020_06_22_092702_add_index_to_incomes_table', 1),
(110, '2020_06_22_092855_add_index_to_charges_table', 1),
(111, '2020_06_22_092905_add_index_to_charge_categories_table', 1),
(112, '2020_06_22_093234_add_index_to_enquiries_table', 1),
(113, '2020_06_24_044648_create_diagnosis_categories_table', 1),
(114, '2020_06_25_080242_create_patient_diagnosis_tests_table', 1),
(115, '2020_06_26_054352_create_patient_diagnosis_properties_table', 1),
(116, '2020_07_15_044653_remove_serial_visibility_from_schedules_table', 1),
(117, '2020_07_15_121336_change_ambulances_table_column', 1),
(118, '2020_07_22_052934_change_bed_assigns_table_column', 1),
(119, '2020_07_29_095430_change_invoice_items_table_column', 1),
(120, '2020_08_26_081235_create_item_categories_table', 1),
(121, '2020_08_26_101134_create_items_table', 1),
(122, '2020_08_26_125032_create_item_stocks_table', 1),
(123, '2020_08_27_141547_create_issued_items_table', 1),
(124, '2020_09_08_064222_create_ipd_patient_departments_table', 1),
(125, '2020_09_08_114627_create_ipd_diagnoses_table', 1),
(126, '2020_09_09_065624_create_ipd_consultant_registers_table', 1),
(127, '2020_09_09_135505_create_ipd_charges_table', 1),
(128, '2020_09_10_112306_create_ipd_prescriptions_table', 1),
(129, '2020_09_10_114203_create_ipd_prescription_items_table', 1),
(130, '2020_09_11_045308_create_modules_table', 1),
(131, '2020_09_12_050715_create_ipd_payments_table', 1),
(132, '2020_09_12_071821_create_ipd_timelines_table', 1),
(133, '2020_09_12_103003_create_ipd_bills_table', 1),
(134, '2020_09_14_083759_create_opd_patient_departments_table', 1),
(135, '2020_09_14_144731_add_ipd_patient_department_id_to_bed_assigns_table', 1),
(136, '2020_09_15_064044_create_transactions_table', 1),
(137, '2020_09_16_103204_create_opd_diagnoses_table', 1),
(138, '2020_09_16_114031_create_opd_timelines_table', 1),
(139, '2020_09_23_045100_change_patient_diagnosis_properties_table', 1),
(140, '2020_09_24_053229_add_ipd_bill_column_in_ipd_patient_departments_table', 1),
(141, '2020_10_09_085838_create_call_logs_table', 1),
(142, '2020_10_12_125133_create_visitors_table', 1),
(143, '2020_10_14_044134_create_postals_table', 1),
(144, '2020_10_30_043500_add_route_in_modules_table', 1),
(145, '2020_10_31_062448_add_complete_in_appointments_table', 1),
(146, '2020_11_02_050736_create_testimonials_table', 1),
(147, '2020_11_07_121633_add_region_code_in_sms_table', 1),
(148, '2020_11_19_093810_create_blood_donations_table', 1),
(149, '2020_11_20_113830_create_blood_issues_table', 1),
(150, '2020_11_24_131253_create_notifications_table', 1),
(151, '2020_12_28_131351_create_live_consultations_table', 1),
(152, '2020_12_31_062506_create_live_meetings_table', 1),
(153, '2020_12_31_091242_create_live_meetings_candidates_table', 1),
(154, '2021_01_05_100425_create_user_zoom_credential_table', 1),
(155, '2021_01_06_105407_add_metting_id_to_live_meetings_table', 1),
(156, '2021_02_23_065200_create_vaccinations_table', 1),
(157, '2021_02_23_065252_create_vaccinated_patients_table', 1),
(158, '2021_04_05_085646_create_front_settings_table', 1),
(159, '2021_05_10_000000_add_uuid_to_failed_jobs_table', 1),
(160, '2021_05_29_103036_add_conversions_disk_column_in_media_table', 1),
(161, '2021_06_07_104022_change_patient_foreign_key_type_in_appointments_table', 1),
(162, '2021_06_08_073918_change_department_foreign_key_in_appointments_table', 1),
(163, '2021_06_21_082754_update_amount_datatype_in_bills_table', 1),
(164, '2021_06_21_082845_update_amount_datatype_in_bill_items_table', 1),
(165, '2021_11_11_061443_create_front_services_table', 1),
(166, '2021_11_12_100750_create_hospital_schedules_table', 1),
(167, '2021_11_12_105805_add_social_details_in_users_table', 1),
(168, '2021_11_20_071507_create_subscription_plans_table', 1),
(169, '2021_11_23_090824_create_subscriptions_table', 1),
(170, '2021_11_24_102200_create_section_ones_table', 1),
(171, '2021_11_25_102200_create_section_twos_table', 1),
(172, '2021_11_26_085330_create_super_admin_settings_table', 1),
(173, '2021_11_26_102200_create_section_threes_table', 1),
(174, '2021_11_26_102202_create_section_fours_table', 1),
(175, '2021_11_26_102203_create_section_fives_table', 1),
(176, '2021_11_26_131611_create_subscribes_table', 1),
(177, '2021_11_26_131613_create_landing_about_us_table', 1),
(178, '2021_11_26_131615_create_super_admin_enquiries_table', 1),
(179, '2021_11_30_043411_create_service_sliders_table', 1),
(180, '2021_11_30_132704_create_admin_testimonials_table', 1),
(181, '2021_12_01_094113_create_faqs_table', 1),
(182, '2021_12_08_084047_create_features_table', 1),
(183, '2021_12_08_105802_create_feature_subscriptionplan_table', 1),
(184, '2022_01_24_065736_change_domain_field_in_domains_table', 1),
(185, '2022_01_24_065936_change_route_field_in_features_table', 1),
(186, '2022_02_22_072906_add_theme_mode_to_users_table', 1),
(187, '2022_03_26_051413_change_transaction_id_in_transactions', 1),
(188, '2022_03_28_092201_add_is_manual_payment_in_transactions', 1),
(189, '2022_04_09_063627_change_doctor_foreign_in_operation_reports_table', 1),
(190, '2022_05_12_103141_change_length_email_in_password_resets', 1),
(191, '2022_05_12_103950_change_length_name_in_accounts', 1),
(192, '2022_05_12_104835_change_length_name_in_medicines', 1),
(193, '2022_05_12_105027_change_length_name_in_packages', 1),
(194, '2022_05_12_105131_change_length_title_in_bed_types', 1),
(195, '2022_05_12_105228_change_length_name_in_services', 1),
(196, '2022_05_12_105423_change_length_first_name_in_users', 1),
(197, '2022_05_12_105529_change_length_name_in_document_types', 1),
(198, '2022_05_12_105616_change_length_name_in_insurances', 1),
(199, '2022_05_12_105820_change_length_vehicle_number_in_ambulances', 1),
(200, '2022_05_12_110013_change_length_title_in_doctor_departments', 1),
(201, '2022_05_12_110054_change_length_name_in_categories', 1),
(202, '2022_05_12_110121_change_length_name_in_brands', 1),
(203, '2022_05_12_110159_change_length_test_name_in_pathology_tests', 1),
(204, '2022_05_12_110234_change_length_name_in_pathology_categories', 1),
(205, '2022_05_12_110310_change_length_test_name_in_radiology_tests', 1),
(206, '2022_05_12_110359_change_length_name_in_radiology_categories', 1),
(207, '2022_05_12_110441_change_length_code_in_charges', 1),
(208, '2022_05_12_110518_change_length_name_in_charge_categories', 1),
(209, '2022_05_12_110625_change_length_name_in_diagnosis_categories', 1),
(210, '2022_05_12_111216_change_length_status_transaction_id_in_transactions', 1),
(211, '2022_05_12_111540_change_length_name_in_features', 1),
(212, '2022_05_16_111533_add_default_length_in_table', 1),
(213, '2022_07_27_115635_add_sms_limit_to_subscription_plans_table', 1),
(214, '2022_07_28_070949_add_sms_limit_to_subscriptions_table', 1),
(215, '2022_08_01_163441_create_add_prescription_fields_table', 1),
(216, '2022_08_02_164201_create_prescriptions_medicines_table', 1),
(217, '2022_08_26_225039_change_charge_standard_charge_column', 1),
(218, '2022_08_29_114641_change_field_in_blood_issues', 1),
(219, '2022_08_31_183659_add_city_field_in_user_table', 1),
(220, '2022_08_31_185620_create_hospital_type_table', 1),
(221, '2022_09_06_185142_add_foreign_key_at_hospital_type', 1),
(222, '2022_09_20_044627_run_default_country_code_seeder', 1),
(223, '2022_10_08_174423_create_currency_settings_table', 1),
(224, '2022_10_10_175359_create_default_currency_seeder_migration', 1),
(225, '2022_10_14_071405_super_admin_currency_settings', 1),
(226, '2022_10_15_035849_super_admin_currency_seeder_migration', 1),
(227, '2022_10_17_095822_add_default_field_seeder', 1),
(228, '2022_11_04_180329_remove_unique_constraint_from_item_category', 1),
(229, '2023_01_31_125406_change_datatype_meta_field_to_transactions_table', 1),
(230, '2023_02_09_042947_change_datatype_price_field_to_subscription_plans_table', 1),
(231, '2023_04_10_082532_seed_default_currency_setting_seeder', 1),
(232, '2023_06_17_043439_super_admin_google_recaptcha_setting', 1),
(233, '2023_06_26_070547_create_used_medicines_table', 1),
(234, '2023_06_26_094015_add_quantity_field_in_medicines_table', 1),
(235, '2023_06_27_093345_create_purchase_medicine_table', 1),
(236, '2023_06_27_105310_create_purchased_medicines_table', 1),
(237, '2023_07_05_044449_create_medicine_bill_table', 1),
(238, '2023_07_05_054627_create_sale_medicines_table', 1),
(239, '2023_07_06_093935_add_dose_interval_field_in_prescription_table', 1),
(240, '2023_07_12_130339_add_dose_interval_field_in_ipd_prescription_items_table', 1),
(241, '2023_07_26_060713_change_price_precision_medicine_bill_table', 1),
(242, '2023_08_17_000000_rename_password_resets_table', 1),
(243, '2023_08_24_064315_create_zoom_o_auth_credentials_table', 1),
(244, '2023_08_29_100628_add_charge_id_in_radiology_tests_table', 1),
(245, '2023_09_30_060447_create_pathology_units_table', 1),
(246, '2023_09_30_065818_create_pathology_parameters_table', 1),
(247, '2023_10_04_113522_create_pathology_parameter_items_table', 1),
(248, '2023_10_09_112844_create_doctor_holidays_table', 1),
(249, '2023_10_09_113239_create_lunch_breaks_table', 1),
(250, '2023_10_26_044303_create_smart_patient_cards_table', 1),
(251, '2023_10_27_092821_add_template_id_to_patients_table', 1),
(252, '2023_10_30_100313_add_patient_unique_id_to_patients_table', 1),
(253, '2023_11_02_090934_add_description_field_to_doctors_table', 1),
(254, '2023_11_20_060736_add_default_language_field_to_settings', 1),
(255, '2023_11_23_064532_add_report_generated_to_opd_diagnosis_table', 1),
(256, '2023_11_24_105520_add_status_in_bills_table', 1),
(257, '2023_11_27_111203_create_bill_transactions_table', 1),
(258, '2023_12_14_074029_add_notes_field_to_transactions_table', 1),
(259, '2023_12_22_105204_add_discharge_field_to_ipd_patient_departments_table', 1),
(260, '2023_12_28_083507_create_custom_fields_table', 1),
(261, '2023_12_28_085923_add_custom_field_to_appointments_table', 1),
(262, '2023_12_28_090429_add_custom_field_to_ipd_patient_departments_table', 1),
(263, '2023_12_28_090546_add_custom_field_to_opd_patient_departments_table', 1),
(264, '2023_12_28_091156_add_custom_field_to_patients_table', 1),
(265, '2024_01_04_090911_add_region_code_to_users_table', 1),
(266, '2024_01_05_100018_create_ipd_patient_department_seeder_table', 1),
(267, '2024_01_25_040328_change_token_filed_in_password_reset_tokens_table', 1),
(268, '2024_01_26_073439_add_appointment_charge_field_to_doctors_table', 1),
(269, '2024_01_29_125535_create_appointment_transactions_table', 1),
(270, '2024_02_01_064646_add_payment_status_in_appointments_table', 1),
(271, '2024_02_05_102546_update_default_bed_status_seeder', 1),
(272, '2024_02_08_125631_create_google_calendar_integrations_table', 1),
(273, '2024_02_09_035534_create_google_calendar_lists_table', 1),
(274, '2024_02_12_052500_create_event_google_calendars_table', 1),
(275, '2024_02_12_092046_add_column_in_live_consultations_table', 1),
(276, '2024_02_13_064535_create_user_google_event_schedules_table', 1),
(277, '2024_02_20_083631_add_manual_instruction_in_setting_seeder', 1),
(278, '2024_02_26_090956_add_patient_id_to_pathology_tests_table', 1),
(279, '2024_02_28_101005_create_setting_table_payment_getaway_field_seeder_table', 1),
(280, '2024_03_01_110117_create_opd_prescriptions_table', 1),
(281, '2024_03_06_051455_create_opd_prescription_items_table', 1),
(282, '2024_03_26_054916_add_payment_status_field_in_purchase_medicine_table', 1),
(283, '2024_04_01_044115_create_super_admin_flutterwave_credential_seeder_table', 1),
(284, '2024_05_15_121235_change_custom_field_to_patients_table', 1),
(285, '2024_05_15_121352_change_custom_field_to_appointments_table', 1),
(286, '2024_05_15_121400_change_custom_field_to_ipd_patient_departments_table', 1),
(287, '2024_05_15_121406_change_custom_field_to_opd_patient_departments_table', 1),
(288, '2024_05_20_055209_change_expiry_date_field_type_in_sale_medicines_table', 1),
(289, '2024_05_30_070256_add_google_json_file_path_field_to_doctors_table', 1),
(290, '2024_05_31_061137_change_price_datatype_in_bill_items', 1),
(291, '2024_05_31_064037_change_amount_datatype_in_bill_transactions', 1),
(292, '2024_05_31_064251_change_charge_datatype_in_beds', 1),
(293, '2024_05_31_071230_change_standard_charge_datatype_in_charges', 1),
(294, '2024_05_31_101858_change_standard_charge_datatype_in_pathology_tests_table', 1),
(295, '2024_05_31_102407_change_standard_charge_datatype_in_radiology_tests_table', 1),
(296, '2024_05_31_103537_change_rate_datatype_in_services_table', 1),
(297, '2024_06_01_035510_change_standard_and_applied_charge_datatype_in_ipd_charges', 1),
(298, '2024_06_01_040041_change_amount_datatype_in_ipd_payments', 1),
(299, '2024_06_01_042014_change_amount_datatype_in_ipd_bills', 1),
(300, '2024_07_24_114525_change_appointment_charge_datatype_in_doctors_table', 1),
(301, '2024_09_23_112650_create_job_batches_table', 1),
(302, '2024_09_23_115933_create_exports_table', 1),
(303, '2024_09_23_120205_create_jobs_table', 1),
(304, '2024_12_16_105500_create_sessions_table', 1),
(305, '2025_01_06_075058_modify_hospital_name_nullable_in_users_table', 1),
(306, '2025_01_16_125952_add_patient_id_to_radiology_tests_table', 1),
(307, '2025_02_07_140538_add_is_hidden_to_modules_table', 1),
(308, '2025_02_11_091416_change_price_data_type_in_subscriptions_table', 1),
(309, '2025_02_12_144635_modify_paypal_model_key_to_super_admin_settings_table', 1),
(310, '2025_03_10_074819_update_smart_patient_cards_table', 1),
(311, '2025_03_28_035116_change_datatype_amount_field_to_transactions_table', 1),
(312, '2021_02_23_065200_create_Immunisation_table', 1),
(313, '2021_02_23_065252_create_Immunization_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(160) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(160) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 7),
(1, 'App\\Models\\User', 12),
(1, 'App\\Models\\User', 13),
(1, 'App\\Models\\User', 14),
(1, 'App\\Models\\User', 15),
(1, 'App\\Models\\User', 16),
(1, 'App\\Models\\User', 17),
(1, 'App\\Models\\User', 18),
(1, 'App\\Models\\User', 19),
(1, 'App\\Models\\User', 20),
(1, 'App\\Models\\User', 21),
(1, 'App\\Models\\User', 25),
(1, 'App\\Models\\User', 26),
(1, 'App\\Models\\User', 31),
(1, 'App\\Models\\User', 32),
(1, 'App\\Models\\User', 33),
(1, 'App\\Models\\User', 40),
(1, 'App\\Models\\User', 62),
(2, 'App\\Models\\User', 22),
(2, 'App\\Models\\User', 29),
(2, 'App\\Models\\User', 37),
(2, 'App\\Models\\User', 38),
(2, 'App\\Models\\User', 42),
(2, 'App\\Models\\User', 60),
(3, 'App\\Models\\User', 23),
(3, 'App\\Models\\User', 30),
(3, 'App\\Models\\User', 36),
(3, 'App\\Models\\User', 52),
(3, 'App\\Models\\User', 61),
(4, 'App\\Models\\User', 28),
(4, 'App\\Models\\User', 50),
(4, 'App\\Models\\User', 51),
(5, 'App\\Models\\User', 54),
(5, 'App\\Models\\User', 55),
(6, 'App\\Models\\User', 53),
(7, 'App\\Models\\User', 27),
(7, 'App\\Models\\User', 34),
(7, 'App\\Models\\User', 39),
(8, 'App\\Models\\User', 41),
(9, 'App\\Models\\User', 48),
(9, 'App\\Models\\User', 49),
(10, 'App\\Models\\User', 1);

-- --------------------------------------------------------

--
-- Table structure for table `modules`
--

CREATE TABLE `modules` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `is_hidden` tinyint(1) NOT NULL DEFAULT 0,
  `route` varchar(255) DEFAULT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `modules`
--

INSERT INTO `modules` (`id`, `name`, `is_active`, `is_hidden`, `route`, `tenant_id`, `created_at`, `updated_at`) VALUES
(1, 'Patients', 1, 0, 'patients.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(2, 'Doctors', 1, 0, 'doctors.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(3, 'Accountants', 1, 0, 'accountants.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(4, 'Medicines', 1, 0, 'medicines.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(5, 'Nurses', 1, 0, 'nurses.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(6, 'Receptionists', 1, 0, 'receptionists.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(7, 'Lab Technicians', 1, 0, 'lab-technicians.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(8, 'Pharmacists', 1, 0, 'pharmacists.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(9, 'Birth Reports', 1, 0, 'birth-reports.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(10, 'Death Reports', 1, 0, 'death-reports.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(11, 'Investigation Reports', 1, 0, 'investigation-reports.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(12, 'Operation Reports', 1, 0, 'operation-reports.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(13, 'Income', 1, 0, 'incomes.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(14, 'Expense', 1, 0, 'expenses.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(15, 'SMS', 1, 0, 'sms.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(16, 'IPD Patients', 1, 0, 'ipd.patient.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(17, 'OPD Patients', 1, 0, 'opd.patient.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(18, 'Accounts', 1, 0, 'accounts.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(19, 'Employee Payrolls', 1, 0, 'employee-payrolls.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(20, 'Invoices', 1, 0, 'invoices.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(21, 'Payments', 1, 0, 'payments.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(22, 'Payment Reports', 1, 0, 'payment.reports', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(23, 'Advance Payments', 1, 0, 'advanced-payments.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(24, 'Bills', 1, 0, 'bills.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(25, 'Bed Types', 1, 0, 'bed-types.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(26, 'Beds', 1, 0, 'beds.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(27, 'Bed Assigns', 1, 0, 'bed-assigns.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(28, 'Blood Banks', 1, 0, 'blood-banks.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(29, 'Blood Donors', 1, 0, 'blood-donors.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(30, 'Documents', 1, 0, 'documents.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(31, 'Document Types', 1, 0, 'document-types.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(32, 'Services', 1, 0, 'services.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(33, 'Insurances', 1, 0, 'insurances.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(34, 'Packages', 1, 0, 'packages.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(35, 'Ambulances', 1, 0, 'ambulances.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(36, 'Ambulances Calls', 1, 0, 'ambulance-calls.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(37, 'Appointments', 1, 0, 'appointments.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(38, 'Call Logs', 1, 0, 'call_logs.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(39, 'Visitors', 1, 0, 'visitors.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(40, 'Postal Receive', 1, 0, 'receives.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(41, 'Postal Dispatch', 1, 0, 'dispatches.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(42, 'Notice Boards', 1, 0, 'noticeboard', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(43, 'Mail', 1, 0, 'mail', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(44, 'Enquires', 1, 0, 'enquiries', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(45, 'Charge Categories', 1, 0, 'charge-categories.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(46, 'Charges', 1, 0, 'charges.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(47, 'Doctor OPD Charges', 1, 0, 'doctor-opd-charges.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(48, 'Items Categories', 1, 0, 'item-categories.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(49, 'Items', 1, 0, 'items.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(50, 'Item Stocks', 1, 0, 'item.stock.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(51, 'Issued Items', 1, 0, 'issued.item.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(52, 'Diagnosis Categories', 1, 0, 'diagnosis.category.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(53, 'Diagnosis Tests', 1, 0, 'patient.diagnosis.test.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(54, 'Pathology Categories', 1, 0, 'pathology.category.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(55, 'Pathology Tests', 1, 0, 'pathology.test.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(56, 'Radiology Categories', 1, 0, 'radiology.category.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(57, 'Radiology Tests', 1, 0, 'radiology.test.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(58, 'Medicine Categories', 1, 0, 'categories.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(59, 'Medicine Brands', 1, 0, 'brands.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(60, 'Doctor Departments', 1, 0, 'doctor-departments.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(61, 'Schedules', 1, 0, 'schedules.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(62, 'Prescriptions', 1, 0, 'prescriptions.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(63, 'Cases', 1, 0, 'patient-cases.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(64, 'Case Handlers', 1, 0, 'case-handlers.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(65, 'Patient Admissions', 1, 0, 'patient-admissions.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(66, 'My Payrolls', 1, 0, 'payroll', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(67, 'Patient Cases', 1, 0, 'patients.cases', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(68, 'Testimonial', 1, 0, 'testimonials.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(69, 'Blood Donations', 1, 0, 'blood-donations.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(70, 'Blood Issues', 1, 0, 'blood-issues.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(71, 'Live Consultations', 1, 0, 'live.consultation.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(72, 'Live Meetings', 1, 0, 'live.meeting.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(73, 'Vaccinated Patients', 1, 0, 'vaccinated-patients.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(74, 'Vaccinations', 1, 0, 'vaccinations.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(75, 'Purchased Medicine', 1, 0, 'medicine-purchase.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(76, 'Pathology Units', 1, 0, 'pathology.unit.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(77, 'Pathology Parameters', 1, 0, 'pathology.parameter.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(78, 'Immunisation', 1, 0, 'Immunisation.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(79, 'Immunization', 1, 0, 'Immunization.index', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(80, 'Patients', 1, 0, 'patients.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(81, 'Doctors', 1, 0, 'doctors.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(82, 'Accountants', 1, 0, 'accountants.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(83, 'Medicines', 1, 0, 'medicines.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(84, 'Nurses', 1, 0, 'nurses.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(85, 'Receptionists', 1, 0, 'receptionists.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(86, 'Lab Technicians', 1, 0, 'lab-technicians.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(87, 'Pharmacists', 1, 0, 'pharmacists.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(88, 'Birth Reports', 1, 0, 'birth-reports.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(89, 'Death Reports', 1, 0, 'death-reports.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(90, 'Investigation Reports', 1, 0, 'investigation-reports.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(91, 'Operation Reports', 1, 0, 'operation-reports.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(92, 'Income', 1, 0, 'incomes.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(93, 'Expense', 1, 0, 'expenses.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(94, 'SMS', 1, 0, 'sms.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(95, 'IPD Patients', 1, 0, 'ipd.patient.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(96, 'OPD Patients', 1, 0, 'opd.patient.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(97, 'Accounts', 1, 0, 'accounts.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(98, 'Employee Payrolls', 1, 0, 'employee-payrolls.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(99, 'Invoices', 1, 0, 'invoices.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(100, 'Payments', 1, 0, 'payments.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(101, 'Payment Reports', 1, 0, 'payment.reports', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(102, 'Advance Payments', 1, 0, 'advanced-payments.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(103, 'Bills', 1, 0, 'bills.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(104, 'Bed Types', 1, 0, 'bed-types.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(105, 'Beds', 1, 0, 'beds.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(106, 'Bed Assigns', 1, 0, 'bed-assigns.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(107, 'Blood Banks', 1, 0, 'blood-banks.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(108, 'Blood Donors', 1, 0, 'blood-donors.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(109, 'Documents', 1, 0, 'documents.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(110, 'Document Types', 1, 0, 'document-types.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(111, 'Services', 1, 0, 'services.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(112, 'Insurances', 1, 0, 'insurances.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(113, 'Packages', 1, 0, 'packages.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(114, 'Ambulances', 1, 0, 'ambulances.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(115, 'Ambulances Calls', 1, 0, 'ambulance-calls.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(116, 'Appointments', 1, 0, 'appointments.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(117, 'Call Logs', 1, 0, 'call_logs.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(118, 'Visitors', 1, 0, 'visitors.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(119, 'Postal Receive', 1, 0, 'receives.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(120, 'Postal Dispatch', 1, 0, 'dispatches.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(121, 'Notice Boards', 1, 0, 'noticeboard', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(122, 'Mail', 1, 0, 'mail', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(123, 'Enquires', 1, 0, 'enquiries', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(124, 'Charge Categories', 1, 0, 'charge-categories.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(125, 'Charges', 1, 0, 'charges.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(126, 'Doctor OPD Charges', 1, 0, 'doctor-opd-charges.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(127, 'Items Categories', 1, 0, 'item-categories.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(128, 'Items', 1, 0, 'items.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(129, 'Item Stocks', 1, 0, 'item.stock.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(130, 'Issued Items', 1, 0, 'issued.item.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(131, 'Diagnosis Categories', 1, 0, 'diagnosis.category.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(132, 'Diagnosis Tests', 1, 0, 'patient.diagnosis.test.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(133, 'Pathology Categories', 1, 0, 'pathology.category.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(134, 'Pathology Tests', 1, 0, 'pathology.test.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(135, 'Radiology Categories', 1, 0, 'radiology.category.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(136, 'Radiology Tests', 1, 0, 'radiology.test.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(137, 'Medicine Categories', 1, 0, 'categories.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(138, 'Medicine Brands', 1, 0, 'brands.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(139, 'Doctor Departments', 1, 0, 'doctor-departments.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(140, 'Schedules', 1, 0, 'schedules.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(141, 'Prescriptions', 1, 0, 'prescriptions.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(142, 'Cases', 1, 0, 'patient-cases.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(143, 'Case Handlers', 1, 0, 'case-handlers.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(144, 'Patient Admissions', 1, 0, 'patient-admissions.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(145, 'My Payrolls', 1, 0, 'payroll', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(146, 'Patient Cases', 1, 0, 'patients.cases', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(147, 'Testimonial', 1, 0, 'testimonials.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(148, 'Blood Donations', 1, 0, 'blood-donations.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(149, 'Blood Issues', 1, 0, 'blood-issues.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(150, 'Live Consultations', 1, 0, 'live.consultation.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(151, 'Live Meetings', 1, 0, 'live.meeting.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(152, 'Vaccinated Patients', 1, 0, 'vaccinated-patients.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(153, 'Vaccinations', 1, 0, 'vaccinations.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(154, 'Purchased Medicine', 1, 0, 'medicine-purchase.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(155, 'Pathology Units', 1, 0, 'pathology.unit.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(156, 'Pathology Parameters', 1, 0, 'pathology.parameter.index', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(157, 'Patients', 1, 0, 'patients.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(158, 'Doctors', 1, 0, 'doctors.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(159, 'Accountants', 1, 0, 'accountants.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(160, 'Medicines', 1, 0, 'medicines.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(161, 'Nurses', 1, 0, 'nurses.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(162, 'Receptionists', 1, 0, 'receptionists.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(163, 'Lab Technicians', 1, 0, 'lab-technicians.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(164, 'Pharmacists', 1, 0, 'pharmacists.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(165, 'Birth Reports', 1, 0, 'birth-reports.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(166, 'Death Reports', 1, 0, 'death-reports.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(167, 'Investigation Reports', 1, 0, 'investigation-reports.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(168, 'Operation Reports', 1, 0, 'operation-reports.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(169, 'Income', 1, 0, 'incomes.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(170, 'Expense', 1, 0, 'expenses.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(171, 'SMS', 1, 0, 'sms.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(172, 'IPD Patients', 1, 0, 'ipd.patient.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(173, 'OPD Patients', 1, 0, 'opd.patient.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(174, 'Accounts', 1, 0, 'accounts.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(175, 'Employee Payrolls', 1, 0, 'employee-payrolls.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(176, 'Invoices', 1, 0, 'invoices.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(177, 'Payments', 1, 0, 'payments.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(178, 'Payment Reports', 1, 0, 'payment.reports', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(179, 'Advance Payments', 1, 0, 'advanced-payments.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(180, 'Bills', 1, 0, 'bills.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(181, 'Bed Types', 1, 0, 'bed-types.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(182, 'Beds', 1, 0, 'beds.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(183, 'Bed Assigns', 1, 0, 'bed-assigns.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(184, 'Blood Banks', 1, 0, 'blood-banks.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(185, 'Blood Donors', 1, 0, 'blood-donors.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(186, 'Documents', 1, 0, 'documents.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(187, 'Document Types', 1, 0, 'document-types.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(188, 'Services', 1, 0, 'services.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(189, 'Insurances', 1, 0, 'insurances.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(190, 'Packages', 1, 0, 'packages.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(191, 'Ambulances', 1, 0, 'ambulances.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(192, 'Ambulances Calls', 1, 0, 'ambulance-calls.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(193, 'Appointments', 1, 0, 'appointments.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(194, 'Call Logs', 1, 0, 'call_logs.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(195, 'Visitors', 1, 0, 'visitors.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(196, 'Postal Receive', 1, 0, 'receives.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(197, 'Postal Dispatch', 1, 0, 'dispatches.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(198, 'Notice Boards', 1, 0, 'noticeboard', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(199, 'Mail', 1, 0, 'mail', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(200, 'Enquires', 1, 0, 'enquiries', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(201, 'Charge Categories', 1, 0, 'charge-categories.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(202, 'Charges', 1, 0, 'charges.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(203, 'Doctor OPD Charges', 1, 0, 'doctor-opd-charges.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(204, 'Items Categories', 1, 0, 'item-categories.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(205, 'Items', 1, 0, 'items.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(206, 'Item Stocks', 1, 0, 'item.stock.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(207, 'Issued Items', 1, 0, 'issued.item.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(208, 'Diagnosis Categories', 1, 0, 'diagnosis.category.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(209, 'Diagnosis Tests', 1, 0, 'patient.diagnosis.test.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(210, 'Pathology Categories', 1, 0, 'pathology.category.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(211, 'Pathology Tests', 1, 0, 'pathology.test.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(212, 'Radiology Categories', 1, 0, 'radiology.category.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(213, 'Radiology Tests', 1, 0, 'radiology.test.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(214, 'Medicine Categories', 1, 0, 'categories.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(215, 'Medicine Brands', 1, 0, 'brands.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(216, 'Doctor Departments', 1, 0, 'doctor-departments.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(217, 'Schedules', 1, 0, 'schedules.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(218, 'Prescriptions', 1, 0, 'prescriptions.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(219, 'Cases', 1, 0, 'patient-cases.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(220, 'Case Handlers', 1, 0, 'case-handlers.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(221, 'Patient Admissions', 1, 0, 'patient-admissions.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(222, 'My Payrolls', 1, 0, 'payroll', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(223, 'Patient Cases', 1, 0, 'patients.cases', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(224, 'Testimonial', 1, 0, 'testimonials.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(225, 'Blood Donations', 1, 0, 'blood-donations.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(226, 'Blood Issues', 1, 0, 'blood-issues.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(227, 'Live Consultations', 1, 0, 'live.consultation.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(228, 'Live Meetings', 1, 0, 'live.meeting.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(229, 'Vaccinated Patients', 1, 0, 'vaccinated-patients.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(230, 'Vaccinations', 1, 0, 'vaccinations.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(231, 'Purchased Medicine', 1, 0, 'medicine-purchase.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:02', '2025-06-05 23:11:02'),
(232, 'Pathology Units', 1, 0, 'pathology.unit.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:02', '2025-06-05 23:11:02'),
(233, 'Pathology Parameters', 1, 0, 'pathology.parameter.index', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:02', '2025-06-05 23:11:02'),
(234, 'Patients', 1, 0, 'patients.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(235, 'Doctors', 1, 0, 'doctors.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(236, 'Accountants', 1, 0, 'accountants.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(237, 'Medicines', 1, 0, 'medicines.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(238, 'Nurses', 1, 0, 'nurses.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(239, 'Receptionists', 1, 0, 'receptionists.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(240, 'Lab Technicians', 1, 0, 'lab-technicians.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(241, 'Pharmacists', 1, 0, 'pharmacists.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(242, 'Birth Reports', 1, 0, 'birth-reports.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(243, 'Death Reports', 1, 0, 'death-reports.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(244, 'Investigation Reports', 1, 0, 'investigation-reports.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(245, 'Operation Reports', 1, 0, 'operation-reports.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(246, 'Income', 1, 0, 'incomes.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(247, 'Expense', 1, 0, 'expenses.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(248, 'SMS', 1, 0, 'sms.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(249, 'IPD Patients', 1, 0, 'ipd.patient.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(250, 'OPD Patients', 1, 0, 'opd.patient.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(251, 'Accounts', 1, 0, 'accounts.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(252, 'Employee Payrolls', 1, 0, 'employee-payrolls.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(253, 'Invoices', 1, 0, 'invoices.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(254, 'Payments', 1, 0, 'payments.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(255, 'Payment Reports', 1, 0, 'payment.reports', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(256, 'Advance Payments', 1, 0, 'advanced-payments.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(257, 'Bills', 1, 0, 'bills.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(258, 'Bed Types', 1, 0, 'bed-types.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(259, 'Beds', 1, 0, 'beds.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(260, 'Bed Assigns', 1, 0, 'bed-assigns.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(261, 'Blood Banks', 1, 0, 'blood-banks.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(262, 'Blood Donors', 1, 0, 'blood-donors.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(263, 'Documents', 1, 0, 'documents.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(264, 'Document Types', 1, 0, 'document-types.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(265, 'Services', 1, 0, 'services.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(266, 'Insurances', 1, 0, 'insurances.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(267, 'Packages', 1, 0, 'packages.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(268, 'Ambulances', 1, 0, 'ambulances.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(269, 'Ambulances Calls', 1, 0, 'ambulance-calls.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(270, 'Appointments', 1, 0, 'appointments.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(271, 'Call Logs', 1, 0, 'call_logs.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(272, 'Visitors', 1, 0, 'visitors.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(273, 'Postal Receive', 1, 0, 'receives.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(274, 'Postal Dispatch', 1, 0, 'dispatches.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(275, 'Notice Boards', 1, 0, 'noticeboard', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(276, 'Mail', 1, 0, 'mail', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(277, 'Enquires', 1, 0, 'enquiries', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(278, 'Charge Categories', 1, 0, 'charge-categories.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(279, 'Charges', 1, 0, 'charges.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(280, 'Doctor OPD Charges', 1, 0, 'doctor-opd-charges.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(281, 'Items Categories', 1, 0, 'item-categories.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(282, 'Items', 1, 0, 'items.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(283, 'Item Stocks', 1, 0, 'item.stock.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(284, 'Issued Items', 1, 0, 'issued.item.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(285, 'Diagnosis Categories', 1, 0, 'diagnosis.category.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(286, 'Diagnosis Tests', 1, 0, 'patient.diagnosis.test.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(287, 'Pathology Categories', 1, 0, 'pathology.category.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(288, 'Pathology Tests', 1, 0, 'pathology.test.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(289, 'Radiology Categories', 1, 0, 'radiology.category.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(290, 'Radiology Tests', 1, 0, 'radiology.test.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(291, 'Medicine Categories', 1, 0, 'categories.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(292, 'Medicine Brands', 1, 0, 'brands.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(293, 'Doctor Departments', 1, 0, 'doctor-departments.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(294, 'Schedules', 1, 0, 'schedules.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(295, 'Prescriptions', 1, 0, 'prescriptions.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(296, 'Cases', 1, 0, 'patient-cases.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(297, 'Case Handlers', 1, 0, 'case-handlers.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(298, 'Patient Admissions', 1, 0, 'patient-admissions.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(299, 'My Payrolls', 1, 0, 'payroll', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(300, 'Patient Cases', 1, 0, 'patients.cases', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(301, 'Testimonial', 1, 0, 'testimonials.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(302, 'Blood Donations', 1, 0, 'blood-donations.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(303, 'Blood Issues', 1, 0, 'blood-issues.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(304, 'Live Consultations', 1, 0, 'live.consultation.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(305, 'Live Meetings', 1, 0, 'live.meeting.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(306, 'Vaccinated Patients', 1, 0, 'vaccinated-patients.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(307, 'Vaccinations', 1, 0, 'vaccinations.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(308, 'Purchased Medicine', 1, 0, 'medicine-purchase.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(309, 'Pathology Units', 1, 0, 'pathology.unit.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(310, 'Pathology Parameters', 1, 0, 'pathology.parameter.index', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(311, 'Patients', 1, 0, 'patients.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(312, 'Doctors', 1, 0, 'doctors.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(313, 'Accountants', 1, 0, 'accountants.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(314, 'Medicines', 1, 0, 'medicines.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(315, 'Nurses', 1, 0, 'nurses.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(316, 'Receptionists', 1, 0, 'receptionists.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(317, 'Lab Technicians', 1, 0, 'lab-technicians.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(318, 'Pharmacists', 1, 0, 'pharmacists.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(319, 'Birth Reports', 1, 0, 'birth-reports.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(320, 'Death Reports', 1, 0, 'death-reports.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(321, 'Investigation Reports', 1, 0, 'investigation-reports.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(322, 'Operation Reports', 1, 0, 'operation-reports.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(323, 'Income', 1, 0, 'incomes.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(324, 'Expense', 1, 0, 'expenses.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(325, 'SMS', 1, 0, 'sms.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(326, 'IPD Patients', 1, 0, 'ipd.patient.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(327, 'OPD Patients', 1, 0, 'opd.patient.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(328, 'Accounts', 1, 0, 'accounts.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(329, 'Employee Payrolls', 1, 0, 'employee-payrolls.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(330, 'Invoices', 1, 0, 'invoices.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(331, 'Payments', 1, 0, 'payments.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(332, 'Payment Reports', 1, 0, 'payment.reports', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(333, 'Advance Payments', 1, 0, 'advanced-payments.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(334, 'Bills', 1, 0, 'bills.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(335, 'Bed Types', 1, 0, 'bed-types.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(336, 'Beds', 1, 0, 'beds.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(337, 'Bed Assigns', 1, 0, 'bed-assigns.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(338, 'Blood Banks', 1, 0, 'blood-banks.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(339, 'Blood Donors', 1, 0, 'blood-donors.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(340, 'Documents', 1, 0, 'documents.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(341, 'Document Types', 1, 0, 'document-types.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(342, 'Services', 1, 0, 'services.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(343, 'Insurances', 1, 0, 'insurances.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(344, 'Packages', 1, 0, 'packages.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(345, 'Ambulances', 1, 0, 'ambulances.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(346, 'Ambulances Calls', 1, 0, 'ambulance-calls.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(347, 'Appointments', 1, 0, 'appointments.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(348, 'Call Logs', 1, 0, 'call_logs.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(349, 'Visitors', 1, 0, 'visitors.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(350, 'Postal Receive', 1, 0, 'receives.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(351, 'Postal Dispatch', 1, 0, 'dispatches.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(352, 'Notice Boards', 1, 0, 'noticeboard', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(353, 'Mail', 1, 0, 'mail', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(354, 'Enquires', 1, 0, 'enquiries', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(355, 'Charge Categories', 1, 0, 'charge-categories.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(356, 'Charges', 1, 0, 'charges.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(357, 'Doctor OPD Charges', 1, 0, 'doctor-opd-charges.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(358, 'Items Categories', 1, 0, 'item-categories.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(359, 'Items', 1, 0, 'items.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(360, 'Item Stocks', 1, 0, 'item.stock.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(361, 'Issued Items', 1, 0, 'issued.item.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(362, 'Diagnosis Categories', 1, 0, 'diagnosis.category.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(363, 'Diagnosis Tests', 1, 0, 'patient.diagnosis.test.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(364, 'Pathology Categories', 1, 0, 'pathology.category.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(365, 'Pathology Tests', 1, 0, 'pathology.test.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(366, 'Radiology Categories', 1, 0, 'radiology.category.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(367, 'Radiology Tests', 1, 0, 'radiology.test.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(368, 'Medicine Categories', 1, 0, 'categories.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(369, 'Medicine Brands', 1, 0, 'brands.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(370, 'Doctor Departments', 1, 0, 'doctor-departments.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(371, 'Schedules', 1, 0, 'schedules.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(372, 'Prescriptions', 1, 0, 'prescriptions.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(373, 'Cases', 1, 0, 'patient-cases.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(374, 'Case Handlers', 1, 0, 'case-handlers.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(375, 'Patient Admissions', 1, 0, 'patient-admissions.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(376, 'My Payrolls', 1, 0, 'payroll', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(377, 'Patient Cases', 1, 0, 'patients.cases', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(378, 'Testimonial', 1, 0, 'testimonials.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(379, 'Blood Donations', 1, 0, 'blood-donations.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(380, 'Blood Issues', 1, 0, 'blood-issues.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(381, 'Live Consultations', 1, 0, 'live.consultation.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(382, 'Live Meetings', 1, 0, 'live.meeting.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(383, 'Vaccinated Patients', 1, 0, 'vaccinated-patients.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(384, 'Vaccinations', 1, 0, 'vaccinations.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(385, 'Purchased Medicine', 1, 0, 'medicine-purchase.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(386, 'Pathology Units', 1, 0, 'pathology.unit.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(387, 'Pathology Parameters', 1, 0, 'pathology.parameter.index', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(388, 'Patients', 1, 0, 'patients.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(389, 'Doctors', 1, 0, 'doctors.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(390, 'Accountants', 1, 0, 'accountants.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(391, 'Medicines', 1, 0, 'medicines.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32');
INSERT INTO `modules` (`id`, `name`, `is_active`, `is_hidden`, `route`, `tenant_id`, `created_at`, `updated_at`) VALUES
(392, 'Nurses', 1, 0, 'nurses.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(393, 'Receptionists', 1, 0, 'receptionists.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(394, 'Lab Technicians', 1, 0, 'lab-technicians.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(395, 'Pharmacists', 1, 0, 'pharmacists.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(396, 'Birth Reports', 1, 0, 'birth-reports.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(397, 'Death Reports', 1, 0, 'death-reports.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(398, 'Investigation Reports', 1, 0, 'investigation-reports.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(399, 'Operation Reports', 1, 0, 'operation-reports.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(400, 'Income', 1, 0, 'incomes.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(401, 'Expense', 1, 0, 'expenses.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(402, 'SMS', 1, 0, 'sms.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(403, 'IPD Patients', 1, 0, 'ipd.patient.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(404, 'OPD Patients', 1, 0, 'opd.patient.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(405, 'Accounts', 1, 0, 'accounts.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(406, 'Employee Payrolls', 1, 0, 'employee-payrolls.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(407, 'Invoices', 1, 0, 'invoices.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(408, 'Payments', 1, 0, 'payments.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(409, 'Payment Reports', 1, 0, 'payment.reports', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(410, 'Advance Payments', 1, 0, 'advanced-payments.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(411, 'Bills', 1, 0, 'bills.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(412, 'Bed Types', 1, 0, 'bed-types.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(413, 'Beds', 1, 0, 'beds.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(414, 'Bed Assigns', 1, 0, 'bed-assigns.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(415, 'Blood Banks', 1, 0, 'blood-banks.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(416, 'Blood Donors', 1, 0, 'blood-donors.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(417, 'Documents', 1, 0, 'documents.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(418, 'Document Types', 1, 0, 'document-types.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(419, 'Services', 1, 0, 'services.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(420, 'Insurances', 1, 0, 'insurances.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(421, 'Packages', 1, 0, 'packages.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(422, 'Ambulances', 1, 0, 'ambulances.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(423, 'Ambulances Calls', 1, 0, 'ambulance-calls.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(424, 'Appointments', 1, 0, 'appointments.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(425, 'Call Logs', 1, 0, 'call_logs.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(426, 'Visitors', 1, 0, 'visitors.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(427, 'Postal Receive', 1, 0, 'receives.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(428, 'Postal Dispatch', 1, 0, 'dispatches.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(429, 'Notice Boards', 1, 0, 'noticeboard', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(430, 'Mail', 1, 0, 'mail', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(431, 'Enquires', 1, 0, 'enquiries', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(432, 'Charge Categories', 1, 0, 'charge-categories.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(433, 'Charges', 1, 0, 'charges.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(434, 'Doctor OPD Charges', 1, 0, 'doctor-opd-charges.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(435, 'Items Categories', 1, 0, 'item-categories.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(436, 'Items', 1, 0, 'items.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(437, 'Item Stocks', 1, 0, 'item.stock.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(438, 'Issued Items', 1, 0, 'issued.item.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(439, 'Diagnosis Categories', 1, 0, 'diagnosis.category.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(440, 'Diagnosis Tests', 1, 0, 'patient.diagnosis.test.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(441, 'Pathology Categories', 1, 0, 'pathology.category.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(442, 'Pathology Tests', 1, 0, 'pathology.test.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(443, 'Radiology Categories', 1, 0, 'radiology.category.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(444, 'Radiology Tests', 1, 0, 'radiology.test.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(445, 'Medicine Categories', 1, 0, 'categories.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(446, 'Medicine Brands', 1, 0, 'brands.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(447, 'Doctor Departments', 1, 0, 'doctor-departments.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(448, 'Schedules', 1, 0, 'schedules.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(449, 'Prescriptions', 1, 0, 'prescriptions.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(450, 'Cases', 1, 0, 'patient-cases.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(451, 'Case Handlers', 1, 0, 'case-handlers.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(452, 'Patient Admissions', 1, 0, 'patient-admissions.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(453, 'My Payrolls', 1, 0, 'payroll', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(454, 'Patient Cases', 1, 0, 'patients.cases', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(455, 'Testimonial', 1, 0, 'testimonials.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(456, 'Blood Donations', 1, 0, 'blood-donations.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(457, 'Blood Issues', 1, 0, 'blood-issues.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(458, 'Live Consultations', 1, 0, 'live.consultation.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(459, 'Live Meetings', 1, 0, 'live.meeting.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(460, 'Vaccinated Patients', 1, 0, 'vaccinated-patients.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(461, 'Vaccinations', 1, 0, 'vaccinations.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(462, 'Purchased Medicine', 1, 0, 'medicine-purchase.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(463, 'Pathology Units', 1, 0, 'pathology.unit.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(464, 'Pathology Parameters', 1, 0, 'pathology.parameter.index', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(465, 'Patients', 1, 0, 'patients.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(466, 'Doctors', 1, 0, 'doctors.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(467, 'Accountants', 1, 0, 'accountants.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(468, 'Medicines', 1, 0, 'medicines.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(469, 'Nurses', 1, 0, 'nurses.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(470, 'Receptionists', 1, 0, 'receptionists.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(471, 'Lab Technicians', 1, 0, 'lab-technicians.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(472, 'Pharmacists', 1, 0, 'pharmacists.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(473, 'Birth Reports', 1, 0, 'birth-reports.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(474, 'Death Reports', 1, 0, 'death-reports.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(475, 'Investigation Reports', 1, 0, 'investigation-reports.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(476, 'Operation Reports', 1, 0, 'operation-reports.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(477, 'Income', 1, 0, 'incomes.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(478, 'Expense', 1, 0, 'expenses.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(479, 'SMS', 1, 0, 'sms.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(480, 'IPD Patients', 1, 0, 'ipd.patient.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(481, 'OPD Patients', 1, 0, 'opd.patient.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(482, 'Accounts', 1, 0, 'accounts.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(483, 'Employee Payrolls', 1, 0, 'employee-payrolls.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(484, 'Invoices', 1, 0, 'invoices.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(485, 'Payments', 1, 0, 'payments.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(486, 'Payment Reports', 1, 0, 'payment.reports', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(487, 'Advance Payments', 1, 0, 'advanced-payments.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(488, 'Bills', 1, 0, 'bills.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(489, 'Bed Types', 1, 0, 'bed-types.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(490, 'Beds', 1, 0, 'beds.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(491, 'Bed Assigns', 1, 0, 'bed-assigns.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(492, 'Blood Banks', 1, 0, 'blood-banks.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(493, 'Blood Donors', 1, 0, 'blood-donors.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(494, 'Documents', 1, 0, 'documents.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(495, 'Document Types', 1, 0, 'document-types.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(496, 'Services', 1, 0, 'services.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(497, 'Insurances', 1, 0, 'insurances.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(498, 'Packages', 1, 0, 'packages.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(499, 'Ambulances', 1, 0, 'ambulances.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(500, 'Ambulances Calls', 1, 0, 'ambulance-calls.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(501, 'Appointments', 1, 0, 'appointments.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(502, 'Call Logs', 1, 0, 'call_logs.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(503, 'Visitors', 1, 0, 'visitors.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(504, 'Postal Receive', 1, 0, 'receives.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(505, 'Postal Dispatch', 1, 0, 'dispatches.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(506, 'Notice Boards', 1, 0, 'noticeboard', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(507, 'Mail', 1, 0, 'mail', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(508, 'Enquires', 1, 0, 'enquiries', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(509, 'Charge Categories', 1, 0, 'charge-categories.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(510, 'Charges', 1, 0, 'charges.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(511, 'Doctor OPD Charges', 1, 0, 'doctor-opd-charges.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(512, 'Items Categories', 1, 0, 'item-categories.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(513, 'Items', 1, 0, 'items.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(514, 'Item Stocks', 1, 0, 'item.stock.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(515, 'Issued Items', 1, 0, 'issued.item.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(516, 'Diagnosis Categories', 1, 0, 'diagnosis.category.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(517, 'Diagnosis Tests', 1, 0, 'patient.diagnosis.test.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(518, 'Pathology Categories', 1, 0, 'pathology.category.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(519, 'Pathology Tests', 1, 0, 'pathology.test.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(520, 'Radiology Categories', 1, 0, 'radiology.category.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(521, 'Radiology Tests', 1, 0, 'radiology.test.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(522, 'Medicine Categories', 1, 0, 'categories.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(523, 'Medicine Brands', 1, 0, 'brands.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(524, 'Doctor Departments', 1, 0, 'doctor-departments.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(525, 'Schedules', 1, 0, 'schedules.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(526, 'Prescriptions', 1, 0, 'prescriptions.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(527, 'Cases', 1, 0, 'patient-cases.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(528, 'Case Handlers', 1, 0, 'case-handlers.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(529, 'Patient Admissions', 1, 0, 'patient-admissions.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(530, 'My Payrolls', 1, 0, 'payroll', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(531, 'Patient Cases', 1, 0, 'patients.cases', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(532, 'Testimonial', 1, 0, 'testimonials.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(533, 'Blood Donations', 1, 0, 'blood-donations.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(534, 'Blood Issues', 1, 0, 'blood-issues.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(535, 'Live Consultations', 1, 0, 'live.consultation.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(536, 'Live Meetings', 1, 0, 'live.meeting.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(537, 'Vaccinated Patients', 1, 0, 'vaccinated-patients.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(538, 'Vaccinations', 1, 0, 'vaccinations.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(539, 'Purchased Medicine', 1, 0, 'medicine-purchase.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(540, 'Pathology Units', 1, 0, 'pathology.unit.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(541, 'Pathology Parameters', 1, 0, 'pathology.parameter.index', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(542, 'Patients', 1, 0, 'patients.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(543, 'Doctors', 1, 0, 'doctors.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(544, 'Accountants', 1, 0, 'accountants.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(545, 'Medicines', 1, 0, 'medicines.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(546, 'Nurses', 1, 0, 'nurses.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(547, 'Receptionists', 1, 0, 'receptionists.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(548, 'Lab Technicians', 1, 0, 'lab-technicians.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(549, 'Pharmacists', 1, 0, 'pharmacists.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(550, 'Birth Reports', 1, 0, 'birth-reports.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(551, 'Death Reports', 1, 0, 'death-reports.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(552, 'Investigation Reports', 1, 0, 'investigation-reports.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(553, 'Operation Reports', 1, 0, 'operation-reports.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(554, 'Income', 1, 0, 'incomes.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(555, 'Expense', 1, 0, 'expenses.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(556, 'SMS', 1, 0, 'sms.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(557, 'IPD Patients', 1, 0, 'ipd.patient.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(558, 'OPD Patients', 1, 0, 'opd.patient.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(559, 'Accounts', 1, 0, 'accounts.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(560, 'Employee Payrolls', 1, 0, 'employee-payrolls.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(561, 'Invoices', 1, 0, 'invoices.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(562, 'Payments', 1, 0, 'payments.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(563, 'Payment Reports', 1, 0, 'payment.reports', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(564, 'Advance Payments', 1, 0, 'advanced-payments.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(565, 'Bills', 1, 0, 'bills.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(566, 'Bed Types', 1, 0, 'bed-types.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(567, 'Beds', 1, 0, 'beds.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(568, 'Bed Assigns', 1, 0, 'bed-assigns.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(569, 'Blood Banks', 1, 0, 'blood-banks.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(570, 'Blood Donors', 1, 0, 'blood-donors.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(571, 'Documents', 1, 0, 'documents.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(572, 'Document Types', 1, 0, 'document-types.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(573, 'Services', 1, 0, 'services.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(574, 'Insurances', 1, 0, 'insurances.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(575, 'Packages', 1, 0, 'packages.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(576, 'Ambulances', 1, 0, 'ambulances.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(577, 'Ambulances Calls', 1, 0, 'ambulance-calls.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(578, 'Appointments', 1, 0, 'appointments.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(579, 'Call Logs', 1, 0, 'call_logs.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(580, 'Visitors', 1, 0, 'visitors.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(581, 'Postal Receive', 1, 0, 'receives.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(582, 'Postal Dispatch', 1, 0, 'dispatches.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(583, 'Notice Boards', 1, 0, 'noticeboard', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(584, 'Mail', 1, 0, 'mail', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(585, 'Enquires', 1, 0, 'enquiries', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(586, 'Charge Categories', 1, 0, 'charge-categories.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(587, 'Charges', 1, 0, 'charges.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(588, 'Doctor OPD Charges', 1, 0, 'doctor-opd-charges.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(589, 'Items Categories', 1, 0, 'item-categories.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(590, 'Items', 1, 0, 'items.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(591, 'Item Stocks', 1, 0, 'item.stock.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(592, 'Issued Items', 1, 0, 'issued.item.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(593, 'Diagnosis Categories', 1, 0, 'diagnosis.category.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(594, 'Diagnosis Tests', 1, 0, 'patient.diagnosis.test.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(595, 'Pathology Categories', 1, 0, 'pathology.category.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(596, 'Pathology Tests', 1, 0, 'pathology.test.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(597, 'Radiology Categories', 1, 0, 'radiology.category.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(598, 'Radiology Tests', 1, 0, 'radiology.test.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(599, 'Medicine Categories', 1, 0, 'categories.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(600, 'Medicine Brands', 1, 0, 'brands.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(601, 'Doctor Departments', 1, 0, 'doctor-departments.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(602, 'Schedules', 1, 0, 'schedules.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(603, 'Prescriptions', 1, 0, 'prescriptions.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(604, 'Cases', 1, 0, 'patient-cases.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(605, 'Case Handlers', 1, 0, 'case-handlers.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(606, 'Patient Admissions', 1, 0, 'patient-admissions.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(607, 'My Payrolls', 1, 0, 'payroll', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(608, 'Patient Cases', 1, 0, 'patients.cases', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(609, 'Testimonial', 1, 0, 'testimonials.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(610, 'Blood Donations', 1, 0, 'blood-donations.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(611, 'Blood Issues', 1, 0, 'blood-issues.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(612, 'Live Consultations', 1, 0, 'live.consultation.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(613, 'Live Meetings', 1, 0, 'live.meeting.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(614, 'Vaccinated Patients', 1, 0, 'vaccinated-patients.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(615, 'Vaccinations', 1, 0, 'vaccinations.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(616, 'Purchased Medicine', 1, 0, 'medicine-purchase.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(617, 'Pathology Units', 1, 0, 'pathology.unit.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(618, 'Pathology Parameters', 1, 0, 'pathology.parameter.index', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(619, 'Patients', 1, 0, 'patients.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(620, 'Doctors', 1, 0, 'doctors.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(621, 'Accountants', 1, 0, 'accountants.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(622, 'Medicines', 1, 0, 'medicines.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(623, 'Nurses', 1, 0, 'nurses.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(624, 'Receptionists', 1, 0, 'receptionists.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(625, 'Lab Technicians', 1, 0, 'lab-technicians.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(626, 'Pharmacists', 1, 0, 'pharmacists.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(627, 'Birth Reports', 1, 0, 'birth-reports.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(628, 'Death Reports', 1, 0, 'death-reports.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(629, 'Investigation Reports', 1, 0, 'investigation-reports.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(630, 'Operation Reports', 1, 0, 'operation-reports.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(631, 'Income', 1, 0, 'incomes.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(632, 'Expense', 1, 0, 'expenses.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(633, 'SMS', 1, 0, 'sms.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(634, 'IPD Patients', 1, 0, 'ipd.patient.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(635, 'OPD Patients', 1, 0, 'opd.patient.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(636, 'Accounts', 1, 0, 'accounts.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(637, 'Employee Payrolls', 1, 0, 'employee-payrolls.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(638, 'Invoices', 1, 0, 'invoices.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(639, 'Payments', 1, 0, 'payments.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(640, 'Payment Reports', 1, 0, 'payment.reports', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(641, 'Advance Payments', 1, 0, 'advanced-payments.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(642, 'Bills', 1, 0, 'bills.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(643, 'Bed Types', 1, 0, 'bed-types.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(644, 'Beds', 1, 0, 'beds.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(645, 'Bed Assigns', 1, 0, 'bed-assigns.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(646, 'Blood Banks', 1, 0, 'blood-banks.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(647, 'Blood Donors', 1, 0, 'blood-donors.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(648, 'Documents', 1, 0, 'documents.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(649, 'Document Types', 1, 0, 'document-types.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(650, 'Services', 1, 0, 'services.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(651, 'Insurances', 1, 0, 'insurances.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(652, 'Packages', 1, 0, 'packages.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(653, 'Ambulances', 1, 0, 'ambulances.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(654, 'Ambulances Calls', 1, 0, 'ambulance-calls.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(655, 'Appointments', 1, 0, 'appointments.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(656, 'Call Logs', 1, 0, 'call_logs.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(657, 'Visitors', 1, 0, 'visitors.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(658, 'Postal Receive', 1, 0, 'receives.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(659, 'Postal Dispatch', 1, 0, 'dispatches.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(660, 'Notice Boards', 1, 0, 'noticeboard', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(661, 'Mail', 1, 0, 'mail', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(662, 'Enquires', 1, 0, 'enquiries', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(663, 'Charge Categories', 1, 0, 'charge-categories.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(664, 'Charges', 1, 0, 'charges.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(665, 'Doctor OPD Charges', 1, 0, 'doctor-opd-charges.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(666, 'Items Categories', 1, 0, 'item-categories.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(667, 'Items', 1, 0, 'items.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(668, 'Item Stocks', 1, 0, 'item.stock.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(669, 'Issued Items', 1, 0, 'issued.item.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(670, 'Diagnosis Categories', 1, 0, 'diagnosis.category.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(671, 'Diagnosis Tests', 1, 0, 'patient.diagnosis.test.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(672, 'Pathology Categories', 1, 0, 'pathology.category.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(673, 'Pathology Tests', 1, 0, 'pathology.test.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(674, 'Radiology Categories', 1, 0, 'radiology.category.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(675, 'Radiology Tests', 1, 0, 'radiology.test.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(676, 'Medicine Categories', 1, 0, 'categories.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(677, 'Medicine Brands', 1, 0, 'brands.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(678, 'Doctor Departments', 1, 0, 'doctor-departments.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(679, 'Schedules', 1, 0, 'schedules.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(680, 'Prescriptions', 1, 0, 'prescriptions.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(681, 'Cases', 1, 0, 'patient-cases.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(682, 'Case Handlers', 1, 0, 'case-handlers.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(683, 'Patient Admissions', 1, 0, 'patient-admissions.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(684, 'My Payrolls', 1, 0, 'payroll', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(685, 'Patient Cases', 1, 0, 'patients.cases', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(686, 'Testimonial', 1, 0, 'testimonials.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(687, 'Blood Donations', 1, 0, 'blood-donations.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(688, 'Blood Issues', 1, 0, 'blood-issues.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(689, 'Live Consultations', 1, 0, 'live.consultation.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(690, 'Live Meetings', 1, 0, 'live.meeting.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(691, 'Vaccinated Patients', 1, 0, 'vaccinated-patients.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(692, 'Vaccinations', 1, 0, 'vaccinations.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(693, 'Purchased Medicine', 1, 0, 'medicine-purchase.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(694, 'Pathology Units', 1, 0, 'pathology.unit.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(695, 'Pathology Parameters', 1, 0, 'pathology.parameter.index', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(696, 'Patients', 1, 0, 'patients.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(697, 'Doctors', 1, 0, 'doctors.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(698, 'Accountants', 1, 0, 'accountants.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(699, 'Medicines', 1, 0, 'medicines.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(700, 'Nurses', 1, 0, 'nurses.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(701, 'Receptionists', 1, 0, 'receptionists.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(702, 'Lab Technicians', 1, 0, 'lab-technicians.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(703, 'Pharmacists', 1, 0, 'pharmacists.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(704, 'Birth Reports', 1, 0, 'birth-reports.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(705, 'Death Reports', 1, 0, 'death-reports.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(706, 'Investigation Reports', 1, 0, 'investigation-reports.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(707, 'Operation Reports', 1, 0, 'operation-reports.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(708, 'Income', 1, 0, 'incomes.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(709, 'Expense', 1, 0, 'expenses.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(710, 'SMS', 1, 0, 'sms.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(711, 'IPD Patients', 1, 0, 'ipd.patient.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(712, 'OPD Patients', 1, 0, 'opd.patient.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(713, 'Accounts', 1, 0, 'accounts.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(714, 'Employee Payrolls', 1, 0, 'employee-payrolls.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(715, 'Invoices', 1, 0, 'invoices.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(716, 'Payments', 1, 0, 'payments.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(717, 'Payment Reports', 1, 0, 'payment.reports', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(718, 'Advance Payments', 1, 0, 'advanced-payments.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(719, 'Bills', 1, 0, 'bills.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(720, 'Bed Types', 1, 0, 'bed-types.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(721, 'Beds', 1, 0, 'beds.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(722, 'Bed Assigns', 1, 0, 'bed-assigns.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(723, 'Blood Banks', 1, 0, 'blood-banks.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(724, 'Blood Donors', 1, 0, 'blood-donors.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(725, 'Documents', 1, 0, 'documents.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(726, 'Document Types', 1, 0, 'document-types.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(727, 'Services', 1, 0, 'services.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(728, 'Insurances', 1, 0, 'insurances.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(729, 'Packages', 1, 0, 'packages.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(730, 'Ambulances', 1, 0, 'ambulances.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(731, 'Ambulances Calls', 1, 0, 'ambulance-calls.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(732, 'Appointments', 1, 0, 'appointments.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(733, 'Call Logs', 1, 0, 'call_logs.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(734, 'Visitors', 1, 0, 'visitors.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(735, 'Postal Receive', 1, 0, 'receives.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(736, 'Postal Dispatch', 1, 0, 'dispatches.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(737, 'Notice Boards', 1, 0, 'noticeboard', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(738, 'Mail', 1, 0, 'mail', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(739, 'Enquires', 1, 0, 'enquiries', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(740, 'Charge Categories', 1, 0, 'charge-categories.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(741, 'Charges', 1, 0, 'charges.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(742, 'Doctor OPD Charges', 1, 0, 'doctor-opd-charges.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(743, 'Items Categories', 1, 0, 'item-categories.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(744, 'Items', 1, 0, 'items.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(745, 'Item Stocks', 1, 0, 'item.stock.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(746, 'Issued Items', 1, 0, 'issued.item.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(747, 'Diagnosis Categories', 1, 0, 'diagnosis.category.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(748, 'Diagnosis Tests', 1, 0, 'patient.diagnosis.test.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(749, 'Pathology Categories', 1, 0, 'pathology.category.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(750, 'Pathology Tests', 1, 0, 'pathology.test.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(751, 'Radiology Categories', 1, 0, 'radiology.category.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(752, 'Radiology Tests', 1, 0, 'radiology.test.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(753, 'Medicine Categories', 1, 0, 'categories.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(754, 'Medicine Brands', 1, 0, 'brands.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(755, 'Doctor Departments', 1, 0, 'doctor-departments.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(756, 'Schedules', 1, 0, 'schedules.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(757, 'Prescriptions', 1, 0, 'prescriptions.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(758, 'Cases', 1, 0, 'patient-cases.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(759, 'Case Handlers', 1, 0, 'case-handlers.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(760, 'Patient Admissions', 1, 0, 'patient-admissions.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(761, 'My Payrolls', 1, 0, 'payroll', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27');
INSERT INTO `modules` (`id`, `name`, `is_active`, `is_hidden`, `route`, `tenant_id`, `created_at`, `updated_at`) VALUES
(762, 'Patient Cases', 1, 0, 'patients.cases', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(763, 'Testimonial', 1, 0, 'testimonials.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(764, 'Blood Donations', 1, 0, 'blood-donations.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(765, 'Blood Issues', 1, 0, 'blood-issues.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(766, 'Live Consultations', 1, 0, 'live.consultation.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(767, 'Live Meetings', 1, 0, 'live.meeting.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(768, 'Vaccinated Patients', 1, 0, 'vaccinated-patients.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(769, 'Vaccinations', 1, 0, 'vaccinations.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(770, 'Purchased Medicine', 1, 0, 'medicine-purchase.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(771, 'Pathology Units', 1, 0, 'pathology.unit.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(772, 'Pathology Parameters', 1, 0, 'pathology.parameter.index', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(773, 'Patients', 1, 0, 'patients.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(774, 'Doctors', 1, 0, 'doctors.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(775, 'Accountants', 1, 0, 'accountants.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(776, 'Medicines', 1, 0, 'medicines.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(777, 'Nurses', 1, 0, 'nurses.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(778, 'Receptionists', 1, 0, 'receptionists.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(779, 'Lab Technicians', 1, 0, 'lab-technicians.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(780, 'Pharmacists', 1, 0, 'pharmacists.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(781, 'Birth Reports', 1, 0, 'birth-reports.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(782, 'Death Reports', 1, 0, 'death-reports.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(783, 'Investigation Reports', 1, 0, 'investigation-reports.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(784, 'Operation Reports', 1, 0, 'operation-reports.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(785, 'Income', 1, 0, 'incomes.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(786, 'Expense', 1, 0, 'expenses.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(787, 'SMS', 1, 0, 'sms.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(788, 'IPD Patients', 1, 0, 'ipd.patient.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(789, 'OPD Patients', 1, 0, 'opd.patient.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(790, 'Accounts', 1, 0, 'accounts.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(791, 'Employee Payrolls', 1, 0, 'employee-payrolls.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(792, 'Invoices', 1, 0, 'invoices.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(793, 'Payments', 1, 0, 'payments.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(794, 'Payment Reports', 1, 0, 'payment.reports', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(795, 'Advance Payments', 1, 0, 'advanced-payments.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(796, 'Bills', 1, 0, 'bills.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(797, 'Bed Types', 1, 0, 'bed-types.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(798, 'Beds', 1, 0, 'beds.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(799, 'Bed Assigns', 1, 0, 'bed-assigns.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(800, 'Blood Banks', 1, 0, 'blood-banks.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(801, 'Blood Donors', 1, 0, 'blood-donors.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(802, 'Documents', 1, 0, 'documents.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(803, 'Document Types', 1, 0, 'document-types.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(804, 'Services', 1, 0, 'services.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(805, 'Insurances', 1, 0, 'insurances.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(806, 'Packages', 1, 0, 'packages.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(807, 'Ambulances', 1, 0, 'ambulances.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(808, 'Ambulances Calls', 1, 0, 'ambulance-calls.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(809, 'Appointments', 1, 0, 'appointments.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(810, 'Call Logs', 1, 0, 'call_logs.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(811, 'Visitors', 1, 0, 'visitors.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(812, 'Postal Receive', 1, 0, 'receives.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(813, 'Postal Dispatch', 1, 0, 'dispatches.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(814, 'Notice Boards', 1, 0, 'noticeboard', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(815, 'Mail', 1, 0, 'mail', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(816, 'Enquires', 1, 0, 'enquiries', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(817, 'Charge Categories', 1, 0, 'charge-categories.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(818, 'Charges', 1, 0, 'charges.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(819, 'Doctor OPD Charges', 1, 0, 'doctor-opd-charges.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(820, 'Items Categories', 1, 0, 'item-categories.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(821, 'Items', 1, 0, 'items.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(822, 'Item Stocks', 1, 0, 'item.stock.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(823, 'Issued Items', 1, 0, 'issued.item.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(824, 'Diagnosis Categories', 1, 0, 'diagnosis.category.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(825, 'Diagnosis Tests', 1, 0, 'patient.diagnosis.test.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(826, 'Pathology Categories', 1, 0, 'pathology.category.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(827, 'Pathology Tests', 1, 0, 'pathology.test.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(828, 'Radiology Categories', 1, 0, 'radiology.category.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(829, 'Radiology Tests', 1, 0, 'radiology.test.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(830, 'Medicine Categories', 1, 0, 'categories.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(831, 'Medicine Brands', 1, 0, 'brands.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(832, 'Doctor Departments', 1, 0, 'doctor-departments.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(833, 'Schedules', 1, 0, 'schedules.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(834, 'Prescriptions', 1, 0, 'prescriptions.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(835, 'Cases', 1, 0, 'patient-cases.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(836, 'Case Handlers', 1, 0, 'case-handlers.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(837, 'Patient Admissions', 1, 0, 'patient-admissions.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(838, 'My Payrolls', 1, 0, 'payroll', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(839, 'Patient Cases', 1, 0, 'patients.cases', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(840, 'Testimonial', 1, 0, 'testimonials.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(841, 'Blood Donations', 1, 0, 'blood-donations.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(842, 'Blood Issues', 1, 0, 'blood-issues.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(843, 'Live Consultations', 1, 0, 'live.consultation.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(844, 'Live Meetings', 1, 0, 'live.meeting.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(845, 'Vaccinated Patients', 1, 0, 'vaccinated-patients.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(846, 'Vaccinations', 1, 0, 'vaccinations.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(847, 'Purchased Medicine', 1, 0, 'medicine-purchase.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(848, 'Pathology Units', 1, 0, 'pathology.unit.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(849, 'Pathology Parameters', 1, 0, 'pathology.parameter.index', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(850, 'Patients', 1, 0, 'patients.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(851, 'Doctors', 1, 0, 'doctors.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(852, 'Accountants', 1, 0, 'accountants.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(853, 'Medicines', 1, 0, 'medicines.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(854, 'Nurses', 1, 0, 'nurses.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(855, 'Receptionists', 1, 0, 'receptionists.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(856, 'Lab Technicians', 1, 0, 'lab-technicians.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(857, 'Pharmacists', 1, 0, 'pharmacists.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(858, 'Birth Reports', 1, 0, 'birth-reports.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(859, 'Death Reports', 1, 0, 'death-reports.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(860, 'Investigation Reports', 1, 0, 'investigation-reports.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(861, 'Operation Reports', 1, 0, 'operation-reports.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(862, 'Income', 1, 0, 'incomes.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(863, 'Expense', 1, 0, 'expenses.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(864, 'SMS', 1, 0, 'sms.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(865, 'IPD Patients', 1, 0, 'ipd.patient.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(866, 'OPD Patients', 1, 0, 'opd.patient.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(867, 'Accounts', 1, 0, 'accounts.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(868, 'Employee Payrolls', 1, 0, 'employee-payrolls.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(869, 'Invoices', 1, 0, 'invoices.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(870, 'Payments', 1, 0, 'payments.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(871, 'Payment Reports', 1, 0, 'payment.reports', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(872, 'Advance Payments', 1, 0, 'advanced-payments.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(873, 'Bills', 1, 0, 'bills.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(874, 'Bed Types', 1, 0, 'bed-types.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(875, 'Beds', 1, 0, 'beds.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(876, 'Bed Assigns', 1, 0, 'bed-assigns.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(877, 'Blood Banks', 1, 0, 'blood-banks.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(878, 'Blood Donors', 1, 0, 'blood-donors.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(879, 'Documents', 1, 0, 'documents.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(880, 'Document Types', 1, 0, 'document-types.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(881, 'Services', 1, 0, 'services.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(882, 'Insurances', 1, 0, 'insurances.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(883, 'Packages', 1, 0, 'packages.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(884, 'Ambulances', 1, 0, 'ambulances.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(885, 'Ambulances Calls', 1, 0, 'ambulance-calls.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(886, 'Appointments', 1, 0, 'appointments.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(887, 'Call Logs', 1, 0, 'call_logs.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(888, 'Visitors', 1, 0, 'visitors.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(889, 'Postal Receive', 1, 0, 'receives.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(890, 'Postal Dispatch', 1, 0, 'dispatches.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(891, 'Notice Boards', 1, 0, 'noticeboard', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(892, 'Mail', 1, 0, 'mail', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(893, 'Enquires', 1, 0, 'enquiries', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(894, 'Charge Categories', 1, 0, 'charge-categories.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(895, 'Charges', 1, 0, 'charges.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(896, 'Doctor OPD Charges', 1, 0, 'doctor-opd-charges.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(897, 'Items Categories', 1, 0, 'item-categories.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(898, 'Items', 1, 0, 'items.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(899, 'Item Stocks', 1, 0, 'item.stock.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(900, 'Issued Items', 1, 0, 'issued.item.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(901, 'Diagnosis Categories', 1, 0, 'diagnosis.category.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(902, 'Diagnosis Tests', 1, 0, 'patient.diagnosis.test.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(903, 'Pathology Categories', 1, 0, 'pathology.category.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(904, 'Pathology Tests', 1, 0, 'pathology.test.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(905, 'Radiology Categories', 1, 0, 'radiology.category.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(906, 'Radiology Tests', 1, 0, 'radiology.test.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(907, 'Medicine Categories', 1, 0, 'categories.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(908, 'Medicine Brands', 1, 0, 'brands.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(909, 'Doctor Departments', 1, 0, 'doctor-departments.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(910, 'Schedules', 1, 0, 'schedules.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(911, 'Prescriptions', 1, 0, 'prescriptions.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(912, 'Cases', 1, 0, 'patient-cases.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(913, 'Case Handlers', 1, 0, 'case-handlers.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(914, 'Patient Admissions', 1, 0, 'patient-admissions.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(915, 'My Payrolls', 1, 0, 'payroll', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(916, 'Patient Cases', 1, 0, 'patients.cases', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(917, 'Testimonial', 1, 0, 'testimonials.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(918, 'Blood Donations', 1, 0, 'blood-donations.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(919, 'Blood Issues', 1, 0, 'blood-issues.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(920, 'Live Consultations', 1, 0, 'live.consultation.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(921, 'Live Meetings', 1, 0, 'live.meeting.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(922, 'Vaccinated Patients', 1, 0, 'vaccinated-patients.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(923, 'Vaccinations', 1, 0, 'vaccinations.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(924, 'Purchased Medicine', 1, 0, 'medicine-purchase.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(925, 'Pathology Units', 1, 0, 'pathology.unit.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(926, 'Pathology Parameters', 1, 0, 'pathology.parameter.index', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(927, 'Patients', 1, 0, 'patients.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(928, 'Doctors', 1, 0, 'doctors.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(929, 'Accountants', 1, 0, 'accountants.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(930, 'Medicines', 1, 0, 'medicines.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(931, 'Nurses', 1, 0, 'nurses.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(932, 'Receptionists', 1, 0, 'receptionists.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(933, 'Lab Technicians', 1, 0, 'lab-technicians.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(934, 'Pharmacists', 1, 0, 'pharmacists.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(935, 'Birth Reports', 1, 0, 'birth-reports.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(936, 'Death Reports', 1, 0, 'death-reports.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(937, 'Investigation Reports', 1, 0, 'investigation-reports.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(938, 'Operation Reports', 1, 0, 'operation-reports.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(939, 'Income', 1, 0, 'incomes.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(940, 'Expense', 1, 0, 'expenses.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(941, 'SMS', 1, 0, 'sms.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(942, 'IPD Patients', 1, 0, 'ipd.patient.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(943, 'OPD Patients', 1, 0, 'opd.patient.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(944, 'Accounts', 1, 0, 'accounts.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(945, 'Employee Payrolls', 1, 0, 'employee-payrolls.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(946, 'Invoices', 1, 0, 'invoices.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(947, 'Payments', 1, 0, 'payments.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(948, 'Payment Reports', 1, 0, 'payment.reports', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(949, 'Advance Payments', 1, 0, 'advanced-payments.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(950, 'Bills', 1, 0, 'bills.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(951, 'Bed Types', 1, 0, 'bed-types.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(952, 'Beds', 1, 0, 'beds.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(953, 'Bed Assigns', 1, 0, 'bed-assigns.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(954, 'Blood Banks', 1, 0, 'blood-banks.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(955, 'Blood Donors', 1, 0, 'blood-donors.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(956, 'Documents', 1, 0, 'documents.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(957, 'Document Types', 1, 0, 'document-types.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(958, 'Services', 1, 0, 'services.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(959, 'Insurances', 1, 0, 'insurances.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(960, 'Packages', 1, 0, 'packages.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(961, 'Ambulances', 1, 0, 'ambulances.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(962, 'Ambulances Calls', 1, 0, 'ambulance-calls.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(963, 'Appointments', 1, 0, 'appointments.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(964, 'Call Logs', 1, 0, 'call_logs.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(965, 'Visitors', 1, 0, 'visitors.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(966, 'Postal Receive', 1, 0, 'receives.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(967, 'Postal Dispatch', 1, 0, 'dispatches.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(968, 'Notice Boards', 1, 0, 'noticeboard', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(969, 'Mail', 1, 0, 'mail', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(970, 'Enquires', 1, 0, 'enquiries', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(971, 'Charge Categories', 1, 0, 'charge-categories.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(972, 'Charges', 1, 0, 'charges.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(973, 'Doctor OPD Charges', 1, 0, 'doctor-opd-charges.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(974, 'Items Categories', 1, 0, 'item-categories.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(975, 'Items', 1, 0, 'items.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(976, 'Item Stocks', 1, 0, 'item.stock.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(977, 'Issued Items', 1, 0, 'issued.item.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(978, 'Diagnosis Categories', 1, 0, 'diagnosis.category.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(979, 'Diagnosis Tests', 1, 0, 'patient.diagnosis.test.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(980, 'Pathology Categories', 1, 0, 'pathology.category.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(981, 'Pathology Tests', 1, 0, 'pathology.test.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(982, 'Radiology Categories', 1, 0, 'radiology.category.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(983, 'Radiology Tests', 1, 0, 'radiology.test.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(984, 'Medicine Categories', 1, 0, 'categories.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(985, 'Medicine Brands', 1, 0, 'brands.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(986, 'Doctor Departments', 1, 0, 'doctor-departments.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(987, 'Schedules', 1, 0, 'schedules.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(988, 'Prescriptions', 1, 0, 'prescriptions.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(989, 'Cases', 1, 0, 'patient-cases.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(990, 'Case Handlers', 1, 0, 'case-handlers.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(991, 'Patient Admissions', 1, 0, 'patient-admissions.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(992, 'My Payrolls', 1, 0, 'payroll', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(993, 'Patient Cases', 1, 0, 'patients.cases', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(994, 'Testimonial', 1, 0, 'testimonials.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(995, 'Blood Donations', 1, 0, 'blood-donations.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(996, 'Blood Issues', 1, 0, 'blood-issues.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(997, 'Live Consultations', 1, 0, 'live.consultation.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(998, 'Live Meetings', 1, 0, 'live.meeting.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(999, 'Vaccinated Patients', 1, 0, 'vaccinated-patients.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(1000, 'Vaccinations', 1, 0, 'vaccinations.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(1001, 'Purchased Medicine', 1, 0, 'medicine-purchase.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(1002, 'Pathology Units', 1, 0, 'pathology.unit.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(1003, 'Pathology Parameters', 1, 0, 'pathology.parameter.index', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(1004, 'Patients', 1, 0, 'patients.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1005, 'Doctors', 1, 0, 'doctors.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1006, 'Accountants', 1, 0, 'accountants.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1007, 'Medicines', 1, 0, 'medicines.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1008, 'Nurses', 1, 0, 'nurses.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1009, 'Receptionists', 1, 0, 'receptionists.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1010, 'Lab Technicians', 1, 0, 'lab-technicians.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1011, 'Pharmacists', 1, 0, 'pharmacists.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1012, 'Birth Reports', 1, 0, 'birth-reports.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1013, 'Death Reports', 1, 0, 'death-reports.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1014, 'Investigation Reports', 1, 0, 'investigation-reports.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1015, 'Operation Reports', 1, 0, 'operation-reports.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1016, 'Income', 1, 0, 'incomes.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1017, 'Expense', 1, 0, 'expenses.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1018, 'SMS', 1, 0, 'sms.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1019, 'IPD Patients', 1, 0, 'ipd.patient.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1020, 'OPD Patients', 1, 0, 'opd.patient.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1021, 'Accounts', 1, 0, 'accounts.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1022, 'Employee Payrolls', 1, 0, 'employee-payrolls.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1023, 'Invoices', 1, 0, 'invoices.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1024, 'Payments', 1, 0, 'payments.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1025, 'Payment Reports', 1, 0, 'payment.reports', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1026, 'Advance Payments', 1, 0, 'advanced-payments.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1027, 'Bills', 1, 0, 'bills.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1028, 'Bed Types', 1, 0, 'bed-types.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1029, 'Beds', 1, 0, 'beds.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1030, 'Bed Assigns', 1, 0, 'bed-assigns.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1031, 'Blood Banks', 1, 0, 'blood-banks.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1032, 'Blood Donors', 1, 0, 'blood-donors.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1033, 'Documents', 1, 0, 'documents.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1034, 'Document Types', 1, 0, 'document-types.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1035, 'Services', 1, 0, 'services.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1036, 'Insurances', 1, 0, 'insurances.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1037, 'Packages', 1, 0, 'packages.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1038, 'Ambulances', 1, 0, 'ambulances.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1039, 'Ambulances Calls', 1, 0, 'ambulance-calls.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1040, 'Appointments', 1, 0, 'appointments.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1041, 'Call Logs', 1, 0, 'call_logs.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1042, 'Visitors', 1, 0, 'visitors.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1043, 'Postal Receive', 1, 0, 'receives.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1044, 'Postal Dispatch', 1, 0, 'dispatches.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1045, 'Notice Boards', 1, 0, 'noticeboard', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1046, 'Mail', 1, 0, 'mail', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1047, 'Enquires', 1, 0, 'enquiries', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1048, 'Charge Categories', 1, 0, 'charge-categories.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1049, 'Charges', 1, 0, 'charges.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1050, 'Doctor OPD Charges', 1, 0, 'doctor-opd-charges.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1051, 'Items Categories', 1, 0, 'item-categories.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1052, 'Items', 1, 0, 'items.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1053, 'Item Stocks', 1, 0, 'item.stock.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1054, 'Issued Items', 1, 0, 'issued.item.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1055, 'Diagnosis Categories', 1, 0, 'diagnosis.category.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1056, 'Diagnosis Tests', 1, 0, 'patient.diagnosis.test.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1057, 'Pathology Categories', 1, 0, 'pathology.category.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1058, 'Pathology Tests', 1, 0, 'pathology.test.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1059, 'Radiology Categories', 1, 0, 'radiology.category.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1060, 'Radiology Tests', 1, 0, 'radiology.test.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1061, 'Medicine Categories', 1, 0, 'categories.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1062, 'Medicine Brands', 1, 0, 'brands.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1063, 'Doctor Departments', 1, 0, 'doctor-departments.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1064, 'Schedules', 1, 0, 'schedules.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1065, 'Prescriptions', 1, 0, 'prescriptions.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1066, 'Cases', 1, 0, 'patient-cases.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1067, 'Case Handlers', 1, 0, 'case-handlers.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1068, 'Patient Admissions', 1, 0, 'patient-admissions.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1069, 'My Payrolls', 1, 0, 'payroll', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1070, 'Patient Cases', 1, 0, 'patients.cases', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1071, 'Testimonial', 1, 0, 'testimonials.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1072, 'Blood Donations', 1, 0, 'blood-donations.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1073, 'Blood Issues', 1, 0, 'blood-issues.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1074, 'Live Consultations', 1, 0, 'live.consultation.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1075, 'Live Meetings', 1, 0, 'live.meeting.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1076, 'Vaccinated Patients', 1, 0, 'vaccinated-patients.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1077, 'Vaccinations', 1, 0, 'vaccinations.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1078, 'Purchased Medicine', 1, 0, 'medicine-purchase.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1079, 'Pathology Units', 1, 0, 'pathology.unit.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1080, 'Pathology Parameters', 1, 0, 'pathology.parameter.index', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(1081, 'Patients', 1, 0, 'patients.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1082, 'Doctors', 1, 0, 'doctors.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1083, 'Accountants', 1, 0, 'accountants.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1084, 'Medicines', 1, 0, 'medicines.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1085, 'Nurses', 1, 0, 'nurses.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1086, 'Receptionists', 1, 0, 'receptionists.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1087, 'Lab Technicians', 1, 0, 'lab-technicians.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1088, 'Pharmacists', 1, 0, 'pharmacists.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1089, 'Birth Reports', 1, 0, 'birth-reports.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1090, 'Death Reports', 1, 0, 'death-reports.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1091, 'Investigation Reports', 1, 0, 'investigation-reports.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1092, 'Operation Reports', 1, 0, 'operation-reports.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1093, 'Income', 1, 0, 'incomes.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1094, 'Expense', 1, 0, 'expenses.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1095, 'SMS', 1, 0, 'sms.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1096, 'IPD Patients', 1, 0, 'ipd.patient.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1097, 'OPD Patients', 1, 0, 'opd.patient.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1098, 'Accounts', 1, 0, 'accounts.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1099, 'Employee Payrolls', 1, 0, 'employee-payrolls.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1100, 'Invoices', 1, 0, 'invoices.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1101, 'Payments', 1, 0, 'payments.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1102, 'Payment Reports', 1, 0, 'payment.reports', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1103, 'Advance Payments', 1, 0, 'advanced-payments.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1104, 'Bills', 1, 0, 'bills.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1105, 'Bed Types', 1, 0, 'bed-types.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1106, 'Beds', 1, 0, 'beds.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1107, 'Bed Assigns', 1, 0, 'bed-assigns.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1108, 'Blood Banks', 1, 0, 'blood-banks.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1109, 'Blood Donors', 1, 0, 'blood-donors.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1110, 'Documents', 1, 0, 'documents.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1111, 'Document Types', 1, 0, 'document-types.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1112, 'Services', 1, 0, 'services.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1113, 'Insurances', 1, 0, 'insurances.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1114, 'Packages', 1, 0, 'packages.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1115, 'Ambulances', 1, 0, 'ambulances.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1116, 'Ambulances Calls', 1, 0, 'ambulance-calls.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1117, 'Appointments', 1, 0, 'appointments.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1118, 'Call Logs', 1, 0, 'call_logs.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1119, 'Visitors', 1, 0, 'visitors.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1120, 'Postal Receive', 1, 0, 'receives.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1121, 'Postal Dispatch', 1, 0, 'dispatches.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1122, 'Notice Boards', 1, 0, 'noticeboard', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1123, 'Mail', 1, 0, 'mail', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1124, 'Enquires', 1, 0, 'enquiries', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1125, 'Charge Categories', 1, 0, 'charge-categories.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1126, 'Charges', 1, 0, 'charges.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1127, 'Doctor OPD Charges', 1, 0, 'doctor-opd-charges.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1128, 'Items Categories', 1, 0, 'item-categories.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1129, 'Items', 1, 0, 'items.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1130, 'Item Stocks', 1, 0, 'item.stock.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1131, 'Issued Items', 1, 0, 'issued.item.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46');
INSERT INTO `modules` (`id`, `name`, `is_active`, `is_hidden`, `route`, `tenant_id`, `created_at`, `updated_at`) VALUES
(1132, 'Diagnosis Categories', 1, 0, 'diagnosis.category.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1133, 'Diagnosis Tests', 1, 0, 'patient.diagnosis.test.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1134, 'Pathology Categories', 1, 0, 'pathology.category.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1135, 'Pathology Tests', 1, 0, 'pathology.test.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1136, 'Radiology Categories', 1, 0, 'radiology.category.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1137, 'Radiology Tests', 1, 0, 'radiology.test.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1138, 'Medicine Categories', 1, 0, 'categories.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1139, 'Medicine Brands', 1, 0, 'brands.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1140, 'Doctor Departments', 1, 0, 'doctor-departments.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1141, 'Schedules', 1, 0, 'schedules.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1142, 'Prescriptions', 1, 0, 'prescriptions.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1143, 'Cases', 1, 0, 'patient-cases.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1144, 'Case Handlers', 1, 0, 'case-handlers.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1145, 'Patient Admissions', 1, 0, 'patient-admissions.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1146, 'My Payrolls', 1, 0, 'payroll', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1147, 'Patient Cases', 1, 0, 'patients.cases', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1148, 'Testimonial', 1, 0, 'testimonials.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1149, 'Blood Donations', 1, 0, 'blood-donations.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1150, 'Blood Issues', 1, 0, 'blood-issues.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1151, 'Live Consultations', 1, 0, 'live.consultation.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1152, 'Live Meetings', 1, 0, 'live.meeting.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1153, 'Vaccinated Patients', 1, 0, 'vaccinated-patients.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1154, 'Vaccinations', 1, 0, 'vaccinations.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1155, 'Purchased Medicine', 1, 0, 'medicine-purchase.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1156, 'Pathology Units', 1, 0, 'pathology.unit.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1157, 'Pathology Parameters', 1, 0, 'pathology.parameter.index', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(1158, 'Patients', 1, 0, 'patients.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:00', '2025-07-20 23:44:00'),
(1159, 'Doctors', 1, 0, 'doctors.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:00', '2025-07-20 23:44:00'),
(1160, 'Accountants', 1, 0, 'accountants.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:00', '2025-07-20 23:44:00'),
(1161, 'Medicines', 1, 0, 'medicines.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:00', '2025-07-20 23:44:00'),
(1162, 'Nurses', 1, 0, 'nurses.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:00', '2025-07-20 23:44:00'),
(1163, 'Receptionists', 1, 0, 'receptionists.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:00', '2025-07-20 23:44:00'),
(1164, 'Lab Technicians', 1, 0, 'lab-technicians.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:00', '2025-07-20 23:44:00'),
(1165, 'Pharmacists', 1, 0, 'pharmacists.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:00', '2025-07-20 23:44:00'),
(1166, 'Birth Reports', 1, 0, 'birth-reports.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:00', '2025-07-20 23:44:00'),
(1167, 'Death Reports', 1, 0, 'death-reports.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:00', '2025-07-20 23:44:00'),
(1168, 'Investigation Reports', 1, 0, 'investigation-reports.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:00', '2025-07-20 23:44:00'),
(1169, 'Operation Reports', 1, 0, 'operation-reports.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:00', '2025-07-20 23:44:00'),
(1170, 'Income', 1, 0, 'incomes.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:00', '2025-07-20 23:44:00'),
(1171, 'Expense', 1, 0, 'expenses.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:00', '2025-07-20 23:44:00'),
(1172, 'SMS', 1, 0, 'sms.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:00', '2025-07-20 23:44:00'),
(1173, 'IPD Patients', 1, 0, 'ipd.patient.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:00', '2025-07-20 23:44:00'),
(1174, 'OPD Patients', 1, 0, 'opd.patient.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:00', '2025-07-20 23:44:00'),
(1175, 'Accounts', 1, 0, 'accounts.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:00', '2025-07-20 23:44:00'),
(1176, 'Employee Payrolls', 1, 0, 'employee-payrolls.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:00', '2025-07-20 23:44:00'),
(1177, 'Invoices', 1, 0, 'invoices.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:00', '2025-07-20 23:44:00'),
(1178, 'Payments', 1, 0, 'payments.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:00', '2025-07-20 23:44:00'),
(1179, 'Payment Reports', 1, 0, 'payment.reports', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1180, 'Advance Payments', 1, 0, 'advanced-payments.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1181, 'Bills', 1, 0, 'bills.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1182, 'Bed Types', 1, 0, 'bed-types.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1183, 'Beds', 1, 0, 'beds.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1184, 'Bed Assigns', 1, 0, 'bed-assigns.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1185, 'Blood Banks', 1, 0, 'blood-banks.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1186, 'Blood Donors', 1, 0, 'blood-donors.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1187, 'Documents', 1, 0, 'documents.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1188, 'Document Types', 1, 0, 'document-types.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1189, 'Services', 1, 0, 'services.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1190, 'Insurances', 1, 0, 'insurances.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1191, 'Packages', 1, 0, 'packages.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1192, 'Ambulances', 1, 0, 'ambulances.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1193, 'Ambulances Calls', 1, 0, 'ambulance-calls.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1194, 'Appointments', 1, 0, 'appointments.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1195, 'Call Logs', 1, 0, 'call_logs.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1196, 'Visitors', 1, 0, 'visitors.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1197, 'Postal Receive', 1, 0, 'receives.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1198, 'Postal Dispatch', 1, 0, 'dispatches.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1199, 'Notice Boards', 1, 0, 'noticeboard', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1200, 'Mail', 1, 0, 'mail', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1201, 'Enquires', 1, 0, 'enquiries', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1202, 'Charge Categories', 1, 0, 'charge-categories.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1203, 'Charges', 1, 0, 'charges.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1204, 'Doctor OPD Charges', 1, 0, 'doctor-opd-charges.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1205, 'Items Categories', 1, 0, 'item-categories.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1206, 'Items', 1, 0, 'items.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1207, 'Item Stocks', 1, 0, 'item.stock.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1208, 'Issued Items', 1, 0, 'issued.item.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1209, 'Diagnosis Categories', 1, 0, 'diagnosis.category.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1210, 'Diagnosis Tests', 1, 0, 'patient.diagnosis.test.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1211, 'Pathology Categories', 1, 0, 'pathology.category.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1212, 'Pathology Tests', 1, 0, 'pathology.test.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1213, 'Radiology Categories', 1, 0, 'radiology.category.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1214, 'Radiology Tests', 1, 0, 'radiology.test.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1215, 'Medicine Categories', 1, 0, 'categories.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1216, 'Medicine Brands', 1, 0, 'brands.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1217, 'Doctor Departments', 1, 0, 'doctor-departments.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1218, 'Schedules', 1, 0, 'schedules.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1219, 'Prescriptions', 1, 0, 'prescriptions.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1220, 'Cases', 1, 0, 'patient-cases.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1221, 'Case Handlers', 1, 0, 'case-handlers.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1222, 'Patient Admissions', 1, 0, 'patient-admissions.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1223, 'My Payrolls', 1, 0, 'payroll', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1224, 'Patient Cases', 1, 0, 'patients.cases', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1225, 'Testimonial', 1, 0, 'testimonials.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1226, 'Blood Donations', 1, 0, 'blood-donations.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1227, 'Blood Issues', 1, 0, 'blood-issues.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1228, 'Live Consultations', 1, 0, 'live.consultation.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1229, 'Live Meetings', 1, 0, 'live.meeting.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1230, 'Vaccinated Patients', 1, 0, 'vaccinated-patients.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1231, 'Vaccinations', 1, 0, 'vaccinations.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1232, 'Purchased Medicine', 1, 0, 'medicine-purchase.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1233, 'Pathology Units', 1, 0, 'pathology.unit.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1234, 'Pathology Parameters', 1, 0, 'pathology.parameter.index', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(1235, 'Patients', 1, 0, 'patients.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1236, 'Doctors', 1, 0, 'doctors.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1237, 'Accountants', 1, 0, 'accountants.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1238, 'Medicines', 1, 0, 'medicines.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1239, 'Nurses', 1, 0, 'nurses.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1240, 'Receptionists', 1, 0, 'receptionists.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1241, 'Lab Technicians', 1, 0, 'lab-technicians.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1242, 'Pharmacists', 1, 0, 'pharmacists.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1243, 'Birth Reports', 1, 0, 'birth-reports.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1244, 'Death Reports', 1, 0, 'death-reports.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1245, 'Investigation Reports', 1, 0, 'investigation-reports.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1246, 'Operation Reports', 1, 0, 'operation-reports.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1247, 'Income', 1, 0, 'incomes.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1248, 'Expense', 1, 0, 'expenses.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1249, 'SMS', 1, 0, 'sms.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1250, 'IPD Patients', 1, 0, 'ipd.patient.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1251, 'OPD Patients', 1, 0, 'opd.patient.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1252, 'Accounts', 1, 0, 'accounts.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1253, 'Employee Payrolls', 1, 0, 'employee-payrolls.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1254, 'Invoices', 1, 0, 'invoices.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1255, 'Payments', 1, 0, 'payments.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1256, 'Payment Reports', 1, 0, 'payment.reports', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1257, 'Advance Payments', 1, 0, 'advanced-payments.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1258, 'Bills', 1, 0, 'bills.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1259, 'Bed Types', 1, 0, 'bed-types.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1260, 'Beds', 1, 0, 'beds.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1261, 'Bed Assigns', 1, 0, 'bed-assigns.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1262, 'Blood Banks', 1, 0, 'blood-banks.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1263, 'Blood Donors', 1, 0, 'blood-donors.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1264, 'Documents', 1, 0, 'documents.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1265, 'Document Types', 1, 0, 'document-types.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1266, 'Services', 1, 0, 'services.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1267, 'Insurances', 1, 0, 'insurances.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1268, 'Packages', 1, 0, 'packages.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1269, 'Ambulances', 1, 0, 'ambulances.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1270, 'Ambulances Calls', 1, 0, 'ambulance-calls.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1271, 'Appointments', 1, 0, 'appointments.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1272, 'Call Logs', 1, 0, 'call_logs.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1273, 'Visitors', 1, 0, 'visitors.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1274, 'Postal Receive', 1, 0, 'receives.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1275, 'Postal Dispatch', 1, 0, 'dispatches.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1276, 'Notice Boards', 1, 0, 'noticeboard', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1277, 'Mail', 1, 0, 'mail', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1278, 'Enquires', 1, 0, 'enquiries', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1279, 'Charge Categories', 1, 0, 'charge-categories.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1280, 'Charges', 1, 0, 'charges.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1281, 'Doctor OPD Charges', 1, 0, 'doctor-opd-charges.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1282, 'Items Categories', 1, 0, 'item-categories.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1283, 'Items', 1, 0, 'items.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1284, 'Item Stocks', 1, 0, 'item.stock.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1285, 'Issued Items', 1, 0, 'issued.item.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1286, 'Diagnosis Categories', 1, 0, 'diagnosis.category.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1287, 'Diagnosis Tests', 1, 0, 'patient.diagnosis.test.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1288, 'Pathology Categories', 1, 0, 'pathology.category.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1289, 'Pathology Tests', 1, 0, 'pathology.test.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1290, 'Radiology Categories', 1, 0, 'radiology.category.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1291, 'Radiology Tests', 1, 0, 'radiology.test.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1292, 'Medicine Categories', 1, 0, 'categories.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1293, 'Medicine Brands', 1, 0, 'brands.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1294, 'Doctor Departments', 1, 0, 'doctor-departments.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1295, 'Schedules', 1, 0, 'schedules.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1296, 'Prescriptions', 1, 0, 'prescriptions.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1297, 'Cases', 1, 0, 'patient-cases.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1298, 'Case Handlers', 1, 0, 'case-handlers.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1299, 'Patient Admissions', 1, 0, 'patient-admissions.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1300, 'My Payrolls', 1, 0, 'payroll', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1301, 'Patient Cases', 1, 0, 'patients.cases', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1302, 'Testimonial', 1, 0, 'testimonials.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1303, 'Blood Donations', 1, 0, 'blood-donations.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1304, 'Blood Issues', 1, 0, 'blood-issues.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1305, 'Live Consultations', 1, 0, 'live.consultation.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1306, 'Live Meetings', 1, 0, 'live.meeting.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1307, 'Vaccinated Patients', 1, 0, 'vaccinated-patients.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1308, 'Vaccinations', 1, 0, 'vaccinations.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1309, 'Purchased Medicine', 1, 0, 'medicine-purchase.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1310, 'Pathology Units', 1, 0, 'pathology.unit.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(1311, 'Pathology Parameters', 1, 0, 'pathology.parameter.index', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23');

-- --------------------------------------------------------

--
-- Table structure for table `notice_boards`
--

CREATE TABLE `notice_boards` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int(10) UNSIGNED NOT NULL,
  `type` int(11) NOT NULL,
  `notification_for` int(11) NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `text` text DEFAULT NULL,
  `meta` text DEFAULT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `type`, `notification_for`, `user_id`, `title`, `text`, `meta`, `read_at`, `tenant_id`, `created_at`, `updated_at`) VALUES
(1, 1, 2, 37, 'Patient  1 appointment has been booked.', NULL, NULL, NULL, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-23 22:08:49', '2025-07-23 22:08:49'),
(2, 1, 4, 36, 'Patient  1 your appointment has been booked.', NULL, NULL, NULL, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-23 22:08:49', '2025-07-23 22:08:49'),
(3, 1, 1, 7, 'Patient  1 appointment has been booked.', NULL, NULL, NULL, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-23 22:08:49', '2025-07-23 22:08:49'),
(4, 13, 2, 37, 'Patient  1 case has been created.', NULL, NULL, NULL, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-23 22:48:57', '2025-07-23 22:48:57'),
(5, 13, 4, 36, 'Patient  1 your case has been created.', NULL, NULL, NULL, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-23 22:48:57', '2025-07-23 22:48:57'),
(6, 5, 4, 36, 'Patient  1 your OPD record has been created.', NULL, NULL, NULL, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-23 22:50:09', '2025-07-23 22:50:09'),
(7, 4, 4, 36, 'Patient  1 your IPD record has been created.', NULL, NULL, NULL, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-23 22:51:24', '2025-07-23 22:51:24'),
(8, 1, 2, 38, 'Patient  1 appointment has been booked.', NULL, NULL, NULL, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-23 23:03:25', '2025-07-23 23:03:25'),
(9, 1, 4, 36, 'Patient  1 your appointment has been booked.', NULL, NULL, NULL, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-23 23:03:25', '2025-07-23 23:03:25'),
(10, 1, 1, 7, 'Patient  1 appointment has been booked.', NULL, NULL, NULL, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-23 23:03:25', '2025-07-23 23:03:25'),
(11, 1, 2, 42, 'Patient  1 appointment has been booked.', NULL, NULL, NULL, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-23 23:11:35', '2025-07-23 23:11:35'),
(12, 1, 4, 36, 'Patient  1 your appointment has been booked.', NULL, NULL, NULL, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-23 23:11:35', '2025-07-23 23:11:35'),
(13, 1, 1, 7, 'Patient  1 appointment has been booked.', NULL, NULL, NULL, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-23 23:11:35', '2025-07-23 23:11:35'),
(14, 19, 8, 27, 'Canteen Rent income added.', NULL, NULL, NULL, '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-23 23:54:31', '2025-07-23 23:54:31'),
(15, 19, 8, 34, 'Canteen Rent income added.', NULL, NULL, NULL, '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-23 23:54:31', '2025-07-23 23:54:31'),
(16, 19, 8, 39, 'Canteen Rent income added.', NULL, NULL, NULL, '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-23 23:54:31', '2025-07-23 23:54:31'),
(17, 19, 1, 7, 'Canteen Rent income added.', NULL, NULL, NULL, '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-23 23:54:31', '2025-07-23 23:54:31'),
(18, 20, 8, 27, 'Building Rent expense added.', NULL, NULL, NULL, '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-23 23:55:14', '2025-07-23 23:55:14'),
(19, 20, 8, 34, 'Building Rent expense added.', NULL, NULL, NULL, '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-23 23:55:14', '2025-07-23 23:55:14'),
(20, 20, 8, 39, 'Building Rent expense added.', NULL, NULL, NULL, '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-23 23:55:14', '2025-07-23 23:55:14'),
(21, 20, 1, 7, 'Building Rent expense added.', NULL, NULL, NULL, '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-23 23:55:14', '2025-07-23 23:55:14'),
(22, 1, 2, 60, 'Vishnu Poonia appointment has been booked.', NULL, NULL, NULL, '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-24 00:23:09', '2025-07-24 00:23:09'),
(23, 1, 4, 52, 'Vishnu Poonia your appointment has been booked.', NULL, NULL, NULL, '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-24 00:23:09', '2025-07-24 00:23:09'),
(24, 1, 3, 54, 'Vishnu Poonia appointment has been booked.', NULL, NULL, NULL, '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-24 00:23:09', '2025-07-24 00:23:09'),
(25, 1, 3, 55, 'Vishnu Poonia appointment has been booked.', NULL, NULL, NULL, '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-24 00:23:09', '2025-07-24 00:23:09'),
(26, 1, 1, 7, 'Vishnu Poonia appointment has been booked.', NULL, NULL, NULL, '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-24 00:23:09', '2025-07-24 00:23:09'),
(27, 10, 2, 37, 'Doctor 1 your employee payroll has been created.', NULL, NULL, NULL, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-25 11:13:15', '2025-07-25 11:13:15'),
(28, 10, 8, 27, 'Doctor 1 employee payroll has been created.', NULL, NULL, NULL, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-25 11:13:15', '2025-07-25 11:13:15'),
(29, 10, 8, 34, 'Doctor 1 employee payroll has been created.', NULL, NULL, NULL, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-25 11:13:15', '2025-07-25 11:13:15'),
(30, 10, 8, 39, 'Doctor 1 employee payroll has been created.', NULL, NULL, NULL, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-25 11:13:15', '2025-07-25 11:13:15'),
(31, 2, 4, 36, 'Patient  1 your invoice has been Pending', NULL, NULL, NULL, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-25 11:15:30', '2025-07-25 11:15:30'),
(32, 2, 3, 54, 'Patient  1 invoice has been Pending', NULL, NULL, NULL, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-25 11:15:30', '2025-07-25 11:15:30'),
(33, 2, 3, 55, 'Patient  1 invoice has been Pending', NULL, NULL, NULL, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-25 11:15:30', '2025-07-25 11:15:30'),
(34, 2, 8, 27, 'Patient  1 invoice has been Pending', NULL, NULL, NULL, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-25 11:15:30', '2025-07-25 11:15:30'),
(35, 2, 8, 34, 'Patient  1 invoice has been Pending', NULL, NULL, NULL, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-25 11:15:30', '2025-07-25 11:15:30'),
(36, 2, 8, 39, 'Patient  1 invoice has been Pending', NULL, NULL, NULL, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-25 11:15:30', '2025-07-25 11:15:30'),
(37, 2, 1, 7, 'Patient  1 invoice has been Pending', NULL, NULL, NULL, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-25 11:15:30', '2025-07-25 11:15:30');

-- --------------------------------------------------------

--
-- Table structure for table `nurses`
--

CREATE TABLE `nurses` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `nurses`
--

INSERT INTO `nurses` (`id`, `user_id`, `tenant_id`, `created_at`, `updated_at`) VALUES
(1, 28, 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-29 11:08:28', '2025-06-29 11:08:28'),
(2, 50, '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-23 23:26:32', '2025-07-23 23:26:32'),
(3, 51, '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-23 23:28:38', '2025-07-23 23:28:38');

-- --------------------------------------------------------

--
-- Table structure for table `opd_diagnoses`
--

CREATE TABLE `opd_diagnoses` (
  `id` int(10) UNSIGNED NOT NULL,
  `opd_patient_department_id` int(10) UNSIGNED NOT NULL,
  `report_type` varchar(255) NOT NULL,
  `report_date` datetime NOT NULL,
  `description` text DEFAULT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `report_generated` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `opd_patient_departments`
--

CREATE TABLE `opd_patient_departments` (
  `id` int(10) UNSIGNED NOT NULL,
  `patient_id` int(10) UNSIGNED NOT NULL,
  `opd_number` varchar(255) NOT NULL,
  `height` varchar(255) DEFAULT NULL,
  `weight` varchar(255) DEFAULT NULL,
  `bp` varchar(255) DEFAULT NULL,
  `symptoms` text DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `appointment_date` datetime NOT NULL,
  `case_id` int(10) UNSIGNED DEFAULT NULL,
  `is_old_patient` tinyint(1) DEFAULT 0,
  `doctor_id` bigint(20) UNSIGNED DEFAULT NULL,
  `standard_charge` double NOT NULL,
  `payment_mode` tinyint(4) NOT NULL,
  `custom_field` longtext DEFAULT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `opd_patient_departments`
--

INSERT INTO `opd_patient_departments` (`id`, `patient_id`, `opd_number`, `height`, `weight`, `bp`, `symptoms`, `notes`, `appointment_date`, `case_id`, `is_old_patient`, `doctor_id`, `standard_charge`, `payment_mode`, `custom_field`, `tenant_id`, `created_at`, `updated_at`) VALUES
(1, 8, 'FMNP34TP', '98', '46', '654', NULL, NULL, '2025-07-23 15:49:32', 1, 1, 4, 988, 2, NULL, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-23 22:50:09', '2025-07-23 22:50:09');

-- --------------------------------------------------------

--
-- Table structure for table `opd_prescriptions`
--

CREATE TABLE `opd_prescriptions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `opd_patient_department_id` int(10) UNSIGNED NOT NULL,
  `header_note` text DEFAULT NULL,
  `footer_note` text DEFAULT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `opd_prescription_items`
--

CREATE TABLE `opd_prescription_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `opd_prescription_id` bigint(20) UNSIGNED NOT NULL,
  `category_id` int(10) UNSIGNED NOT NULL,
  `medicine_id` int(10) UNSIGNED NOT NULL,
  `dosage` varchar(255) NOT NULL,
  `dose_interval` int(11) NOT NULL,
  `day` varchar(255) DEFAULT NULL,
  `time` varchar(255) DEFAULT NULL,
  `instruction` text NOT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `opd_timelines`
--

CREATE TABLE `opd_timelines` (
  `id` int(10) UNSIGNED NOT NULL,
  `opd_patient_department_id` int(10) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `date` date NOT NULL,
  `description` text DEFAULT NULL,
  `visible_to_person` tinyint(1) NOT NULL DEFAULT 1,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `operation_reports`
--

CREATE TABLE `operation_reports` (
  `id` int(10) UNSIGNED NOT NULL,
  `patient_id` int(10) UNSIGNED NOT NULL,
  `case_id` varchar(255) NOT NULL,
  `doctor_id` bigint(20) UNSIGNED NOT NULL,
  `date` datetime NOT NULL,
  `description` text DEFAULT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `packages`
--

CREATE TABLE `packages` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(160) NOT NULL,
  `description` text DEFAULT NULL,
  `discount` double NOT NULL,
  `total_amount` double NOT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `package_services`
--

CREATE TABLE `package_services` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `package_id` int(10) UNSIGNED NOT NULL,
  `service_id` int(10) UNSIGNED NOT NULL,
  `quantity` double NOT NULL,
  `rate` double NOT NULL,
  `amount` double NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(160) NOT NULL,
  `token` longtext NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `password_reset_tokens`
--

INSERT INTO `password_reset_tokens` (`email`, `token`, `created_at`) VALUES
('kinfyom@gmail.com', '$2y$12$oktqfMOpTmB1YRx5Qci5Eukps5XBK9fBkKbSawl71OvTT3uBXHB0.', '2025-06-06 12:48:21');

-- --------------------------------------------------------

--
-- Table structure for table `pathology_categories`
--

CREATE TABLE `pathology_categories` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(160) NOT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pathology_parameters`
--

CREATE TABLE `pathology_parameters` (
  `id` int(10) UNSIGNED NOT NULL,
  `parameter_name` varchar(255) NOT NULL,
  `reference_range` varchar(255) NOT NULL,
  `unit_id` int(10) UNSIGNED NOT NULL,
  `description` text DEFAULT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pathology_parameter_items`
--

CREATE TABLE `pathology_parameter_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `pathology_id` int(10) UNSIGNED NOT NULL,
  `patient_result` text NOT NULL,
  `parameter_id` int(10) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pathology_tests`
--

CREATE TABLE `pathology_tests` (
  `id` int(10) UNSIGNED NOT NULL,
  `test_name` varchar(160) NOT NULL,
  `short_name` varchar(255) NOT NULL,
  `test_type` varchar(255) NOT NULL,
  `category_id` int(10) UNSIGNED NOT NULL,
  `unit` int(11) DEFAULT NULL,
  `subcategory` varchar(255) DEFAULT NULL,
  `method` varchar(255) DEFAULT NULL,
  `report_days` int(11) DEFAULT NULL,
  `charge_category_id` int(10) UNSIGNED NOT NULL,
  `standard_charge` double NOT NULL,
  `patient_id` int(10) UNSIGNED DEFAULT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pathology_units`
--

CREATE TABLE `pathology_units` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `patients`
--

CREATE TABLE `patients` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `template_id` int(10) UNSIGNED DEFAULT NULL,
  `custom_field` longtext DEFAULT NULL,
  `patient_unique_id` varchar(191) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `patients`
--

INSERT INTO `patients` (`id`, `user_id`, `tenant_id`, `created_at`, `updated_at`, `template_id`, `custom_field`, `patient_unique_id`) VALUES
(5, 23, '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 12:44:06', '2025-06-23 12:44:06', NULL, NULL, 'HEJBG8MF'),
(6, 30, 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-29 11:41:22', '2025-06-29 11:41:22', NULL, '[]', 'DZLRKJVJ'),
(8, 36, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-23 21:23:58', '2025-07-23 21:23:58', NULL, '[]', 'LGGK2HHR'),
(9, 52, '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-23 23:31:59', '2025-07-23 23:31:59', NULL, NULL, 'NDMYGBMO'),
(10, 61, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-25 11:21:44', '2025-07-25 11:21:44', NULL, NULL, 'XFDREIU7');

-- --------------------------------------------------------

--
-- Table structure for table `patient_admissions`
--

CREATE TABLE `patient_admissions` (
  `id` int(10) UNSIGNED NOT NULL,
  `patient_admission_id` varchar(255) NOT NULL,
  `patient_id` int(10) UNSIGNED NOT NULL,
  `doctor_id` bigint(20) UNSIGNED NOT NULL,
  `admission_date` datetime NOT NULL,
  `discharge_date` datetime DEFAULT NULL,
  `package_id` int(10) UNSIGNED DEFAULT NULL,
  `insurance_id` int(10) UNSIGNED DEFAULT NULL,
  `bed_id` int(10) UNSIGNED DEFAULT NULL,
  `policy_no` varchar(255) DEFAULT NULL,
  `agent_name` varchar(255) DEFAULT NULL,
  `guardian_name` varchar(255) DEFAULT NULL,
  `guardian_relation` varchar(255) DEFAULT NULL,
  `guardian_contact` varchar(255) DEFAULT NULL,
  `guardian_address` varchar(255) DEFAULT NULL,
  `status` tinyint(1) DEFAULT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `patient_cases`
--

CREATE TABLE `patient_cases` (
  `id` int(10) UNSIGNED NOT NULL,
  `case_id` varchar(255) NOT NULL,
  `patient_id` int(10) UNSIGNED NOT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `doctor_id` bigint(20) UNSIGNED NOT NULL,
  `date` datetime NOT NULL,
  `fee` double NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 0,
  `description` text DEFAULT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `patient_cases`
--

INSERT INTO `patient_cases` (`id`, `case_id`, `patient_id`, `phone`, `doctor_id`, `date`, `fee`, `status`, `description`, `tenant_id`, `created_at`, `updated_at`) VALUES
(1, 'G5SY9UQ9', 8, NULL, 3, '2025-07-23 15:48:37', 4345, 1, NULL, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-23 22:48:57', '2025-07-23 22:48:57');

-- --------------------------------------------------------

--
-- Table structure for table `patient_diagnosis_properties`
--

CREATE TABLE `patient_diagnosis_properties` (
  `id` int(10) UNSIGNED NOT NULL,
  `patient_diagnosis_id` bigint(20) UNSIGNED NOT NULL,
  `property_name` varchar(255) DEFAULT NULL,
  `property_value` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `patient_diagnosis_properties`
--

INSERT INTO `patient_diagnosis_properties` (`id`, `patient_diagnosis_id`, `property_name`, `property_value`, `created_at`, `updated_at`) VALUES
(1, 1, '', NULL, '2025-07-24 00:28:45', '2025-07-24 00:28:45'),
(2, 1, 'age', '18', '2025-07-24 00:28:45', '2025-07-24 00:28:45'),
(3, 1, 'height', NULL, '2025-07-24 00:28:45', '2025-07-24 00:28:45'),
(4, 1, 'weight', NULL, '2025-07-24 00:28:45', '2025-07-24 00:28:45'),
(5, 1, 'average_glucose', NULL, '2025-07-24 00:28:45', '2025-07-24 00:28:45'),
(6, 1, 'fasting_blood_sugar', NULL, '2025-07-24 00:28:45', '2025-07-24 00:28:45'),
(7, 1, 'urine_sugar', NULL, '2025-07-24 00:28:45', '2025-07-24 00:28:45'),
(8, 1, 'blood_pressure', NULL, '2025-07-24 00:28:45', '2025-07-24 00:28:45'),
(9, 1, 'diabetes', NULL, '2025-07-24 00:28:45', '2025-07-24 00:28:45'),
(10, 1, 'cholesterol', NULL, '2025-07-24 00:28:45', '2025-07-24 00:28:45');

-- --------------------------------------------------------

--
-- Table structure for table `patient_diagnosis_tests`
--

CREATE TABLE `patient_diagnosis_tests` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `patient_id` int(10) UNSIGNED NOT NULL,
  `doctor_id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `report_number` varchar(255) NOT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `patient_diagnosis_tests`
--

INSERT INTO `patient_diagnosis_tests` (`id`, `patient_id`, `doctor_id`, `category_id`, `report_number`, `tenant_id`, `created_at`, `updated_at`) VALUES
(1, 9, 6, 2, 'YZ3YVEH5', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-24 00:28:45', '2025-07-24 00:28:45');

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` int(10) UNSIGNED NOT NULL,
  `payment_date` date NOT NULL,
  `account_id` int(10) UNSIGNED NOT NULL,
  `pay_to` varchar(255) NOT NULL,
  `amount` double NOT NULL,
  `description` text DEFAULT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id`, `payment_date`, `account_id`, `pay_to`, `amount`, `description`, `tenant_id`, `created_at`, `updated_at`) VALUES
(1, '2025-07-26', 1, 'Hospital ', 200000, NULL, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-25 11:17:58', '2025-07-25 11:17:58');

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(160) NOT NULL,
  `guard_name` varchar(160) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'manage_users', 'web', '2025-03-28 04:34:51', '2025-03-28 04:34:51'),
(2, 'manage_beds', 'web', '2025-03-28 04:34:51', '2025-03-28 04:34:51'),
(3, 'manage_wards', 'web', '2025-03-28 04:34:51', '2025-03-28 04:34:51'),
(4, 'manage_appointments', 'web', '2025-03-28 04:34:51', '2025-03-28 04:34:51'),
(5, 'manage_prescriptions', 'web', '2025-03-28 04:34:51', '2025-03-28 04:34:51'),
(6, 'manage_patients', 'web', '2025-03-28 04:34:51', '2025-03-28 04:34:51'),
(7, 'manage_blood_bank', 'web', '2025-03-28 04:34:51', '2025-03-28 04:34:51'),
(8, 'manage_reports', 'web', '2025-03-28 04:34:51', '2025-03-28 04:34:51'),
(9, 'manage_payrolls', 'web', '2025-03-28 04:34:51', '2025-03-28 04:34:51'),
(10, 'manage_settings', 'web', '2025-03-28 04:34:51', '2025-03-28 04:34:51'),
(11, 'manage_notice_board', 'web', '2025-03-28 04:34:51', '2025-03-28 04:34:51'),
(12, 'manage_doctors', 'web', '2025-03-28 04:34:51', '2025-03-28 04:34:51'),
(13, 'manage_nurses', 'web', '2025-03-28 04:34:51', '2025-03-28 04:34:51'),
(14, 'manage_receptionists', 'web', '2025-03-28 04:34:51', '2025-03-28 04:34:51'),
(15, 'manage_pharmacists', 'web', '2025-03-28 04:34:51', '2025-03-28 04:34:51'),
(16, 'manage_accountants', 'web', '2025-03-28 04:34:51', '2025-03-28 04:34:51'),
(17, 'manage_invoices', 'web', '2025-03-28 04:34:51', '2025-03-28 04:34:51'),
(18, 'manage_operations_history', 'web', '2025-03-28 04:34:51', '2025-03-28 04:34:51'),
(19, 'manage_admit_history', 'web', '2025-03-28 04:34:51', '2025-03-28 04:34:51'),
(20, 'manage_blood_donor', 'web', '2025-03-28 04:34:51', '2025-03-28 04:34:51'),
(21, 'manage_medicines', 'web', '2025-03-28 04:34:51', '2025-03-28 04:34:51'),
(22, 'manage_department', 'web', '2025-03-28 04:34:51', '2025-03-28 04:34:51'),
(23, 'manage_doctor_departments', 'web', '2025-03-28 04:34:51', '2025-03-28 04:34:51'),
(24, 'manage_lab_technicians', 'web', '2025-03-28 04:34:52', '2025-03-28 04:34:52');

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

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\User', 1, 'token', '453d2be8955c4e984a6d76d766887558f94c770659b28fb0ad8e9c4e38b52cb8', '[\"*\"]', NULL, NULL, '2025-06-23 00:51:08', '2025-06-23 00:51:08'),
(3, 'App\\Models\\User', 1, 'token', 'fb3df8eb77db78b1fd86578e6c5a617711de9ce6ecf2ab1f96aea6b21b2166ea', '[\"*\"]', '2025-06-23 01:05:53', NULL, '2025-06-23 00:55:16', '2025-06-23 01:05:53'),
(7, 'App\\Models\\User', 22, 'token', '4001ab5193d4f88eef03043d9b3483b31d6aa00c8999d65894500eeaa41a26d7', '[\"*\"]', '2025-07-30 19:30:49', NULL, '2025-06-23 13:06:27', '2025-07-30 19:30:49');

-- --------------------------------------------------------

--
-- Table structure for table `pharmacists`
--

CREATE TABLE `pharmacists` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pharmacists`
--

INSERT INTO `pharmacists` (`id`, `user_id`, `tenant_id`, `created_at`, `updated_at`) VALUES
(1, 53, '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-23 23:33:17', '2025-07-23 23:33:17');

-- --------------------------------------------------------

--
-- Table structure for table `postals`
--

CREATE TABLE `postals` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `from_title` varchar(255) DEFAULT NULL,
  `to_title` varchar(255) DEFAULT NULL,
  `reference_no` varchar(255) DEFAULT NULL,
  `date` date DEFAULT NULL,
  `address` text DEFAULT NULL,
  `type` int(11) DEFAULT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `prescriptions`
--

CREATE TABLE `prescriptions` (
  `id` int(10) UNSIGNED NOT NULL,
  `patient_id` int(10) UNSIGNED NOT NULL,
  `doctor_id` bigint(20) UNSIGNED DEFAULT NULL,
  `food_allergies` varchar(255) DEFAULT NULL,
  `tendency_bleed` varchar(255) DEFAULT NULL,
  `heart_disease` varchar(255) DEFAULT NULL,
  `high_blood_pressure` varchar(255) DEFAULT NULL,
  `diabetic` varchar(255) DEFAULT NULL,
  `surgery` varchar(255) DEFAULT NULL,
  `accident` varchar(255) DEFAULT NULL,
  `others` varchar(255) DEFAULT NULL,
  `medical_history` varchar(255) DEFAULT NULL,
  `current_medication` varchar(255) DEFAULT NULL,
  `female_pregnancy` varchar(255) DEFAULT NULL,
  `breast_feeding` varchar(255) DEFAULT NULL,
  `health_insurance` varchar(255) DEFAULT NULL,
  `low_income` varchar(255) DEFAULT NULL,
  `reference` varchar(255) DEFAULT NULL,
  `status` tinyint(1) DEFAULT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `plus_rate` varchar(100) DEFAULT NULL,
  `temperature` varchar(100) DEFAULT NULL,
  `problem_description` varchar(100) DEFAULT NULL,
  `test` varchar(100) DEFAULT NULL,
  `advice` varchar(100) DEFAULT NULL,
  `next_visit_qty` varchar(100) DEFAULT NULL,
  `next_visit_time` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `prescriptions_medicines`
--

CREATE TABLE `prescriptions_medicines` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `prescription_id` int(10) UNSIGNED NOT NULL,
  `medicine` int(10) UNSIGNED NOT NULL,
  `dosage` varchar(255) DEFAULT NULL,
  `day` varchar(255) DEFAULT NULL,
  `time` varchar(255) DEFAULT NULL,
  `dose_interval` int(11) NOT NULL,
  `comment` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchased_medicines`
--

CREATE TABLE `purchased_medicines` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `purchase_medicines_id` bigint(20) UNSIGNED NOT NULL,
  `medicine_id` int(10) UNSIGNED DEFAULT NULL,
  `expiry_date` datetime DEFAULT NULL,
  `lot_no` varchar(255) NOT NULL,
  `tax` double NOT NULL,
  `quantity` int(11) NOT NULL,
  `amount` double NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `tenant_id` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `purchased_medicines`
--

INSERT INTO `purchased_medicines` (`id`, `purchase_medicines_id`, `medicine_id`, `expiry_date`, `lot_no`, `tax`, `quantity`, `amount`, `created_at`, `updated_at`, `tenant_id`) VALUES
(1, 1, 1, '2025-07-25 00:00:00', '3', 0, 8, 810000, '2025-07-24 00:19:16', '2025-07-24 00:19:16', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a'),
(2, 2, 1, '2025-07-25 00:00:00', '3', 0, 8, 80, '2025-07-24 00:21:49', '2025-07-24 00:21:49', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a');

-- --------------------------------------------------------

--
-- Table structure for table `purchase_medicines`
--

CREATE TABLE `purchase_medicines` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `purchase_no` varchar(255) NOT NULL,
  `tax` double NOT NULL,
  `total` double NOT NULL,
  `net_amount` double NOT NULL,
  `payment_type` int(11) NOT NULL,
  `payment_status` tinyint(1) DEFAULT 1,
  `discount` double NOT NULL,
  `note` varchar(255) DEFAULT NULL,
  `payment_note` varchar(255) DEFAULT NULL,
  `tenant_id` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `purchase_medicines`
--

INSERT INTO `purchase_medicines` (`id`, `purchase_no`, `tax`, `total`, `net_amount`, `payment_type`, `payment_status`, `discount`, `note`, `payment_note`, `tenant_id`, `created_at`, `updated_at`) VALUES
(1, '260439', 0, 80, 0, 0, 1, 100, NULL, NULL, '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-24 00:19:16', '2025-07-24 00:19:16'),
(2, '480508', 0, 80, 80, 1, 1, 0, NULL, NULL, '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-24 00:21:49', '2025-07-24 00:21:49');

-- --------------------------------------------------------

--
-- Table structure for table `radiology_categories`
--

CREATE TABLE `radiology_categories` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(160) NOT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `radiology_tests`
--

CREATE TABLE `radiology_tests` (
  `id` int(10) UNSIGNED NOT NULL,
  `test_name` varchar(160) NOT NULL,
  `short_name` varchar(255) NOT NULL,
  `test_type` varchar(255) NOT NULL,
  `category_id` int(10) UNSIGNED NOT NULL,
  `subcategory` varchar(255) DEFAULT NULL,
  `report_days` int(11) DEFAULT NULL,
  `charge_category_id` int(10) UNSIGNED NOT NULL,
  `standard_charge` double NOT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `charge_id` int(10) UNSIGNED DEFAULT NULL,
  `patient_id` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `receptionists`
--

CREATE TABLE `receptionists` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `receptionists`
--

INSERT INTO `receptionists` (`id`, `user_id`, `tenant_id`, `created_at`, `updated_at`) VALUES
(1, 54, '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-23 23:34:59', '2025-07-23 23:34:59'),
(2, 55, '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-23 23:36:49', '2025-07-23 23:36:49');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_has_permissions`
--

INSERT INTO `role_has_permissions` (`permission_id`, `role_id`) VALUES
(1, 1),
(1, 10),
(2, 1),
(2, 4),
(2, 5),
(2, 10),
(3, 1),
(3, 4),
(3, 5),
(3, 10),
(4, 1),
(4, 2),
(4, 3),
(4, 4),
(4, 5),
(4, 10),
(5, 1),
(5, 2),
(5, 3),
(5, 4),
(5, 10),
(6, 1),
(6, 2),
(6, 4),
(6, 5),
(6, 10),
(7, 1),
(7, 2),
(7, 3),
(7, 4),
(7, 5),
(7, 10),
(8, 1),
(8, 2),
(8, 3),
(8, 4),
(8, 5),
(8, 10),
(9, 1),
(9, 10),
(10, 1),
(10, 10),
(11, 1),
(11, 2),
(11, 3),
(11, 4),
(11, 5),
(11, 6),
(11, 7),
(11, 10),
(12, 1),
(12, 2),
(12, 3),
(12, 4),
(12, 5),
(12, 10),
(13, 1),
(13, 2),
(13, 3),
(13, 4),
(13, 5),
(13, 10),
(14, 1),
(14, 2),
(14, 3),
(14, 4),
(14, 5),
(14, 10),
(15, 1),
(15, 2),
(15, 3),
(15, 4),
(15, 5),
(15, 6),
(15, 7),
(15, 10),
(16, 1),
(16, 10),
(17, 1),
(17, 10),
(18, 1),
(18, 2),
(18, 4),
(18, 5),
(18, 10),
(19, 1),
(19, 3),
(19, 5),
(19, 10),
(20, 1),
(20, 2),
(20, 4),
(20, 5),
(20, 10),
(21, 1),
(21, 2),
(21, 3),
(21, 4),
(21, 6),
(21, 7),
(21, 10),
(22, 1),
(22, 2),
(22, 4),
(22, 5),
(22, 10),
(23, 1),
(23, 10),
(24, 1),
(24, 5);

-- --------------------------------------------------------

--
-- Table structure for table `sale_medicines`
--

CREATE TABLE `sale_medicines` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `medicine_bill_id` int(10) UNSIGNED NOT NULL,
  `medicine_id` int(10) UNSIGNED NOT NULL,
  `sale_quantity` int(11) NOT NULL,
  `sale_price` double NOT NULL,
  `tax` double NOT NULL,
  `expiry_date` date NOT NULL,
  `amount` double NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sale_medicines`
--

INSERT INTO `sale_medicines` (`id`, `medicine_bill_id`, `medicine_id`, `sale_quantity`, `sale_price`, `tax`, `expiry_date`, `amount`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 2, 19, 0, '2025-07-25', 38, '2025-07-24 00:20:57', '2025-07-24 00:20:57');

-- --------------------------------------------------------

--
-- Table structure for table `schedules`
--

CREATE TABLE `schedules` (
  `id` int(10) UNSIGNED NOT NULL,
  `doctor_id` bigint(20) UNSIGNED NOT NULL,
  `per_patient_time` time NOT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `schedules`
--

INSERT INTO `schedules` (`id`, `doctor_id`, `per_patient_time`, `tenant_id`, `created_at`, `updated_at`) VALUES
(1, 1, '01:00:00', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 12:37:43', '2025-06-23 12:37:43'),
(2, 2, '01:00:00', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-29 11:33:35', '2025-06-29 11:33:35'),
(3, 3, '01:00:00', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-23 21:27:55', '2025-07-23 21:27:55'),
(4, 4, '01:00:00', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-23 21:49:33', '2025-07-23 21:49:33'),
(5, 5, '01:00:00', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-23 23:10:12', '2025-07-23 23:10:12'),
(6, 6, '01:00:00', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-24 00:08:05', '2025-07-24 00:08:05');

-- --------------------------------------------------------

--
-- Table structure for table `schedule_days`
--

CREATE TABLE `schedule_days` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `doctor_id` bigint(20) UNSIGNED NOT NULL,
  `schedule_id` int(10) UNSIGNED NOT NULL,
  `available_on` varchar(255) NOT NULL,
  `available_from` time NOT NULL,
  `available_to` time NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `schedule_days`
--

INSERT INTO `schedule_days` (`id`, `doctor_id`, `schedule_id`, `available_on`, `available_from`, `available_to`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'Monday', '10:00:00', '19:30:00', '2025-06-23 12:37:43', '2025-06-23 12:37:43'),
(2, 1, 1, 'Tuesday', '10:00:00', '19:30:00', '2025-06-23 12:37:43', '2025-06-23 12:37:43'),
(3, 1, 1, 'Wednesday', '10:00:00', '19:30:00', '2025-06-23 12:37:43', '2025-06-23 12:37:43'),
(4, 1, 1, 'Thursday', '10:00:00', '19:30:00', '2025-06-23 12:37:43', '2025-06-23 12:37:43'),
(5, 1, 1, 'Friday', '10:00:00', '19:30:00', '2025-06-23 12:37:43', '2025-06-23 12:37:43'),
(6, 1, 1, 'Saturday', '10:00:00', '19:30:00', '2025-06-23 12:37:43', '2025-06-23 12:37:43'),
(7, 1, 1, 'Sunday', '10:00:00', '19:30:00', '2025-06-23 12:37:43', '2025-06-23 12:37:43'),
(8, 2, 2, 'Monday', '10:00:00', '19:30:00', '2025-06-29 11:33:35', '2025-06-29 11:33:35'),
(9, 2, 2, 'Tuesday', '10:00:00', '19:30:00', '2025-06-29 11:33:35', '2025-06-29 11:33:35'),
(10, 2, 2, 'Wednesday', '10:00:00', '19:30:00', '2025-06-29 11:33:35', '2025-06-29 11:33:35'),
(11, 2, 2, 'Thursday', '10:00:00', '19:30:00', '2025-06-29 11:33:35', '2025-06-29 11:33:35'),
(12, 2, 2, 'Friday', '10:00:00', '19:30:00', '2025-06-29 11:33:35', '2025-06-29 11:33:35'),
(13, 2, 2, 'Saturday', '10:00:00', '19:30:00', '2025-06-29 11:33:35', '2025-06-29 11:33:35'),
(14, 2, 2, 'Sunday', '10:00:00', '19:30:00', '2025-06-29 11:33:35', '2025-06-29 11:33:35'),
(15, 3, 3, 'Monday', '10:00:00', '19:30:00', '2025-07-23 21:27:55', '2025-07-23 21:27:55'),
(16, 3, 3, 'Tuesday', '10:00:00', '19:30:00', '2025-07-23 21:27:55', '2025-07-23 21:27:55'),
(17, 3, 3, 'Wednesday', '10:00:00', '19:30:00', '2025-07-23 21:27:55', '2025-07-23 21:27:55'),
(18, 3, 3, 'Thursday', '10:00:00', '19:30:00', '2025-07-23 21:27:55', '2025-07-23 21:27:55'),
(19, 3, 3, 'Friday', '10:00:00', '19:30:00', '2025-07-23 21:27:55', '2025-07-23 21:27:55'),
(20, 3, 3, 'Saturday', '10:00:00', '19:30:00', '2025-07-23 21:27:55', '2025-07-23 21:27:55'),
(21, 3, 3, 'Sunday', '10:00:00', '19:30:00', '2025-07-23 21:27:55', '2025-07-23 21:27:55'),
(22, 4, 4, 'Monday', '10:00:00', '19:30:00', '2025-07-23 21:49:33', '2025-07-23 21:49:33'),
(23, 4, 4, 'Tuesday', '10:00:00', '19:30:00', '2025-07-23 21:49:33', '2025-07-23 21:49:33'),
(24, 4, 4, 'Wednesday', '10:00:00', '19:30:00', '2025-07-23 21:49:33', '2025-07-23 21:49:33'),
(25, 4, 4, 'Thursday', '10:00:00', '19:30:00', '2025-07-23 21:49:33', '2025-07-23 21:49:33'),
(26, 4, 4, 'Friday', '10:00:00', '19:30:00', '2025-07-23 21:49:33', '2025-07-23 21:49:33'),
(27, 4, 4, 'Saturday', '10:00:00', '19:30:00', '2025-07-23 21:49:33', '2025-07-23 21:49:33'),
(28, 4, 4, 'Sunday', '10:00:00', '19:30:00', '2025-07-23 21:49:33', '2025-07-23 21:49:33'),
(29, 5, 5, 'Monday', '10:00:00', '19:30:00', '2025-07-23 23:10:12', '2025-07-23 23:10:12'),
(30, 5, 5, 'Tuesday', '10:00:00', '19:30:00', '2025-07-23 23:10:12', '2025-07-23 23:10:12'),
(31, 5, 5, 'Wednesday', '10:00:00', '19:30:00', '2025-07-23 23:10:12', '2025-07-23 23:10:12'),
(32, 5, 5, 'Thursday', '10:00:00', '19:30:00', '2025-07-23 23:10:12', '2025-07-23 23:10:12'),
(33, 5, 5, 'Friday', '10:00:00', '19:30:00', '2025-07-23 23:10:12', '2025-07-23 23:10:12'),
(34, 5, 5, 'Saturday', '10:00:00', '19:30:00', '2025-07-23 23:10:12', '2025-07-23 23:10:12'),
(35, 5, 5, 'Sunday', '10:00:00', '19:30:00', '2025-07-23 23:10:12', '2025-07-23 23:10:12'),
(36, 6, 6, 'Monday', '10:00:00', '19:30:00', '2025-07-24 00:08:05', '2025-07-24 00:08:05'),
(37, 6, 6, 'Tuesday', '10:00:00', '19:30:00', '2025-07-24 00:08:05', '2025-07-24 00:08:05'),
(38, 6, 6, 'Wednesday', '10:00:00', '19:30:00', '2025-07-24 00:08:05', '2025-07-24 00:08:05'),
(39, 6, 6, 'Thursday', '10:00:00', '19:30:00', '2025-07-24 00:08:05', '2025-07-24 00:08:05'),
(40, 6, 6, 'Friday', '10:00:00', '19:30:00', '2025-07-24 00:08:05', '2025-07-24 00:08:05'),
(41, 6, 6, 'Saturday', '10:00:00', '19:30:00', '2025-07-24 00:08:05', '2025-07-24 00:08:05'),
(42, 6, 6, 'Sunday', '10:00:00', '19:30:00', '2025-07-24 00:08:05', '2025-07-24 00:08:05');

-- --------------------------------------------------------

--
-- Table structure for table `section_fives`
--

CREATE TABLE `section_fives` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `main_img_url` varchar(255) NOT NULL,
  `card_img_url_one` varchar(255) NOT NULL,
  `card_img_url_two` varchar(255) NOT NULL,
  `card_img_url_three` varchar(255) NOT NULL,
  `card_img_url_four` varchar(255) NOT NULL,
  `card_one_number` int(11) NOT NULL,
  `card_two_number` int(11) NOT NULL,
  `card_three_number` int(11) NOT NULL,
  `card_four_number` int(11) NOT NULL,
  `card_one_text` varchar(15) NOT NULL,
  `card_two_text` varchar(15) NOT NULL,
  `card_three_text` varchar(15) NOT NULL,
  `card_four_text` varchar(15) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `section_fives`
--

INSERT INTO `section_fives` (`id`, `main_img_url`, `card_img_url_one`, `card_img_url_two`, `card_img_url_three`, `card_img_url_four`, `card_one_number`, `card_two_number`, `card_three_number`, `card_four_number`, `card_one_text`, `card_two_text`, `card_three_text`, `card_four_text`, `created_at`, `updated_at`) VALUES
(1, 'https://hms-saas.nyc3.digitaloceanspaces.com/14/07.png', 'https://hms-saas.nyc3.digitaloceanspaces.com/15/card_img_url_one.png', 'https://hms-saas.nyc3.digitaloceanspaces.com/16/card_img_url_two.png', 'https://hms-saas.nyc3.digitaloceanspaces.com/17/card_img_url_three.png', 'https://hms-saas.nyc3.digitaloceanspaces.com/18/card_imf_url_four.png', 234, 455, 365, 528, 'Services', 'Team Members', 'Happy Patients', 'Tonic Research', '2025-03-28 04:34:56', '2025-03-28 04:34:57');

-- --------------------------------------------------------

--
-- Table structure for table `section_fours`
--

CREATE TABLE `section_fours` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `text_main` varchar(30) NOT NULL,
  `text_secondary` varchar(160) NOT NULL,
  `img_url_one` varchar(255) NOT NULL,
  `img_url_two` varchar(255) NOT NULL,
  `img_url_three` varchar(255) NOT NULL,
  `img_url_four` varchar(255) NOT NULL,
  `img_url_five` varchar(255) NOT NULL,
  `img_url_six` varchar(255) NOT NULL,
  `card_text_one` varchar(20) NOT NULL,
  `card_text_two` varchar(20) NOT NULL,
  `card_text_three` varchar(20) NOT NULL,
  `card_text_four` varchar(20) NOT NULL,
  `card_text_five` varchar(20) NOT NULL,
  `card_text_six` varchar(20) NOT NULL,
  `card_text_one_secondary` varchar(100) NOT NULL,
  `card_text_two_secondary` varchar(100) NOT NULL,
  `card_text_three_secondary` varchar(100) NOT NULL,
  `card_text_four_secondary` varchar(100) NOT NULL,
  `card_text_five_secondary` varchar(100) NOT NULL,
  `card_text_six_secondary` varchar(100) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `section_fours`
--

INSERT INTO `section_fours` (`id`, `text_main`, `text_secondary`, `img_url_one`, `img_url_two`, `img_url_three`, `img_url_four`, `img_url_five`, `img_url_six`, `card_text_one`, `card_text_two`, `card_text_three`, `card_text_four`, `card_text_five`, `card_text_six`, `card_text_one_secondary`, `card_text_two_secondary`, `card_text_three_secondary`, `card_text_four_secondary`, `card_text_five_secondary`, `card_text_six_secondary`, `created_at`, `updated_at`) VALUES
(1, 'Grow Your Hospital', 'We Help To Grow Your Hospital Beyond Your Expectation', 'https://hms-saas.nyc3.digitaloceanspaces.com/8/bulit_seo.png', 'https://hms-saas.nyc3.digitaloceanspaces.com/9/hospital_profile.png', 'https://hms-saas.nyc3.digitaloceanspaces.com/10/online_appointment.png', 'https://hms-saas.nyc3.digitaloceanspaces.com/11/articles.png', 'https://hms-saas.nyc3.digitaloceanspaces.com/12/easy_to_use.png', 'https://hms-saas.nyc3.digitaloceanspaces.com/13/support.jpeg', 'Built SEO', 'Hospital Profile', 'Online Appointment', 'Articles', 'Easy to Use', '24*7 Support', 'SEO Brings Higher patient retention Rates which will Results into Higher Conversion Rate.', 'More than 80% of people searching for medical professionals make their selection from HMS.', 'Provide comfort to your patients in this pandemic situation to book online appointments.', 'Keep updated with latest techniques/knowledge/research to build a professional network.', 'Top quality Software with all Features easy to use and easily accessible.', 'Any time we are here to help you.', '2025-03-28 04:34:54', '2025-03-28 04:34:56');

-- --------------------------------------------------------

--
-- Table structure for table `section_ones`
--

CREATE TABLE `section_ones` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `text_main` varchar(45) NOT NULL,
  `text_secondary` varchar(135) NOT NULL,
  `img_url` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `section_ones`
--

INSERT INTO `section_ones` (`id`, `text_main`, `text_secondary`, `img_url`, `created_at`, `updated_at`) VALUES
(1, 'Manage Hospital Never Before', 'A Next Level Evolution In Healthcare IT, Web Based EMR, Revenue Cycle Management Solution, Designed To Meet The Opportunities.', 'https://drqure.in/uploads/34/01JXAWFJB2796ZWAEEJVX4NKP7.png', '2025-03-28 04:34:52', '2025-06-10 00:40:46');

-- --------------------------------------------------------

--
-- Table structure for table `section_threes`
--

CREATE TABLE `section_threes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `text_main` varchar(30) NOT NULL,
  `text_secondary` varchar(160) NOT NULL,
  `img_url` varchar(255) NOT NULL,
  `text_one` varchar(50) NOT NULL,
  `text_two` varchar(50) NOT NULL,
  `text_three` varchar(50) DEFAULT NULL,
  `text_four` varchar(50) DEFAULT NULL,
  `text_five` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `section_threes`
--

INSERT INTO `section_threes` (`id`, `text_main`, `text_secondary`, `img_url`, `text_one`, `text_two`, `text_three`, `text_four`, `text_five`, `created_at`, `updated_at`) VALUES
(1, 'Why Dr Qure?', 'We have implemented, Hospital SAAS for our patient\'s registration, appointment scheduling, inpatient management, ICU management, OT management, pharmacy.', 'https://drqure.in/uploads/7/section_three_sass.png', 'Fully Secure', 'Easy To Use', 'Regular Updates', '24*7 Support', NULL, '2025-03-28 04:34:54', '2025-06-10 00:42:09');

-- --------------------------------------------------------

--
-- Table structure for table `section_twos`
--

CREATE TABLE `section_twos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `text_main` varchar(30) NOT NULL,
  `text_secondary` varchar(160) NOT NULL,
  `card_one_image` varchar(255) NOT NULL,
  `card_one_text` varchar(20) NOT NULL,
  `card_one_text_secondary` varchar(90) NOT NULL,
  `card_two_image` varchar(255) NOT NULL,
  `card_two_text` varchar(20) NOT NULL,
  `card_two_text_secondary` varchar(90) NOT NULL,
  `card_third_image` varchar(255) NOT NULL,
  `card_third_text` varchar(20) NOT NULL,
  `card_third_text_secondary` varchar(90) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `section_twos`
--

INSERT INTO `section_twos` (`id`, `text_main`, `text_secondary`, `card_one_image`, `card_one_text`, `card_one_text_secondary`, `card_two_image`, `card_two_text`, `card_two_text_secondary`, `card_third_image`, `card_third_text`, `card_third_text_secondary`, `created_at`, `updated_at`) VALUES
(1, 'Protect Your Health', 'Our medical clinic provides quality care for the entire family while maintaining a personable atmosphere best services.', 'https://hms-saas.nyc3.digitaloceanspaces.com/4/appointment_schedule.png', 'Schedule Appointment', 'Makes it Easy for patients to Book Appointment online from anywhere &amp; anytime.', 'https://hms-saas.nyc3.digitaloceanspaces.com/5/ipd_manage.png', 'OPD Management', 'Easily Manage Appointments with one.', 'https://hms-saas.nyc3.digitaloceanspaces.com/6/opd_manage.png', 'IPD Management', 'This module of hospital management system is designed to manage all Inpatient department', '2025-03-28 04:34:53', '2025-03-28 04:34:54');

-- --------------------------------------------------------

--
-- Table structure for table `services`
--

CREATE TABLE `services` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(160) NOT NULL,
  `description` text DEFAULT NULL,
  `quantity` int(11) NOT NULL,
  `rate` double NOT NULL,
  `status` int(11) NOT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `service_sliders`
--

CREATE TABLE `service_sliders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `service_sliders`
--

INSERT INTO `service_sliders` (`id`, `created_at`, `updated_at`) VALUES
(1, '2025-03-28 04:34:59', '2025-03-28 04:34:59'),
(2, '2025-03-28 04:34:59', '2025-03-28 04:34:59'),
(3, '2025-03-28 04:34:59', '2025-03-28 04:34:59'),
(4, '2025-03-28 04:34:59', '2025-03-28 04:34:59'),
(5, '2025-03-28 04:35:00', '2025-03-28 04:35:00'),
(6, '2025-03-28 04:35:00', '2025-03-28 04:35:00'),
(7, '2025-03-28 04:35:00', '2025-03-28 04:35:00');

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

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` int(10) UNSIGNED NOT NULL,
  `key` varchar(255) NOT NULL,
  `value` varchar(255) DEFAULT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `key`, `value`, `tenant_id`, `created_at`, `updated_at`) VALUES
(1, 'phone_pe_enable', NULL, NULL, '2025-03-28 04:34:50', '2025-03-28 04:34:50'),
(2, 'phonepe_merchant_id', NULL, NULL, '2025-03-28 04:34:50', '2025-03-28 04:34:50'),
(3, 'phonepe_merchant_user_id', NULL, NULL, '2025-03-28 04:34:50', '2025-03-28 04:34:50'),
(4, 'phonepe_env', NULL, NULL, '2025-03-28 04:34:50', '2025-03-28 04:34:50'),
(5, 'phonepe_salt_key', NULL, NULL, '2025-03-28 04:34:50', '2025-03-28 04:34:50'),
(6, 'phonepe_salt_index', NULL, NULL, '2025-03-28 04:34:50', '2025-03-28 04:34:50'),
(7, 'phonepe_merchant_transaction_id', NULL, NULL, '2025-03-28 04:34:50', '2025-03-28 04:34:50'),
(8, 'flutterwave_enable', NULL, NULL, '2025-03-28 04:34:50', '2025-03-28 04:34:50'),
(9, 'flutterwave_public_key', NULL, NULL, '2025-03-28 04:34:50', '2025-03-28 04:34:50'),
(10, 'flutterwave_secret_key', NULL, NULL, '2025-03-28 04:34:50', '2025-03-28 04:34:50'),
(11, 'app_name', 'HMS', NULL, '2025-03-28 04:34:51', '2025-03-28 04:34:51'),
(12, 'app_logo', 'web/img/hms-saas-logo.png', NULL, '2025-03-28 04:34:51', '2025-03-28 04:34:51'),
(13, 'company_name', 'InfyOmLabs', NULL, '2025-03-28 04:34:51', '2025-03-28 04:34:51'),
(14, 'current_currency', 'inr', NULL, '2025-03-28 04:34:51', '2025-03-28 04:34:51'),
(15, 'hospital_address', '16/A saint Joseph Park', NULL, '2025-03-28 04:34:51', '2025-03-28 04:34:51'),
(16, 'hospital_email', 'cityhospital@gmail.com', NULL, '2025-03-28 04:34:51', '2025-03-28 04:34:51'),
(17, 'hospital_phone', '+919876543210', NULL, '2025-03-28 04:34:51', '2025-03-28 04:34:51'),
(18, 'hospital_from_day', 'Mon to Fri', NULL, '2025-03-28 04:34:51', '2025-03-28 04:34:51'),
(19, 'hospital_from_time', '9 AM to 9 PM', NULL, '2025-03-28 04:34:51', '2025-03-28 04:34:51'),
(20, 'favicon', 'web/img/hms-saas-favicon.ico', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(21, 'facebook_url', 'https://www.facebook.com/test', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(22, 'twitter_url', 'https://twitter.com/test?lang=en', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(23, 'instagram_url', 'https://www.instagram.com/?hl=en', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(24, 'linkedIn_url', 'https://www.linkedin.com/test', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(25, 'about_us', 'Over past 10+ years of experience and skills in various technologies, we built great scalable products.', NULL, '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(26, 'enable_google_recaptcha', '0', NULL, '2025-03-28 04:35:01', '2025-03-28 04:35:01'),
(27, 'app_name', 'HMS', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(28, 'app_logo', 'web/img/hms-saas-logo.png', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(29, 'company_name', 'InfyOmLabs', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(30, 'current_currency', 'inr', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(31, 'hospital_address', '16/A saint Joseph Park', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(32, 'hospital_email', 'cityhospital@gmail.com', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(33, 'hospital_phone', '+919876543210', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(34, 'hospital_from_day', 'Mon to Fri', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(35, 'hospital_from_time', '9 AM to 9 PM', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(36, 'favicon', 'web/img/hms-saas-favicon.ico', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(37, 'facebook_url', 'https://www.facebook.com/test', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(38, 'twitter_url', 'https://twitter.com/test?lang=en', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(39, 'instagram_url', 'https://www.instagram.com/?hl=en', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(40, 'linkedIn_url', 'https://www.linkedin.com/test', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(41, 'about_us', 'Over past 10+ years of experience and skills in various technologies, we built great scalable products.', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(42, 'enable_google_recaptcha', '0', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 22:03:27', '2025-06-04 22:03:27'),
(43, 'app_name', 'HMS', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(44, 'app_logo', 'web/img/hms-saas-logo.png', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(45, 'company_name', 'InfyOmLabs', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(46, 'current_currency', 'inr', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(47, 'hospital_address', '16/A saint Joseph Park', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(48, 'hospital_email', 'cityhospital@gmail.com', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(49, 'hospital_phone', '+919876543210', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(50, 'hospital_from_day', 'Mon to Fri', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(51, 'hospital_from_time', '9 AM to 9 PM', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(52, 'favicon', 'web/img/hms-saas-favicon.ico', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(53, 'facebook_url', 'https://www.facebook.com/test', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(54, 'twitter_url', 'https://twitter.com/test?lang=en', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(55, 'instagram_url', 'https://www.instagram.com/?hl=en', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(56, 'linkedIn_url', 'https://www.linkedin.com/test', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(57, 'about_us', 'Over past 10+ years of experience and skills in various technologies, we built great scalable products.', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:01', '2025-06-05 23:11:01'),
(58, 'enable_google_recaptcha', '0', '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 23:11:02', '2025-06-05 23:11:02'),
(59, 'app_name', 'HMS', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(60, 'app_logo', 'web/img/hms-saas-logo.png', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(61, 'company_name', 'InfyOmLabs', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(62, 'current_currency', 'inr', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(63, 'hospital_address', '16/A saint Joseph Park', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(64, 'hospital_email', 'cityhospital@gmail.com', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(65, 'hospital_phone', '+919876543210', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(66, 'hospital_from_day', 'Mon to Fri', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(67, 'hospital_from_time', '9 AM to 9 PM', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(68, 'favicon', 'web/img/hms-saas-favicon.ico', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(69, 'facebook_url', 'https://www.facebook.com/test', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(70, 'twitter_url', 'https://twitter.com/test?lang=en', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(71, 'instagram_url', 'https://www.instagram.com/?hl=en', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(72, 'linkedIn_url', 'https://www.linkedin.com/test', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(73, 'about_us', 'Over past 10+ years of experience and skills in various technologies, we built great scalable products.', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(74, 'enable_google_recaptcha', '0', '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 23:21:54', '2025-06-05 23:21:54'),
(75, 'app_name', 'HMS', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(76, 'app_logo', 'web/img/hms-saas-logo.png', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(77, 'company_name', 'InfyOmLabs', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(78, 'current_currency', 'inr', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(79, 'hospital_address', '16/A saint Joseph Park', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(80, 'hospital_email', 'cityhospital@gmail.com', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(81, 'hospital_phone', '+919876543210', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(82, 'hospital_from_day', 'Mon to Fri', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(83, 'hospital_from_time', '9 AM to 9 PM', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(84, 'favicon', 'web/img/hms-saas-favicon.ico', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(85, 'facebook_url', 'https://www.facebook.com/test', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(86, 'twitter_url', 'https://twitter.com/test?lang=en', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(87, 'instagram_url', 'https://www.instagram.com/?hl=en', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(88, 'linkedIn_url', 'https://www.linkedin.com/test', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(89, 'about_us', 'Over past 10+ years of experience and skills in various technologies, we built great scalable products.', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(90, 'enable_google_recaptcha', '0', '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(91, 'app_name', 'HMS', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(92, 'app_logo', 'web/img/hms-saas-logo.png', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(93, 'company_name', 'InfyOmLabs', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(94, 'current_currency', 'inr', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(95, 'hospital_address', '16/A saint Joseph Park', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(96, 'hospital_email', 'cityhospital@gmail.com', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(97, 'hospital_phone', '+919876543210', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(98, 'hospital_from_day', 'Mon to Fri', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(99, 'hospital_from_time', '9 AM to 9 PM', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(100, 'favicon', 'web/img/hms-saas-favicon.ico', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(101, 'facebook_url', 'https://www.facebook.com/test', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(102, 'twitter_url', 'https://twitter.com/test?lang=en', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(103, 'instagram_url', 'https://www.instagram.com/?hl=en', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(104, 'linkedIn_url', 'https://www.linkedin.com/test', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(105, 'about_us', 'Over past 10+ years of experience and skills in various technologies, we built great scalable products.', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(106, 'enable_google_recaptcha', '0', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(107, 'app_name', 'HMS', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(108, 'app_logo', 'web/img/hms-saas-logo.png', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(109, 'company_name', 'InfyOmLabs', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(110, 'current_currency', 'inr', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(111, 'hospital_address', '16/A saint Joseph Park', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(112, 'hospital_email', 'cityhospital@gmail.com', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(113, 'hospital_phone', '+919876543210', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(114, 'hospital_from_day', 'Mon to Fri', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(115, 'hospital_from_time', '9 AM to 9 PM', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(116, 'favicon', 'web/img/hms-saas-favicon.ico', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(117, 'facebook_url', 'https://www.facebook.com/test', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(118, 'twitter_url', 'https://twitter.com/test?lang=en', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(119, 'instagram_url', 'https://www.instagram.com/?hl=en', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(120, 'linkedIn_url', 'https://www.linkedin.com/test', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(121, 'about_us', 'Over past 10+ years of experience and skills in various technologies, we built great scalable products.', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(122, 'enable_google_recaptcha', '0', 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(123, 'app_name', 'HMS', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(124, 'app_logo', 'web/img/hms-saas-logo.png', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(125, 'company_name', 'InfyOmLabs', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(126, 'current_currency', 'inr', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(127, 'hospital_address', '16/A saint Joseph Park', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(128, 'hospital_email', 'cityhospital@gmail.com', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(129, 'hospital_phone', '+919876543210', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(130, 'hospital_from_day', 'Mon to Fri', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(131, 'hospital_from_time', '9 AM to 9 PM', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(132, 'favicon', 'web/img/hms-saas-favicon.ico', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(133, 'facebook_url', 'https://www.facebook.com/test', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(134, 'twitter_url', 'https://twitter.com/test?lang=en', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(135, 'instagram_url', 'https://www.instagram.com/?hl=en', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(136, 'linkedIn_url', 'https://www.linkedin.com/test', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(137, 'about_us', 'Over past 10+ years of experience and skills in various technologies, we built great scalable products.', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(138, 'enable_google_recaptcha', '0', 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(139, 'app_name', 'HMS', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(140, 'app_logo', 'web/img/hms-saas-logo.png', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(141, 'company_name', 'InfyOmLabs', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(142, 'current_currency', 'inr', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(143, 'hospital_address', '16/A saint Joseph Park', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(144, 'hospital_email', 'cityhospital@gmail.com', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(145, 'hospital_phone', '+919876543210', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(146, 'hospital_from_day', 'Mon to Fri', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(147, 'hospital_from_time', '9 AM to 9 PM', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(148, 'favicon', 'web/img/hms-saas-favicon.ico', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(149, 'facebook_url', 'https://www.facebook.com/test', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(150, 'twitter_url', 'https://twitter.com/test?lang=en', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(151, 'instagram_url', 'https://www.instagram.com/?hl=en', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(152, 'linkedIn_url', 'https://www.linkedin.com/test', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(153, 'about_us', 'Over past 10+ years of experience and skills in various technologies, we built great scalable products.', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(154, 'enable_google_recaptcha', '0', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(155, 'app_name', 'HMS', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(156, 'app_logo', 'web/img/hms-saas-logo.png', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(157, 'company_name', 'InfyOmLabs', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(158, 'current_currency', 'inr', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(159, 'hospital_address', '16/A saint Joseph Park', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(160, 'hospital_email', 'cityhospital@gmail.com', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(161, 'hospital_phone', '+919876543210', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(162, 'hospital_from_day', 'Mon to Fri', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(163, 'hospital_from_time', '9 AM to 9 PM', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(164, 'favicon', 'web/img/hms-saas-favicon.ico', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(165, 'facebook_url', 'https://www.facebook.com/test', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(166, 'twitter_url', 'https://twitter.com/test?lang=en', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(167, 'instagram_url', 'https://www.instagram.com/?hl=en', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(168, 'linkedIn_url', 'https://www.linkedin.com/test', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(169, 'about_us', 'Over past 10+ years of experience and skills in various technologies, we built great scalable products.', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(170, 'enable_google_recaptcha', '0', 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 12:57:28', '2025-06-06 12:57:28'),
(171, 'app_name', 'HMS', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(172, 'app_logo', 'web/img/hms-saas-logo.png', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(173, 'company_name', 'InfyOmLabs', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(174, 'current_currency', 'inr', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(175, 'hospital_address', '16/A saint Joseph Park', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(176, 'hospital_email', 'cityhospital@gmail.com', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(177, 'hospital_phone', '+919876543210', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(178, 'hospital_from_day', 'Mon to Fri', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(179, 'hospital_from_time', '9 AM to 9 PM', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(180, 'favicon', 'web/img/hms-saas-favicon.ico', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(181, 'facebook_url', 'https://www.facebook.com/test', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(182, 'twitter_url', 'https://twitter.com/test?lang=en', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(183, 'instagram_url', 'https://www.instagram.com/?hl=en', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(184, 'linkedIn_url', 'https://www.linkedin.com/test', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(185, 'about_us', 'Over past 10+ years of experience and skills in various technologies, we built great scalable products.', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(186, 'enable_google_recaptcha', '0', '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(187, 'app_name', 'HMS', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(188, 'app_logo', 'web/img/hms-saas-logo.png', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(189, 'company_name', 'InfyOmLabs', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(190, 'current_currency', 'inr', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(191, 'hospital_address', '16/A saint Joseph Park', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(192, 'hospital_email', 'cityhospital@gmail.com', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(193, 'hospital_phone', '+919876543210', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(194, 'hospital_from_day', 'Mon to Fri', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(195, 'hospital_from_time', '9 AM to 9 PM', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(196, 'favicon', 'web/img/hms-saas-favicon.ico', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(197, 'facebook_url', 'https://www.facebook.com/test', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(198, 'twitter_url', 'https://twitter.com/test?lang=en', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(199, 'instagram_url', 'https://www.instagram.com/?hl=en', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(200, 'linkedIn_url', 'https://www.linkedin.com/test', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(201, 'about_us', 'Over past 10+ years of experience and skills in various technologies, we built great scalable products.', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(202, 'enable_google_recaptcha', '0', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 10:10:35', '2025-06-23 10:10:35'),
(203, 'app_name', 'HMS', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(204, 'app_logo', 'web/img/hms-saas-logo.png', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(205, 'company_name', 'InfyOmLabs', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(206, 'current_currency', 'inr', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(207, 'hospital_address', '16/A saint Joseph Park', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(208, 'hospital_email', 'cityhospital@gmail.com', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(209, 'hospital_phone', '+919876543210', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(210, 'hospital_from_day', 'Mon to Fri', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(211, 'hospital_from_time', '9 AM to 9 PM', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(212, 'favicon', 'web/img/hms-saas-favicon.ico', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(213, 'facebook_url', 'https://www.facebook.com/test', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(214, 'twitter_url', 'https://twitter.com/test?lang=en', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(215, 'instagram_url', 'https://www.instagram.com/?hl=en', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(216, 'linkedIn_url', 'https://www.linkedin.com/test', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(217, 'about_us', 'Over past 10+ years of experience and skills in various technologies, we built great scalable products.', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(218, 'enable_google_recaptcha', '0', 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(219, 'app_name', 'HMS', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(220, 'app_logo', 'web/img/hms-saas-logo.png', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(221, 'company_name', 'InfyOmLabs', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(222, 'current_currency', 'inr', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(223, 'hospital_address', '16/A saint Joseph Park', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(224, 'hospital_email', 'cityhospital@gmail.com', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(225, 'hospital_phone', '+919876543210', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(226, 'hospital_from_day', 'Mon to Fri', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(227, 'hospital_from_time', '9 AM to 9 PM', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(228, 'favicon', 'web/img/hms-saas-favicon.ico', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(229, 'facebook_url', 'https://www.facebook.com/test', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(230, 'twitter_url', 'https://twitter.com/test?lang=en', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(231, 'instagram_url', 'https://www.instagram.com/?hl=en', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(232, 'linkedIn_url', 'https://www.linkedin.com/test', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(233, 'about_us', 'Over past 10+ years of experience and skills in various technologies, we built great scalable products.', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(234, 'enable_google_recaptcha', '0', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(235, 'app_name', 'HMS', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(236, 'app_logo', 'web/img/hms-saas-logo.png', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(237, 'company_name', 'InfyOmLabs', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(238, 'current_currency', 'inr', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(239, 'hospital_address', '16/A saint Joseph Park', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(240, 'hospital_email', 'cityhospital@gmail.com', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(241, 'hospital_phone', '+919876543210', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(242, 'hospital_from_day', 'Mon to Fri', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(243, 'hospital_from_time', '9 AM to 9 PM', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(244, 'favicon', 'web/img/hms-saas-favicon.ico', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(245, 'facebook_url', 'https://www.facebook.com/test', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(246, 'twitter_url', 'https://twitter.com/test?lang=en', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(247, 'instagram_url', 'https://www.instagram.com/?hl=en', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(248, 'linkedIn_url', 'https://www.linkedin.com/test', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(249, 'about_us', 'Over past 10+ years of experience and skills in various technologies, we built great scalable products.', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(250, 'enable_google_recaptcha', '0', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 23:19:47', '2025-07-20 23:19:47'),
(251, 'app_name', 'HMS', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:00', '2025-07-20 23:44:00'),
(252, 'app_logo', 'web/img/hms-saas-logo.png', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:00', '2025-07-20 23:44:00'),
(253, 'company_name', 'InfyOmLabs', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:00', '2025-07-20 23:44:00'),
(254, 'current_currency', 'inr', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:00', '2025-07-20 23:44:00'),
(255, 'hospital_address', '16/A saint Joseph Park', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:00', '2025-07-20 23:44:00'),
(256, 'hospital_email', 'cityhospital@gmail.com', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:00', '2025-07-20 23:44:00'),
(257, 'hospital_phone', '+919876543210', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:00', '2025-07-20 23:44:00'),
(258, 'hospital_from_day', 'Mon to Fri', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:00', '2025-07-20 23:44:00'),
(259, 'hospital_from_time', '9 AM to 9 PM', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:00', '2025-07-20 23:44:00'),
(260, 'favicon', 'web/img/hms-saas-favicon.ico', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:00', '2025-07-20 23:44:00'),
(261, 'facebook_url', 'https://www.facebook.com/test', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:00', '2025-07-20 23:44:00'),
(262, 'twitter_url', 'https://twitter.com/test?lang=en', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:00', '2025-07-20 23:44:00'),
(263, 'instagram_url', 'https://www.instagram.com/?hl=en', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:00', '2025-07-20 23:44:00'),
(264, 'linkedIn_url', 'https://www.linkedin.com/test', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:00', '2025-07-20 23:44:00'),
(265, 'about_us', 'Over past 10+ years of experience and skills in various technologies, we built great scalable products.', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:00', '2025-07-20 23:44:00'),
(266, 'enable_google_recaptcha', '0', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(267, 'app_name', 'HMS', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(268, 'app_logo', 'web/img/hms-saas-logo.png', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(269, 'company_name', 'InfyOmLabs', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(270, 'current_currency', 'inr', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(271, 'hospital_address', '16/A saint Joseph Park', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(272, 'hospital_email', 'cityhospital@gmail.com', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(273, 'hospital_phone', '+919876543210', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(274, 'hospital_from_day', 'Mon to Fri', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(275, 'hospital_from_time', '9 AM to 9 PM', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(276, 'favicon', 'web/img/hms-saas-favicon.ico', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(277, 'facebook_url', 'https://www.facebook.com/test', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(278, 'twitter_url', 'https://twitter.com/test?lang=en', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(279, 'instagram_url', 'https://www.instagram.com/?hl=en', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(280, 'linkedIn_url', 'https://www.linkedin.com/test', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(281, 'about_us', 'Over past 10+ years of experience and skills in various technologies, we built great scalable products.', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23'),
(282, 'enable_google_recaptcha', '0', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 19:11:23', '2025-07-30 19:11:23');

-- --------------------------------------------------------

--
-- Table structure for table `smart_patient_cards`
--

CREATE TABLE `smart_patient_cards` (
  `id` int(10) UNSIGNED NOT NULL,
  `template_name` varchar(255) NOT NULL,
  `header_color` varchar(255) NOT NULL,
  `show_email` tinyint(1) NOT NULL,
  `show_phone` tinyint(1) NOT NULL,
  `show_dob` tinyint(1) NOT NULL,
  `show_blood_group` tinyint(1) NOT NULL,
  `show_address` tinyint(1) NOT NULL,
  `show_patient_unique_id` tinyint(1) NOT NULL,
  `show_insurance` tinyint(1) NOT NULL DEFAULT 0,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sms`
--

CREATE TABLE `sms` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `send_to` bigint(20) UNSIGNED DEFAULT NULL,
  `region_code` varchar(255) DEFAULT NULL,
  `phone_number` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `send_by` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `subscribes`
--

CREATE TABLE `subscribes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `email` varchar(255) NOT NULL,
  `subscribe` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `subscribes`
--

INSERT INTO `subscribes` (`id`, `email`, `subscribe`, `created_at`, `updated_at`) VALUES
(1, 'rahulbalhararkb@gmail.com', 1, '2025-06-15 10:31:46', '2025-06-15 10:31:46');

-- --------------------------------------------------------

--
-- Table structure for table `subscriptions`
--

CREATE TABLE `subscriptions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `subscription_plan_id` bigint(20) UNSIGNED DEFAULT NULL,
  `transaction_id` bigint(20) UNSIGNED DEFAULT NULL,
  `plan_amount` double NOT NULL,
  `plan_frequency` int(11) NOT NULL DEFAULT 1 COMMENT '1 = Month, 2 = Year',
  `starts_at` datetime NOT NULL,
  `ends_at` datetime NOT NULL,
  `trial_ends_at` datetime DEFAULT NULL,
  `sms_limit` bigint(20) NOT NULL DEFAULT 0,
  `status` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `subscriptions`
--

INSERT INTO `subscriptions` (`id`, `user_id`, `subscription_plan_id`, `transaction_id`, `plan_amount`, `plan_frequency`, `starts_at`, `ends_at`, `trial_ends_at`, `sms_limit`, `status`, `created_at`, `updated_at`) VALUES
(1, 7, 1, NULL, 10, 1, '2025-06-04 15:03:27', '2025-09-01 00:00:00', '2025-06-11 15:03:27', 0, 1, '2025-06-04 22:03:27', '2025-07-20 23:03:34'),
(2, 12, 1, NULL, 10, 1, '2025-06-05 16:11:02', '2025-06-12 16:11:02', '2025-06-12 16:11:02', 0, 1, '2025-06-05 23:11:02', '2025-06-05 23:11:02'),
(3, 13, 1, NULL, 10, 1, '2025-06-05 16:21:54', '2025-06-12 16:21:54', '2025-06-12 16:21:54', 0, 1, '2025-06-05 23:21:54', '2025-06-05 23:21:54'),
(4, 14, 1, NULL, 10, 1, '2025-06-05 16:25:50', '2025-06-12 16:25:50', '2025-06-12 16:25:50', 0, 1, '2025-06-05 23:25:50', '2025-06-05 23:25:50'),
(5, 15, 1, NULL, 10, 1, '2025-06-05 16:58:32', '2025-06-12 16:58:32', '2025-06-12 16:58:32', 0, 1, '2025-06-05 23:58:32', '2025-06-05 23:58:32'),
(6, 16, 1, NULL, 10, 1, '2025-06-05 17:06:24', '2025-06-12 17:06:24', '2025-06-12 17:06:24', 0, 1, '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(7, 17, 1, NULL, 10, 1, '2025-06-06 05:44:58', '2025-06-13 05:44:58', '2025-06-13 05:44:58', 0, 1, '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(8, 18, 1, NULL, 10, 1, '2025-06-06 05:50:20', '2025-06-13 05:50:20', '2025-06-13 05:50:20', 0, 1, '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(9, 19, 1, NULL, 10, 1, '2025-06-06 05:57:28', '2025-06-13 05:57:28', '2025-06-13 05:57:28', 0, 1, '2025-06-06 12:57:28', '2025-06-06 12:57:28'),
(10, 20, 1, NULL, 10, 1, '2025-06-06 05:58:21', '2025-06-13 05:58:21', '2025-06-13 05:58:21', 0, 1, '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(11, 21, 1, NULL, 10, 1, '2025-06-23 03:10:35', '2025-08-31 03:10:35', '2025-06-30 03:10:35', 0, 1, '2025-06-23 10:10:35', '2025-07-30 18:32:41'),
(12, 26, 2, NULL, 10000, 2, '2025-06-26 11:07:53', '2025-07-26 11:07:53', '2025-07-26 11:07:53', 0, 1, '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(13, 31, 2, NULL, 10000, 2, '2025-07-20 16:19:27', '2025-08-19 16:19:27', '2025-08-19 16:19:27', 0, 1, '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(14, 32, 2, NULL, 10000, 2, '2025-07-20 16:19:47', '2025-08-19 16:19:47', '2025-08-19 16:19:47', 0, 1, '2025-07-20 23:19:47', '2025-07-20 23:19:47'),
(15, 33, 2, NULL, 10000, 2, '2025-07-20 16:44:01', '2025-08-19 16:44:01', '2025-08-19 16:44:01', 0, 1, '2025-07-20 23:44:01', '2025-07-20 23:44:01'),
(16, 40, 2, NULL, 10000, 2, '2025-07-23 16:04:50', '2025-08-22 16:04:50', '2025-08-22 16:04:50', 0, 1, '2025-07-23 23:04:50', '2025-07-23 23:04:50'),
(17, 62, 2, NULL, 10000, 2, '2025-07-30 12:11:23', '2026-05-26 12:11:23', '2026-05-26 12:11:23', 0, 1, '2025-07-30 19:11:23', '2025-07-30 19:11:23');

-- --------------------------------------------------------

--
-- Table structure for table `subscription_plans`
--

CREATE TABLE `subscription_plans` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `currency` varchar(255) DEFAULT 'usd',
  `name` varchar(255) NOT NULL,
  `price` double DEFAULT 0,
  `frequency` int(11) NOT NULL DEFAULT 1 COMMENT '1 = Month, 2 = Year',
  `is_default` int(11) NOT NULL DEFAULT 0,
  `trial_days` int(11) NOT NULL DEFAULT 0 COMMENT 'Default validity will be 7 trial days',
  `sms_limit` bigint(20) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `subscription_plans`
--

INSERT INTO `subscription_plans` (`id`, `currency`, `name`, `price`, `frequency`, `is_default`, `trial_days`, `sms_limit`, `created_at`, `updated_at`) VALUES
(1, 'usd', 'Standard', 10, 1, 0, 7, 0, '2025-03-28 04:35:01', '2025-06-24 16:16:10'),
(2, 'inr', 'Dulex', 10000, 2, 1, 300, 0, '2025-06-24 16:15:50', '2025-07-30 18:36:41');

-- --------------------------------------------------------

--
-- Table structure for table `super_admin_currency_settings`
--

CREATE TABLE `super_admin_currency_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `currency_name` varchar(255) NOT NULL,
  `currency_code` varchar(255) NOT NULL,
  `currency_icon` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `super_admin_currency_settings`
--

INSERT INTO `super_admin_currency_settings` (`id`, `currency_name`, `currency_code`, `currency_icon`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'United states dollar', 'USD', '$', '2025-03-28 04:34:48', '2025-03-28 04:34:48', NULL),
(2, 'Indian rupee', 'INR', '₹', '2025-03-28 04:34:48', '2025-03-28 04:34:48', NULL),
(3, 'Euro', 'EUR', '€', '2025-03-28 04:34:48', '2025-03-28 04:34:48', NULL),
(4, 'Australian Dollar', 'AUD', 'AU$', '2025-03-28 04:34:48', '2025-03-28 04:34:48', NULL),
(5, 'Japanese Yen', 'JPY', '¥', '2025-03-28 04:34:48', '2025-03-28 04:34:48', NULL),
(6, 'British Pound Sterling', 'GBP', '£', '2025-03-28 04:34:48', '2025-03-28 04:34:48', NULL),
(7, 'Canadian Dollar', 'CAD', 'C$', '2025-03-28 04:34:48', '2025-03-28 04:34:48', NULL),
(8, 'Kenyan Shilling', 'KES', 'Ksh', '2025-03-28 04:34:48', '2025-03-28 04:34:48', NULL),
(9, 'Swiss Franc', 'CHF', 'CHF', '2025-03-28 04:34:48', '2025-03-28 04:34:48', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `super_admin_enquiries`
--

CREATE TABLE `super_admin_enquiries` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `first_name` varchar(255) NOT NULL,
  `last_name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `super_admin_enquiries`
--

INSERT INTO `super_admin_enquiries` (`id`, `first_name`, `last_name`, `email`, `phone`, `message`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Eric', 'G', 'rachel@oval9.com', '+13128780396', 'Do you need help with graphic design - brochures, banners, flyers, advertisements, social media posts, logos etc? We charge a low fixed monthly fee. Let me know if you\'re interested and would like to see our portfolio.', 0, '2025-07-04 16:42:10', '2025-07-04 16:42:10'),
(2, 'Eric', 'G', 'rachel@oval9.com', '+13128780396', 'Do you need help with graphic design - brochures, banners, flyers, advertisements, social media posts, logos etc? We charge a low fixed monthly fee. Let me know if you\'re interested and would like to see our portfolio.', 0, '2025-07-04 16:42:10', '2025-07-04 16:42:10'),
(3, 'Eric', 'G', 'rachel@oval9.com', '+13128780396', 'Do you need help with graphic design - brochures, banners, flyers, advertisements, social media posts, logos etc? We charge a low fixed monthly fee. Let me know if you\'re interested and would like to see our portfolio.', 0, '2025-07-07 17:40:09', '2025-07-07 17:40:09'),
(4, 'Eric', 'G', 'rachel@oval9.com', '+13128780396', 'Do you need help with graphic design - brochures, banners, flyers, advertisements, social media posts, logos etc? We charge a low fixed monthly fee. Let me know if you\'re interested and would like to see our portfolio.', 0, '2025-07-07 17:40:09', '2025-07-07 17:40:09'),
(5, 'Eric', 'G', 'rachel@oval9.com', '+13128780396', 'Do you need help with graphic design - brochures, banners, flyers, advertisements, social media posts, logos etc? We charge a low fixed monthly fee. Let me know if you\'re interested and would like to see our portfolio.', 0, '2025-07-07 17:47:13', '2025-07-07 17:47:13'),
(6, 'Eric', 'G', 'rachel@oval9.com', '+13128780396', 'Do you need help with graphic design - brochures, banners, flyers, advertisements, social media posts, logos etc? We charge a low fixed monthly fee. Let me know if you\'re interested and would like to see our portfolio.', 0, '2025-07-07 17:47:13', '2025-07-07 17:47:13'),
(7, 'Louis', 'Smith', 'admin@meetlouis.com', '+13254515654', 'Hi,\r\n\r\nI hope this finds you well! I’m excited to share that drqure.com is up for grabs, and it feels like a perfect match for your website.\r\nIn that regards, I want to ask you if acquiring this domain is beneficial for you?\r\n\r\nCheers!!\r\nLouis', 0, '2025-08-05 18:43:30', '2025-08-05 18:43:30'),
(8, 'Louis', 'Smith', 'admin@meetlouis.com', '+13254515654', 'Hi,\r\n\r\nI hope this finds you well! I’m excited to share that drqure.com is up for grabs, and it feels like a perfect match for your website.\r\nIn that regards, I want to ask you if acquiring this domain is beneficial for you?\r\n\r\nCheers!!\r\nLouis', 0, '2025-08-05 18:43:31', '2025-08-05 18:43:31'),
(9, 'Louis', 'Smith', 'admin@meetlouis.com', '+13254515654', 'Hi,\r\n\r\nI hope this finds you well! I’m excited to share that drqure.com is up for grabs, and it feels like a perfect match for your website.\r\nIn that regards, I want to ask you if acquiring this domain is beneficial for you?\r\n\r\nCheers!!\r\nLouis', 0, '2025-08-05 18:43:33', '2025-08-05 18:43:33');

-- --------------------------------------------------------

--
-- Table structure for table `super_admin_settings`
--

CREATE TABLE `super_admin_settings` (
  `id` int(10) UNSIGNED NOT NULL,
  `key` varchar(255) NOT NULL,
  `value` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `super_admin_settings`
--

INSERT INTO `super_admin_settings` (`id`, `key`, `value`, `created_at`, `updated_at`) VALUES
(1, 'default_country_code', 'in', '2025-03-28 04:34:48', '2025-03-28 04:34:48'),
(2, 'super_admin_currency', 'inr', '2025-03-28 04:34:48', '2025-03-28 04:34:48'),
(3, 'enable_google_recaptcha', '0', '2025-03-28 04:34:48', '2025-06-10 00:49:32'),
(4, 'google_captcha_key', '', '2025-03-28 04:34:48', '2025-03-28 04:34:48'),
(5, 'google_captcha_secret', '', '2025-03-28 04:34:48', '2025-03-28 04:34:48'),
(6, 'stripe_key', '', '2025-03-28 04:34:48', '2025-03-28 04:34:48'),
(7, 'stripe_secret', '', '2025-03-28 04:34:48', '2025-03-28 04:34:48'),
(8, 'stripe_enable', '0', '2025-03-28 04:34:48', '2025-06-10 00:49:55'),
(9, 'paypal_key', '', '2025-03-28 04:34:48', '2025-03-28 04:34:48'),
(10, 'paypal_secret', '', '2025-03-28 04:34:48', '2025-03-28 04:34:48'),
(11, 'paypal_mode', 'sandbox', '2025-03-28 04:34:48', '2025-03-28 04:34:48'),
(12, 'paypal_enable', '0', '2025-03-28 04:34:48', '2025-06-10 00:49:55'),
(13, 'razorpay_key', '', '2025-03-28 04:34:48', '2025-03-28 04:34:48'),
(14, 'razorpay_secret', '', '2025-03-28 04:34:48', '2025-03-28 04:34:48'),
(15, 'razorpay_enable', '0', '2025-03-28 04:34:48', '2025-06-10 00:49:55'),
(16, 'default_language', 'en', '2025-03-28 04:34:49', '2025-03-28 04:34:49'),
(17, 'manual_instruction', 'Manual Instruction', '2025-03-28 04:34:50', '2025-03-28 04:34:50'),
(18, 'paystack_key', NULL, '2025-03-28 04:34:50', '2025-03-28 04:34:50'),
(19, 'paystack_secret', NULL, '2025-03-28 04:34:50', '2025-03-28 04:34:50'),
(20, 'paystack_enable', '0', '2025-03-28 04:34:50', '2025-06-10 00:49:55'),
(21, 'phonepe_merchant_id', NULL, '2025-03-28 04:34:50', '2025-03-28 04:34:50'),
(22, 'phonepe_merchant_user_id', NULL, '2025-03-28 04:34:50', '2025-03-28 04:34:50'),
(23, 'phonepe_env', NULL, '2025-03-28 04:34:50', '2025-03-28 04:34:50'),
(24, 'phonepe_salt_key', NULL, '2025-03-28 04:34:50', '2025-03-28 04:34:50'),
(25, 'phonepe_salt_index', NULL, '2025-03-28 04:34:50', '2025-03-28 04:34:50'),
(26, 'phonepe_merchant_transaction_id', NULL, '2025-03-28 04:34:50', '2025-03-28 04:34:50'),
(27, 'phonepe_enable', '0', '2025-03-28 04:34:50', '2025-06-10 00:49:55'),
(28, 'flutterwave_key', NULL, '2025-03-28 04:34:50', '2025-03-28 04:34:50'),
(29, 'flutterwave_secret', NULL, '2025-03-28 04:34:50', '2025-03-28 04:34:50'),
(30, 'flutterwave_enable', '0', '2025-03-28 04:34:50', '2025-06-10 00:49:55'),
(31, 'app_logo', 'https://drqure.in/uploads/35/01JXAWQNFBX8JN5EBS57DZ47BB.png', '2025-03-28 04:34:51', '2025-06-10 00:45:11'),
(32, 'favicon', 'https://hms-saas.nyc3.digitaloceanspaces.com/2/hms-saas-favicon.ico', '2025-03-28 04:34:52', '2025-03-28 04:34:52'),
(33, 'app_name', 'DrQure', '2025-03-28 04:34:52', '2025-06-10 00:49:32'),
(34, 'footer_text', 'Over past 10+ years of experience and skills in various technologies, we built great scalable products. Whatever technology we worked with, we just not build products for our clients but we a', '2025-03-28 04:34:57', '2025-03-28 04:34:57'),
(35, 'address', 'New ext colony in front of bhuragir mandir', '2025-03-28 04:34:57', '2025-06-10 00:48:22'),
(36, 'email', 'admin@hms.com', '2025-03-28 04:34:57', '2025-03-28 04:34:57'),
(37, 'phone', '+916265044319', '2025-03-28 04:34:57', '2025-06-10 00:48:22'),
(38, 'facebook_url', 'https://www.facebook.com/test/', '2025-03-28 04:34:57', '2025-03-28 04:34:57'),
(39, 'twitter_url', 'https://twitter.com/test?lang=en', '2025-03-28 04:34:57', '2025-03-28 04:34:57'),
(40, 'instagram_url', 'https://www.instagram.com/?hl=en', '2025-03-28 04:34:57', '2025-03-28 04:34:57'),
(41, 'linkedin_url', 'https://www.linkedin.com/test', '2025-03-28 04:34:57', '2025-03-28 04:34:57'),
(42, 'plan_expire_notification', '6', '2025-03-28 04:35:01', '2025-03-28 04:35:01');

-- --------------------------------------------------------

--
-- Table structure for table `tenants`
--

CREATE TABLE `tenants` (
  `id` varchar(255) NOT NULL,
  `tenant_username` varchar(255) NOT NULL,
  `hospital_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `data` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tenants`
--

INSERT INTO `tenants` (`id`, `tenant_username`, `hospital_name`, `created_at`, `updated_at`, `data`) VALUES
('1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', 'cosmos', 'Cosmos', '2025-06-04 22:03:26', '2025-06-12 23:23:34', '{\"created_at\":\"2025-06-04 15:03:26\",\"updated_at\":\"2025-06-04 15:03:26\"}'),
('2807bde5-409f-4af3-85f8-7462f2a4c560', 'testhospital', 'test hospital', '2025-06-05 23:25:49', '2025-06-05 23:25:49', '[]'),
('2b202aa3-5c4d-4335-a257-b690e1d97901', 'cosmos2', 'Cosmos2', '2025-06-05 23:21:53', '2025-06-05 23:21:53', '[]'),
('429b8e1a-5304-4442-b8b8-d8dd511da495', 'cosmos1', 'Cosmos1', '2025-06-05 23:11:00', '2025-06-05 23:11:00', '[]'),
('5a8eb607-7189-4848-aa4f-bcb944c1b5a5', 'Voluptatem e', 'Kylee Thornton', '2025-06-06 12:50:20', '2025-06-06 12:50:20', '[]'),
('60584f4b-af0b-42c0-b12a-bcd3087426c8', 'Vel dolorem ', 'Whilemina Wynn', '2025-06-06 12:58:21', '2025-06-06 12:58:21', '[]'),
('86537fe1-b734-4e3c-b68f-ef5b54bbb52a', 'MAX', 'aaditya', '2025-07-20 23:19:27', '2025-07-20 23:19:27', '[]'),
('9bd161f8-7b6e-40ac-9156-de1dac5692e5', '.', 'Bhavil', '2025-07-20 23:19:46', '2025-07-20 23:19:46', '[]'),
('9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', 'tha', 'test hospital app', '2025-06-23 10:10:34', '2025-06-23 10:10:34', '[]'),
('a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', 'Sec', 'Damm', '2025-07-20 23:44:00', '2025-07-20 23:44:00', '[]'),
('c0b009f7-1c63-491c-af14-996e17142c9a', 'Qui doloribu', 'Kylan Collins', '2025-06-06 12:57:27', '2025-06-06 12:57:27', '[]'),
('c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', 'maydiv', 'Mayank', '2025-07-30 19:11:22', '2025-07-30 19:11:22', '[]'),
('d87935cb-4a06-4eac-845f-f65554e2f392', 'prik', 'Prik', '2025-06-26 18:07:53', '2025-06-26 18:07:53', '[]'),
('ed130f92-098d-4c3b-9741-7d683d7a646f', 'xyz', 'xyz', '2025-06-06 00:06:24', '2025-06-06 00:06:24', '[]'),
('f8be0a54-1f2c-4b28-bfa3-17b3f3354032', 'pgi', 'PGI', '2025-06-05 23:58:31', '2025-06-05 23:58:31', '[]'),
('f972782d-f320-4886-9354-1e302bb69345', 'Vero volupta', 'Serina Wiley', '2025-06-06 12:44:58', '2025-06-06 12:44:58', '[]');

-- --------------------------------------------------------

--
-- Table structure for table `testimonials`
--

CREATE TABLE `testimonials` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `transaction_id` varchar(160) NOT NULL,
  `payment_type` int(11) NOT NULL COMMENT '1 = Stripe, 2 = Paypal',
  `amount` double NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `status` varchar(160) NOT NULL,
  `is_manual_payment` bigint(20) UNSIGNED DEFAULT 0,
  `meta` longtext DEFAULT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `notes` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `used_medicines`
--

CREATE TABLE `used_medicines` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `stock_used` int(11) NOT NULL,
  `medicine_id` int(10) UNSIGNED DEFAULT NULL,
  `model_id` int(11) NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `department_id` bigint(20) UNSIGNED DEFAULT NULL,
  `first_name` varchar(160) NOT NULL,
  `last_name` varchar(255) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `city` varchar(255) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `designation` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `region_code` varchar(255) DEFAULT NULL,
  `is_super_admin_default` tinyint(1) NOT NULL DEFAULT 0,
  `gender` int(11) NOT NULL DEFAULT 0,
  `is_admin_default` tinyint(1) NOT NULL DEFAULT 0,
  `qualification` varchar(255) DEFAULT NULL,
  `blood_group` varchar(255) DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `owner_id` int(11) DEFAULT NULL,
  `owner_type` varchar(255) DEFAULT NULL,
  `status` tinyint(1) NOT NULL,
  `language` varchar(255) NOT NULL DEFAULT 'en',
  `username` varchar(255) DEFAULT NULL,
  `hospital_name` varchar(255) DEFAULT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `facebook_url` varchar(255) DEFAULT NULL,
  `twitter_url` varchar(255) DEFAULT NULL,
  `instagram_url` varchar(255) DEFAULT NULL,
  `linkedIn_url` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `theme_mode` varchar(255) NOT NULL DEFAULT '0',
  `hospital_type_id` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `department_id`, `first_name`, `last_name`, `email`, `city`, `password`, `designation`, `phone`, `region_code`, `is_super_admin_default`, `gender`, `is_admin_default`, `qualification`, `blood_group`, `dob`, `email_verified_at`, `owner_id`, `owner_type`, `status`, `language`, `username`, `hospital_name`, `tenant_id`, `remember_token`, `facebook_url`, `twitter_url`, `instagram_url`, `linkedIn_url`, `created_at`, `updated_at`, `theme_mode`, `hospital_type_id`) VALUES
(1, 10, 'Super', 'Admin', 'admin@hms.com', NULL, '$2y$12$SoqOQm41zmXIm4n5iyq3ee1YhG.7xVIAwGJglPsYByIhWJIGecxyC', NULL, '7878454512', NULL, 0, 1, 0, NULL, 'B+', '1994-12-12', '2025-03-28 04:34:51', NULL, NULL, 1, 'en', NULL, NULL, NULL, '55n5nBozPby3Ciq1qwxSulVOmKocgIvPehWoIzm6F0IJwA0DOsbIN7vUq5Ub', NULL, NULL, NULL, NULL, '2025-03-28 04:34:51', '2025-06-10 00:52:01', '0', NULL),
(7, 1, 'Cosmos', NULL, 'rahulbalhararkb1@gmail.com', 'Palwal', '$2y$12$NxHlEYrYL31gPjOMXVNgmuTadSzOQ3JAusif9UnEiP88n.Ml.V7jC', NULL, '9425823738', '+91', 0, 0, 0, NULL, NULL, NULL, '2025-06-04 22:21:48', NULL, NULL, 1, 'en', 'cosmos', 'Cosmos', '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', 'vSV5rbqkSiOE6PpzaNIf5RiCvQqSlMpv5wE0WjDMtz6KVF44eNhxH7fjP1cH', NULL, NULL, NULL, NULL, '2025-06-04 22:03:26', '2025-06-12 23:23:34', '0', 2),
(12, 1, 'Cosmos1', NULL, 'rahulbalhararkb2@gmail.com', NULL, '$2y$12$VD6v.cHkicMWeVKnbjdiYeuqNmS.8dcJ683oQN4RmMZK3vkda6Geq', NULL, '+919425823738', NULL, 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, 1, 'en', 'cosmos1', 'Cosmos1', '429b8e1a-5304-4442-b8b8-d8dd511da495', NULL, NULL, NULL, NULL, NULL, '2025-06-05 23:11:00', '2025-06-05 23:11:00', '0', NULL),
(13, 1, 'Cosmos2', NULL, 'rahulbalhararkb3@gmail.com', NULL, '$2y$12$JXwFPUDRq7RsGfa3g/aK9eriuyGIHIFV6Q8CBEPu9OaFN7DubJ5tG', NULL, '+919425823738', NULL, 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, 1, 'en', 'cosmos2', 'Cosmos2', '2b202aa3-5c4d-4335-a257-b690e1d97901', NULL, NULL, NULL, NULL, NULL, '2025-06-05 23:21:53', '2025-06-05 23:21:53', '0', NULL),
(14, 1, 'test hospital', NULL, 'rahulbalhararkb4@gmail.com', NULL, '$2y$12$enfQBF.2yn7T8XbyuzqtLe1ogdhMwDoy51qSV6L40L6u5eVWi3Ffq', NULL, '+919425823738', NULL, 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, 1, 'en', 'testhospital', 'test hospital', '2807bde5-409f-4af3-85f8-7462f2a4c560', NULL, NULL, NULL, NULL, NULL, '2025-06-05 23:25:49', '2025-06-05 23:25:49', '0', NULL),
(15, 1, 'PGI', NULL, 'rahulbalhararkb5@gmail.com', NULL, '$2y$12$gcVMoHUrXsV9Rbh5KUyFjenHGD1W3pc.foH1RsfG9Z26bau3cCCZ2', NULL, '+919425823738', NULL, 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, 1, 'en', 'pgi', 'PGI', 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', NULL, NULL, NULL, NULL, NULL, '2025-06-05 23:58:31', '2025-06-05 23:58:31', '0', NULL),
(16, 1, 'xyz', NULL, 'rahulbalhararkb6@gmail.com', NULL, '$2y$12$5Xv42HxZmcCUwFEb7Euxr.CicK9vLKqYqwFwdm7HLe6o/zZHJKFM.', NULL, '+919425823738', NULL, 0, 0, 0, NULL, NULL, NULL, '2025-06-22 10:38:13', NULL, NULL, 1, 'en', 'xyz', 'xyz', 'ed130f92-098d-4c3b-9741-7d683d7a646f', NULL, NULL, NULL, NULL, NULL, '2025-06-06 00:06:24', '2025-06-22 10:38:13', '0', NULL),
(17, 1, 'Serina Wiley', NULL, 'kinfyom@gmail.com', NULL, '$2y$12$WklqDb.vjdLncJQUETao9.xpNeY9kVBQTweID8rn6Xb3QQZaJt62e', NULL, '+911234567899', NULL, 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, 1, 'en', 'Vero volupta', 'Serina Wiley', 'f972782d-f320-4886-9354-1e302bb69345', NULL, NULL, NULL, NULL, NULL, '2025-06-06 12:44:58', '2025-06-06 12:44:58', '0', NULL),
(18, 1, 'Kylee Thornton', NULL, 'vinidytow@mailinator.com', NULL, '$2y$12$whnchxMIrX3LIud.McOk5eaSVvTpDFbpD3bpBwpT98kf9zbLtUttC', NULL, '+911234567899', NULL, 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, 1, 'en', 'Voluptatem e', 'Kylee Thornton', '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', NULL, NULL, NULL, NULL, NULL, '2025-06-06 12:50:20', '2025-06-06 12:50:20', '0', NULL),
(19, 1, 'Kylan Collins', NULL, 'pyna@mailinator.com', NULL, '$2y$12$Jb4pqsT5SOsT1UCglLWhveE6F3KTTyB0rbR2WUYPkPvXzyhAZVwsm', NULL, '+911234567899', NULL, 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, 1, 'en', 'Qui doloribu', 'Kylan Collins', 'c0b009f7-1c63-491c-af14-996e17142c9a', NULL, NULL, NULL, NULL, NULL, '2025-06-06 12:57:27', '2025-06-06 12:57:27', '0', NULL),
(20, 1, 'Whilemina Wynn', NULL, 'lecyca@mailinator.com', NULL, '$2y$12$iO50N8w2c34v5nli85h/BuoDrIhFjGpj8vKiWk8ytCpo3VVmwL3OG', NULL, '+911234567899', NULL, 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, 1, 'en', 'Vel dolorem ', 'Whilemina Wynn', '60584f4b-af0b-42c0-b12a-bcd3087426c8', NULL, NULL, NULL, NULL, NULL, '2025-06-06 12:58:21', '2025-06-06 12:58:21', '0', NULL),
(21, 1, 'test hospital app', NULL, 'rahulbalhararkb7@gmail.com', 'gurugram', '$2y$12$x7XfsNm5p5P0Q67uQNzAD.CKKR0.xkhfmcHqnZRqBfqbJKATitQH2', NULL, '9425823738', '+', 0, 0, 0, NULL, NULL, NULL, '2025-06-23 10:11:58', NULL, NULL, 1, 'en', 'tha', 'test hospital app', '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', NULL, NULL, NULL, NULL, NULL, '2025-06-23 10:10:22', '2025-06-23 10:11:58', '0', 1),
(22, 2, 'test doctor', 'cos', 'rahulbalhararkb@gmail.com', 'Palwal', '$2y$12$8BcLbDpVYlNcDMwfRaMAyO3Vq2vXpWHZ0vuR1LuP3kc2NnZCCAoGS', 'MD', '9425823738', '+91', 0, 0, 0, 'MD', 'B Positive', '2000-06-01', '2025-06-23 12:40:36', 1, 'App\\Models\\Doctor', 1, 'en', NULL, NULL, '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', 'HBsct5sxasIfg5LgfDp3VVSoRXKEcYB5eFhURumskvtluP4xfn99XY2kg8Wt', NULL, NULL, NULL, NULL, '2025-06-23 12:37:31', '2025-06-23 12:40:36', '0', NULL),
(23, 3, 'Rahul', 'Balhara', 'rahulbalhararkb35@gmail.com', NULL, '$2y$12$7pC3I2iNmUtAzWpTJwKZjujxpMnQrHrqQ0Yk6WNKIjZJGK8Wnd.La', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, NULL, NULL, 5, 'App\\Models\\Patient', 1, 'en', NULL, NULL, '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', NULL, NULL, NULL, NULL, NULL, '2025-06-23 12:43:55', '2025-06-23 12:44:06', '0', NULL),
(25, 1, 'Test1 Hospital1', NULL, 'SUJEET.BITMESRA1@GMAIL.COM', NULL, '$2y$12$MDhSyW4v059q4LzciD0icOeabQQEDifcHHFY7Xfjjk8YaOtBYkFl.', NULL, '9165804075', '+1', 0, 0, 0, NULL, NULL, NULL, '2025-06-24 12:49:06', NULL, NULL, 1, 'en', 'Test1', 'Test1 Hospital1', NULL, 'LIXKU8tQ31aMtBID5PDVcI3grGR3evBFqx5SJLnGmOlSsFxopUvBjqWeSdan', NULL, NULL, NULL, NULL, '2025-06-24 12:29:40', '2025-07-21 00:03:42', '0', 2),
(26, 1, 'Prik', NULL, 'p.tushir88@gmail.com', 'Gurugram', '$2y$12$9odVUIbzh31eraLNiTr5fe1EVtpWRV4AdT26pstkTJPKSh5R12ptO', NULL, '9839027263', '+91', 0, 0, 0, NULL, NULL, NULL, '2025-06-26 18:17:28', NULL, NULL, 1, 'en', 'prik', 'Prik', 'd87935cb-4a06-4eac-845f-f65554e2f392', 'mnQQIqhdeE1CYp8wL8eaaxLGtH2zTUtuVDde2g8OHzREphWxZBTZ7XzkK6Zy', NULL, NULL, NULL, NULL, '2025-06-26 18:07:41', '2025-06-26 18:17:28', '0', 2),
(27, 7, 'Bhedi', 'Lal', 'p.tushir89@gmail.com', 'Palwal', '$2y$12$Z9lkXEqAd4Sr3mgv2..y2uI2GA1Xy/5Bx.C0tU0WJDfpCrS6TCKhK', 'Manager Accounts', '9900744808', '+91', 0, 0, 0, 'B Com Hons', NULL, '1995-02-26', NULL, 1, 'App\\Models\\Accountant', 1, 'en', NULL, NULL, 'd87935cb-4a06-4eac-845f-f65554e2f392', NULL, NULL, NULL, NULL, NULL, '2025-06-29 11:04:49', '2025-06-29 11:05:01', '0', NULL),
(28, 4, 'Caring', 'Mam', 'p.tushir90@gmail.com', 'Gurugram ', '$2y$12$guRnvWr9A6CLtHx2rxe13OY/5FDHvp60psrgSVriBMrZz8ZPRZTkq', 'Lead Nurse', '9900744808', '+91', 0, 1, 0, 'B Pharma', NULL, '2002-08-15', NULL, 1, 'App\\Models\\Nurse', 1, 'en', NULL, NULL, 'd87935cb-4a06-4eac-845f-f65554e2f392', NULL, NULL, NULL, NULL, NULL, '2025-06-29 11:08:28', '2025-06-29 11:08:28', '0', NULL),
(29, 2, 'Prikshit', 'Tushir', 'p.tushir91@gmail.com', NULL, '$2y$12$jPsLGYpG0HuK.pMI5LVGGe6K3AQHCjUXu6bkZpUmlQTxItWrlyi22', 'Senior Resident Medical ', '9900744808', '+91', 0, 0, 0, 'MD Surgery', 'A+', '2002-06-21', NULL, 2, 'App\\Models\\Doctor', 1, 'en', NULL, NULL, 'd87935cb-4a06-4eac-845f-f65554e2f392', NULL, NULL, NULL, NULL, NULL, '2025-06-29 11:33:24', '2025-06-29 11:33:35', '0', NULL),
(30, 3, 'Sample', 'Bala', 'p.tushir79@gmail.com', 'Gurugram', '$2y$12$6iYLH3zGCmhbcuBurEIBXOjBtflOcL8Ycg0pzzzWHYCkOBnBMmHo.', NULL, '9900744808', '+91', 0, 0, 0, NULL, 'A+', '1979-06-12', NULL, 6, 'App\\Models\\Patient', 1, 'en', NULL, NULL, 'd87935cb-4a06-4eac-845f-f65554e2f392', NULL, NULL, NULL, NULL, NULL, '2025-06-29 11:41:10', '2025-06-29 11:41:22', '0', NULL),
(31, 1, 'aaditya', NULL, 'aadityamathur1077@gmail.com', NULL, '$2y$12$HstVlebFF116SeIqI/BzX.RnYH1xzfM2HihCcFiMOMDktooDlrm9i', NULL, '+918826019356', NULL, 0, 0, 0, NULL, NULL, NULL, '2025-07-20 23:21:10', NULL, NULL, 1, 'en', 'MAX', 'aaditya', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', 'HsJfIbMPkTH3V1NRnphwAcFvRI7q0CR3CMlkKyBjQXO4XP7iVMWlNXjH58Nd', NULL, NULL, NULL, NULL, '2025-07-20 23:19:27', '2025-07-20 23:21:10', '0', NULL),
(32, 1, 'Bhavil', NULL, 'bhaviltushir@gmail.com', NULL, '$2y$12$W4.vT2PyngC6EMa42m9qG.ghD6195vzSOGY4Wd035HSIGqZiLpVLq', NULL, '+917019137374', NULL, 0, 0, 0, NULL, NULL, NULL, '2025-07-20 23:21:29', NULL, NULL, 1, 'en', '.', 'Bhavil', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', 'yvc8BKi06eLIsZbPrnKqjs6kC5SLmmsquuNJ21Jf2svNzF2JbuSDFMDm81nK', NULL, NULL, NULL, NULL, '2025-07-20 23:19:46', '2025-07-23 21:01:46', '0', NULL),
(33, 1, 'Damm', NULL, 'vini17102005@gmail.com', NULL, '$2y$12$a8TYRewY6a3lWEn9Pa4zV.bFLkcZ5F1ffc5bwfHkr4CjVFGly9i.C', NULL, '+918949716631', NULL, 0, 0, 0, NULL, NULL, NULL, '2025-07-20 23:46:13', NULL, NULL, 1, 'en', 'Sec', 'Damm', 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', 'VmuyV6Z0BxEFCPdsMd6BrZtalZGYegJ8bl6RmkDqCBCquQIeAdSIYgOevoSX', NULL, NULL, NULL, NULL, '2025-07-20 23:44:00', '2025-07-20 23:46:13', '0', NULL),
(34, 7, 'Accountant', '1', 'abcd@gmail.com', NULL, '$2y$12$YsZed31GV0B2erzw/lMGneW0w54rK/alCeQ7KW6OrvkLmWj/mQKDm', 'Nn', '', NULL, 0, 0, 0, 'Nn', NULL, NULL, NULL, 2, 'App\\Models\\Accountant', 1, 'en', NULL, NULL, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', NULL, NULL, NULL, NULL, NULL, '2025-07-23 21:08:25', '2025-07-23 21:08:37', '0', NULL),
(36, 3, 'Patient ', '1', 'bhaviltushirr@gmail.com', NULL, '$2y$12$MLrgM5QrS6xKojuMHprZOeshGg1klowkRrulmTT..0pyjhjj1J0t.', NULL, '9999999999', '+91', 0, 0, 0, NULL, NULL, '2025-07-12', NULL, 8, 'App\\Models\\Patient', 1, 'en', NULL, NULL, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', NULL, NULL, NULL, NULL, NULL, '2025-07-23 21:23:47', '2025-07-23 21:23:58', '0', NULL),
(37, 2, 'Doctor', '1', 'abcdee@gmail.com', NULL, '$2y$12$LOlklEfCf2UaYPySe0SkOOh7D8pqfsemtlfgc3oGfJBqHpJDyNm66', 'Nn', '9999993399', '+91', 0, 0, 0, 'Nn', NULL, '2025-07-16', NULL, 3, 'App\\Models\\Doctor', 1, 'en', NULL, NULL, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', NULL, NULL, NULL, NULL, NULL, '2025-07-23 21:27:43', '2025-07-23 22:00:42', '0', NULL),
(38, 2, 'Doctor', '2', 'doctor2@gmail.com', NULL, '$2y$12$UXdzaK6LwnLMUHRaPkP3l.YxTE7buY3csKf0LRJQfsQdaXrTjL8K2', 'head 2', '1234567891', '+91', 0, 0, 0, 'Nn', NULL, '1992-07-21', NULL, 4, 'App\\Models\\Doctor', 1, 'en', NULL, NULL, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', NULL, NULL, NULL, NULL, NULL, '2025-07-23 21:49:21', '2025-07-23 23:02:41', '0', NULL),
(39, 7, 'anant', 'kumar', 'aad@gmail.com', NULL, '$2y$12$n6xQRy1puuc9obcCjhjZ1u80p71oQTqrboV3y7Y3zqpXbVFucPSDi', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2005-12-24', '2025-07-23 23:07:00', 3, 'App\\Models\\Accountant', 0, 'en', NULL, 'anant', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', NULL, NULL, NULL, NULL, NULL, '2025-07-23 23:03:43', '2025-07-23 23:07:00', '0', NULL),
(40, 1, 'aman ', 'sharma', 'aaditya132@gmail.com', NULL, '$2y$12$sto5vB8JS7sgouIfc3XoJOLo29m/SxtbAMXqfOnzl7pwGUX4COOau', NULL, NULL, NULL, 0, 1, 0, NULL, NULL, '2002-05-10', '2025-07-23 23:04:50', NULL, NULL, 1, 'en', NULL, 'aman ', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', NULL, NULL, NULL, NULL, NULL, '2025-07-23 23:04:50', '2025-07-23 23:04:50', '0', NULL),
(41, 8, 'Aaditya', 'Mathur', 'aadityamathur1012@gmail.com', NULL, '$2y$12$MbjWtebqjEoGjTeH6krQpeKJ4aC/UCWtp1JqyCPy8CHfOb.QffcSS', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2008-04-16', '2025-07-23 23:06:35', 1, 'App\\Models\\CaseHandler', 0, 'en', NULL, 'Aaditya', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', NULL, NULL, NULL, NULL, NULL, '2025-07-23 23:06:20', '2025-07-23 23:06:40', '0', NULL),
(42, 2, 'Patient ', '.1', 'efefwfw@gmail.com', NULL, '$2y$12$qxvtfxUp/tXgSNUhq32enub0SyfBDtiwMJMNz600HFUdWSa/MqJQq', 'head 2', '8888888888', '+91', 0, 0, 0, 'e', NULL, NULL, NULL, 5, 'App\\Models\\Doctor', 1, 'en', NULL, NULL, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', NULL, NULL, NULL, NULL, NULL, '2025-07-23 23:10:00', '2025-07-23 23:10:12', '0', NULL),
(48, 9, 'bhuvan', 'kumar', 'bhuvan1232@gmail.com', NULL, '$2y$12$rFMOjb1bspTjlBnWFcZneuYxhzrE/cghIi/GAsinpWqAcVX4MWcMi', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2006-07-02', NULL, 1, 'App\\Models\\LabTechnician', 0, 'en', NULL, 'bhuvan', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', NULL, NULL, NULL, NULL, NULL, '2025-07-23 23:17:58', '2025-07-23 23:18:09', '0', NULL),
(49, 9, 'Vivek', 'Singh', 'viveksingh123@gmail.com', NULL, '$2y$12$VpXrTlZI2faLASadsxj5SOlHrA22Ivqy7fcvvQZFUPK.VVAUzy4vO', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2001-07-05', NULL, 2, 'App\\Models\\LabTechnician', 0, 'en', NULL, 'Vivek', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', NULL, NULL, NULL, NULL, NULL, '2025-07-23 23:21:49', '2025-07-23 23:22:02', '0', NULL),
(50, 4, 'Abhay', 'Singh', 'abhaysingh1234@gmail.com', NULL, '$2y$12$RfFT9Tuemg4pIJyibHTro.AEk8m5UUA2ojBIwWUYfZH0LrKVcAG5.', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2001-08-17', NULL, 2, 'App\\Models\\Nurse', 0, 'en', NULL, 'Abhay', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', NULL, NULL, NULL, NULL, NULL, '2025-07-23 23:26:32', '2025-07-23 23:26:43', '0', NULL),
(51, 4, 'Vinay', 'Jangra', 'vinayjangra221@gmail.com', NULL, '$2y$12$yYegjhrZqIqNGumj1n6mq.CDPwFiB9vYGZdIdREeHmQ9e1szPAq/a', NULL, NULL, NULL, 0, 1, 0, NULL, NULL, '2005-10-16', NULL, 3, 'App\\Models\\Nurse', 0, 'en', NULL, 'Vinay', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', NULL, NULL, NULL, NULL, NULL, '2025-07-23 23:28:38', '2025-07-23 23:28:49', '0', NULL),
(52, 3, 'vishnu', 'poonia', 'vinshupoonia343@gmail.com', NULL, '$2y$12$sgNfnGht7Kwtuxw5pgqpmuDT7qxCMjw7qG7v0Hj9nBuot8Hsv.hTe', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2001-12-29', '2025-07-23 23:39:33', 9, 'App\\Models\\Patient', 1, 'en', NULL, 'vishnu', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', NULL, NULL, NULL, NULL, NULL, '2025-07-23 23:31:59', '2025-07-23 23:39:34', '0', NULL),
(53, 6, 'vikram', 'singh', 'vikramsingh1234@gmail.com', NULL, '$2y$12$BvfFy2jI8LD2DX.XJoSOeuB7dGsTIAkiHIAKw0v5oensyBls3TN3a', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '1980-07-18', NULL, 1, 'App\\Models\\Pharmacist', 0, 'en', NULL, 'vikram', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', NULL, NULL, NULL, NULL, NULL, '2025-07-23 23:33:17', '2025-07-23 23:33:29', '0', NULL),
(54, 5, 'aditya', 'saxena', 'adityasaxena@gmail.com', NULL, '$2y$12$E/WCVra95S1jHZ0cIJeTdOnP7.srqJc1uBXJYJRHn2Hb4HUpVoV9y', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '1993-07-31', NULL, 1, 'App\\Models\\Receptionist', 0, 'en', NULL, 'aditya', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', NULL, NULL, NULL, NULL, NULL, '2025-07-23 23:34:59', '2025-07-23 23:35:10', '0', NULL),
(55, 5, 'suhani', 'verma', 'suhaniverma123@gmail.com', NULL, '$2y$12$5DZmZnrPPjkb8UjcnCaD/OdH6Kczv9Y97zMkvaGaLqEKx9Du2GGDu', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '1992-02-29', NULL, 2, 'App\\Models\\Receptionist', 0, 'en', NULL, 'suhani', '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', NULL, NULL, NULL, 'https://www.instagram.com/', NULL, '2025-07-23 23:36:49', '2025-07-23 23:37:01', '0', NULL),
(60, 2, 'suhani', 'shah', 'suhanishah@gmail.com', NULL, '$2y$12$nzcvpAMj803L/wcEXFew1OAvzu7zeXIxgS8EEFXWxGs3W3H8NIALW', 'SeniorDoctor', '9981728398', '+91', 0, 0, 0, 'MBBS', NULL, '1997-07-20', NULL, 6, 'App\\Models\\Doctor', 1, 'en', NULL, NULL, '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', NULL, NULL, NULL, NULL, NULL, '2025-07-24 00:07:54', '2025-07-24 00:08:05', '0', NULL),
(61, 3, 'Patient ', '2', 'abcdfghh@gmail.com', NULL, '$2y$12$5ouZKRHWKNz1DEgvw21gcuj9cs8upBtjjLQPx9oyKcQneCACIGZQ2', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2025-07-05', NULL, 10, 'App\\Models\\Patient', 0, 'en', NULL, 'Patient ', '9bd161f8-7b6e-40ac-9156-de1dac5692e5', NULL, NULL, NULL, NULL, NULL, '2025-07-25 11:21:44', '2025-07-25 11:21:55', '0', NULL),
(62, 1, 'Mayank', NULL, 'mannyvarshney@gmail.com', NULL, '$2y$12$OxmcwzEGd5cQzq/UGYccwehThdiDwqcpYllAKU6gB/aQLGOFSAFsa', NULL, '+918077042303', NULL, 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, 1, 'en', 'maydiv', 'Mayank', 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', 'w55eyCutxm9HvIPmhEdSqJPo4DA9KGu5r0WrzzzQxsoAKzA99B3h937rc3rO', NULL, NULL, NULL, NULL, '2025-07-30 19:11:22', '2025-07-30 19:11:22', '0', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `user_google_event_schedules`
--

CREATE TABLE `user_google_event_schedules` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `google_live_consultation_id` varchar(255) NOT NULL,
  `google_calendar_id` varchar(255) NOT NULL,
  `google_event_id` varchar(255) NOT NULL,
  `google_meet_link` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_tenants`
--

CREATE TABLE `user_tenants` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` varchar(255) NOT NULL,
  `last_login_at` datetime NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_tenants`
--

INSERT INTO `user_tenants` (`id`, `user_id`, `tenant_id`, `last_login_at`, `created_at`, `updated_at`) VALUES
(1, 7, '1e6d60b3-4570-48a7-af6c-267e7d5e0b7e', '2025-06-04 15:03:26', '2025-06-04 22:03:26', '2025-06-04 22:03:26'),
(2, 12, '429b8e1a-5304-4442-b8b8-d8dd511da495', '2025-06-05 16:11:00', '2025-06-05 23:11:00', '2025-06-05 23:11:00'),
(3, 13, '2b202aa3-5c4d-4335-a257-b690e1d97901', '2025-06-05 16:21:53', '2025-06-05 23:21:53', '2025-06-05 23:21:53'),
(4, 14, '2807bde5-409f-4af3-85f8-7462f2a4c560', '2025-06-05 16:25:49', '2025-06-05 23:25:49', '2025-06-05 23:25:49'),
(5, 15, 'f8be0a54-1f2c-4b28-bfa3-17b3f3354032', '2025-06-05 16:58:31', '2025-06-05 23:58:31', '2025-06-05 23:58:31'),
(6, 16, 'ed130f92-098d-4c3b-9741-7d683d7a646f', '2025-06-05 17:06:24', '2025-06-06 00:06:24', '2025-06-06 00:06:24'),
(7, 17, 'f972782d-f320-4886-9354-1e302bb69345', '2025-06-06 05:44:58', '2025-06-06 12:44:58', '2025-06-06 12:44:58'),
(8, 18, '5a8eb607-7189-4848-aa4f-bcb944c1b5a5', '2025-06-06 05:50:20', '2025-06-06 12:50:20', '2025-06-06 12:50:20'),
(9, 19, 'c0b009f7-1c63-491c-af14-996e17142c9a', '2025-06-06 05:57:27', '2025-06-06 12:57:27', '2025-06-06 12:57:27'),
(10, 20, '60584f4b-af0b-42c0-b12a-bcd3087426c8', '2025-06-06 05:58:21', '2025-06-06 12:58:21', '2025-06-06 12:58:21'),
(11, 21, '9efc2a69-e8aa-4c33-a05e-255ebd10b5b1', '2025-06-23 03:10:34', '2025-06-23 10:10:34', '2025-06-23 10:10:34'),
(12, 26, 'd87935cb-4a06-4eac-845f-f65554e2f392', '2025-06-26 11:07:53', '2025-06-26 18:07:53', '2025-06-26 18:07:53'),
(13, 31, '86537fe1-b734-4e3c-b68f-ef5b54bbb52a', '2025-07-20 16:19:27', '2025-07-20 23:19:27', '2025-07-20 23:19:27'),
(14, 32, '9bd161f8-7b6e-40ac-9156-de1dac5692e5', '2025-07-20 16:19:46', '2025-07-20 23:19:46', '2025-07-20 23:19:46'),
(15, 33, 'a53bacc8-8bd7-45f7-bbd3-a3d8c38a617d', '2025-07-20 16:44:00', '2025-07-20 23:44:00', '2025-07-20 23:44:00'),
(16, 62, 'c18e3ad0-ddb6-44e0-be02-acbfb1f4e9d9', '2025-07-30 12:11:22', '2025-07-30 19:11:22', '2025-07-30 19:11:22');

-- --------------------------------------------------------

--
-- Table structure for table `user_zoom_credential`
--

CREATE TABLE `user_zoom_credential` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `zoom_api_key` varchar(255) NOT NULL,
  `zoom_api_secret` varchar(255) NOT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `vaccinated_patients`
--

CREATE TABLE `vaccinated_patients` (
  `id` int(10) UNSIGNED NOT NULL,
  `patient_id` int(10) UNSIGNED NOT NULL,
  `vaccination_id` int(10) UNSIGNED NOT NULL,
  `vaccination_serial_number` varchar(255) DEFAULT NULL,
  `dose_number` varchar(255) NOT NULL,
  `dose_given_date` datetime NOT NULL,
  `description` text DEFAULT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `vaccinations`
--

CREATE TABLE `vaccinations` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `manufactured_by` varchar(255) NOT NULL,
  `brand` varchar(255) NOT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `visitors`
--

CREATE TABLE `visitors` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `purpose` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `id_card` varchar(255) DEFAULT NULL,
  `no_of_person` varchar(255) DEFAULT NULL,
  `date` date DEFAULT NULL,
  `in_time` time DEFAULT NULL,
  `out_time` time DEFAULT NULL,
  `note` text DEFAULT NULL,
  `tenant_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `zoom_o_auth_credentials`
--

CREATE TABLE `zoom_o_auth_credentials` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `access_token` text NOT NULL,
  `refresh_token` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `accountants`
--
ALTER TABLE `accountants`
  ADD PRIMARY KEY (`id`),
  ADD KEY `accountants_tenant_id_foreign` (`tenant_id`),
  ADD KEY `accountants_user_id_foreign` (`user_id`);

--
-- Indexes for table `accounts`
--
ALTER TABLE `accounts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `accounts_tenant_id_foreign` (`tenant_id`),
  ADD KEY `accounts_name_index` (`name`);

--
-- Indexes for table `addresses`
--
ALTER TABLE `addresses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `addresses_tenant_id_foreign` (`tenant_id`);

--
-- Indexes for table `admin_testimonials`
--
ALTER TABLE `admin_testimonials`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `advanced_payments`
--
ALTER TABLE `advanced_payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `advanced_payments_tenant_id_foreign` (`tenant_id`),
  ADD KEY `advanced_payments_patient_id_foreign` (`patient_id`),
  ADD KEY `advanced_payments_amount_index` (`amount`);

--
-- Indexes for table `ambulances`
--
ALTER TABLE `ambulances`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ambulances_tenant_id_foreign` (`tenant_id`),
  ADD KEY `ambulances_vehicle_number_index` (`vehicle_number`);

--
-- Indexes for table `ambulance_calls`
--
ALTER TABLE `ambulance_calls`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ambulance_calls_tenant_id_foreign` (`tenant_id`),
  ADD KEY `ambulance_calls_patient_id_foreign` (`patient_id`),
  ADD KEY `ambulance_calls_ambulance_id_foreign` (`ambulance_id`),
  ADD KEY `ambulance_calls_date_index` (`date`);

--
-- Indexes for table `appointments`
--
ALTER TABLE `appointments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `appointments_tenant_id_foreign` (`tenant_id`),
  ADD KEY `appointments_doctor_id_foreign` (`doctor_id`),
  ADD KEY `appointments_opd_date_index` (`opd_date`),
  ADD KEY `appointments_patient_id_foreign` (`patient_id`),
  ADD KEY `appointments_department_id_foreign` (`department_id`);

--
-- Indexes for table `appointment_transactions`
--
ALTER TABLE `appointment_transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `appointment_transactions_tenant_id_foreign` (`tenant_id`),
  ADD KEY `appointment_transactions_appointment_id_foreign` (`appointment_id`);

--
-- Indexes for table `beds`
--
ALTER TABLE `beds`
  ADD PRIMARY KEY (`id`),
  ADD KEY `beds_tenant_id_foreign` (`tenant_id`),
  ADD KEY `beds_bed_type_foreign` (`bed_type`),
  ADD KEY `beds_is_available_index` (`is_available`);

--
-- Indexes for table `bed_assigns`
--
ALTER TABLE `bed_assigns`
  ADD PRIMARY KEY (`id`),
  ADD KEY `bed_assigns_tenant_id_foreign` (`tenant_id`),
  ADD KEY `bed_assigns_bed_id_foreign` (`bed_id`),
  ADD KEY `bed_assigns_patient_id_foreign` (`patient_id`),
  ADD KEY `bed_assigns_created_at_assign_date_index` (`created_at`,`assign_date`),
  ADD KEY `bed_assigns_ipd_patient_department_id_foreign` (`ipd_patient_department_id`);

--
-- Indexes for table `bed_types`
--
ALTER TABLE `bed_types`
  ADD PRIMARY KEY (`id`),
  ADD KEY `bed_types_tenant_id_foreign` (`tenant_id`),
  ADD KEY `bed_types_title_index` (`title`);

--
-- Indexes for table `bills`
--
ALTER TABLE `bills`
  ADD PRIMARY KEY (`id`),
  ADD KEY `bills_tenant_id_foreign` (`tenant_id`),
  ADD KEY `bills_patient_id_foreign` (`patient_id`),
  ADD KEY `bills_bill_date_index` (`bill_date`);

--
-- Indexes for table `bill_items`
--
ALTER TABLE `bill_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `bill_items_bill_id_foreign` (`bill_id`);

--
-- Indexes for table `bill_transactions`
--
ALTER TABLE `bill_transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `bill_transactions_bill_id_foreign` (`bill_id`),
  ADD KEY `bill_transactions_tenant_id_foreign` (`tenant_id`);

--
-- Indexes for table `birth_reports`
--
ALTER TABLE `birth_reports`
  ADD PRIMARY KEY (`id`),
  ADD KEY `birth_reports_tenant_id_foreign` (`tenant_id`),
  ADD KEY `birth_reports_patient_id_foreign` (`patient_id`),
  ADD KEY `birth_reports_doctor_id_foreign` (`doctor_id`),
  ADD KEY `birth_reports_date_index` (`date`);

--
-- Indexes for table `blood_banks`
--
ALTER TABLE `blood_banks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `blood_banks_tenant_id_foreign` (`tenant_id`),
  ADD KEY `blood_banks_remained_bags_index` (`remained_bags`);

--
-- Indexes for table `blood_donations`
--
ALTER TABLE `blood_donations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `blood_donations_tenant_id_foreign` (`tenant_id`),
  ADD KEY `blood_donations_blood_donor_id_foreign` (`blood_donor_id`);

--
-- Indexes for table `blood_donors`
--
ALTER TABLE `blood_donors`
  ADD PRIMARY KEY (`id`),
  ADD KEY `blood_donors_tenant_id_foreign` (`tenant_id`),
  ADD KEY `blood_donors_created_at_last_donate_date_index` (`created_at`,`last_donate_date`);

--
-- Indexes for table `blood_issues`
--
ALTER TABLE `blood_issues`
  ADD PRIMARY KEY (`id`),
  ADD KEY `blood_issues_tenant_id_foreign` (`tenant_id`),
  ADD KEY `blood_issues_doctor_id_foreign` (`doctor_id`),
  ADD KEY `blood_issues_donor_id_foreign` (`donor_id`),
  ADD KEY `blood_issues_patient_id_foreign` (`patient_id`);

--
-- Indexes for table `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`),
  ADD KEY `brands_tenant_id_foreign` (`tenant_id`),
  ADD KEY `brands_name_index` (`name`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `call_logs`
--
ALTER TABLE `call_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `call_logs_tenant_id_foreign` (`tenant_id`);

--
-- Indexes for table `case_handlers`
--
ALTER TABLE `case_handlers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `case_handlers_tenant_id_foreign` (`tenant_id`),
  ADD KEY `case_handlers_user_id_foreign` (`user_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `categories_tenant_id_foreign` (`tenant_id`),
  ADD KEY `categories_name_index` (`name`);

--
-- Indexes for table `charges`
--
ALTER TABLE `charges`
  ADD PRIMARY KEY (`id`),
  ADD KEY `charges_tenant_id_foreign` (`tenant_id`),
  ADD KEY `charges_charge_category_id_foreign` (`charge_category_id`),
  ADD KEY `charges_code_index` (`code`);

--
-- Indexes for table `charge_categories`
--
ALTER TABLE `charge_categories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `charge_categories_tenant_id_foreign` (`tenant_id`),
  ADD KEY `charge_categories_name_index` (`name`);

--
-- Indexes for table `currency_settings`
--
ALTER TABLE `currency_settings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `currency_settings_tenant_id_foreign` (`tenant_id`);

--
-- Indexes for table `custom_fields`
--
ALTER TABLE `custom_fields`
  ADD PRIMARY KEY (`id`),
  ADD KEY `custom_fields_tenant_id_foreign` (`tenant_id`);

--
-- Indexes for table `death_reports`
--
ALTER TABLE `death_reports`
  ADD PRIMARY KEY (`id`),
  ADD KEY `death_reports_tenant_id_foreign` (`tenant_id`),
  ADD KEY `death_reports_patient_id_foreign` (`patient_id`),
  ADD KEY `death_reports_doctor_id_foreign` (`doctor_id`),
  ADD KEY `death_reports_date_index` (`date`);

--
-- Indexes for table `departments`
--
ALTER TABLE `departments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `diagnosis_categories`
--
ALTER TABLE `diagnosis_categories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `diagnosis_categories_name_index` (`name`),
  ADD KEY `diagnosis_categories_tenant_id_foreign` (`tenant_id`);

--
-- Indexes for table `doctors`
--
ALTER TABLE `doctors`
  ADD PRIMARY KEY (`id`),
  ADD KEY `doctors_user_id_foreign` (`user_id`),
  ADD KEY `doctors_tenant_id_foreign` (`tenant_id`),
  ADD KEY `doctors_doctor_department_id_foreign` (`doctor_department_id`);

--
-- Indexes for table `doctor_departments`
--
ALTER TABLE `doctor_departments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `doctor_departments_tenant_id_foreign` (`tenant_id`),
  ADD KEY `doctor_departments_title_index` (`title`);

--
-- Indexes for table `doctor_holidays`
--
ALTER TABLE `doctor_holidays`
  ADD PRIMARY KEY (`id`),
  ADD KEY `doctor_holidays_tenant_id_foreign` (`tenant_id`),
  ADD KEY `doctor_holidays_doctor_id_foreign` (`doctor_id`);

--
-- Indexes for table `doctor_opd_charges`
--
ALTER TABLE `doctor_opd_charges`
  ADD PRIMARY KEY (`id`),
  ADD KEY `doctor_opd_charges_tenant_id_foreign` (`tenant_id`),
  ADD KEY `doctor_opd_charges_doctor_id_foreign` (`doctor_id`),
  ADD KEY `doctor_opd_charges_created_at_index` (`created_at`);

--
-- Indexes for table `documents`
--
ALTER TABLE `documents`
  ADD PRIMARY KEY (`id`),
  ADD KEY `documents_tenant_id_foreign` (`tenant_id`),
  ADD KEY `documents_uploaded_by_foreign` (`uploaded_by`);

--
-- Indexes for table `document_types`
--
ALTER TABLE `document_types`
  ADD PRIMARY KEY (`id`),
  ADD KEY `document_types_tenant_id_foreign` (`tenant_id`),
  ADD KEY `document_types_name_index` (`name`);

--
-- Indexes for table `domains`
--
ALTER TABLE `domains`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `domains_domain_unique` (`domain`),
  ADD KEY `domains_tenant_id_foreign` (`tenant_id`);

--
-- Indexes for table `employee_payrolls`
--
ALTER TABLE `employee_payrolls`
  ADD PRIMARY KEY (`id`),
  ADD KEY `employee_payrolls_tenant_id_foreign` (`tenant_id`),
  ADD KEY `employee_payrolls_id_sr_no_index` (`id`,`sr_no`);

--
-- Indexes for table `enquiries`
--
ALTER TABLE `enquiries`
  ADD PRIMARY KEY (`id`),
  ADD KEY `enquiries_tenant_id_foreign` (`tenant_id`),
  ADD KEY `enquiries_viewed_by_foreign` (`viewed_by`),
  ADD KEY `enquiries_created_at_index` (`created_at`);

--
-- Indexes for table `event_google_calendars`
--
ALTER TABLE `event_google_calendars`
  ADD PRIMARY KEY (`id`),
  ADD KEY `event_google_calendars_user_id_foreign` (`user_id`),
  ADD KEY `event_google_calendars_google_calendar_list_id_foreign` (`google_calendar_list_id`);

--
-- Indexes for table `expenses`
--
ALTER TABLE `expenses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `expenses_tenant_id_foreign` (`tenant_id`),
  ADD KEY `expenses_date_index` (`date`);

--
-- Indexes for table `exports`
--
ALTER TABLE `exports`
  ADD PRIMARY KEY (`id`),
  ADD KEY `exports_user_id_foreign` (`user_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `faqs`
--
ALTER TABLE `faqs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `features`
--
ALTER TABLE `features`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `features_name_unique` (`name`),
  ADD KEY `features_name_submenu_has_parent_is_default_index` (`name`,`submenu`,`has_parent`,`is_default`);

--
-- Indexes for table `feature_subscriptionplan`
--
ALTER TABLE `feature_subscriptionplan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `feature_subscriptionplan_feature_id_subscription_plan_id_index` (`feature_id`,`subscription_plan_id`),
  ADD KEY `feature_subscriptionplan_subscription_plan_id_foreign` (`subscription_plan_id`);

--
-- Indexes for table `front_services`
--
ALTER TABLE `front_services`
  ADD PRIMARY KEY (`id`),
  ADD KEY `front_services_tenant_id_foreign` (`tenant_id`);

--
-- Indexes for table `front_settings`
--
ALTER TABLE `front_settings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `front_settings_tenant_id_foreign` (`tenant_id`);

--
-- Indexes for table `google_calendar_integrations`
--
ALTER TABLE `google_calendar_integrations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `google_calendar_integrations_user_id_foreign` (`user_id`);

--
-- Indexes for table `google_calendar_lists`
--
ALTER TABLE `google_calendar_lists`
  ADD PRIMARY KEY (`id`),
  ADD KEY `google_calendar_lists_user_id_foreign` (`user_id`);

--
-- Indexes for table `hospital_schedules`
--
ALTER TABLE `hospital_schedules`
  ADD PRIMARY KEY (`id`),
  ADD KEY `hospital_schedules_tenant_id_foreign` (`tenant_id`);

--
-- Indexes for table `hospital_type`
--
ALTER TABLE `hospital_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `hospital_type_name_unique` (`name`);

--
-- Indexes for table `Immunisation`
--
ALTER TABLE `Immunisation`
  ADD PRIMARY KEY (`id`),
  ADD KEY `Immunisation_tenant_id_foreign` (`tenant_id`),
  ADD KEY `Immunisation_id_index` (`id`);

--
-- Indexes for table `Immunization`
--
ALTER TABLE `Immunization`
  ADD PRIMARY KEY (`id`),
  ADD KEY `Immunization_tenant_id_foreign` (`tenant_id`),
  ADD KEY `Immunization_id_index` (`id`),
  ADD KEY `Immunization_patient_id_index` (`patient_id`),
  ADD KEY `Immunization_vaccination_id_index` (`vaccination_id`);

--
-- Indexes for table `incomes`
--
ALTER TABLE `incomes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `incomes_tenant_id_foreign` (`tenant_id`),
  ADD KEY `incomes_date_index` (`date`);

--
-- Indexes for table `insurances`
--
ALTER TABLE `insurances`
  ADD PRIMARY KEY (`id`),
  ADD KEY `insurances_tenant_id_foreign` (`tenant_id`),
  ADD KEY `insurances_name_index` (`name`);

--
-- Indexes for table `insurance_diseases`
--
ALTER TABLE `insurance_diseases`
  ADD PRIMARY KEY (`id`),
  ADD KEY `insurance_diseases_insurance_id_foreign` (`insurance_id`);

--
-- Indexes for table `investigation_reports`
--
ALTER TABLE `investigation_reports`
  ADD PRIMARY KEY (`id`),
  ADD KEY `investigation_reports_tenant_id_foreign` (`tenant_id`),
  ADD KEY `investigation_reports_patient_id_foreign` (`patient_id`),
  ADD KEY `investigation_reports_doctor_id_foreign` (`doctor_id`),
  ADD KEY `investigation_reports_date_index` (`date`);

--
-- Indexes for table `invoices`
--
ALTER TABLE `invoices`
  ADD PRIMARY KEY (`id`),
  ADD KEY `invoices_tenant_id_foreign` (`tenant_id`),
  ADD KEY `invoices_patient_id_foreign` (`patient_id`),
  ADD KEY `invoices_invoice_date_index` (`invoice_date`);

--
-- Indexes for table `invoice_items`
--
ALTER TABLE `invoice_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `invoice_items_account_id_foreign` (`account_id`),
  ADD KEY `invoice_items_invoice_id_foreign` (`invoice_id`);

--
-- Indexes for table `ipd_bills`
--
ALTER TABLE `ipd_bills`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ipd_bills_tenant_id_foreign` (`tenant_id`),
  ADD KEY `ipd_bills_ipd_patient_department_id_foreign` (`ipd_patient_department_id`);

--
-- Indexes for table `ipd_charges`
--
ALTER TABLE `ipd_charges`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ipd_charges_tenant_id_foreign` (`tenant_id`),
  ADD KEY `ipd_charges_ipd_patient_department_id_foreign` (`ipd_patient_department_id`),
  ADD KEY `ipd_charges_charge_category_id_foreign` (`charge_category_id`),
  ADD KEY `ipd_charges_charge_id_foreign` (`charge_id`);

--
-- Indexes for table `ipd_consultant_registers`
--
ALTER TABLE `ipd_consultant_registers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ipd_consultant_registers_tenant_id_foreign` (`tenant_id`),
  ADD KEY `ipd_consultant_registers_ipd_patient_department_id_foreign` (`ipd_patient_department_id`),
  ADD KEY `ipd_consultant_registers_doctor_id_foreign` (`doctor_id`);

--
-- Indexes for table `ipd_diagnoses`
--
ALTER TABLE `ipd_diagnoses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ipd_diagnoses_tenant_id_foreign` (`tenant_id`),
  ADD KEY `ipd_diagnoses_ipd_patient_department_id_foreign` (`ipd_patient_department_id`);

--
-- Indexes for table `ipd_patient_departments`
--
ALTER TABLE `ipd_patient_departments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ipd_patient_departments_ipd_number_unique` (`ipd_number`),
  ADD KEY `ipd_patient_departments_tenant_id_foreign` (`tenant_id`),
  ADD KEY `ipd_patient_departments_patient_id_foreign` (`patient_id`),
  ADD KEY `ipd_patient_departments_case_id_foreign` (`case_id`),
  ADD KEY `ipd_patient_departments_doctor_id_foreign` (`doctor_id`),
  ADD KEY `ipd_patient_departments_bed_type_id_foreign` (`bed_type_id`),
  ADD KEY `ipd_patient_departments_bed_id_foreign` (`bed_id`);

--
-- Indexes for table `ipd_payments`
--
ALTER TABLE `ipd_payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ipd_payments_tenant_id_foreign` (`tenant_id`),
  ADD KEY `ipd_payments_ipd_patient_department_id_foreign` (`ipd_patient_department_id`);

--
-- Indexes for table `ipd_prescriptions`
--
ALTER TABLE `ipd_prescriptions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ipd_prescriptions_tenant_id_foreign` (`tenant_id`),
  ADD KEY `ipd_prescriptions_ipd_patient_department_id_foreign` (`ipd_patient_department_id`);

--
-- Indexes for table `ipd_prescription_items`
--
ALTER TABLE `ipd_prescription_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ipd_prescription_items_tenant_id_foreign` (`tenant_id`),
  ADD KEY `ipd_prescription_items_ipd_prescription_id_foreign` (`ipd_prescription_id`),
  ADD KEY `ipd_prescription_items_category_id_foreign` (`category_id`),
  ADD KEY `ipd_prescription_items_medicine_id_foreign` (`medicine_id`);

--
-- Indexes for table `ipd_timelines`
--
ALTER TABLE `ipd_timelines`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ipd_timelines_tenant_id_foreign` (`tenant_id`),
  ADD KEY `ipd_timelines_ipd_patient_department_id_foreign` (`ipd_patient_department_id`);

--
-- Indexes for table `issued_items`
--
ALTER TABLE `issued_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `issued_items_tenant_id_foreign` (`tenant_id`),
  ADD KEY `issued_items_department_id_foreign` (`department_id`),
  ADD KEY `issued_items_user_id_foreign` (`user_id`),
  ADD KEY `issued_items_item_category_id_foreign` (`item_category_id`),
  ADD KEY `issued_items_item_id_foreign` (`item_id`);

--
-- Indexes for table `items`
--
ALTER TABLE `items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `items_tenant_id_foreign` (`tenant_id`),
  ADD KEY `items_item_category_id_foreign` (`item_category_id`);

--
-- Indexes for table `item_categories`
--
ALTER TABLE `item_categories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `item_categories_tenant_id_foreign` (`tenant_id`);

--
-- Indexes for table `item_stocks`
--
ALTER TABLE `item_stocks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `item_stocks_tenant_id_foreign` (`tenant_id`),
  ADD KEY `item_stocks_item_category_id_foreign` (`item_category_id`),
  ADD KEY `item_stocks_item_id_foreign` (`item_id`);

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
-- Indexes for table `lab_technicians`
--
ALTER TABLE `lab_technicians`
  ADD PRIMARY KEY (`id`),
  ADD KEY `lab_technicians_tenant_id_foreign` (`tenant_id`),
  ADD KEY `lab_technicians_user_id_foreign` (`user_id`);

--
-- Indexes for table `landing_about_us`
--
ALTER TABLE `landing_about_us`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `live_consultations`
--
ALTER TABLE `live_consultations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `live_consultations_tenant_id_foreign` (`tenant_id`),
  ADD KEY `live_consultations_doctor_id_foreign` (`doctor_id`),
  ADD KEY `live_consultations_patient_id_foreign` (`patient_id`);

--
-- Indexes for table `live_meetings`
--
ALTER TABLE `live_meetings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `live_meetings_tenant_id_foreign` (`tenant_id`);

--
-- Indexes for table `live_meetings_candidates`
--
ALTER TABLE `live_meetings_candidates`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `lunch_breaks`
--
ALTER TABLE `lunch_breaks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `lunch_breaks_tenant_id_foreign` (`tenant_id`),
  ADD KEY `lunch_breaks_doctor_id_foreign` (`doctor_id`);

--
-- Indexes for table `mails`
--
ALTER TABLE `mails`
  ADD PRIMARY KEY (`id`),
  ADD KEY `mails_tenant_id_foreign` (`tenant_id`),
  ADD KEY `mails_user_id_foreign` (`user_id`);

--
-- Indexes for table `media`
--
ALTER TABLE `media`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `media_uuid_unique` (`uuid`),
  ADD KEY `media_model_type_model_id_index` (`model_type`,`model_id`);

--
-- Indexes for table `medicines`
--
ALTER TABLE `medicines`
  ADD PRIMARY KEY (`id`),
  ADD KEY `medicines_tenant_id_foreign` (`tenant_id`),
  ADD KEY `medicines_category_id_foreign` (`category_id`),
  ADD KEY `medicines_brand_id_foreign` (`brand_id`),
  ADD KEY `medicines_name_index` (`name`);

--
-- Indexes for table `medicine_bills`
--
ALTER TABLE `medicine_bills`
  ADD PRIMARY KEY (`id`),
  ADD KEY `medicine_bills_tenant_id_foreign` (`tenant_id`);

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
  ADD UNIQUE KEY `model_has_permissions_model_type_unique` (`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `modules`
--
ALTER TABLE `modules`
  ADD PRIMARY KEY (`id`),
  ADD KEY `modules_tenant_id_foreign` (`tenant_id`);

--
-- Indexes for table `notice_boards`
--
ALTER TABLE `notice_boards`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notice_boards_tenant_id_foreign` (`tenant_id`),
  ADD KEY `notice_boards_created_at_id_index` (`created_at`,`id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_tenant_id_foreign` (`tenant_id`),
  ADD KEY `notifications_user_id_foreign` (`user_id`);

--
-- Indexes for table `nurses`
--
ALTER TABLE `nurses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `nurses_tenant_id_foreign` (`tenant_id`),
  ADD KEY `nurses_user_id_foreign` (`user_id`);

--
-- Indexes for table `opd_diagnoses`
--
ALTER TABLE `opd_diagnoses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `opd_diagnoses_tenant_id_foreign` (`tenant_id`),
  ADD KEY `opd_diagnoses_opd_patient_department_id_foreign` (`opd_patient_department_id`);

--
-- Indexes for table `opd_patient_departments`
--
ALTER TABLE `opd_patient_departments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `opd_patient_departments_opd_number_unique` (`opd_number`),
  ADD KEY `opd_patient_departments_tenant_id_foreign` (`tenant_id`),
  ADD KEY `opd_patient_departments_patient_id_foreign` (`patient_id`),
  ADD KEY `opd_patient_departments_case_id_foreign` (`case_id`),
  ADD KEY `opd_patient_departments_doctor_id_foreign` (`doctor_id`);

--
-- Indexes for table `opd_prescriptions`
--
ALTER TABLE `opd_prescriptions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `opd_prescriptions_tenant_id_foreign` (`tenant_id`),
  ADD KEY `opd_prescriptions_opd_patient_department_id_foreign` (`opd_patient_department_id`);

--
-- Indexes for table `opd_prescription_items`
--
ALTER TABLE `opd_prescription_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `opd_prescription_items_tenant_id_foreign` (`tenant_id`),
  ADD KEY `opd_prescription_items_opd_prescription_id_foreign` (`opd_prescription_id`),
  ADD KEY `opd_prescription_items_category_id_foreign` (`category_id`),
  ADD KEY `opd_prescription_items_medicine_id_foreign` (`medicine_id`);

--
-- Indexes for table `opd_timelines`
--
ALTER TABLE `opd_timelines`
  ADD PRIMARY KEY (`id`),
  ADD KEY `opd_timelines_tenant_id_foreign` (`tenant_id`),
  ADD KEY `opd_timelines_opd_patient_department_id_foreign` (`opd_patient_department_id`);

--
-- Indexes for table `operation_reports`
--
ALTER TABLE `operation_reports`
  ADD PRIMARY KEY (`id`),
  ADD KEY `operation_reports_tenant_id_foreign` (`tenant_id`),
  ADD KEY `operation_reports_patient_id_foreign` (`patient_id`),
  ADD KEY `operation_reports_date_index` (`date`),
  ADD KEY `operation_reports_doctor_id_foreign` (`doctor_id`);

--
-- Indexes for table `packages`
--
ALTER TABLE `packages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `packages_tenant_id_foreign` (`tenant_id`),
  ADD KEY `packages_created_at_name_index` (`created_at`,`name`);

--
-- Indexes for table `package_services`
--
ALTER TABLE `package_services`
  ADD PRIMARY KEY (`id`),
  ADD KEY `package_services_package_id_foreign` (`package_id`),
  ADD KEY `package_services_service_id_foreign` (`service_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Indexes for table `pathology_categories`
--
ALTER TABLE `pathology_categories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pathology_categories_tenant_id_foreign` (`tenant_id`),
  ADD KEY `pathology_categories_name_index` (`name`);

--
-- Indexes for table `pathology_parameters`
--
ALTER TABLE `pathology_parameters`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pathology_parameters_tenant_id_foreign` (`tenant_id`),
  ADD KEY `pathology_parameters_unit_id_foreign` (`unit_id`);

--
-- Indexes for table `pathology_parameter_items`
--
ALTER TABLE `pathology_parameter_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pathology_parameter_items_pathology_id_foreign` (`pathology_id`),
  ADD KEY `pathology_parameter_items_parameter_id_foreign` (`parameter_id`);

--
-- Indexes for table `pathology_tests`
--
ALTER TABLE `pathology_tests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pathology_tests_tenant_id_foreign` (`tenant_id`),
  ADD KEY `pathology_tests_category_id_foreign` (`category_id`),
  ADD KEY `pathology_tests_charge_category_id_foreign` (`charge_category_id`),
  ADD KEY `pathology_tests_test_name_index` (`test_name`),
  ADD KEY `pathology_tests_patient_id_foreign` (`patient_id`);

--
-- Indexes for table `pathology_units`
--
ALTER TABLE `pathology_units`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pathology_units_tenant_id_foreign` (`tenant_id`);

--
-- Indexes for table `patients`
--
ALTER TABLE `patients`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `patients_patient_unique_id_unique` (`patient_unique_id`),
  ADD KEY `patients_tenant_id_foreign` (`tenant_id`),
  ADD KEY `patients_user_id_foreign` (`user_id`),
  ADD KEY `patients_template_id_foreign` (`template_id`);

--
-- Indexes for table `patient_admissions`
--
ALTER TABLE `patient_admissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `patient_admissions_patient_admission_id_unique` (`patient_admission_id`),
  ADD KEY `patient_admissions_tenant_id_foreign` (`tenant_id`),
  ADD KEY `patient_admissions_patient_id_foreign` (`patient_id`),
  ADD KEY `patient_admissions_doctor_id_foreign` (`doctor_id`),
  ADD KEY `patient_admissions_package_id_foreign` (`package_id`),
  ADD KEY `patient_admissions_insurance_id_foreign` (`insurance_id`),
  ADD KEY `patient_admissions_bed_id_foreign` (`bed_id`),
  ADD KEY `patient_admissions_admission_date_index` (`admission_date`);

--
-- Indexes for table `patient_cases`
--
ALTER TABLE `patient_cases`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `patient_cases_case_id_unique` (`case_id`),
  ADD KEY `patient_cases_tenant_id_foreign` (`tenant_id`),
  ADD KEY `patient_cases_patient_id_foreign` (`patient_id`),
  ADD KEY `patient_cases_doctor_id_foreign` (`doctor_id`),
  ADD KEY `patient_cases_date_index` (`date`);

--
-- Indexes for table `patient_diagnosis_properties`
--
ALTER TABLE `patient_diagnosis_properties`
  ADD PRIMARY KEY (`id`),
  ADD KEY `patient_diagnosis_properties_created_at_index` (`created_at`),
  ADD KEY `patient_diagnosis_properties_patient_diagnosis_id_foreign` (`patient_diagnosis_id`);

--
-- Indexes for table `patient_diagnosis_tests`
--
ALTER TABLE `patient_diagnosis_tests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `patient_diagnosis_tests_created_at_index` (`created_at`),
  ADD KEY `patient_diagnosis_tests_tenant_id_foreign` (`tenant_id`),
  ADD KEY `patient_diagnosis_tests_patient_id_foreign` (`patient_id`),
  ADD KEY `patient_diagnosis_tests_doctor_id_foreign` (`doctor_id`),
  ADD KEY `patient_diagnosis_tests_category_id_foreign` (`category_id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `payments_tenant_id_foreign` (`tenant_id`),
  ADD KEY `payments_account_id_foreign` (`account_id`),
  ADD KEY `payments_payment_date_index` (`payment_date`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `pharmacists`
--
ALTER TABLE `pharmacists`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pharmacists_tenant_id_foreign` (`tenant_id`),
  ADD KEY `pharmacists_user_id_foreign` (`user_id`);

--
-- Indexes for table `postals`
--
ALTER TABLE `postals`
  ADD PRIMARY KEY (`id`),
  ADD KEY `postals_tenant_id_foreign` (`tenant_id`);

--
-- Indexes for table `prescriptions`
--
ALTER TABLE `prescriptions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `prescriptions_tenant_id_foreign` (`tenant_id`),
  ADD KEY `prescriptions_patient_id_foreign` (`patient_id`),
  ADD KEY `prescriptions_doctor_id_foreign` (`doctor_id`);

--
-- Indexes for table `prescriptions_medicines`
--
ALTER TABLE `prescriptions_medicines`
  ADD PRIMARY KEY (`id`),
  ADD KEY `prescriptions_medicines_prescription_id_foreign` (`prescription_id`),
  ADD KEY `prescriptions_medicines_medicine_foreign` (`medicine`);

--
-- Indexes for table `purchased_medicines`
--
ALTER TABLE `purchased_medicines`
  ADD PRIMARY KEY (`id`),
  ADD KEY `purchased_medicines_medicine_id_foreign` (`medicine_id`),
  ADD KEY `purchased_medicines_purchase_medicines_id_foreign` (`purchase_medicines_id`),
  ADD KEY `purchased_medicines_tenant_id_foreign` (`tenant_id`);

--
-- Indexes for table `purchase_medicines`
--
ALTER TABLE `purchase_medicines`
  ADD PRIMARY KEY (`id`),
  ADD KEY `purchase_medicines_tenant_id_foreign` (`tenant_id`);

--
-- Indexes for table `radiology_categories`
--
ALTER TABLE `radiology_categories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `radiology_categories_tenant_id_foreign` (`tenant_id`),
  ADD KEY `radiology_categories_name_index` (`name`);

--
-- Indexes for table `radiology_tests`
--
ALTER TABLE `radiology_tests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `radiology_tests_tenant_id_foreign` (`tenant_id`),
  ADD KEY `radiology_tests_category_id_foreign` (`category_id`),
  ADD KEY `radiology_tests_charge_category_id_foreign` (`charge_category_id`),
  ADD KEY `radiology_tests_test_name_index` (`test_name`),
  ADD KEY `radiology_tests_charge_id_foreign` (`charge_id`);

--
-- Indexes for table `receptionists`
--
ALTER TABLE `receptionists`
  ADD PRIMARY KEY (`id`),
  ADD KEY `receptionists_tenant_id_foreign` (`tenant_id`),
  ADD KEY `receptionists_user_id_foreign` (`user_id`);

--
-- Indexes for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Indexes for table `sale_medicines`
--
ALTER TABLE `sale_medicines`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `schedules`
--
ALTER TABLE `schedules`
  ADD PRIMARY KEY (`id`),
  ADD KEY `schedules_tenant_id_foreign` (`tenant_id`),
  ADD KEY `schedules_doctor_id_foreign` (`doctor_id`);

--
-- Indexes for table `schedule_days`
--
ALTER TABLE `schedule_days`
  ADD PRIMARY KEY (`id`),
  ADD KEY `schedule_days_doctor_id_foreign` (`doctor_id`),
  ADD KEY `schedule_days_schedule_id_foreign` (`schedule_id`);

--
-- Indexes for table `section_fives`
--
ALTER TABLE `section_fives`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `section_fours`
--
ALTER TABLE `section_fours`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `section_ones`
--
ALTER TABLE `section_ones`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `section_threes`
--
ALTER TABLE `section_threes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `section_twos`
--
ALTER TABLE `section_twos`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`id`),
  ADD KEY `services_tenant_id_foreign` (`tenant_id`),
  ADD KEY `services_name_index` (`name`);

--
-- Indexes for table `service_sliders`
--
ALTER TABLE `service_sliders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `settings_tenant_id_foreign` (`tenant_id`);

--
-- Indexes for table `smart_patient_cards`
--
ALTER TABLE `smart_patient_cards`
  ADD PRIMARY KEY (`id`),
  ADD KEY `smart_patient_cards_tenant_id_foreign` (`tenant_id`);

--
-- Indexes for table `sms`
--
ALTER TABLE `sms`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sms_tenant_id_foreign` (`tenant_id`),
  ADD KEY `sms_send_to_foreign` (`send_to`),
  ADD KEY `sms_send_by_foreign` (`send_by`);

--
-- Indexes for table `subscribes`
--
ALTER TABLE `subscribes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `subscribes_email_unique` (`email`);

--
-- Indexes for table `subscriptions`
--
ALTER TABLE `subscriptions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `subscriptions_user_id_index` (`user_id`),
  ADD KEY `subscriptions_subscription_plan_id_index` (`subscription_plan_id`),
  ADD KEY `subscriptions_transaction_id_index` (`transaction_id`),
  ADD KEY `subscriptions_plan_amount_index` (`plan_amount`),
  ADD KEY `subscriptions_plan_frequency_index` (`plan_frequency`),
  ADD KEY `subscriptions_starts_at_index` (`starts_at`),
  ADD KEY `subscriptions_ends_at_index` (`ends_at`),
  ADD KEY `subscriptions_trial_ends_at_index` (`trial_ends_at`),
  ADD KEY `subscriptions_status_index` (`status`);

--
-- Indexes for table `subscription_plans`
--
ALTER TABLE `subscription_plans`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `super_admin_currency_settings`
--
ALTER TABLE `super_admin_currency_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `super_admin_enquiries`
--
ALTER TABLE `super_admin_enquiries`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `super_admin_settings`
--
ALTER TABLE `super_admin_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tenants`
--
ALTER TABLE `tenants`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `tenants_tenant_username_unique` (`tenant_username`),
  ADD UNIQUE KEY `tenants_hospital_name_unique` (`hospital_name`);

--
-- Indexes for table `testimonials`
--
ALTER TABLE `testimonials`
  ADD PRIMARY KEY (`id`),
  ADD KEY `testimonials_tenant_id_foreign` (`tenant_id`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `transactions_transaction_id_index` (`transaction_id`),
  ADD KEY `transactions_payment_type_index` (`payment_type`),
  ADD KEY `transactions_amount_index` (`amount`),
  ADD KEY `transactions_user_id_index` (`user_id`),
  ADD KEY `transactions_status_index` (`status`),
  ADD KEY `transactions_tenant_id_foreign` (`tenant_id`);

--
-- Indexes for table `used_medicines`
--
ALTER TABLE `used_medicines`
  ADD PRIMARY KEY (`id`),
  ADD KEY `used_medicines_medicine_id_foreign` (`medicine_id`),
  ADD KEY `used_medicines_tenant_id_foreign` (`tenant_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD UNIQUE KEY `users_username_unique` (`username`),
  ADD KEY `users_tenant_id_foreign` (`tenant_id`),
  ADD KEY `users_first_name_index` (`first_name`),
  ADD KEY `users_hospital_type_id_foreign` (`hospital_type_id`);

--
-- Indexes for table `user_google_event_schedules`
--
ALTER TABLE `user_google_event_schedules`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_google_event_schedules_user_id_foreign` (`user_id`);

--
-- Indexes for table `user_tenants`
--
ALTER TABLE `user_tenants`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_tenants_tenant_id_foreign` (`tenant_id`),
  ADD KEY `user_tenants_user_id_foreign` (`user_id`);

--
-- Indexes for table `user_zoom_credential`
--
ALTER TABLE `user_zoom_credential`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_zoom_credential_tenant_id_foreign` (`tenant_id`),
  ADD KEY `user_zoom_credential_user_id_foreign` (`user_id`);

--
-- Indexes for table `vaccinated_patients`
--
ALTER TABLE `vaccinated_patients`
  ADD PRIMARY KEY (`id`),
  ADD KEY `vaccinated_patients_tenant_id_foreign` (`tenant_id`),
  ADD KEY `vaccinated_patients_id_index` (`id`),
  ADD KEY `vaccinated_patients_patient_id_index` (`patient_id`),
  ADD KEY `vaccinated_patients_vaccination_id_index` (`vaccination_id`);

--
-- Indexes for table `vaccinations`
--
ALTER TABLE `vaccinations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `vaccinations_tenant_id_foreign` (`tenant_id`),
  ADD KEY `vaccinations_id_index` (`id`);

--
-- Indexes for table `visitors`
--
ALTER TABLE `visitors`
  ADD PRIMARY KEY (`id`),
  ADD KEY `visitors_tenant_id_foreign` (`tenant_id`);

--
-- Indexes for table `zoom_o_auth_credentials`
--
ALTER TABLE `zoom_o_auth_credentials`
  ADD PRIMARY KEY (`id`),
  ADD KEY `zoom_o_auth_credentials_user_id_foreign` (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `accountants`
--
ALTER TABLE `accountants`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `accounts`
--
ALTER TABLE `accounts`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `addresses`
--
ALTER TABLE `addresses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `admin_testimonials`
--
ALTER TABLE `admin_testimonials`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `advanced_payments`
--
ALTER TABLE `advanced_payments`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ambulances`
--
ALTER TABLE `ambulances`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ambulance_calls`
--
ALTER TABLE `ambulance_calls`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `appointments`
--
ALTER TABLE `appointments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `appointment_transactions`
--
ALTER TABLE `appointment_transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `beds`
--
ALTER TABLE `beds`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `bed_assigns`
--
ALTER TABLE `bed_assigns`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `bed_types`
--
ALTER TABLE `bed_types`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `bills`
--
ALTER TABLE `bills`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `bill_items`
--
ALTER TABLE `bill_items`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `bill_transactions`
--
ALTER TABLE `bill_transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `birth_reports`
--
ALTER TABLE `birth_reports`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `blood_banks`
--
ALTER TABLE `blood_banks`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `blood_donations`
--
ALTER TABLE `blood_donations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `blood_donors`
--
ALTER TABLE `blood_donors`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `blood_issues`
--
ALTER TABLE `blood_issues`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `brands`
--
ALTER TABLE `brands`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `call_logs`
--
ALTER TABLE `call_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `case_handlers`
--
ALTER TABLE `case_handlers`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `charges`
--
ALTER TABLE `charges`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `charge_categories`
--
ALTER TABLE `charge_categories`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `currency_settings`
--
ALTER TABLE `currency_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `custom_fields`
--
ALTER TABLE `custom_fields`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `death_reports`
--
ALTER TABLE `death_reports`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `departments`
--
ALTER TABLE `departments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `diagnosis_categories`
--
ALTER TABLE `diagnosis_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `doctors`
--
ALTER TABLE `doctors`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `doctor_departments`
--
ALTER TABLE `doctor_departments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `doctor_holidays`
--
ALTER TABLE `doctor_holidays`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `doctor_opd_charges`
--
ALTER TABLE `doctor_opd_charges`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `documents`
--
ALTER TABLE `documents`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `document_types`
--
ALTER TABLE `document_types`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `domains`
--
ALTER TABLE `domains`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `employee_payrolls`
--
ALTER TABLE `employee_payrolls`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `enquiries`
--
ALTER TABLE `enquiries`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `event_google_calendars`
--
ALTER TABLE `event_google_calendars`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `expenses`
--
ALTER TABLE `expenses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `exports`
--
ALTER TABLE `exports`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `faqs`
--
ALTER TABLE `faqs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `features`
--
ALTER TABLE `features`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `feature_subscriptionplan`
--
ALTER TABLE `feature_subscriptionplan`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `front_services`
--
ALTER TABLE `front_services`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=137;

--
-- AUTO_INCREMENT for table `front_settings`
--
ALTER TABLE `front_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=477;

--
-- AUTO_INCREMENT for table `google_calendar_integrations`
--
ALTER TABLE `google_calendar_integrations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `google_calendar_lists`
--
ALTER TABLE `google_calendar_lists`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `hospital_schedules`
--
ALTER TABLE `hospital_schedules`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `hospital_type`
--
ALTER TABLE `hospital_type`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `Immunisation`
--
ALTER TABLE `Immunisation`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `Immunization`
--
ALTER TABLE `Immunization`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `incomes`
--
ALTER TABLE `incomes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `insurances`
--
ALTER TABLE `insurances`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `insurance_diseases`
--
ALTER TABLE `insurance_diseases`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `investigation_reports`
--
ALTER TABLE `investigation_reports`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `invoices`
--
ALTER TABLE `invoices`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `invoice_items`
--
ALTER TABLE `invoice_items`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `ipd_bills`
--
ALTER TABLE `ipd_bills`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ipd_charges`
--
ALTER TABLE `ipd_charges`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ipd_consultant_registers`
--
ALTER TABLE `ipd_consultant_registers`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ipd_diagnoses`
--
ALTER TABLE `ipd_diagnoses`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ipd_patient_departments`
--
ALTER TABLE `ipd_patient_departments`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `ipd_payments`
--
ALTER TABLE `ipd_payments`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ipd_prescriptions`
--
ALTER TABLE `ipd_prescriptions`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ipd_prescription_items`
--
ALTER TABLE `ipd_prescription_items`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ipd_timelines`
--
ALTER TABLE `ipd_timelines`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `issued_items`
--
ALTER TABLE `issued_items`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `items`
--
ALTER TABLE `items`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `item_categories`
--
ALTER TABLE `item_categories`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `item_stocks`
--
ALTER TABLE `item_stocks`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `lab_technicians`
--
ALTER TABLE `lab_technicians`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `landing_about_us`
--
ALTER TABLE `landing_about_us`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `live_consultations`
--
ALTER TABLE `live_consultations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `live_meetings`
--
ALTER TABLE `live_meetings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `live_meetings_candidates`
--
ALTER TABLE `live_meetings_candidates`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `lunch_breaks`
--
ALTER TABLE `lunch_breaks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `mails`
--
ALTER TABLE `mails`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `media`
--
ALTER TABLE `media`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT for table `medicines`
--
ALTER TABLE `medicines`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `medicine_bills`
--
ALTER TABLE `medicine_bills`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=314;

--
-- AUTO_INCREMENT for table `modules`
--
ALTER TABLE `modules`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1312;

--
-- AUTO_INCREMENT for table `notice_boards`
--
ALTER TABLE `notice_boards`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT for table `nurses`
--
ALTER TABLE `nurses`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `opd_diagnoses`
--
ALTER TABLE `opd_diagnoses`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `opd_patient_departments`
--
ALTER TABLE `opd_patient_departments`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `opd_prescriptions`
--
ALTER TABLE `opd_prescriptions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `opd_prescription_items`
--
ALTER TABLE `opd_prescription_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `opd_timelines`
--
ALTER TABLE `opd_timelines`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `operation_reports`
--
ALTER TABLE `operation_reports`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `packages`
--
ALTER TABLE `packages`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `package_services`
--
ALTER TABLE `package_services`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pathology_categories`
--
ALTER TABLE `pathology_categories`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `pathology_parameters`
--
ALTER TABLE `pathology_parameters`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pathology_parameter_items`
--
ALTER TABLE `pathology_parameter_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pathology_tests`
--
ALTER TABLE `pathology_tests`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pathology_units`
--
ALTER TABLE `pathology_units`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `patients`
--
ALTER TABLE `patients`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `patient_admissions`
--
ALTER TABLE `patient_admissions`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `patient_cases`
--
ALTER TABLE `patient_cases`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `patient_diagnosis_properties`
--
ALTER TABLE `patient_diagnosis_properties`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `patient_diagnosis_tests`
--
ALTER TABLE `patient_diagnosis_tests`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `pharmacists`
--
ALTER TABLE `pharmacists`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `postals`
--
ALTER TABLE `postals`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `prescriptions`
--
ALTER TABLE `prescriptions`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `prescriptions_medicines`
--
ALTER TABLE `prescriptions_medicines`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `purchased_medicines`
--
ALTER TABLE `purchased_medicines`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `purchase_medicines`
--
ALTER TABLE `purchase_medicines`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `radiology_categories`
--
ALTER TABLE `radiology_categories`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `radiology_tests`
--
ALTER TABLE `radiology_tests`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `receptionists`
--
ALTER TABLE `receptionists`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `sale_medicines`
--
ALTER TABLE `sale_medicines`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `schedules`
--
ALTER TABLE `schedules`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `schedule_days`
--
ALTER TABLE `schedule_days`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT for table `section_fives`
--
ALTER TABLE `section_fives`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `section_fours`
--
ALTER TABLE `section_fours`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `section_ones`
--
ALTER TABLE `section_ones`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `section_threes`
--
ALTER TABLE `section_threes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `section_twos`
--
ALTER TABLE `section_twos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `services`
--
ALTER TABLE `services`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `service_sliders`
--
ALTER TABLE `service_sliders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=283;

--
-- AUTO_INCREMENT for table `smart_patient_cards`
--
ALTER TABLE `smart_patient_cards`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sms`
--
ALTER TABLE `sms`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `subscribes`
--
ALTER TABLE `subscribes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `subscriptions`
--
ALTER TABLE `subscriptions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `subscription_plans`
--
ALTER TABLE `subscription_plans`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `super_admin_currency_settings`
--
ALTER TABLE `super_admin_currency_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `super_admin_enquiries`
--
ALTER TABLE `super_admin_enquiries`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `super_admin_settings`
--
ALTER TABLE `super_admin_settings`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT for table `testimonials`
--
ALTER TABLE `testimonials`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `used_medicines`
--
ALTER TABLE `used_medicines`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=64;

--
-- AUTO_INCREMENT for table `user_google_event_schedules`
--
ALTER TABLE `user_google_event_schedules`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_tenants`
--
ALTER TABLE `user_tenants`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `user_zoom_credential`
--
ALTER TABLE `user_zoom_credential`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `vaccinated_patients`
--
ALTER TABLE `vaccinated_patients`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `vaccinations`
--
ALTER TABLE `vaccinations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `visitors`
--
ALTER TABLE `visitors`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `zoom_o_auth_credentials`
--
ALTER TABLE `zoom_o_auth_credentials`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `accountants`
--
ALTER TABLE `accountants`
  ADD CONSTRAINT `accountants_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `accountants_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `accounts`
--
ALTER TABLE `accounts`
  ADD CONSTRAINT `accounts_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `addresses`
--
ALTER TABLE `addresses`
  ADD CONSTRAINT `addresses_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `advanced_payments`
--
ALTER TABLE `advanced_payments`
  ADD CONSTRAINT `advanced_payments_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `advanced_payments_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `ambulances`
--
ALTER TABLE `ambulances`
  ADD CONSTRAINT `ambulances_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `ambulance_calls`
--
ALTER TABLE `ambulance_calls`
  ADD CONSTRAINT `ambulance_calls_ambulance_id_foreign` FOREIGN KEY (`ambulance_id`) REFERENCES `ambulances` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `ambulance_calls_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `ambulance_calls_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `appointments`
--
ALTER TABLE `appointments`
  ADD CONSTRAINT `appointments_department_id_foreign` FOREIGN KEY (`department_id`) REFERENCES `doctor_departments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `appointments_doctor_id_foreign` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `appointments_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `appointments_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `appointment_transactions`
--
ALTER TABLE `appointment_transactions`
  ADD CONSTRAINT `appointment_transactions_appointment_id_foreign` FOREIGN KEY (`appointment_id`) REFERENCES `appointments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `appointment_transactions_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `beds`
--
ALTER TABLE `beds`
  ADD CONSTRAINT `beds_bed_type_foreign` FOREIGN KEY (`bed_type`) REFERENCES `bed_types` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `beds_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `bed_assigns`
--
ALTER TABLE `bed_assigns`
  ADD CONSTRAINT `bed_assigns_bed_id_foreign` FOREIGN KEY (`bed_id`) REFERENCES `beds` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `bed_assigns_ipd_patient_department_id_foreign` FOREIGN KEY (`ipd_patient_department_id`) REFERENCES `ipd_patient_departments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `bed_assigns_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `bed_assigns_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `bed_types`
--
ALTER TABLE `bed_types`
  ADD CONSTRAINT `bed_types_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `bills`
--
ALTER TABLE `bills`
  ADD CONSTRAINT `bills_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `bills_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `bill_items`
--
ALTER TABLE `bill_items`
  ADD CONSTRAINT `bill_items_bill_id_foreign` FOREIGN KEY (`bill_id`) REFERENCES `bills` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `bill_transactions`
--
ALTER TABLE `bill_transactions`
  ADD CONSTRAINT `bill_transactions_bill_id_foreign` FOREIGN KEY (`bill_id`) REFERENCES `bills` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `bill_transactions_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `birth_reports`
--
ALTER TABLE `birth_reports`
  ADD CONSTRAINT `birth_reports_doctor_id_foreign` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `birth_reports_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `birth_reports_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `blood_banks`
--
ALTER TABLE `blood_banks`
  ADD CONSTRAINT `blood_banks_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `blood_donations`
--
ALTER TABLE `blood_donations`
  ADD CONSTRAINT `blood_donations_blood_donor_id_foreign` FOREIGN KEY (`blood_donor_id`) REFERENCES `blood_donors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `blood_donations_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `blood_donors`
--
ALTER TABLE `blood_donors`
  ADD CONSTRAINT `blood_donors_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `blood_issues`
--
ALTER TABLE `blood_issues`
  ADD CONSTRAINT `blood_issues_doctor_id_foreign` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `blood_issues_donor_id_foreign` FOREIGN KEY (`donor_id`) REFERENCES `blood_donors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `blood_issues_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `blood_issues_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `brands`
--
ALTER TABLE `brands`
  ADD CONSTRAINT `brands_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `call_logs`
--
ALTER TABLE `call_logs`
  ADD CONSTRAINT `call_logs_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `case_handlers`
--
ALTER TABLE `case_handlers`
  ADD CONSTRAINT `case_handlers_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `case_handlers_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `categories`
--
ALTER TABLE `categories`
  ADD CONSTRAINT `categories_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `charges`
--
ALTER TABLE `charges`
  ADD CONSTRAINT `charges_charge_category_id_foreign` FOREIGN KEY (`charge_category_id`) REFERENCES `charge_categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `charges_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `charge_categories`
--
ALTER TABLE `charge_categories`
  ADD CONSTRAINT `charge_categories_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `currency_settings`
--
ALTER TABLE `currency_settings`
  ADD CONSTRAINT `currency_settings_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `custom_fields`
--
ALTER TABLE `custom_fields`
  ADD CONSTRAINT `custom_fields_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `death_reports`
--
ALTER TABLE `death_reports`
  ADD CONSTRAINT `death_reports_doctor_id_foreign` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `death_reports_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `death_reports_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `diagnosis_categories`
--
ALTER TABLE `diagnosis_categories`
  ADD CONSTRAINT `diagnosis_categories_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `doctors`
--
ALTER TABLE `doctors`
  ADD CONSTRAINT `doctors_doctor_department_id_foreign` FOREIGN KEY (`doctor_department_id`) REFERENCES `doctor_departments` (`id`),
  ADD CONSTRAINT `doctors_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `doctors_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `doctor_departments`
--
ALTER TABLE `doctor_departments`
  ADD CONSTRAINT `doctor_departments_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `doctor_holidays`
--
ALTER TABLE `doctor_holidays`
  ADD CONSTRAINT `doctor_holidays_doctor_id_foreign` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `doctor_holidays_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `doctor_opd_charges`
--
ALTER TABLE `doctor_opd_charges`
  ADD CONSTRAINT `doctor_opd_charges_doctor_id_foreign` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `doctor_opd_charges_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `documents`
--
ALTER TABLE `documents`
  ADD CONSTRAINT `documents_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `documents_uploaded_by_foreign` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `document_types`
--
ALTER TABLE `document_types`
  ADD CONSTRAINT `document_types_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `domains`
--
ALTER TABLE `domains`
  ADD CONSTRAINT `domains_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `employee_payrolls`
--
ALTER TABLE `employee_payrolls`
  ADD CONSTRAINT `employee_payrolls_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `enquiries`
--
ALTER TABLE `enquiries`
  ADD CONSTRAINT `enquiries_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `enquiries_viewed_by_foreign` FOREIGN KEY (`viewed_by`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `event_google_calendars`
--
ALTER TABLE `event_google_calendars`
  ADD CONSTRAINT `event_google_calendars_google_calendar_list_id_foreign` FOREIGN KEY (`google_calendar_list_id`) REFERENCES `google_calendar_lists` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `event_google_calendars_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `expenses`
--
ALTER TABLE `expenses`
  ADD CONSTRAINT `expenses_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `exports`
--
ALTER TABLE `exports`
  ADD CONSTRAINT `exports_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `feature_subscriptionplan`
--
ALTER TABLE `feature_subscriptionplan`
  ADD CONSTRAINT `feature_subscriptionplan_feature_id_foreign` FOREIGN KEY (`feature_id`) REFERENCES `features` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `feature_subscriptionplan_subscription_plan_id_foreign` FOREIGN KEY (`subscription_plan_id`) REFERENCES `subscription_plans` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `front_services`
--
ALTER TABLE `front_services`
  ADD CONSTRAINT `front_services_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `front_settings`
--
ALTER TABLE `front_settings`
  ADD CONSTRAINT `front_settings_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `google_calendar_integrations`
--
ALTER TABLE `google_calendar_integrations`
  ADD CONSTRAINT `google_calendar_integrations_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `google_calendar_lists`
--
ALTER TABLE `google_calendar_lists`
  ADD CONSTRAINT `google_calendar_lists_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `hospital_schedules`
--
ALTER TABLE `hospital_schedules`
  ADD CONSTRAINT `hospital_schedules_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `Immunisation`
--
ALTER TABLE `Immunisation`
  ADD CONSTRAINT `Immunisation_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `Immunization`
--
ALTER TABLE `Immunization`
  ADD CONSTRAINT `Immunization_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `Immunization_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `Immunization_vaccination_id_foreign` FOREIGN KEY (`vaccination_id`) REFERENCES `vaccinations` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `incomes`
--
ALTER TABLE `incomes`
  ADD CONSTRAINT `incomes_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `insurances`
--
ALTER TABLE `insurances`
  ADD CONSTRAINT `insurances_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `insurance_diseases`
--
ALTER TABLE `insurance_diseases`
  ADD CONSTRAINT `insurance_diseases_insurance_id_foreign` FOREIGN KEY (`insurance_id`) REFERENCES `insurances` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `investigation_reports`
--
ALTER TABLE `investigation_reports`
  ADD CONSTRAINT `investigation_reports_doctor_id_foreign` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `investigation_reports_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `investigation_reports_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `invoices`
--
ALTER TABLE `invoices`
  ADD CONSTRAINT `invoices_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `invoices_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `invoice_items`
--
ALTER TABLE `invoice_items`
  ADD CONSTRAINT `invoice_items_account_id_foreign` FOREIGN KEY (`account_id`) REFERENCES `accounts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `invoice_items_invoice_id_foreign` FOREIGN KEY (`invoice_id`) REFERENCES `invoices` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `ipd_bills`
--
ALTER TABLE `ipd_bills`
  ADD CONSTRAINT `ipd_bills_ipd_patient_department_id_foreign` FOREIGN KEY (`ipd_patient_department_id`) REFERENCES `ipd_patient_departments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `ipd_bills_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `ipd_charges`
--
ALTER TABLE `ipd_charges`
  ADD CONSTRAINT `ipd_charges_charge_category_id_foreign` FOREIGN KEY (`charge_category_id`) REFERENCES `charge_categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `ipd_charges_charge_id_foreign` FOREIGN KEY (`charge_id`) REFERENCES `charges` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `ipd_charges_ipd_patient_department_id_foreign` FOREIGN KEY (`ipd_patient_department_id`) REFERENCES `ipd_patient_departments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `ipd_charges_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `ipd_consultant_registers`
--
ALTER TABLE `ipd_consultant_registers`
  ADD CONSTRAINT `ipd_consultant_registers_doctor_id_foreign` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `ipd_consultant_registers_ipd_patient_department_id_foreign` FOREIGN KEY (`ipd_patient_department_id`) REFERENCES `ipd_patient_departments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `ipd_consultant_registers_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `ipd_diagnoses`
--
ALTER TABLE `ipd_diagnoses`
  ADD CONSTRAINT `ipd_diagnoses_ipd_patient_department_id_foreign` FOREIGN KEY (`ipd_patient_department_id`) REFERENCES `ipd_patient_departments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `ipd_diagnoses_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `ipd_patient_departments`
--
ALTER TABLE `ipd_patient_departments`
  ADD CONSTRAINT `ipd_patient_departments_bed_id_foreign` FOREIGN KEY (`bed_id`) REFERENCES `beds` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `ipd_patient_departments_bed_type_id_foreign` FOREIGN KEY (`bed_type_id`) REFERENCES `bed_types` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `ipd_patient_departments_case_id_foreign` FOREIGN KEY (`case_id`) REFERENCES `patient_cases` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `ipd_patient_departments_doctor_id_foreign` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `ipd_patient_departments_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `ipd_patient_departments_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `ipd_payments`
--
ALTER TABLE `ipd_payments`
  ADD CONSTRAINT `ipd_payments_ipd_patient_department_id_foreign` FOREIGN KEY (`ipd_patient_department_id`) REFERENCES `ipd_patient_departments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `ipd_payments_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `ipd_prescriptions`
--
ALTER TABLE `ipd_prescriptions`
  ADD CONSTRAINT `ipd_prescriptions_ipd_patient_department_id_foreign` FOREIGN KEY (`ipd_patient_department_id`) REFERENCES `ipd_patient_departments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `ipd_prescriptions_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `ipd_prescription_items`
--
ALTER TABLE `ipd_prescription_items`
  ADD CONSTRAINT `ipd_prescription_items_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `ipd_prescription_items_ipd_prescription_id_foreign` FOREIGN KEY (`ipd_prescription_id`) REFERENCES `ipd_prescriptions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `ipd_prescription_items_medicine_id_foreign` FOREIGN KEY (`medicine_id`) REFERENCES `medicines` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `ipd_prescription_items_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `ipd_timelines`
--
ALTER TABLE `ipd_timelines`
  ADD CONSTRAINT `ipd_timelines_ipd_patient_department_id_foreign` FOREIGN KEY (`ipd_patient_department_id`) REFERENCES `ipd_patient_departments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `ipd_timelines_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `issued_items`
--
ALTER TABLE `issued_items`
  ADD CONSTRAINT `issued_items_department_id_foreign` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `issued_items_item_category_id_foreign` FOREIGN KEY (`item_category_id`) REFERENCES `item_categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `issued_items_item_id_foreign` FOREIGN KEY (`item_id`) REFERENCES `items` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `issued_items_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `issued_items_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `items`
--
ALTER TABLE `items`
  ADD CONSTRAINT `items_item_category_id_foreign` FOREIGN KEY (`item_category_id`) REFERENCES `item_categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `items_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `item_categories`
--
ALTER TABLE `item_categories`
  ADD CONSTRAINT `item_categories_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `item_stocks`
--
ALTER TABLE `item_stocks`
  ADD CONSTRAINT `item_stocks_item_category_id_foreign` FOREIGN KEY (`item_category_id`) REFERENCES `item_categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `item_stocks_item_id_foreign` FOREIGN KEY (`item_id`) REFERENCES `items` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `item_stocks_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `lab_technicians`
--
ALTER TABLE `lab_technicians`
  ADD CONSTRAINT `lab_technicians_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `lab_technicians_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `live_consultations`
--
ALTER TABLE `live_consultations`
  ADD CONSTRAINT `live_consultations_doctor_id_foreign` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `live_consultations_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `live_consultations_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `live_meetings`
--
ALTER TABLE `live_meetings`
  ADD CONSTRAINT `live_meetings_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `lunch_breaks`
--
ALTER TABLE `lunch_breaks`
  ADD CONSTRAINT `lunch_breaks_doctor_id_foreign` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `lunch_breaks_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `mails`
--
ALTER TABLE `mails`
  ADD CONSTRAINT `mails_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `mails_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `medicines`
--
ALTER TABLE `medicines`
  ADD CONSTRAINT `medicines_brand_id_foreign` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `medicines_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `medicines_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `medicine_bills`
--
ALTER TABLE `medicine_bills`
  ADD CONSTRAINT `medicine_bills_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `departments` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `modules`
--
ALTER TABLE `modules`
  ADD CONSTRAINT `modules_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `notice_boards`
--
ALTER TABLE `notice_boards`
  ADD CONSTRAINT `notice_boards_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `notifications_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `nurses`
--
ALTER TABLE `nurses`
  ADD CONSTRAINT `nurses_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `nurses_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `opd_diagnoses`
--
ALTER TABLE `opd_diagnoses`
  ADD CONSTRAINT `opd_diagnoses_opd_patient_department_id_foreign` FOREIGN KEY (`opd_patient_department_id`) REFERENCES `opd_patient_departments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `opd_diagnoses_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `opd_patient_departments`
--
ALTER TABLE `opd_patient_departments`
  ADD CONSTRAINT `opd_patient_departments_case_id_foreign` FOREIGN KEY (`case_id`) REFERENCES `patient_cases` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `opd_patient_departments_doctor_id_foreign` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `opd_patient_departments_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `opd_patient_departments_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `opd_prescriptions`
--
ALTER TABLE `opd_prescriptions`
  ADD CONSTRAINT `opd_prescriptions_opd_patient_department_id_foreign` FOREIGN KEY (`opd_patient_department_id`) REFERENCES `opd_patient_departments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `opd_prescriptions_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `opd_prescription_items`
--
ALTER TABLE `opd_prescription_items`
  ADD CONSTRAINT `opd_prescription_items_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `opd_prescription_items_medicine_id_foreign` FOREIGN KEY (`medicine_id`) REFERENCES `medicines` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `opd_prescription_items_opd_prescription_id_foreign` FOREIGN KEY (`opd_prescription_id`) REFERENCES `opd_prescriptions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `opd_prescription_items_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `opd_timelines`
--
ALTER TABLE `opd_timelines`
  ADD CONSTRAINT `opd_timelines_opd_patient_department_id_foreign` FOREIGN KEY (`opd_patient_department_id`) REFERENCES `opd_patient_departments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `opd_timelines_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `operation_reports`
--
ALTER TABLE `operation_reports`
  ADD CONSTRAINT `operation_reports_doctor_id_foreign` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `operation_reports_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `operation_reports_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `packages`
--
ALTER TABLE `packages`
  ADD CONSTRAINT `packages_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `package_services`
--
ALTER TABLE `package_services`
  ADD CONSTRAINT `package_services_package_id_foreign` FOREIGN KEY (`package_id`) REFERENCES `packages` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `package_services_service_id_foreign` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `pathology_categories`
--
ALTER TABLE `pathology_categories`
  ADD CONSTRAINT `pathology_categories_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `pathology_parameters`
--
ALTER TABLE `pathology_parameters`
  ADD CONSTRAINT `pathology_parameters_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `pathology_parameters_unit_id_foreign` FOREIGN KEY (`unit_id`) REFERENCES `pathology_units` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `pathology_parameter_items`
--
ALTER TABLE `pathology_parameter_items`
  ADD CONSTRAINT `pathology_parameter_items_parameter_id_foreign` FOREIGN KEY (`parameter_id`) REFERENCES `pathology_parameters` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `pathology_parameter_items_pathology_id_foreign` FOREIGN KEY (`pathology_id`) REFERENCES `pathology_tests` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `pathology_tests`
--
ALTER TABLE `pathology_tests`
  ADD CONSTRAINT `pathology_tests_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `pathology_categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `pathology_tests_charge_category_id_foreign` FOREIGN KEY (`charge_category_id`) REFERENCES `charge_categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `pathology_tests_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `pathology_tests_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `pathology_units`
--
ALTER TABLE `pathology_units`
  ADD CONSTRAINT `pathology_units_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `patients`
--
ALTER TABLE `patients`
  ADD CONSTRAINT `patients_template_id_foreign` FOREIGN KEY (`template_id`) REFERENCES `smart_patient_cards` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `patients_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `patients_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `patient_admissions`
--
ALTER TABLE `patient_admissions`
  ADD CONSTRAINT `patient_admissions_bed_id_foreign` FOREIGN KEY (`bed_id`) REFERENCES `beds` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `patient_admissions_doctor_id_foreign` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `patient_admissions_insurance_id_foreign` FOREIGN KEY (`insurance_id`) REFERENCES `insurances` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `patient_admissions_package_id_foreign` FOREIGN KEY (`package_id`) REFERENCES `packages` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `patient_admissions_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `patient_admissions_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `patient_cases`
--
ALTER TABLE `patient_cases`
  ADD CONSTRAINT `patient_cases_doctor_id_foreign` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `patient_cases_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `patient_cases_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `patient_diagnosis_properties`
--
ALTER TABLE `patient_diagnosis_properties`
  ADD CONSTRAINT `patient_diagnosis_properties_patient_diagnosis_id_foreign` FOREIGN KEY (`patient_diagnosis_id`) REFERENCES `patient_diagnosis_tests` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `patient_diagnosis_tests`
--
ALTER TABLE `patient_diagnosis_tests`
  ADD CONSTRAINT `patient_diagnosis_tests_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `diagnosis_categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `patient_diagnosis_tests_doctor_id_foreign` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `patient_diagnosis_tests_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `patient_diagnosis_tests_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_account_id_foreign` FOREIGN KEY (`account_id`) REFERENCES `accounts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `pharmacists`
--
ALTER TABLE `pharmacists`
  ADD CONSTRAINT `pharmacists_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `pharmacists_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `postals`
--
ALTER TABLE `postals`
  ADD CONSTRAINT `postals_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `prescriptions`
--
ALTER TABLE `prescriptions`
  ADD CONSTRAINT `prescriptions_doctor_id_foreign` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `prescriptions_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `prescriptions_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `prescriptions_medicines`
--
ALTER TABLE `prescriptions_medicines`
  ADD CONSTRAINT `prescriptions_medicines_medicine_foreign` FOREIGN KEY (`medicine`) REFERENCES `medicines` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `prescriptions_medicines_prescription_id_foreign` FOREIGN KEY (`prescription_id`) REFERENCES `prescriptions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `purchased_medicines`
--
ALTER TABLE `purchased_medicines`
  ADD CONSTRAINT `purchased_medicines_medicine_id_foreign` FOREIGN KEY (`medicine_id`) REFERENCES `medicines` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `purchased_medicines_purchase_medicines_id_foreign` FOREIGN KEY (`purchase_medicines_id`) REFERENCES `purchase_medicines` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `purchased_medicines_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `purchase_medicines`
--
ALTER TABLE `purchase_medicines`
  ADD CONSTRAINT `purchase_medicines_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `radiology_categories`
--
ALTER TABLE `radiology_categories`
  ADD CONSTRAINT `radiology_categories_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `radiology_tests`
--
ALTER TABLE `radiology_tests`
  ADD CONSTRAINT `radiology_tests_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `radiology_categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `radiology_tests_charge_category_id_foreign` FOREIGN KEY (`charge_category_id`) REFERENCES `charge_categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `radiology_tests_charge_id_foreign` FOREIGN KEY (`charge_id`) REFERENCES `charges` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `radiology_tests_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `receptionists`
--
ALTER TABLE `receptionists`
  ADD CONSTRAINT `receptionists_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `receptionists_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `departments` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `schedules`
--
ALTER TABLE `schedules`
  ADD CONSTRAINT `schedules_doctor_id_foreign` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `schedules_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `schedule_days`
--
ALTER TABLE `schedule_days`
  ADD CONSTRAINT `schedule_days_doctor_id_foreign` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `schedule_days_schedule_id_foreign` FOREIGN KEY (`schedule_id`) REFERENCES `schedules` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `services`
--
ALTER TABLE `services`
  ADD CONSTRAINT `services_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `settings`
--
ALTER TABLE `settings`
  ADD CONSTRAINT `settings_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `smart_patient_cards`
--
ALTER TABLE `smart_patient_cards`
  ADD CONSTRAINT `smart_patient_cards_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `sms`
--
ALTER TABLE `sms`
  ADD CONSTRAINT `sms_send_by_foreign` FOREIGN KEY (`send_by`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `sms_send_to_foreign` FOREIGN KEY (`send_to`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `sms_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `subscriptions`
--
ALTER TABLE `subscriptions`
  ADD CONSTRAINT `subscriptions_subscription_plan_id_foreign` FOREIGN KEY (`subscription_plan_id`) REFERENCES `subscription_plans` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `subscriptions_transaction_id_foreign` FOREIGN KEY (`transaction_id`) REFERENCES `transactions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `subscriptions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `testimonials`
--
ALTER TABLE `testimonials`
  ADD CONSTRAINT `testimonials_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `transactions_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `transactions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `used_medicines`
--
ALTER TABLE `used_medicines`
  ADD CONSTRAINT `used_medicines_medicine_id_foreign` FOREIGN KEY (`medicine_id`) REFERENCES `medicines` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `used_medicines_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_hospital_type_id_foreign` FOREIGN KEY (`hospital_type_id`) REFERENCES `hospital_type` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `users_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `user_google_event_schedules`
--
ALTER TABLE `user_google_event_schedules`
  ADD CONSTRAINT `user_google_event_schedules_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `user_tenants`
--
ALTER TABLE `user_tenants`
  ADD CONSTRAINT `user_tenants_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `user_tenants_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `user_zoom_credential`
--
ALTER TABLE `user_zoom_credential`
  ADD CONSTRAINT `user_zoom_credential_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `user_zoom_credential_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `vaccinated_patients`
--
ALTER TABLE `vaccinated_patients`
  ADD CONSTRAINT `vaccinated_patients_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `vaccinated_patients_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `vaccinated_patients_vaccination_id_foreign` FOREIGN KEY (`vaccination_id`) REFERENCES `vaccinations` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `vaccinations`
--
ALTER TABLE `vaccinations`
  ADD CONSTRAINT `vaccinations_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `visitors`
--
ALTER TABLE `visitors`
  ADD CONSTRAINT `visitors_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `zoom_o_auth_credentials`
--
ALTER TABLE `zoom_o_auth_credentials`
  ADD CONSTRAINT `zoom_o_auth_credentials_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
