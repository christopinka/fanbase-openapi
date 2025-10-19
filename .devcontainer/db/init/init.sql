-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Oct 10, 2025 at 01:31 PM
-- Server version: 10.6.22-MariaDB-0ubuntu0.22.04.1
-- PHP Version: 8.3.26

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `dustid_1`
--

-- --------------------------------------------------------

--
-- Table structure for table `address_type`
--

CREATE TABLE `address_type` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `type` varchar(191) DEFAULT NULL,
  `isEnabled` smallint(6) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `analytics`
--

CREATE TABLE `analytics` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(11) DEFAULT 0,
  `friend_id` int(11) DEFAULT 0,
  `merchant_id` int(11) DEFAULT NULL COMMENT 'merchant_information table id',
  `order_id` int(11) DEFAULT 0 COMMENT 'case1 from_kit: order_id , case2 from onboarding : integration_token_id',
  `txn_type` int(11) DEFAULT 0,
  `domain` varchar(191) DEFAULT NULL,
  `product_name` text DEFAULT NULL COMMENT 'wp product name',
  `transaction_status` smallint(6) NOT NULL DEFAULT 1 COMMENT '1 in progress , 2 completed , 3 failed , 4 cancelled , 5 onboading deleted',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `analytics_events`
--

CREATE TABLE `analytics_events` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `transaction_id` int(11) DEFAULT 0,
  `event` varchar(191) DEFAULT NULL COMMENT 'read from constants',
  `message` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `announcements`
--

CREATE TABLE `announcements` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(191) DEFAULT NULL,
  `sub_title` text DEFAULT NULL,
  `merchant_id` varchar(191) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `show_in_app` tinyint(1) DEFAULT 0,
  `media_id` int(11) DEFAULT NULL,
  `banner_url` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `type` varchar(191) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `api_hit_request`
--

CREATE TABLE `api_hit_request` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `merchant_id` int(11) NOT NULL COMMENT 'merchant_information table id',
  `api_hit_counts` int(11) NOT NULL,
  `subscription_last_date` datetime NOT NULL,
  `isEnabled` smallint(6) DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `api_hit_tracks`
--

CREATE TABLE `api_hit_tracks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `merchant_id` int(11) NOT NULL COMMENT 'merchant_information table id',
  `user_id` int(11) NOT NULL COMMENT 'user_information table id',
  `hit_created_date_time` datetime NOT NULL,
  `ip_addresses` varchar(45) NOT NULL,
  `checksum_data` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `api_logs`
--

CREATE TABLE `api_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `merchant_id` int(11) DEFAULT 0 COMMENT 'merchant_information table id',
  `user_id` int(11) DEFAULT 0 COMMENT 'logined user',
  `recipient_id` int(11) NOT NULL DEFAULT 0 COMMENT 'Address user id',
  `order_id` text DEFAULT NULL COMMENT 'Transaction order id',
  `website_id` int(11) NOT NULL DEFAULT 0,
  `api` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `assets_images`
--

CREATE TABLE `assets_images` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `media_id` int(11) DEFAULT 0,
  `type` tinyint(4) DEFAULT NULL COMMENT '25 logo , 26 google play, 27 apple store, 28 plan_1 , 29 plan_2',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `assign_user_coupon`
--

CREATE TABLE `assign_user_coupon` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `coupon_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `bio_auth_management`
--

CREATE TABLE `bio_auth_management` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `mobile_number` bigint(20) NOT NULL,
  `status` varchar(191) NOT NULL COMMENT '0 Pending , 1 Approved , 2 Declined ',
  `validity` datetime DEFAULT NULL COMMENT 'Expiry time of Request to approve the transaction  (60 seconds )',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `business`
--

CREATE TABLE `business` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(191) NOT NULL,
  `link` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `category_questions`
--

CREATE TABLE `category_questions` (
  `id` char(36) NOT NULL,
  `category_name` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `question_type` int(11) DEFAULT 0,
  `sort_order` int(11) DEFAULT 1,
  `show_header` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `company`
--

CREATE TABLE `company` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(191) NOT NULL,
  `link` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `company_size`
--

CREATE TABLE `company_size` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `size` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `company_status`
--

CREATE TABLE `company_status` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `status` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ConcertCards`
--

CREATE TABLE `ConcertCards` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `media_id` int(11) DEFAULT 0,
  `orderNo` bigint(20) NOT NULL,
  `title` varchar(191) NOT NULL,
  `launch` varchar(191) NOT NULL,
  `desc` longtext NOT NULL,
  `image` varchar(191) NOT NULL,
  `shortimage` varchar(191) NOT NULL,
  `top_image` varchar(191) DEFAULT NULL,
  `shortimage_id` int(11) DEFAULT NULL,
  `top_image_id` int(11) DEFAULT NULL,
  `image_id` int(11) DEFAULT NULL,
  `short_desc` mediumtext NOT NULL,
  `page` varchar(191) NOT NULL,
  `date` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `show_topImage` varchar(191) DEFAULT NULL,
  `uuid` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `countries`
--

CREATE TABLE `countries` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `country` varchar(191) NOT NULL,
  `code` varchar(191) NOT NULL,
  `country_code` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `country_code`
--

CREATE TABLE `country_code` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `country` varchar(191) NOT NULL,
  `code` varchar(191) NOT NULL,
  `country_code` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `device_infos`
--

CREATE TABLE `device_infos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `platform` varchar(191) DEFAULT NULL,
  `device_name` varchar(191) DEFAULT NULL,
  `os` varchar(191) DEFAULT NULL,
  `os_version` varchar(191) DEFAULT NULL,
  `device_arch` varchar(191) DEFAULT NULL,
  `app_version` varchar(191) DEFAULT NULL,
  `ip_address` varchar(191) DEFAULT NULL,
  `country_name` varchar(191) DEFAULT NULL,
  `token_id` int(11) DEFAULT NULL,
  `platform_version` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `doc_type_master`
--

CREATE TABLE `doc_type_master` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `type_name` varchar(191) DEFAULT NULL,
  `isEnabled` smallint(6) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `download_plugins`
--

CREATE TABLE `download_plugins` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `email` varchar(191) DEFAULT NULL,
  `time` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `emails_types_variables`
--

CREATE TABLE `emails_types_variables` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `type_id` varchar(191) DEFAULT NULL,
  `variables` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `email_group_categories`
--

CREATE TABLE `email_group_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `email_logs`
--

CREATE TABLE `email_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `priority` int(11) NOT NULL COMMENT '1=Normal, 2=Urgent, 3=Batch',
  `status` int(11) NOT NULL DEFAULT 0 COMMENT '0=Pending, 1=Success, 2=Failed',
  `receiver_id` char(36) DEFAULT NULL COMMENT '(DC2Type:guid)',
  `sender_id` char(36) DEFAULT NULL COMMENT '(DC2Type:guid)',
  `receiver_email` varchar(191) NOT NULL,
  `read_status` tinyint(1) DEFAULT 0,
  `email_type` int(11) NOT NULL,
  `subject` varchar(191) NOT NULL,
  `content` longtext NOT NULL,
  `sent_at` varchar(191) DEFAULT NULL,
  `message` longtext DEFAULT NULL,
  `sent_via` varchar(191) DEFAULT NULL,
  `is_delete` tinyint(1) NOT NULL DEFAULT 0,
  `mail_type` varchar(191) DEFAULT NULL,
  `entity_id` char(36) DEFAULT NULL,
  `section_type` varchar(191) DEFAULT NULL,
  `email_body` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`email_body`)),
  `additional_info` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `email_section`
--

CREATE TABLE `email_section` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `type_id` varchar(191) DEFAULT NULL,
  `is_enable` tinyint(4) NOT NULL DEFAULT 1 COMMENT '-1=Required, 0=Disable, 1=Enable',
  `email_body` longtext NOT NULL,
  `emails_subject` varchar(191) NOT NULL,
  `priority` int(11) NOT NULL COMMENT '1=Normal, 2=Urgent, 3=Batch',
  `hidden_preheader` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `email_types`
--

CREATE TABLE `email_types` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_id` int(11) NOT NULL,
  `types` varchar(191) NOT NULL,
  `description` text DEFAULT NULL,
  `section_type` int(11) DEFAULT NULL COMMENT '0->Email,1->SMS',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `type_key` varchar(191) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `events`
--

CREATE TABLE `events` (
  `id` char(36) NOT NULL,
  `user_id` varchar(191) DEFAULT NULL,
  `is_favourite` int(11) DEFAULT 0,
  `event_type` int(11) DEFAULT 0,
  `title` varchar(191) DEFAULT NULL,
  `msg` varchar(191) DEFAULT NULL,
  `present` varchar(191) DEFAULT NULL,
  `wish` varchar(191) DEFAULT NULL,
  `dateTime` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `event_reminder`
--

CREATE TABLE `event_reminder` (
  `id` char(36) NOT NULL,
  `user_id` int(11) NOT NULL,
  `friends_id` longtext DEFAULT NULL,
  `event_id` char(36) NOT NULL,
  `is_reminder` tinyint(1) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `fresh_sales_integration`
--

CREATE TABLE `fresh_sales_integration` (
  `id` char(36) NOT NULL,
  `user_id` char(36) NOT NULL,
  `fresh_sales_id` varchar(191) NOT NULL,
  `account_type` varchar(191) DEFAULT NULL COMMENT 'merchant,user',
  `email` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `individual`
--

CREATE TABLE `individual` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(191) NOT NULL,
  `link` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `industry_sector`
--

CREATE TABLE `industry_sector` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `industry_sub_sector`
--

CREATE TABLE `industry_sub_sector` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `media_id` int(11) DEFAULT NULL,
  `img_url` text DEFAULT NULL,
  `is_fav` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `invited_friends`
--

CREATE TABLE `invited_friends` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `country_code` varchar(191) NOT NULL,
  `mobile_no` bigint(20) NOT NULL,
  `reffered_by` int(11) NOT NULL,
  `status` smallint(6) DEFAULT 0,
  `user_id` int(11) NOT NULL COMMENT 'user_information table id',
  `created_date` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `kyc_docs`
--

CREATE TABLE `kyc_docs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `doc` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `logs`
--

CREATE TABLE `logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `file_name` varchar(191) NOT NULL,
  `status` int(11) NOT NULL COMMENT '0 disable , 1 enable',
  `level` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `master_industry_sector`
--

CREATE TABLE `master_industry_sector` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `sector_name` varchar(191) NOT NULL,
  `status` smallint(6) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `master_industry_subsector`
--

CREATE TABLE `master_industry_subsector` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `subsector_name` varchar(191) NOT NULL,
  `status` smallint(6) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `media`
--

CREATE TABLE `media` (
  `id` int(10) UNSIGNED NOT NULL,
  `disk` varchar(32) NOT NULL,
  `directory` varchar(191) NOT NULL,
  `filename` varchar(191) NOT NULL,
  `extension` varchar(32) NOT NULL,
  `mime_type` varchar(128) NOT NULL,
  `aggregate_type` varchar(32) NOT NULL,
  `size` int(10) UNSIGNED NOT NULL,
  `variant_name` varchar(255) DEFAULT NULL,
  `original_media_id` int(10) UNSIGNED DEFAULT NULL,
  `uuid` text DEFAULT NULL,
  `original_filename` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `mediables`
--

CREATE TABLE `mediables` (
  `media_id` int(10) UNSIGNED NOT NULL,
  `mediable_type` varchar(191) NOT NULL,
  `mediable_id` int(10) UNSIGNED NOT NULL,
  `tag` varchar(191) NOT NULL,
  `order` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `merchant_api_hash_key`
--

CREATE TABLE `merchant_api_hash_key` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `merchant_id` int(11) NOT NULL COMMENT 'merchant_information table id',
  `public_hash_key` varchar(191) DEFAULT NULL,
  `private_hash_key` varchar(191) DEFAULT NULL,
  `isEnabled` smallint(6) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `merchant_coupons`
--

CREATE TABLE `merchant_coupons` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `merchant_id` int(11) NOT NULL,
  `site_id` int(11) NOT NULL,
  `coupon_code` varchar(191) NOT NULL,
  `description` text DEFAULT NULL,
  `expiry_date` varchar(191) DEFAULT NULL,
  `limit` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `merchant_information`
--

CREATE TABLE `merchant_information` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `merchant_uuid` char(36) DEFAULT NULL,
  `firstname` varchar(191) NOT NULL,
  `lastname` varchar(191) NOT NULL,
  `phone_number` varchar(191) DEFAULT NULL,
  `job_title` varchar(191) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `company_size` bigint(20) DEFAULT NULL,
  `industry_sector` bigint(20) DEFAULT NULL,
  `industry_subsector` bigint(20) DEFAULT NULL,
  `company_registration` varchar(191) DEFAULT NULL,
  `reseller` varchar(191) DEFAULT '0',
  `business_name` varchar(191) DEFAULT NULL,
  `company_status` bigint(20) DEFAULT NULL,
  `email_id` varchar(191) DEFAULT NULL,
  `website` varchar(191) DEFAULT NULL,
  `is_enable` smallint(6) DEFAULT 0,
  `isVerified` smallint(6) DEFAULT 0,
  `user_id` int(11) DEFAULT 0 COMMENT 'users table id',
  `password_for_admin` varchar(191) DEFAULT NULL,
  `address_line2` varchar(191) DEFAULT NULL,
  `post_code` varchar(191) DEFAULT NULL,
  `house_number` varchar(191) DEFAULT NULL,
  `city` varchar(191) DEFAULT NULL,
  `state` varchar(191) DEFAULT NULL,
  `country` int(11) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `merchant_integration_token`
--

CREATE TABLE `merchant_integration_token` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `merchant_id` int(11) DEFAULT NULL COMMENT 'merchant_information table id',
  `token_type` int(11) NOT NULL,
  `token_name` varchar(191) NOT NULL,
  `token` varchar(191) NOT NULL,
  `status` varchar(191) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `merchant_kyc_docs`
--

CREATE TABLE `merchant_kyc_docs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `merchant_id` int(11) DEFAULT NULL COMMENT 'merchant_information table id',
  `doc_type_id` int(11) DEFAULT NULL,
  `media_id` int(11) DEFAULT 0,
  `file_name` varchar(191) NOT NULL,
  `doc_img_path` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `merchant_offers`
--

CREATE TABLE `merchant_offers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(191) DEFAULT NULL,
  `merchant_id` varchar(191) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `offer_url` varchar(191) DEFAULT NULL,
  `media_id` int(11) DEFAULT NULL,
  `offer_img_link` text DEFAULT NULL,
  `offer_color` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `merchant_password_reset_token`
--

CREATE TABLE `merchant_password_reset_token` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `merchant_id` int(11) NOT NULL,
  `token` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `merchant_payment_details`
--

CREATE TABLE `merchant_payment_details` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `package_subscription_id` int(11) NOT NULL,
  `status` smallint(6) DEFAULT 0,
  `transaction_id` int(11) NOT NULL,
  `name` varchar(191) DEFAULT NULL,
  `mobile_no` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `merchant_websites`
--

CREATE TABLE `merchant_websites` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(11) NOT NULL,
  `website` varchar(191) NOT NULL,
  `media_id` int(11) DEFAULT 0,
  `media_url` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `partner_id` varchar(191) DEFAULT NULL,
  `background_media_id` int(11) DEFAULT NULL,
  `background_img_url` text DEFAULT NULL,
  `website_name` varchar(191) DEFAULT NULL,
  `industry_subsector` int(11) DEFAULT NULL,
  `website_description` varchar(191) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `merchat_contact_details`
--

CREATE TABLE `merchat_contact_details` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `merchant_id` int(11) DEFAULT NULL COMMENT 'merchant_information table id',
  `name` varchar(191) DEFAULT NULL,
  `designation` varchar(191) DEFAULT NULL,
  `department` varchar(191) DEFAULT NULL,
  `phone_no` varchar(191) DEFAULT NULL,
  `mobile_no` varchar(191) DEFAULT NULL,
  `isEnabled` smallint(6) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(191) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `navbar_link`
--

CREATE TABLE `navbar_link` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(191) NOT NULL,
  `link` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notification_group_categories`
--

CREATE TABLE `notification_group_categories` (
  `id` char(36) NOT NULL,
  `category` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notification_jobs`
--

CREATE TABLE `notification_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `token` longtext NOT NULL DEFAULT '',
  `status` int(11) NOT NULL DEFAULT 0 COMMENT '0 = pending , 1 = sent , 2 = failed',
  `device_type` int(11) NOT NULL DEFAULT 0,
  `data_msg` text DEFAULT NULL,
  `noti_msg` text DEFAULT NULL,
  `birthday_id` int(11) NOT NULL DEFAULT 0,
  `sent_at` datetime DEFAULT NULL,
  `dob` varchar(191) DEFAULT NULL,
  `receiver_id` bigint(20) UNSIGNED DEFAULT NULL,
  `receiver_device_info` longtext DEFAULT NULL,
  `sender_id` varchar(191) DEFAULT NULL,
  `count` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notification_logs`
--

CREATE TABLE `notification_logs` (
  `id` char(36) NOT NULL,
  `receiver_id` int(11) DEFAULT NULL,
  `receiver_name` varchar(191) DEFAULT NULL,
  `receiver_phone` varchar(191) DEFAULT NULL,
  `message` longtext DEFAULT NULL,
  `sent_at` varchar(191) DEFAULT NULL,
  `status` int(11) NOT NULL DEFAULT 0 COMMENT '0=Pending, 1=Success, 2=Failed',
  `device_info` longtext DEFAULT NULL,
  `logs_response` longtext DEFAULT NULL,
  `receive_status` int(11) NOT NULL DEFAULT 0 COMMENT '0=Pending, 1=Show',
  `fcm_token` text DEFAULT NULL,
  `sender_id` varchar(191) DEFAULT NULL,
  `sender_name` varchar(191) DEFAULT NULL,
  `sender_phone` varchar(191) DEFAULT NULL,
  `notification_type` int(11) DEFAULT NULL COMMENT '1=admin_type,2=integration_type,3=first_user_type,4=event_type',
  `parent_id` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notification_templates`
--

CREATE TABLE `notification_templates` (
  `id` char(36) NOT NULL,
  `type_id` char(36) DEFAULT NULL,
  `is_enable` tinyint(4) NOT NULL DEFAULT 1 COMMENT '-1=Required, 0=Disable, 1=Enable',
  `body` longtext NOT NULL,
  `subject` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notification_types`
--

CREATE TABLE `notification_types` (
  `id` char(36) NOT NULL,
  `category_id` char(36) NOT NULL,
  `type` int(11) NOT NULL COMMENT 'Read from constants',
  `type_name` varchar(191) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notification_types_variable`
--

CREATE TABLE `notification_types_variable` (
  `id` char(36) NOT NULL,
  `type_id` char(36) DEFAULT NULL,
  `variable` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `oauth_access_tokens`
--

CREATE TABLE `oauth_access_tokens` (
  `id` varchar(100) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `client_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) DEFAULT NULL,
  `scopes` text DEFAULT NULL,
  `revoked` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `expires_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `oauth_auth_codes`
--

CREATE TABLE `oauth_auth_codes` (
  `id` varchar(100) NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `client_id` bigint(20) UNSIGNED NOT NULL,
  `scopes` text DEFAULT NULL,
  `revoked` tinyint(1) NOT NULL,
  `expires_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `oauth_clients`
--

CREATE TABLE `oauth_clients` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(191) NOT NULL,
  `secret` varchar(100) DEFAULT NULL,
  `provider` varchar(191) DEFAULT NULL,
  `redirect` text NOT NULL,
  `personal_access_client` tinyint(1) NOT NULL,
  `password_client` tinyint(1) NOT NULL,
  `revoked` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `oauth_personal_access_clients`
--

CREATE TABLE `oauth_personal_access_clients` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `client_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `oauth_refresh_tokens`
--

CREATE TABLE `oauth_refresh_tokens` (
  `id` varchar(100) NOT NULL,
  `access_token_id` varchar(100) NOT NULL,
  `revoked` tinyint(1) NOT NULL,
  `expires_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `otp_management`
--

CREATE TABLE `otp_management` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `country_code` varchar(191) NOT NULL,
  `mobile_number` varchar(191) NOT NULL,
  `otp` varchar(191) NOT NULL,
  `count` int(11) DEFAULT 0,
  `resend_expire_time` datetime DEFAULT NULL COMMENT 'use resend otp again',
  `validity` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `our_partners`
--

CREATE TABLE `our_partners` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `media_id` int(11) DEFAULT NULL,
  `partner_image` varchar(191) DEFAULT NULL,
  `title` varchar(191) DEFAULT NULL,
  `link` varchar(191) DEFAULT NULL,
  `uuid` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `package_subscription`
--

CREATE TABLE `package_subscription` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `merchant_id` int(11) DEFAULT NULL COMMENT 'merchant_information table id',
  `package_id` int(11) DEFAULT NULL,
  `api_hit_tracks` int(11) NOT NULL,
  `status` int(11) NOT NULL DEFAULT 0,
  `subscription_date` timestamp NULL DEFAULT NULL,
  `subscription_last_date` timestamp NULL DEFAULT current_timestamp(),
  `amount` varchar(191) NOT NULL,
  `isActive` smallint(6) DEFAULT 0,
  `order_id` int(11) NOT NULL,
  `stripe_token` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `package_table`
--

CREATE TABLE `package_table` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `package_title` text NOT NULL,
  `package_desc` text NOT NULL,
  `amount` int(11) NOT NULL,
  `validity` enum('monthly','yearly','halfyearly') DEFAULT NULL,
  `api_hit_count` bigint(20) NOT NULL,
  `is_delete` smallint(6) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(191) NOT NULL,
  `token` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `plugin_set_signup_passwords`
--

CREATE TABLE `plugin_set_signup_passwords` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `mobile` varchar(191) DEFAULT NULL,
  `cc` varchar(191) DEFAULT NULL,
  `token` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `question_answers`
--

CREATE TABLE `question_answers` (
  `id` char(36) NOT NULL,
  `question` longtext DEFAULT NULL,
  `category_question_id` char(36) DEFAULT NULL,
  `answer` longtext DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `sort_order` int(11) DEFAULT 1,
  `show_question` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `reference_table`
--

CREATE TABLE `reference_table` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(11) NOT NULL COMMENT 'user_information table id',
  `reference_id` int(11) DEFAULT NULL,
  `status` smallint(6) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `registration_logs`
--

CREATE TABLE `registration_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(11) DEFAULT NULL COMMENT 'user_information table id',
  `source` int(11) NOT NULL COMMENT 'Read from Constants',
  `merchant_id` int(11) DEFAULT 0 COMMENT 'merchant_information table id',
  `domain` varchar(191) DEFAULT NULL,
  `ip_address` text NOT NULL,
  `device` text NOT NULL,
  `referral_code` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `reminder_logs`
--

CREATE TABLE `reminder_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(11) DEFAULT 0,
  `type` tinyint(4) DEFAULT 1 COMMENT '1 sms , 2 email',
  `status` tinyint(4) NOT NULL DEFAULT 0 COMMENT '0 Pending , 1 Processing , 2 sent , 3 Failed',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `retailer_galleries`
--

CREATE TABLE `retailer_galleries` (
  `id` char(36) NOT NULL,
  `retailer_id` int(11) DEFAULT NULL,
  `media_id` int(11) DEFAULT 0,
  `media_url` text DEFAULT NULL,
  `discription` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(191) NOT NULL,
  `user_id` int(10) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` text NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `setting`
--

CREATE TABLE `setting` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `key` varchar(191) NOT NULL,
  `title` text NOT NULL,
  `value` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `shipping_addresses`
--

CREATE TABLE `shipping_addresses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `shipping_first_name` varchar(191) DEFAULT NULL,
  `shipping_last_name` varchar(191) DEFAULT NULL,
  `shipping_company` varchar(191) DEFAULT NULL,
  `shipping_address_1` varchar(191) DEFAULT NULL,
  `shipping_city` varchar(191) DEFAULT NULL,
  `shipping_state` varchar(191) DEFAULT NULL,
  `shipping_country` int(11) DEFAULT 0,
  `shipping_postcode` varchar(191) DEFAULT NULL,
  `house_number` varchar(191) DEFAULT NULL,
  `merchant_id` int(11) DEFAULT 0 COMMENT 'merchant_information table id',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `signup_logs`
--

CREATE TABLE `signup_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(11) DEFAULT 0,
  `domain` varchar(191) DEFAULT NULL,
  `type` smallint(6) DEFAULT 0 COMMENT '1 signup(withPassword)  , 2 shipping page((withoutPassword))',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_contact_info`
--

CREATE TABLE `tbl_contact_info` (
  `id` char(36) NOT NULL COMMENT '(DC2Type:guid)',
  `name` varchar(191) NOT NULL,
  `email` varchar(191) NOT NULL,
  `subject` varchar(191) NOT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_event_friends`
--

CREATE TABLE `tbl_event_friends` (
  `id` char(36) NOT NULL,
  `reffered_id` varchar(191) DEFAULT NULL,
  `friend_id` varchar(191) DEFAULT NULL,
  `event_id` varchar(191) DEFAULT NULL,
  `is_favourite` tinyint(1) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_fcm_users`
--

CREATE TABLE `tbl_fcm_users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `userId` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `deviceType` int(11) NOT NULL COMMENT '0=Android,1= IOS',
  `updatedTime` int(11) DEFAULT 0,
  `uuId` text NOT NULL,
  `fcmToken` text NOT NULL,
  `imeiNo` text NOT NULL,
  `deviceMake` text DEFAULT NULL,
  `deviceModel` text DEFAULT NULL,
  `deviceDetails` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_friends`
--

CREATE TABLE `tbl_friends` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nick_name` varchar(191) DEFAULT NULL,
  `reffered_id` int(11) NOT NULL,
  `friends_id` int(11) NOT NULL,
  `birthday_flag_cron` int(11) NOT NULL,
  `isEnabled` smallint(6) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `is_favourite` tinyint(1) DEFAULT 0,
  `is_block` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_gocardless_customer`
--

CREATE TABLE `tbl_gocardless_customer` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `email` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_integrated_user_address`
--

CREATE TABLE `tbl_integrated_user_address` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `address1` longtext NOT NULL,
  `address2` longtext NOT NULL,
  `city` varchar(191) NOT NULL,
  `country` varchar(191) NOT NULL,
  `zipcode` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_partners`
--

CREATE TABLE `tbl_partners` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `link` varchar(191) NOT NULL,
  `logo` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_profile_picture`
--

CREATE TABLE `tbl_profile_picture` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(11) NOT NULL COMMENT 'user_information table id',
  `profile_pic_name` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_randomSenderToken`
--

CREATE TABLE `tbl_randomSenderToken` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `sender_id` int(11) NOT NULL,
  `random_token` int(11) NOT NULL,
  `expiry_date` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_sentMail`
--

CREATE TABLE `tbl_sentMail` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `post_type` int(11) NOT NULL,
  `subject` varchar(191) NOT NULL,
  `message` text NOT NULL,
  `image_name` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_websites_offer`
--

CREATE TABLE `tbl_websites_offer` (
  `id` char(36) NOT NULL,
  `merchant_id` varchar(191) NOT NULL,
  `merchant_website_id` varchar(191) NOT NULL,
  `merchant_offer_id` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `time_zone_master`
--

CREATE TABLE `time_zone_master` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `zone_code` varchar(191) NOT NULL,
  `time_zone_desc` varchar(191) NOT NULL,
  `hours_behind_gmt` varchar(191) NOT NULL,
  `isEnabled` smallint(6) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `transaction_histories`
--

CREATE TABLE `transaction_histories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `transaction_id` int(11) DEFAULT 0,
  `website_url` varchar(191) DEFAULT '',
  `website_logo` varchar(191) DEFAULT '',
  `friend_name` varchar(191) DEFAULT '',
  `business_name` text DEFAULT '',
  `user_id` int(11) DEFAULT 0,
  `status` smallint(6) DEFAULT 0 COMMENT '0 pending , 1 invalid , 3 expired , 4 authenticated , 5 cancelled , 6 completed',
  `auth_mode` smallint(6) DEFAULT 0 COMMENT '1 => OTP  , 2 => BIO',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `merchant_name` varchar(191) DEFAULT '',
  `otp` varchar(191) DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `unallocated_mobile_numbers`
--

CREATE TABLE `unallocated_mobile_numbers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `mobile_no_id` int(11) DEFAULT NULL,
  `status` smallint(6) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_uuid` char(36) DEFAULT NULL,
  `info_id` bigint(20) DEFAULT NULL COMMENT 'User infomation table id',
  `info_id_uuid` char(36) DEFAULT NULL,
  `merchant_info_id` bigint(20) DEFAULT NULL COMMENT 'merchant information table id',
  `merchant_info_id_uuid` char(36) DEFAULT NULL,
  `name` varchar(191) DEFAULT NULL,
  `email` varchar(191) DEFAULT NULL,
  `password` varchar(191) DEFAULT NULL,
  `country_code` int(11) DEFAULT NULL,
  `phone` varchar(191) DEFAULT NULL,
  `type` varchar(191) DEFAULT '1' COMMENT '1 with password , 2 without password',
  `account_type` varchar(191) DEFAULT '4' COMMENT '1 admin , 2 merchant , 3 pre-register user , 4 register user',
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `onboarding_complete` tinyint(4) NOT NULL DEFAULT 0 COMMENT '0=Un-Complete, 1=Complete',
  `auth_mode` smallint(6) DEFAULT 1 COMMENT '1 => OTP  , 2 => BIO',
  `sync_contacts` varchar(191) DEFAULT NULL,
  `google_token` text DEFAULT NULL,
  `facebook_token` text DEFAULT NULL,
  `iphone_token` text DEFAULT NULL,
  `google_social_email` varchar(191) DEFAULT NULL,
  `facebook_social_email` varchar(191) DEFAULT NULL,
  `iphone_social_email` varchar(191) DEFAULT NULL,
  `google_social_name` varchar(191) DEFAULT NULL,
  `facebook_social_name` varchar(191) DEFAULT NULL,
  `iphone_social_name` varchar(191) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users_logs`
--

CREATE TABLE `users_logs` (
  `id` char(36) NOT NULL,
  `user_id` varchar(191) DEFAULT NULL,
  `logs` longtext DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users_retailers`
--

CREATE TABLE `users_retailers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` varchar(191) DEFAULT NULL,
  `retailer_id` varchar(191) DEFAULT NULL,
  `retailer_favourite` tinyint(1) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_activities`
--

CREATE TABLE `user_activities` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(11) NOT NULL COMMENT 'user_information table id',
  `msg_title` varchar(191) DEFAULT NULL,
  `msg_description` text DEFAULT NULL,
  `is_enable` enum('1','0') DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_addresses`
--

CREATE TABLE `user_addresses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0 COMMENT 'user_information table id',
  `address1` longtext DEFAULT NULL,
  `address2` longtext DEFAULT NULL,
  `city_name` varchar(191) DEFAULT NULL,
  `region_name` varchar(191) DEFAULT NULL,
  `country_name` int(11) NOT NULL DEFAULT 0,
  `zipcode` varchar(191) DEFAULT NULL,
  `latitude` varchar(191) DEFAULT NULL,
  `longitude` varchar(191) DEFAULT NULL,
  `address_type_id` int(11) DEFAULT NULL,
  `isPrimary` tinyint(4) DEFAULT NULL,
  `house_flat_number` varchar(191) DEFAULT NULL,
  `isEnabled` int(11) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_feedback`
--

CREATE TABLE `user_feedback` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` varchar(191) DEFAULT NULL,
  `feedback` longtext DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `point` varchar(191) DEFAULT NULL,
  `category_type` varchar(191) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_guide_log`
--

CREATE TABLE `user_guide_log` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` char(36) DEFAULT NULL,
  `guide_type` int(11) DEFAULT NULL COMMENT '1=>invite,2=>share,3=>favorite,4=>block',
  `guide_date` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_information`
--

CREATE TABLE `user_information` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_uuid` char(36) DEFAULT NULL,
  `media_id` int(11) DEFAULT NULL,
  `last_login` datetime DEFAULT NULL,
  `reminder_process` int(11) DEFAULT 0 COMMENT '0 pending , 1 process',
  `reminder_count` int(11) DEFAULT 0 COMMENT 'Download app reminder count',
  `user_id` int(11) DEFAULT 0 COMMENT 'users table id',
  `dust_id` varchar(191) DEFAULT NULL,
  `first_name` varchar(191) DEFAULT NULL,
  `middle_name` varchar(191) DEFAULT NULL,
  `last_name` varchar(191) DEFAULT NULL,
  `email_id` varchar(191) DEFAULT NULL,
  `date_of_birth` datetime DEFAULT NULL,
  `gender` varchar(191) DEFAULT NULL,
  `profile_pic_name` varchar(191) NOT NULL DEFAULT 'default-user.png',
  `profile_thumbnail` text DEFAULT NULL,
  `isEnabled` smallint(6) DEFAULT 0,
  `is_active` int(11) NOT NULL DEFAULT 1,
  `notification_pref` int(11) NOT NULL DEFAULT 1,
  `is_verified` int(11) DEFAULT 0,
  `time_zone_id` int(11) DEFAULT NULL,
  `birthday_flag` int(11) NOT NULL DEFAULT 0,
  `birthday_flag_cron` int(11) NOT NULL DEFAULT 0,
  `flagUpdateDate` datetime NOT NULL DEFAULT current_timestamp(),
  `uuid` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `profile_color` varchar(191) DEFAULT NULL,
  `sms_notification_pref` tinyint(1) DEFAULT 0,
  `email_notification_pref` tinyint(1) DEFAULT 0,
  `complete_profile` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_mobile_numbers`
--

CREATE TABLE `user_mobile_numbers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT 0 COMMENT 'user_information table id',
  `country_code` int(11) NOT NULL,
  `mobile_no` varchar(191) NOT NULL,
  `isPrimary` int(11) DEFAULT 0,
  `isPrivate` int(11) DEFAULT 0,
  `isEnabled` int(11) DEFAULT 0,
  `flag` int(11) DEFAULT 0,
  `auth_type` int(11) DEFAULT 1 COMMENT '1 otp auth , 2 bio auth',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `number_type` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `walkthrough`
--

CREATE TABLE `walkthrough` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(191) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `color` varchar(191) DEFAULT NULL,
  `media_id` int(11) DEFAULT NULL,
  `banner_img_url` text DEFAULT NULL,
  `sort_order` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `address_type`
--
ALTER TABLE `address_type`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `analytics`
--
ALTER TABLE `analytics`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `analytics_events`
--
ALTER TABLE `analytics_events`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `announcements`
--
ALTER TABLE `announcements`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `api_hit_request`
--
ALTER TABLE `api_hit_request`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `api_hit_tracks`
--
ALTER TABLE `api_hit_tracks`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `api_logs`
--
ALTER TABLE `api_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `assets_images`
--
ALTER TABLE `assets_images`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `assign_user_coupon`
--
ALTER TABLE `assign_user_coupon`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bio_auth_management`
--
ALTER TABLE `bio_auth_management`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `business`
--
ALTER TABLE `business`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `category_questions`
--
ALTER TABLE `category_questions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `company`
--
ALTER TABLE `company`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `company_size`
--
ALTER TABLE `company_size`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `company_status`
--
ALTER TABLE `company_status`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ConcertCards`
--
ALTER TABLE `ConcertCards`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `countries`
--
ALTER TABLE `countries`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `country_code`
--
ALTER TABLE `country_code`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `device_infos`
--
ALTER TABLE `device_infos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `device_infos_user_id_index` (`user_id`);

--
-- Indexes for table `doc_type_master`
--
ALTER TABLE `doc_type_master`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `download_plugins`
--
ALTER TABLE `download_plugins`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `emails_types_variables`
--
ALTER TABLE `emails_types_variables`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `email_group_categories`
--
ALTER TABLE `email_group_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `email_logs`
--
ALTER TABLE `email_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `email_section`
--
ALTER TABLE `email_section`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `email_types`
--
ALTER TABLE `email_types`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `events`
--
ALTER TABLE `events`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `event_reminder`
--
ALTER TABLE `event_reminder`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `fresh_sales_integration`
--
ALTER TABLE `fresh_sales_integration`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `individual`
--
ALTER TABLE `individual`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `industry_sector`
--
ALTER TABLE `industry_sector`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `industry_sub_sector`
--
ALTER TABLE `industry_sub_sector`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `invited_friends`
--
ALTER TABLE `invited_friends`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `kyc_docs`
--
ALTER TABLE `kyc_docs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `logs`
--
ALTER TABLE `logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `master_industry_sector`
--
ALTER TABLE `master_industry_sector`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `master_industry_subsector`
--
ALTER TABLE `master_industry_subsector`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `media`
--
ALTER TABLE `media`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `media_disk_directory_filename_extension_unique` (`disk`,`directory`,`filename`,`extension`),
  ADD KEY `media_aggregate_type_index` (`aggregate_type`),
  ADD KEY `original_media_id` (`original_media_id`);

--
-- Indexes for table `mediables`
--
ALTER TABLE `mediables`
  ADD PRIMARY KEY (`media_id`,`mediable_type`,`mediable_id`,`tag`),
  ADD KEY `mediables_mediable_id_mediable_type_index` (`mediable_id`,`mediable_type`),
  ADD KEY `mediables_tag_index` (`tag`),
  ADD KEY `mediables_order_index` (`order`);

--
-- Indexes for table `merchant_api_hash_key`
--
ALTER TABLE `merchant_api_hash_key`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `merchant_coupons`
--
ALTER TABLE `merchant_coupons`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `merchant_information`
--
ALTER TABLE `merchant_information`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `merchant_information_email_id_unique` (`email_id`);

--
-- Indexes for table `merchant_integration_token`
--
ALTER TABLE `merchant_integration_token`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `merchant_kyc_docs`
--
ALTER TABLE `merchant_kyc_docs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `merchant_offers`
--
ALTER TABLE `merchant_offers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `merchant_password_reset_token`
--
ALTER TABLE `merchant_password_reset_token`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `merchant_payment_details`
--
ALTER TABLE `merchant_payment_details`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `merchant_websites`
--
ALTER TABLE `merchant_websites`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `merchat_contact_details`
--
ALTER TABLE `merchat_contact_details`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `navbar_link`
--
ALTER TABLE `navbar_link`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notification_group_categories`
--
ALTER TABLE `notification_group_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notification_jobs`
--
ALTER TABLE `notification_jobs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notification_logs`
--
ALTER TABLE `notification_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notification_templates`
--
ALTER TABLE `notification_templates`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notification_types`
--
ALTER TABLE `notification_types`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notification_types_variable`
--
ALTER TABLE `notification_types_variable`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `oauth_access_tokens`
--
ALTER TABLE `oauth_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `oauth_access_tokens_user_id_index` (`user_id`);

--
-- Indexes for table `oauth_auth_codes`
--
ALTER TABLE `oauth_auth_codes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `oauth_auth_codes_user_id_index` (`user_id`);

--
-- Indexes for table `oauth_clients`
--
ALTER TABLE `oauth_clients`
  ADD PRIMARY KEY (`id`),
  ADD KEY `oauth_clients_user_id_index` (`user_id`);

--
-- Indexes for table `oauth_personal_access_clients`
--
ALTER TABLE `oauth_personal_access_clients`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `oauth_refresh_tokens`
--
ALTER TABLE `oauth_refresh_tokens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `oauth_refresh_tokens_access_token_id_index` (`access_token_id`);

--
-- Indexes for table `otp_management`
--
ALTER TABLE `otp_management`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `our_partners`
--
ALTER TABLE `our_partners`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `package_subscription`
--
ALTER TABLE `package_subscription`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `package_table`
--
ALTER TABLE `package_table`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Indexes for table `plugin_set_signup_passwords`
--
ALTER TABLE `plugin_set_signup_passwords`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `question_answers`
--
ALTER TABLE `question_answers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `reference_table`
--
ALTER TABLE `reference_table`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `registration_logs`
--
ALTER TABLE `registration_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `reminder_logs`
--
ALTER TABLE `reminder_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `retailer_galleries`
--
ALTER TABLE `retailer_galleries`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD UNIQUE KEY `sessions_id_unique` (`id`);

--
-- Indexes for table `setting`
--
ALTER TABLE `setting`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `shipping_addresses`
--
ALTER TABLE `shipping_addresses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `signup_logs`
--
ALTER TABLE `signup_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_contact_info`
--
ALTER TABLE `tbl_contact_info`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_event_friends`
--
ALTER TABLE `tbl_event_friends`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_fcm_users`
--
ALTER TABLE `tbl_fcm_users`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tbl_fcm_users_userid_foreign` (`userId`);

--
-- Indexes for table `tbl_friends`
--
ALTER TABLE `tbl_friends`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_gocardless_customer`
--
ALTER TABLE `tbl_gocardless_customer`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_integrated_user_address`
--
ALTER TABLE `tbl_integrated_user_address`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_partners`
--
ALTER TABLE `tbl_partners`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_profile_picture`
--
ALTER TABLE `tbl_profile_picture`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_randomSenderToken`
--
ALTER TABLE `tbl_randomSenderToken`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_sentMail`
--
ALTER TABLE `tbl_sentMail`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_websites_offer`
--
ALTER TABLE `tbl_websites_offer`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `time_zone_master`
--
ALTER TABLE `time_zone_master`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `transaction_histories`
--
ALTER TABLE `transaction_histories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `unallocated_mobile_numbers`
--
ALTER TABLE `unallocated_mobile_numbers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_phone_unique` (`phone`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `users_logs`
--
ALTER TABLE `users_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users_retailers`
--
ALTER TABLE `users_retailers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user_activities`
--
ALTER TABLE `user_activities`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user_addresses`
--
ALTER TABLE `user_addresses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_addresses_user_id_foreign` (`user_id`);

--
-- Indexes for table `user_feedback`
--
ALTER TABLE `user_feedback`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user_guide_log`
--
ALTER TABLE `user_guide_log`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user_information`
--
ALTER TABLE `user_information`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_information_dust_id_unique` (`dust_id`);

--
-- Indexes for table `user_mobile_numbers`
--
ALTER TABLE `user_mobile_numbers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_mobile_numbers_mobile_no_unique` (`mobile_no`),
  ADD KEY `user_mobile_numbers_user_id_foreign` (`user_id`);

--
-- Indexes for table `walkthrough`
--
ALTER TABLE `walkthrough`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `address_type`
--
ALTER TABLE `address_type`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `analytics`
--
ALTER TABLE `analytics`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `analytics_events`
--
ALTER TABLE `analytics_events`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `announcements`
--
ALTER TABLE `announcements`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `api_hit_request`
--
ALTER TABLE `api_hit_request`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `api_hit_tracks`
--
ALTER TABLE `api_hit_tracks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `api_logs`
--
ALTER TABLE `api_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `assets_images`
--
ALTER TABLE `assets_images`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `assign_user_coupon`
--
ALTER TABLE `assign_user_coupon`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `bio_auth_management`
--
ALTER TABLE `bio_auth_management`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `business`
--
ALTER TABLE `business`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `company`
--
ALTER TABLE `company`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `company_size`
--
ALTER TABLE `company_size`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `company_status`
--
ALTER TABLE `company_status`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ConcertCards`
--
ALTER TABLE `ConcertCards`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `countries`
--
ALTER TABLE `countries`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `country_code`
--
ALTER TABLE `country_code`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `device_infos`
--
ALTER TABLE `device_infos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `doc_type_master`
--
ALTER TABLE `doc_type_master`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `download_plugins`
--
ALTER TABLE `download_plugins`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `emails_types_variables`
--
ALTER TABLE `emails_types_variables`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `email_group_categories`
--
ALTER TABLE `email_group_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `email_logs`
--
ALTER TABLE `email_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `email_section`
--
ALTER TABLE `email_section`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `email_types`
--
ALTER TABLE `email_types`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `individual`
--
ALTER TABLE `individual`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `industry_sector`
--
ALTER TABLE `industry_sector`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `industry_sub_sector`
--
ALTER TABLE `industry_sub_sector`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `invited_friends`
--
ALTER TABLE `invited_friends`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `kyc_docs`
--
ALTER TABLE `kyc_docs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `logs`
--
ALTER TABLE `logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `master_industry_sector`
--
ALTER TABLE `master_industry_sector`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `master_industry_subsector`
--
ALTER TABLE `master_industry_subsector`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `media`
--
ALTER TABLE `media`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `merchant_api_hash_key`
--
ALTER TABLE `merchant_api_hash_key`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `merchant_coupons`
--
ALTER TABLE `merchant_coupons`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `merchant_information`
--
ALTER TABLE `merchant_information`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `merchant_integration_token`
--
ALTER TABLE `merchant_integration_token`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `merchant_kyc_docs`
--
ALTER TABLE `merchant_kyc_docs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `merchant_offers`
--
ALTER TABLE `merchant_offers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `merchant_password_reset_token`
--
ALTER TABLE `merchant_password_reset_token`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `merchant_payment_details`
--
ALTER TABLE `merchant_payment_details`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `merchant_websites`
--
ALTER TABLE `merchant_websites`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `merchat_contact_details`
--
ALTER TABLE `merchat_contact_details`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `navbar_link`
--
ALTER TABLE `navbar_link`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `notification_jobs`
--
ALTER TABLE `notification_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `oauth_clients`
--
ALTER TABLE `oauth_clients`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `oauth_personal_access_clients`
--
ALTER TABLE `oauth_personal_access_clients`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `otp_management`
--
ALTER TABLE `otp_management`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `our_partners`
--
ALTER TABLE `our_partners`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `package_subscription`
--
ALTER TABLE `package_subscription`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `package_table`
--
ALTER TABLE `package_table`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `plugin_set_signup_passwords`
--
ALTER TABLE `plugin_set_signup_passwords`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `reference_table`
--
ALTER TABLE `reference_table`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `registration_logs`
--
ALTER TABLE `registration_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `reminder_logs`
--
ALTER TABLE `reminder_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `setting`
--
ALTER TABLE `setting`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `shipping_addresses`
--
ALTER TABLE `shipping_addresses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `signup_logs`
--
ALTER TABLE `signup_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_fcm_users`
--
ALTER TABLE `tbl_fcm_users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_friends`
--
ALTER TABLE `tbl_friends`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_gocardless_customer`
--
ALTER TABLE `tbl_gocardless_customer`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_integrated_user_address`
--
ALTER TABLE `tbl_integrated_user_address`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_partners`
--
ALTER TABLE `tbl_partners`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_profile_picture`
--
ALTER TABLE `tbl_profile_picture`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_randomSenderToken`
--
ALTER TABLE `tbl_randomSenderToken`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_sentMail`
--
ALTER TABLE `tbl_sentMail`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `time_zone_master`
--
ALTER TABLE `time_zone_master`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `transaction_histories`
--
ALTER TABLE `transaction_histories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `unallocated_mobile_numbers`
--
ALTER TABLE `unallocated_mobile_numbers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users_retailers`
--
ALTER TABLE `users_retailers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_activities`
--
ALTER TABLE `user_activities`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_addresses`
--
ALTER TABLE `user_addresses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_feedback`
--
ALTER TABLE `user_feedback`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_guide_log`
--
ALTER TABLE `user_guide_log`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_information`
--
ALTER TABLE `user_information`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_mobile_numbers`
--
ALTER TABLE `user_mobile_numbers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `walkthrough`
--
ALTER TABLE `walkthrough`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `media`
--
ALTER TABLE `media`
  ADD CONSTRAINT `original_media_id` FOREIGN KEY (`original_media_id`) REFERENCES `media` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `mediables`
--
ALTER TABLE `mediables`
  ADD CONSTRAINT `mediables_media_id_foreign` FOREIGN KEY (`media_id`) REFERENCES `media` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tbl_fcm_users`
--
ALTER TABLE `tbl_fcm_users`
  ADD CONSTRAINT `tbl_fcm_users_userid_foreign` FOREIGN KEY (`userId`) REFERENCES `user_information` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_addresses`
--
ALTER TABLE `user_addresses`
  ADD CONSTRAINT `user_addresses_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `user_information` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_mobile_numbers`
--
ALTER TABLE `user_mobile_numbers`
  ADD CONSTRAINT `user_mobile_numbers_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `user_information` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;