-- phpMyAdmin SQL Dump
-- version 5.0.4
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 11, 2021 at 07:29 AM
-- Server version: 10.4.17-MariaDB
-- PHP Version: 7.4.13

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ecommerce`
--

-- --------------------------------------------------------

--
-- Table structure for table `brands`
--

CREATE TABLE `brands` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `brands`
--

INSERT INTO `brands` (`id`, `name`, `image`, `created_at`, `updated_at`) VALUES
(1, 'Apple', 'brands_Apple_112627238.jpg', '2020-11-01 22:45:13', '2021-01-09 08:39:12'),
(2, 'Canon', 'brands_Canon_112279899.jpg', '2020-11-12 02:59:26', '2020-11-12 03:00:13'),
(3, 'Chic D\'or', 'brands_Chic_445188516.jpg', '2020-11-12 02:59:38', '2020-11-22 22:13:39'),
(4, 'Eriksson', 'brands_Erikson_1081695165.jpg', '2020-11-22 22:01:54', '2020-11-22 22:11:11'),
(5, 'Awesome Brand', 'brands_Awessome_2062851954.jpg', '2020-11-22 22:02:34', '2020-11-22 22:14:49'),
(6, 'NY Fashion', 'brands_Fashion_698768104.jpg', '2020-11-22 22:02:58', '2020-11-22 22:14:08'),
(7, 'Fort Cane', 'brands_FCFashion_828298894.jpg', '2020-11-22 22:03:23', '2020-11-22 22:08:13'),
(8, 'Hipster', 'brands_Hipster_849226554.jpg', '2020-11-22 22:03:43', '2020-11-22 22:03:43'),
(9, 'Hewlett Packard', 'brands_HP_1718947886.jpg', '2020-11-22 22:04:00', '2020-11-22 22:13:10'),
(10, 'HTC', 'brands_HTC_1254381447.jpg', '2020-11-22 22:04:22', '2020-11-22 22:04:22'),
(11, 'Milessa Johnson', 'brands_Milessa_926959502.jpg', '2020-11-22 22:04:40', '2020-11-22 22:09:09'),
(12, 'Palm', 'brands_Palm_1122524013.jpg', '2020-11-22 22:04:52', '2020-11-22 22:04:52'),
(13, 'Sarah Bell', 'brands_SarahBeauty_1414085769.jpg', '2020-11-22 22:05:11', '2020-11-22 22:12:06'),
(14, 'Sarah Bloom', 'brands_SarahCosmetics_1675745950.jpg', '2020-11-22 22:05:46', '2020-11-22 22:11:44'),
(15, 'Sony', 'brands_Sony_79274284.jpg', '2020-11-22 22:05:58', '2020-11-22 22:05:58'),
(16, 'Scandinavian Sunglasses', 'brands_Sunglasses_2028303690.png', '2020-11-22 22:06:29', '2020-11-22 22:10:33'),
(17, 'Super Brand', 'brands_SuperBrand_135029921.jpg', '2020-11-22 22:06:50', '2020-11-22 22:06:50');

-- --------------------------------------------------------

--
-- Table structure for table `carts`
--

CREATE TABLE `carts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `quantity` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `carts`
--

INSERT INTO `carts` (`id`, `user_id`, `product_id`, `quantity`, `created_at`, `updated_at`) VALUES
(38, 9, 25, 1, '2021-01-09 08:48:19', '2021-01-09 08:48:19'),
(39, 9, 34, 1, '2021-01-09 08:50:13', '2021-01-09 08:50:13'),
(40, 9, 40, 1, '2021-01-09 08:51:06', '2021-01-09 08:51:06'),
(41, 9, 53, 1, '2021-01-09 08:51:54', '2021-01-09 08:51:54'),
(43, 5, 32, 1, '2021-01-09 11:13:32', '2021-01-09 11:13:32'),
(44, 5, 36, 1, '2021-01-09 11:14:01', '2021-01-09 11:14:01');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `parent_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `parent_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `description`, `parent_id`, `parent_name`, `image`, `created_at`, `updated_at`) VALUES
(1, 'Health & Beauty', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '0', 'Main Category', 'cats_HealthBeauty_157660427.jpg', '2020-11-01 22:44:28', '2020-11-23 08:21:43'),
(2, 'Bags', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '0', 'Main Category', 'cats_Bags_1155537209.jpg', '2020-11-12 03:08:31', '2020-11-23 08:18:27'),
(3, 'Fashion', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '0', 'Main Category', 'cats_Fashion_743525077.jpg', '2020-11-12 03:08:58', '2020-11-23 09:52:10'),
(4, 'Baby & Kids', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '0', 'Main Category', 'cats_BabyKids_1775207663.jpg', '2020-11-12 03:17:25', '2020-11-23 08:23:19'),
(5, 'Electronics', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '0', 'Main Category', 'cats_Electronics_1268654141.jpg', '2020-11-23 08:24:14', '2020-11-23 08:24:30'),
(6, 'Home', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '0', 'Main Category', 'cats_Home_61543769.jpg', '2020-11-23 08:24:56', '2020-11-23 08:24:56'),
(7, 'Food', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '0', 'Main Category', 'cats_Food_899206503.jpg', '2020-11-23 08:25:26', '2020-11-23 08:25:26'),
(8, 'Footwear', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '0', 'Main Category', 'cats_Footwear_14717994.jpg', '2020-11-23 08:25:54', '2020-11-23 08:25:54'),
(9, 'Accessories', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '3', 'Fashion', 'cats_Accesories_967183336.jpg', '2020-11-23 08:30:06', '2020-11-23 12:17:36'),
(10, 'Dresses', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '3', 'Fashion', 'cats_Dresses_2115667904.jpg', '2020-11-23 08:33:54', '2020-11-23 12:17:28'),
(11, 'Pants', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '3', 'Fashion', 'cats_Pants_750124554.jpg', '2020-11-23 08:34:28', '2020-11-23 12:17:24'),
(12, 'T-Shirts', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '13', 'Tops', 'cats_TShirts_611001109.jpg', '2020-11-23 08:35:07', '2020-11-23 12:17:13'),
(13, 'Tops', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '3', 'Fashion', 'cats_Tops_536350705.jpg', '2020-11-23 08:35:57', '2020-11-23 12:17:02'),
(14, 'Shirts', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '13', 'Tops', 'cats_Shirts_1584046613.jpg', '2020-11-23 09:54:35', '2020-11-23 12:17:07'),
(15, 'Jackets', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '13', 'Tops', 'cats_Jackets_1641934845.jpg', '2020-11-23 09:55:54', '2020-11-23 12:16:56'),
(16, 'Blazers', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '15', 'Jackets', 'cats_Blazers_2029516100.jpg', '2020-11-23 11:15:45', '2020-11-23 12:16:50'),
(17, 'Coats', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '15', 'Jackets', 'cats_Coats_942200220.jpg', '2020-11-23 11:29:55', '2020-11-23 12:16:44'),
(18, 'Suits', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '15', 'Jackets', 'cats_Suits_1647987412.jpg', '2020-11-23 11:30:26', '2020-11-23 12:16:39'),
(19, 'Evening', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '10', 'Dresses', 'cats_Evening_615940774.jpg', '2020-11-23 12:13:50', '2020-11-23 12:13:50'),
(20, 'Casual', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '10', 'Dresses', 'cats_Casual_1832049541.jpg', '2020-11-23 12:14:23', '2020-11-23 12:14:23'),
(21, 'Skirts', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '10', 'Dresses', 'cats_Skirts_1034136623.jpg', '2020-11-23 12:14:42', '2020-11-23 12:14:42'),
(22, 'Belts', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '9', 'Accessories', 'cats_Belts_1518521928.jpg', '2020-11-23 12:18:26', '2020-11-23 12:18:26'),
(23, 'Hats', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '9', 'Accessories', 'cats_Hats_2092280829.jpg', '2020-11-23 12:18:48', '2020-11-23 12:18:48'),
(24, 'Jewelry', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '9', 'Accessories', 'cats_Jewelry_240971851.jpg', '2020-11-23 12:19:32', '2020-11-23 12:19:32'),
(25, 'Sunglasses', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '9', 'Accessories', 'cats_Sunglasses_1916939114.jpg', '2020-11-23 12:20:13', '2020-11-23 12:20:13'),
(26, 'Umbrella', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '9', 'Accessories', 'cats_Umbrella_26243891.jpg', '2020-11-23 12:20:49', '2020-11-23 12:20:49'),
(27, 'backpacks', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '2', 'Bags', 'cats_backpacks_688177343.jpg', '2020-11-24 11:16:52', '2020-11-24 11:21:01'),
(28, 'Handbag', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '2', 'Bags', 'cats_Clutches_954555921.jpg', '2020-11-24 11:19:32', '2020-11-24 11:21:05'),
(29, 'Shoulder', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '2', 'Bags', 'cats_Shoulder_1971451653.jpg', '2020-11-24 11:19:51', '2020-11-24 11:21:10'),
(30, 'Formal', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '2', 'Bags', 'cats_Formal_51329940.jpg', '2020-11-24 11:20:28', '2020-11-24 11:21:15'),
(31, 'Toys', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '4', 'Baby & Kids', 'cats_Toys_1917812778.jpg', '2020-11-24 11:37:37', '2020-11-24 11:37:37'),
(32, 'Baby Fashion', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '4', 'Baby & Kids', 'cats_BabyFashion_1019851778.jpg', '2020-11-24 11:38:02', '2020-11-24 11:38:02'),
(33, 'Diepers', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '4', 'Baby & Kids', 'cats_Diepers_1474673670.jpg', '2020-11-24 11:38:20', '2020-11-24 11:38:20'),
(34, 'Baby Bath', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '4', 'Baby & Kids', 'cats_BabyBath_1847168473.jpg', '2020-11-24 11:38:45', '2020-11-24 11:38:45'),
(35, 'Shoes', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '8', 'Footwear', 'cats_shoes_1354026050.jpg', '2020-11-24 11:47:34', '2020-11-24 11:49:11'),
(36, 'Heels', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '8', 'Footwear', 'cats_Heels_2030306033.jpg', '2020-11-24 11:47:55', '2020-11-24 11:47:55'),
(37, 'Trainers', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '8', 'Footwear', 'cats_Trainers_145164318.jpg', '2020-11-24 11:48:31', '2020-11-24 11:48:31'),
(38, 'Flats', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '8', 'Footwear', 'cats_Flats_1323284029.jpg', '2020-11-24 11:49:00', '2020-11-24 11:49:00'),
(39, 'Dessert', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '7', 'Food', 'cats_Dessert_1050955739.jpg', '2020-11-24 12:05:08', '2020-11-24 12:05:08'),
(40, 'Pasta', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '7', 'Food', 'cats_Pasta_445671946.jpg', '2020-11-24 12:05:26', '2020-11-24 12:05:26'),
(41, 'Piza', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '7', 'Food', 'cats_Piza_1717411281.jpg', '2020-11-24 12:05:42', '2020-11-24 12:05:42'),
(42, 'Sushi', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '7', 'Food', 'cats_Sushi_1455891110.jpg', '2020-11-24 12:06:33', '2020-11-24 12:06:33'),
(43, 'Garden', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '6', 'Home', 'cats_Garden_1967582085.jpg', '2020-11-24 12:07:35', '2020-11-24 12:07:35'),
(44, 'Kitchen', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '6', 'Home', 'cats_Kitchen_323804276.jpg', '2020-11-24 12:08:07', '2020-11-24 12:08:07'),
(45, 'Bathroom', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '6', 'Home', 'cats_Bath_981861785.jpg', '2020-11-24 12:08:23', '2020-11-24 12:09:39'),
(46, 'Bedroom', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '6', 'Home', 'cats_Bedroom_472053072.jpg', '2020-11-24 12:08:46', '2020-11-24 12:08:46'),
(47, 'Outdoor', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '6', 'Home', 'cats_Outdoor_93491728.jpg', '2020-11-24 12:09:24', '2020-11-24 12:09:24'),
(48, 'Living', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '6', 'Home', 'cats_Living_347362996.jpg', '2020-11-24 12:09:58', '2020-11-24 12:09:58'),
(49, 'Computers', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '5', 'Electronics', 'cats_Computers_321543162.jpg', '2020-11-24 23:50:11', '2020-11-24 23:50:11'),
(50, 'Cameras', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '5', 'Electronics', 'cats_Cameras_2039589463.jpg', '2020-11-25 00:01:56', '2020-11-25 00:04:28'),
(51, 'Phones', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '5', 'Electronics', 'cats_Phones_538522000.jpg', '2020-11-25 00:02:40', '2020-11-25 00:04:24'),
(52, 'Watches', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '5', 'Electronics', 'cats_Watches_1905156313.jpg', '2020-11-25 00:03:01', '2020-11-25 00:04:19'),
(53, 'Devices', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '5', 'Electronics', 'cats_Devices_294681511.jpg', '2020-11-25 00:04:04', '2020-11-25 00:04:14'),
(54, 'Makeup', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '1', 'Health & Beauty', 'cats_Makeup_2138165877.jpg', '2020-11-25 00:53:23', '2020-11-25 00:53:23'),
(55, 'Body', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '1', 'Health & Beauty', 'cats_Body_1995035728.jpg', '2020-11-25 00:53:48', '2020-11-25 00:55:02'),
(56, 'Hair', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', '1', 'Health & Beauty', 'cats_Hair_1100466892.jpg', '2020-11-25 00:54:16', '2020-11-25 00:54:16');

-- --------------------------------------------------------

--
-- Table structure for table `contacts`
--

CREATE TABLE `contacts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `contacts`
--

INSERT INTO `contacts` (`id`, `name`, `email`, `message`, `created_at`, `updated_at`) VALUES
(1, 'User Test', 'user@gmail.com', 'Good Products', '2020-11-25 03:31:26', '2020-11-25 03:31:26'),
(2, 'test user', 'test@gmail.com', 'message test', '2021-01-09 08:53:27', '2021-01-09 08:53:27');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_resets_table', 1),
(3, '2020_07_28_212557_create_categories_table', 1),
(4, '2020_07_28_212935_create_brands_table', 1),
(5, '2020_07_28_212827_create_products_table', 2),
(6, '2020_07_28_212851_create_reviews_table', 2),
(7, '2020_07_28_212918_create_recommendations_table', 2),
(8, '2020_07_29_140959_create_orders_table', 2),
(9, '2020_07_29_142213_create_wishlists_table', 2),
(10, '2020_08_17_203806_create_carts_table', 2),
(11, '2020_10_05_165252_create_contacts_table', 2),
(20, '2014_10_12_000000_create_users_table', 1),
(21, '2014_10_12_100000_create_password_resets_table', 1),
(22, '2020_07_28_212557_create_categories_table', 1),
(23, '2020_07_28_212935_create_brands_table', 1),
(24, '2020_10_05_165252_create_contacts_table', 1),
(25, '2020_07_28_212827_create_products_table', 2),
(26, '2020_07_29_140959_create_orders_table', 3),
(27, '2020_07_28_212851_create_reviews_table', 4),
(28, '2020_07_28_212918_create_recommendations_table', 4),
(29, '2020_07_29_142213_create_wishlists_table', 4),
(30, '2020_08_17_203806_create_carts_table', 4),
(31, '2020_12_05_091445_create_orders_products_table', 4),
(32, '2020_12_12_111151_create_notifications_table', 5),
(33, '2020_12_19_160343_create_tasks_table', 6);

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `qty` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `product_id`, `qty`, `created_at`, `updated_at`) VALUES
(8, 101, 9, '2020-12-18 16:55:57', '2020-12-18 16:55:57'),
(9, 51, 9, '2021-01-09 08:36:36', '2021-01-09 08:36:36'),
(10, 53, 9, '2021-01-09 08:52:37', '2021-01-09 08:52:37');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `status` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payment_amount` double DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `status`, `payment_amount`, `created_at`, `updated_at`) VALUES
(13, 5, 'Delivered', 640, '2020-12-05 09:52:27', '2020-12-11 18:48:47'),
(14, 6, 'Delivered', 640, '2020-12-05 10:05:42', '2020-12-11 19:59:00'),
(21, 5, 'Pending', 236.4, '2020-12-18 15:05:05', '2020-12-18 15:05:05'),
(24, 5, 'Pending', 4000, '2021-01-09 08:36:36', '2021-01-09 08:36:36'),
(25, 9, 'Delivered', 3755, '2021-01-09 08:52:37', '2021-01-09 10:44:25');

-- --------------------------------------------------------

--
-- Table structure for table `orders_products`
--

CREATE TABLE `orders_products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `qty` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders_products`
--

INSERT INTO `orders_products` (`id`, `order_id`, `product_id`, `qty`, `created_at`, `updated_at`) VALUES
(6, 13, 6, 2, '2020-12-05 09:52:28', '2020-12-05 09:52:28'),
(7, 14, 25, 2, '2020-12-05 10:05:43', '2020-12-05 10:05:43'),
(12, 21, 103, 1, '2020-12-18 15:05:05', '2020-12-18 15:05:05'),
(13, 21, 102, 3, '2020-12-18 15:05:05', '2020-12-18 15:05:05'),
(18, 24, 51, 1, '2021-01-09 08:36:36', '2021-01-09 08:36:36'),
(19, 25, 25, 1, '2021-01-09 08:52:37', '2021-01-09 08:52:37'),
(20, 25, 34, 1, '2021-01-09 08:52:37', '2021-01-09 08:52:37'),
(21, 25, 40, 1, '2021-01-09 08:52:37', '2021-01-09 08:52:37'),
(22, 25, 53, 1, '2021-01-09 08:52:37', '2021-01-09 08:52:37');

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `brand_id` bigint(20) UNSIGNED NOT NULL,
  `cat_id` bigint(20) UNSIGNED NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `stock` int(11) NOT NULL,
  `price` int(11) NOT NULL,
  `discount` int(11) NOT NULL DEFAULT 0,
  `color` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `more_info` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rating` double(8,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `code`, `brand_id`, `cat_id`, `description`, `stock`, `price`, `discount`, `color`, `size`, `more_info`, `image`, `rating`, `created_at`, `updated_at`) VALUES
(5, 'Black T-Shirt', 'tshirstSuperbrand', 17, 12, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 8, 50, 0, 'Black', 'M', 'Material: cotton', 'products_BlackTShirt_1440290798.jpg', 3.33, '2020-11-23 10:10:37', '2020-12-12 11:48:06'),
(6, 'Black T-Shirt', 'tshirstSuperbrand', 17, 12, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 30, 60, 0, 'Green', 'L', 'Material: cotton', 'products_BlackTShirt_118266391.jpg', 0.00, '2020-11-23 10:20:13', '2020-11-23 11:47:48'),
(7, 'Black T-Shirt', 'tshirstSuperbrand', 17, 12, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 15, 50, 0, 'Blue', 'M', 'Material: cotton', 'products_BlackTShirt_10125277.jpg', 0.00, '2020-11-23 10:21:46', '2020-11-23 11:46:01'),
(8, 'Black T-Shirt', 'tshirstSuperbrand', 17, 12, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 20, 50, 0, 'Yellow', 'M', 'Material: cotton', 'products_BlackTShirt_117030179.jpg', 0.00, '2020-11-23 10:22:22', '2020-11-23 11:47:41'),
(9, 'Black T-Shirt', 'tshirstSuperbrand', 17, 12, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 20, 50, 0, 'Gray', 'M', 'Material: cotton', 'products_BlackTShirt_1144572481.jpg', 0.00, '2020-11-23 10:23:20', '2020-11-23 11:47:30'),
(10, 'Black T-Shirt', 'tshirstSuperbrand', 17, 12, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 20, 50, 0, 'Purple', 'S', 'Material: cotton', 'products_BlackTShirt_1073414077.jpg', 0.00, '2020-11-23 10:23:55', '2020-11-23 11:47:24'),
(11, 'Applique T-Shirt', 'tshirstFortCane', 7, 12, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 22, 100, 10, 'Blue', 'M', 'Material: cotton', 'products_AppliqueTShirt_22494242.jpg', 0.00, '2020-11-23 10:29:13', '2020-11-23 11:47:17'),
(12, 'Applique T-Shirt', 'tshirstFortCane', 7, 12, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 10, 100, 10, 'Yellow', 'XL', 'Material: cotton', 'products_AppliqueTShirt_587118016.jpg', 0.00, '2020-11-23 10:30:09', '2020-11-23 11:47:10'),
(13, 'Applique T-Shirt', 'tshirstFortCane', 7, 12, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 15, 100, 10, 'Green', 'S', 'Material: cotton', 'products_AppliqueTShirt_622823791.jpg', 0.00, '2020-11-23 10:30:55', '2020-11-23 11:47:03'),
(14, 'Applique T-Shirt', 'tshirstFortCane', 7, 12, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 20, 100, 20, 'Gray', 'M', 'Material: cotton', 'products_AppliqueTShirt_277473723.jpg', 0.00, '2020-11-23 10:31:31', '2020-11-23 11:46:55'),
(15, 'Applique T-Shirt', 'tshirstFortCane', 7, 12, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 20, 100, 20, 'Purple', 'M', 'Material: cotton', 'products_AppliqueTShirt_974156623.jpg', 0.00, '2020-11-23 10:32:11', '2020-11-23 11:46:49'),
(16, 'Applique T-Shirt', 'tshirstFortCane', 7, 12, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 10, 100, 10, 'Red', 'L', 'Material: cotton', 'products_AppliqueTShirt_195809041.jpg', 0.00, '2020-11-23 10:33:13', '2020-11-23 11:46:41'),
(17, 'Silk Black Shirt', 'shirtsFortCane', 7, 14, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 20, 100, 0, 'Black', 'L', 'Material: cotton', 'products_SilkBlackShirt_798758943.jpg', 0.00, '2020-11-23 10:37:07', '2020-11-23 11:45:38'),
(18, 'Silk Black Shirt', 'shirtsFortCane', 7, 14, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 10, 100, 0, 'Black', 'S', 'Material: cotton', 'products_SilkBlackShirt_890361040.jpg', 0.00, '2020-11-23 10:38:04', '2020-11-23 11:45:31'),
(19, 'Short Sleeve Shirt', 'shirtsAwesomeBrand', 5, 14, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 20, 75, 0, 'White', 'M', 'Material: cotton', 'products_ShortSleeveShirt_1787723953.jpg', 0.00, '2020-11-23 10:41:47', '2020-11-23 11:45:22'),
(20, 'Short Sleeve Shirt', 'shirtsAwesomeBrand', 5, 14, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 10, 73, 0, 'White', 'L', 'Material: cotton', 'products_ShortSleeveShirt_1143446286.jpg', 0.00, '2020-11-23 10:42:47', '2020-11-23 11:45:15'),
(21, 'Sweater', 'sweaterNY', 6, 13, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 10, 200, 15, 'Gray', 'S', NULL, 'products_Sweater_831941004.jpg', 0.00, '2020-11-23 10:45:10', '2020-11-23 11:45:08'),
(22, 'Man Blazer', 'blazerManPalm', 12, 16, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 10, 160, 0, 'Brown', 'XL', NULL, 'products_ManBlazer_98058512.jpg', 0.00, '2020-11-23 11:37:14', '2020-11-23 11:44:37'),
(23, 'Women Blazer', 'womenBlazerPalm1', 12, 16, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 4, 120, 0, 'Black', 'L', NULL, 'products_WomenBlazer_1369813620.jpg', 0.00, '2020-11-23 11:38:49', '2020-11-23 11:44:46'),
(24, 'Women Blazer', 'womenBlazerPalm2', 12, 16, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 0, 450, 0, 'Red', 'S', NULL, 'products_WomenBlazer_992341378.jpeg', 4.00, '2020-11-23 11:39:33', '2020-11-25 03:24:18'),
(25, 'Women Blazer', 'womenBlazerPalm3', 12, 16, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 17, 400, 20, 'White', 'L', NULL, 'products_WomenBlazer_1406683916.jpg', 0.00, '2020-11-23 11:40:44', '2021-01-09 08:52:37'),
(26, 'Women Blazer', 'womenBlazerPalm4', 12, 16, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 2, 360, 0, 'Yellow', 'L', NULL, 'products_WomenBlazer_1354012447.png', 0.00, '2020-11-23 11:42:31', '2020-11-23 11:44:11'),
(27, 'Man Blazer', 'blazerManPalm1', 12, 16, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 100, 360, 20, 'Black', 'XL', NULL, 'products_ManBlazer_534708242.jpg', 0.00, '2020-11-23 11:49:01', '2020-11-23 11:49:01'),
(28, 'Black Coat', 'blackqoat', 11, 17, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 40, 458, 9, 'Black', 'L', NULL, 'products_BlackCoat_540093381.jpg', 0.00, '2020-11-23 11:50:44', '2020-11-23 11:50:44'),
(29, 'Orange Coat', 'coatSaraBloom', 14, 17, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 20, 600, 0, 'Orange', 'L', NULL, 'products_OrangeCoat_64951532.jpg', 0.00, '2020-11-23 11:51:55', '2020-11-23 11:51:55'),
(30, 'White Coat', 'coatSaraBloom', 14, 17, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 20, 600, 0, 'White', 'S', NULL, 'products_WhiteCoat_1125716676.jpg', 0.00, '2020-11-23 11:52:42', '2020-11-23 11:52:42'),
(31, 'Formal Suite', 'skirtSuite', 11, 18, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 20, 900, 0, 'Black', 'M', NULL, 'products_FormalSuite_1826909643.jpg', 5.00, '2020-11-23 11:54:34', '2021-01-09 10:44:44'),
(32, 'Formal Suite', 'skirtSuite', 11, 18, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 20, 900, 0, 'Pink', 'M', NULL, 'products_FormalSuite_241417960.jpg', 0.00, '2020-11-23 11:55:56', '2020-11-23 11:55:56'),
(33, 'Formal Suite', 'skirtSuite', 11, 18, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 10, 900, 0, 'Gray', 'M', NULL, 'products_FormalSuite_16194805.jpg', 0.00, '2020-11-23 11:56:31', '2020-11-23 11:56:31'),
(34, 'Formal Suite', 'skirtSuite', 11, 18, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 39, 900, 0, 'Blue', 'M', NULL, 'products_FormalSuite_1484922301.jpg', 0.00, '2020-11-23 11:57:12', '2021-01-09 08:52:37'),
(35, 'Formal Suite', 'skirtSuite', 11, 18, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 20, 900, 0, 'Brown', 'M', NULL, 'products_FormalSuite_192525324.jpg', 0.00, '2020-11-23 11:58:21', '2020-11-23 11:58:21'),
(36, 'Formal Suite', 'skirtSuite', 11, 18, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 20, 900, 0, 'Red', 'M', NULL, 'products_FormalSuite_674951802.jpg', 0.00, '2020-11-23 11:58:49', '2020-11-24 05:17:21'),
(37, 'Formal Suite', 'skirtSuite', 11, 18, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 20, 900, 0, 'Red', 'S', NULL, 'products_FormalSuite_301137565.jpg', 0.00, '2020-11-23 11:59:41', '2020-11-23 12:00:54'),
(38, 'Formal Suite', 'pantsSuite1', 11, 18, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 20, 950, 0, 'Black', 'S', NULL, 'products_FormalSuite_1676643562.jpg', 0.00, '2020-11-23 12:03:21', '2020-11-23 12:03:21'),
(39, 'Formal Suite', 'pantsSuite2', 11, 18, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 10, 950, 0, 'Black', 'S', NULL, 'products_FormalSuite_2079450392.jpg', 0.00, '2020-11-23 12:04:00', '2020-11-23 12:04:00'),
(40, 'High Waist Pants', 'highWaistPanys', 6, 11, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 29, 35, 0, 'Brown', 'XS', NULL, 'products_HighWaistPants_1665737282.jpg', 0.00, '2020-11-23 12:09:21', '2021-01-09 08:52:37'),
(41, 'High Waist Pants', 'highWaistPanys', 6, 11, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 40, 35, 0, 'Brown', 'S', NULL, 'products_HighWaistPants_597380515.jpg', 0.00, '2020-11-23 12:10:06', '2020-11-23 12:10:06'),
(42, 'High Waist Pants', 'highWaistPanys', 6, 11, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 10, 35, 0, 'Brown', 'M', NULL, 'products_HighWaistPants_1439826869.jpg', 0.00, '2020-11-23 12:10:42', '2020-11-23 12:10:42'),
(43, 'High Waist Pants', 'highWaistPanys', 6, 11, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 10, 35, 0, 'Brown', 'L', NULL, 'products_HighWaistPants_554110437.jpg', 0.00, '2020-11-23 12:11:17', '2020-11-23 12:11:17'),
(44, 'Jeans Pants', 'jeansPants', 11, 11, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 10, 75, 10, 'Blue', 'M', NULL, 'products_JeansPants_420490350.jpg', 0.00, '2020-11-23 12:12:26', '2020-11-23 12:12:26'),
(45, 'Formal Dress', 'forDreSarahBell', 13, 19, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 10, 850, 0, 'Black', 'M', NULL, 'products_FormalDress_1354818169.jpg', 0.00, '2020-11-23 12:16:25', '2020-11-23 12:16:25'),
(46, 'Red Umbrella', 'umbrella', 8, 26, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 10, 45, 0, 'Red', 'M', NULL, 'products_RedUmbrella_648239626.jpg', 0.00, '2020-11-23 12:22:04', '2020-11-23 12:22:04'),
(47, 'Red Umbrella', 'umbrella', 8, 26, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 10, 50, 0, 'Red', 'L', NULL, 'products_RedUmbrella_77595793.jpg', 0.00, '2020-11-23 12:23:06', '2020-11-23 12:23:06'),
(48, 'Wolen Hat', 'woolenhat', 13, 23, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 10, 39, 10, 'Gray', 'S', NULL, 'products_WolenHat_1556535061.jpg', 0.00, '2020-11-23 12:25:35', '2020-11-23 12:25:35'),
(49, 'Casual Hat', 'casualHat', 13, 23, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 12, 40, 0, 'Black', 'M', NULL, 'products_CasualHat_1574914811.jpg', 0.00, '2020-11-23 12:26:34', '2020-11-23 12:26:34'),
(50, 'Ring', 'ring1', 3, 24, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 40, 1050, 10, NULL, NULL, NULL, 'products_Ring_1220580509.jpg', 0.00, '2020-11-23 12:28:28', '2020-11-23 12:28:28'),
(51, 'Earrings', 'earrings1', 3, 24, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 9, 4000, 0, NULL, NULL, NULL, 'products_Earrings_485078133.png', 0.00, '2020-11-23 12:29:23', '2021-01-09 08:36:36'),
(52, 'Earrings', 'earrings1', 3, 24, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 10, 3075, 10, NULL, NULL, NULL, 'products_Earrings_1379076618.jpg', 0.00, '2020-11-23 12:30:09', '2020-11-23 12:30:09'),
(53, 'Ring', 'ring2', 3, 24, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 9, 2500, 0, NULL, NULL, NULL, 'products_Ring_1388686757.jpg', 0.00, '2020-11-23 12:30:45', '2021-01-09 08:52:37'),
(54, 'Necklaces', 'Necklaces', 3, 24, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book', 10, 2600, 0, NULL, NULL, NULL, 'products_Necklaces_1003269833.jpg', 0.00, '2020-11-23 12:31:35', '2020-11-23 12:36:34'),
(55, 'Sunglasses', 'sunglasses', 16, 25, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book', 10, 140, 0, 'Black', NULL, NULL, 'products_Sunglasses_474411777.jpg', 0.00, '2020-11-23 12:33:41', '2020-11-23 12:36:16'),
(56, 'Sunglasses', 'sunglasses', 16, 25, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book', 10, 140, 0, 'Red', NULL, NULL, 'products_Sunglasses_1537569381.jpg', 0.00, '2020-11-23 12:35:10', '2020-11-23 12:35:10'),
(57, 'Sunglasses', 'sunglasses', 16, 25, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book', 10, 140, 0, 'Green', NULL, NULL, 'products_Sunglasses_1202709715.jpg', 0.00, '2020-11-23 12:35:47', '2020-11-23 12:35:47'),
(58, 'Business Bag', 'backbag1', 6, 27, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 10, 80, 0, 'Black', NULL, NULL, 'products_BusinessBag_1724548721.jpg', 0.00, '2020-11-24 11:23:49', '2020-11-24 11:23:49'),
(59, 'Computer Bag Casual Bookbag', 'backbag2', 6, 27, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 10, 99, 0, 'Black', NULL, NULL, 'products_ComputerBagCasualBookbag_284847967.jpg', 0.00, '2020-11-24 11:24:50', '2020-11-24 11:30:09'),
(60, 'Lightweight Packable Hiking Backpack', 'backbag3', 7, 27, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 21, 60, 0, 'Pink', NULL, NULL, 'products_LightweightPackableHikingBackpack_1677514430.jpg', 0.00, '2020-11-24 11:26:07', '2020-11-24 11:30:15'),
(61, 'Big BackPack', 'backbag4', 5, 27, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 44, 120, 0, 'Black', NULL, NULL, 'products_BigBackPack_1733643863.jpg', 0.00, '2020-11-24 11:27:19', '2020-11-24 11:30:20'),
(62, 'HandBag', 'handbag', 14, 28, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 10, 40, 17, 'Purple', NULL, NULL, 'products_HandBag_1043551004.jpg', 0.00, '2020-11-24 11:31:19', '2020-11-24 11:31:19'),
(63, 'Small Hand Bag', 'handbag2', 7, 28, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 10, 30, 0, 'White', NULL, NULL, 'products_SmallHandBag_121497167.jpg', 0.00, '2020-11-24 11:32:10', '2020-11-24 11:32:10'),
(64, 'Classic Handbag', 'handbag3', 7, 28, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 10, 60, 0, 'Black', NULL, NULL, 'products_ClassicHandbag_1745750220.jpg', 0.00, '2020-11-24 11:32:54', '2020-11-24 11:32:54'),
(65, 'Formal Bag', 'formalbag', 13, 30, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 40, 30, 0, 'Brown', NULL, NULL, 'products_FormalBag_607733242.jpg', 0.00, '2020-11-24 11:33:45', '2020-11-24 11:33:45'),
(66, 'Gray Shoulder Bag', 'shoulder1', 17, 29, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 20, 80, 0, 'Gray', NULL, NULL, 'products_GrayShoulderBag_1866256402.jpg', 0.00, '2020-11-24 11:34:28', '2020-11-24 11:34:28'),
(67, 'Black Shoulder Bag', 'shoulder2', 14, 29, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 10, 39, 0, 'Black', NULL, NULL, 'products_BlackShoulderBag_1940538519.jpg', 0.00, '2020-11-24 11:35:38', '2020-11-24 11:35:38'),
(68, 'Cool Boots', 'shoes1', 8, 35, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 12, 200, 0, 'Brown', 'L', NULL, 'products_CoolBoots_1734518220.jpg', 0.00, '2020-11-24 11:51:58', '2020-11-24 11:53:10'),
(69, 'Hiking Boots', 'shoes2', 8, 35, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 10, 400, 0, 'Blue', 'M', NULL, 'products_HikingBoots_1377402865.jpg', 0.00, '2020-11-24 11:52:46', '2020-11-24 11:52:59'),
(70, 'Blue Hiegh Heels', 'heels1', 7, 36, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 40, 230, 0, 'Blue', 'S', NULL, 'products_BlueHieghHeels_2006566061.jpg', 0.00, '2020-11-24 11:54:15', '2020-11-24 11:54:15'),
(71, 'Black Hiegh Heels', 'heels2', 6, 36, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 10, 250, 0, 'Black', 'S', NULL, 'products_BlackHieghHeels_478282924.jpg', 0.00, '2020-11-24 11:55:07', '2020-11-24 11:55:07'),
(72, 'Cool Trainers', 'trainers1', 7, 37, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 10, 400, 15, 'Blue', 'S', NULL, 'products_CoolTrainers_1570065012.png', 0.00, '2020-11-24 11:56:41', '2020-11-24 12:03:16'),
(74, 'Cool Trainers', 'trainers1', 7, 37, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 10, 400, 15, 'White', 'XS', NULL, 'products_CoolTrainers_1266628606.png', 0.00, '2020-11-24 11:56:41', '2020-11-24 12:01:19'),
(75, 'Cool Trainers', 'trainers1', 7, 37, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 10, 400, 15, 'Green', 'M', NULL, 'products_CoolTrainers_1829944.png', 0.00, '2020-11-24 11:56:41', '2020-11-24 12:01:33'),
(76, 'Cool Trainers', 'trainers1', 7, 37, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 10, 400, 15, 'Yellow', 'M', NULL, 'products_CoolTrainers_2071224694.png', 0.00, '2020-11-24 11:56:41', '2020-11-24 12:01:48'),
(77, 'Cool Trainers', 'trainers1', 7, 37, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 10, 400, 15, 'Pink', 'M', NULL, 'products_CoolTrainers_1755988423.png', 0.00, '2020-11-24 11:56:41', '2020-11-24 12:02:05'),
(78, 'Lazy Chair', 'chair1', 17, 48, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 1, 600, 19, 'Blue', NULL, NULL, 'products_LazyChair_2076275047.jpg', 0.00, '2020-11-24 12:12:01', '2020-11-24 12:12:01'),
(79, 'Red Chair', 'chair2', 17, 48, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 1, 400, 3, NULL, NULL, NULL, 'products_RedChair_1732875206.jpg', 0.00, '2020-11-24 12:12:41', '2020-11-24 12:12:41'),
(80, 'Headphones', 'headphonessony', 15, 53, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 12, 36, 33, 'Orange', NULL, NULL, 'products_Headphones_1624758955.jpg', 0.00, '2020-11-25 00:06:14', '2020-11-25 00:06:14'),
(81, 'Iron Device', 'ironsony', 4, 53, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 10, 120, 0, 'White', NULL, NULL, 'products_IronDevice_853063948.jpg', 0.00, '2020-11-25 00:07:05', '2020-11-25 00:45:15'),
(82, 'Big Screen', 'screen', 4, 53, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 10, 230, 0, 'Black', NULL, NULL, 'products_BigScreen_1675907766.jpg', 0.00, '2020-11-25 00:07:59', '2020-11-25 00:46:40'),
(83, 'Toaster', 'toaster', 4, 53, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 10, 200, 0, 'Gray', NULL, NULL, 'products_Toaster_1459815802.jpg', 0.00, '2020-11-25 00:08:40', '2020-11-25 00:46:51'),
(84, 'Microwave', 'microwave', 15, 53, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 10, 380, 0, 'White', NULL, NULL, 'products_Microwave_2104421563.png', 0.00, '2020-11-25 00:09:22', '2020-11-25 00:09:22'),
(85, 'Home Bluetooth Speaker', 'gramo', 4, 53, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 10, 80, 0, 'Black', NULL, NULL, 'products_BlutoothGramoPhone_1774147144.jpg', 0.00, '2020-11-25 00:10:25', '2020-11-25 00:28:28'),
(86, 'Camera Canon', 'camera1', 2, 50, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 10, 100, 0, NULL, NULL, 'model: 1', 'products_CameraCanon_607424300.jpg', 0.00, '2020-11-25 00:12:20', '2020-11-25 00:34:24'),
(87, 'Camera Canon', 'camera2', 2, 50, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 10, 100, 0, NULL, NULL, 'model: 2', 'products_CameraCanon_1874116294.jpg', 0.00, '2020-11-25 00:12:20', '2020-11-25 00:17:18'),
(88, 'Camera Canon', 'camera3', 2, 50, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 10, 100, 0, NULL, NULL, 'model: 3', 'products_CameraCanon_461573677.jpg', 0.00, '2020-11-25 00:12:20', '2020-11-25 00:17:27'),
(89, 'Camera Canon D300', 'camera4', 2, 50, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 10, 100, 0, NULL, NULL, 'model: 4', 'products_CameraCanon_1415878673.jpg', 0.00, '2020-11-25 00:12:20', '2020-11-25 01:00:08'),
(90, 'Canon Canon EOS 5D', 'camera5', 2, 50, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 10, 100, 0, NULL, NULL, 'model: 5', 'products_CameraCanon_248999903.jpg', 0.00, '2020-11-25 00:12:20', '2020-11-25 00:59:28'),
(91, 'Apple Watch', 'watch1', 1, 52, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 10, 290, 10, 'Green', NULL, NULL, 'products_AppleWatch_419466347.png', 0.00, '2020-11-25 00:19:09', '2020-11-25 00:20:36'),
(92, 'Apple Watch', 'watch1', 1, 52, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 10, 290, 10, 'White', NULL, NULL, 'products_AppleWatch_577094419.png', 0.00, '2020-11-25 00:19:09', '2020-11-25 00:20:53'),
(93, 'Apple Watch', 'watch1', 1, 52, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 10, 290, 10, 'Brown', NULL, NULL, 'products_AppleWatch_258012910.png', 0.00, '2020-11-25 00:19:09', '2020-11-25 00:21:18'),
(95, 'Imac', 'imac1', 1, 49, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 10, 999, 2, NULL, NULL, 'Processor: intel Core i7', 'products_Imac_1303603655.jpg', 0.00, '2020-11-25 00:23:05', '2020-11-25 00:26:16'),
(96, 'Laptop HP', 'hp1', 9, 49, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 10, 550, 0, NULL, NULL, 'Processor: intel Core i3', 'products_LaptopHP_1161576123.jpg', 0.00, '2020-11-25 00:25:04', '2020-11-25 00:35:55'),
(97, 'Laptop HP', 'hp2', 9, 49, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 10, 550, 0, NULL, NULL, 'Processor: intel Core i3', 'products_LaptopHP_142337727.jpg', 4.00, '2020-11-25 00:25:04', '2020-12-12 08:03:54'),
(98, 'Laptop HP', 'hp3', 9, 49, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 10, 550, 0, NULL, NULL, 'Processor: intel Core i3', 'products_LaptopHP_176497909.jpg', 0.00, '2020-11-25 00:25:04', '2020-11-25 00:27:03'),
(99, 'Laptop HP', 'hp4', 9, 49, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 10, 550, 0, NULL, NULL, 'Processor: intel Core i3', 'products_LaptopHP_108136273.jpg', 0.00, '2020-11-25 00:25:04', '2020-11-25 00:27:34'),
(100, 'Smart Apple Watch', 'watch', 1, 52, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 0, 890, 60, 'Black', NULL, NULL, 'products_SmartAppleWatch_799393154.png', 0.00, '2020-11-25 00:43:12', '2020-12-18 14:52:43'),
(101, 'Iphone', 'iphone', 1, 51, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 0, 900, 0, 'Black', NULL, NULL, 'products_Iphone_1587525286.jpg', 0.00, '2020-11-25 00:44:24', '2020-12-18 16:55:57'),
(102, 'Black Mascara', 'maskara', 5, 54, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 0, 60, 2, NULL, NULL, NULL, 'products_BlackMascara_92912338.jpg', 0.00, '2020-11-25 00:56:47', '2020-12-18 16:55:56'),
(103, 'Red Lipstick', 'lpstick', 5, 54, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.', 0, 60, 0, NULL, NULL, NULL, 'products_RedLipstick_1327655329.jpg', 0.00, '2020-11-25 00:57:36', '2020-12-18 15:11:53');

-- --------------------------------------------------------

--
-- Table structure for table `recommendations`
--

CREATE TABLE `recommendations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `recommendations`
--

INSERT INTO `recommendations` (`id`, `user_id`, `product_id`, `created_at`, `updated_at`) VALUES
(1, 5, 102, '2020-12-05 08:06:16', '2020-12-05 08:06:16'),
(2, 5, 103, '2020-12-05 08:06:16', '2020-12-05 08:06:16'),
(3, 5, 101, '2020-12-05 08:06:28', '2020-12-05 08:06:28'),
(4, 5, 5, '2020-12-05 08:06:46', '2020-12-05 08:06:46'),
(5, 5, 6, '2020-12-05 08:06:46', '2020-12-05 08:06:46'),
(6, 5, 7, '2020-12-05 08:06:46', '2020-12-05 08:06:46'),
(7, 5, 8, '2020-12-05 08:06:47', '2020-12-05 08:06:47'),
(8, 5, 9, '2020-12-05 08:06:47', '2020-12-05 08:06:47'),
(9, 5, 10, '2020-12-05 08:06:47', '2020-12-05 08:06:47'),
(10, 5, 12, '2020-12-05 08:06:47', '2020-12-05 08:06:47'),
(11, 5, 13, '2020-12-05 08:06:47', '2020-12-05 08:06:47'),
(12, 5, 14, '2020-12-05 08:06:47', '2020-12-05 08:06:47'),
(13, 5, 15, '2020-12-05 08:06:47', '2020-12-05 08:06:47'),
(14, 5, 16, '2020-12-05 08:06:47', '2020-12-05 08:06:47'),
(15, 5, 11, '2020-12-05 08:06:47', '2020-12-05 08:06:47'),
(16, 5, 22, '2020-12-05 09:51:44', '2020-12-05 09:51:44'),
(17, 5, 23, '2020-12-05 09:51:44', '2020-12-05 09:51:44'),
(18, 5, 24, '2020-12-05 09:51:44', '2020-12-05 09:51:44'),
(19, 5, 26, '2020-12-05 09:51:44', '2020-12-05 09:51:44'),
(20, 5, 27, '2020-12-05 09:51:45', '2020-12-05 09:51:45'),
(21, 5, 25, '2020-12-05 09:51:45', '2020-12-05 09:51:45'),
(64, 5, 50, '2021-01-09 08:33:50', '2021-01-09 08:33:50'),
(65, 5, 52, '2021-01-09 08:33:50', '2021-01-09 08:33:50'),
(66, 5, 53, '2021-01-09 08:33:50', '2021-01-09 08:33:50'),
(67, 5, 54, '2021-01-09 08:33:50', '2021-01-09 08:33:50'),
(68, 5, 51, '2021-01-09 08:33:50', '2021-01-09 08:33:50'),
(69, 9, 95, '2021-01-09 08:46:17', '2021-01-09 08:46:17'),
(70, 9, 96, '2021-01-09 08:46:17', '2021-01-09 08:46:17'),
(71, 9, 98, '2021-01-09 08:46:17', '2021-01-09 08:46:17'),
(72, 9, 99, '2021-01-09 08:46:17', '2021-01-09 08:46:17'),
(73, 9, 97, '2021-01-09 08:46:17', '2021-01-09 08:46:17'),
(74, 9, 22, '2021-01-09 08:48:19', '2021-01-09 08:48:19'),
(75, 9, 23, '2021-01-09 08:48:19', '2021-01-09 08:48:19'),
(76, 9, 24, '2021-01-09 08:48:19', '2021-01-09 08:48:19'),
(77, 9, 26, '2021-01-09 08:48:19', '2021-01-09 08:48:19'),
(78, 9, 27, '2021-01-09 08:48:19', '2021-01-09 08:48:19'),
(79, 9, 25, '2021-01-09 08:48:19', '2021-01-09 08:48:19'),
(80, 9, 50, '2021-01-09 08:49:17', '2021-01-09 08:49:17'),
(81, 9, 51, '2021-01-09 08:49:17', '2021-01-09 08:49:17'),
(82, 9, 52, '2021-01-09 08:49:17', '2021-01-09 08:49:17'),
(83, 9, 54, '2021-01-09 08:49:17', '2021-01-09 08:49:17'),
(84, 9, 53, '2021-01-09 08:49:17', '2021-01-09 08:49:17'),
(85, 9, 32, '2021-01-09 08:49:48', '2021-01-09 08:49:48'),
(86, 9, 33, '2021-01-09 08:49:48', '2021-01-09 08:49:48'),
(87, 9, 34, '2021-01-09 08:49:48', '2021-01-09 08:49:48'),
(88, 9, 35, '2021-01-09 08:49:48', '2021-01-09 08:49:48'),
(89, 9, 36, '2021-01-09 08:49:48', '2021-01-09 08:49:48'),
(90, 9, 37, '2021-01-09 08:49:48', '2021-01-09 08:49:48'),
(91, 9, 38, '2021-01-09 08:49:48', '2021-01-09 08:49:48'),
(92, 9, 39, '2021-01-09 08:49:48', '2021-01-09 08:49:48'),
(93, 9, 31, '2021-01-09 08:49:48', '2021-01-09 08:49:48'),
(94, 9, 41, '2021-01-09 08:51:06', '2021-01-09 08:51:06'),
(95, 9, 42, '2021-01-09 08:51:06', '2021-01-09 08:51:06'),
(96, 9, 43, '2021-01-09 08:51:06', '2021-01-09 08:51:06'),
(97, 9, 44, '2021-01-09 08:51:06', '2021-01-09 08:51:06'),
(98, 9, 40, '2021-01-09 08:51:07', '2021-01-09 08:51:07'),
(99, 9, 103, '2021-01-09 08:59:43', '2021-01-09 08:59:43'),
(100, 9, 102, '2021-01-09 08:59:43', '2021-01-09 08:59:43'),
(101, 5, 32, '2021-01-09 11:12:27', '2021-01-09 11:12:27'),
(102, 5, 33, '2021-01-09 11:12:27', '2021-01-09 11:12:27'),
(103, 5, 34, '2021-01-09 11:12:27', '2021-01-09 11:12:27'),
(104, 5, 35, '2021-01-09 11:12:27', '2021-01-09 11:12:27'),
(105, 5, 36, '2021-01-09 11:12:27', '2021-01-09 11:12:27'),
(106, 5, 37, '2021-01-09 11:12:27', '2021-01-09 11:12:27'),
(107, 5, 38, '2021-01-09 11:12:27', '2021-01-09 11:12:27'),
(108, 5, 39, '2021-01-09 11:12:27', '2021-01-09 11:12:27'),
(109, 5, 31, '2021-01-09 11:12:27', '2021-01-09 11:12:27');

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `feedback` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `stars` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `reviews`
--

INSERT INTO `reviews` (`id`, `user_id`, `product_id`, `feedback`, `stars`, `status`, `created_at`, `updated_at`) VALUES
(1, 5, 5, 'Good', '5', 'Accepted', '2020-12-12 07:25:06', '2020-12-12 07:34:56'),
(13, 5, 5, 'very good', '2', 'Accepted', '2020-12-12 07:25:06', '2020-12-12 09:04:12'),
(14, 5, 5, 'very very good', '3', 'Accepted', '2020-12-12 07:25:06', '2020-12-12 09:04:10'),
(15, 9, 31, 'good', '5', 'Accepted', '2021-01-09 08:50:29', '2021-01-09 10:44:44');

-- --------------------------------------------------------

--
-- Table structure for table `tasks`
--

CREATE TABLE `tasks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `task_title` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `duration` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `admin` tinyint(1) NOT NULL DEFAULT 0 COMMENT '0=user, 1=admin',
  `phone` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `country` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `state` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `city` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mobile` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `admin`, `phone`, `country`, `state`, `city`, `mobile`, `password`, `image`, `email_verified_at`, `remember_token`, `created_at`, `updated_at`) VALUES
(5, 'Admin admin', 'admin@gmail.com', 1, '12313', 'Afghanistan', 'Bordj Bou Arréridj Province', 'Mansourah', NULL, '$2y$10$moXpKCRxGrcpFTjJMKyKve69YD52IKFJugtaOkwqQlH1iefYKiWKe', 'user_admin@gmail.com_848785938.png', NULL, 'VrvnVjcOWGroXSB4d2WhuFIq1i1gvEUDwZK81yXwc34Q3Q90PJMtXzysy70U', '2020-11-14 21:46:37', '2021-01-09 10:47:15'),
(6, 'Ghads User', 'ghada@gmail.com', 0, '012345678', 'Kuwait', 'Hawalli Governorate', 'Ar Rumaythīyah', '012345678', '$2y$10$UpYwOnftL4GaFQS9r2PF/O.mcyx1lBUqOU0CCcjRjriowfm7razcm', 'user_ghada@gmail.com_1693317361.png', NULL, NULL, '2020-11-25 03:22:27', '2021-01-09 10:45:37'),
(8, 'Abdullah account', 'abdullah@gmail.com', 0, '012345678', 'Switzerland', 'Canton of Solothurn', 'Bezirk Wasseramt', NULL, '$2y$10$t3cEGI3pTSP6aslcdUGni.8uULnYzsfaxjVQPIlEbOc/IJNjdsjnO', 'user_abdullah@gmail.com_711143694.jpg', NULL, NULL, '2020-12-19 09:13:49', '2021-01-09 10:45:05'),
(9, 'Test Name', 'test@gmail.com', 0, '12345678', 'Syria', 'Aleppo Governorate', 'Nubl', NULL, '$2y$10$OwAvcVGRwV/CKR4qf7LpYuHGyfWHPwQJQVuxsUdGSxZfP9lXPAIkK', 'user_test@gmail.com_1353563491.png', NULL, NULL, '2021-01-09 08:45:47', '2021-01-09 10:36:54');

-- --------------------------------------------------------

--
-- Table structure for table `wishlists`
--

CREATE TABLE `wishlists` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `wishlists`
--

INSERT INTO `wishlists` (`id`, `user_id`, `product_id`, `created_at`, `updated_at`) VALUES
(4, 5, 31, '2021-01-09 11:13:28', '2021-01-09 11:13:28');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `carts`
--
ALTER TABLE `carts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `carts_user_id_foreign` (`user_id`),
  ADD KEY `carts_product_id_foreign` (`product_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_product_id_foreign` (`product_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `orders_user_id_foreign` (`user_id`);

--
-- Indexes for table `orders_products`
--
ALTER TABLE `orders_products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `orders_products_order_id_foreign` (`order_id`),
  ADD KEY `orders_products_product_id_foreign` (`product_id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `products_brand_id_foreign` (`brand_id`),
  ADD KEY `products_cat_id_foreign` (`cat_id`);

--
-- Indexes for table `recommendations`
--
ALTER TABLE `recommendations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `recommendations_user_id_foreign` (`user_id`),
  ADD KEY `recommendations_product_id_foreign` (`product_id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `reviews_user_id_foreign` (`user_id`),
  ADD KEY `reviews_product_id_foreign` (`product_id`);

--
-- Indexes for table `tasks`
--
ALTER TABLE `tasks`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `wishlists`
--
ALTER TABLE `wishlists`
  ADD PRIMARY KEY (`id`),
  ADD KEY `wishlists_user_id_foreign` (`user_id`),
  ADD KEY `wishlists_product_id_foreign` (`product_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `brands`
--
ALTER TABLE `brands`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `carts`
--
ALTER TABLE `carts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=60;

--
-- AUTO_INCREMENT for table `contacts`
--
ALTER TABLE `contacts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `orders_products`
--
ALTER TABLE `orders_products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=111;

--
-- AUTO_INCREMENT for table `recommendations`
--
ALTER TABLE `recommendations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=110;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `tasks`
--
ALTER TABLE `tasks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `wishlists`
--
ALTER TABLE `wishlists`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `carts`
--
ALTER TABLE `carts`
  ADD CONSTRAINT `carts_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `carts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `orders_products`
--
ALTER TABLE `orders_products`
  ADD CONSTRAINT `orders_products_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `orders_products_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_brand_id_foreign` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `products_cat_id_foreign` FOREIGN KEY (`cat_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `recommendations`
--
ALTER TABLE `recommendations`
  ADD CONSTRAINT `recommendations_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `recommendations_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reviews_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `wishlists`
--
ALTER TABLE `wishlists`
  ADD CONSTRAINT `wishlists_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `wishlists_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
