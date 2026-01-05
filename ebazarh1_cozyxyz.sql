-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jan 05, 2026 at 01:25 PM
-- Server version: 10.11.14-MariaDB-cll-lve
-- PHP Version: 8.4.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ebazarh1_cozyxyz`
--

-- --------------------------------------------------------

--
-- Table structure for table `banners`
--

CREATE TABLE `banners` (
  `id` int(10) UNSIGNED NOT NULL,
  `category_id` int(11) NOT NULL,
  `image` varchar(255) NOT NULL,
  `link` varchar(255) NOT NULL,
  `status` tinyint(4) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `banners`
--

INSERT INTO `banners` (`id`, `category_id`, `image`, `link`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 'public/uploads/banner/1761049106Blue Purple Modern Gradient We\'re Launching Exclusive Phone Banner.png', '#', 1, '2023-10-01 04:16:43', '2025-10-21 12:18:26'),
(2, 1, 'public/uploads/banner/1761049064Turquoise Blue Shoes Realistic Product Promotion Banner.png', '#', 1, '2023-10-01 04:16:58', '2025-10-21 12:17:44'),
(9, 5, 'public/uploads/banner/1756996334Gray Modern Jewelry Instagram Post.webp', '#', 1, '2023-11-26 13:42:07', '2025-09-04 14:32:14'),
(10, 5, 'public/uploads/banner/1756996315Modern Simple Jewelry Giveaway Instagram Post .webp', '#', 1, '2023-11-26 13:42:51', '2025-09-04 14:31:55'),
(11, 5, 'public/uploads/banner/1761049248Beige Brown and Gold Minimalist Jewelry Sale Banner.png', '#', 1, '2023-11-26 13:43:56', '2025-10-21 12:20:48'),
(12, 6, 'public/uploads/banner/1701006335banner21.jpg', '#', 1, '2023-11-26 13:45:35', '2023-11-26 13:45:35'),
(13, 6, 'public/uploads/banner/1701154360apple logo.png', '#', 1, '2023-11-26 13:45:46', '2023-11-28 06:52:40'),
(15, 1, 'public/uploads/banner/1761049955Beige and Yellow Cozy Photo Autumn Playlist YouTube Thumbnail.png', '#', 1, '2024-02-06 05:59:20', '2025-10-21 12:32:35');

-- --------------------------------------------------------

--
-- Table structure for table `banner_categories`
--

CREATE TABLE `banner_categories` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `status` tinyint(4) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `banner_categories`
--

INSERT INTO `banner_categories` (`id`, `name`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Slider (1060x395)', 1, '2023-02-21 03:05:14', '2023-10-01 04:15:55'),
(5, 'Slider Bottom Ads (425X212px)', 1, '2023-11-19 04:36:08', '2023-11-19 05:25:34'),
(6, 'Footer Top Ads', 0, '2023-11-19 05:25:46', '2025-09-09 02:30:37'),
(7, 'MAUUN', 0, '2024-07-06 15:42:31', '2025-09-09 02:30:10');

-- --------------------------------------------------------

--
-- Table structure for table `bkash_token`
--

CREATE TABLE `bkash_token` (
  `sandbox_mode` tinyint(1) NOT NULL,
  `id_expiry` bigint(20) NOT NULL,
  `id_token` varchar(2048) NOT NULL,
  `refresh_expiry` bigint(20) NOT NULL,
  `refresh_token` varchar(2048) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bkash_token`
--

INSERT INTO `bkash_token` (`sandbox_mode`, `id_expiry`, `id_token`, `refresh_expiry`, `refresh_token`) VALUES
(1, 0, 'id_token', 0, 'refresh_token'),
(0, 1757329926, 'eyJraWQiOiJEWXd6RU9Fd3h5Q3lkRVwvUnJZU1BOcGk5MENBQkVBeHZ0bUs1QXQ4XC9oaVk9IiwiYWxnIjoiUlMyNTYifQ.eyJzdWIiOiJiMTkzYWFhZi04YWFhLTQ5MDUtOWJmMy04ODQyYTI3OTM5M2YiLCJhdWQiOiJrNW1xNmJlaWs0aWR2ZDkxcDRmdGV0cHYzIiwiZXZlbnRfaWQiOiJkZmI1NWZmMy00ZTNmLTRkYmQtOGE1YS1kNWE1OGZmYWNjMzIiLCJ0b2tlbl91c2UiOiJpZCIsImF1dGhfdGltZSI6MTc1Njk4NTQyNywiaXNzIjoiaHR0cHM6XC9cL2NvZ25pdG8taWRwLmFwLXNvdXRoZWFzdC0xLmFtYXpvbmF3cy5jb21cL2FwLXNvdXRoZWFzdC0xX1QzVktDZzJoeSIsImNvZ25pdG86dXNlcm5hbWUiOiIwMTczMzMzODk4OSIsImV4cCI6MTc1NzMyOTkyNiwiaWF0IjoxNzU3MzI2MzI2fQ.LPc_4s6xQn0Rxj5DhBPZMduR6AnjLDIO-fOh_6mKvapxOnS1QPL82-tcbvOvuYV6J7PbAhFoGvLFidHCjhEC41-U1PDUtvnEMey4Sde3VM53YNYqA5ACJ9fcCLF2_xRoUxXkws6EdeM0WtYjPZTwJ_uPXUzQbyv92_tu_YnTCdR82geZT5NlGbWQX_iLNJ-onMEv_q7GQCOp95JjH70fkLTVagjlFIEvMo6FYX7zSXzxxKYUw84i1KhuunKr7hEcwUlx1NiiZZ-eYFHITrEJEvBZt7xhmxmi4-DJQpHX8Of-WkD6mzAo3ysFLTDD7rhzhs6k5AILyWYwAQl2CQr6Bw', 1757849427, 'eyJjdHkiOiJKV1QiLCJlbmMiOiJBMjU2R0NNIiwiYWxnIjoiUlNBLU9BRVAifQ.ExlgiUHNfgpOn_EkPxd5Z_pimJyBKawMiUAIm1nocijcTKhlnXtP5B7NHR7E_m0cmcInOqHSInx3FpWaiTFOYvhvyc-5OfjnfdQWJC7pP59WafkLJwXzW3m56ISKOHUon_8zCIW2UpxJTbvSefK7WkTIF_f5PaRRc5nk4RnZsejVwljNIOyxYcnQKEk2JXHuoWt37GY0OSCNNyGuO24wSx1-fpIJD-F8jT-ijNZ1aSpMWRahdEWrpcs21feChFI0NLfUpGdm6WjyiQgRaRAfCKr6AvFIhReHHqjPnc0cTDMCQYUZPedMbpuP5-cVae9JBMP4Z-zxdxC80bClmvn1Yg.Y9OM_WSswQZ47RRW.laXpyVrs9Vgxy-qdKgsN-yvUy1NnrlnagWocT9NO_KLMgSqUcOXo-ZYujHnls-XoNqTCuLiPsZctxkniMxoH3dI0wifb6ypgufGT-HozrGOuOm3Cq_8ci6rTebmGAz0bHkOivrVROkf4udj8PmcjBQwb-VpmqzdSW9CDLxGT37rsgF4riXIf0Rp-LduC3iCVBUb9qJ0qewzYFqYK_JIqLmbPle_9nk8MYswE2rF1gZNxF3WCocZtcqqNz0q4XnIov8GgXjqslsBr_PjsLqpD1ofN-dPyfSAHyNf1nDxrpMO4mikOlhO2-8PpNT69_BgKlivB7ezjS5jEzHODGoo0HBv3GgK5Pb7pydrzcjYNYgXi-MU_LbkdOwIgDsJZ3rW2cDcQtffHALUnk_fbFVPC4p8xQ_3jRr96YHMkUwi81-V8hLbw7dMrOjouh6FdzQWUOvRSp1yq2MWpQsf7SY4vKPxIdX92V1O5PXXcDWgv8tOMrQ08yYVcnCbIcyQ8M47Q_oTsEqhfAvqzKa7COHXKiap6J6_l03jxgJIklAqXFJi2uhJfM9TMRBnbElOhUBrrFTaPhRyOVcinJVkIsHbOlx1Bf4O6N1VRH1dRHJdQtWD2xPxkkU4TLHwZrMMtA2OO6WihYoF7wioPjlivyOJExqoTBCjB7LjTkRH_RuQ5T_3xKAPvy7LzKgrtFsgF6hbTYB1CYHP1jKlnbnDjdRlSn72uB6_MSdHYNgHyVq-5Fp7D3OQad89lciD8JNTlUj5F7v4Ol-qFbXA0GmqmaoFKhS-JGvdxxKVLzjiebvmZGJmq0aybMXrQxwgi4PZXdAU1fgaEae8VPdt-vATfbnT2Bv8SBc5q4WhsAYtWwaWbJJ9Wd56GcCX62K3bJc9lIah0zd1R_SFvOH-J02PkQLJEZCQEMASmvn8NlCrSAR83RcKt3pBA1pnhLWGXv4rGobUhp8JljcackVDEYa_uL3DLwgSyh6EWueZXUugmiMbZnBRzJK_G14xIMt8_-dsPIHZ-aoT4OhKMOcJTn5oHMzxnUkpKGDsCAR3crRTTRM_I5W-uG5-gT5JQcruHQ1Q1w_xHWLMJTuY1dORFKeEh_P41SiNjEHpPNFnWeXdD5N3UOYWdJAe7k-MZtVdTu8hIXc4I-t2iTj8eaG6_b-yMKqDZug8wzPoH02F6eFmv26lL1yi7d7JlZ9Htwl3sQbqaVbz-aV9i_vVEY07izbAbX-rfw-9uXPqhv_K06eA3ViIdSw6gB8t8t974mUPxjykhpoEpbCg0qlnzivMU7T6LYHP0Luj3fls9s9U.eRM4A81Vs8ZmTopjtDgh2w');

-- --------------------------------------------------------

--
-- Table structure for table `brands`
--

CREATE TABLE `brands` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `image` varchar(255) DEFAULT 'public/uploads/category/default.png',
  `status` tinyint(4) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `brands`
--

INSERT INTO `brands` (`id`, `name`, `slug`, `image`, `status`, `created_at`, `updated_at`) VALUES
(3, 'Samsung Galaxy', 'samsung-galaxy', NULL, 1, '2023-11-27 07:19:54', '2023-11-27 07:19:54'),
(4, 'Oppo', 'oppo', NULL, 1, '2023-11-27 07:20:19', '2023-11-27 07:20:19'),
(6, 'Infinix', 'infinix', NULL, 1, '2023-11-27 07:23:30', '2023-11-27 07:23:30'),
(7, 'Realme', 'realme', NULL, 1, '2023-11-27 07:23:40', '2023-11-27 07:23:40'),
(8, 'Nokia', 'nokia', NULL, 1, '2023-11-27 07:23:47', '2023-11-27 07:23:47'),
(9, 'Vivo', 'vivo', NULL, 1, '2023-11-27 07:23:54', '2023-11-27 07:23:54'),
(10, 'Itel', 'itel', NULL, 1, '2023-11-27 07:24:02', '2023-11-27 07:24:02'),
(11, 'Apple', 'apple', 'public/uploads/brand/1701152124-apple-logo.webp', 1, '2023-11-28 06:15:24', '2023-11-28 06:15:24'),
(12, 'Xiaomi Redmi', 'xiaomi-redmi', 'public/uploads/brand/1701172986-xiaomi-logo.webp', 1, '2023-11-28 12:03:06', '2023-11-28 12:03:06'),
(13, 'HONOR', 'honor', 'public/uploads/brand/1701498234-honor.webp', 1, '2023-12-02 06:23:55', '2023-12-02 06:23:55'),
(14, 'ONE PLUS', 'one-plus', 'public/uploads/brand/1701508131-oneplus-nord-n20-se-2.webp', 1, '2023-12-02 09:08:51', '2023-12-02 09:08:51'),
(15, 'I QOO', 'i-qoo', 'public/uploads/brand/1701943193-og_iqoo_logo.webp', 1, '2023-12-07 09:59:53', '2023-12-07 09:59:53'),
(16, 'OPPO', 'oppo', 'public/uploads/brand/1701945646-images.webp', 1, '2023-12-07 10:40:46', '2023-12-07 10:40:46'),
(17, 'VIVO', 'vivo', 'public/uploads/brand/1701946660-images-(1).webp', 1, '2023-12-07 10:57:40', '2023-12-07 10:57:40'),
(18, 'CHINA', 'china', NULL, 1, '2025-09-05 10:36:43', '2025-09-05 10:36:43');

-- --------------------------------------------------------

--
-- Table structure for table `campaigns`
--

CREATE TABLE `campaigns` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `banner_title` text DEFAULT NULL,
  `video` text DEFAULT NULL,
  `banner` text DEFAULT NULL,
  `slug` varchar(255) NOT NULL,
  `short_description` text NOT NULL,
  `description` text NOT NULL,
  `review` text NOT NULL,
  `product_id` int(11) NOT NULL,
  `image_one` text DEFAULT NULL,
  `image_two` text DEFAULT NULL,
  `image_three` text DEFAULT NULL,
  `status` varchar(55) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `campaigns`
--

INSERT INTO `campaigns` (`id`, `name`, `banner_title`, `video`, `banner`, `slug`, `short_description`, `description`, `review`, `product_id`, `image_one`, `image_two`, `image_three`, `status`, `created_at`, `updated_at`) VALUES
(1, 'মধুময় বাদাম 68', 'Banner Ttitle 58', NULL, 'public/uploads/campaign/1723534054-pop-up.png', 'mdhumy-badam-68', '\"Ramadan Special: Get Your Exclusive T-Shirt Now!\"&nbsp;\nLimited offer so your place your order now.15', '<ul><li>Product Type: T-shirt</li><li>Print: 100% Quality</li><li>sublimation print</li><li>Color: 100% Guarantee</li><li>Product: Same as Design</li><li>Main Material: Chinigura Fabric</li><li>Gender: Men/Woman</li><li>Stylish and Comfortable</li><li>Size: M, L, XL, XXL</li><li>Size: M-Length 26,Chest 36</li><li>Size: L-Length 27,Chest 38</li><li>Size : XL-Length 28,Chest 40</li><li>Size : XXL-Length 29,Chest 42 14</li></ul>', '50+ Good Reviews', 33, 'public/uploads/campaign/1723533656-new.webp', 'public/uploads/campaign/1723533829-new-fb.webp', 'public/uploads/campaign/1723533830-new.webp', '1', '2024-02-10 04:15:22', '2024-08-13 07:27:43'),
(5, 'AI In Schools-Bengali', 'Artificial Intelligence in Schools', NULL, 'public/uploads/campaign/1739975924-401.avif', 'ai-in-schools-bengali', '<p style=\"text-align: center;\n\">Summary</p><p><br></p><p>AI (Artificial Intelligence) has created a space for revolutionary change in the field of education. It has the potential to enhance learning, teaching, and community engagement to unprecedented levels. This book explores the transformative power of AI, and provides a comprehensive outline of how AI technologies can be incorporated into the educational environment.</p>', '<p>This book is designed for educators, students, policymakers, and community leaders to ignite a vision of transforming schools into innovation hubs where AI paves the way for equality, creativity, and global problem-solving. It is not just a guide, but a call to action to work for the good of all and build an AI-enabled future.</p>', '50+ Good Reviews', 137, 'public/uploads/campaign/1739798155-11.webp', 'public/uploads/campaign/1739798155-screenshot_4.webp', 'public/uploads/campaign/1739798155-screenshot_5.webp', '1', '2024-08-13 07:38:03', '2025-02-19 21:16:20'),
(6, 'Landing Page Title 5', 'Ttitle 5', NULL, 'public/uploads/campaign/1723534842-1200.png', 'landing-page-title-5', '<p>sdgsd</p>', '<p>sgdgsdg</p>', '50+ Good Reviews', 3, 'public/uploads/campaign/1723534842-new.webp', NULL, NULL, '1', '2024-08-13 07:40:42', '2024-08-13 07:40:42'),
(7, 'Landing Page Title', 'Ttitler', 'tgvXXbONtQw', 'public/uploads/campaign/1723534921-new.jpg', 'landing-page-title', '<p>vbhm</p>', '<p>cgmng</p>', 'asddf', 4, 'public/uploads/campaign/1723534921-new.webp', 'public/uploads/campaign/1723534921-pop-up.webp', 'public/uploads/campaign/1723534928-new.webp', '1', '2024-08-13 07:42:08', '2024-08-13 07:55:30'),
(8, 'Medjool Premium Dates', 'মিশরের মেডজুল খেজুর কিনুন আমদানিকারকের কাছ থেকে', 'https://www.youtube.com/watch?v=n7kusLPODqU', 'public/uploads/campaign/1723691514-aa21212883797e29167e8b1055e46ce0.jpg', 'medjool-premium-dates', '<h1 style=\"box-sizing: inherit;\nfont-family: var(--font-heading-family);\nletter-spacing: 0.6px;\nline-height: calc(1 + .3/max(1,var(--font-heading-scale)));\nword-break: break-word;\nfont-size: calc(var(--font-heading-scale) * 4rem);\n\"><span class=\"text_exposed_show\" style=\"box-sizing: inherit;\n\"><b>Medjool Nutrition&nbsp;\n</b></span></h1><p style=\"box-sizing: inherit;\ncolor: rgba(37, 37, 37, 0.75);\nfont-family: &quot;\nQuattrocento Sans&quot;\n, sans-serif;\nfont-size: 16px;\nletter-spacing: 0.6px;\n\"><span class=\"text_exposed_show\" style=\"box-sizing: inherit;\n\">Medjools may be nature\'s candy, but they are also a nutritional powerhouse. Rich in potassium, which is crucial to muscle and cardiovascular health, reducing blood pressure and cholesterol, these gems are also high in fibre with just 4 dates containing 28% of the daily recommended value for fibre. For those unaware, fibre is a necessary dietary component for digestive health, which is also key to reducing cholesterol levels.<br><br></span></p><p style=\"box-sizing: inherit;\ncolor: rgba(37, 37, 37, 0.75);\nfont-family: &quot;\nQuattrocento Sans&quot;\n, sans-serif;\nfont-size: 16px;\nletter-spacing: 0.6px;\ntext-align: center;\n\"><img src=\"https://cdn.shopify.com/s/files/1/1480/6620/files/shutterstock_434396059_480x480.jpg?v=1567091564\" alt=\"\" style=\"box-sizing: inherit;\nheight: auto;\nmax-width: 100%;\nborder: var(--media-border-width) solid rgba(var(--color-foreground),var(--media-border-opacity));\nborder-radius: var(--media-radius);\nbox-shadow: var(--media-shadow-horizontal-offset) var(--media-shadow-vertical-offset) var(--media-shadow-blur-radius) rgba(var(--color-shadow),var(--media-shadow-opacity));\nmargin-bottom: var(--media-shadow-vertical-offset);\n\"></p><p style=\"box-sizing: inherit;\ncolor: rgba(37, 37, 37, 0.75);\nfont-family: &quot;\nQuattrocento Sans&quot;\n, sans-serif;\nfont-size: 16px;\nletter-spacing: 0.6px;\n\">&nbsp;\n</p><p style=\"box-sizing: inherit;\ncolor: rgba(37, 37, 37, 0.75);\nfont-family: &quot;\nQuattrocento Sans&quot;\n, sans-serif;\nfont-size: 16px;\nletter-spacing: 0.6px;\n\"><span class=\"text_exposed_show\" style=\"box-sizing: inherit;\n\">Did you know that eating medjool dates can also help&nbsp;\nregulate your metabolism? Well, now you know! B vitamins such as niacin and folic acid found in dates are key in the processes that surround energy generation in the body.</span></p><p style=\"box-sizing: inherit;\ncolor: rgba(37, 37, 37, 0.75);\nfont-family: &quot;\nQuattrocento Sans&quot;\n, sans-serif;\nfont-size: 16px;\nletter-spacing: 0.6px;\n\"><span class=\"text_exposed_show\" style=\"box-sizing: inherit;\n\"></span></p><p style=\"box-sizing: inherit;\ncolor: rgba(37, 37, 37, 0.75);\nfont-family: &quot;\nQuattrocento Sans&quot;\n, sans-serif;\nfont-size: 16px;\nletter-spacing: 0.6px;\n\"><span class=\"text_exposed_show\" style=\"box-sizing: inherit;\n\">Finally, dates are a great source of antioxidants including&nbsp;\n<span style=\"box-sizing: inherit;\n\">carotenoids, polyphenols, the consumption of which has been linked to reduced risk of diabetes, heart disease and even cancer.</span></span></p>', '<p style=\"box-sizing: inherit;\ncolor: rgba(37, 37, 37, 0.75);\nfont-family: &quot;\nQuattrocento Sans&quot;\n, sans-serif;\nfont-size: 16px;\nletter-spacing: 0.6px;\n\">Medjool dates are rightfully known as the King of Dates.</p><p style=\"box-sizing: inherit;\ncolor: rgba(37, 37, 37, 0.75);\nfont-family: &quot;\nQuattrocento Sans&quot;\n, sans-serif;\nfont-size: 16px;\nletter-spacing: 0.6px;\n\">The world\'s oldest cultivated fruit, they originated in North Africa, likely Morocco, where they were reserved for royalty.</p><p style=\"box-sizing: inherit;\ncolor: rgba(37, 37, 37, 0.75);\nfont-family: &quot;\nQuattrocento Sans&quot;\n, sans-serif;\nfont-size: 16px;\nletter-spacing: 0.6px;\n\">With their large size, juicy flesh and sweet, caramel-like flavour, these dates are highly prized worldwide.</p>', 'Next Harvest, Oct 2024', 133, 'public/uploads/campaign/1723691514-275175256_154211443665174_1970170546425203686_n.webp', 'public/uploads/campaign/1723691514-245160045_10103918748474667_7006374644536178882_n.webp', 'public/uploads/campaign/1723691514-images.webp', '1', '2024-08-15 09:11:55', '2024-08-25 12:19:03'),
(10, '2pice New Wireless Vest-Style Plus Size Sports Bra', 'For Elderly Women Front Closure Wide Straps Solid Pattern Logo Cup Cross-Border', 'QGVfNwQXIPs', 'public/uploads/campaign/1761183644-brown-and-white-modern-new-jewellery-instagram-post.png', '2pice-new-wireless-vest-style-plus-size-sports-bra', '<div dir=\"auto\" style=\"font-family: &quot;Segoe UI Historic&quot;, &quot;Segoe UI&quot;, Helvetica, Arial, sans-serif; color: rgb(8, 8, 9); font-size: 15px; white-space-collapse: preserve;\"><span class=\"html-span xexx8yu xyri2b x18d9i69 x1c1uobl x1hl2dhg x16tdsg8 x1vvkbs x3nfvp2 x1j61x8r x1fcty0u xdj266r xat24cr xm2jcoa x1mpyi22 xxymvpz xlup9mm x1kky2od\" style=\"text-align: inherit; padding: 0px; overflow-wrap: break-word; margin: 0px 1px; display: inline-flex; vertical-align: middle; width: 16px; height: 16px; font-family: inherit;\"><img height=\"16\" width=\"16\" class=\"xz74otr x15mokao x1ga7v0g x16uus16 xbiv7yw\" alt=\"🌸\" referrerpolicy=\"origin-when-cross-origin\" src=\"https://static.xx.fbcdn.net/images/emoji.php/v9/tf0/1/16/1f338.png\" style=\"border: 0px; border-radius: 0px; object-fit: fill;\"></span>China Imported Nursing Bra Every Mom Deserves!</div><div dir=\"auto\" style=\"font-family: &quot;Segoe UI Historic&quot;, &quot;Segoe UI&quot;, Helvetica, Arial, sans-serif; color: rgb(8, 8, 9); font-size: 15px; white-space-collapse: preserve;\">Breastfeed with Ease! <span class=\"html-span xexx8yu xyri2b x18d9i69 x1c1uobl x1hl2dhg x16tdsg8 x1vvkbs x3nfvp2 x1j61x8r x1fcty0u xdj266r xat24cr xm2jcoa x1mpyi22 xxymvpz xlup9mm x1kky2od\" style=\"text-align: inherit; padding: 0px; overflow-wrap: break-word; margin: 0px 1px; display: inline-flex; vertical-align: middle; width: 16px; height: 16px; font-family: inherit;\"><img height=\"16\" width=\"16\" class=\"xz74otr x15mokao x1ga7v0g x16uus16 xbiv7yw\" alt=\"💖\" referrerpolicy=\"origin-when-cross-origin\" src=\"https://static.xx.fbcdn.net/images/emoji.php/v9/te9/1/16/1f496.png\" style=\"border: 0px; border-radius: 0px; object-fit: fill;\"></span></div><div dir=\"auto\" style=\"font-family: &quot;Segoe UI Historic&quot;, &quot;Segoe UI&quot;, Helvetica, Arial, sans-serif; color: rgb(8, 8, 9); font-size: 15px; white-space-collapse: preserve;\"><span class=\"html-span xexx8yu xyri2b x18d9i69 x1c1uobl x1hl2dhg x16tdsg8 x1vvkbs x3nfvp2 x1j61x8r x1fcty0u xdj266r xat24cr xm2jcoa x1mpyi22 xxymvpz xlup9mm x1kky2od\" style=\"text-align: inherit; padding: 0px; overflow-wrap: break-word; margin: 0px 1px; display: inline-flex; vertical-align: middle; width: 16px; height: 16px; font-family: inherit;\"><img height=\"16\" width=\"16\" class=\"xz74otr x15mokao x1ga7v0g x16uus16 xbiv7yw\" alt=\"✅\" referrerpolicy=\"origin-when-cross-origin\" src=\"https://static.xx.fbcdn.net/images/emoji.php/v9/t33/1/16/2705.png\" style=\"border: 0px; border-radius: 0px; object-fit: fill;\"></span> <span class=\"html-span xdj266r x14z9mp xat24cr x1lziwak xexx8yu xyri2b x18d9i69 x1c1uobl x1hl2dhg x16tdsg8 x1vvkbs\" style=\"margin: 0px; text-align: inherit; padding: 0px; overflow-wrap: break-word; font-family: inherit;\"><a tabindex=\"-1\" class=\"html-a xdj266r x14z9mp xat24cr x1lziwak xexx8yu xyri2b x18d9i69 x1c1uobl x1hl2dhg x16tdsg8 x1vvkbs\" style=\"color: rgb(56, 88, 152); cursor: pointer; text-decoration: none; margin: 0px; text-align: inherit; padding: 0px; overflow-wrap: break-word;\"></a></span>Ultra-soft &amp; breathable fabric</div><div dir=\"auto\" style=\"font-family: &quot;Segoe UI Historic&quot;, &quot;Segoe UI&quot;, Helvetica, Arial, sans-serif; color: rgb(8, 8, 9); font-size: 15px; white-space-collapse: preserve;\"><span class=\"html-span xexx8yu xyri2b x18d9i69 x1c1uobl x1hl2dhg x16tdsg8 x1vvkbs x3nfvp2 x1j61x8r x1fcty0u xdj266r xat24cr xm2jcoa x1mpyi22 xxymvpz xlup9mm x1kky2od\" style=\"text-align: inherit; padding: 0px; overflow-wrap: break-word; margin: 0px 1px; display: inline-flex; vertical-align: middle; width: 16px; height: 16px; font-family: inherit;\"><img height=\"16\" width=\"16\" class=\"xz74otr x15mokao x1ga7v0g x16uus16 xbiv7yw\" alt=\"✅\" referrerpolicy=\"origin-when-cross-origin\" src=\"https://static.xx.fbcdn.net/images/emoji.php/v9/t33/1/16/2705.png\" style=\"border: 0px; border-radius: 0px; object-fit: fill;\"></span> One-hand quick-release clips for easy feeding</div><div dir=\"auto\" style=\"font-family: &quot;Segoe UI Historic&quot;, &quot;Segoe UI&quot;, Helvetica, Arial, sans-serif; color: rgb(8, 8, 9); font-size: 15px; white-space-collapse: preserve;\"><span class=\"html-span xexx8yu xyri2b x18d9i69 x1c1uobl x1hl2dhg x16tdsg8 x1vvkbs x3nfvp2 x1j61x8r x1fcty0u xdj266r xat24cr xm2jcoa x1mpyi22 xxymvpz xlup9mm x1kky2od\" style=\"text-align: inherit; padding: 0px; overflow-wrap: break-word; margin: 0px 1px; display: inline-flex; vertical-align: middle; width: 16px; height: 16px; font-family: inherit;\"><img height=\"16\" width=\"16\" class=\"xz74otr x15mokao x1ga7v0g x16uus16 xbiv7yw\" alt=\"✅\" referrerpolicy=\"origin-when-cross-origin\" src=\"https://static.xx.fbcdn.net/images/emoji.php/v9/t33/1/16/2705.png\" style=\"border: 0px; border-radius: 0px; object-fit: fill;\"></span> Flexible fit that adjusts during pregnancy &amp; postpartum</div><div dir=\"auto\" style=\"font-family: &quot;Segoe UI Historic&quot;, &quot;Segoe UI&quot;, Helvetica, Arial, sans-serif; color: rgb(8, 8, 9); font-size: 15px; white-space-collapse: preserve;\"><span class=\"html-span xexx8yu xyri2b x18d9i69 x1c1uobl x1hl2dhg x16tdsg8 x1vvkbs x3nfvp2 x1j61x8r x1fcty0u xdj266r xat24cr xm2jcoa x1mpyi22 xxymvpz xlup9mm x1kky2od\" style=\"text-align: inherit; padding: 0px; overflow-wrap: break-word; margin: 0px 1px; display: inline-flex; vertical-align: middle; width: 16px; height: 16px; font-family: inherit;\"><img height=\"16\" width=\"16\" class=\"xz74otr x15mokao x1ga7v0g x16uus16 xbiv7yw\" alt=\"✅\" referrerpolicy=\"origin-when-cross-origin\" src=\"https://static.xx.fbcdn.net/images/emoji.php/v9/t33/1/16/2705.png\" style=\"border: 0px; border-radius: 0px; object-fit: fill;\"></span> Wire-free, gentle support — day or night</div><div dir=\"auto\" style=\"font-family: &quot;Segoe UI Historic&quot;, &quot;Segoe UI&quot;, Helvetica, Arial, sans-serif; color: rgb(8, 8, 9); font-size: 15px; white-space-collapse: preserve;\"><span class=\"html-span xexx8yu xyri2b x18d9i69 x1c1uobl x1hl2dhg x16tdsg8 x1vvkbs x3nfvp2 x1j61x8r x1fcty0u xdj266r xat24cr xm2jcoa x1mpyi22 xxymvpz xlup9mm x1kky2od\" style=\"text-align: inherit; padding: 0px; overflow-wrap: break-word; margin: 0px 1px; display: inline-flex; vertical-align: middle; width: 16px; height: 16px; font-family: inherit;\"><img height=\"16\" width=\"16\" class=\"xz74otr x15mokao x1ga7v0g x16uus16 xbiv7yw\" alt=\"✅\" referrerpolicy=\"origin-when-cross-origin\" src=\"https://static.xx.fbcdn.net/images/emoji.php/v9/t33/1/16/2705.png\" style=\"border: 0px; border-radius: 0px; object-fit: fill;\"></span> Designed for daily wear, sleeping &amp; busy mom life</div><div dir=\"auto\" style=\"font-family: &quot;Segoe UI Historic&quot;, &quot;Segoe UI&quot;, Helvetica, Arial, sans-serif; color: rgb(8, 8, 9); font-size: 15px; white-space-collapse: preserve;\">Because feeding your baby should be natural, effortless &amp; stress-free. </div>', '<p><span style=\"color: rgb(8, 8, 9); font-family: &quot;Segoe UI Historic&quot;, &quot;Segoe UI&quot;, Helvetica, Arial, sans-serif; font-size: 15px; text-align: center;\">CozyCurve – Your Inner Confidence!</span><br class=\"html-br\" style=\"color: rgb(8, 8, 9); font-family: &quot;Segoe UI Historic&quot;, &quot;Segoe UI&quot;, Helvetica, Arial, sans-serif; font-size: 15px; text-align: center;\"><span style=\"color: rgb(8, 8, 9); font-family: &quot;Segoe UI Historic&quot;, &quot;Segoe UI&quot;, Helvetica, Arial, sans-serif; font-size: 15px; text-align: center;\">Premium quality undergarments for men &amp; women – imported directly from China 🇨🇳</span><br class=\"html-br\" style=\"color: rgb(8, 8, 9); font-family: &quot;Segoe UI Historic&quot;, &quot;Segoe UI&quot;, Helvetica, Arial, sans-serif; font-size: 15px; text-align: center;\"><span style=\"color: rgb(8, 8, 9); font-family: &quot;Segoe UI Historic&quot;, &quot;Segoe UI&quot;, Helvetica, Arial, sans-serif; font-size: 15px; text-align: center;\">🔥 Comfortable | Stylish | Affordable</span><br class=\"html-br\" style=\"color: rgb(8, 8, 9); font-family: &quot;Segoe UI Historic&quot;, &quot;Segoe UI&quot;, Helvetica, Arial, sans-serif; font-size: 15px; text-align: center;\"><span style=\"color: rgb(8, 8, 9); font-family: &quot;Segoe UI Historic&quot;, &quot;Segoe UI&quot;, Helvetica, Arial, sans-serif; font-size: 15px; text-align: center;\">🚚 Nationwide Delivery | 💵 Cash on Delivery</span><br class=\"html-br\" style=\"color: rgb(8, 8, 9); font-family: &quot;Segoe UI Historic&quot;, &quot;Segoe UI&quot;, Helvetica, Arial, sans-serif; font-size: 15px; text-align: center;\"><span style=\"color: rgb(8, 8, 9); font-family: &quot;Segoe UI Historic&quot;, &quot;Segoe UI&quot;, Helvetica, Arial, sans-serif; font-size: 15px; text-align: center;\">📦 Order now – inbox us your size &amp; address!</span></p>', 'Premium Quality', 138, 'public/uploads/campaign/1757070347-15.webp', NULL, NULL, '1', '2025-09-05 11:05:47', '2025-10-23 01:40:44'),
(11, 'ComforCurve your Innar Confidence', 'Premium Quality undergarments for women', NULL, 'public/uploads/campaign/1761111271-comfortcurve.jpeg', 'comforcurve-your-innar-confidence', 'Daily Comfort Cotton Bra – Soft & Breathable\r\n\r\nআরামের কোনো বিকল্প নেই!\r\nআপনার প্রতিদিনের ব্যবহারের জন্য আমরা এনেছি Daily Comfort Cotton Bra – যা তৈরি হয়েছে সফট ও স্কিন-ফ্রেন্ডলি কটন ফেব্রিক দিয়ে। এতে নেই কোনো প্যাড কিংবা ওয়্যার, ফলে দিনভর ব্যস্ততায়ও আপনি থাকবেন একদম নির্ভার ও আরামদায়ক অনুভূতিতে।\r\n\r\nব্রা’র বৈশিষ্ট্যঃ\r\n\r\n✅ নরম ও নিঃশ্বাস-প্রশ্বাস নিতে সক্ষম কটন ফ্যাব্রিক\r\n\r\n✅ ওয়্যারলেস ডিজাইন – আরামের জন্য পারফেক্ট\r\n\r\n✅ নন-প্যাডেড – প্রাকৃতিক ফিট\r\n\r\n✅ অ্যাডজাস্টেবল স্ট্র্যাপ\r\n\r\n✅ ডেইলি ইউজের জন্য আদর্শ\r\n\r\n✅ নানা সাইজ ও কালারে উপলব্ধ\r\n\r\nউপযুক্তঃ\r\nস্কুল/কলেজে যাওয়া মেয়ে, গৃহিণী কিংবা অফিসগামী নারীদের জন্য পারফেক্ট একটি বেছে নেওয়া অপশন।', 'ফ্রন্ট বাটন ব্রা ব্যবহারের সুবিধাসমূহ:\r\nফোমবিহীন ফ্রন্ট ওপেন বাটন ব্রা, যা অত্যন্ত নরম ও আরামদায়ক। সামনের বাটনের কারণে এটি ব্যবহার করা সহজ।\r\nএটি রেগুলার ব্রা ও ব্রেস্টফিডিং ব্রা হিসেবে ব্যবহার করা যায়।\r\nসেগি বা ঝুলে পড়া ব্রেস্টের জন্য এটি পারফেক্ট সাপোর্ট প্রদান করে। পিঠের অতিরিক্ত চর্বি কমাতে এবং বডি শেপ সুন্দর দেখাতে সাহায্য করে।\r\nউন্নত মানের কটন কাপড় ব্যবহৃত হয়েছে, যা ত্বকে বায়ুপ্রবাহ নিশ্চিত করে এবং ঘাম শোষণ করে। ফলে ত্বক শুষ্ক ও স্নিগ্ধ থাকে।\r\nফোমের বাড়তি বোঝা ছাড়াই এটি প্রাকৃতিক ফিট এবং অনুভূতি প্রদান করে, যা স্বাস্থ্যের জন্য নিরাপদ।\r\nএটি স্কিন, পিংক, কফি এবং স্কাই এই চারটি রঙে পাওয়া যাচ্ছে। সাইজ: ৩২, ৩৪, ৩৬, ৩৮, ৪০, ৪২, ৪৪, ৪৬।', 'best quality product', 126, 'public/uploads/campaign/1761110630-whatsapp-image-2025-05-29-at-16.25.34_c2e1c386-1536x1536-1-1024x1024.webp', 'public/uploads/campaign/1761110630-whatsapp-image-2025-07-25-at-13.11.07_fc510e99-1024x1024.webp', 'public/uploads/campaign/1761110630-a4-1536x1536-2-1024x1024.webp', '1', '2025-10-22 05:23:50', '2025-10-22 05:34:31');

-- --------------------------------------------------------

--
-- Table structure for table `campaign_reviews`
--

CREATE TABLE `campaign_reviews` (
  `id` int(10) UNSIGNED NOT NULL,
  `image` varchar(255) NOT NULL,
  `campaign_id` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `campaign_reviews`
--

INSERT INTO `campaign_reviews` (`id`, `image`, `campaign_id`, `created_at`, `updated_at`) VALUES
(6, 'public/uploads/campaign/1723533656-yt-profile-image.jpg', 1, '2024-08-13 07:20:56', '2024-08-13 07:20:56'),
(7, 'public/uploads/campaign/1723534570-pop-up.png', 4, '2024-08-13 07:36:10', '2024-08-13 07:36:10'),
(9, 'public/uploads/campaign/1723534842-logo-final-01.png', 6, '2024-08-13 07:40:42', '2024-08-13 07:40:42'),
(10, 'public/uploads/campaign/1723534928-fb-pro-pic.jpg', 7, '2024-08-13 07:42:08', '2024-08-13 07:42:08'),
(11, 'public/uploads/campaign/1723534928-fb-pro-pic.jpg', 7, '2024-08-13 07:42:08', '2024-08-13 07:42:08'),
(12, 'public/uploads/campaign/1723691515-linah_farms_white_hq-70_story.webp', 8, '2024-08-15 09:11:55', '2024-08-15 09:11:55'),
(13, 'public/uploads/campaign/1723691895-43412332_457646348091369_5627269724631990272_n.webp', 8, '2024-08-15 09:18:15', '2024-08-15 09:18:15'),
(14, 'public/uploads/campaign/1723691895-43828983_459435474579123_2624934890050682880_n.jpg', 8, '2024-08-15 09:18:15', '2024-08-15 09:18:15'),
(15, 'public/uploads/campaign/1723691895-linah-farms_white_hq-127.webp', 8, '2024-08-15 09:18:15', '2024-08-15 09:18:15'),
(16, 'public/uploads/campaign/1723691895-linahfarmswhitehq-103.webp', 8, '2024-08-15 09:18:15', '2024-08-15 09:18:15'),
(17, 'public/uploads/campaign/1739798155-screenshot_6.jpg', 5, '2025-02-17 19:15:55', '2025-02-17 19:15:55'),
(18, 'public/uploads/campaign/1739798484-screenshot_9.jpg', 5, '2025-02-17 19:21:24', '2025-02-17 19:21:24'),
(19, 'public/uploads/campaign/1739798484-screenshot_8.jpg', 5, '2025-02-17 19:21:24', '2025-02-17 19:21:24'),
(20, 'public/uploads/campaign/1739798484-screenshot_7.jpg', 5, '2025-02-17 19:21:24', '2025-02-17 19:21:24'),
(21, 'public/uploads/campaign/1739854795-screenshot_6.jpg', 9, '2025-02-18 10:59:55', '2025-02-18 10:59:55'),
(22, 'public/uploads/campaign/1739854795-11.jpg', 9, '2025-02-18 10:59:55', '2025-02-18 10:59:55'),
(23, 'public/uploads/campaign/1739854795-screenshot_4.jpg', 9, '2025-02-18 10:59:55', '2025-02-18 10:59:55'),
(24, 'public/uploads/campaign/1739854795-screenshot_5.jpg', 9, '2025-02-18 10:59:55', '2025-02-18 10:59:55'),
(25, 'public/uploads/campaign/1739978241-100.jpg', 5, '2025-02-19 21:17:21', '2025-02-19 21:17:21'),
(26, 'public/uploads/campaign/1757070347-16.jpg', 10, '2025-09-05 11:05:47', '2025-09-05 11:05:47'),
(27, 'public/uploads/campaign/1761110630-whatsapp-image-2025-03-06-at-17.11.00_43676d44-1024x1024-1.jpg', 11, '2025-10-22 05:23:50', '2025-10-22 05:23:50');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(10) UNSIGNED NOT NULL,
  `parent_id` int(11) NOT NULL DEFAULT 0,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `image` varchar(255) DEFAULT 'public/uploads/category/default.png',
  `meta_title` varchar(191) DEFAULT NULL,
  `meta_description` text DEFAULT NULL,
  `front_view` int(11) DEFAULT NULL,
  `status` tinyint(4) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `parent_id`, `name`, `slug`, `image`, `meta_title`, `meta_description`, `front_view`, `status`, `created_at`, `updated_at`) VALUES
(1, 0, 'Mens Shopping', 'mens-shopping', 'public/uploads/category/1761048763-fashion-man\'s.webp', 'Mens Shopping', '<p>Mens Shopping<br></p>', 1, 1, '2024-02-03 08:46:57', '2025-10-21 12:12:44'),
(2, 0, 'Womens Fashion', 'womens-fashion', 'public/uploads/category/1761048907-brown-elegant-style-perfect-perfume-your-story-(1).webp', 'Womens Fashion', '<p>Womens Fashion<br></p>', 1, 1, '2024-02-03 08:51:38', '2025-10-21 12:15:07'),
(3, 0, 'Household', 'household', 'public/uploads/category/1761048809-untitled-design-(1).webp', 'Household', '<p>Household<br></p>', 1, 1, '2024-02-03 08:53:28', '2025-10-21 12:13:30'),
(4, 0, 'Kitchen & Dining', 'kitchen-&-dining', 'public/uploads/category/1761048662-red-and-pink-bold-and-modern-kitchen-appliances-product-features-instagram-post.webp', 'Kitchen & Dining', '<p>Kitchen &\r\nDining<br></p>', 1, 1, '2024-02-03 08:54:48', '2025-10-21 12:11:02'),
(5, 0, 'Computer Accessories', 'computer-accessories', 'public/uploads/category/1761048633-blue-and-white-modern-computer-mouse-amazon-product-image.webp', 'Computer Accessories', '<p>Computer Accessories<br></p>', 0, 1, '2024-02-03 08:57:01', '2025-10-21 12:10:33'),
(6, 0, 'Gadgets', 'gadgets', 'public/uploads/category/1761048588-blue-black-modern-neon-podium-new-arrival-smartphone-sale-instagram-post.webp', 'Gadgets', '<p>Gadgets<br></p>', 0, 1, '2024-02-03 09:00:30', '2025-10-21 12:09:49'),
(7, 0, 'Home Decor', 'home-decor', 'public/uploads/category/1761048553-black-gray-interior-design-modern-promotion-instagram-post.webp', 'Home Decor', '<p>Home Decor<br></p>', 0, 1, '2024-02-03 09:01:30', '2025-10-21 12:09:13'),
(8, 0, 'Cosmetics', 'cosmetics', 'public/uploads/category/1761048510-green-cosmetic-beauty-template.webp', 'Cosmetics', '<p>Cosmetics<br></p>', 0, 1, '2024-02-03 09:02:43', '2025-10-21 12:08:30'),
(9, 0, 'Import', 'import', 'public/uploads/category/1761048466-untitled-design.webp', 'China Sourcing Platform', NULL, 1, 1, '2024-08-15 07:02:18', '2025-10-21 12:07:46');

-- --------------------------------------------------------

--
-- Table structure for table `childcategories`
--

CREATE TABLE `childcategories` (
  `id` int(10) UNSIGNED NOT NULL,
  `childcategoryName` varchar(255) NOT NULL DEFAULT 'text',
  `slug` varchar(255) NOT NULL DEFAULT 'text',
  `subcategory_id` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `meta_title` varchar(191) DEFAULT NULL,
  `meta_description` longtext DEFAULT NULL,
  `status` tinyint(4) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `childcategories`
--

INSERT INTO `childcategories` (`id`, `childcategoryName`, `slug`, `subcategory_id`, `meta_title`, `meta_description`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Jeans', 'jeans', 1, 'Jeans', '<p>Jeans<br></p>', 1, '2024-02-03 09:51:05', '2024-02-03 09:51:05'),
(2, 'Scratched Jeans', 'scratched-jeans', 1, 'Scratched Jeans', '<p>Scratched Jeans<br></p>', 1, '2024-02-03 09:52:04', '2024-02-03 09:52:04'),
(3, 'Formal', 'formal', 1, 'Formal', '<p>Formal<br></p>', 1, '2024-02-03 09:52:41', '2024-02-03 09:52:41'),
(4, 'Chinos', 'chinos', 1, 'Chinos', '<p>Chinos<br></p>', 1, '2024-02-03 09:53:19', '2024-02-03 09:53:19'),
(5, 'Cargo & Shorts', 'cargo-&-shorts', 1, 'Cargo & Shorts', '<p>Cargo &amp;\nShorts<br></p>', 1, '2024-02-03 09:53:51', '2024-02-03 09:53:51'),
(6, 'Cotton', 'cotton', 2, 'Cotton', '<p>Cotton<br></p>', 1, '2024-02-03 09:54:37', '2024-02-03 09:54:37'),
(7, 'White Cotton', 'white-cotton', 2, 'White Cotton', '<p>White Cotton<br></p>', 1, '2024-02-03 09:55:14', '2024-02-03 09:55:14'),
(8, 'Boishakhai Panjabi', 'boishakhai-panjabi', 2, 'Boishakhai Panjabi', '<p>Boishakhai Panjabi<br></p>', 1, '2024-02-03 09:55:45', '2024-02-03 09:55:45'),
(9, 'Thematic', 'thematic', 3, 'Thematic', '<p>Thematic<br></p>', 1, '2024-02-03 09:57:49', '2024-02-03 09:57:49'),
(10, 'Design', 'design', 3, 'Design', '<p>Design<br></p>', 1, '2024-02-03 09:58:32', '2024-02-03 09:58:32'),
(11, 'Solid Color', 'solid-color', 3, 'Solid Color', '<p>Solid Color<br></p>', 1, '2024-02-03 09:59:21', '2024-02-03 09:59:21'),
(12, 'Combo Offer', 'combo-offer', 3, 'Combo Offer', '<p>Combo Offer<br></p>', 1, '2024-02-03 09:59:53', '2024-02-03 09:59:53'),
(13, 'Full-Sleeve', 'full-sleeve', 4, 'Full-Sleeve', '<p>Full-Sleeve<br></p>', 1, '2024-02-03 10:01:13', '2024-02-03 10:01:13'),
(14, 'Half-Sleeve', 'half-sleeve', 4, 'Half-Sleeve', '<p>Half-Sleeve<br></p>', 1, '2024-02-03 10:03:08', '2024-02-03 10:03:08'),
(15, 'Denim Shirt', 'denim-shirt', 4, 'Denim Shirt', '<p>Denim Shirt<br></p>', 1, '2024-02-03 10:03:40', '2024-02-03 10:03:40'),
(16, 'Formal', 'formal', 4, 'Formal', '<p>Formal<br></p>', 1, '2024-02-03 10:04:22', '2024-02-03 10:04:22'),
(17, 'Casual', 'casual', 4, 'Casual', '<p>Casual<br></p>', 1, '2024-02-03 10:05:05', '2024-02-03 10:05:05'),
(18, 'Solid Color', 'solid-color', 5, 'Solid Color', '<p>Solid Color<br></p>', 1, '2024-02-03 10:06:35', '2024-02-03 10:06:35'),
(19, 'Multicolor', 'multicolor', 5, 'Multicolor', '<p>Multicolor<br></p>', 1, '2024-02-03 10:07:08', '2024-02-03 10:07:08'),
(20, 'Striped', 'striped', 5, 'Striped', '<p>Striped&nbsp;\n<br></p>', 1, '2024-02-03 10:08:20', '2024-02-03 10:08:20'),
(21, 'Original', 'original', 5, 'Original', '<p>Original&nbsp;\n<br></p>', 1, '2024-02-03 10:09:07', '2024-02-03 10:09:07'),
(22, 'Combo Offer', 'combo-offer', 5, 'Combo Offer', '<p>Combo Offer<br></p>', 1, '2024-02-03 10:09:29', '2024-02-03 10:09:29'),
(23, 'Metal Chain', 'metal-chain', 6, 'Metal Chain', '<p>Metal Chain<br></p>', 1, '2024-02-03 10:12:02', '2024-02-03 10:12:02'),
(24, 'Leather Strap', 'leather-strap', 6, 'Leather Strap', '<p>Leather Strap<br></p>', 1, '2024-02-03 10:12:19', '2024-02-03 10:12:19'),
(25, 'Sunthetic Strap', 'sunthetic-strap', 6, 'Sunthetic Strap', '<p>Sunthetic Strap<br></p>', 1, '2024-02-03 10:12:39', '2024-02-03 10:12:39'),
(26, 'Original Brand', 'original-brand', 6, 'Original Brand', '<p>Original Brand<br></p>', 1, '2024-02-03 10:12:59', '2024-02-03 10:12:59'),
(27, 'Sports Watch', 'sports-watch', 6, 'Sports Watch', '<p>Sports Watch<br></p>', 1, '2024-02-03 10:13:21', '2024-02-03 10:13:21'),
(28, 'Formal Shoes', 'formal-shoes', 7, 'Formal Shoes', '<p>Formal Shoes<br></p>', 1, '2024-02-03 10:15:07', '2024-02-03 10:15:07'),
(29, 'Loafer', 'loafer', 7, 'Loafer', '<p>Loafer<br></p>', 1, '2024-02-03 10:15:25', '2024-02-03 10:15:25'),
(30, 'Converse/Sneakers', 'converse/sneakers', 7, 'Converse/Sneakers', '<p>Converse/Sneakers<br></p>', 1, '2024-02-03 10:15:54', '2024-02-03 10:15:54'),
(31, 'High Boot', 'high-boot', 7, 'High Boot', '<p>High Boot<br></p>', 1, '2024-02-03 10:16:53', '2024-02-03 10:16:53'),
(32, 'Casual Shoes', 'casual-shoes', 7, 'Casual Shoes', '<p>Casual Shoes<br></p>', 1, '2024-02-03 10:17:52', '2024-02-03 10:17:52'),
(33, 'Sandals', 'sandals', 7, 'Sandals', '<p>Sandals<br></p>', 1, '2024-02-03 10:18:14', '2024-02-03 10:18:14'),
(34, 'Cotton', 'cotton', 9, 'Cotton', '<p>Cotton<br></p>', 1, '2024-02-03 10:19:02', '2024-02-03 10:19:02'),
(35, 'Hand Painted Sharee', 'hand-painted-sharee', 9, 'Hand Painted Sharee', '<p>Hand Painted Sharee<br></p>', 1, '2024-02-03 10:19:48', '2024-02-03 10:19:48'),
(36, 'Red Sharee For Festival', 'red-sharee-for-festival', 9, 'Red Sharee For Festival', '<p>Red Sharee For Festival<br></p>', 1, '2024-02-03 10:20:16', '2024-02-03 10:20:16'),
(37, 'Tangail', 'tangail', 9, 'Tangail', '<p>Tangail<br></p>', 1, '2024-02-03 10:20:36', '2024-02-03 10:20:36'),
(38, 'Taant', 'taant', 9, 'Taant', '<p>Taant<br></p>', 1, '2024-02-03 10:20:54', '2024-02-03 10:20:54'),
(39, 'Kota', 'kota', 9, 'Kota', '<p>Kota<br></p>', 1, '2024-02-03 10:21:16', '2024-02-03 10:21:16'),
(40, 'Unstitched', 'unstitched', 10, 'Unstitched', '<p><span style=\"background-color: var(--ct-card-bg);\nfont-size: var(--ct-body-font-size);\nfont-weight: var(--ct-body-font-weight);\ntext-align: var(--ct-body-text-align);\n\">Unstitched</span><br></p>', 1, '2024-02-03 10:23:08', '2024-02-03 10:23:08'),
(41, 'ReadyMade', 'readymade', 10, 'ReadyMade', '<p>ReadyMade<br></p>', 1, '2024-02-03 10:23:34', '2024-02-03 10:23:34'),
(42, 'Original Collection', 'original-collection', 10, 'Original Collection', '<p>Original Collection<br></p>', 1, '2024-02-03 10:23:56', '2024-02-03 10:23:56'),
(43, 'Replica', 'replica', 10, 'Replica', '<p>Replica<br></p>', 1, '2024-02-03 10:24:25', '2024-02-03 10:24:25'),
(44, 'Deshi Boutique', 'deshi-boutique', 10, 'Deshi Boutique', '<p>Deshi Boutique<br></p>', 1, '2024-02-03 10:24:41', '2024-02-03 10:24:41'),
(45, 'Lawn', 'lawn', 10, 'Lawn', '<p>Lawn<br></p>', 1, '2024-02-03 10:25:01', '2024-02-03 10:25:01'),
(46, 'Long', 'long', 11, 'Long', '<p>Long<br></p>', 1, '2024-02-03 10:26:17', '2024-02-03 10:26:17'),
(47, 'Short', 'short', 11, 'Short', '<p>Short<br></p>', 1, '2024-02-03 10:26:39', '2024-02-03 10:26:39'),
(48, 'Kurti With Leggings / Palazzo', 'kurti-with-leggings-/-palazzo', 11, 'Kurti With Leggings / Palazzo', '<p>Kurti With Leggings / Palazzo<br></p>', 1, '2024-02-03 10:27:08', '2024-02-03 10:27:08'),
(49, 'Metal Chain', 'metal-chain', 12, 'Metal Chain', '<p>Metal Chain<br></p>', 1, '2024-02-03 10:27:56', '2024-02-03 10:27:56'),
(50, 'Leather Strap', 'leather-strap', 12, 'Leather Strap', '<p>Leather Strap<br></p>', 1, '2024-02-03 10:28:20', '2024-02-03 10:28:20'),
(51, 'Original Brand', 'original-brand', 12, 'Original Brand', '<p>Original Brand<br></p>', 1, '2024-02-03 10:29:00', '2024-02-03 10:29:00'),
(52, 'Vanity Bag/ Hand Bag', 'vanity-bag/-hand-bag', 13, 'Vanity Bag/ Hand Bag', '<p>Vanity Bag/ Hand Bag<br></p>', 1, '2024-02-03 10:35:39', '2024-02-03 10:35:39'),
(53, 'Purse/Clutch', 'purse/clutch', 13, 'Purse/Clutch', '<p>Purse/Clutch<br></p>', 1, '2024-02-03 10:36:00', '2024-02-03 10:36:00'),
(54, 'Party Bag', 'party-bag', 13, 'Party Bag', '<p>Party Bag<br></p>', 1, '2024-02-03 10:36:23', '2024-02-03 10:36:23'),
(55, 'Leather Bag', 'leather-bag', 13, 'Leather Bag', '<p>Leather Bag<br></p>', 1, '2024-02-03 10:37:15', '2024-02-03 10:37:15'),
(56, 'Wallet', 'wallet', 13, 'Wallet', '<p>Wallet<br></p>', 1, '2024-02-03 10:37:59', '2024-02-03 10:37:59'),
(57, 'TV', 'tv', 14, 'TV', '<p><br></p><p>TV</p>', 1, '2024-02-03 10:39:32', '2024-02-03 10:39:32'),
(58, 'Refreigerator/ Freezer', 'refreigerator-freezer', 14, 'Refreigerator/ Freezer', '<p>Refreigerator/ Freezer<br></p>', 1, '2024-02-03 10:39:53', '2024-02-04 11:52:04'),
(59, 'Air Conditioner', 'air-conditioner', 14, 'Air Conditioner', '<p>Air Conditioner<br></p>', 1, '2024-02-03 10:40:16', '2024-02-03 10:40:16'),
(60, 'Washing MAchine/ Dryer', 'washing-machine/-dryer', 14, 'Washing MAchine/ Dryer', '<p>Washing MAchine/ Dryer<br></p>', 1, '2024-02-03 10:40:35', '2024-02-03 10:40:35'),
(61, 'Fan', 'fan', 14, 'Fan', '<p>Fan<br></p>', 1, '2024-02-03 10:40:52', '2024-02-03 10:40:52'),
(62, 'Fan', 'fan', 14, 'Fan', '<p>Fan<br></p>', 1, '2024-02-03 10:41:10', '2024-02-03 10:41:10'),
(63, 'Torch', 'torch', 14, 'Torch', '<p><br></p><p>Torch</p>', 1, '2024-02-03 10:41:30', '2024-02-03 10:41:30'),
(64, 'Almirah', 'almirah', 15, 'Almirah', '<p>Almirah<br></p>', 1, '2024-02-03 10:42:34', '2024-02-03 10:42:34'),
(65, 'Bed/ Mattress', 'bed-mattress', 15, 'Bed/ Mattress', '<p>Bed/ Mattress<br></p>', 1, '2024-02-03 10:42:56', '2024-02-04 12:32:05'),
(66, 'Inflatable Bed', 'inflatable-bed', 15, 'Inflatable Bed', '<p><b>Inflatable Bed</b><br></p>', 1, '2024-02-03 10:43:18', '2024-02-03 10:43:18'),
(67, 'ShowCase', 'showcase', 15, 'ShowCase', '<p>ShowCase<br></p>', 1, '2024-02-03 10:43:38', '2024-02-03 10:43:38'),
(68, 'WarDrobe', 'wardrobe', 15, 'WarDrobe', '<p>WarDrobe<br></p>', 1, '2024-02-03 10:43:57', '2024-02-03 10:43:57'),
(69, 'Dressing Table', 'dressing-table', 15, 'Dressing Table', '<p>Dressing Table<br></p>', 1, '2024-02-03 10:44:17', '2024-02-03 10:44:17'),
(70, 'Soap Case/ Dispenser', 'soap-case/-dispenser', 17, 'Soap Case/ Dispenser', '<p>Soap Case/ Dispenser<br></p>', 1, '2024-02-03 10:44:59', '2024-02-03 10:47:29'),
(71, 'Toothpaste Dispenser', 'toothpaste-dispenser', 17, 'Toothpaste Dispenser', '<p>Toothpaste Dispenser<br></p>', 1, '2024-02-03 10:45:16', '2024-02-03 10:47:41'),
(72, 'ToothBrush Holder', 'toothbrush-holder', 17, 'ToothBrush Holder', '<p>ToothBrush Holder<br></p>', 1, '2024-02-03 10:45:38', '2024-02-03 10:47:51'),
(73, 'Handwash/Cleanse', 'handwash/cleanse', 17, 'Handwash/Cleanse', '<p>Handwash/Cleanse<br></p>', 1, '2024-02-03 10:46:03', '2024-02-03 10:48:11'),
(74, 'Electric Hot Shower', 'electric-hot-shower', 17, 'Electric Hot Shower', '<p>Electric Hot Shower<br></p>', 1, '2024-02-03 10:46:34', '2024-02-03 10:48:19'),
(75, 'Water Pump', 'water-pump', 16, 'Water Pump', '<p>Water Pump<br></p>', 1, '2024-02-03 10:48:55', '2024-02-03 10:48:55'),
(76, 'Cleaning Machine', 'cleaning-machine', 16, 'Cleaning Machine', '<p>Cleaning Machine<br></p>', 1, '2024-02-03 10:49:15', '2024-02-03 10:49:15'),
(77, 'HosePipe', 'hosepipe', 16, 'HosePipe', '<p>HosePipe<br></p>', 1, '2024-02-03 10:49:40', '2024-02-03 10:49:40'),
(78, 'Insect Repellent', 'insect-repellent', 16, 'Insect Repellent', '<p>Insect Repellent<br></p>', 0, '2024-02-03 10:50:02', '2024-02-04 10:43:57'),
(79, 'Multi Function Tools', 'multi-function-tools', 16, 'Multi Function Tools', '<p>Multi Function Tools<br></p>', 1, '2024-02-03 10:50:26', '2024-02-03 10:50:26'),
(80, 'Electric Air Pump', 'electric-air-pump', 16, 'Electric Air Pump', '<p>Electric Air Pump<br></p>', 1, '2024-02-03 10:50:46', '2024-02-03 10:50:46'),
(81, 'Mosquito-Net', 'mosquito-net', 18, 'Mosquito-Net', '<p>Mosquito-Net<br></p>', 1, '2024-02-03 10:52:21', '2024-02-03 10:52:21'),
(82, 'Air Freshner', 'air-freshner', 18, 'Air Freshner', '<p>Air Freshner<br></p>', 1, '2024-02-03 10:52:45', '2024-02-03 10:52:45'),
(83, 'Detergent & Cleaner', 'detergent-&-cleaner', 18, 'Detergent & Cleaner', '<p>Detergent and Cleaner<br></p>', 1, '2024-02-03 10:53:24', '2024-02-03 10:53:24'),
(84, 'Boblin Remover', 'boblin-remover', 18, 'Boblin Remover', '<p>Boblin Remover<br></p>', 1, '2024-02-03 10:53:53', '2024-02-03 10:53:53'),
(85, 'Ceiling Fan', 'ceiling-fan', 19, 'Ceiling Fan', '<p>Ceiling Fan<br></p>', 1, '2024-02-03 10:54:44', '2024-02-03 10:54:44'),
(86, 'Ceiling Fan', 'ceiling-fan', 19, 'Ceiling Fan', '<p>Ceiling Fan<br></p>', 0, '2024-02-03 10:55:15', '2024-02-03 10:58:27'),
(87, 'Ceiling Fan', 'ceiling-fan', 19, 'Ceiling Fan', '<p>Ceiling Fan<br></p>', 0, '2024-02-03 10:55:29', '2024-02-03 10:58:33'),
(88, 'Table Fan', 'table-fan', 19, 'Table Fan', '<p>Table Fan<br></p>', 1, '2024-02-03 10:55:52', '2024-02-03 10:55:52'),
(89, 'Stand Fan', 'stand-fan', 19, 'Stand Fan', '<p>Stand Fan<br></p>', 1, '2024-02-03 10:56:11', '2024-02-03 10:56:11'),
(90, 'Mini Fan', 'mini-fan', 19, 'Mini Fan', '<p>Mini Fan<br></p>', 1, '2024-02-03 10:56:32', '2024-02-03 10:56:32'),
(91, 'Rechargable Fan', 'rechargable-fan', 19, 'Rechargable Fan', '<p>Rechargable Fan<br></p>', 1, '2024-02-03 10:57:01', '2024-02-03 10:57:01'),
(92, 'Multi-Function Fan', 'multi-function-fan', 19, 'Multi-Function Fan', '<p>Multi-Function Fan<br></p>', 1, '2024-02-03 10:57:34', '2024-02-03 10:57:34'),
(93, 'Plates & Dishes', 'plates-&-dishes', 20, 'Plates & Dishes', '<p>Plates &amp;\nDishes<br></p>', 1, '2024-02-03 11:02:39', '2024-02-03 11:02:39'),
(94, 'Glass & Jug', 'glass-&-jug', 20, 'Glass & Jug', '<p>Glass &amp;\nJug<br></p>', 1, '2024-02-03 11:03:01', '2024-02-03 11:03:01'),
(95, 'Bowls & Cups', 'bowls-&-cups', 20, 'Bowls & Cups', '<p>Bowls &amp;\nCups<br></p>', 1, '2024-02-03 11:03:26', '2024-02-03 11:03:26'),
(96, 'Tea-Set', 'tea-set', 20, 'Tea-Set', '<p>Tea-Set<br></p>', 1, '2024-02-03 11:03:49', '2024-02-03 11:03:49'),
(97, 'Coffe Mug', 'coffe-mug', 20, 'Coffe Mug', '<p>Coffe Mug<br></p>', 1, '2024-02-03 11:04:08', '2024-02-03 11:04:08'),
(98, 'Kitchen Knife', 'kitchen-knife', 21, 'Kitchen Knife', '<p><span style=\"background-color: var(--ct-card-bg);\nfont-size: var(--ct-body-font-size);\nfont-weight: var(--ct-body-font-weight);\ntext-align: var(--ct-body-text-align);\n\">Kitchen Knife</span><br></p>', 1, '2024-02-03 11:05:31', '2024-02-03 11:05:31'),
(99, 'Kitchen Scissors', 'kitchen-scissors', 21, 'Kitchen Scissors', '<p>Kitchen Scissors<br></p>', 1, '2024-02-03 11:06:06', '2024-02-03 11:06:06'),
(100, 'Spoon and Fork', 'spoon-and-fork', 21, 'Spoon and Fork', '<p>Spoon and Fork<br></p>', 1, '2024-02-03 11:06:29', '2024-02-03 11:06:29'),
(101, 'Noodles & Semai Maker', 'noodles-&-semai-maker', 22, 'Noodles & Semai Maker', '<p>Noodles &amp;\nSemai Maker<br></p>', 1, '2024-02-03 11:07:43', '2024-02-03 11:07:43'),
(102, 'Roti & Puri Maker', 'roti-&-puri-maker', 22, 'Roti & Puri Maker', '<p>Roti &amp;\nPuri Maker<br></p>', 1, '2024-02-03 11:08:20', '2024-02-03 11:08:20'),
(103, 'Biscuite/ Cake Maker', 'biscuite/-cake-maker', 22, 'Biscuite/ Cake Maker', '<p>Biscuite/ Cake Maker<br></p>', 1, '2024-02-03 11:08:55', '2024-02-03 11:08:55'),
(104, 'Dough Maker', 'dough-maker', 22, 'Dough Maker', '<p>Dough Maker<br></p>', 1, '2024-02-03 11:09:30', '2024-02-03 11:09:30'),
(105, 'Wired mouse', 'wired-mouse', 32, 'Wired mouse', '<p>Wired mouse<br></p>', 1, '2024-02-03 11:16:19', '2024-02-05 10:33:44'),
(106, 'Wireless mouse', 'wireless-mouse', 32, 'Wireless mouse', '<p>Wireless&nbsp;\nmouse<br></p>', 1, '2024-02-03 11:16:57', '2024-02-05 10:33:17'),
(107, 'Gaming Mouse', 'gaming-mouse', 32, 'Gaming Mouse', '<p>Gaming Mouse<br></p>', 1, '2024-02-03 11:17:21', '2024-02-03 11:17:21'),
(108, 'Touch Pen Mouse', 'touch-pen-mouse', 32, 'Touch Pen Mouse', '<p>Touch Pen Mouse<br></p>', 1, '2024-02-03 11:18:01', '2024-02-03 11:18:23'),
(109, 'Remote Mouse', 'remote-mouse', 32, 'Remote Mouse', '<p>Remote Mouse<br></p>', 1, '2024-02-03 11:18:52', '2024-02-03 11:18:52'),
(110, 'Wired keyboard', 'wired-keyboard', 33, 'Wired keyboard', '<p><br></p><p>Wired&nbsp;\nkeyboard</p>', 1, '2024-02-03 11:20:01', '2024-02-05 10:32:51'),
(111, 'Wireless keyboard', 'wireless-keyboard', 33, 'Wireless keyboard', '<p>Wireless&nbsp;\nkeyboard<br></p>', 1, '2024-02-03 11:20:23', '2024-02-05 10:32:25'),
(112, 'Flexible Key-Board', 'flexible-key-board', 33, 'Flexible Key-Board', '<p>Flexible Key-Board<br></p>', 1, '2024-02-03 11:20:48', '2024-02-03 11:20:48'),
(113, 'Gaming Key-Board', 'gaming-key-board', 33, 'Gaming Key-Board', '<p>Gaming Key-Board<br></p>', 1, '2024-02-03 11:21:28', '2024-02-03 11:21:28'),
(114, 'Wired headphone', 'wired-headphone', 36, 'Wired headphone', '<p>Wired&nbsp;\nheadphone<br></p>', 1, '2024-02-03 11:22:12', '2024-02-05 10:31:51'),
(115, 'Wireless headphone', 'wireless-headphone', 36, 'Wireless headphone', '<p>Wireless&nbsp;\nheadphone<br></p>', 1, '2024-02-03 11:22:57', '2024-02-05 10:31:16'),
(116, 'Modem', 'modem', 38, 'Modem', '<p>Modem<br></p>', 1, '2024-02-03 11:24:01', '2024-02-03 11:24:01'),
(117, 'Router', 'router', 38, 'Router', '<p>Router<br></p>', 1, '2024-02-03 11:24:23', '2024-02-03 11:24:23'),
(118, 'Switch', 'switch', 38, 'Switch', '<p>Switch<br></p>', 1, '2024-02-03 11:24:50', '2024-02-03 11:24:50'),
(119, 'Original Tab', 'original-tab', 39, 'Original Tab', '<p>Original&nbsp;\nTab<br></p>', 1, '2024-02-03 11:27:24', '2024-02-05 10:35:21'),
(120, 'Copy Tab', 'copy-tab', 39, 'Copy Tab', '<p>Copy&nbsp;\nTab<br></p>', 0, '2024-02-03 11:27:46', '2024-02-05 10:37:08'),
(121, 'Kids Tab', 'kids-tab', 39, 'Kids Tab', '<p>Kids Tab<br></p>', 0, '2024-02-03 11:28:14', '2024-02-05 10:37:42'),
(122, 'CC Camera', 'cc-camera', 40, 'CC Camera', '<p>CC Camera<br></p>', 1, '2024-02-03 11:29:57', '2024-02-03 11:29:57'),
(123, 'IP Camera', 'ip-camera', 40, 'IP Camera', '<p>IP Camera<br></p>', 1, '2024-02-03 11:30:38', '2024-02-03 11:30:38'),
(124, 'NVR/ DVR', 'nvr/-dvr', 40, 'NVR/ DVR', '<p>NVR/ DVR<br></p>', 1, '2024-02-03 11:30:58', '2024-02-03 11:31:13'),
(125, 'Metal Detector', 'metal-detector', 40, 'Metal Detector', '<p>Metal Detector<br></p>', 1, '2024-02-03 11:32:44', '2024-02-03 11:32:44'),
(126, 'Sony', 'sony', 41, 'Sony', '<p>Sony<br></p>', 1, '2024-02-03 11:33:35', '2024-02-03 11:33:35'),
(127, 'Walton', 'walton', 41, 'Walton', '<p>Walton<br></p>', 1, '2024-02-03 11:33:57', '2024-02-03 11:33:57'),
(128, 'LG', 'lg', 41, 'LG', '<p>LG<br></p>', 1, '2024-02-03 11:34:17', '2024-02-03 11:34:17'),
(129, '15\"-32\"', '15\"-32\"', 41, '15\"-32\"', '<p>15\"-32\"<br></p>', 1, '2024-02-03 11:34:39', '2024-02-03 11:34:39'),
(130, '33\"-55\"', '33\"-55\"', 41, '33\"-55\"', '<p>33\"-55\"<br></p>', 1, '2024-02-03 11:35:00', '2024-02-03 11:35:00'),
(131, 'Double', 'double', 48, 'Double', '<p>Double<br></p>', 1, '2024-02-03 11:41:10', '2024-02-03 11:41:10'),
(132, 'Semi-Double', 'semi-double', 48, 'Semi-Double', '<p>Semi-Double<br></p>', 1, '2024-02-03 11:42:18', '2024-02-03 11:42:18'),
(133, 'Single', 'single', 48, 'Single', '<p>Single<br></p>', 1, '2024-02-03 11:42:59', '2024-02-03 11:42:59'),
(134, '4-Pieces-Set', '4-pieces-set', 48, '4-Pieces-Set', '<p>4-Pieces-Set<br></p>', 1, '2024-02-03 11:43:30', '2024-02-03 11:43:30'),
(135, '6-Pieces-Set', '6-pieces-set', 48, '6-Pieces-Set', '<p>6-Pieces-Set<br></p>', 1, '2024-02-03 11:44:02', '2024-02-03 11:44:02'),
(136, 'Nakshi Kantha Style Bed-Sheet', 'nakshi-kantha-style-bed-sheet', 48, 'Nakshi Kantha Style Bed-Sheet', '<p>Nakshi Kantha Style Bed-Sheet<br></p>', 1, '2024-02-03 11:44:32', '2024-02-03 11:44:32'),
(137, 'Table', 'table', 49, 'Table', '<p>Table<br></p>', 1, '2024-02-03 11:45:31', '2024-02-03 11:45:31'),
(138, 'Shelf/Rack', 'shelf/rack', 49, 'Shelf/Rack', '<p>Shelf/Rack<br></p>', 1, '2024-02-03 11:46:10', '2024-02-03 11:46:10'),
(139, 'Trolley', 'trolley', 49, 'Trolley', '<p>Trolley<br></p>', 1, '2024-02-03 11:47:10', '2024-02-03 11:47:10'),
(140, 'Show-Case', 'show-case', 49, 'Show-Case', '<p>Show-Case<br></p>', 1, '2024-02-03 11:47:44', '2024-02-03 11:47:44'),
(141, 'Almirah', 'almirah', 49, 'Almirah', '<p>Almirah<br></p>', 1, '2024-02-03 11:48:09', '2024-02-03 11:48:09'),
(142, 'Wardrobe', 'wardrobe', 49, 'Wardrobe', '<p>Wardrobe<br></p>', 1, '2024-02-03 11:48:53', '2024-02-03 11:48:53'),
(143, 'Hair Styler', 'hair-styler', 55, 'Hair Styler', '<p>Hair Styler<br></p>', 1, '2024-02-03 11:50:05', '2024-02-03 11:50:05'),
(144, 'Nail Polish Styler', 'nail-polish-styler', 55, 'Nail Polish Styler', '<p>Nail Polish Styler<br></p>', 1, '2024-02-03 11:50:42', '2024-02-03 11:50:59'),
(145, 'Makeup Remover', 'makeup-remover', 55, 'Makeup Remover', '<p>Makeup Remover<br></p>', 1, '2024-02-03 11:51:29', '2024-02-03 11:51:29'),
(146, 'Shaving gel', 'shaving-gel', 55, 'Shaving gel', '<p>Shaving gel<br></p>', 1, '2024-02-03 11:51:51', '2024-02-03 11:51:51'),
(147, 'Lotion and Cream', 'lotion-and-cream', 55, 'Lotion and Cream', '<p>Lotion and Cream<br></p>', 1, '2024-02-03 11:52:21', '2024-02-03 11:52:21'),
(148, 'Origin China', 'origin-china', 55, 'Origin China', '<p>Origin China<br></p>', 1, '2024-02-03 11:52:43', '2024-02-03 11:52:43'),
(149, 'Concealer', 'concealer', 59, 'Concealer', '<p>Concealer<br></p>', 1, '2024-02-03 11:53:21', '2024-02-03 11:53:21'),
(150, 'Hair Dryer', 'hair-dryer', 59, 'Hair Dryer', '<p>Hair Dryer<br></p>', 1, '2024-02-03 11:53:42', '2024-02-03 11:53:42'),
(151, 'Origin - USA', 'origin---usa', 59, 'Origin - USA', '<p>Origin - USA<br></p>', 1, '2024-02-03 11:56:02', '2024-02-03 11:56:02');

-- --------------------------------------------------------

--
-- Table structure for table `colors`
--

CREATE TABLE `colors` (
  `id` int(10) UNSIGNED NOT NULL,
  `colorName` varchar(255) DEFAULT NULL,
  `color` varchar(255) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `colors`
--

INSERT INTO `colors` (`id`, `colorName`, `color`, `status`, `created_at`, `updated_at`) VALUES
(32, 'Aqua', '#00FFFF', '1', '2023-11-03 06:04:29', '2023-11-03 09:23:46'),
(35, 'Black', '#000000', '1', '2023-11-03 06:09:13', '2023-11-03 06:09:22'),
(36, 'Bright Blue', '#0096FF', '1', '2023-11-03 06:09:30', '2023-11-03 06:09:38'),
(39, 'Coral', '#FF7F50', '1', '2023-11-03 06:10:23', '2023-11-03 06:10:31'),
(40, 'Gray', '#999999', '1', '2023-11-03 06:10:40', '2023-11-03 06:10:48'),
(41, 'Green', '#008000', '1', '2023-11-03 06:10:57', '2023-11-03 06:11:05'),
(42, 'Hot Pink', '#FF69B4', '1', '2023-11-03 06:11:24', '2023-11-03 06:11:29'),
(44, 'Pink', '#FFC0CB', '1', '2023-11-03 06:12:03', '2023-11-03 08:50:43'),
(48, 'Magenta', '#FF00FF', '1', '2023-11-03 06:13:28', '2023-11-03 06:13:39'),
(49, 'Maroon', '#990000', '1', '2023-11-03 06:13:51', '2023-11-03 06:14:00'),
(50, 'Grass Green', '#7CFC00', '1', '2023-11-03 06:14:14', '2023-11-03 06:59:07'),
(51, 'Navy', '#000080', '1', '2023-11-03 06:14:30', '2023-11-03 06:14:41'),
(52, 'Blue', '#0000FF', '1', '2023-11-03 06:15:01', '2023-11-03 09:53:12'),
(53, 'Olive', '#808000', '1', '2023-11-03 06:15:26', '2023-11-03 06:15:37'),
(54, 'Orange', '#FFA500', '1', '2023-11-03 06:15:46', '2023-11-03 06:15:58'),
(55, 'Yellow Orange', '#FFAA33', '1', '2023-11-03 06:16:17', '2023-11-03 07:03:16'),
(56, 'Orchid', '#DA70D6', '1', '2023-11-03 06:16:35', '2023-11-03 06:16:42'),
(58, 'Purple Heart', '#8b1ec4', '1', '2023-11-03 06:17:09', '2023-11-03 06:17:20'),
(59, 'Red', '#FF0000', '1', '2023-11-03 06:17:30', '2023-11-03 06:17:42'),
(60, 'Canary Yellow', '#FFFF8F', '1', '2023-11-03 06:17:51', '2023-11-03 08:24:41'),
(61, 'Salmon', '#FA8072', '1', '2023-11-03 06:18:13', '2023-11-03 06:18:24'),
(62, 'White', '#ffffff', '1', '2023-11-03 06:18:44', '2023-11-03 06:18:52'),
(63, 'Gold', '#FFD700', '1', '2023-11-03 06:19:02', '2023-11-03 07:08:05'),
(64, 'Crimson', '#DC143C', '1', '2023-11-03 06:37:11', '2023-11-03 09:19:11'),
(65, 'Silver', '#C0C0C0', '1', '2023-11-03 06:40:45', '2023-11-03 09:11:55'),
(67, 'Light Orange', '#FFD580', '1', '2023-11-03 07:13:52', '2023-11-03 07:14:03'),
(68, 'Navajo White', '#FFDEAD', '1', '2023-11-03 07:15:18', '2023-11-03 08:16:20'),
(69, 'Pumpkin Orange', '#FF7518', '1', '2023-11-03 07:17:29', '2023-11-03 07:17:38'),
(70, 'Chocolate', '#D2691E', '1', '2023-11-03 08:01:35', '2023-11-03 08:34:09'),
(73, 'Biscuit', '#FAD7A0', '1', '2023-11-03 09:09:43', '2023-11-03 09:10:20');

-- --------------------------------------------------------

--
-- Table structure for table `contacts`
--

CREATE TABLE `contacts` (
  `id` int(10) UNSIGNED NOT NULL,
  `hotline` varchar(50) DEFAULT NULL,
  `hotmail` varchar(50) DEFAULT NULL,
  `phone` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `address` varchar(255) NOT NULL,
  `maplink` varchar(255) DEFAULT NULL,
  `status` tinyint(4) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `contacts`
--

INSERT INTO `contacts` (`id`, `hotline`, `hotmail`, `phone`, `email`, `address`, `maplink`, `status`, `created_at`, `updated_at`) VALUES
(1, '01812304010', 'signaturedigital.ltd@gmail.com', '01812304010', 'signaturedigital.ltd@gmail.com', '5/F, Girish Chakraborty Road, Mymensingh - 2200', '#', 1, '2023-01-22 10:35:29', '2025-10-23 03:36:09');

-- --------------------------------------------------------

--
-- Table structure for table `courierapis`
--

CREATE TABLE `courierapis` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `type` varchar(55) DEFAULT NULL,
  `api_key` varchar(155) DEFAULT NULL,
  `secret_key` varchar(155) DEFAULT NULL,
  `url` varchar(99) DEFAULT NULL,
  `token` text DEFAULT NULL,
  `status` varchar(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `courierapis`
--

INSERT INTO `courierapis` (`id`, `type`, `api_key`, `secret_key`, `url`, `token`, `status`, `created_at`, `updated_at`) VALUES
(1, 'steadfast', '3e10tefxzy0m7zuttkht9s1xjtuv7uct', 'zxwzea2dihacju59ux0ungrk', 'https://portal.packzy.com/api/v1/create_order', 'asdfdsfdsafdsf', '1', '2024-02-06 11:29:46', '2025-09-11 03:17:08'),
(2, 'pathao', '', '', 'https://courier-api-sandbox.pathao.com', 'wRcaibZkUdSNz2EI9ZyuXLlNrnAv0TdPUPXMnD39', '1', '2024-02-06 11:29:46', '2025-09-12 14:40:41');

-- --------------------------------------------------------

--
-- Table structure for table `create_pages`
--

CREATE TABLE `create_pages` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `status` tinyint(4) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `create_pages`
--

INSERT INTO `create_pages` (`id`, `name`, `slug`, `title`, `description`, `status`, `created_at`, `updated_at`) VALUES
(2, 'DBID - 286510318', 'dbid---286510318', 'DBID - 286510318', 'Just let us know We will Reach you', 1, '2023-10-04 07:02:30', '2024-08-15 16:57:17'),
(3, 'ABOUT US', 'about-us', 'ABOUT US', '<p class=\"MsoNormal\"><b><span style=\"font-size: 10.5pt;\nline-height: 107%;\nfont-family: Helvetica, &quot;\nsans-serif&quot;\n;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\">ABOUT US<o:p></o:p></span></b></p><p class=\"MsoNormal\" style=\"mso-margin-bottom-alt:auto;\nline-height:normal\"><span style=\"font-size: 9pt;\nfont-family: Helvetica, &quot;\nsans-serif&quot;\n;\n\">www.mauun.com is an online shop available in Dhaka, Mymensingh,\r\nChattogram .<o:p></o:p></span></p><p class=\"MsoNormal\" style=\"mso-margin-bottom-alt:auto;\nline-height:normal\"><span style=\"font-size: 9pt;\nfont-family: Helvetica, &quot;\nsans-serif&quot;\n;\n\">This Site is owned and operated by Signature Digital Limited, a company\r\nincorporated under the Companies Act, 1994, (Registration Number: C-\r\n162098/2020)<o:p></o:p></span></p><p class=\"MsoNormal\" style=\"mso-margin-bottom-alt:auto;\nline-height:normal\"><span style=\"font-size: 9pt;\nfont-family: Helvetica, &quot;\nsans-serif&quot;\n;\n\">We believe time is valuable to our fellow residents, and that they\r\nshould not have to waste hours in traffic, brave bad weather and wait in line\r\njust to buy basic necessities .<o:p></o:p></span></p><p>\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n</p><div style=\"mso-element:para-border-div;\nborder:none;\nborder-bottom:double windowtext 2.25pt;\n\r\npadding:0in 0in 1.0pt 0in\">\r\n\r\n<p class=\"MsoNormal\" style=\"mso-margin-bottom-alt:auto;\nline-height:normal;\n\r\nborder:none;\nmso-border-bottom-alt:double windowtext 2.25pt;\npadding:0in;\n\r\nmso-padding-alt:0in 0in 1.0pt 0in\"><span style=\"font-size: 9pt;\nfont-family: Helvetica, &quot;\nsans-serif&quot;\n;\n\">Our experience , strong supply\r\nteam and verified vendor we make online shop easy and safe . Hassel free time\r\nsaver will be make a new road for future .&nbsp;\n<o:p></o:p></span></p>\r\n\r\n</div>', 1, '2023-10-04 07:03:00', '2024-08-15 16:39:32'),
(5, 'Return Policy', 'return-policy', 'Return Policy', '<h3 style=\"margin: 0in 0in 13.5pt;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span lang=\"EN-GB\" style=\"font-size:14.5pt;\nline-height:\r\n107%;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\ncolor:#333333\">Returns Policy<o:p></o:p></span></h3>\r\n\r\n<h3 style=\"margin: 0in 0in 13.5pt;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span lang=\"EN-GB\" style=\"font-family: Arial, &quot;\nsans-serif&quot;\n;\ncolor: rgb(51, 51, 51);\n\">If your product is damaged, defective,\r\nincorrect or incomplete at the time of delivery, please file a return request\r\non the app or website within 14 days for Dmall items and 7 days for non-Dmall\r\nitems of the delivery date.</span><span lang=\"EN-GB\" style=\"font-size:13.5pt;\n\r\nline-height:107%;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\ncolor:#333333\"><o:p></o:p></span></h3>\r\n\r\n<ol style=\"margin-top:0in\" start=\"1\" type=\"1\">\r\n <li class=\"MsoNormal\" style=\"color: rgb(51, 51, 51);\nmargin-bottom: 0.0001pt;\nline-height: normal;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span lang=\"EN-GB\" style=\"font-size:10.5pt;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n\">The\r\n     product must be unused, unworn, unwashed and without any flaws. Fashion\r\n     products can be tried on to see if they fit and will still be considered\r\n     unworn<o:p></o:p></span></li>\r\n <li class=\"MsoNormal\" style=\"color: rgb(51, 51, 51);\nmargin-bottom: 0.0001pt;\nline-height: normal;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span lang=\"EN-GB\" style=\"font-size:10.5pt;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n\">&nbsp;\n</span></li>\r\n <ol style=\"margin-top:0in\" start=\"1\" type=\"1\">\r\n  <li class=\"MsoNormal\" style=\"color: rgb(51, 51, 51);\nmargin-bottom: 0.0001pt;\nline-height: normal;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span lang=\"EN-GB\" style=\"font-size:10.5pt;\nfont-family:\r\n      &quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n\">The product must include the original tags, user\r\n      manual, warranty cards, freebies and accessories<o:p></o:p></span></li>\r\n </ol>\r\n</ol>', 1, '2023-10-04 07:03:42', '2024-08-15 16:38:06');
INSERT INTO `create_pages` (`id`, `name`, `slug`, `title`, `description`, `status`, `created_at`, `updated_at`) VALUES
(6, 'Terms & Conditions', 'terms-&-conditions', 'Terms & Conditions', '<h1 style=\"margin: 15.75pt 0in;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span style=\"font-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\n\r\ncolor:#333333\">Terms and Conditions<o:p></o:p></span></h1><p class=\"MsoNormal\" style=\"background-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span lang=\"EN-GB\" style=\"font-size:\r\n10.5pt;\nline-height:107%;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\ncolor:#333333\">This&nbsp;\n\r\nAgreement is deemed effective upon your use of the Site which signifies your\r\nacceptance of these terms. If you do not agree to be bound by this User\r\nAgreement please do not access, register with or use this Site. This Site is\r\nowned and operated by&nbsp;\n<b>Signature Digital Limited, a company incorporated\r\nunder the Companies Act, 1994, (Registration Number: C- 162098/2020).</b></span><span lang=\"EN-GB\" style=\"font-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\ncolor:#222222\"><o:p></o:p></span></p><p class=\"MsoNormal\" style=\"background-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><b><span lang=\"EN-GB\" style=\"font-size:10.5pt;\nline-height:107%;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\n\r\ncolor:#333333\"><br>\r\n<!--[if !supportLineBreakNewLine]--><br>\r\n<!--[endif]--></span></b><span lang=\"EN-GB\" style=\"font-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\n\r\ncolor:#222222\"><o:p></o:p></span></p><p class=\"MsoNormal\" style=\"background-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span lang=\"EN-GB\" style=\"font-size:\r\n10.5pt;\nline-height:107%;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\ncolor:#333333\">The\r\nSite reserves the right to change, modify, add, or remove portions of these\r\nTerms and Conditions at any time without any prior notification. Changes will\r\nbe effective when posted on the Site with no other notice provided. Please\r\ncheck these Terms and Conditions regularly for updates. Your continued use of\r\nthe Site following the posting of changes to Terms and Conditions of use\r\nconstitutes your acceptance of those changes.<b><br>\r\n<!--[if !supportLineBreakNewLine]--><br>\r\n<!--[endif]--></b></span><span lang=\"EN-GB\" style=\"font-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\n\r\ncolor:#222222\"><o:p></o:p></span></p><p class=\"MsoNormal\" style=\"background-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span lang=\"EN-GB\" style=\"font-size:\r\n10.5pt;\nline-height:107%;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\ncolor:#333333\"><br>\r\n<!--[if !supportLineBreakNewLine]--><br>\r\n<!--[endif]--></span><span lang=\"EN-GB\" style=\"font-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\n\r\ncolor:#222222\"><o:p></o:p></span></p><p class=\"MsoNormal\" style=\"background-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span lang=\"EN-GB\" style=\"font-size:\r\n10.5pt;\nline-height:107%;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\ncolor:#333333\"><br>\r\n<!--[if !supportLineBreakNewLine]--><br>\r\n<!--[endif]--></span><span lang=\"EN-GB\" style=\"font-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\n\r\ncolor:#222222\"><o:p></o:p></span></p><h4 style=\"margin: 15.75pt 0in;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span style=\"font-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\n\r\ncolor:#333333\">CONDITIONS OF USE<o:p></o:p></span></h4><h4 style=\"margin: 15.75pt 0in;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span style=\"font-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\n\r\ncolor:#333333\">&nbsp;\n</span></h4><h4 style=\"margin: 15.75pt 0in;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span style=\"font-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\n\r\ncolor:#333333\">1. YOUR ONLINE ACCOUNT<o:p></o:p></span></h4><p class=\"MsoNormal\" style=\"background-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span lang=\"EN-GB\" style=\"font-size:\r\n10.5pt;\nline-height:107%;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\ncolor:#333333\"><br>\r\n<!--[if !supportLineBreakNewLine]--><br>\r\n<!--[endif]--><b><o:p></o:p></b></span></p><p style=\"margin: 9pt 0in;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span style=\"font-size:10.5pt;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\n\r\ncolor:#333333\">To access certain services offered by the platform, we may\r\nrequire that you create an account with us or provide personal information to\r\ncomplete the creation of an account. We may at any time in our sole and\r\nabsolute discretion, invalidate the username and/or password without giving any\r\nreason or prior notice and shall not be liable or responsible for any losses\r\nsuffered by, caused by, arising out of, in connection with or by reason of such\r\nrequest or invalidation.<br>\r\n<br>\r\nYou are responsible for maintaining the confidentiality of your user\r\nidentification, password, account details and related private information. You\r\nagree to accept this responsibility and ensure your account and its related details\r\nare maintained securely at all times and all necessary steps are taken to\r\nprevent misuse of your account. You should inform us immediately if you have\r\nany reason to believe that your password has become known to anyone else, or if\r\nthe password is being, or is likely to be, used in an unauthorized manner. You\r\nagree and acknowledge that any use of the Site and related services offered\r\nand/or any access to private information, data or communications using your\r\naccount and password shall be deemed to be either performed by you or\r\nauthorized by you as the case may be. You agree to be bound by any access of\r\nthe Site and/or use of any services offered by the Site (whether such access or\r\nuse are authorized by you or not). You agree that we shall be entitled (but not\r\nobliged) to act upon, rely on or hold you solely responsible and liable in\r\nrespect thereof as if the same were carried out or transmitted by you. You\r\nfurther agree and acknowledge that you shall be bound by and agree to fully\r\nindemnify us against any and all losses arising from the use of or access to\r\nthe Site through your account.<o:p></o:p></span></p><p class=\"MsoNormal\" style=\"background-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span lang=\"EN-GB\" style=\"font-size:\r\n10.5pt;\nline-height:107%;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\ncolor:#333333\">Please\r\nensure that the details you provide us with are correct and complete at all\r\ntimes. You are obligated to update details about your account in real time by\r\naccessing your account online. For pieces of information you are not able to\r\nupdate by accessing Your Account on the Site, you must inform us via our\r\ncustomer service communication channels to assist you with these changes. We\r\nreserve the right to refuse access to the Site, terminate accounts, remove or\r\nedit content at any time without prior notice to you. We may at any time in our\r\nsole and absolute discretion, request that you update your Personal Data or\r\nforthwith invalidate the account or related details without giving any reason\r\nor prior notice and shall not be liable or responsible for any losses suffered\r\nby or caused by you or arising out of or in connection with or by reason of\r\nsuch request or invalidation. You hereby agree to change your password from\r\ntime to time and to keep your account secure and also shall be responsible for\r\nthe confidentiality of your account and liable for any disclosure or use\r\n(whether such use is authorized&nbsp;\nor not) of the username and/or password.<br>\r\n<!--[if !supportLineBreakNewLine]--><br>\r\n<!--[endif]--></span><span lang=\"EN-GB\" style=\"font-size:12.0pt;\nline-height:107%;\n\r\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\ncolor:#222222\"><o:p></o:p></span></p><p class=\"MsoNormal\" style=\"background-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span lang=\"EN-GB\" style=\"font-size:\r\n10.5pt;\nline-height:107%;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\ncolor:#333333\"><br>\r\n<!--[if !supportLineBreakNewLine]--><br>\r\n<!--[endif]--></span><span lang=\"EN-GB\" style=\"font-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\n\r\ncolor:#222222\"><o:p></o:p></span></p><h4 style=\"margin: 15.75pt 0in;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span style=\"font-family:&quot;\ninherit&quot;\n,&quot;\nserif&quot;\n;\n\r\nmso-bidi-font-family:Arial;\ncolor:#333333\">2. PRIVACY<o:p></o:p></span></h4><p style=\"margin: 9pt 0in;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span style=\"font-size:10.5pt;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\n\r\ncolor:#333333\">Please review our Privacy Agreement, which also governs your\r\nvisit to the Site. The personal information / data provided to us by you or\r\nyour use of the Site will be treated as strictly confidential, in accordance\r\nwith the Privacy Agreement and applicable laws and regulations. If you object\r\nto your information being transferred or used in the manner specified in the\r\nPrivacy Agreement, please do not use the Site.<o:p></o:p></span></p><p class=\"MsoNormal\" style=\"background-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span lang=\"EN-GB\" style=\"font-size:\r\n10.5pt;\nline-height:107%;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\ncolor:#333333\"><br>\r\n<br>\r\n<!--[if !supportLineBreakNewLine]--><br>\r\n<!--[endif]--><o:p></o:p></span></p><h4 style=\"margin: 15.75pt 0in;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span style=\"font-family:&quot;\ninherit&quot;\n,&quot;\nserif&quot;\n;\n\r\nmso-bidi-font-family:Arial;\ncolor:#333333\">3. PLATFORM FOR COMMUNICATION<o:p></o:p></span></h4><p style=\"margin: 9pt 0in;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span style=\"font-size:10.5pt;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\n\r\ncolor:#333333\">You agree, understand and acknowledge that the Site is an online\r\nplatform that enables you to purchase products listed at the price indicated\r\ntherein at any time from any location using a payment method of your choice.\r\nYou further agree and acknowledge that we are only a facilitator and cannot be\r\na party to or control in any manner any transactions on the Site or on a\r\npayment gateway as made available to you by an independent service provider.\r\nAccordingly, the contract of sale of products on the Site shall be a strictly\r\nbipartite contract between you and the sellers on our Site while the payment\r\nprocessing occurs between you, the service provider and in case of prepayments\r\nwith electronic cards your issuer bank. Accordingly, the contract of payment on\r\nthe Site shall be strictly a bipartite contract between you and the service\r\nprovider as listed on our Site.<o:p></o:p></span></p><p class=\"MsoNormal\" style=\"background-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span lang=\"EN-GB\" style=\"font-size:\r\n10.5pt;\nline-height:107%;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\ncolor:#333333\"><br>\r\n<br>\r\n<!--[if !supportLineBreakNewLine]--><br>\r\n<!--[endif]--><o:p></o:p></span></p><h4 style=\"margin: 15.75pt 0in;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span style=\"font-family:&quot;\ninherit&quot;\n,&quot;\nserif&quot;\n;\n\r\nmso-bidi-font-family:Arial;\ncolor:#333333\">4. CONTINUED AVAILABILITY OF THE SITE<o:p></o:p></span></h4><p style=\"margin: 9pt 0in;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span style=\"font-size:10.5pt;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\n\r\ncolor:#333333\">We will do our utmost to ensure that access to the Site is\r\nconsistently available and is uninterrupted and error-free. However, due to the\r\nnature of the Internet and the nature of the Site, this cannot be guaranteed.\r\nAdditionally, your access to the Site may also be occasionally suspended or\r\nrestricted to allow for repairs, maintenance, or the introduction of new\r\nfacilities or services at any time without prior notice. We will attempt to\r\nlimit the frequency and duration of any such suspension or restriction.<o:p></o:p></span></p><p class=\"MsoNormal\" style=\"background-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span lang=\"EN-GB\" style=\"font-size:\r\n10.5pt;\nline-height:107%;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\ncolor:#333333\"><br>\r\n<br>\r\n<!--[if !supportLineBreakNewLine]--><br>\r\n<!--[endif]--><o:p></o:p></span></p><h4 style=\"margin: 15.75pt 0in;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span style=\"font-family:&quot;\ninherit&quot;\n,&quot;\nserif&quot;\n;\n\r\nmso-bidi-font-family:Arial;\ncolor:#333333\">5. LICENSE TO ACCESS THE SITE<o:p></o:p></span></h4><p style=\"margin: 9pt 0in;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span style=\"font-size:10.5pt;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\n\r\ncolor:#333333\">We require that by accessing the Site, you confirm that you can\r\nform legally binding contracts and therefore you confirm that you are at least\r\n18 years of age or are accessing the Site under the supervision of a parent or\r\nlegal guardian. We grant you a non-transferable, revocable and non-exclusive\r\nlicense to use the Site, in accordance with the Terms and Conditions described\r\nherein, for the purposes of shopping for personal items and services as listed\r\nto be sold on the Site. Commercial use or use on behalf of any third party is\r\nprohibited, except as explicitly permitted by us in advance. If you are\r\nregistering as a business entity, you represent that you have the authority to\r\nbind that entity to this User Agreement and that you and the business entity\r\nwill comply with all applicable laws relating to online trading. No person or\r\nbusiness entity may register as a member of the Site more than once. Any breach\r\nof these Terms and Conditions shall result in the immediate revocation of the\r\nlicense granted in this paragraph without notice to you.<br>\r\n<br>\r\nContent provided on this Site is solely for informational purposes. Product\r\nrepresentations including price, available stock, features, add-ons and any\r\nother details as expressed on this Site are the responsibility of the vendors\r\ndisplaying them and is not guaranteed as completely accurate by us. Submissions\r\nor opinions expressed on this Site are those of the individual(s) posting such\r\ncontent and may not reflect our opinions.<br>\r\n<br>\r\nWe grant you a limited license to access and make personal use of this Site,\r\nbut not to download (excluding page caches) or modify the Site or any portion\r\nof it in any manner. This license does not include any resale or commercial use\r\nof this Site or its contents;\nany collection and use of any product listings,\r\ndescriptions, or prices;\nany derivative use of this Site or its contents;\nany\r\ndownloading or copying of account information for the benefit of another seller;\n\r\nor any use of data mining, robots, or similar data gathering and extraction\r\ntools.<br>\r\n<br>\r\nThis Site or any portion of it (including but not limited to any copyrighted\r\nmaterial, trademarks, or other proprietary information) may not be reproduced,\r\nduplicated, copied, sold, resold, visited, distributed or otherwise exploited\r\nfor any commercial purpose without express written consent by us as may be\r\napplicable.<br>\r\n<br>\r\nYou may not frame or use framing techniques to enclose any trademark, logo, or\r\nother proprietary information (including images, text, page layout, or form)\r\nwithout our express written consent. You may not use any meta tags or any other\r\ntext utilizing our name or trademark without our express written consent, as\r\napplicable. Any unauthorized use terminates the permission or license granted\r\nby us to you for access to the Site with no prior notice. You may not use our\r\nlogo or other proprietary graphic or trademark as part of an external link for\r\ncommercial or other purposes without our express written consent, as may be\r\napplicable.<br>\r\n<br>\r\nYou agree and undertake not to perform restricted activities listed within this\r\nsection;\nundertaking these activities will result in an immediate cancellation\r\nof your account, services, reviews, orders or any existing incomplete transaction\r\nwith us and in severe cases may also result in legal action:<br>\r\n<!--[if !supportLineBreakNewLine]--><br>\r\n<!--[endif]--><o:p></o:p></span></p><p class=\"MsoNormal\" style=\"margin: 0in 0in 0.0001pt;\ntext-indent: -0.25in;\nline-height: normal;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><!--[if !supportLists]--><span lang=\"EN-GB\" style=\"font-size:10.0pt;\nmso-bidi-font-size:10.5pt;\nfont-family:Symbol;\n\r\nmso-fareast-font-family:Symbol;\nmso-bidi-font-family:Symbol;\ncolor:#333333\">·<span style=\"font-variant-numeric: normal;\nfont-variant-east-asian: normal;\nfont-variant-alternates: normal;\nfont-size-adjust: none;\nfont-kerning: auto;\nfont-optical-sizing: auto;\nfont-feature-settings: normal;\nfont-variation-settings: normal;\nfont-variant-position: normal;\nfont-stretch: normal;\nfont-size: 7pt;\nline-height: normal;\nfont-family: &quot;\nTimes New Roman&quot;\n;\n\">&nbsp;\n&nbsp;\n&nbsp;\n&nbsp;\n&nbsp;\n&nbsp;\n&nbsp;\n&nbsp;\n\r\n</span></span><!--[endif]--><span lang=\"EN-GB\" style=\"font-size:10.5pt;\n\r\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\ncolor:#333333\">Refusal to comply with the\r\nTerms and Conditions described herein or any other guidelines and policies\r\nrelated to the use of the Site as available on the Site at all times.<o:p></o:p></span></p><p class=\"MsoNormal\" style=\"margin: 0in 0in 0.0001pt;\ntext-indent: -0.25in;\nline-height: normal;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><!--[if !supportLists]--><span lang=\"EN-GB\" style=\"font-size:10.0pt;\nmso-bidi-font-size:10.5pt;\nfont-family:Symbol;\n\r\nmso-fareast-font-family:Symbol;\nmso-bidi-font-family:Symbol;\ncolor:#333333\">·<span style=\"font-variant-numeric: normal;\nfont-variant-east-asian: normal;\nfont-variant-alternates: normal;\nfont-size-adjust: none;\nfont-kerning: auto;\nfont-optical-sizing: auto;\nfont-feature-settings: normal;\nfont-variation-settings: normal;\nfont-variant-position: normal;\nfont-stretch: normal;\nfont-size: 7pt;\nline-height: normal;\nfont-family: &quot;\nTimes New Roman&quot;\n;\n\">&nbsp;\n&nbsp;\n&nbsp;\n&nbsp;\n&nbsp;\n&nbsp;\n&nbsp;\n&nbsp;\n\r\n</span></span><!--[endif]--><span lang=\"EN-GB\" style=\"font-size:10.5pt;\n\r\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\ncolor:#333333\">Impersonate any person or\r\nentity or to falsely state or otherwise misrepresent your affiliation with any\r\nperson or entity.<o:p></o:p></span></p><p class=\"MsoNormal\" style=\"margin: 0in 0in 0.0001pt;\ntext-indent: -0.25in;\nline-height: normal;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><!--[if !supportLists]--><span lang=\"EN-GB\" style=\"font-size:10.0pt;\nmso-bidi-font-size:10.5pt;\nfont-family:Symbol;\n\r\nmso-fareast-font-family:Symbol;\nmso-bidi-font-family:Symbol;\ncolor:#333333\">·<span style=\"font-variant-numeric: normal;\nfont-variant-east-asian: normal;\nfont-variant-alternates: normal;\nfont-size-adjust: none;\nfont-kerning: auto;\nfont-optical-sizing: auto;\nfont-feature-settings: normal;\nfont-variation-settings: normal;\nfont-variant-position: normal;\nfont-stretch: normal;\nfont-size: 7pt;\nline-height: normal;\nfont-family: &quot;\nTimes New Roman&quot;\n;\n\">&nbsp;\n&nbsp;\n&nbsp;\n&nbsp;\n&nbsp;\n&nbsp;\n&nbsp;\n&nbsp;\n\r\n</span></span><!--[endif]--><span lang=\"EN-GB\" style=\"font-size:10.5pt;\n\r\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\ncolor:#333333\">Use the Site for illegal\r\npurposes.<o:p></o:p></span></p><p class=\"MsoNormal\" style=\"margin: 0in 0in 0.0001pt;\ntext-indent: -0.25in;\nline-height: normal;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><!--[if !supportLists]--><span lang=\"EN-GB\" style=\"font-size:10.0pt;\nmso-bidi-font-size:10.5pt;\nfont-family:Symbol;\n\r\nmso-fareast-font-family:Symbol;\nmso-bidi-font-family:Symbol;\ncolor:#333333\">·<span style=\"font-variant-numeric: normal;\nfont-variant-east-asian: normal;\nfont-variant-alternates: normal;\nfont-size-adjust: none;\nfont-kerning: auto;\nfont-optical-sizing: auto;\nfont-feature-settings: normal;\nfont-variation-settings: normal;\nfont-variant-position: normal;\nfont-stretch: normal;\nfont-size: 7pt;\nline-height: normal;\nfont-family: &quot;\nTimes New Roman&quot;\n;\n\">&nbsp;\n&nbsp;\n&nbsp;\n&nbsp;\n&nbsp;\n&nbsp;\n&nbsp;\n&nbsp;\n\r\n</span></span><!--[endif]--><span lang=\"EN-GB\" style=\"font-size:10.5pt;\n\r\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\ncolor:#333333\">Attempt to gain unauthorized\r\naccess to or otherwise interfere or disrupt other computer systems or networks\r\nconnected to the Platform or Services.<o:p></o:p></span></p><p class=\"MsoNormal\" style=\"margin: 0in 0in 0.0001pt;\ntext-indent: -0.25in;\nline-height: normal;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><!--[if !supportLists]--><span lang=\"EN-GB\" style=\"font-size:10.0pt;\nmso-bidi-font-size:10.5pt;\nfont-family:Symbol;\n\r\nmso-fareast-font-family:Symbol;\nmso-bidi-font-family:Symbol;\ncolor:#333333\">·<span style=\"font-variant-numeric: normal;\nfont-variant-east-asian: normal;\nfont-variant-alternates: normal;\nfont-size-adjust: none;\nfont-kerning: auto;\nfont-optical-sizing: auto;\nfont-feature-settings: normal;\nfont-variation-settings: normal;\nfont-variant-position: normal;\nfont-stretch: normal;\nfont-size: 7pt;\nline-height: normal;\nfont-family: &quot;\nTimes New Roman&quot;\n;\n\">&nbsp;\n&nbsp;\n&nbsp;\n&nbsp;\n&nbsp;\n&nbsp;\n&nbsp;\n&nbsp;\n\r\n</span></span><!--[endif]--><span lang=\"EN-GB\" style=\"font-size:10.5pt;\n\r\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\ncolor:#333333\">Interfere with another’s\r\nutilization and enjoyment of the Site;\n<o:p></o:p></span></p><p class=\"MsoNormal\" style=\"margin: 0in 0in 0.0001pt;\ntext-indent: -0.25in;\nline-height: normal;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><!--[if !supportLists]--><span lang=\"EN-GB\" style=\"font-size:10.0pt;\nmso-bidi-font-size:10.5pt;\nfont-family:Symbol;\n\r\nmso-fareast-font-family:Symbol;\nmso-bidi-font-family:Symbol;\ncolor:#333333\">·<span style=\"font-variant-numeric: normal;\nfont-variant-east-asian: normal;\nfont-variant-alternates: normal;\nfont-size-adjust: none;\nfont-kerning: auto;\nfont-optical-sizing: auto;\nfont-feature-settings: normal;\nfont-variation-settings: normal;\nfont-variant-position: normal;\nfont-stretch: normal;\nfont-size: 7pt;\nline-height: normal;\nfont-family: &quot;\nTimes New Roman&quot;\n;\n\">&nbsp;\n&nbsp;\n&nbsp;\n&nbsp;\n&nbsp;\n&nbsp;\n&nbsp;\n&nbsp;\n\r\n</span></span><!--[endif]--><span lang=\"EN-GB\" style=\"font-size:10.5pt;\n\r\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\ncolor:#333333\">Post, promote or transmit\r\nthrough the Site any prohibited materials as deemed illegal by The People\'s\r\nRepublic of Bangladesh.<o:p></o:p></span></p><p class=\"MsoNormal\" style=\"margin: 0in 0in 0.0001pt;\ntext-indent: -0.25in;\nline-height: normal;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><!--[if !supportLists]--><span lang=\"EN-GB\" style=\"font-size:10.0pt;\nmso-bidi-font-size:10.5pt;\nfont-family:Symbol;\n\r\nmso-fareast-font-family:Symbol;\nmso-bidi-font-family:Symbol;\ncolor:#333333\">·<span style=\"font-variant-numeric: normal;\nfont-variant-east-asian: normal;\nfont-variant-alternates: normal;\nfont-size-adjust: none;\nfont-kerning: auto;\nfont-optical-sizing: auto;\nfont-feature-settings: normal;\nfont-variation-settings: normal;\nfont-variant-position: normal;\nfont-stretch: normal;\nfont-size: 7pt;\nline-height: normal;\nfont-family: &quot;\nTimes New Roman&quot;\n;\n\">&nbsp;\n&nbsp;\n&nbsp;\n&nbsp;\n&nbsp;\n&nbsp;\n&nbsp;\n&nbsp;\n\r\n</span></span><!--[endif]--><span lang=\"EN-GB\" style=\"font-size:10.5pt;\n\r\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\ncolor:#333333\">Use or upload, in any way, any\r\nsoftware or material that contains, or which you have reason to suspect that\r\ncontains, viruses, damaging components, malicious code or harmful components\r\nwhich may impair or corrupt the Site’s data or damage or interfere with the\r\noperation of another Customer’s computer or mobile device or the Site and use\r\nthe Site other than in conformance with the acceptable use policies of any\r\nconnected computer networks, any applicable Internet standards and any other\r\napplicable laws.<o:p></o:p></span></p><p class=\"MsoNormal\" style=\"background-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span lang=\"EN-GB\" style=\"font-size:\r\n10.5pt;\nline-height:107%;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\ncolor:#333333\"><br>\r\n<br>\r\n<!--[if !supportLineBreakNewLine]--><br>\r\n<!--[endif]--><o:p></o:p></span></p><h4 style=\"margin: 15.75pt 0in;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span style=\"font-family:&quot;\ninherit&quot;\n,&quot;\nserif&quot;\n;\n\r\nmso-bidi-font-family:Arial;\ncolor:#333333\">6. YOUR CONDUCT<o:p></o:p></span></h4><p style=\"margin: 9pt 0in;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span style=\"font-size:10.5pt;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\n\r\ncolor:#333333\">You must not use the website in any way that causes, or is\r\nlikely to cause, the Site or access to it to be interrupted, damaged or\r\nimpaired in any way. You must not engage in activities that could harm or\r\npotentially harm the Site, its employees, officers, representatives,\r\nstakeholders or any other party directly or indirectly associated with the Site\r\nor access to it to be interrupted, damaged or impaired in any way. You\r\nunderstand that you, and not us, are responsible for all electronic\r\ncommunications and content sent from your computer to us and you must use the\r\nSite for lawful purposes only. You are strictly prohibited from using the Site<br>\r\n<!--[if !supportLineBreakNewLine]--><br>\r\n<!--[endif]--><o:p></o:p></span></p><ul style=\"margin-top:0in\" type=\"disc\">\r\n <li class=\"MsoNormal\" style=\"color: rgb(51, 51, 51);\nmargin-bottom: 0.0001pt;\nline-height: normal;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span lang=\"EN-GB\" style=\"font-size:10.5pt;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n\">for\r\n     fraudulent purposes, or in connection with a criminal offense or other\r\n     unlawful activity<o:p></o:p></span></li>\r\n <li class=\"MsoNormal\" style=\"color: rgb(51, 51, 51);\nmargin-bottom: 0.0001pt;\nline-height: normal;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span lang=\"EN-GB\" style=\"font-size:10.5pt;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n\">to\r\n     send, use or reuse any material that does not belong to you;\nor is\r\n     illegal, offensive (including but not limited to material that is sexually\r\n     explicit content or which promotes racism, bigotry, hatred or physical\r\n     harm), deceptive, misleading, abusive, indecent, harassing, blasphemous,\r\n     defamatory, libellous, obscene, pornographic, paedophilic or menacing;\n\r\n     ethnically objectionable, disparaging or in breach of copyright,\r\n     trademark, confidentiality, privacy or any other proprietary information\r\n     or right;\nor is otherwise injurious to third parties;\nor relates to or\r\n     promotes money laundering or gambling;\nor is harmful to minors in any way;\n\r\n     or impersonates another person;\nor threatens the unity, integrity,\r\n     security or sovereignty of Bangladesh or friendly relations with foreign\r\n     States;\nor objectionable or otherwise unlawful in any manner whatsoever;\n\r\n     or which consists of or contains software viruses, political campaigning,\r\n     commercial solicitation, chain letters, mass mailings or any \"spam”<o:p></o:p></span></li>\r\n <li class=\"MsoNormal\" style=\"color: rgb(51, 51, 51);\nmargin-bottom: 0.0001pt;\nline-height: normal;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span lang=\"EN-GB\" style=\"font-size:10.5pt;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n\">Use\r\n     the Site for illegal purposes.<o:p></o:p></span></li>\r\n <li class=\"MsoNormal\" style=\"color: rgb(51, 51, 51);\nmargin-bottom: 0.0001pt;\nline-height: normal;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span lang=\"EN-GB\" style=\"font-size:10.5pt;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n\">to\r\n     cause annoyance, inconvenience or needless anxiety<o:p></o:p></span></li>\r\n <li class=\"MsoNormal\" style=\"color: rgb(51, 51, 51);\nmargin-bottom: 0.0001pt;\nline-height: normal;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span lang=\"EN-GB\" style=\"font-size:10.5pt;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n\">for\r\n     any other purposes that is other than what is intended by us<o:p></o:p></span></li>\r\n</ul><p class=\"MsoNormal\" style=\"background-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span lang=\"EN-GB\" style=\"font-size:\r\n10.5pt;\nline-height:107%;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\ncolor:#333333\"><br>\r\n<br>\r\n<!--[if !supportLineBreakNewLine]--><br>\r\n<!--[endif]--><o:p></o:p></span></p><h4 style=\"margin: 15.75pt 0in;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span style=\"font-family:&quot;\ninherit&quot;\n,&quot;\nserif&quot;\n;\n\r\nmso-bidi-font-family:Arial;\ncolor:#333333\">7. YOUR SUBMISSION<o:p></o:p></span></h4><p style=\"margin: 9pt 0in;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span style=\"font-size:10.5pt;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\n\r\ncolor:#333333\">Anything that you submit to the Site and/or provide to us,\r\nincluding but not limited to, questions, reviews, comments, and suggestions\r\n(collectively, \"Submissions\") will become our sole and exclusive\r\nproperty and shall not be returned to you. In addition to the rights applicable\r\nto any Submission, when you post comments or reviews to the Site, you also\r\ngrant us the right to use the name that you submit, in connection with such\r\nreview, comment, or other content. You shall not use a false e-mail address,\r\npretend to be someone other than yourself or otherwise mislead us or third\r\nparties as to the origin of any Submissions. We may, but shall not be obligated\r\nto, remove or edit any Submissions without any notice or legal course\r\napplicable to us in this regard.<o:p></o:p></span></p><p class=\"MsoNormal\" style=\"background-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span lang=\"EN-GB\" style=\"font-size:\r\n10.5pt;\nline-height:107%;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\ncolor:#333333\"><br>\r\n<!--[if !supportLineBreakNewLine]--><br>\r\n<!--[endif]--><o:p></o:p></span></p><h4 style=\"margin: 15.75pt 0in;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span style=\"font-family:&quot;\ninherit&quot;\n,&quot;\nserif&quot;\n;\n\r\nmso-bidi-font-family:Arial;\ncolor:#333333\">8. CLAIMS AGAINST OBJECTIONABLE\r\nCONTENT<o:p></o:p></span></h4><p style=\"margin: 9pt 0in;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span style=\"font-size:10.5pt;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\n\r\ncolor:#333333\">We list thousands of products for sale offered by numerous\r\nsellers on the Site and host multiple comments on listings, it is not possible\r\nfor us to be aware of the contents of each product listed for sale, or each\r\ncomment or review that is displayed. Accordingly, we operate on a \"claim,\r\nreview and takedown\" basis. If you believe that any content on the Site is\r\nillegal, offensive (including but not limited to material that is sexually\r\nexplicit content or which promotes racism, bigotry, hatred or physical harm),\r\ndeceptive, misleading, abusive, indecent, harassing, blasphemous, defamatory,\r\nlibellous, obscene, pornographic, paedophilic or menacing;\nethnically\r\nobjectionable, disparaging;\nor is otherwise injurious to third parties;\nor\r\nrelates to or promotes money laundering or gambling;\nor is harmful to minors in\r\nany way;\nor impersonates another person;\nor threatens the unity, integrity,\r\nsecurity or sovereignty of Bangladesh or friendly relations with foreign\r\nStates;\nor objectionable or otherwise unlawful in any manner whatsoever;\nor\r\nwhich consists of or contains software viruses, (\" objectionable content \"),\r\nplease notify us immediately by following by writing to us on&nbsp;\n</span><span style=\"font-size:10.5pt;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n\"><a href=\"mailto:signaturedigital.ltd@gmail.com\">signaturedigital.ltd@gmail.com</a><span style=\"color:#333333\">. We will make all practical endeavours to investigate\r\nand remove valid objectionable content complained about within a reasonable\r\namount of time.<br>\r\n<br>\r\nPlease ensure to provide your name, address, contact information and as many\r\nrelevant details of the claim including name of objectionable content party,\r\ninstances of objection, proof of objection amongst other. Please note that\r\nproviding incomplete details will render your claim invalid and unusable for\r\nlegal purposes.<o:p></o:p></span></span></p><p class=\"MsoNormal\" style=\"background-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span lang=\"EN-GB\" style=\"font-size:\r\n10.5pt;\nline-height:107%;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\ncolor:#333333\"><br>\r\n<br>\r\n<!--[if !supportLineBreakNewLine]--><br>\r\n<!--[endif]--><o:p></o:p></span></p><h4 style=\"margin: 15.75pt 0in;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span style=\"font-family:&quot;\ninherit&quot;\n,&quot;\nserif&quot;\n;\n\r\nmso-bidi-font-family:Arial;\ncolor:#333333\">9. CLAIMS AGAINST INFRINGING CONTENT<o:p></o:p></span></h4><p style=\"margin: 9pt 0in;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span style=\"font-size:10.5pt;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\n\r\ncolor:#333333\">We respect the intellectual property of others. If you believe\r\nthat your intellectual property rights have been used in a way that gives rise\r\nto concerns of infringement, please write to us at&nbsp;\n&nbsp;\n</span><a href=\"mailto:signaturedigital.ltd@gmail.com\" target=\"_blank\"><span style=\"font-size:10.5pt;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\ncolor:#1155CC\">signaturedigital.ltd@gmail.com</span></a><span style=\"font-size:10.5pt;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\ncolor:#333333\">&nbsp;\nand\r\nwe will make all reasonable efforts to address your concern within a reasonable\r\namount of time. Please ensure to provide your name, address, contact\r\ninformation and as many relevant details of the claim including name of\r\ninfringing party, instances of infringement, proof of infringement amongst\r\nother. Please note that providing incomplete details will render your claim\r\ninvalid and unusable for legal purposes. In addition, providing false or\r\nmisleading information may be considered a legal offense and may be followed by\r\nlegal proceedings.<br>\r\n<br>\r\nWe also respect a manufacturer\'s right to enter into exclusive distribution or\r\nresale agreements for its products. However, violations of such agreements do\r\nnot constitute intellectual property rights infringement. As the enforcement of\r\nthese agreements is a matter between the manufacturer, distributor and/or\r\nrespective reseller, it would not be appropriate for us to assist in the\r\nenforcement of such activities. While we cannot provide legal advice, nor share\r\nprivate information as protected by the law, we recommend that any questions or\r\nconcerns regarding your rights may be routed to a legal specialist.<o:p></o:p></span></p><p class=\"MsoNormal\" style=\"background-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span lang=\"EN-GB\" style=\"font-size:\r\n10.5pt;\nline-height:107%;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\ncolor:#333333\"><br>\r\n<br>\r\n<!--[if !supportLineBreakNewLine]--><br>\r\n<!--[endif]--><o:p></o:p></span></p><h4 style=\"margin: 15.75pt 0in;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span style=\"font-family:&quot;\ninherit&quot;\n,&quot;\nserif&quot;\n;\n\r\nmso-bidi-font-family:Arial;\ncolor:#333333\">10. TRADEMARKS AND COPYRIGHTS<o:p></o:p></span></h4><p style=\"margin: 9pt 0in;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span style=\"font-size:10.5pt;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n\"><a href=\"file:///C:/Users/GTC/Desktop/mauun.com\">MAUUN.COM</a><span style=\"color:#333333\">, mauun logo and\r\nother marks indicated on our Site are trademarks or registered trademarks in\r\nthe relevant jurisdiction(s). Our graphics, logos, page headers, button icons,\r\nscripts and service names are the trademarks or trade dress and may not be used\r\nin connection with any product or service that does not belong to us or in any\r\nmanner that is likely to cause confusion among customers, or in any manner that\r\ndisparages or discredits us. All other trademarks that appear on this Site are\r\nthe property of their respective owners, who may or may not be affiliated with,\r\nconnected to, or sponsored by us.<br>\r\n<br>\r\nAll intellectual property rights, whether registered or unregistered, in the\r\nSite, information content on the Site and all the website design, including,\r\nbut not limited to text, graphics, software, photos, video, music, sound, and\r\ntheir selection and arrangement, and all software compilations, underlying\r\nsource code and software shall remain our property. The entire contents of the\r\nSite also are protected by copyright as a collective work under Bangladeshi\r\ncopyright laws and international conventions. All rights are reserved.<o:p></o:p></span></span></p><p class=\"MsoNormal\" style=\"background-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span lang=\"EN-GB\" style=\"font-size:\r\n10.5pt;\nline-height:107%;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\ncolor:#333333\"><br><br></span></p><p class=\"MsoNormal\" style=\"margin: 0in 0in 0.0001pt;\ntext-indent: -0.25in;\nline-height: normal;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span lang=\"EN-GB\" style=\"font-size:10.5pt;\n\r\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\ncolor:#333333\"><o:p></o:p></span></p>', 1, '2023-10-04 07:04:05', '2024-08-15 16:37:31');
INSERT INTO `create_pages` (`id`, `name`, `slug`, `title`, `description`, `status`, `created_at`, `updated_at`) VALUES
(7, 'Privacy Policy', 'privacy-policy', 'Privacy Policy', '<p class=\"MsoNormal\" style=\"margin: 15.75pt 0in;\nline-height: normal;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><b><span style=\"font-size:24.0pt;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\nmso-fareast-font-family:\r\n&quot;\nTimes New Roman&quot;\n;\ncolor:#333333;\nmso-font-kerning:18.0pt;\nmso-ansi-language:EN-US\">Privacy\r\nPolicy<o:p></o:p></span></b></p>\r\n\r\n<p class=\"MsoNormal\" style=\"margin-bottom: 0.0001pt;\nline-height: normal;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span style=\"font-size:10.5pt;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\n\r\nmso-fareast-font-family:&quot;\nTimes New Roman&quot;\n;\ncolor:#333333;\nmso-ansi-language:EN-US\">Welcome\r\nto the&nbsp;\n</span><span lang=\"EN-GB\"><a href=\"http://mauun.com/\" target=\"_blank\"><span lang=\"EN-US\" style=\"font-size:10.5pt;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\nmso-fareast-font-family:\r\n&quot;\nTimes New Roman&quot;\n;\ncolor:#1155CC;\nmso-ansi-language:EN-US\">mauun.com</span></a></span><span style=\"font-size:10.5pt;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\nmso-fareast-font-family:\r\n&quot;\nTimes New Roman&quot;\n;\ncolor:#333333;\nmso-ansi-language:EN-US\">&nbsp;\nwebsite (the\r\n\"Site\") operated by <a href=\"https://www.signaturedigital.com.bd/\">Signature\r\nDigital Ltd</a>. We respect your privacy and want to protect your personal\r\ninformation. To learn more, please read this Privacy Policy.<br>\r\n<br>\r\nThis Privacy Policy explains how we collect, use and (under certain conditions)\r\ndisclose your personal information. This Privacy Policy also explains the steps\r\nwe have taken to secure your personal information. Finally, this Privacy Policy\r\nexplains your options regarding the collection, use and disclosure of your\r\npersonal information. By visiting the Site directly or through another site,\r\nyou accept the practices described in this Policy.<br>\r\n<br>\r\nData protection is a matter of trust and your privacy is important to us. We\r\nshall therefore only use your name and other information which relates to you\r\nin the manner set out in this Privacy Policy. We will only collect information\r\nwhere it is necessary for us to do so and we will only collect information if\r\nit is relevant to our dealings with you.<br>\r\n<br>\r\nWe will only keep your information for as long as we are either required to by\r\nlaw or as is relevant for the purposes for which it was collected.<br>\r\n<br>\r\nYou can visit the Site and browse without having to provide personal details.\r\nDuring your visit to the Site you remain anonymous and at no time can we\r\nidentify you unless you have an account on the Site and log on with your user\r\nname and password.</span><span style=\"font-size:12.0pt;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\n\r\nmso-fareast-font-family:&quot;\nTimes New Roman&quot;\n;\ncolor:#222222;\nmso-ansi-language:EN-US\"><o:p></o:p></span></p>\r\n\r\n<p class=\"MsoNormal\" style=\"margin-bottom: 0.0001pt;\nline-height: normal;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span style=\"font-size:12.0pt;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\n\r\nmso-fareast-font-family:&quot;\nTimes New Roman&quot;\n;\ncolor:#222222;\nmso-ansi-language:EN-US\">&nbsp;\n</span></p>\r\n\r\n<p class=\"MsoNormal\" style=\"margin: 15.75pt 0in;\nline-height: normal;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><b><span style=\"font-size:12.0pt;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\nmso-fareast-font-family:\r\n&quot;\nTimes New Roman&quot;\n;\ncolor:#333333;\nmso-ansi-language:EN-US\">Data that we collect<o:p></o:p></span></b></p>\r\n\r\n<p class=\"MsoNormal\" style=\"margin: 9pt 0in;\nline-height: normal;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span style=\"font-size:\r\n10.5pt;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\nmso-fareast-font-family:&quot;\nTimes New Roman&quot;\n;\n\r\ncolor:#333333;\nmso-ansi-language:EN-US\">We may collect various pieces of\r\ninformation if you seek to place an order for a product with us on the Site.<br>\r\n<br>\r\nWe collect, store and process your data for processing your purchase on the\r\nSite and any possible later claims, and to provide you with our services. We\r\nmay collect personal information including, but not limited to, your title,\r\nname, gender, date of birth, email address, postal address, delivery address\r\n(if different), telephone number, mobile number, fax number, payment details,\r\npayment card details or bank account details.<br>\r\n<br>\r\nWe will use the information you provide to enable us to process your orders and\r\nto provide you with the services and information offered through our website\r\nand which you request. Further, we will use the information you provide to\r\nadminister your account with us;\nverify and carry out financial transactions in\r\nrelation to payments you make;\naudit the downloading of data from our website;\n\r\nimprove the layout and/or content of the pages of our website and customize\r\nthem for users;\nidentify visitors on our website;\ncarry out research on our\r\nusers\' demographics;\nsend you information we think you may find useful or which\r\nyou have requested from us, including information about our products and\r\nservices, provided you have indicated that you have not objected to being\r\ncontacted for these purposes. Subject to obtaining your consent we may contact\r\nyou by email with details of other products and services. If you prefer not to\r\nreceive any marketing communications from us, you can opt out at any time.<br>\r\n<br>\r\nWe may pass your name and address on to a third party in order to make delivery\r\nof the product to you (for example to our courier or supplier). You must only\r\nsubmit to us the Site information which is accurate and not misleading and you\r\nmust keep it up to date and inform us of changes.<br>\r\n<br>\r\nYour actual order details may be stored with us but for security reasons cannot\r\nbe retrieved directly by us. However, you may access this information by\r\nlogging into your account on the Site. Here you can view the details of your\r\norders that have been completed, those which are open and those which are\r\nshortly to be dispatched and administer your address details, bank details (\r\nfor refund purposes) and any newsletter to which you may have subscribed. You\r\nundertake to treat the personal access data confidentially and not make it\r\navailable to unauthorized third parties. We cannot assume any liability for\r\nmisuse of passwords unless this misuse is our fault.<o:p></o:p></span></p>\r\n\r\n<p class=\"MsoNormal\" style=\"margin: 9pt 0in;\nline-height: normal;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span style=\"font-size:\r\n10.5pt;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\nmso-fareast-font-family:&quot;\nTimes New Roman&quot;\n;\n\r\ncolor:#333333;\nmso-ansi-language:EN-US\">&nbsp;\n</span></p>\r\n\r\n<p class=\"MsoNormal\" style=\"margin: 15.75pt 0in;\nline-height: normal;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><b><span style=\"font-size:12.0pt;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\nmso-fareast-font-family:\r\n&quot;\nTimes New Roman&quot;\n;\ncolor:#333333;\nmso-ansi-language:EN-US\">Other uses of your\r\nPersonal Information<o:p></o:p></span></b></p>\r\n\r\n<p class=\"MsoNormal\" style=\"margin: 9pt 0in;\nline-height: normal;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span style=\"font-size:\r\n10.5pt;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\nmso-fareast-font-family:&quot;\nTimes New Roman&quot;\n;\n\r\ncolor:#333333;\nmso-ansi-language:EN-US\">We may use your personal information for\r\nopinion and market research. Your details are anonymous and will only be used\r\nfor statistical purposes. You can choose to opt out of this at any time. Any\r\nanswers to surveys or opinion polls we may ask you to complete will not be\r\nforwarded on to third parties. Disclosing your email address is only necessary\r\nif you would like to take part in competitions. We save the answers to our\r\nsurveys separately from your email address.<br>\r\n<br>\r\nWe may also send you other information about us, the Site, our other websites,\r\nour products, sales promotions, our newsletters, anything relating to other\r\ncompanies in our group or our business partners. If you would prefer not to\r\nreceive any of this additional information as detailed in this paragraph (or\r\nany part of it) please click the \'unsubscribe\' link in any email that we send\r\nto you. Within 7 working days (days which are neither (i) a Sunday, nor (ii) a\r\npublic holiday anywhere in Bangladesh) of receipt of your instruction we will\r\ncease to send you information as requested. If your instruction is unclear we\r\nwill contact you for clarification.<br>\r\n<br>\r\nWe may further anonymize data about users of the Site generally and use it for\r\nvarious purposes, including ascertaining the general location of the users and\r\nusage of certain aspects of the Site or a link contained in an email to those\r\nregistered to receive them, and supplying that anonymized data to third parties\r\nsuch as publishers. However, that anonymized data will not be capable of\r\nidentifying you personally.<o:p></o:p></span></p>\r\n\r\n<p class=\"MsoNormal\" style=\"margin: 9pt 0in;\nline-height: normal;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span style=\"font-size:\r\n10.5pt;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\nmso-fareast-font-family:&quot;\nTimes New Roman&quot;\n;\n\r\ncolor:#333333;\nmso-ansi-language:EN-US\">&nbsp;\n</span></p>\r\n\r\n<p class=\"MsoNormal\" style=\"margin: 15.75pt 0in;\nline-height: normal;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><b><span style=\"font-size:12.0pt;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\nmso-fareast-font-family:\r\n&quot;\nTimes New Roman&quot;\n;\ncolor:#333333;\nmso-ansi-language:EN-US\">Third Parties and\r\nLinks<o:p></o:p></span></b></p>\r\n\r\n<p class=\"MsoNormal\" style=\"margin: 9pt 0in;\nline-height: normal;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span style=\"font-size:\r\n10.5pt;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\nmso-fareast-font-family:&quot;\nTimes New Roman&quot;\n;\n\r\ncolor:#333333;\nmso-ansi-language:EN-US\">We may pass your details to other\r\ncompanies in our group. We may also pass your details to our agents and\r\nsubcontractors to help us with any of our uses of your data set out in our\r\nPrivacy Policy. For example, we may use third parties to assist us with\r\ndelivering products to you, to help us to collect payments from you, to analyze\r\ndata and to provide us with marketing or customer service assistance.<br>\r\n<br>\r\nWe may exchange information with third parties for the purposes of fraud\r\nprotection and credit risk reduction. We may transfer our databases containing\r\nyour personal information if we sell our business or part of it. Other than as\r\nset out in this Privacy Policy, we shall NOT sell or disclose your personal\r\ndata to third parties without obtaining your prior consent unless this is necessary\r\nfor the purposes set out in this Privacy Policy or unless we are required to do\r\nso by law. The Site may contain advertising of third parties and links to other\r\nsites or frames of other sites. Please be aware that we are not responsible for\r\nthe privacy practices or content of those third parties or other sites, nor for\r\nany third party to whom we transfer your data in accordance with our Privacy\r\nPolicy.<o:p></o:p></span></p>\r\n\r\n<p class=\"MsoNormal\" style=\"margin: 9pt 0in;\nline-height: normal;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span style=\"font-size:\r\n10.5pt;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\nmso-fareast-font-family:&quot;\nTimes New Roman&quot;\n;\n\r\ncolor:#333333;\nmso-ansi-language:EN-US\">&nbsp;\n</span></p>\r\n\r\n<p class=\"MsoNormal\" style=\"margin: 15.75pt 0in;\nline-height: normal;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><b><span style=\"font-size:12.0pt;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\nmso-fareast-font-family:\r\n&quot;\nTimes New Roman&quot;\n;\ncolor:#333333;\nmso-ansi-language:EN-US\">Cookies<o:p></o:p></span></b></p>\r\n\r\n<p class=\"MsoNormal\" style=\"margin: 9pt 0in;\nline-height: normal;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span style=\"font-size:\r\n10.5pt;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\nmso-fareast-font-family:&quot;\nTimes New Roman&quot;\n;\n\r\ncolor:#333333;\nmso-ansi-language:EN-US\">The acceptance of cookies is not a\r\nrequirement for visiting the Site. However we would like to point out that the\r\nuse of the \'basket\' functionality on the Site and ordering is only possible\r\nwith the activation of cookies. Cookies are tiny text files which identify your\r\ncomputer to our server as a unique user when you visit certain pages on the\r\nSite and they are stored by your Internet browser on your computer\'s hard\r\ndrive. Cookies can be used to recognize your Internet Protocol address, saving\r\nyou time while you are on, or want to enter, the Site. We only use cookies for\r\nyour convenience in using the Site (for example to remember who you are when\r\nyou want to amend your shopping cart without having to re-enter your email\r\naddress) and not for obtaining or using any other information about you (for\r\nexample targeted advertising). Your browser can be set to not accept cookies,\r\nbut this would restrict your use of the Site. Please accept our assurance that\r\nour use of cookies does not contain any personal or private details and are\r\nfree from viruses. If you want to find out more information about cookies, go\r\nto&nbsp;\n</span><span lang=\"EN-GB\"><a href=\"http://www.allaboutcookies.org/\" target=\"_blank\"><span lang=\"EN-US\" style=\"font-size:10.5pt;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\n\r\nmso-fareast-font-family:&quot;\nTimes New Roman&quot;\n;\ncolor:#1155CC;\nmso-ansi-language:EN-US\">http://www.allaboutcookies.org</span></a></span><span style=\"font-size:10.5pt;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\nmso-fareast-font-family:\r\n&quot;\nTimes New Roman&quot;\n;\ncolor:#333333;\nmso-ansi-language:EN-US\">&nbsp;\nor to find out\r\nabout removing them from your browser, go to&nbsp;\n</span><span lang=\"EN-GB\"><a href=\"http://www.allaboutcookies.org/manage-cookies/index.html\" target=\"_blank\"><span lang=\"EN-US\" style=\"font-size:10.5pt;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\nmso-fareast-font-family:\r\n&quot;\nTimes New Roman&quot;\n;\ncolor:#1155CC;\nmso-ansi-language:EN-US\">http://www.allaboutcookies.org/manage-cookies/index.html</span></a></span><span style=\"font-size:10.5pt;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\nmso-fareast-font-family:\r\n&quot;\nTimes New Roman&quot;\n;\ncolor:#333333;\nmso-ansi-language:EN-US\">.<br>\r\n<br>\r\nThis website uses Google Analytics, a web analytics service provided by Google,\r\nInc. (\"Google\"). Google Analytics uses cookies, which are text files\r\nplaced on your computer, to help the website analyze how users use the site.\r\nThe information generated by the cookie about your use of the website\r\n(including your IP address) will be transmitted to and stored by Google on\r\nservers in the United States. Google will use this information for the purpose\r\nof evaluating your use of the website, compiling reports on website activity\r\nfor website operators and providing other services relating to website activity\r\nand internet usage. Google may also transfer this information to third parties\r\nwhere required to do so by law, or where such third parties process the\r\ninformation on Google\'s behalf. Google will not associate your IP address with\r\nany other data held by Google. You may refuse the use of cookies by selecting\r\nthe appropriate settings on your browser, however please note that if you do\r\nthis you may not be able to use the full functionality of this website. By\r\nusing this website, you consent to the processing of data about you by Google\r\nin the manner and for the purposes set out above.<o:p></o:p></span></p>\r\n\r\n<p class=\"MsoNormal\" style=\"margin: 15.75pt 0in;\nline-height: normal;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><b><span style=\"font-size:12.0pt;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\nmso-fareast-font-family:\r\n&quot;\nTimes New Roman&quot;\n;\ncolor:#333333;\nmso-ansi-language:EN-US\">Security<o:p></o:p></span></b></p>\r\n\r\n<p class=\"MsoNormal\" style=\"margin: 9pt 0in;\nline-height: normal;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span style=\"font-size:\r\n10.5pt;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\nmso-fareast-font-family:&quot;\nTimes New Roman&quot;\n;\n\r\ncolor:#333333;\nmso-ansi-language:EN-US\">We have in place appropriate technical\r\nand security measures to prevent unauthorized or unlawful access to or\r\naccidental loss of or destruction or damage to your information. When we\r\ncollect data through the Site, we collect your personal details on a secure\r\nserver. We use firewalls on our servers. Our security procedures mean that we\r\nmay occasionally request proof of identity before we disclose personal\r\ninformation to you. You are responsible for protecting against unauthorized\r\naccess to your password and to your computer.<o:p></o:p></span></p>\r\n\r\n<p class=\"MsoNormal\" style=\"margin: 9pt 0in;\nline-height: normal;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span style=\"font-size:\r\n10.5pt;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\nmso-fareast-font-family:&quot;\nTimes New Roman&quot;\n;\n\r\ncolor:#333333;\nmso-ansi-language:EN-US\">&nbsp;\n</span></p>\r\n\r\n<p class=\"MsoNormal\" style=\"margin: 15.75pt 0in;\nline-height: normal;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><b><span style=\"font-size:12.0pt;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\nmso-fareast-font-family:\r\n&quot;\nTimes New Roman&quot;\n;\ncolor:#333333;\nmso-ansi-language:EN-US\">Your rights<o:p></o:p></span></b></p>\r\n\r\n<p class=\"MsoNormal\" style=\"margin: 9pt 0in;\nline-height: normal;\nbackground-image: initial;\nbackground-position: initial;\nbackground-size: initial;\nbackground-repeat: initial;\nbackground-attachment: initial;\nbackground-origin: initial;\nbackground-clip: initial;\n\"><span style=\"font-size:\r\n10.5pt;\nfont-family:&quot;\nArial&quot;\n,&quot;\nsans-serif&quot;\n;\nmso-fareast-font-family:&quot;\nTimes New Roman&quot;\n;\n\r\ncolor:#333333;\nmso-ansi-language:EN-US\">If you are concerned about your data you\r\nhave the right to request access to the personal data which we may hold or\r\nprocess about you. You have the right to require us to correct any inaccuracies\r\nin your data free of charge. At any stage you also have the right to ask us to\r\nstop using your personal data for direct marketing purposes.<o:p></o:p></span></p>\r\n\r\n<p class=\"MsoNormal\"><span lang=\"EN-GB\">&nbsp;\n</span></p>', 1, '2023-10-04 07:04:19', '2024-08-15 16:30:27'),
(8, 'MEMBER ECAB - 1595', 'member-ecab---1595', 'MEMBER ECAB - 1595', '<p>MEMBER ECAB - 1595<br></p>', 1, '2024-08-15 17:01:37', '2024-08-15 17:01:37'),
(9, 'Signature Digital Ltd', 'signature-digital-ltd', 'Signature Digital Ltd', '<p>Mauun a part of <a href=\"https://www.signaturedigital.com.bd/\" target=\"_blank\">Signature Digital Ltd</a><br></p>', 1, '2024-08-15 17:08:35', '2024-08-15 17:08:35');

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(155) NOT NULL,
  `slug` varchar(155) NOT NULL,
  `phone` varchar(55) NOT NULL,
  `email` varchar(55) DEFAULT NULL,
  `district` varchar(100) DEFAULT NULL,
  `area` int(11) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `verify` int(11) DEFAULT NULL,
  `forgot` varchar(11) DEFAULT NULL,
  `image` varchar(255) NOT NULL DEFAULT 'public/uploads/default/user.png',
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(255) DEFAULT NULL,
  `status` varchar(55) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`id`, `name`, `slug`, `phone`, `email`, `district`, `area`, `address`, `verify`, `forgot`, `image`, `password`, `remember_token`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Mobile Application', 'Mobile Application', '01742892725', NULL, NULL, NULL, NULL, 1, '4507', 'public/uploads/default/user.png', '$2y$10$p.OQIQmkoOrEgpjCGk0ws.fvNOdQXTqP07qrlbQGyjZGMtJiFLKoK', NULL, 'active', '2023-11-26 13:35:21', '2024-02-06 05:25:23'),
(2, 'Dilip Adhikari', 'dibbo-2', '01568536654', 'dilipadhikari156@gmail.com', 'Barisal', 1151, 'kadambari,paisarhat ,agailjhara ,barisal', 1, '2095', 'public/uploads/customer/1701060646-20231126-134303webp', '$2y$10$kR5XMF2ev3sCEJ.OYySJM.cHWV8gBTbfP2BgOUdRoABqg2e3jaOjC', NULL, 'active', '2023-11-26 14:26:29', '2023-11-27 04:50:52'),
(3, 'Zadu', 'zadu-3', '01766950986', 'zadumia441@gmail.com', 'Rangpur', 725, 'Dinapur', 1, NULL, 'public/uploads/customer/1701060197-img-20231013-162600webp', '$2y$10$MwDfu4N4riXqdHRWz./Oveon3Fik3KIu.VR80DMgsIAOZvxz0QwBG', NULL, 'active', '2023-11-26 14:43:36', '2023-11-27 04:43:21'),
(4, 'Foysal', 'Foysal', '01611084050', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$0wwgLKpPvz6N1Mdtxz0DdetC4A89VjxVdP3UFdKkRCbsq6.fXDDRu', NULL, 'active', '2023-11-26 15:21:28', '2023-11-26 15:21:28'),
(5, 'SI SHAHID', 'si-shahid-5', '01710124562', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$TBDBazcdvZ5tOcd9uP9ww.YR/.aCRlmV8vybORNUuVgaVO97BiI6G', NULL, 'active', '2023-11-26 16:18:08', '2023-11-26 16:18:08'),
(6, 'Dibbo Adhikari', 'dibbo-adhikari-6', '01996122000', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$ZhDnfeq7Rd0vojIaLgSiguF2.x596vj6pOQ/zdllXCQSY.WLoRFD2', NULL, 'active', '2023-11-27 16:30:02', '2023-11-27 16:30:02'),
(7, 'sakib', 'sakib', '01862815727', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$i0dm3GHkRXdYH4URAibcV.quhoQ3HolgOIqFdhPqP2WeIz7zsqkmi', NULL, 'active', '2023-12-21 10:52:56', '2023-12-21 10:52:56'),
(8, 'Vvhj', 'Vvhj', '01936637367', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$vf4SLecrZZgXy1pwiFn2Ie/SL7CfRqcY2.CAOloMzveHIhNQ5BoUW', NULL, 'active', '2024-01-08 10:04:04', '2024-01-08 10:04:04'),
(9, 'Debajit Ray Dronath', 'debajit-ray-dronath-9', '01734173586', 'dronath95@gmail.com', 'Thakurgaon', 854, 'গরেয়া', 1, NULL, 'public/uploads/default/user.png', '$2y$10$syM29N4CaeReFK3eBKQbVO29VzkOBLdUlp0OaiUN31Z6lzNCOjVaO', NULL, 'active', '2024-01-09 04:56:59', '2024-01-09 04:58:54'),
(10, 'Hady', 'Hady', '01318978663', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$1o7bea7MrqvmURa5FKxyJeS7FoufQyWomAWhRs/sZsyvUlo6r39V.', NULL, 'active', '2024-01-24 09:09:36', '2024-01-24 09:09:36'),
(11, 'Samiul Alom', 'samiul-alom-11', '01750063101', NULL, NULL, NULL, NULL, 1, '1', 'public/uploads/default/user.png', '$2y$10$W8qRZTpfH6CswGR7J64hWerf2THuwIar7Fkxo7XSaEcyb1WolkMzy', NULL, 'active', '2024-01-30 09:40:31', '2024-02-10 07:59:48'),
(12, 'Md Zadu Mia', 'Md Zadu Mia', '01670167696', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$xENA3VTE3H9JfSKQIAHx6ef9lJmvmMlnkyJxxN3HuDiKWrIZTXthq', NULL, 'active', '2024-02-02 04:12:26', '2024-02-02 04:12:26'),
(13, 'Omor Faruk', 'omor-faruk-13', '01323538065', 'admin@gmail.com', NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$OdZlaz8O5L/Jdskq1HCqCObjM6tFY2t.NGguzyfSb2zapJlHNHVyq', NULL, 'active', '2024-02-03 12:25:18', '2024-02-08 08:05:26'),
(14, 'Milon', 'Milon', '01925883214', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$R.hCRPKv.Sqpb9jCWnfMt.1iC97k0z./4kHF.V0jXkdV6Nbsw1QPO', NULL, 'active', '2024-02-06 06:54:44', '2024-02-06 06:54:44'),
(15, 'hff', 'hff', '01758586888', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$xn3V7xtkFRRiZle0vpHg4uX1Am9Y8N7n/2MqXtaplwqKMW.iQi/d6', NULL, 'inactive', '2024-02-10 03:50:07', '2025-09-08 16:40:04'),
(16, 'samiur rahman', 'samiur rahman', '01312312008', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$2sI5jCvQhDmmk44ckQygEe.JIowevtyRiNNiRv/deqGcivsaXGmGi', NULL, 'active', '2024-02-23 13:35:30', '2024-02-23 13:35:30'),
(17, 'Salim', 'salim-17', '01836652444', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$V0F7rr97of2TRvRfZXsCNeLKA69EGwRMNXvgrGjUqDUl4S2jo.gGi', NULL, 'active', '2024-04-24 18:31:31', '2024-04-24 18:31:31'),
(18, 'MD HABIBUL BASAR', 'MD HABIBUL BASAR', '01738154731', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$5TykOXa89b0ex.l08afOvO6zzI0Mvo1PwHqY9/NlKd3I12eopVFPC', NULL, 'active', '2024-05-27 11:57:33', '2024-05-27 11:57:33'),
(19, 'GRAMER BIOSCOPE', 'GRAMER BIOSCOPE', '01880344009', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$A99rY7.aSDMfenTcoaO09enQMTWx1WEvnJNncAZ.HHggm.cnSlzem', NULL, 'active', '2024-05-27 19:19:41', '2024-05-27 19:19:41'),
(20, 'ঙচু', 'ঙচু', '04415816123', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$G1K566cgObln/aMhKCf6s.Mpd1JwC.yfty5N5BEEtDu8v4ApfH39e', NULL, 'inactive', '2024-05-28 00:21:05', '2025-09-08 16:39:31'),
(21, 'Hddh', 'Hddh', '01202020865', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$AqsZw182PN0ibefDFnjZje2DDtwPfwN6sWS.QHnza2/DiQfchGGwK', NULL, 'active', '2024-05-29 01:30:05', '2024-05-29 01:30:05'),
(22, 'Exclusive Branded 3Pc', 'Exclusive Branded 3Pc', '01571370699', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$ecB4FQtUsJ735Tjd86vxT.YXRfDxcq2A65.0OdUkSDdFNu5AbQA2m', NULL, 'active', '2024-05-30 19:37:13', '2024-05-30 19:37:13'),
(23, 'Md. Nurnobi Hosen', 'Md. Nurnobi Hosen', '01770634816', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$ZGemDEqIll1liuzrZmBefebUjMVWWbbuZKorFPeSPe5CeUEYstVmu', NULL, 'active', '2024-05-30 19:55:48', '2024-05-30 19:55:48'),
(24, 'M A Salam', 'm-a-salam-24', '01904817402', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$UgrN8nZSycx7jPWOaOV3vebUWmsUy7TFUXRTHjjEywn3cvOmbwT7u', NULL, 'active', '2024-06-05 04:29:16', '2024-06-05 04:29:16'),
(25, 'Ttty', 'Ttty', '01345567895', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$NL11V0s3abEURXM2arbFouWlj1ZAydc2iR.XHvaxX8mD6JQsE8Cz2', NULL, 'active', '2024-06-09 18:55:43', '2024-06-09 18:55:43'),
(26, 'Nujmul hassan', 'Nujmul hassan', '01609710349', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$itZMly/CrWKIfFRKR5l73uBbHxDm4JDWqjeDkybwQLKUZXf0L4xxe', NULL, 'active', '2024-06-21 03:25:54', '2024-06-21 03:25:54'),
(27, 'গ্যক', 'গ্যক', '01722998126', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$/DzEvWZY6jwX.iOOYNkCNeSDiPAKb84vMZDOC31YjHd4iDN3lc0EW', NULL, 'active', '2024-06-25 15:46:48', '2024-06-25 15:46:48'),
(28, 'xxx', 'xxx', '01710000000', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$LN8BRvnGtneJTTKZIib/DuiUjbAZq/SsH74Uuuwh10vOvXWeyz01G', NULL, 'active', '2024-06-26 11:20:50', '2024-06-26 11:20:50'),
(29, 'Ummmmm', 'Ummmmm', '01919191911', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$3Yn0Wli8W3w/WX5odJWcmuKN/UvwxKHgqxtNHel6tH8CMTnMi06xS', NULL, 'active', '2024-06-27 15:26:23', '2024-06-27 15:26:23'),
(30, 'Chhankanda Bohumukhi High School', 'Chhankanda Bohumukhi High School', '01719175260', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$7KdwMkQea0U9ijlz0MZBCe09m8s.8TwEnq2eshDjEuBvtIGBGJOQC', NULL, 'active', '2024-06-28 00:01:39', '2024-06-28 00:01:39'),
(31, 'Moovfd', 'Moovfd', '01617647590', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$OtuNTivS3Bi.kXUqCaipc.4v/cgPT7SPeeMDkSuonJ3nBf10CQ4wO', NULL, 'active', '2024-07-01 22:58:11', '2024-07-01 22:58:11'),
(32, 'sadnad hasan shuvo', 'sadnad hasan shuvo', '01601795045', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$3w3xBcN0jKzrXsZuIjLs4OWIQIM29s2.YHreCLhShD/uwsOyuEl96', NULL, 'active', '2024-07-01 22:58:37', '2024-07-01 22:58:37'),
(33, 'মোঃ শাহ মোয়াজ্জেম হোসেন', 'মোঃ শাহ মোয়াজ্জেম হোসেন', '01318070454', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$NIKQHiiJmfWVOYNOknfW3enePWuroyZ/j658b6G5z1/Q9FqAa7Zj2', NULL, 'active', '2024-07-05 16:38:03', '2024-07-05 16:38:03'),
(34, 'J', 'j-34', '01997', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$2.X.7inq3LTVQ7LqqxAKSeeJAJrgJs3WKT.kNC/VwSDxe.Ky6M6/G', NULL, 'active', '2024-07-05 19:36:19', '2024-07-05 19:36:19'),
(35, 'Sabbir Ahmed', 'Sabbir Ahmed', '01751155302', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$PLMeeNee.AbNhu21vLzMVOIYe1DzdoUmK85DtSucNY6L8He6c1RLO', NULL, 'active', '2024-07-05 22:01:51', '2024-07-05 22:01:51'),
(36, 'Jubair', 'jubair-36', '01997768062', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$RyFWfZWlDZ3Rd72XcKoKUeGCu6WmoCfn.IlZoZJp4zAZm7mwCwtIG', NULL, 'active', '2024-07-05 22:43:12', '2024-07-05 22:43:12'),
(37, 'MD. ASLAM UDDIN', 'md-aslam-uddin-37', '01700944229', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$TDS7BgGWxzCYXVO0zdCuMuETxA2.B7r3U/1hyqfOlkB0lHt1ngPfy', NULL, 'active', '2024-07-06 14:23:10', '2024-07-06 14:23:10'),
(38, 'Chaity Akter', 'Chaity Akter', '01326832285', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$BxfVeRwSLzT4VNwfxZE8F.jHw8swpgpIiObyk1V7hrZlpipQ8xlka', NULL, 'active', '2024-07-06 15:45:51', '2024-07-06 15:45:51'),
(39, 'Jashore', 'Jashore', '01234567890', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$TsMb8VTyypg9DJkZNenIEOVw6Bi4qr3NV2o9Qxpjzn/1PtJrlmegu', NULL, 'active', '2024-07-06 16:12:39', '2024-07-06 16:12:39'),
(40, 'aa', 'aa-40', '22222222', 'root@readyecommerce.com', 'Jessore', 733, 'eee', 1, '5224', 'public/uploads/customer/1720247924-aazil-shopping-bannar-2webp', '$2y$10$geryca0qnamuWEEMjS.3V.7gFC.TxqnqwKR0kvMPxFdiXZkMKWdD.', NULL, 'active', '2024-07-06 16:24:52', '2024-07-06 16:49:15'),
(41, 'aa', 'aa', '01222222888', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$fCRBINAjnDtLg/1YfjmRQ.0.ZxMtVSeVf4m74tEPL7UEu/IyZ8Ebm', NULL, 'active', '2024-07-06 16:52:59', '2024-07-06 16:52:59'),
(42, 'Yes', 'Yes', '01713929240', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$Ji5TAgQtm4DBhLzKeZxbJenckkcuRw2Hp/Dw7S3lIRaZnxiWZxnXe', NULL, 'active', '2024-07-06 18:33:09', '2024-07-06 18:33:09'),
(43, 'Jahid', 'Jahid', '01700000000', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$nYqx/D4gfH2NBGUiLkSB5.RNMQHgsKzoOWbNdl0wJT0vfDZdP3t1O', NULL, 'active', '2024-07-06 20:03:29', '2024-07-06 20:03:29'),
(44, 'Rashed Islam', 'rashed-islam-44', '01717070840', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$qQQTdsy1Jji552SBaTCYE.7rjnTbq8AR/sRvntjbguevWeEIzUgZW', NULL, 'active', '2024-07-06 22:11:00', '2024-07-06 22:11:00'),
(45, 'Test', 'Test', '01837375980', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$snlFY9pmdTdv1LBA1a08NuTjEu1nNGhjTec1mRXxt0RV9WBChVJCq', NULL, 'active', '2024-07-12 01:04:10', '2024-07-12 01:04:10'),
(46, 'Hjj', 'Hjj', '01791032565', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$NYaJFdpHSWqOlmFzkClSPuO9XmYatB4JFXUJH.3u7zknANTadx62C', NULL, 'active', '2024-07-12 01:05:59', '2024-07-12 01:05:59'),
(47, 'pearl', 'pearl', '01730261735', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$ERb7joMTh3BN26Yy7GWNU.sKwYLMIc0HAQI4zQhkztNiJXmrz/aYi', NULL, 'active', '2024-07-12 01:43:34', '2024-07-12 01:43:34'),
(48, '01763770005', '01763770005', '01763770005', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$HPj549MqaeYCIhjR4mMYfuu4r1lmnOhfWojdNsQ/yUxSiNkFrdTwK', NULL, 'active', '2024-07-12 15:25:33', '2024-07-12 15:25:33'),
(49, 'Bd', 'Bd', '01911111111', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$VDtR.Cwd1j/yD.fvYVkLi.tEb4aAvniqzA0wFnerbkMxIDARaaKWC', NULL, 'active', '2024-07-17 05:26:43', '2024-07-17 05:26:43'),
(50, 'soykot', 'soykot', '01716537329', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$krP1ch92K/DjSjx0NgspKOPTXYUQQDPGnL64.FRF2V9t3hpDsjD52', NULL, 'active', '2024-07-17 16:28:01', '2024-07-17 16:28:01'),
(51, 'test test', 'test test', '01900000000', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$Zc3W5z9VK9vg/.mBUGo8kefRZy.pVRNdleSFOJrb9VgPrl3SjXygW', NULL, 'active', '2024-09-08 15:49:45', '2024-09-08 15:49:45'),
(52, 'Ferdous Sazid', 'Ferdous Sazid', '01601004380', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$6wVmtv0GLnISzH9crt5sdeAcGL4ie5BKNqfFNKrTNtlOcT0amE0Le', NULL, 'active', '2024-09-26 12:43:13', '2024-09-26 12:43:13'),
(53, 'Chhankanda Bohumukhi High School', 'Chhankanda Bohumukhi High School', '01708548835', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$/4vxM8nc9.TAKhnuzp3jEuSzLZlUNLefdGox5KcL9PKV3QaMTkbL2', NULL, 'active', '2024-09-26 19:16:43', '2024-09-26 19:16:43'),
(54, 'MD SHAH ALAM', 'MD SHAH ALAM', '01710013170', NULL, NULL, NULL, NULL, 1, '4825', 'public/uploads/default/user.png', '$2y$10$U4pnt5Kl5UV9.n4.ItVVsuzL8gBy.cawNEp0JkvqMfdt8C//WWCC6', NULL, 'active', '2024-09-26 22:26:22', '2025-09-05 00:47:21'),
(55, 'Sohag', 'Sohag', '01787885644', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$6ekkk3SOPsb9SGmUkwDTiudfQ1lV.kxJDp10yw0WZCOxX7s.fJBsy', NULL, 'active', '2024-09-27 06:25:53', '2024-09-27 06:25:53'),
(56, '01775795045', '01775795045', '01814633111', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$RYJ1YUjJeySkthFu.Zqmm.DwU7qMUTXjfVgIcvR.3cj4kxJdU8Hxu', NULL, 'active', '2024-09-27 19:47:14', '2024-09-27 19:47:14'),
(57, 'Moha Abdul Halim', 'Moha Abdul Halim', '01937705206', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$Uj9mRqqS5KgiGcL1in0Ax.GLiQxsLTlrvtmzolDnfqAOfDlIj2yZS', NULL, 'active', '2024-09-30 19:39:36', '2024-09-30 19:39:36'),
(58, 'D', 'D', '01010000000', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$XEJGulxL.It4WhW3rWWn0eHTexFoAI0R150PtIEIomuDCveLNn01O', NULL, 'active', '2024-10-01 15:55:37', '2024-10-01 15:55:37'),
(59, 'Shamim Shah Mohammad Sharwar Shamim', 'Shamim Shah Mohammad Sharwar Shamim', '01711507332', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$arkEFx..oWGIfRa.KEoh.eedfY9xkuYcQTRS9cpSEEUZleS6slXp.', NULL, 'active', '2024-10-01 22:37:09', '2024-10-01 22:37:09'),
(60, 'MD SHAH ALAM', 'MD SHAH ALAM', '01314764725', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$UGHOcvBuvI/Wivb8qqhoV.ozPjeOhC04TS5jDEE3PDxRutVb6HQga', NULL, 'active', '2024-10-03 18:26:48', '2024-10-03 18:26:48'),
(61, 'মাহমুদ', 'মাহমুদ', '01812304010', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$CZmzG4F0tYD1k9qFWmUuxunxz0acUyz5fpxugQHRdoTTDcYTRpg2S', NULL, 'active', '2024-10-29 09:25:10', '2024-10-29 09:25:10'),
(62, 'Sayed Sadnad Hasan shuvo', 'Sayed Sadnad Hasan shuvo', '01711785871', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$tyeFM6.jXITpXus.KeadrOh5CiKGcEv1kAZuoUkYrYZ44.zRoQNlO', NULL, 'active', '2024-12-12 01:02:52', '2024-12-12 01:02:52'),
(63, 'MD SHAH ALAM', 'MD SHAH ALAM', '01787895644', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$L8chJi.KkxN4YxTNx2o1sORgtiLH4dsDoiI2ldLeEdQT9Yhveaeam', NULL, 'active', '2025-09-04 11:30:25', '2025-09-04 11:30:25'),
(64, 'Sipu', 'sipu-64', '01616066699', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$T3ahxPCtkMDJf85l.Z8kcOvdSHcir1z/D9R7n6AdfWKKS0VCWJ8Sa', NULL, 'active', '2025-09-05 08:27:55', '2025-09-05 08:27:55'),
(65, 'Engr. Mahmud Hasan Khokon', 'Engr. Mahmud Hasan Khokon', '01580942506', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$gG8ylum80dGbx8YzPOvYyOO0s4E/oMGtbH4K/WrT8lH/1ZqfXLSsu', NULL, 'active', '2025-09-08 10:12:04', '2025-09-08 10:12:04'),
(66, 'Md. Ashafuddowla Ashiq', 'md-ashafuddowla-ashiq-66', '01678612681', 'ashiq.cse2012@gmail.com', 'Bogra', 994, 'Bogura', 1, '3435', 'public/uploads/customer/1760271656-photo-of-md-ashafuddowlawebp', '$2y$10$zs/SL40SdgXQaWd.g5v7mO8j2lZZmVSqCCLS5alFK7JtZetgL6KBO', NULL, 'active', '2025-10-12 12:16:20', '2025-10-21 10:44:46'),
(67, 'Marjana', 'Marjana', '01972906629', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$QHqu7d77Ln6ujG7Qlab83uZUmDdbSuJlgQAygnPRiHofCvbMkOjxu', NULL, 'active', '2025-11-01 05:16:12', '2025-11-01 05:16:12');

-- --------------------------------------------------------

--
-- Table structure for table `districts`
--

CREATE TABLE `districts` (
  `id` int(10) UNSIGNED NOT NULL,
  `area_id` int(11) NOT NULL,
  `area_name` varchar(255) NOT NULL,
  `district` varchar(255) NOT NULL,
  `shippingfee` varchar(255) NOT NULL,
  `partialpayment` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `districts`
--

INSERT INTO `districts` (`id`, `area_id`, `area_name`, `district`, `shippingfee`, `partialpayment`, `created_at`, `updated_at`) VALUES
(1, 112, 'Pilkhana', 'Dhaka', '80', '200', '2021-10-23 19:02:41', '2022-12-10 04:25:24'),
(2, 1684, 'Katasur', 'Dhaka', '80', '200', '2021-10-24 19:02:41', '2022-12-10 04:25:24'),
(3, 6, 'Shyamoli', 'Dhaka', '80', '200', '2021-10-25 19:02:40', '2022-12-10 04:25:24'),
(4, 1685, 'Dhanmondi Staff Quarter', 'Dhaka', '80', '200', '2021-10-26 19:02:40', '2022-12-10 04:25:24'),
(5, 418, 'Dhaka Uddyan', 'Dhaka', '80', '200', '2021-10-27 19:02:40', '2022-12-10 04:25:24'),
(6, 7, 'Adabor', 'Dhaka', '80', '200', '2021-10-28 19:02:40', '2022-12-10 04:25:24'),
(7, 114, 'New Market', 'Dhaka', '80', '200', '2021-10-29 19:02:40', '2022-12-10 04:25:24'),
(8, 426, 'Shekhertek', 'Dhaka', '80', '200', '2021-10-30 19:02:40', '2022-12-10 04:25:24'),
(9, 155, 'Old Elephant Road', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(10, 1660, 'Dhanmondi - Rd 1', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(11, 326, 'Science Lab', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(12, 1661, 'Dhanmondi - Rd 2', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(13, 11, 'Lalmatia', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(14, 327, 'Sobhanbag', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(15, 1690, 'Arshinagar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(16, 145, 'Dhaka University', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(17, 1691, 'Washpur', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(18, 1692, 'Garden City', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(19, 1693, 'Boddhovumi', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(20, 148, 'Kazi Nazrul Islam Avenue', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(21, 1187, 'Kaderabad Housing', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(22, 149, 'Kawran Bazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(23, 1662, 'Dhanmondi - Rd 4', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(24, 115, 'Azimpur', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(25, 162, 'Shahbag', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(26, 306, 'Monipuripara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(27, 309, 'Bosila', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(28, 1663, 'Dhanmondi - Rd 4A', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(29, 19, 'Sher-E-Bangla Nagar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(30, 116, 'Nilkhet', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(31, 163, 'Katabon', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(32, 1664, 'Dhanmondi - Rd 6', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(33, 164, 'Hatirpool', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(34, 1210, 'Eastern Housing (Adabor)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(35, 1665, 'Dhanmondi - Rd 6', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(36, 1211, 'Teskunipara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(37, 1212, 'DHAKA TENARI MORE', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(38, 1666, 'Dhanmondi - Rd 3A', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(39, 1213, 'Shahidnagar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(40, 95, 'Bijoy Shoroni', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(41, 1667, 'Dhanmondi - Rd 6A', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(42, 1214, 'Jhigatola', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(43, 185, 'Elephant Road', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(44, 96, 'Farmgate', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(45, 1668, 'Dhanmondi - Rd 8', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(46, 1215, 'Polashi', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(47, 186, 'Kathalbagan', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2023-01-07 01:52:02'),
(48, 97, 'Indira Road', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(49, 1669, 'Dhanmondi - Rd 8A', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(50, 1216, 'Satmoshjid Road', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(51, 1670, 'Dhanmondi - Rd 9', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(52, 1217, 'Shukrabad', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(53, 188, 'Central Road', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(54, 99, 'Tejkunipara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(55, 1671, 'Dhanmondi - Rd 9A', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(56, 1218, 'BNP Bazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(57, 100, 'Razabazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(58, 1672, 'Dhanmondi - Rd 10', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(59, 1673, 'Dhanmondi - Rd 12', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(60, 1139, 'Dhaka uddan', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(61, 101, 'Sukrabad', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(62, 1674, 'Dhanmondi - Rd 12A', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(63, 1140, 'Nobodoy', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(64, 102, 'Panthopath', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(65, 103, 'Kalabagan', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(66, 1675, 'Dhanmondi - Rd 15', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(67, 1141, 'Chad Uddan', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(68, 104, 'Green Road', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(69, 1676, 'Dhanmondi - Rd 15 A', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(70, 1142, 'Mohammadia Housing', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(71, 105, 'Manik Mia Avenue', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(72, 1677, 'Dhanmondi - Rd 27', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(73, 1143, 'Ring Road', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(74, 106, 'Asad Avenue', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(75, 1678, 'Dhanmondi - Rd 28', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(76, 1144, 'Tajmahal Road', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(77, 107, 'West Dhanmondi', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(78, 1679, 'Dhanmondi - Rd 29', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(79, 1145, 'Nurjahan Road', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(80, 133, 'Dhakeshwari', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(81, 108, 'Shankar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(82, 1146, 'Rajia Sultana Road', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(83, 1, 'Mohammadpur(Dhaka)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(84, 273, 'Zigatola', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(85, 109, 'Rayer Bazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(86, 1681, 'Zafrabad', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(87, 183, 'Paribag', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(88, 2, 'Dhanmondi - Rd 3', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(89, 110, 'Tallabag', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(90, 1682, 'Sadek Khan Road', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(91, 111, 'Hazaribag', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(92, 1683, 'Sher e Bangla Road', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(93, 67, 'Nikunja', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(94, 1230, 'Mahanogor', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(95, 1231, 'Nimtola', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(96, 1232, 'Nurerchala', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(97, 1571, 'Jahangir Gate', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(98, 82, 'South Badda', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(99, 325, 'Joar Shahara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(100, 1572, 'Nijhum gate', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(101, 83, 'Merul Badda', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(102, 1573, 'BAF Bashar (Dhaka cantonment)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(103, 1199, 'Apollo', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(104, 84, 'Niketon', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(105, 72, 'Bashundhara R/A', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(106, 1574, 'Zia Colony', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(107, 1200, 'Nurer Chala', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(108, 85, 'Banani', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(109, 86, 'Banani DOHS', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(110, 73, 'Vatara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(111, 1575, 'MES colony', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(112, 1201, 'Bawaila Para', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(113, 87, 'Mohakhali', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(114, 74, 'Nadda', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(115, 1202, 'Satarkul', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(116, 1185, 'Kunipara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(117, 88, 'Mohakhali DOHS', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(118, 1233, 'Pastola Bazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(119, 14, 'Gudaraghat (Badda)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(120, 75, 'Baridhara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(121, 1206, 'Khilbar Tek', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(122, 1186, 'Babli Masjid', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(123, 1234, 'Poschim Badda', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(124, 76, 'Baridhara DOHS', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(125, 1235, 'Purbo Badda', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(126, 77, 'Notun Bazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(127, 91, 'Aziz Palli', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(128, 1236, 'Sat-tola Bazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(129, 78, 'Adarsha Nagar (Badda)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(130, 1317, 'Namapara-Khilkhet', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(131, 92, 'Bashtola', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(132, 1237, 'Shaheenbagh', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(133, 79, 'Shahjadpur', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(134, 93, 'South Baridhara DIT Project', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(135, 1238, 'Subastu', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(136, 21, 'Cantonment Post Office', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(137, 80, 'Uttor Badda', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(138, 94, 'Aftabnagar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(139, 1239, 'ICDDRB', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(140, 81, 'Middle Badda', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(141, 39, 'Namapara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(142, 1240, 'Satrasta', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(143, 1348, 'Niketon Bazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(144, 323, 'Nakhalpara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(145, 1268, 'Rosulbagh(Mohakhali)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(146, 1241, 'Tekpara Adorsonagor', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(147, 1242, 'Uttar Badda', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(148, 1323, 'Aftab Nagar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(149, 98, 'Tejgaon', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(150, 1243, 'Wireless', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(151, 1244, 'Solmaid', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(152, 27, 'M.E.S', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(153, 44, 'Kurmitola', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(154, 1245, '300 Feet', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(155, 45, 'Shewra', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(156, 1219, 'Kalachandpur', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(157, 174, 'Khilbari Tek (Badda)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(158, 1220, 'Jogonnathpur', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(159, 1221, 'Kuratuli', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(160, 1329, 'TV gate', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(161, 1222, 'Alatunnessa School Road', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(162, 1224, 'Bou Bazar - Mohakhali, Dhaka', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(163, 1733, 'Nikunja 2', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(164, 51, 'Kuril', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(165, 1225, 'Chairman Goli', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(166, 1226, 'Confidence Tower, Jhilpar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(167, 1227, 'Fuji Trade Center', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(168, 3, 'Gulshan', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(169, 1228, 'Khil Barirtek', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(170, 1229, 'Korail', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(171, 66, 'Khilkhet', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(172, 449, 'Mirpur Taltola', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(173, 1332, 'Gudaraghat-Mirpur', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(174, 277, 'Kalshi', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(175, 1333, 'Namapara-Mirpur', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(176, 1334, 'Oxygen', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(177, 1600, 'Mirpur 60 feet', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(178, 8, 'Darussalam', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(179, 9, 'Gabtoli', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(180, 1335, 'Technical', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(181, 1481, 'Eastern Housing (Pallabi)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(182, 10, 'Pallabi', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(183, 1336, 'Mirpur 13 /14 / 15', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(184, 1337, 'Benaroshi Polli', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(185, 12, 'Mirpur DOHS', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(186, 329, 'ECB Chattar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(187, 1338, 'Beribadh-Mirpur', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(188, 13, 'Kochukhet', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(189, 1339, 'Buddhijibi Road', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(190, 1340, 'Purobi Cinema Hall', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(191, 89, 'South Monipur', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(192, 17, 'Agargaon', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(193, 1341, 'Mondir-Mirpur', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(194, 1694, 'Mirpur - 6', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(195, 90, 'Shah Ali Bag', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(196, 18, 'Monipur', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(197, 1342, 'Palasnagor', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(198, 1343, 'Purobi', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(199, 20, 'Ibrahimpur', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(200, 1344, 'Rupnagor', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(201, 1345, 'Senpara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(202, 315, 'Mirpur 2', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(203, 1131, 'Birulia', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(204, 1346, 'BRTA', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(205, 22, 'Mirpur Cantonment', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(206, 37, 'Dewanpara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(207, 1347, 'Zoo', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(208, 23, 'Kafrul', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(209, 40, 'Mastertek', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(210, 1695, 'Mirpur - 7', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(211, 24, 'Vashantek', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(212, 41, 'Balughat', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(213, 1696, 'Mirpur - 11', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(214, 25, 'Manikdi', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(215, 42, 'Barontek', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(216, 1697, 'Mirpur - 11.5', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(217, 26, 'Matikata', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(218, 43, 'Goltek', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(219, 1698, 'Mirpur - 12', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(220, 28, 'Rupnagar Residential Area', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(221, 1699, 'Mirpur - 13', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(222, 1165, 'Kallanpur', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(223, 29, 'Duaripara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(224, 1700, 'Mirpur - 15', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(225, 1166, 'Amin Bazar', 'Dhaka', '150', '510', '2021-10-31 19:02:40', '2022-12-14 10:16:43'),
(226, 30, 'Rainkhola', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(227, 1701, 'Mirpur - 14', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(228, 1167, 'Lalkuthi', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(229, 31, 'Mirpur Diabari', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(230, 1168, 'Mirpur 1', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(231, 32, 'Mazar Road', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(232, 1169, 'Tolarbag', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(233, 33, 'Shagufta', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(234, 1594, 'Arambag (Mirpur)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(235, 1170, 'Ahmed Nagar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(236, 1331, 'Mirpur 10', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(237, 1171, 'Paikpara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(238, 1172, 'Pirerbag', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(239, 35, 'Baigertek', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(240, 1173, 'Taltola (Mirpur)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(241, 36, 'Madina nagar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(242, 1174, 'MES Colony', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(243, 1175, 'Zia Colony', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(244, 275, 'Kazipara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(245, 1176, 'Ajiz Market', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(246, 276, 'Shewrapara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(247, 5, 'Kallyanpur', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(248, 139, 'Fakirapul', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(249, 152, 'Shantibag', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(250, 140, 'Kakrail', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(251, 153, 'Baily Road', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(252, 154, 'Minto Road', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(253, 69, 'Hajipara (Rampura)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(254, 141, 'Naya Paltan', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(255, 142, 'Bijoynagar (Paltan)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(256, 156, 'Eskaton Garden Road', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(257, 143, 'Press Club', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(258, 144, 'High Court', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(259, 157, 'Eskaton', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(260, 158, 'Moghbazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(261, 288, 'Purana Paltan', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(262, 159, 'Mouchak', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(263, 334, 'Arambag (Motijheel)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(264, 160, 'Malibag', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(265, 161, 'Rampura', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(266, 1207, 'Buddho Mondir', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(267, 1208, 'Sipahibag', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(268, 1636, 'Banasree Block - A', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(269, 1209, 'TT Para', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(270, 1637, 'Banasree Block - B', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(271, 165, 'Bashabo', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(272, 1638, 'Banasree Block - C', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(273, 1132, 'Shahjahanpur (Dhaka)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(274, 166, 'Khilgaon', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(275, 1639, 'Banasree Block - D', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(276, 1640, 'Banasree Block - E', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(277, 319, 'Siddweswari', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(278, 167, 'Middle Bashabo', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(279, 1641, 'Banasree Block - F', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(280, 168, 'Goran', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(281, 1642, 'Banasree Block - G', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(282, 169, 'Madartek', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(283, 396, 'Nandipara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(284, 1643, 'Banasree Block - H', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(285, 187, 'Malibagh Taltola', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(286, 170, 'Manik Nagar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(287, 171, 'Shahjahanpur', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(288, 1644, 'Banasree Block - I', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(289, 1324, 'Gulbagh', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(290, 1137, 'Haterrjheel', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(291, 125, 'Tikatuly', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(292, 126, 'Motijheel', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(293, 172, 'Banasree (Rampura)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(294, 403, 'Gopibag', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(295, 1645, 'Banasree Block - J', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(296, 189, 'Sabujbag', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(297, 1325, 'Meradiya Bazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(298, 173, 'Meradia', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(299, 1646, 'Banasree Block - K', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(300, 190, 'Shiddheswari', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(301, 1326, 'Mirbagh', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(302, 1647, 'Banasree Block - L', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(303, 1327, 'Modhubagh', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(304, 1328, 'Rampura TV center', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(305, 1648, 'Banasree Block - M', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(306, 266, 'Shegunbagicha', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(307, 177, 'Mughdapara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(308, 1649, 'Banasree Block - N', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(309, 267, 'Rajarbag', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(310, 1330, 'Ulan road', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(311, 1223, 'Purbo Rampura', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(312, 1251, 'Chamelibag', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(313, 181, 'Hatirjheel', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(314, 134, 'Kamalapur', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(315, 182, 'Banglamotor', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(316, 1128, 'Manda(Dhaka)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(317, 1596, 'Nazimuddin Road (Malibag)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(318, 150, 'Ramna', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(319, 137, 'Dainik Bangla Mor', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(320, 151, 'Shantinagar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(321, 1657, 'Uttara Sector - 15', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(322, 324, 'Dokshingaon', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(323, 1686, 'Uttara Sector - 16', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(324, 1152, 'Uttara Sector 5', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(325, 1687, 'Uttara Sector - 17', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(326, 1153, 'Uttara Sector 14', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(327, 1688, 'Uttara Sector - 18', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(328, 1154, 'Uttara Sector 3', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(329, 1155, 'Uttara Sector 7', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(330, 1156, 'Uttara Sector 9', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(331, 1157, 'Uttara Sector 11', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(332, 1158, 'Nalbhog', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(333, 1160, 'Phulbaria', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(334, 352, 'Kamarpara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(335, 1161, 'Dhour', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(336, 1295, 'Ranavola', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(337, 1162, 'Bhatuliya', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(338, 1318, 'Ahalia-Uttara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(339, 1320, 'Diabari', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(340, 1321, 'Habib Market-Uttara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(341, 1322, 'Pakuria-Uttara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(342, 1163, 'Bamnartek', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(343, 1164, 'Turag', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(344, 1650, 'Uttara Sector - 1', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(345, 34, 'Bawnia', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(346, 1654, 'Uttara Sector - 10', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(347, 1655, 'Uttara Sector - 12', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(348, 1656, 'Uttara Sector - 13', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(349, 1257, 'Kotwali (Puran Dhaka)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(350, 113, 'Nawabgonj Puran Dhaka', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(351, 1258, 'Railway Colony', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(352, 1259, 'Rajar Dewri', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(353, 284, 'Sutrapur', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(354, 1261, 'Sat rowja', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(355, 286, 'Kamrangichar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(356, 1262, 'Tantibazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(357, 146, 'Dhaka Medical', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(358, 147, 'Bongo Bondhu Avenue', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(359, 346, 'Armanitola', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(360, 349, 'Islambag', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(361, 354, 'Mitford', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(362, 117, 'Lalbagh', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(363, 355, 'Shakhari Bazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(364, 118, 'Chawkbazar (Dhaka)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(365, 356, 'Katherpol', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(366, 316, 'Bongshal', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(367, 119, 'Naya Bazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(368, 357, 'Bangla Bazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(369, 120, 'Tatibazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(370, 358, 'Patuatuly', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(371, 121, 'Luxmi Bazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(372, 123, 'Puran Dhaka', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(373, 124, 'Siddique Bazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(374, 397, 'Nazira Bazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(375, 127, 'Nawabpur', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(376, 128, 'Kaptan Bazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(377, 263, 'Dolaikhal', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(378, 1248, 'Mahut Tuli', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(379, 129, 'Gulistan', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(380, 406, 'Sadarghat (Dhaka)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(381, 1249, 'Alubazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(382, 130, 'Bongo Bazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(383, 407, 'Kaltabazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(384, 1250, 'Badam Toli', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(385, 131, 'Chankarpul', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(386, 269, 'Babubazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(387, 270, 'Islampur(Dhaka)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(388, 132, 'Palashi', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(389, 409, 'Gandaria', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(390, 1595, 'Nazimuddin Road (Puran Dhaka)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(391, 271, 'Imamgonj', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(392, 1252, 'Dholaikhal', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(393, 272, 'Nayabazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(394, 1253, 'Doyagonj', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(395, 1254, 'Farashgong', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(396, 135, 'Wari', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(397, 136, 'Narinda', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(398, 184, 'Bakshibazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(399, 1395, 'Firozshah', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(400, 1396, 'GEC', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(401, 1397, 'Halishahar', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(402, 1398, 'Halishshar', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(403, 1458, 'Sadarghat', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(404, 1366, 'Cadet College', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(405, 1367, 'Chandgaon', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(406, 1368, 'Chattogram Airport', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(407, 1369, 'Chattogram Bandar', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(408, 1370, 'Chattogram Cantonment', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(409, 1371, 'Chattogram Chawkbazar', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(410, 1431, 'Mohard', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(411, 1372, 'Chattogram Customs Acca', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(412, 999, 'Sitakundu', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(413, 1373, 'Chattogram GPO', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(414, 1433, 'Nasirabad', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(415, 1407, 'Jalalabad', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(416, 1374, 'Chattogram New Market', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(417, 1434, 'North Halishahar', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(418, 1375, 'Chattogram Oxygen', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(419, 1435, 'North Kattali', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(420, 1349, 'Kotwali Chattogram', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(421, 1135, 'Bondor (Chittagong)', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(422, 1376, 'Chattogram Politechnic Institute', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(423, 1436, 'North Katuli', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(424, 1437, 'Noyabazar', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(425, 1350, 'Agrabad', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(426, 1464, 'Sitakunda Barabkunda', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(427, 1136, 'Barahatia', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(428, 1377, 'Chattogram Sailors Colony', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(429, 1438, 'Pahartoli', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(430, 1351, 'AK Khan', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(431, 1465, 'Sitakunda Baroidhala', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(432, 1378, 'Colonel Hat', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(433, 1379, 'Combined Military Hospital (CMH)', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(434, 1439, 'Panchlaish', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(435, 1352, 'Al- Amin Baria Madra', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(436, 1466, 'Sitakunda Bawashbaria', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(437, 1380, 'Court Buliding', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(438, 1440, 'Patenga', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(439, 1353, 'Al- Amin Baria Madrasa', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(440, 1467, 'Sitakunda Bhatiari', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(441, 1354, 'Amin Jute Mills', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(442, 1468, 'Sitakunda Fouzdarhat', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(443, 1122, 'Chittagong Sadar', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(444, 1382, 'Dakkshin Pahartoli', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(445, 1355, 'Anandabazar', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(446, 1469, 'Sitakunda Jafrabad', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(447, 1383, 'Double Mooring', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(448, 1443, 'Rampur', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(449, 1470, 'Sitakunda Kumira', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(450, 1471, 'South Halishahar', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(451, 1444, 'Rampura TSO', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(452, 1358, 'Bayezid Bostami', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(453, 1473, 'Wazedia', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(454, 1419, 'Kattuli', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(455, 1420, 'Khulshi', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(456, 1388, 'Export Processing', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(457, 1423, 'Middle Patenga', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(458, 1474, 'No area', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(459, 448, 'CWH', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(460, 292, 'Shyampur', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(461, 296, 'Dholaipar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(462, 313, 'Shonir Akhra', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(463, 1246, 'Mirhazirbagh', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(464, 404, 'Shwamibag', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(465, 405, 'Sayedabad', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(466, 178, 'Golapbag (Dhaka)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(467, 408, 'Jurain', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(468, 179, 'Jatrabari', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(469, 411, 'RayerBag', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(470, 412, 'Faridabad (Jatrabari)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(471, 1255, 'Dholpur', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(472, 414, 'Donia', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(473, 1597, 'Kodomtoli (Jatrabari)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(474, 415, 'Postogola', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(475, 915, 'Fenchuganj', 'Sylhet', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(476, 916, 'Gowainghat', 'Sylhet', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(477, 917, 'Golapganj (Sylhet)', 'Sylhet', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(478, 918, 'Jaintapur', 'Sylhet', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(479, 920, 'Kanaighat', 'Sylhet', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(480, 921, 'Amberkhana (Sylhet)', 'Sylhet', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(481, 922, 'South Surma', 'Sylhet', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(482, 1497, 'Akhalia', 'Sylhet', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(483, 1498, 'Tilaghor', 'Sylhet', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(484, 1499, 'Shibganj(sylhet)', 'Sylhet', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(485, 1494, 'Zindabazar', 'Sylhet', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(486, 1500, 'Uposhohor(Sylhet)', 'Sylhet', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(487, 1495, 'Pathantula', 'Sylhet', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(488, 1501, 'Kodomtoli', 'Sylhet', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(489, 1496, 'Subidbazar', 'Sylhet', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(490, 1502, 'Sheikhghat.', 'Sylhet', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(491, 1503, 'Majortila', 'Sylhet', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(492, 1504, 'Subhanighat', 'Sylhet', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(493, 911, 'Balaganj', 'Sylhet', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(494, 913, 'Biswanath', 'Sylhet', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(495, 914, 'Companyganj (Sylhet)', 'Sylhet', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(496, 1284, 'Khartail', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(497, 1542, 'Jinumarket', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(498, 1285, 'Majukhan', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(499, 1543, 'T & T(Gazipur)', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(500, 1197, 'Ershadnagar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(501, 1286, 'Milgate', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(502, 1544, 'Shilmun', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(503, 1198, 'Sataish', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(504, 1287, 'National University', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(505, 1545, 'Mudafa', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(506, 1288, 'Surtaranga', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(507, 1546, 'Khapara', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(508, 1289, 'Targach', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(509, 1547, 'Malakerbari', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(510, 1263, 'Khairtail', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(511, 1290, 'Rail Station', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(512, 1548, 'Bypass Road (Gazipur)', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(513, 1549, 'Kodda', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(514, 1264, 'Bonomala', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(515, 1291, 'Boro Dewra', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(516, 1550, 'Duet Road', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(517, 1265, 'Morkun', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(518, 1551, 'Shibbari', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(519, 1552, 'Shimultoli', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(520, 647, 'Chowrasta (Gazipur)', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(521, 1188, 'Kunia', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(522, 1553, 'Jorpukur', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(523, 1189, 'Gacha', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(524, 1190, 'Boro Bari', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(525, 1554, 'Salna', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52');
INSERT INTO `districts` (`id`, `area_id`, `area_name`, `district`, `shippingfee`, `partialpayment`, `created_at`, `updated_at`) VALUES
(526, 649, 'Kaliganj(Gazipur)', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(527, 1191, 'Board Bazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(528, 1192, 'Kamarjuri', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(529, 1266, 'Bhadam', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(530, 1193, 'Dattapara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(531, 1267, 'Boro Dewra Dakkhin Para', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(532, 1194, 'Auchpara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(533, 1195, 'Cherag Ali', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(534, 1269, 'Gopalpur', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(535, 1196, 'Tongi Bazar (Dhaka)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(536, 1270, 'College Gate (Tongi)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(537, 1271, 'Boardbazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(538, 1272, 'Gazipura', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(539, 1273, 'Hossain Market (Tongi)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(540, 1274, 'Signboard (Gazipur)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(541, 1275, 'Joydebpur', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(542, 1276, 'Dhirasrom', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(543, 1277, 'Dattapara Road', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(544, 1536, 'Pubail', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(545, 1278, 'Badekomelosshor', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(546, 1279, 'Borobari', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(547, 1537, 'Mirerbazar', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(548, 1280, 'Choidana', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(549, 1538, 'Ulokhola', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(550, 1281, 'Deger Chala', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(551, 1539, 'Modhumita', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(552, 1282, 'Gazcha', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(553, 1540, 'Miraspara', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(554, 63, 'Tongi', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(555, 1283, 'Hariken', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(556, 1541, 'Pagar', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(557, 282, 'Ashulia', 'Dhaka', '150', '510', '2021-10-31 19:02:40', '2022-12-14 10:15:49'),
(558, 283, 'Amin Bazar', 'Dhaka', '150', '510', '2021-10-31 19:02:40', '2022-12-14 10:16:34'),
(559, 365, 'Dhamrai', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(560, 1127, 'Baipayl', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(561, 53, 'Savar', 'Dhaka', '150', '510', '2021-10-31 19:02:40', '2022-12-14 10:15:10'),
(562, 61, 'Savar Cantonment', 'Dhaka', '150', '510', '2021-10-31 19:02:40', '2022-12-14 10:14:50'),
(563, 1178, 'Aga Nagar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(564, 1179, 'Kathuria', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(565, 1180, 'Goljarbag', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(566, 1181, 'Nazirabag', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(567, 1260, 'Hasnabad', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(568, 1182, 'Kaliganj - Keraniganj', 'Dhaka', '150', '510', '2021-10-31 19:02:40', '2022-12-14 10:17:35'),
(569, 1183, 'Nazarganj', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(570, 1184, 'Zinzira', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(571, 305, 'Keranigonj', 'Dhaka', '150', '510', '2021-10-31 19:02:40', '2022-12-14 10:17:28'),
(572, 1125, 'Kalatia', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(573, 1256, 'Kodomtoli(Keraniganj)', 'Dhaka', '150', '510', '2021-10-31 19:02:40', '2022-12-14 10:17:22'),
(574, 707, 'Bandar (Narayanganj)', 'Narayanganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(575, 708, 'Chashara (Narayanganj)', 'Narayanganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(576, 1658, 'Signboard (Narayanganj)', 'Narayanganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(577, 1659, 'Jalkuri (Narayanganj)', 'Narayanganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(578, 710, 'Sonargaon', 'Narayanganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(579, 1689, 'Chittagong Road (Narayanganj)', 'Narayanganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(580, 1133, 'Shanarpar (Narayanganj)', 'Narayanganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(581, 1247, 'Bhuigarh-Narayangonj', 'Narayanganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(582, 1123, 'Siddhirganj', 'Narayanganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(583, 1124, 'Fatullah', 'Narayanganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(584, 1680, 'Shibu Market (Narayanganj)', 'Narayanganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(585, 1000, 'Barura', 'Comilla', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(586, 1001, 'Brahmanpara', 'Comilla', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(587, 1002, 'Burichang', 'Comilla', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(588, 1003, 'Chandina', 'Comilla', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(589, 1005, 'Comilla Sadar', 'Comilla', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(590, 1007, 'Debiduar', 'Comilla', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(591, 1015, 'Comilla Sadar South', 'Comilla', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(592, 782, 'Batiaghata', 'Khulna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(593, 783, 'Dacope', 'Khulna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(594, 784, 'Dighalia', 'Khulna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(595, 785, 'Dumuria', 'Khulna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(596, 786, 'Phultala', 'Khulna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(597, 789, 'Rupsa', 'Khulna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(598, 790, 'Khalispur', 'Khulna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(599, 791, 'Sonadanga', 'Khulna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(600, 792, 'Khan jahan ali', 'Khulna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(601, 793, 'Doulatpur', 'Khulna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(602, 1120, 'Khulna Sadar', 'Khulna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(603, 794, 'Terokhada', 'Khulna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(604, 1528, 'Chorpara (Mymensingh)', 'Mymensingh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(605, 1529, 'Kachijhuli', 'Mymensingh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(606, 695, 'Dhubaura', 'Mymensingh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(607, 1530, 'College Road (Mymensigh)', 'Mymensingh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(608, 696, 'Fulbaria (Mymensingh)', 'Mymensingh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(609, 1531, 'Akua', 'Mymensingh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(610, 697, 'Fulpur', 'Mymensingh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(611, 1532, 'Agriculture University (Mymensingh)', 'Mymensingh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(612, 1533, 'Zilla School Mor (Mymensingh)', 'Mymensingh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(613, 699, 'Koltapara (Gouripur Mymensingh)', 'Mymensingh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(614, 1534, 'Rohomotpur Bypass', 'Mymensingh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(615, 700, 'Haluaghat', 'Mymensingh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(616, 1535, 'Mashkanda', 'Mymensingh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(617, 701, 'Iswarganj', 'Mymensingh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(618, 702, 'Kacharighat (Mymensingh)', 'Mymensingh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(619, 703, 'Muktagacha', 'Mymensingh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(620, 704, 'Nandail', 'Mymensingh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(621, 932, 'Barisal Sadar', 'Barisal', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(622, 935, 'Mehendiganj', 'Barisal', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(623, 929, 'Babuganj', 'Barisal', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(624, 930, 'Bakerganj', 'Barisal', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(625, 931, 'Banaripara', 'Barisal', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(626, 658, 'Dewanganj', 'Jamalpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(627, 659, 'Islampur(Jamalpur)', 'Jamalpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(628, 660, 'Jamalpur Sadar', 'Jamalpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(629, 661, 'Madarganj', 'Jamalpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(630, 662, 'Melandah', 'Jamalpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(631, 663, 'Sharishabari', 'Jamalpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(632, 1603, 'Subidkhali', 'Patuakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(633, 1606, 'Bagabandar', 'Patuakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(634, 1607, 'Kalaia', 'Patuakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(635, 1609, 'Birpasha', 'Patuakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(636, 949, 'Bauphal', 'Patuakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(637, 950, 'Dasmina', 'Patuakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(638, 951, 'Dumki', 'Patuakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(639, 952, 'Galachipa', 'Patuakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(640, 954, 'Mirjaganj', 'Patuakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(641, 955, 'Patuakhali Sadar', 'Patuakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(642, 677, 'Kalkini', 'Madaripur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(643, 678, 'Madaripur Sadar', 'Madaripur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(644, 679, 'Rajoir', 'Madaripur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(645, 680, 'Shibchar', 'Madaripur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(646, 1716, 'Kacari (Munshiganj)', 'Munshiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(647, 1717, 'Super Market Mor (Munshiganj)', 'Munshiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(648, 1718, 'Munshir Hat (Munshiganj)', 'Munshiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(649, 1719, 'Mirkadim (Munshiganj)', 'Munshiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(650, 1720, 'Rikabibazar (Munshiganj)', 'Munshiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(651, 1721, 'Sipahipara (Munshiganj)', 'Munshiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(652, 1722, 'Muktarpur (Munshiganj)', 'Munshiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(653, 688, 'Gazaria', 'Munshiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(654, 690, 'Katakhali (Munshiganj)', 'Munshiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(655, 691, 'Serajdikhan', 'Munshiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(656, 693, 'Tangibari', 'Munshiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(657, 657, 'Bakshiganj', 'Jamalpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(658, 738, 'Jhenaigati', 'Sherpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(659, 739, 'Nakla', 'Sherpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(660, 740, 'Nalitabari', 'Sherpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(661, 741, 'Sherpur Sadar', 'Sherpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(662, 742, 'Sribordi', 'Sherpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(663, 962, 'Zia Nagar (Indurkani)', 'Perojpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(664, 956, 'Bhandaria', 'Perojpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(665, 957, 'Kaukhali (Perojpur)', 'Perojpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(666, 958, 'Mothbaria', 'Perojpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(667, 959, 'Nesarabad (Shawrupkathi)', 'Perojpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(668, 960, 'Nazirpur', 'Perojpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(669, 961, 'Pirojpur Sadar', 'Perojpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(670, 978, 'Chandpur Sadar', 'Chandpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(671, 979, 'Faridganj', 'Chandpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(672, 980, 'Haimchar', 'Chandpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(673, 983, 'Matlab (South)', 'Chandpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(674, 984, 'Matlab (North)(Chengarchar)', 'Chandpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(675, 638, 'Alfadanga', 'Faridpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(676, 639, 'Bhanga', 'Faridpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(677, 640, 'Boalmari', 'Faridpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(678, 641, 'Char Bhadrasan', 'Faridpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(679, 642, 'Faridpur Sadar', 'Faridpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(680, 643, 'Madhukhali', 'Faridpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(681, 644, 'Nagarkanda', 'Faridpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(682, 645, 'Sadarpur', 'Faridpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(683, 646, 'Saltha', 'Faridpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(684, 748, 'Kalihati', 'Tangail', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(685, 749, 'Mirzapur', 'Tangail', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(686, 751, 'Nagarpur', 'Tangail', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(687, 752, 'Shakhipur', 'Tangail', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(688, 753, 'Tangail Sadar', 'Tangail', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(689, 743, 'Bashail', 'Tangail', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(690, 744, 'Bhuapur', 'Tangail', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(691, 745, 'Delduar', 'Tangail', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(692, 945, 'Jhalokathi Sadar', 'Jhalokathi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(693, 946, 'Kathalia', 'Jhalokathi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(694, 947, 'Nalchiti', 'Jhalokathi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(695, 948, 'Rajapur (Jhalokathi)', 'Jhalokathi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(696, 1711, 'Konokpur (Moulvibazar)', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(697, 1712, 'Adompur Bazar - Kamalganj', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(698, 1715, 'Kazir Bazar (Moulvibazar)', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(699, 894, 'Kamalganj', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(700, 896, 'Moulvibazar Sadar', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(701, 897, 'Rajnagar', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(702, 898, 'Sreemongal', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(703, 1702, 'Sarkar Bazar (Moulvibazar)', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(704, 1703, 'Notun Bridge (Moulvibazar)', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(705, 1622, 'Shamshernagar (Moulvibazar)', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(706, 1623, 'Sherpur (Moulvibazar)', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(707, 1704, 'Tarapasha Bazar - Rajnagar', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(708, 1705, 'Munshibazar - Kamalganj', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(709, 1706, 'Munshibazar - Rajnagar', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(710, 1707, 'Tengra Bazar - Rajnagar', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(711, 1708, 'Mukam Bazar - Radar Unit (Moulvibazar)', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(712, 1710, 'Patanushar - Shamshernagar', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(713, 1515, 'Chowdhury Bazar (Habiganj)', 'Habiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(714, 1516, 'Sultanmahmudpur', 'Habiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(715, 889, 'Habiganj Sadar', 'Habiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(716, 1517, 'Gatiabazar', 'Habiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(717, 890, 'Lakhai', 'Habiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(718, 1518, 'Mahmudabad', 'Habiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(719, 1519, 'Duliakal', 'Habiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(720, 892, 'Nabiganj', 'Habiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(721, 1520, 'Mohonpur (Habiganj)', 'Habiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(722, 885, 'Ajmeriganj', 'Habiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(723, 887, 'Baniachang', 'Habiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(724, 1514, 'Rajnogor', 'Habiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(725, 1107, 'Badarganj', 'Rangpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(726, 1108, 'Gangachara', 'Rangpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(727, 1109, 'Kaunia (Rangpur)', 'Rangpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(728, 1110, 'Mithapukur', 'Rangpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(729, 1111, 'Pirgacha', 'Rangpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(730, 1112, 'Pirganj(Rangpur)', 'Rangpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(731, 1113, 'Rangpur Sadar', 'Rangpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(732, 1114, 'Taraganj', 'Rangpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(733, 773, 'Keshabpur', 'Jessore', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(734, 774, 'Manirampur', 'Jessore', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(735, 775, 'Sharsha', 'Jessore', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(736, 769, 'Bagherpara', 'Jessore', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(737, 770, 'Chowgacha', 'Jessore', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(738, 1129, 'Benapole', 'Jessore', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(739, 771, 'Jessore Sadar', 'Jessore', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(740, 772, 'Jhikargacha', 'Jessore', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(741, 1102, 'Atwari (Panchagarh)', 'Panchagarh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(742, 1103, 'Boda', 'Panchagarh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(743, 1104, 'Debiganj', 'Panchagarh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(744, 1105, 'Panchagarh Sadar', 'Panchagarh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(745, 1106, 'Tetulia', 'Panchagarh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(746, 1099, 'Kishoreganj ( Nilphamari)', 'Nilphamari', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(747, 1100, 'Nilphamari Sadar', 'Nilphamari', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(748, 1096, 'Dimla', 'Nilphamari', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(749, 1097, 'Domar', 'Nilphamari', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(750, 1098, 'Jaldhaka', 'Nilphamari', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(751, 1021, 'Ramu', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(752, 1023, 'Ukhia', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(753, 1576, 'Kalur Dokan', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(754, 1577, 'Alir Jahal Road', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(755, 966, 'Nakhoyngchari', 'Bandarban', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(756, 1578, 'Barmis Market', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(757, 1579, 'Bazar Ghata', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(758, 1580, 'Laldighir Par (Cox\'s Bazar)', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(759, 1581, 'Holiday Mor(Cox\'s Bazar)', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(760, 1582, 'Laboni Point', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(761, 1583, 'Sughandha Point', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(762, 1584, 'Marin Drive Road', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(763, 1585, 'Sonar Tara', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(764, 1586, 'Jilonjha', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(765, 1587, 'Tarabaniyer chora', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(766, 1588, 'Romaliyer chora', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(767, 1589, 'Khurushkul', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(768, 1590, 'P M Khali', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(769, 1591, 'Somity Para', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(770, 1017, 'Kolatoli (Cox\'s Bazar)', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(771, 938, 'Bhola Sadar', 'Bhola', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(772, 939, 'Borhanuddin', 'Bhola', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(773, 941, 'Daulatkhan', 'Bhola', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(774, 944, 'Tajumuddin', 'Bhola', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(775, 924, 'Bamna', 'Barguna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(776, 925, 'Barguna Sadar', 'Barguna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(777, 926, 'Betagi', 'Barguna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(778, 927, 'Patharghata (Barguna)', 'Barguna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(779, 876, 'Belkuchi', 'Sirajganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(780, 877, 'Chowhali', 'Sirajganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(781, 878, 'Kamarkhanda', 'Sirajganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(782, 879, 'Kazipur', 'Sirajganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(783, 880, 'Raiganj', 'Sirajganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(784, 881, 'Shahajadpur (Sirajganj)', 'Sirajganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(785, 882, 'Sirajganj Sadar', 'Sirajganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(786, 883, 'Tarash', 'Sirajganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(787, 884, 'Ullapara', 'Sirajganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(788, 857, 'Atgharia', 'Pabna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(789, 858, 'Bera', 'Pabna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(790, 859, 'Bhangura', 'Pabna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(791, 860, 'Chatmohar', 'Pabna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(792, 861, 'Faridpur ( Pabna )', 'Pabna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(793, 863, 'Pabna Sadar', 'Pabna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(794, 864, 'Santhia', 'Pabna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(795, 865, 'Sujanagar', 'Pabna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(796, 1616, 'Banwarinagar (Pabna)', 'Pabna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(797, 1617, 'Debottar (Pabna)', 'Pabna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(798, 1618, 'Kashinathpur (Pabna)', 'Pabna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(799, 1619, 'Nakalia (Pabna)', 'Pabna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(800, 1621, 'Sagarkandi (Pabna)', 'Pabna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(801, 855, 'Natore Sadar', 'Natore', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(802, 856, 'Singra', 'Natore', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(803, 851, 'Baghatipara', 'Natore', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(804, 852, 'Baraigram', 'Natore', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(805, 853, 'Gurudaspur', 'Natore', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(806, 854, 'Lalpur', 'Natore', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(807, 840, 'Atrai', 'Naogaon', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(808, 841, 'Badalgachi', 'Naogaon', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(809, 845, 'Naogaon Sadar', 'Naogaon', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(810, 849, 'Raninagar', 'Naogaon', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(811, 835, 'Akkelpur', 'Joypurhat', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(812, 836, 'Joypurhat Sadar', 'Joypurhat', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(813, 837, 'Kalai', 'Joypurhat', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(814, 838, 'Khetlal', 'Joypurhat', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(815, 839, 'Panchbibi', 'Joypurhat', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(816, 811, 'Assasuni', 'Satkhira', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(817, 812, 'Debhata', 'Satkhira', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(818, 813, 'Kaliganj(Satkhira)', 'Satkhira', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(819, 814, 'Kolaroa', 'Satkhira', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(820, 815, 'Satkhira Sadar', 'Satkhira', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(821, 816, 'Shyamnagar', 'Satkhira', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(822, 817, 'Tala', 'Satkhira', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(823, 805, 'Gangni', 'Meherpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(824, 806, 'Meherpur Sadar', 'Meherpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(825, 807, 'Mujibnagar', 'Meherpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(826, 734, 'Gosairhat', 'Shariatpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(827, 735, 'Zajira', 'Shariatpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(828, 736, 'Naria', 'Shariatpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(829, 737, 'Shariatpur Sadar', 'Shariatpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(830, 732, 'Bhedarganj', 'Shariatpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(831, 733, 'Damudiya', 'Shariatpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(832, 727, 'Baliakandi', 'Rajbari', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(833, 728, 'Goalunda', 'Rajbari', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(834, 729, 'Pangsha', 'Rajbari', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(835, 730, 'Rajbari Sadar', 'Rajbari', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(836, 731, 'Kalukhali', 'Rajbari', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(837, 681, 'Daulatpur(Manikganj)', 'Manikganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(838, 682, 'Ghior', 'Manikganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(839, 683, 'Harirampur (Manikganj)', 'Manikganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(840, 684, 'Manikganj Sadar', 'Manikganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(841, 685, 'Saturia', 'Manikganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(842, 686, 'Shibalaya', 'Manikganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(843, 687, 'Singair', 'Manikganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(844, 652, 'Gopalganj Sadar', 'Gopalganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(845, 653, 'Kasiani', 'Gopalganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(846, 654, 'Kotalipara', 'Gopalganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(847, 655, 'Maksudpur', 'Gopalganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(848, 656, 'Tungipara', 'Gopalganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(849, 1115, 'Baliadangi', 'Thakurgaon', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(850, 1134, 'Shibganj (Thakurgaon Sadar)', 'Thakurgaon', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(851, 1116, 'Haripur', 'Thakurgaon', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(852, 1117, 'Pirganj(Thakurgaon)', 'Thakurgaon', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(853, 1118, 'Ranishankail', 'Thakurgaon', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(854, 1119, 'Thakurgaon Sadar', 'Thakurgaon', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(855, 717, 'Atpara', 'Netrokona', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(856, 718, 'Barhatta', 'Netrokona', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(857, 719, 'Durgapur(Netrokona)', 'Netrokona', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(858, 720, 'Kalmakanda', 'Netrokona', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(859, 721, 'Kendua', 'Netrokona', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(860, 722, 'Khaliajuri', 'Netrokona', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(861, 723, 'Madan', 'Netrokona', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(862, 724, 'Mohanganj', 'Netrokona', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(863, 725, 'Netrokona Sadar', 'Netrokona', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(864, 726, 'Purbadhala (Netrokona)', 'Netrokona', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(865, 903, 'Dharmapasha', 'Sunamganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(866, 712, 'Monohardi', 'Norshingdi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(867, 713, 'Velanogor (Narsingdi)', 'Norshingdi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(868, 714, 'Palash', 'Norshingdi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(869, 716, 'Shibpur', 'Norshingdi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(870, 1505, 'Madhabdi (Narsingdi)', 'Norshingdi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(871, 1506, 'Babur Haat (Narsingdi)', 'Norshingdi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(872, 1507, 'Pachdona More (Narsingdi)', 'Norshingdi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(873, 1508, 'Shaheprotab More (Narsingdi)', 'Norshingdi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(874, 1509, 'West Brammondi (Narsingdi)', 'Norshingdi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(875, 1510, 'East Brammondi (Narsingdi)', 'Norshingdi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(876, 1511, 'Songita Bazar (Narsingdi)', 'Norshingdi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(877, 1512, 'Shatirpara', 'Norshingdi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(878, 1513, 'Hasnabad Bazar (Narsingdi)', 'Norshingdi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(879, 1024, 'Chagalnayya', 'Feni', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(880, 1025, 'Daganbhuiyan', 'Feni', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(881, 1026, 'Feni Sadar', 'Feni', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(882, 1027, 'Parshuram', 'Feni', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(883, 1028, 'Fulgazi', 'Feni', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(884, 1029, 'Sonagazi', 'Feni', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(885, 1072, 'Khanshama', 'Dinajpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(886, 1074, 'Parbatipur', 'Dinajpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(887, 1483, 'College mor (Dinajpur)', 'Dinajpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(888, 1484, 'Boromath (Dinajpur)', 'Dinajpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(889, 1485, 'Pulhat', 'Dinajpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(890, 1486, 'Newtown (Dinajpur)', 'Dinajpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(891, 1487, 'Lilir mor', 'Dinajpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(892, 1488, 'Modern mor (Dinajpur)', 'Dinajpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(893, 1063, 'Birganj', 'Dinajpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(894, 1064, 'Birol', 'Dinajpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(895, 1065, 'Bochaganj', 'Dinajpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(896, 1066, 'Chirirbandar', 'Dinajpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(897, 1067, 'Baluadanga (Dinajpur)', 'Dinajpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(898, 1071, 'Kaharole', 'Dinajpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(899, 1075, 'Fulchari', 'Gaibandha', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(900, 1076, 'Gaibandha Sadar', 'Gaibandha', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(901, 1077, 'Gobindaganj ( Gaibandha )', 'Gaibandha', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(902, 1078, 'Palashbari', 'Gaibandha', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(903, 1079, 'Sadullapur', 'Gaibandha', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(904, 1080, 'Shaghatta', 'Gaibandha', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(905, 1081, 'Sundarganj', 'Gaibandha', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(906, 764, 'Alamdanga', 'Chuadanga', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(907, 765, 'Chuadanga Sadar', 'Chuadanga', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(908, 766, 'Damurhuda', 'Chuadanga', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(909, 767, 'Jibannagar', 'Chuadanga', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(910, 866, 'Bagha', 'Rajshahi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(911, 867, 'Bagmara (Rajshahi)', 'Rajshahi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(912, 868, 'Charghat', 'Rajshahi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(913, 869, 'Durgapur(Rajshahi)', 'Rajshahi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(914, 870, 'Godagari', 'Rajshahi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(915, 871, 'Mohanpur (Rajshahi)', 'Rajshahi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(916, 872, 'Paba', 'Rajshahi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(917, 873, 'Putia', 'Rajshahi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(918, 874, 'Tanore', 'Rajshahi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(919, 875, 'Sadar', 'Rajshahi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(920, 1121, 'Rajshahi Shadar', 'Rajshahi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(921, 801, 'Magura Sadar', 'Magura', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(922, 802, 'Mohammadpur (Magura)', 'Magura', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(923, 803, 'Shalikha', 'Magura', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(924, 804, 'Sreepur (Magura)', 'Magura', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(925, 808, 'Kalia', 'Narail', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(926, 809, 'Lohagara(Narail)', 'Narail', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(927, 810, 'Narail Sadar', 'Narail', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(928, 1053, 'Barkal', 'Rangamati', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(929, 1054, 'Belaichari', 'Rangamati', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(930, 1055, 'Jurachari', 'Rangamati', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(931, 1056, 'Kaptai', 'Rangamati', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(932, 1057, 'Kawkhali (Rangamati)', 'Rangamati', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(933, 1058, 'Langadu', 'Rangamati', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(934, 1059, 'Naniarchar', 'Rangamati', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(935, 1060, 'Rajasthali', 'Rangamati', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(936, 1061, 'Rangamati Sadar', 'Rangamati', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(937, 1416, 'Kaptai Kaptai Project', 'Rangamati', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(938, 1417, 'Kaptai Nuton Bazar', 'Rangamati', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(939, 1418, 'Kaptai Sadar', 'Rangamati', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(940, 800, 'Mirpur (Kushtia)', 'Kushtia', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(941, 795, 'Bheramara', 'Kushtia', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(942, 796, 'Daulatpur (Kushtia)', 'Kushtia', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(943, 797, 'Khoksha', 'Kushtia', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(944, 798, 'Kumarkhali', 'Kushtia', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(945, 799, 'Kushtia Sadar', 'Kushtia', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(946, 830, 'Bholahat', 'Chapai Nawabganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(947, 831, 'Gomastapur', 'Chapai Nawabganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(948, 832, 'Nachole', 'Chapai Nawabganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(949, 833, 'Nawabganj Sadar', 'Chapai Nawabganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(950, 834, 'Shipganj ( Chapai )', 'Chapai Nawabganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(951, 1126, 'Chapai Nawabganj Sadar', 'Chapai Nawabganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(952, 776, 'Kotchandpur', 'Jhenaidah', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(953, 777, 'Harinakunda', 'Jhenaidah', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(954, 778, 'Jhenaidah Sadar', 'Jhenaidah', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(955, 779, 'Kaliganj(Jhenaidah)', 'Jhenaidah', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(956, 780, 'Moheshpur', 'Jhenaidah', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(957, 781, 'Shailkupa', 'Jhenaidah', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(958, 1045, 'Companiganj (Noakhali)', 'Noakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(959, 1046, 'Hatiya', 'Noakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(960, 1047, 'Maijdee (Noakhali)', 'Noakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(961, 1048, 'Senbag', 'Noakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(962, 1049, 'Sonaimuri', 'Noakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(963, 1050, 'Subarnachar', 'Noakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(964, 1051, 'Kabir Hat', 'Noakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(965, 1043, 'Begumganj', 'Noakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(966, 1044, 'Chatkhil', 'Noakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(967, 1601, 'Alexandar', 'Laksmipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(968, 1038, 'Laksmipur Sadar', 'Laksmipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(969, 1039, 'Ramgati', 'Laksmipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(970, 1040, 'Ramganj', 'Laksmipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(971, 1041, 'Raipur (Lakshmipur)', 'Laksmipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(972, 1042, 'Kamalnagar', 'Laksmipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(973, 1082, 'Bhurungamari', 'Kurigram', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(974, 1083, 'Chilmary', 'Kurigram', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(975, 1084, 'Fulbari (Kurigram)', 'Kurigram', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(976, 1085, 'Kurigram Sadar', 'Kurigram', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(977, 1086, 'Nageswari', 'Kurigram', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(978, 1087, 'Rajarhat', 'Kurigram', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(979, 1088, 'Rajibpur', 'Kurigram', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(980, 1089, 'Rowmari', 'Kurigram', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(981, 1090, 'Ulipur', 'Kurigram', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(982, 676, 'Tarail', 'Kishoreganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(983, 668, 'Itna', 'Kishoreganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(984, 669, 'Karimganj', 'Kishoreganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(985, 670, 'Katiadi', 'Kishoreganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(986, 671, 'Kishoreganj Sadar', 'Kishoreganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(987, 664, 'Austogram', 'Kishoreganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(988, 665, 'Bajitpur', 'Kishoreganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(989, 673, 'Mithamain', 'Kishoreganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(990, 667, 'Hosainpur', 'Kishoreganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(991, 674, 'Nikli', 'Kishoreganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(992, 675, 'Pakundia', 'Kishoreganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(993, 828, 'Sonatola', 'Bogra', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(994, 829, 'Shajahanpur (Bogura)', 'Bogra', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(995, 818, 'Adamdighi (Bogra)', 'Bogra', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(996, 819, 'Bogra Sadar', 'Bogra', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(997, 820, 'Dhunot', 'Bogra', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(998, 821, 'Dhubchanchia', 'Bogra', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(999, 822, 'Gabtali (Bogra)', 'Bogra', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1000, 823, 'Kahaloo', 'Bogra', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1001, 824, 'Nandigram', 'Bogra', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1002, 825, 'Sariakandi', 'Bogra', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1003, 826, 'Sherpur (Bogra)', 'Bogra', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1004, 827, 'Shibganj ( Bogra )', 'Bogra', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1005, 768, 'Noapara (Jessore)', 'Jessore', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1006, 1052, 'Baghaichari', 'Rangamati', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1007, 1030, 'Dighinala', 'Khagrachari', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1008, 1031, 'Khagrachari Sadar', 'Khagrachari', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1009, 1032, 'Laksmichari', 'Khagrachari', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1010, 1033, 'Mohalchari', 'Khagrachari', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1011, 1034, 'Manikchari', 'Khagrachari', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1012, 1035, 'Matiranga', 'Khagrachari', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1013, 1036, 'Panchari', 'Khagrachari', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1014, 1037, 'Ramgor', 'Khagrachari', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1015, 689, 'Lauhajang', 'Munshiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1016, 692, 'Sreenagar', 'Munshiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1017, 359, 'Dohar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(1018, 446, 'Nawabgonj (Dhaka)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(1019, 1629, 'Chandura (Brahmanbaria)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1020, 1630, 'Singarbil (Brahmanbaria)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1021, 1521, 'Kawtoly (Brahmanbaria)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1022, 1631, 'Awliya Bazar (Brahmanbaria)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1023, 1522, 'T.A Road (Brahmanbaria)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1024, 1632, 'Poirtola (Brahmanbaria)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1025, 1523, 'Sarak bazar (Brahmanbaria)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1026, 1633, 'Ulchapara (Brahmanbaria)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1027, 1524, 'Moddopara (Brahmanbaria)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53');
INSERT INTO `districts` (`id`, `area_id`, `area_name`, `district`, `shippingfee`, `partialpayment`, `created_at`, `updated_at`) VALUES
(1028, 1634, 'Bhadugor (Brahmanbaria)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1029, 1525, 'Birashar (Brahmanbaria)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1030, 1635, 'Kumarshil more (Brahmanbaria)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1031, 1526, 'Medda (Brahmanbaria)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1032, 1527, 'Gatura- Pirbari (Brahmanbaria)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1033, 970, 'Akhaura', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1034, 973, 'Paikpara (Brahmanbaria Sadar)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1035, 1626, 'Bijoynagor (Brahmanbaria)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1036, 1627, 'Shahbajpur (Brahmanbaria)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1037, 1628, 'Sohilpur (Brahmanbaria)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1038, 1101, 'Saidpur', 'Nilphamari', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1039, 755, 'Bagerhat Sadar', 'Bagerhat', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1040, 756, 'Chitalmari', 'Bagerhat', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1041, 757, 'Fakirhat (Bagerhat)', 'Bagerhat', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1042, 758, 'Kachua(Bagerhat)', 'Bagerhat', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1043, 759, 'Mollarhat', 'Bagerhat', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1044, 760, 'Mongla', 'Bagerhat', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1045, 761, 'Morelganj', 'Bagerhat', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1046, 762, 'Rampal', 'Bagerhat', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1047, 763, 'Sarankhola', 'Bagerhat', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1048, 1091, 'Aditmari', 'Lalmonirhat', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1049, 1092, 'Hatibandha (Lalmonirhat)', 'Lalmonirhat', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1050, 1093, 'Kaliganj(Lalmonirhat)', 'Lalmonirhat', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1051, 1094, 'Lalmonirhat Sadar', 'Lalmonirhat', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1052, 1095, 'Patgram', 'Lalmonirhat', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1053, 1489, 'Old bustand (Sunamganj)', 'Sunamganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1054, 1490, 'Kazirpoint (Sunamganj)', 'Sunamganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1055, 1491, 'Hason Nagar', 'Sunamganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1056, 1492, 'Moddho bazar (Sunamganj)', 'Sunamganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1057, 1493, 'wazkhali', 'Sunamganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1058, 900, 'Biswambharpur', 'Sunamganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1059, 902, 'Derai', 'Sunamganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1060, 905, 'Jagannathpur', 'Sunamganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1061, 906, 'Jamalganj', 'Sunamganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1062, 907, 'Sulla', 'Sunamganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1063, 908, 'Traffic Point (Sunamganj Sadar)', 'Sunamganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1064, 909, 'Taherpur', 'Sunamganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1065, 910, 'South Sunamganj', 'Sunamganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1066, 964, 'Bandarban Sadar', 'Bandarban', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1067, 967, 'Rawanchari', 'Bandarban', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1068, 968, 'Ruma', 'Bandarban', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1069, 1130, 'soho area', 'Bandarban', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1070, 969, 'Thanchi', 'Bandarban', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1071, 1598, 'SDA', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(1072, 1391, 'Fatikchhari Harualchhari', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1073, 1451, 'Raozan Fatepur', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1074, 1392, 'Fatikchhari Najirhat', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1075, 990, 'Fatikchari', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1076, 1452, 'Raozan Guzra Noapara', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1077, 1393, 'Fatikchhari Nanupur', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1078, 991, 'Hathazari', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1079, 1453, 'Raozan jagannath Hat', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1080, 1454, 'Raozan Kundeshwari', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1081, 1394, 'Fatikchhari Narayanhat', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1082, 1455, 'Raozan Mohamuni', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1083, 1456, 'Raozan Pouroshobha', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1084, 995, 'Rangunia', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1085, 1457, 'Rauzan Gahira', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1086, 996, 'Raojan', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1087, 1399, 'Chattogram University', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1088, 1400, 'Hathazari Fatahabad', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1089, 1401, 'Hathazari Gorduara', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1090, 1402, 'Hathazari Katirhat', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1091, 1403, 'Hathazari Madrasa', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1092, 1404, 'Hathazari Mirzapur', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1093, 1463, 'Sayad Bari', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1094, 1405, 'Hathazari Nuralibari', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1095, 1432, 'Muradnagar - Hathazari', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1096, 1406, 'Hathazari Yunus Nagar', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1097, 1381, 'Dakkhin Ghatchak', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1098, 1414, 'Kadeer Nagar', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1099, 1415, 'Kaptai Chandraghona', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1100, 1472, 'Uttar Gatchak', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1101, 1445, 'Rangunia Dhamair', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1102, 1446, 'Rangunia Sadar', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1103, 1447, 'Ranir Hat', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1104, 1448, 'Raozan B.I.T Post Office', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1105, 1389, 'Fakirkill', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1106, 1449, 'Raozan Beenajuri', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1107, 1390, 'Fatikchhari Bhandar Sharif', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1108, 1450, 'Raozan Dewanpur', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1109, 1424, 'Mirsharai Abutorab', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1110, 1425, 'Mirsharai Azampur', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1111, 1426, 'Mirsharai Bharawazhat', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1112, 1427, 'Mirsharai Darrogahat', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1113, 993, 'Mirsarai', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1114, 1428, 'Mirsharai Joarganj', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1115, 1429, 'Mirsharai Korerhat', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1116, 1430, 'Mirsharai Mohazanhat', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1117, 1364, 'Boalkhali Sakpura', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1118, 994, 'Patiya', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1119, 1365, 'Boalkhali Saroatoli', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1120, 1138, 'Karnaphuli', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1121, 1412, 'Jaldia Marine Academy', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1122, 1413, 'Jaldia Merine Accade', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1123, 1441, 'Patiya Budhpara', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1124, 1442, 'Patiya Sadar', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1125, 1356, 'Anawara Battali', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1126, 1357, 'Anawara Paroikora', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1127, 1359, 'Boalkhali Charandwip', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1128, 1360, 'Boalkhali Iqbal Park', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1129, 986, 'Anwara', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1130, 1361, 'Boalkhali Kadurkhal', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1131, 1362, 'Boalkhali Kanungopara', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1132, 1363, 'Boalkhali Sadar', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1133, 988, 'Boalkhali', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1134, 1018, 'Kutubdia', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1135, 963, 'Ali Kadam', 'Bandarban', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1136, 1019, 'Moheshkhali', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1137, 1020, 'Pekua', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1138, 965, 'Lama', 'Bandarban', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1139, 1016, 'Chakoria', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1140, 919, 'Zakiganj', 'Sylhet', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1141, 893, 'Barlekha', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1142, 899, 'Juri', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1143, 912, 'Beanibazar', 'Sylhet', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1144, 972, 'Bancharampur (Nabinagar)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1145, 974, 'Kashba (Nabinagar)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1146, 975, 'Nabinagar (Nabinagar Hub)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1147, 933, 'Gournadi (Barisal)', 'Barisal', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1148, 934, 'Hijla', 'Barisal', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1149, 936, 'Muladi', 'Barisal', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1150, 937, 'Wazirpur', 'Barisal', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1151, 928, 'Agailjhara', 'Barisal', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1152, 1073, 'Nawabganj (Dinajpur)', 'Dinajpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1153, 1062, 'Birampur', 'Dinajpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1154, 1068, 'Phulbari (Dinajpur)', 'Dinajpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1155, 1069, 'Ghoraghat', 'Dinajpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1156, 1070, 'Hakimpur', 'Dinajpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1157, 711, 'Belabo', 'Norshingdi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1158, 715, 'Raipura (Bhairab)', 'Norshingdi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1159, 971, 'Ashuganj (Bhairab)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1160, 976, 'Nasirnagar (Bhairab Hub)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1161, 977, 'Sarail (Bhairab Hub)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1162, 672, 'Kuliarchar', 'Kishoreganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1163, 666, 'Bhairab', 'Kishoreganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1164, 1482, 'Gouripur (Comilla)', 'Comilla', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1165, 1006, 'Daudkandi', 'Comilla', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1166, 1008, 'Homna', 'Comilla', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1167, 1010, 'Meghna', 'Comilla', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1168, 1013, 'Titas', 'Comilla', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1169, 901, 'Chattak', 'Sunamganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1170, 904, 'Dowarabazar', 'Sunamganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1171, 709, 'Rupganj', 'Narayanganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1172, 175, 'Bawaliapara (Narayangaj)', 'Narayanganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1173, 706, 'Araihazar', 'Narayanganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1174, 1478, 'Vobanipur Gazipur', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1175, 1570, 'Rajabari Sreepur', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1176, 1479, 'Barmi Sreepur (Gazipur)', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1177, 1480, 'Fulbaria Gazipur', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1178, 650, 'Kapasia', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1179, 1555, 'Porabari Bazar', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1180, 651, 'Sreepur(Gazipur)', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1181, 1556, 'Dhaladia Gazipur', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1182, 1557, 'Hotapara', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1183, 1558, 'Bager bazar', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1184, 1559, 'Member Bari Gazipur', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1185, 1560, 'Gorgoria masterbari', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1186, 1561, 'Mc Bazar', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1187, 1562, 'Nayanpur Sreepur', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1188, 1475, 'Mawna', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1189, 1567, 'Joyna Bazar', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1190, 1476, 'Rajendrapur', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1191, 1477, 'Bhawal Gazipur', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1192, 1004, 'Chowddagram', 'Comilla', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1193, 1009, 'Laksam', 'Comilla', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1194, 1012, 'Nangolkot', 'Comilla', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1195, 1014, 'Monoharganj', 'Comilla', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1196, 787, 'Koira', 'Khulna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1197, 788, 'Paikgacha', 'Khulna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1198, 1592, 'Amadee Bazar', 'Khulna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1199, 1593, 'kopilmuni Bazar', 'Khulna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1200, 888, 'Chunarughat (Shayestaganj Hub)', 'Habiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1201, 1599, 'Shayestaganj (Shayestaganj Hub)', 'Habiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1202, 891, 'Madhabpur (Shayestaganj Hub)', 'Habiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1203, 1614, 'Ranigaon (Shayestaganj Hub)', 'Habiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1204, 1615, 'Putijuri (Shayestaganj Hub)', 'Habiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1205, 886, 'Bahubal (Shayestaganj Hub)', 'Habiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1206, 746, 'Ghatail', 'Tangail', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1207, 747, 'Gopalpur (Tangail)', 'Tangail', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1208, 750, 'Modhupur', 'Tangail', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1209, 754, 'Dhanbari', 'Tangail', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1210, 694, 'Valuka', 'Mymensingh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1211, 698, 'Goffargaon', 'Mymensingh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1212, 705, 'Trishal', 'Mymensingh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1213, 1022, 'Teknaf', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1214, 997, 'Sandwip (Guptachara)', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1215, 1459, 'Sandwip Shiberhat', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1216, 1460, 'Sandwip Urirchar', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1217, 1610, 'Sandwip (Enam Nagar)', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1218, 1611, 'Sandwip (Complex)', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1219, 1612, 'Sandwip (Kalapaniya)', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1220, 1613, 'Sandwip (Gasua)', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1221, 842, 'Dhamoirhat', 'Naogaon', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1222, 843, 'Manda(Naogaon)', 'Naogaon', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1223, 844, 'Mahadebpur', 'Naogaon', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1224, 846, 'Niamatpur', 'Naogaon', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1225, 847, 'Patnitala', 'Naogaon', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1226, 848, 'Porsha', 'Naogaon', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1227, 850, 'Shapahar', 'Naogaon', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1228, 981, 'Hajiganj (Chandpur)', 'Chandpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1229, 982, 'Kachua(Chandpur)', 'Chandpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1230, 985, 'Shahrasti', 'Chandpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1231, 862, 'Iswardi', 'Pabna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1232, 1620, 'Pakshi (Pabna)', 'Pabna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1233, 417, 'Konapara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(1234, 278, 'Demra', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1235, 1723, 'Basher pull (Demra)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1236, 1724, 'Bamuail (Demra)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1237, 1725, 'Sharuliya (Demra)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1238, 1726, 'Rani mohol (Demra)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1239, 1727, 'Staffquater (Demra)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1240, 1728, 'Demra bazar (Demra)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1241, 1729, 'Hajinogar (Demra)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1242, 1730, 'Boxnagar (Demra)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1243, 1731, 'Badsha mia road (Demra)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1244, 1732, 'Muslimnagar (Demra)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1245, 413, 'Matuail', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1246, 1305, 'Mollartek', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1247, 1150, 'Mollapara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1248, 68, 'Sonali Bank Staff Quarter', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1249, 1306, 'Gawair', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1250, 1151, 'Azampur (East)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1251, 1307, 'Kosaibari', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1252, 70, 'Kawla', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1253, 1308, 'Prembagan', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1254, 71, 'Naddapara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1255, 1309, 'Kachkura', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1256, 1310, 'Helal Market', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1257, 1311, 'Chamur Khan', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1258, 1312, 'Society', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1259, 1313, 'Ismailkholla', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1260, 1292, 'Uttarkhan Mazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1261, 1314, 'Masterpara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1262, 1159, 'Azampur (West) (Uttara)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1263, 1293, 'Dakshinkhan Bazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1264, 1315, 'Munda', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1265, 1294, 'Hajipara-Dakshinkhan', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1266, 1316, 'Barua', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1267, 1296, 'Joynal Market', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1268, 1297, 'Johura Market', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1269, 1298, 'Habib Market', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1270, 1319, 'Ainusbag-Dakshinkhan', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1271, 46, 'Ainusbag', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1272, 47, 'Uttarkhan', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1273, 48, 'Dakshinkhan', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1274, 49, 'Fayedabad', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1275, 1299, 'BDR Market-House Building', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1276, 50, 'Ashkona', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1277, 1651, 'Uttara Sector - 2', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1278, 1300, 'BDR Market-Sector 6', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1279, 1652, 'Uttara Sector - 6', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1280, 1301, 'Moinartek', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1281, 1653, 'Uttara Sector - 8', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1282, 1302, 'Atipara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1283, 1147, 'Uttara Sector-4', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1284, 1303, 'Kot Bari', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1285, 1148, 'Goaltek', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1286, 1304, 'Dewan City', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1287, 1149, 'Chalabon', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1288, 940, 'Charfession', 'Bhola', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1289, 942, 'Lalmohan', 'Bhola', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1290, 943, 'Manpura', 'Bhola', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1291, 1569, 'Chondra Gazipur', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1292, 1738, 'Goailbari bazar (Gazipur)', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1293, 1739, 'Hatimara (Gazipur)', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1294, 1740, 'Sardagonj (Gazipur)', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1295, 1741, 'Ambagh (Gazipur)', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1296, 1742, 'Fulbaria bazar (Gazipur)', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1297, 1743, 'Madhobpur (Gazipur)', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1298, 1744, 'Kabirpur (Gazipur)', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1299, 1745, 'Walton high-tech (Gazipur)', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1300, 1746, 'Walton micro-tech (Gazipur)', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1301, 1747, 'Mollapara (Gazipur)', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1302, 1748, 'Jalsukha (Gazipur)', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1303, 1749, 'Gosatra (Gazipur)', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1304, 648, 'Kaliakoir', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1305, 1563, 'Konabari', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1306, 1564, 'Mouchak Gazipur', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1307, 1734, 'Vannara (Gazipur)', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1308, 1565, 'Kashempur', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1309, 1566, 'Shafipur', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1310, 1735, 'Sardarganj (Gazipur)', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1311, 1736, 'Sultan Market (Gazipur)', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1312, 1568, 'Pollibiddut Gazipur', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1313, 1737, 'Baroipara (Gazipur)', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1314, 1602, 'Kuakata', 'Patuakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1315, 1604, 'Khepupara', 'Patuakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1316, 1605, 'Payra port', 'Patuakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1317, 923, 'Amtali', 'Barguna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1318, 1608, 'Mahipur', 'Patuakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1319, 953, 'Kalapara', 'Patuakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1320, 1750, 'Companyganj (Comilla)', 'Comilla', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1321, 1011, 'Muradnagar - Cumilla', 'Comilla', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1322, 1713, 'Tilagao - Kulaura', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1323, 1714, 'Bhatera - Kulaura', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1324, 895, 'Kulaura', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1325, 1624, 'Baramchal (Kulaura)', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1326, 1625, 'Robir Bazar (Kulaura)', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1327, 1709, 'Brahman Bazar - Kulaura', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1328, 989, 'Chandanaish', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1329, 992, 'Lohagara', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1330, 1461, 'Satkania Baitul Ijjat', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1331, 1462, 'Satkania Bazalia', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1332, 998, 'Satkania', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1333, 1408, 'Jaldi Banigram', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1334, 1409, 'Jaldi Gunagari', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1335, 1410, 'Jaldi Khan Bahadur', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1336, 1411, 'Jaldi Sadar', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1337, 1384, 'East Joara Barma', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1338, 1385, 'East Joara Dohazari', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1339, 1386, 'East Joara East Joara', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1340, 1387, 'East Joara Gachbaria', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1341, 1421, 'Lohagara Chunti', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1342, 1422, 'Lohagara Padua', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1343, 987, 'Banshkhali', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54');

-- --------------------------------------------------------

--
-- Table structure for table `ecom_pixels`
--

CREATE TABLE `ecom_pixels` (
  `id` int(10) UNSIGNED NOT NULL,
  `code` varchar(255) NOT NULL,
  `status` tinyint(4) NOT NULL,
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
-- Table structure for table `general_settings`
--

CREATE TABLE `general_settings` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(55) NOT NULL,
  `white_logo` varchar(255) NOT NULL,
  `dark_logo` varchar(255) NOT NULL,
  `favicon` varchar(255) NOT NULL,
  `copyright` varchar(155) DEFAULT NULL,
  `description` longtext DEFAULT NULL,
  `status` tinyint(4) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `general_settings`
--

INSERT INTO `general_settings` (`id`, `name`, `white_logo`, `dark_logo`, `favicon`, `copyright`, `description`, `status`, `created_at`, `updated_at`) VALUES
(2, 'Cozyxyz', 'public/uploads/settings/1761050823-dark-red-maroon-modern-tech-general-news-logo-(3).webp', 'public/uploads/settings/1761050379-dark-red-maroon-modern-tech-general-news-logo-(2).webp', 'public/uploads/settings/1761050790-dark-red-maroon-modern-tech-general-news-logo-(3).webp', NULL, '<b>sadf</b>', 1, '2023-01-21 12:01:07', '2025-10-21 12:47:03');

-- --------------------------------------------------------

--
-- Table structure for table `google_tag_managers`
--

CREATE TABLE `google_tag_managers` (
  `id` int(10) UNSIGNED NOT NULL,
  `code` varchar(255) NOT NULL,
  `status` tinyint(4) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `google_tag_managers`
--

INSERT INTO `google_tag_managers` (`id`, `code`, `status`, `created_at`, `updated_at`) VALUES
(1, 'K29C9BKJ', 1, '2024-02-11 07:08:03', '2024-02-11 07:08:03');

-- --------------------------------------------------------

--
-- Table structure for table `ip_blocks`
--

CREATE TABLE `ip_blocks` (
  `id` int(10) UNSIGNED NOT NULL,
  `ip_no` varchar(255) NOT NULL,
  `reason` text NOT NULL,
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
(2, '2014_10_12_100000_create_password_resets_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2023_01_11_113936_create_permission_tables', 1),
(8, '2023_01_21_150317_create_general_settings_table', 3),
(9, '2023_01_22_140830_create_social_media_table', 4),
(10, '2023_01_22_153053_create_contacts_table', 5),
(12, '2023_01_22_171430_create_categories_table', 6),
(17, '2023_02_09_082622_create_attributes_table', 7),
(21, '2023_02_11_065126_create_brands_table', 8),
(23, '2023_02_20_022411_create_customers_table', 9),
(24, '2023_02_21_083509_create_banners_table', 8),
(25, '2023_02_21_083647_create_banner_categories_table', 8),
(28, '2023_01_11_114621_create_products_table', 10),
(29, '2023_02_09_091624_create_productimages_table', 10),
(31, '2023_02_22_095626_create_districts_table', 11),
(48, '2023_02_22_150326_create_orders_table', 12),
(49, '2023_02_22_150339_create_order_details_table', 12),
(50, '2023_02_22_150351_create_shippings_table', 12),
(51, '2023_02_22_150400_create_payments_table', 12),
(53, '2023_02_25_022224_create_create_pages_table', 13),
(56, '2023_02_27_095310_create_reviews_table', 14),
(57, '2023_02_27_104954_create_order_types_table', 15),
(58, '2023_03_06_160934_create_campaigns_table', 16),
(59, '2023_03_13_121325_create_productprices_table', 17),
(60, '2023_04_17_125517_create_flavors_table', 18),
(61, '2023_04_17_125843_create_productflavors_table', 18),
(62, '2023_08_04_101452_create_shipping_charges_table', 19),
(64, '2023_08_04_204814_create_order_statuses_table', 20),
(65, '2023_08_06_161254_create_ecom_pixels_table', 21),
(66, '2023_06_04_121934_create_colors_table', 22),
(67, '2023_06_04_122329_create_sizes_table', 22),
(68, '2023_06_04_122459_create_productsizes_table', 22),
(69, '2023_06_04_122542_create_productcolors_table', 22),
(71, '2023_08_17_151949_create_campaign_reviews_table', 23),
(72, '2023_08_21_152844_create_ip_blocks_table', 24),
(73, '2023_09_07_171103_create_subcategories_table', 25),
(74, '2023_09_07_171404_create_childcategories_table', 25),
(76, '2024_02_06_165515_create_payment_gateways_table', 26),
(77, '2024_02_07_142550_create_sms_gateways_table', 27),
(78, '2024_02_07_161302_create_courierapis_table', 28),
(79, '2024_02_11_111947_create_google_tag_managers_table', 29),
(80, '2025_10_15_180310_create_jobs_table', 30);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 1),
(1, 'App\\Models\\User', 2),
(1, 'App\\Models\\User', 3),
(1, 'App\\Models\\User', 6),
(1, 'App\\Models\\User', 7),
(3, 'App\\Models\\User', 8);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(10) UNSIGNED NOT NULL,
  `invoice_id` varchar(55) NOT NULL,
  `amount` int(11) NOT NULL,
  `discount` int(11) NOT NULL,
  `shipping_charge` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `admin_note` text DEFAULT NULL,
  `order_status` tinyint(4) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `note` varchar(256) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `invoice_id`, `amount`, `discount`, `shipping_charge`, `customer_id`, `admin_note`, `order_status`, `user_id`, `note`, `created_at`, `updated_at`) VALUES
(112, '45911', 1017, 1800, 120, 54, NULL, 5, NULL, NULL, '2025-09-09 09:36:32', '2025-09-12 15:27:02'),
(113, '74978', 920, 0, 70, 64, NULL, 5, NULL, NULL, '2025-09-11 03:17:59', '2025-09-12 15:27:02'),
(114, '31990', 2880, 0, 120, 67, NULL, 1, NULL, NULL, '2025-11-01 05:16:12', '2025-11-01 05:16:12');

-- --------------------------------------------------------

--
-- Table structure for table `order_details`
--

CREATE TABLE `order_details` (
  `id` int(10) UNSIGNED NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `purchase_price` int(11) DEFAULT NULL,
  `sale_price` int(11) NOT NULL,
  `product_discount` int(11) DEFAULT 0,
  `product_size` varchar(255) DEFAULT NULL,
  `product_color` varchar(255) DEFAULT NULL,
  `qty` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_details`
--

INSERT INTO `order_details` (`id`, `order_id`, `product_id`, `product_name`, `purchase_price`, `sale_price`, `product_discount`, `product_size`, `product_color`, `qty`, `created_at`, `updated_at`) VALUES
(118, 112, 1, 'Export Quality Denim Jeans Pant For Stylist Men\"s', 800, 899, 600, NULL, NULL, 3, '2025-09-09 09:36:32', '2025-09-09 09:36:32'),
(119, 113, 2, 'Jeans Pant for Men Fashionable Export Quality Jeans Pant New Collection Jeans - Pants for Men', 800, 850, 0, NULL, NULL, 1, '2025-09-11 03:17:59', '2025-09-11 03:17:59'),
(120, 114, 140, 'Nursing Bra – Feed with Freedom!', 320, 690, 0, '36', 'Red', 2, '2025-11-01 05:16:12', '2025-11-01 05:16:12'),
(121, 114, 140, 'Nursing Bra – Feed with Freedom!', 320, 690, 0, '44', 'Red', 2, '2025-11-01 05:16:12', '2025-11-01 05:16:12');

-- --------------------------------------------------------

--
-- Table structure for table `order_statuses`
--

CREATE TABLE `order_statuses` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(155) NOT NULL,
  `slug` varchar(155) NOT NULL,
  `status` varchar(55) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_statuses`
--

INSERT INTO `order_statuses` (`id`, `name`, `slug`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Pending', 'pending', '1', '2023-08-15 11:28:33', '2023-08-15 11:28:33'),
(2, 'Processing', 'processing', '1', '2023-08-15 11:31:22', '2023-08-15 11:31:22'),
(3, 'On The Way', 'on-the-way', '1', '2023-08-15 11:31:34', '2023-08-15 11:31:34'),
(4, 'On Hold', 'on-hold', '1', '2023-08-15 11:31:45', '2023-08-15 11:31:45'),
(5, 'In Courier', 'in-courier', '1', '2023-08-15 11:31:56', '2023-08-21 05:45:54'),
(6, 'Completed', 'completed', '1', '2023-08-15 11:32:06', '2023-08-21 05:46:06'),
(7, 'Cancelled', 'cancelled', '1', '2023-08-21 05:46:15', '2023-08-21 05:46:15'),
(8, 'Unpaid', 'unpaid', '1', '2024-07-06 17:47:36', '2024-07-06 17:47:36');

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` int(10) UNSIGNED NOT NULL,
  `order_id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `amount` int(11) NOT NULL,
  `trx_id` varchar(55) DEFAULT NULL,
  `sender_number` varchar(55) DEFAULT NULL,
  `payment_method` varchar(55) DEFAULT NULL,
  `payment_status` varchar(55) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id`, `order_id`, `customer_id`, `amount`, `trx_id`, `sender_number`, `payment_method`, `payment_status`, `created_at`, `updated_at`) VALUES
(112, 112, 54, 1017, NULL, NULL, 'Cash On Delivery', 'pending', '2025-09-09 09:36:32', '2025-09-09 09:36:32'),
(113, 113, 64, 920, NULL, NULL, 'Cash On Delivery', 'pending', '2025-09-11 03:17:59', '2025-09-11 03:17:59'),
(114, 114, 67, 2880, NULL, NULL, 'Cash On Delivery', 'pending', '2025-11-01 05:16:12', '2025-11-01 05:16:12');

-- --------------------------------------------------------

--
-- Table structure for table `payment_gateways`
--

CREATE TABLE `payment_gateways` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `type` varchar(55) DEFAULT NULL,
  `app_key` varchar(155) DEFAULT NULL,
  `app_secret` varchar(155) DEFAULT NULL,
  `username` varchar(55) DEFAULT NULL,
  `password` varchar(55) DEFAULT NULL,
  `base_url` varchar(99) DEFAULT NULL,
  `success_url` varchar(155) DEFAULT NULL,
  `return_url` varchar(155) DEFAULT NULL,
  `prefix` varchar(25) DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payment_gateways`
--

INSERT INTO `payment_gateways` (`id`, `type`, `app_key`, `app_secret`, `username`, `password`, `base_url`, `success_url`, `return_url`, `prefix`, `status`, `created_at`, `updated_at`) VALUES
(1, 'bkash', 'vVvmMQ13NgBxvazAsNFFeG2etc', 'fWfA4Sx1DMFpxOfO9qQlbXcDNpbE03N1dIcKL2c4Fc4a99FBq5ML', '01733338989', 'Th97$47Si+$', 'https://tokenized.pay.bka.sh/v1.2.0-beta', NULL, NULL, NULL, 1, '2024-02-06 11:29:46', '2024-09-29 21:44:12'),
(2, 'shurjopay', '', '', 'sp_sandbox', 'pyyk97hu&6u6', 'https://sandbox.shurjopayment.com', 'https://ecom.websolutionit.com/payment-success', 'https://ecom1.joss.com.bd/', 'NOK', 0, '2024-02-06 11:29:46', '2024-08-20 19:26:40');

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'role-list', 'web', '2023-01-11 06:31:32', '2023-01-11 06:31:32'),
(2, 'role-create', 'web', '2023-01-11 06:31:33', '2023-01-11 06:31:33'),
(3, 'role-edit', 'web', '2023-01-11 06:31:34', '2023-01-11 06:31:34'),
(4, 'role-delete', 'web', '2023-01-11 06:31:34', '2023-01-11 06:31:34'),
(5, 'product-list', 'web', '2023-01-11 06:31:34', '2023-01-11 06:31:34'),
(6, 'product-create', 'web', '2023-01-11 06:31:35', '2023-01-11 06:31:35'),
(7, 'product-edit', 'web', '2023-01-11 06:31:35', '2023-01-11 06:31:35'),
(8, 'product-delete', 'web', '2023-01-11 06:31:35', '2023-01-11 06:31:35'),
(9, 'permission-list', 'web', NULL, NULL),
(10, 'permission-create', 'web', NULL, NULL),
(11, 'setting-delete', 'web', '2023-01-21 10:50:15', '2023-01-21 10:50:15'),
(12, 'setting-edit', 'web', '2023-01-21 10:50:35', '2023-01-21 10:50:35'),
(13, 'setting-create', 'web', '2023-01-21 10:50:50', '2023-01-21 10:50:50'),
(14, 'setting-list', 'web', '2023-01-21 10:51:01', '2023-01-21 10:51:01'),
(15, 'social-list', 'web', '2023-01-22 08:33:54', '2023-01-22 08:33:54'),
(16, 'social-create', 'web', '2023-01-22 08:34:07', '2023-01-22 08:34:07'),
(17, 'social-edit', 'web', '2023-01-22 08:34:17', '2023-01-22 08:34:17'),
(18, 'social-delete', 'web', '2023-01-22 08:34:25', '2023-01-22 08:34:25'),
(19, 'contact-list', 'web', '2023-01-22 10:25:01', '2023-01-22 10:25:01'),
(20, 'contact-create', 'web', '2023-01-22 10:25:16', '2023-01-22 10:28:19'),
(21, 'permission-edit', 'web', '2023-01-22 10:26:28', '2023-01-22 10:26:28'),
(22, 'permission-delete', 'web', '2023-01-22 10:26:39', '2023-01-22 10:26:39'),
(23, 'contact-edit', 'web', '2023-01-22 10:28:34', '2023-01-22 10:28:34'),
(24, 'contact-delete', 'web', '2023-01-22 10:28:45', '2023-01-22 10:28:45'),
(25, 'category-list', 'web', '2023-02-08 10:26:58', '2023-02-08 10:26:58'),
(26, 'category-create', 'web', '2023-02-08 10:27:19', '2023-02-08 10:27:19'),
(27, 'category-edit', 'web', '2023-02-08 10:27:28', '2023-02-08 10:27:28'),
(28, 'category-delete', 'web', '2023-02-08 10:27:38', '2023-02-08 10:27:38'),
(29, 'attribute-list', 'web', '2023-02-09 02:54:47', '2023-02-09 02:54:47'),
(30, 'attribute-create', 'web', '2023-02-09 02:55:02', '2023-02-09 02:55:02'),
(31, 'attribute-edit', 'web', '2023-02-09 02:55:14', '2023-02-09 02:55:14'),
(32, 'attribute-delete', 'web', '2023-02-09 02:55:23', '2023-02-09 02:55:23'),
(33, 'banner-category-list', 'web', '2023-02-21 03:00:08', '2023-02-21 03:00:08'),
(34, 'banner-category-create', 'web', '2023-02-21 03:00:34', '2023-02-21 03:00:34'),
(35, 'banner-category-edit', 'web', '2023-02-21 03:00:45', '2023-02-21 03:00:45'),
(36, 'banner-category-delete', 'web', '2023-02-21 03:00:53', '2023-02-21 03:00:53'),
(37, 'banner-list', 'web', '2023-02-21 03:51:27', '2023-02-21 03:51:27'),
(38, 'banner-create', 'web', '2023-02-21 03:51:50', '2023-02-21 03:51:50'),
(39, 'banner-edit', 'web', '2023-02-21 03:52:18', '2023-02-21 03:52:18'),
(40, 'banner-delete', 'web', '2023-02-21 03:52:32', '2023-02-21 03:52:32'),
(41, 'page-list', 'web', '2023-02-24 20:42:52', '2023-02-24 20:42:52'),
(42, 'page-create', 'web', '2023-02-24 20:43:01', '2023-02-24 20:43:01'),
(43, 'page-edit', 'web', '2023-02-24 20:43:08', '2023-02-24 20:43:08'),
(44, 'page-delete', 'web', '2023-02-24 20:43:15', '2023-02-24 20:43:15'),
(49, 'shipping-list', 'web', '2023-08-04 08:46:28', '2023-08-04 08:46:28'),
(50, 'shipping-create', 'web', '2023-08-04 08:47:09', '2023-08-04 08:47:09'),
(51, 'shipping-edit', 'web', '2023-08-04 08:47:23', '2023-08-04 08:47:23'),
(52, 'shipping-delete', 'web', '2023-08-04 08:47:34', '2023-08-04 08:47:34'),
(53, 'color-list', 'web', '2023-08-15 07:48:52', '2023-08-15 07:48:52'),
(54, 'color-create', 'web', '2023-08-15 07:49:01', '2023-08-15 07:49:01'),
(55, 'color-edit', 'web', '2023-08-15 07:49:12', '2023-08-15 07:49:12'),
(56, 'color-delete', 'web', '2023-08-15 07:49:20', '2023-08-15 07:49:20'),
(69, 'subcategory-list', 'web', '2024-01-31 10:49:48', '2024-01-31 10:49:48'),
(70, 'subcategory-create', 'web', '2024-01-31 10:49:56', '2024-01-31 10:49:56'),
(71, 'subcategory-edit', 'web', '2024-01-31 10:50:04', '2024-01-31 10:50:04'),
(72, 'subcategory-delete', 'web', '2024-01-31 10:50:13', '2024-01-31 10:50:13'),
(73, 'childcategory-list', 'web', '2024-01-31 10:51:33', '2024-01-31 10:51:33'),
(74, 'childcategory-create', 'web', '2024-01-31 10:51:41', '2024-01-31 10:51:41'),
(75, 'childcategory-edit', 'web', '2024-01-31 10:51:50', '2024-01-31 10:51:50'),
(76, 'childcategory-delete', 'web', '2024-01-31 10:52:00', '2024-01-31 10:52:00');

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
-- Table structure for table `productcolors`
--

CREATE TABLE `productcolors` (
  `id` int(10) UNSIGNED NOT NULL,
  `product_id` int(11) NOT NULL,
  `color_id` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `productcolors`
--

INSERT INTO `productcolors` (`id`, `product_id`, `color_id`, `created_at`, `updated_at`) VALUES
(1, 1, 35, '2024-02-05 09:40:29', '2024-02-05 09:40:29'),
(2, 1, 62, '2024-02-05 09:40:29', '2024-02-05 09:40:29'),
(3, 35, 44, '2024-02-05 09:54:29', '2024-02-05 09:54:29'),
(4, 28, 62, '2024-02-05 14:06:19', '2024-02-05 14:06:19'),
(5, 2, 65, '2024-02-05 14:07:27', '2024-02-05 14:07:27'),
(6, 131, 32, '2024-03-13 00:28:08', '2024-03-13 00:28:08'),
(7, 131, 36, '2024-03-13 00:28:08', '2024-03-13 00:28:08'),
(8, 131, 39, '2024-03-13 00:28:08', '2024-03-13 00:28:08'),
(9, 131, 40, '2024-03-13 00:28:08', '2024-03-13 00:28:08'),
(10, 117, 32, '2024-07-03 01:33:09', '2024-07-03 01:33:09'),
(11, 117, 35, '2024-07-03 01:33:09', '2024-07-03 01:33:09'),
(12, 117, 39, '2024-07-03 01:33:09', '2024-07-03 01:33:09'),
(13, 1, 36, '2024-07-06 15:29:32', '2024-07-06 15:29:32'),
(14, 132, 32, '2024-07-06 17:39:48', '2024-07-06 17:39:48'),
(15, 132, 36, '2024-07-06 17:39:48', '2024-07-06 17:39:48'),
(16, 138, 35, '2025-09-05 10:42:30', '2025-09-05 10:42:30'),
(17, 138, 40, '2025-09-05 10:42:30', '2025-09-05 10:42:30'),
(18, 138, 44, '2025-09-05 10:42:30', '2025-09-05 10:42:30'),
(25, 138, 59, '2025-09-09 06:11:10', '2025-09-09 06:11:10'),
(26, 139, 39, '2025-10-29 15:01:04', '2025-10-29 15:01:04'),
(27, 140, 35, '2025-10-29 15:26:29', '2025-10-29 15:26:29'),
(28, 140, 55, '2025-10-29 15:26:29', '2025-10-29 15:26:29'),
(29, 140, 59, '2025-10-29 15:26:29', '2025-10-29 15:26:29'),
(30, 140, 40, '2025-10-29 15:43:45', '2025-10-29 15:43:45'),
(31, 140, 44, '2025-10-29 15:43:45', '2025-10-29 15:43:45'),
(32, 140, 70, '2025-10-29 15:43:45', '2025-10-29 15:43:45'),
(33, 140, 73, '2025-10-29 15:43:45', '2025-10-29 15:43:45'),
(34, 141, 35, '2025-10-30 09:33:08', '2025-10-30 09:33:08');

-- --------------------------------------------------------

--
-- Table structure for table `productimages`
--

CREATE TABLE `productimages` (
  `id` int(10) UNSIGNED NOT NULL,
  `image` varchar(255) NOT NULL,
  `product_id` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `productimages`
--

INSERT INTO `productimages` (`id`, `image`, `product_id`, `created_at`, `updated_at`) VALUES
(6, 'public/uploads/product/1706962659-6.webp', 1, '2024-02-03 12:17:39', '2024-02-03 12:17:39'),
(7, 'public/uploads/product/1706962760-1.webp', 5, '2024-02-03 12:19:20', '2024-02-03 12:19:20'),
(8, 'public/uploads/product/1706962864-2.webp', 2, '2024-02-03 12:21:04', '2024-02-03 12:21:04'),
(9, 'public/uploads/product/1706962961-3.webp', 3, '2024-02-03 12:22:41', '2024-02-03 12:22:41'),
(10, 'public/uploads/product/1706963054-4.webp', 4, '2024-02-03 12:24:14', '2024-02-03 12:24:14'),
(11, 'public/uploads/product/1706963304-5.webp', 6, '2024-02-03 12:28:24', '2024-02-03 12:28:24'),
(13, 'public/uploads/product/1706963666-968d4e20278e2db6759a2d2a44231f4c.jpg_750x750.jpg_.webp', 7, '2024-02-03 12:34:26', '2024-02-03 12:34:26'),
(15, 'public/uploads/product/1706963947-7.webp', 9, '2024-02-03 12:39:07', '2024-02-03 12:39:07'),
(16, 'public/uploads/product/1706964217-6.webp', 8, '2024-02-03 12:43:37', '2024-02-03 12:43:37'),
(17, 'public/uploads/product/1706964324-8.webp', 10, '2024-02-03 12:45:24', '2024-02-03 12:45:24'),
(18, 'public/uploads/product/1706964552-9.webp', 11, '2024-02-03 12:49:12', '2024-02-03 12:49:12'),
(19, 'public/uploads/product/1706964708-10.webp', 12, '2024-02-03 12:51:48', '2024-02-03 12:51:48'),
(20, 'public/uploads/product/1706965822-11.webp', 13, '2024-02-03 13:10:22', '2024-02-03 13:10:22'),
(21, 'public/uploads/product/1706966045-12.webp', 14, '2024-02-03 13:14:05', '2024-02-03 13:14:05'),
(22, 'public/uploads/product/1707038734-13.webp', 15, '2024-02-04 09:25:34', '2024-02-04 09:25:34'),
(23, 'public/uploads/product/1707039090-15.webp', 16, '2024-02-04 09:31:30', '2024-02-04 09:31:30'),
(24, 'public/uploads/product/1707039226-16.webp', 17, '2024-02-04 09:33:46', '2024-02-04 09:33:46'),
(25, 'public/uploads/product/1707039619-17.webp', 18, '2024-02-04 09:40:19', '2024-02-04 09:40:19'),
(26, 'public/uploads/product/1707039878-18.webp', 19, '2024-02-04 09:44:38', '2024-02-04 09:44:38'),
(27, 'public/uploads/product/1707040029-19.webp', 20, '2024-02-04 09:47:09', '2024-02-04 09:47:09'),
(28, 'public/uploads/product/1707040152-20.webp', 21, '2024-02-04 09:49:12', '2024-02-04 09:49:12'),
(29, 'public/uploads/product/1707040552-21.webp', 22, '2024-02-04 09:55:52', '2024-02-04 09:55:52'),
(30, 'public/uploads/product/1707040912-22.webp', 23, '2024-02-04 10:01:52', '2024-02-04 10:01:52'),
(31, 'public/uploads/product/1707041003-23.webp', 24, '2024-02-04 10:03:23', '2024-02-04 10:03:23'),
(32, 'public/uploads/product/1707041229-24.webp', 25, '2024-02-04 10:07:09', '2024-02-04 10:07:09'),
(33, 'public/uploads/product/1707041724-25.webp', 26, '2024-02-04 10:15:24', '2024-02-04 10:15:24'),
(34, 'public/uploads/product/1707041854-26.webp', 27, '2024-02-04 10:17:34', '2024-02-04 10:17:34'),
(35, 'public/uploads/product/1707042066-27.webp', 28, '2024-02-04 10:21:06', '2024-02-04 10:21:06'),
(36, 'public/uploads/product/1707042304-28.webp', 29, '2024-02-04 10:25:04', '2024-02-04 10:25:04'),
(37, 'public/uploads/product/1707042443-29.webp', 30, '2024-02-04 10:27:23', '2024-02-04 10:27:23'),
(38, 'public/uploads/product/1707042740-30.webp', 31, '2024-02-04 10:32:20', '2024-02-04 10:32:20'),
(39, 'public/uploads/product/1707042930-31.webp', 32, '2024-02-04 10:35:30', '2024-02-04 10:35:30'),
(40, 'public/uploads/product/1707043100-32.webp', 33, '2024-02-04 10:38:20', '2024-02-04 10:38:20'),
(41, 'public/uploads/product/1707043310-33.webp', 34, '2024-02-04 10:41:50', '2024-02-04 10:41:50'),
(42, 'public/uploads/product/1707044037-34.webp', 35, '2024-02-04 10:53:57', '2024-02-04 10:53:57'),
(43, 'public/uploads/product/1707044326-35.webp', 36, '2024-02-04 10:58:46', '2024-02-04 10:58:46'),
(44, 'public/uploads/product/1707044444-36.webp', 37, '2024-02-04 11:00:44', '2024-02-04 11:00:44'),
(45, 'public/uploads/product/1707045047-38.webp', 38, '2024-02-04 11:10:47', '2024-02-04 11:10:47'),
(46, 'public/uploads/product/1707045273-39.webp', 39, '2024-02-04 11:14:33', '2024-02-04 11:14:33'),
(47, 'public/uploads/product/1707045380-40.webp', 40, '2024-02-04 11:16:20', '2024-02-04 11:16:20'),
(48, 'public/uploads/product/1707045468-41.webp', 41, '2024-02-04 11:17:48', '2024-02-04 11:17:48'),
(49, 'public/uploads/product/1707045572-42.webp', 42, '2024-02-04 11:19:32', '2024-02-04 11:19:32'),
(50, 'public/uploads/product/1707045885-43.webp', 43, '2024-02-04 11:24:45', '2024-02-04 11:24:45'),
(51, 'public/uploads/product/1707046613-44.webp', 44, '2024-02-04 11:36:53', '2024-02-04 11:36:53'),
(52, 'public/uploads/product/1707046712-45.webp', 45, '2024-02-04 11:38:32', '2024-02-04 11:38:32'),
(54, 'public/uploads/product/1707046820-46.webp', 46, '2024-02-04 11:40:20', '2024-02-04 11:40:20'),
(55, 'public/uploads/product/1707047083-47.webp', 47, '2024-02-04 11:44:43', '2024-02-04 11:44:43'),
(56, 'public/uploads/product/1707047786-48.webp', 48, '2024-02-04 11:56:26', '2024-02-04 11:56:26'),
(57, 'public/uploads/product/1707048052-49.webp', 49, '2024-02-04 12:00:52', '2024-02-04 12:00:52'),
(58, 'public/uploads/product/1707048207-50.webp', 50, '2024-02-04 12:03:27', '2024-02-04 12:03:27'),
(59, 'public/uploads/product/1707048433-51.webp', 51, '2024-02-04 12:07:13', '2024-02-04 12:07:13'),
(60, 'public/uploads/product/1707048546-52.webp', 52, '2024-02-04 12:09:06', '2024-02-04 12:09:06'),
(61, 'public/uploads/product/1707049682-53.webp', 53, '2024-02-04 12:28:02', '2024-02-04 12:28:02'),
(62, 'public/uploads/product/1707049786-54.webp', 54, '2024-02-04 12:29:46', '2024-02-04 12:29:46'),
(63, 'public/uploads/product/1707049880-55.webp', 55, '2024-02-04 12:31:20', '2024-02-04 12:31:20'),
(64, 'public/uploads/product/1707050041-56.webp', 56, '2024-02-04 12:34:01', '2024-02-04 12:34:01'),
(65, 'public/uploads/product/1707050315-57.webp', 57, '2024-02-04 12:38:35', '2024-02-04 12:38:35'),
(66, 'public/uploads/product/1707050396-58.webp', 58, '2024-02-04 12:39:56', '2024-02-04 12:39:56'),
(67, 'public/uploads/product/1707051081-59.webp', 59, '2024-02-04 12:51:21', '2024-02-04 12:51:21'),
(68, 'public/uploads/product/1707051138-60.webp', 60, '2024-02-04 12:52:18', '2024-02-04 12:52:18'),
(69, 'public/uploads/product/1707051335-61.webp', 61, '2024-02-04 12:55:35', '2024-02-04 12:55:35'),
(70, 'public/uploads/product/1707051439-2600.webp', 62, '2024-02-04 12:57:19', '2024-02-04 12:57:19'),
(71, 'public/uploads/product/1707051518-62.webp', 63, '2024-02-04 12:58:38', '2024-02-04 12:58:38'),
(72, 'public/uploads/product/1707051601-2600.webp', 64, '2024-02-04 13:00:01', '2024-02-04 13:00:01'),
(73, 'public/uploads/product/1707051745-64.webp', 65, '2024-02-04 13:02:25', '2024-02-04 13:02:25'),
(74, 'public/uploads/product/1707051825-65.webp', 66, '2024-02-04 13:03:45', '2024-02-04 13:03:45'),
(75, 'public/uploads/product/1707051903-66.webp', 67, '2024-02-04 13:05:03', '2024-02-04 13:05:03'),
(76, 'public/uploads/product/1707052031-67.webp', 68, '2024-02-04 13:07:11', '2024-02-04 13:07:11'),
(77, 'public/uploads/product/1707052255-68.webp', 69, '2024-02-04 13:10:55', '2024-02-04 13:10:55'),
(78, 'public/uploads/product/1707052394-69.webp', 70, '2024-02-04 13:13:14', '2024-02-04 13:13:14'),
(79, 'public/uploads/product/1707052463-70.webp', 71, '2024-02-04 13:14:23', '2024-02-04 13:14:23'),
(80, 'public/uploads/product/1707052527-71.webp', 72, '2024-02-04 13:15:27', '2024-02-04 13:15:27'),
(81, 'public/uploads/product/1707121724-d6569c95ead8324c63ae8bedbf74482e.jpg_750x750.jpg_.webp', 73, '2024-02-05 08:28:44', '2024-02-05 08:28:44'),
(82, 'public/uploads/product/1707121894-2d5383f5aa9746aa1137749da10c6264.jpg_750x750.jpg_.webp', 74, '2024-02-05 08:31:34', '2024-02-05 08:31:34'),
(83, 'public/uploads/product/1707122306-25266ca63761fc3f5059ab87a0d0310b.jpg_750x750.jpg_.webp', 75, '2024-02-05 08:38:26', '2024-02-05 08:38:26'),
(84, 'public/uploads/product/1707122812-a10cb862f1da4a430e8fbc8769ce69b3.jpg_750x750.jpg_.webp', 76, '2024-02-05 08:46:52', '2024-02-05 08:46:52'),
(85, 'public/uploads/product/1707122812-27955ce3c5c10b44c501b03e125e3c82.jpg_100x100.jpg_.webp', 76, '2024-02-05 08:46:52', '2024-02-05 08:46:52'),
(86, 'public/uploads/product/1707123191-51ba6689f5e3c9b392f7d131c6d7d702.jpg_750x750.jpg_.webp', 77, '2024-02-05 08:53:11', '2024-02-05 08:53:11'),
(87, 'public/uploads/product/1707123566-29761a41e32e3962864f83dfe825edea.jpg_750x750.jpg_.webp', 78, '2024-02-05 08:59:26', '2024-02-05 08:59:26'),
(88, 'public/uploads/product/1707123836-e519b1103c328de72f70335f758cc7cd.jpg_750x750.jpg_.webp', 79, '2024-02-05 09:03:56', '2024-02-05 09:03:56'),
(89, 'public/uploads/product/1707125239-b999bd7cd26d3238698ee071a6e64e40.jpg_750x750.jpg_.webp', 80, '2024-02-05 09:27:19', '2024-02-05 09:27:19'),
(90, 'public/uploads/product/1707126177-3fc61e6a6dda2bb78245b5573e1d1562.jpg_750x750.jpg_.webp', 81, '2024-02-05 09:42:57', '2024-02-05 09:42:57'),
(91, 'public/uploads/product/1707126250-cff152bdb02947791234e7f71346bf57.jpg_750x750.jpg_.webp', 82, '2024-02-05 09:44:10', '2024-02-05 09:44:10'),
(92, 'public/uploads/product/1707126327-d4fe1c51cab0d824c68a3c46d702e571.jpg_750x750.jpg_.webp', 83, '2024-02-05 09:45:27', '2024-02-05 09:45:27'),
(93, 'public/uploads/product/1707126418-05b0495ff024378b04e4a22aecb8f43c.jpg_750x750.jpg_.webp', 84, '2024-02-05 09:46:58', '2024-02-05 09:46:58'),
(94, 'public/uploads/product/1707126922-1.webp', 85, '2024-02-05 09:55:22', '2024-02-05 09:55:22'),
(95, 'public/uploads/product/1707126922-2.webp', 85, '2024-02-05 09:55:22', '2024-02-05 09:55:22'),
(96, 'public/uploads/product/1707127008-3.webp', 86, '2024-02-05 09:56:48', '2024-02-05 09:56:48'),
(97, 'public/uploads/product/1707127008-4.webp', 86, '2024-02-05 09:56:48', '2024-02-05 09:56:48'),
(98, 'public/uploads/product/1707127090-6.webp', 87, '2024-02-05 09:58:10', '2024-02-05 09:58:10'),
(99, 'public/uploads/product/1707127090-5.webp', 87, '2024-02-05 09:58:10', '2024-02-05 09:58:10'),
(100, 'public/uploads/product/1707127168-7.webp', 88, '2024-02-05 09:59:28', '2024-02-05 09:59:28'),
(102, 'public/uploads/product/1707127293-9.webp', 89, '2024-02-05 10:01:33', '2024-02-05 10:01:33'),
(103, 'public/uploads/product/1707127293-8.webp', 89, '2024-02-05 10:01:33', '2024-02-05 10:01:33'),
(104, 'public/uploads/product/1707127376-10.webp', 90, '2024-02-05 10:02:56', '2024-02-05 10:02:56'),
(105, 'public/uploads/product/1707127376-11.webp', 90, '2024-02-05 10:02:56', '2024-02-05 10:02:56'),
(106, 'public/uploads/product/1707127468-12.webp', 91, '2024-02-05 10:04:28', '2024-02-05 10:04:28'),
(107, 'public/uploads/product/1707127468-13.webp', 91, '2024-02-05 10:04:28', '2024-02-05 10:04:28'),
(108, 'public/uploads/product/1707127637-14.webp', 92, '2024-02-05 10:07:17', '2024-02-05 10:07:17'),
(109, 'public/uploads/product/1707127637-15.webp', 92, '2024-02-05 10:07:17', '2024-02-05 10:07:17'),
(110, 'public/uploads/product/1707128083-17.webp', 93, '2024-02-05 10:14:43', '2024-02-05 10:14:43'),
(111, 'public/uploads/product/1707128083-16.webp', 93, '2024-02-05 10:14:43', '2024-02-05 10:14:43'),
(112, 'public/uploads/product/1707128240-18.webp', 94, '2024-02-05 10:17:20', '2024-02-05 10:17:20'),
(113, 'public/uploads/product/1707128311-20.webp', 95, '2024-02-05 10:18:31', '2024-02-05 10:18:31'),
(114, 'public/uploads/product/1707128450-21.webp', 96, '2024-02-05 10:20:50', '2024-02-05 10:20:50'),
(115, 'public/uploads/product/1707128450-22.webp', 96, '2024-02-05 10:20:50', '2024-02-05 10:20:50'),
(116, 'public/uploads/product/1707129607-23.webp', 97, '2024-02-05 10:40:07', '2024-02-05 10:40:07'),
(117, 'public/uploads/product/1707129715-24.webp', 98, '2024-02-05 10:41:55', '2024-02-05 10:41:55'),
(118, 'public/uploads/product/1707129715-25.webp', 98, '2024-02-05 10:41:55', '2024-02-05 10:41:55'),
(119, 'public/uploads/product/1707129849-27.webp', 99, '2024-02-05 10:44:09', '2024-02-05 10:44:09'),
(120, 'public/uploads/product/1707129849-26.webp', 99, '2024-02-05 10:44:09', '2024-02-05 10:44:09'),
(121, 'public/uploads/product/1707129943-28.webp', 100, '2024-02-05 10:45:43', '2024-02-05 10:45:43'),
(122, 'public/uploads/product/1707130323-29.webp', 101, '2024-02-05 10:52:03', '2024-02-05 10:52:03'),
(123, 'public/uploads/product/1707130323-30.webp', 101, '2024-02-05 10:52:03', '2024-02-05 10:52:03'),
(124, 'public/uploads/product/1707130655-32.webp', 102, '2024-02-05 10:57:35', '2024-02-05 10:57:35'),
(125, 'public/uploads/product/1707130655-31.webp', 102, '2024-02-05 10:57:35', '2024-02-05 10:57:35'),
(126, 'public/uploads/product/1707130655-30.webp', 102, '2024-02-05 10:57:35', '2024-02-05 10:57:35'),
(129, 'public/uploads/product/1707130828-33.webp', 103, '2024-02-05 11:00:28', '2024-02-05 11:00:28'),
(130, 'public/uploads/product/1707130918-35.webp', 104, '2024-02-05 11:01:58', '2024-02-05 11:01:58'),
(131, 'public/uploads/product/1707130918-36.webp', 104, '2024-02-05 11:01:58', '2024-02-05 11:01:58'),
(132, 'public/uploads/product/1707130970-37.webp', 105, '2024-02-05 11:02:50', '2024-02-05 11:02:50'),
(133, 'public/uploads/product/1707131067-40.webp', 106, '2024-02-05 11:04:27', '2024-02-05 11:04:27'),
(134, 'public/uploads/product/1707131067-41.webp', 106, '2024-02-05 11:04:27', '2024-02-05 11:04:27'),
(135, 'public/uploads/product/1707131163-43.webp', 107, '2024-02-05 11:06:03', '2024-02-05 11:06:03'),
(136, 'public/uploads/product/1707131163-44.webp', 107, '2024-02-05 11:06:03', '2024-02-05 11:06:03'),
(137, 'public/uploads/product/1707131163-42.webp', 107, '2024-02-05 11:06:03', '2024-02-05 11:06:03'),
(138, 'public/uploads/product/1707131330-46.webp', 108, '2024-02-05 11:08:50', '2024-02-05 11:08:50'),
(139, 'public/uploads/product/1707131330-45.webp', 108, '2024-02-05 11:08:50', '2024-02-05 11:08:50'),
(140, 'public/uploads/product/1707131417-47.webp', 109, '2024-02-05 11:10:17', '2024-02-05 11:10:17'),
(141, 'public/uploads/product/1707131417-48.webp', 109, '2024-02-05 11:10:17', '2024-02-05 11:10:17'),
(142, 'public/uploads/product/1707131602-49.webp', 110, '2024-02-05 11:13:22', '2024-02-05 11:13:22'),
(143, 'public/uploads/product/1707131817-51.webp', 111, '2024-02-05 11:16:57', '2024-02-05 11:16:57'),
(144, 'public/uploads/product/1707131817-50.webp', 111, '2024-02-05 11:16:57', '2024-02-05 11:16:57'),
(145, 'public/uploads/product/1707131989-52.webp', 112, '2024-02-05 11:19:49', '2024-02-05 11:19:49'),
(146, 'public/uploads/product/1707132059-53.webp', 113, '2024-02-05 11:20:59', '2024-02-05 11:20:59'),
(147, 'public/uploads/product/1707132129-54.webp', 114, '2024-02-05 11:22:09', '2024-02-05 11:22:09'),
(148, 'public/uploads/product/1707132190-55.webp', 115, '2024-02-05 11:23:10', '2024-02-05 11:23:10'),
(149, 'public/uploads/product/1707132238-56.webp', 116, '2024-02-05 11:23:58', '2024-02-05 11:23:58'),
(150, 'public/uploads/product/1707132375-57.webp', 117, '2024-02-05 11:26:15', '2024-02-05 11:26:15'),
(151, 'public/uploads/product/1707132432-58.webp', 118, '2024-02-05 11:27:12', '2024-02-05 11:27:12'),
(152, 'public/uploads/product/1707132490-56.webp', 119, '2024-02-05 11:28:10', '2024-02-05 11:28:10'),
(153, 'public/uploads/product/1707132556-59.webp', 120, '2024-02-05 11:29:16', '2024-02-05 11:29:16'),
(154, 'public/uploads/product/1707132653-60.webp', 121, '2024-02-05 11:30:53', '2024-02-05 11:30:53'),
(155, 'public/uploads/product/1707132761-61.webp', 122, '2024-02-05 11:32:41', '2024-02-05 11:32:41'),
(156, 'public/uploads/product/1707132761-62.webp', 122, '2024-02-05 11:32:41', '2024-02-05 11:32:41'),
(157, 'public/uploads/product/1707132761-63.webp', 122, '2024-02-05 11:32:41', '2024-02-05 11:32:41'),
(158, 'public/uploads/product/1707133147-65.webp', 123, '2024-02-05 11:39:07', '2024-02-05 11:39:07'),
(159, 'public/uploads/product/1707133147-64.webp', 123, '2024-02-05 11:39:07', '2024-02-05 11:39:07'),
(160, 'public/uploads/product/1707138026-30.webp', 124, '2024-02-05 13:00:26', '2024-02-05 13:00:26'),
(161, 'public/uploads/product/1707138026-31.webp', 124, '2024-02-05 13:00:26', '2024-02-05 13:00:26'),
(162, 'public/uploads/product/1707138126-32.webp', 125, '2024-02-05 13:02:06', '2024-02-05 13:02:06'),
(163, 'public/uploads/product/1707138126-33.webp', 125, '2024-02-05 13:02:06', '2024-02-05 13:02:06'),
(164, 'public/uploads/product/1707138242-34.webp', 126, '2024-02-05 13:04:02', '2024-02-05 13:04:02'),
(165, 'public/uploads/product/1707138242-35.webp', 126, '2024-02-05 13:04:02', '2024-02-05 13:04:02'),
(166, 'public/uploads/product/1707138312-36.webp', 127, '2024-02-05 13:05:12', '2024-02-05 13:05:12'),
(167, 'public/uploads/product/1707138402-37.webp', 128, '2024-02-05 13:06:42', '2024-02-05 13:06:42'),
(168, 'public/uploads/product/1707138541-38.webp', 129, '2024-02-05 13:09:01', '2024-02-05 13:09:01'),
(169, 'public/uploads/product/1707138541-39.webp', 129, '2024-02-05 13:09:01', '2024-02-05 13:09:01'),
(170, 'public/uploads/product/1707138666-40.webp', 130, '2024-02-05 13:11:06', '2024-02-05 13:11:06'),
(171, 'public/uploads/product/1707138666-41.webp', 130, '2024-02-05 13:11:06', '2024-02-05 13:11:06'),
(172, 'public/uploads/product/1707138666-42.webp', 130, '2024-02-05 13:11:06', '2024-02-05 13:11:06'),
(173, 'public/uploads/product/1709230194-9b42afe8-c27f-421c-9700-0629f4eaded9.jpg', 131, '2024-03-01 00:09:54', '2024-03-01 00:09:54'),
(174, 'public/uploads/product/1709230194-ada5b601-ea98-4b23-b700-ed548178d053.jpg', 131, '2024-03-01 00:09:54', '2024-03-01 00:09:54'),
(175, 'public/uploads/product/1709230194-16f00008-489a-4a9e-bb1f-cf520def58f7.jpg', 131, '2024-03-01 00:09:54', '2024-03-01 00:09:54'),
(176, 'public/uploads/product/1709230194-e346f2e6-6562-4c6b-b78f-8f550b30978b.jpg', 131, '2024-03-01 00:09:54', '2024-03-01 00:09:54'),
(177, 'public/uploads/product/1720251588-1--size-and-placement-matter.jpg', 132, '2024-07-06 17:39:48', '2024-07-06 17:39:48'),
(178, 'public/uploads/product/1720251588-stock-photo-fun-and-exciting-cosmetic-product-packaging-placed-on-platforms-with-floral-decor-accents-studio-2234873195.jpg', 132, '2024-07-06 17:39:48', '2024-07-06 17:39:48'),
(179, 'public/uploads/product/1723691363-275228292_154211396998512_7576491890311901292_n.jpg', 133, '2024-08-15 09:09:23', '2024-08-15 09:09:23'),
(180, 'public/uploads/product/1723691363-275175256_154211443665174_1970170546425203686_n.jpg', 133, '2024-08-15 09:09:23', '2024-08-15 09:09:23'),
(181, 'public/uploads/product/1723691363-275229881_154211476998504_4466061647252798626_n.jpg', 133, '2024-08-15 09:09:23', '2024-08-15 09:09:23'),
(182, 'public/uploads/product/1724424283-1724421964038.jpg', 134, '2024-08-23 20:44:43', '2024-08-23 20:44:43'),
(183, 'public/uploads/product/1724424283-1724421963862.jpg', 134, '2024-08-23 20:44:43', '2024-08-23 20:44:43'),
(184, 'public/uploads/product/1724424283-1724421963854.jpg', 134, '2024-08-23 20:44:43', '2024-08-23 20:44:43'),
(185, 'public/uploads/product/1724424283-1724421964127.jpg', 134, '2024-08-23 20:44:43', '2024-08-23 20:44:43'),
(186, 'public/uploads/product/1724424283-1724421964029.jpg', 134, '2024-08-23 20:44:43', '2024-08-23 20:44:43'),
(187, 'public/uploads/product/1727677835-signaturedigitallimited.png', 135, '2024-09-30 12:30:35', '2024-09-30 12:30:35'),
(188, 'public/uploads/product/1727703295-mmexport1710316975305.jpg', 136, '2024-09-30 19:34:55', '2024-09-30 19:34:55'),
(189, 'public/uploads/product/1739797444-100.jpg', 137, '2025-02-17 19:04:04', '2025-02-17 19:04:04'),
(202, 'public/uploads/product/1761750064-17.jpeg', 139, '2025-10-29 15:01:04', '2025-10-29 15:01:04'),
(203, 'public/uploads/product/1761750064-12e19d87-1311-4f4e-8187-5a74a38a9e2a.jpeg', 139, '2025-10-29 15:01:04', '2025-10-29 15:01:04'),
(204, 'public/uploads/product/1761750064-16.jpeg', 139, '2025-10-29 15:01:04', '2025-10-29 15:01:04'),
(205, 'public/uploads/product/1761750147-19.jpeg', 138, '2025-10-29 15:02:27', '2025-10-29 15:02:27'),
(206, 'public/uploads/product/1761751393-510.png', 140, '2025-10-29 15:23:13', '2025-10-29 15:23:13'),
(207, 'public/uploads/product/1761751393-15.jpeg', 140, '2025-10-29 15:23:13', '2025-10-29 15:23:13'),
(208, 'public/uploads/product/1761751393-12e19d87-1311-4f4e-8187-5a74a38a9e2a.jpeg', 140, '2025-10-29 15:23:13', '2025-10-29 15:23:13'),
(209, 'public/uploads/product/1761751393-17.jpeg', 140, '2025-10-29 15:23:13', '2025-10-29 15:23:13'),
(210, 'public/uploads/product/1761816788-aaaaaaaaaaaaaaaaaaaaaaaaa.jpeg', 141, '2025-10-30 09:33:08', '2025-10-30 09:33:08'),
(211, 'public/uploads/product/1761816788-aaaaaaaa.jpeg', 141, '2025-10-30 09:33:08', '2025-10-30 09:33:08'),
(212, 'public/uploads/product/1761816788-aaaaaaaaaaaaaaaaaaaaaaaaa.jpeg', 141, '2025-10-30 09:33:08', '2025-10-30 09:33:08'),
(213, 'public/uploads/product/1761816788-aa.jpeg', 141, '2025-10-30 09:33:08', '2025-10-30 09:33:08'),
(214, 'public/uploads/product/1761816788-aaaa.jpeg', 141, '2025-10-30 09:33:08', '2025-10-30 09:33:08'),
(215, 'public/uploads/product/1761816788-aaaaaaa.jpeg', 141, '2025-10-30 09:33:08', '2025-10-30 09:33:08');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `category_id` int(11) NOT NULL,
  `subcategory_id` int(11) DEFAULT NULL,
  `childcategory_id` int(11) DEFAULT NULL,
  `brand_id` int(11) DEFAULT NULL,
  `product_code` varchar(155) DEFAULT NULL,
  `purchase_price` int(11) DEFAULT 0,
  `old_price` int(11) DEFAULT NULL,
  `new_price` int(11) NOT NULL,
  `stock` int(11) NOT NULL,
  `pro_unit` varchar(191) DEFAULT NULL,
  `pro_video` varchar(255) DEFAULT NULL,
  `description` longtext DEFAULT NULL,
  `meta_description` text DEFAULT NULL,
  `topsale` tinyint(4) DEFAULT NULL,
  `feature_product` tinyint(4) DEFAULT NULL,
  `campaign_id` int(11) DEFAULT NULL,
  `status` tinyint(4) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `slug`, `category_id`, `subcategory_id`, `childcategory_id`, `brand_id`, `product_code`, `purchase_price`, `old_price`, `new_price`, `stock`, `pro_unit`, `pro_video`, `description`, `meta_description`, `topsale`, `feature_product`, `campaign_id`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Export Quality Denim Jeans Pant For Stylist Men\"s', 'export-quality-denim-jeans-pant-for-stylist-men\"s-131', 1, 1, 1, NULL, 'P0001', 800, 999, 899, 100, NULL, NULL, '<h1 class=\"deal-title-new\" style=\"padding: 0px;\nmargin-top: 26px;\nmargin-bottom: 5px;\nfont-family: SolaimanLipi, Helvetica, Verdana, sans-serif;\nline-height: 25px;\ncolor: rgb(114, 114, 114);\nfont-size: 16px;\n\">Smart &amp;\nStylish Denim Jeans Pant for Men</h1>', NULL, 0, 0, NULL, 1, '2024-02-03 12:00:31', '2025-09-09 02:37:28'),
(2, 'Jeans Pant for Men Fashionable Export Quality Jeans Pant New Collection Jeans - Pants for Men', 'jeans-pant-for-men-fashionable-export-quality-jeans-pant-new-collection-jeans---pants-for-men-130', 1, 1, 1, NULL, 'P0002', 800, 1100, 850, 100, NULL, NULL, '<h1 class=\"deal-title-new\" style=\"padding: 0px;\nmargin-top: 26px;\nmargin-bottom: 5px;\nfont-family: SolaimanLipi, Helvetica, Verdana, sans-serif;\nline-height: 25px;\ncolor: rgb(114, 114, 114);\nfont-size: 16px;\n\">Jeans Pant for Men Fashionable Export Quality Jeans Pant New Collection Jeans - Pants for Men</h1>', NULL, 0, 0, NULL, 1, '2024-02-03 12:04:01', '2025-09-09 02:37:28'),
(3, 'Denim Stylish Jeans Pants for Men', 'denim-stylish-jeans-pants-for-men-5', 1, 1, 1, NULL, 'P0003', 990, 1200, 1050, 100, NULL, NULL, '<h1 class=\"deal-title-new\" style=\"padding: 0px;\nmargin-top: 26px;\nmargin-bottom: 5px;\nfont-family: SolaimanLipi, Helvetica, Verdana, sans-serif;\nline-height: 25px;\ncolor: rgb(114, 114, 114);\nfont-size: 16px;\n\">Denim Stylish Jeans Pants for Men</h1>', NULL, 0, 0, NULL, 1, '2024-02-03 12:05:34', '2025-09-09 02:37:28'),
(4, 'New Stylish Denim Jeans Pant For Men', 'new-stylish-denim-jeans-pant-for-men-5', 1, 1, 1, NULL, 'P0004', 600, 800, 650, 100, NULL, NULL, '<h1 class=\"deal-title-new\" style=\"padding: 0px;\nmargin-top: 26px;\nmargin-bottom: 5px;\nfont-family: SolaimanLipi, Helvetica, Verdana, sans-serif;\nline-height: 25px;\ncolor: rgb(114, 114, 114);\nfont-size: 16px;\n\">Export Quality Denim Jeans Pant for Men by BD Bangla Mart</h1>', NULL, 0, 0, NULL, 1, '2024-02-03 12:06:40', '2025-09-09 02:37:28'),
(5, 'Casual Boys Stylish Denim Jeans Pant for Men All season Fashion', 'casual-boys-stylish-denim-jeans-pant-for-men-all-season-fashion-138', 1, 1, 1, NULL, 'P0005', 1150, 1350, 1200, 100, NULL, NULL, '<h1 class=\"deal-title-new\" style=\"padding: 0px;\r\nmargin-top: 26px;\r\nmargin-bottom: 5px;\r\nfont-family: SolaimanLipi, Helvetica, Verdana, sans-serif;\r\nline-height: 25px;\r\ncolor: rgb(114, 114, 114);\r\nfont-size: 16px;\r\n\">Casual Boys Stylish Denim Jeans Pant for Men All season Fashion</h1>', NULL, 0, 0, NULL, 1, '2024-02-03 12:08:02', '2025-09-09 02:37:28'),
(6, 'New Stylish Denim Jeans Pant For Men -Jeans Pant', 'new-stylish-denim-jeans-pant-for-men--jeans-pant-6', 1, 1, 1, NULL, 'P0006', 1500, 1700, 1599, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">New Stylish Denim Jeans Pant For Men -Jeans Pant</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-03 12:28:24', '2025-09-09 02:37:28'),
(7, 'Indispensable -Quality And Durablity -The new 2023 fotua collectionfor everyone /father\'s special fotua collection- Innovative', 'indispensable--quality-and-durablity--the-new-2023-fotua-collectionfor-everyone-father\'s-special-fotua-collection--innovative-9', 1, 2, 6, NULL, 'P0007', 600, 800, 699, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Indispensable -Quality And Durablity -The new 2023 fotua collectionfor everyone /father\'s special fotua collection- Innovative</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-03 12:34:26', '2025-09-09 02:37:28'),
(8, 'White Panjabi with Chest Contrast. Soft Cotton, Panjabi for men Brand new design. Stylish and trendy Item', 'white-panjabi-with-chest-contrast.-soft-cotton,-panjabi-for-men-brand-new-design.-stylish-and-trendy-item-9', 1, 2, 7, NULL, 'P0008', 1150, 1500, 1250, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">White Panjabi with Chest Contrast. Soft Cotton, Panjabi for men Brand new design. Stylish and trendy Item</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-03 12:36:57', '2025-09-09 02:37:28'),
(9, 'Stylish Black Kabli For Men', 'stylish-black-kabli-for-men-9', 1, 2, 8, NULL, 'P0009', 1500, 2200, 1800, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Stylish Black Kabli For Men</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-03 12:38:50', '2025-09-09 02:37:28'),
(10, 'High-Quality Stylish Cotton Panjabi for Men/ Panjab', 'high-quality-stylish-cotton-panjabi-for-men-panjab-10', 1, 2, 6, NULL, 'P0010', 1500, 1900, 1690, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">High-Quality Stylish Cotton Panjabi for Men/ Panjab</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-03 12:45:24', '2025-09-09 02:37:28'),
(11, 'Party stylish lehanga for women - Lehenga For Girls', 'party-stylish-lehanga-for-women---lehenga-for-girls-11', 2, 9, 34, NULL, 'P0011', 2000, 2550, 2260, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Party stylish lehanga for women - Lehenga For Girls</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-03 12:49:12', '2025-09-09 02:37:28'),
(12, 'Unstiched New Indian Georgette Gown For Wowen', 'unstiched-new-indian-georgette-gown-for-wowen-12', 2, 9, 34, NULL, 'P0012', 9000, 12000, 10000, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Unstiched New Indian Georgette Gown For Wowen</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-03 12:51:48', '2025-09-09 02:37:28'),
(13, 'Indian Lehenga with Embroidery Work: Adorn Yourself in Unique Semi-Stitched White Stylish Design, Indian Lehenga Featuring Exquisite Embroidery Work', 'indian-lehenga-with-embroidery-work:-adorn-yourself-in-unique-semi-stitched-white-stylish-design,-indian-lehenga-featuring-exquisite-embroidery-work-13', 2, 10, 0, NULL, 'P0013', 1150, 2150, 1300, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Indian Lehenga with Embroidery Work: Adorn Yourself in Unique Semi-Stitched White Stylish Design, Indian Lehenga Featuring Exquisite Embroidery Work</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-03 13:10:22', '2025-09-09 02:37:28'),
(14, 'New Exclusive Stylish Women Check Shirts For Female Or Girls', 'new-exclusive-stylish-women-check-shirts-for-female-or-girls-14', 2, 11, 46, NULL, 'P0014', 1150, 4000, 1450, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">New Exclusive Stylish Women Check Shirts For Female Or Girls</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-03 13:14:05', '2025-09-09 02:37:28'),
(15, 'Men Summer Ripped Ankle Length Plus Size Jeans 38 40 42 Harem Holes Hip Hop Trousers Denim Scratched Loose Boys Cool Blue Pants', 'men-summer-ripped-ankle-length-plus-size-jeans-38-40-42-harem-holes-hip-hop-trousers-denim-scratched-loose-boys-cool-blue-pants-15', 1, 1, 2, NULL, 'P0015', 2200, 2500, 2399, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Men Summer Ripped Ankle Length Plus Size Jeans 38 40 42 Harem Holes Hip Hop Trousers Denim Scratched Loose Boys Cool Blue Pants</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 09:25:34', '2025-09-09 02:37:28'),
(16, 'Denim Shorts Men\'s Summer 2022 New Ripped Hole Scratch Versatile Slim Brand Korean Student Cowboy Teenagers Short Pants', 'denim-shorts-men\'s-summer-2022-new-ripped-hole-scratch-versatile-slim-brand-korean-student-cowboy-teenagers-short-pants-16', 1, 1, 2, NULL, 'P0016', 6600, 7000, 6800, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Denim Shorts Men\'s Summer 2022 New Ripped Hole Scratch Versatile Slim Brand Korean Student Cowboy Teenagers Short Pants</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 09:31:30', '2025-09-09 02:37:28'),
(17, '3 Styles Men Stretchy Ripped Skinny Biker Embroidery Print Jeans Destroyed Hole Taped Slim Fit Denim Scratched High Quality Jean', '3-styles-men-stretchy-ripped-skinny-biker-embroidery-print-jeans-destroyed-hole-taped-slim-fit-denim-scratched-high-quality-jean-17', 1, 1, 2, NULL, 'P0017', 4000, 4999, 4500, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">3 Styles Men Stretchy Ripped Skinny Biker Embroidery Print Jeans Destroyed Hole Taped Slim Fit Denim Scratched High Quality Jean</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 09:33:46', '2025-09-09 02:37:28'),
(18, 'stylish denim jeans pant for men', 'stylish-denim-jeans-pant-for-men-18', 1, 1, 2, NULL, 'P0018', 1150, 1550, 1050, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">stylish denim jeans pant for men</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 09:40:19', '2025-09-09 02:37:28'),
(19, 'Stylist Gabardine Formal Pent For Men', 'stylist-gabardine-formal-pent-for-men-19', 1, 1, 3, NULL, 'P0019', 800, 999, 750, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Stylist Gabardine Formal Pent For Men</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 09:44:38', '2025-09-09 02:37:28'),
(20, 'New Stylish Fashionable EXPORT Quality denim JEANS FOR MEN', 'new-stylish-fashionable-export-quality-denim-jeans-for-men-20', 1, 1, 3, NULL, 'P0020', 699, 999, 899, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">New Stylish Fashionable EXPORT Quality denim JEANS FOR MEN</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 09:47:09', '2025-09-09 02:37:28'),
(21, 'BlackDenim Jeans For Men', 'blackdenim-jeans-for-men-21', 1, 1, 3, NULL, 'P0021', 999, 1299, 1199, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">BlackDenim Jeans For Men</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 09:49:12', '2025-09-09 02:37:28'),
(22, 'New Stylish Free Fire Angelic Pant For Men', 'new-stylish-free-fire-angelic-pant-for-men-22', 1, 1, 3, NULL, 'P0022', 1600, 1800, 1699, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">New Stylish Free Fire Angelic Pant For Men</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 09:55:52', '2025-09-09 02:37:28'),
(23, 'indian Exclusive combine panjabi for men', 'indian-exclusive-combine-panjabi-for-men-23', 1, 2, 7, NULL, 'P0023', 1700, 1850, 1750, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">indian Exclusive combine panjabi for men</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 10:01:52', '2025-09-09 02:37:28'),
(24, 'White Panjabi with Chest Contrast. Soft Cotton, Panjabi for men Brand new design. Stylish and trendy Item', 'white-panjabi-with-chest-contrast.-soft-cotton,-panjabi-for-men-brand-new-design.-stylish-and-trendy-item-24', 1, 2, 7, NULL, 'P0024', 1150, 1450, 1350, 50, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">White Panjabi with Chest Contrast. Soft Cotton, Panjabi for men Brand new design. Stylish and trendy Item</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 10:03:23', '2025-09-09 02:37:28'),
(25, 'Trendy Panjabi For men.Panjabi with Contrast.Cotton Fabric.', 'trendy-panjabi-for-men.panjabi-with-contrast.cotton-fabric.-25', 1, 2, 7, NULL, 'P0025', 1500, 1800, 1699, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Trendy Panjabi For men.Panjabi with Contrast.Cotton Fabric.</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 10:07:09', '2025-09-09 02:37:28'),
(26, 'Black Panjabi with Chest Contrast. Soft Cotton, Panjabi for men Brand new design. Stylish and trendy Item', 'black-panjabi-with-chest-contrast.-soft-cotton,-panjabi-for-men-brand-new-design.-stylish-and-trendy-item-26', 1, 2, 6, NULL, 'P0026', 1200, 1500, 1300, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Black Panjabi with Chest Contrast. Soft Cotton, Panjabi for men Brand new design. Stylish and trendy Item</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 10:15:24', '2025-09-09 02:37:28'),
(27, 'New Embroidery Exclusive Panjabi', 'new-embroidery-exclusive-panjabi-27', 1, 2, 6, NULL, 'P0027', 1500, 2000, 1600, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">New Embroidery Exclusive Panjabi</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 10:17:34', '2025-09-09 02:37:28'),
(28, 'Ac Cotton Panjabi For Men - White', 'ac-cotton-panjabi-for-men---white-130', 1, 2, 8, NULL, 'P0028', 800, 999, 699, 110, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Ac Cotton Panjabi For Men - White</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 10:21:06', '2025-09-09 02:37:28'),
(29, 'Staile Semi Long Linen Panjabi for Men Black', 'staile-semi-long-linen-panjabi-for-men-black-29', 1, 2, 8, NULL, 'P0029', 1150, 1450, 1250, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Staile Semi Long Linen Panjabi for Men Black</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 10:25:04', '2025-09-09 02:37:28'),
(30, 'Printed Exclusive Long Sleeve Panjabi For Men - Panjab', 'printed-exclusive-long-sleeve-panjabi-for-men---panjab-30', 1, 2, 8, NULL, 'P0030', 800, 1300, 999, 110, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Printed Exclusive Long Sleeve Panjabi For Men - Panjab</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 10:27:23', '2025-09-09 02:37:28'),
(31, 'Joker Art T-Shirt for Men Half Sleave Solid White Graphic Printed Casual Round Neck. Sports & Gym wear Tshirt - T Shirt - T Shirt', 'joker-art-t-shirt-for-men-half-sleave-solid-white-graphic-printed-casual-round-neck.-sports-&-gym-wear-tshirt---t-shirt---t-shirt-31', 1, 3, 11, NULL, 'P0031', 699, 999, 799, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Joker Art T-Shirt for Men Half Sleave Solid White Graphic Printed Casual Round Neck. Sports &amp;\nGym wear Tshirt - T Shirt - T Shirt</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 10:32:20', '2025-09-09 02:37:28'),
(32, 'STYLISH JOKER T-shirt for Men - T-Shirt', 'stylish-joker-t-shirt-for-men---t-shirt-32', 1, 3, 11, NULL, 'P0032', 999, 1111, 799, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">STYLISH JOKER T-shirt for Men - T-Shirt - T Shirt</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 10:35:30', '2025-09-09 02:37:28'),
(33, 'CASUAL Printed T Shirt For Men', 'casual-printed-t-shirt-for-men-33', 1, 3, 11, NULL, 'P0033', 800, 999, 699, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">CASUAL Printed T Shirt For Men</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 10:38:20', '2025-09-09 02:37:28'),
(34, 'Daraz New Gas Multi Colour Desing Soft & Comfortable T-shirt For Men', 'daraz-new-gas-multi-colour-desing-soft-&-comfortable-t-shirt-for-men-34', 1, 3, 11, NULL, 'P0034', 1500, 2150, 1250, 110, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Daraz New Gas Multi Colour Desing Soft &amp;\nComfortable T-shirt For Men</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 10:41:50', '2025-09-09 02:37:28'),
(35, 'New Desing Soft & Comfortable T-shirt For Men', 'new-desing-soft-&-comfortable-t-shirt-for-men-84', 1, 3, 10, NULL, 'P0035', 800, 999, 899, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">New Desing Soft &amp;\nComfortable T-shirt For Men</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 10:53:57', '2025-09-09 02:37:28'),
(36, 'New Always Smile Desing Soft & Comfortable T-shirt For Men', 'new-always-smile-desing-soft-&-comfortable-t-shirt-for-men-36', 1, 3, 10, NULL, 'P0036', 699, 999, 799, 110, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">New Always Smile Desing Soft &amp;\nComfortable T-shirt For Men</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 10:58:28', '2025-09-09 02:37:15'),
(37, 'Mens New Fashionable New Desing Digital printed T-shirt For Men', 'mens-new-fashionable-new-desing-digital-printed-t-shirt-for-men-37', 1, 3, 10, NULL, 'P0037', 600, 999, 899, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Mens New Fashionable New Desing Digital printed T-shirt For Men</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 11:00:44', '2025-09-09 02:37:15'),
(38, 'Daraz New Desing Soft & Comfortable T-shirt For Men', 'daraz-new-desing-soft-&-comfortable-t-shirt-for-men-38', 1, 3, 10, NULL, 'P0038', 799, 1000, 899, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Daraz New Desing Soft &amp;\nComfortable T-shirt For Men</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 11:10:47', '2025-09-09 02:37:15'),
(39, 'Rangpur Short Sleeve Collar Jersey', 'rangpur-short-sleeve-collar-jersey-39', 1, 3, 9, NULL, 'P0039', 499, 699, 599, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Rangpur Short Sleeve Collar Jersey</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 11:14:33', '2025-09-09 02:37:15'),
(40, 'Exclusive NB Jersey T-Shirt For Men', 'exclusive-nb-jersey-t-shirt-for-men-40', 1, 3, 9, NULL, 'P0040', 500, 600, 399, 50, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Exclusive NB Jersey T-Shirt For Men</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 11:16:20', '2025-09-09 02:37:15'),
(41, 'Psg Home Fan Jersey 2023 Season - Jersey', 'psg-home-fan-jersey-2023-season---jersey-41', 1, 3, 9, NULL, 'P0041', 699, 999, 799, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Psg Home Fan Jersey 2023 Season - Jersey</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 11:17:48', '2025-09-09 02:37:15'),
(42, 'পুরুষদের জন্য নিয়মিত পরার জার্সি টি-শার্ট - jarci', 'পুরুষদের-জন্য-নিয়মিত-পরার-জার্সি-টি-শার্ট---jarci-42', 1, 3, 9, NULL, 'P0042', 600, NULL, 499, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">পুরুষদের জন্য নিয়মিত পরার জার্সি টি-শার্ট - jarci</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 11:19:32', '2025-09-09 02:37:15'),
(43, 'Whimsical Versatile -Choice and Remark -Men Shirt Band Collar | Casual Misty Rose Solid Cotton | Mandarin Collar- Avant-garde', 'whimsical-versatile--choice-and-remark--men-shirt-band-collar-|-casual-misty-rose-solid-cotton-|-mandarin-collar--avant-garde-43', 1, 4, 13, NULL, 'P0043', 1150, 1450, 1250, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Whimsical Versatile -Choice and Remark -Men Shirt Band Collar | Casual Misty Rose Solid Cotton | Mandarin Collar- Avant-garde</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 11:24:45', '2025-09-09 02:37:15'),
(44, 'Samsung 32N4010 32 Inch Basic HD LED Television', 'samsung-32n4010-32-inch-basic-hd-led-television-44', 3, 14, 57, NULL, 'P0044', 11000, 13000, 11900, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Samsung 32N4010 32 Inch Basic HD LED Television</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 11:36:53', '2025-09-09 02:37:15'),
(45, 'High Performance DEIL 32 Inch HD LED TV with 3D Comb Filter FULL HD 4K Supported Television (1366x768 Resolution) - (Black)', 'high-performance-deil-32-inch-hd-led-tv-with-3d-comb-filter-full-hd-4k-supported-television-(1366x768-resolution)---(black)-45', 3, 14, 57, NULL, 'P0045', 16000, 18000, 15000, 50, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">High Performance DEIL 32 Inch HD LED TV with 3D Comb Filter FULL HD 4K Supported Television (1366x768 Resolution) - (Black)</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 11:38:32', '2025-09-09 02:37:15'),
(46, 'High-quality 32 inches HD LED TV', 'high-quality-32-inches-hd-led-tv-46', 3, 14, 57, NULL, 'P0046', 19000, 22000, 20999, 50, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">High-quality 32 inches HD LED TV</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 11:39:53', '2025-09-09 02:37:15'),
(47, 'Walton WFD-1B6-GDEL-XX Frost Refrigerator - 132 Ltr', 'walton-wfd-1b6-gdel-xx-frost-refrigerator---132-ltr-47', 3, 14, 58, NULL, 'P0047', 35000, 40000, 33000, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Walton WFD-1B6-GDEL-XX Frost Refrigerator - 132 Ltr</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 11:44:43', '2025-09-09 02:37:15'),
(48, 'Midea 1.0 Ton Wall Type Split AC - White', 'midea-1.0-ton-wall-type-split-ac---white-50', 3, 14, 59, NULL, 'P0048', 25000, 30000, 26000, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Midea 1.0 Ton Wall Type Split AC - White</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 11:56:26', '2025-09-09 02:37:15'),
(49, 'MIDEA 1 ton Split type AC INVERTER ( 10 years compressor warranty ) energy savings', 'midea-1-ton-split-type-ac-inverter-(-10-years-compressor-warranty-)-energy-savings-50', 3, 14, 59, NULL, 'P0049', 35000, 40000, 37000, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">MIDEA 1 ton Split type AC INVERTER ( 10 years compressor warranty ) energy savings</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 12:00:52', '2025-09-09 02:37:15'),
(50, 'CHIGO Inverter 1.0 Ton Ac Split Type Air Conditioner 10 Year Compressor Official Warranty', 'chigo-inverter-1.0-ton-ac-split-type-air-conditioner-10-year-compressor-official-warranty-50', 3, 14, 59, NULL, 'P0050', 25300, 30000, 26999, 50, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">CHIGO Inverter 1.0 Ton Ac Split Type Air Conditioner 10 Year Compressor Official Warranty</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 12:03:27', '2025-09-09 02:37:15'),
(51, 'Samsung Model- RB21KMFH5RH/D3 Bottom Mount Refrigerator - 215 Liters', 'samsung-model--rb21kmfh5rh-d3-bottom-mount-refrigerator---215-liters-51', 3, 14, 58, NULL, 'P0051', 45000, 50000, 41000, 50, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Samsung Model- RB21KMFH5RH/D3 Bottom Mount Refrigerator - 215 Liters</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 12:07:13', '2025-09-09 02:37:15'),
(52, 'Samsung RB21KMFH5UT/D3 Bottom Mount Freezer - 218 L', 'samsung-rb21kmfh5ut-d3-bottom-mount-freezer---218-l-52', 3, 14, 58, NULL, 'P0052', 37000, 39000, 35000, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Samsung RB21KMFH5UT/D3 Bottom Mount Freezer - 218 L</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 12:09:06', '2025-09-09 02:37:15'),
(53, 'Fancy and Portable Foldable Almirah Wardrobe with 6 Cabinet and 2 Long Shelves Clothes Organizer', 'fancy-and-portable-foldable-almirah-wardrobe-with-6-cabinet-and-2-long-shelves-clothes-organizer-53', 3, 15, 64, NULL, 'P0053', 15000, 18000, 16000, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Fancy and Portable Foldable Almirah Wardrobe with 6 Cabinet and 2 Long Shelves Clothes Organizer</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 12:28:02', '2025-09-09 02:37:15'),
(54, 'Andormahal Melamine Laminated Board', 'andormahal-melamine-laminated-board-54', 3, 15, 64, NULL, 'P0054', 19200, 23000, 20000, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Andormahal Melamine Laminated Board</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 12:29:46', '2025-09-09 02:37:15'),
(55, 'Nifty Niche - Modern Two Doors Almirah with One Side Mirror by Advance Furniture - Furniture & Decor - Modern and Trendy', 'nifty-niche---modern-two-doors-almirah-with-one-side-mirror-by-advance-furniture---furniture-&-decor---modern-and-trendy-55', 3, 15, 64, NULL, 'P0055', 13000, 15000, 11000, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Nifty Niche - Modern Two Doors Almirah with One Side Mirror by Advance Furniture - Furniture &amp;\nDecor - Modern and Trendy</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 12:31:20', '2025-09-09 02:37:15'),
(56, 'Mattress Topper Soft Additional Bedding Pad Corner Strap', 'mattress-topper-soft-additional-bedding-pad-corner-strap-56', 3, 15, 65, NULL, 'P0056', 50000, 52000, 45000, 50, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Mattress Topper Soft Additional Bedding Pad Corner Strap</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 12:34:01', '2025-09-09 02:37:15'),
(57, 'Mattress Topper Soft Additional Bedding Pad Corner Strap', 'mattress-topper-soft-additional-bedding-pad-corner-strap-57', 3, 15, 65, NULL, 'P0057', 6000, 8000, 7000, 100, NULL, NULL, '<p><div id=\"block-HT0nNW7nbo\" class=\"pdp-block pdp-block__rating-questions-summary\" style=\"margin: 0px;\npadding: 0px;\ndisplay: table;\nwidth: 480px;\ncolor: rgb(0, 0, 0);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 12px;\nfont-style: normal;\nfont-variant-ligatures: normal;\nfont-variant-caps: normal;\nfont-weight: 400;\nletter-spacing: normal;\norphans: 2;\ntext-align: start;\ntext-indent: 0px;\ntext-transform: none;\nwidows: 2;\nword-spacing: 0px;\n-webkit-text-stroke-width: 0px;\nwhite-space: normal;\nbackground-color: rgb(255, 255, 255);\ntext-decoration-thickness: initial;\ntext-decoration-style: initial;\ntext-decoration-color: initial;\n\"><div id=\"block-MQ9DLXH_z_\" class=\"pdp-block pdp-block__rating-questions\" style=\"margin: 0px;\npadding: 0px;\ndisplay: table-cell;\nvertical-align: middle;\ntext-align: left;\n\"><div id=\"module_product_review_star_1\" class=\"pdp-block module\" style=\"margin: 0px;\npadding: 0px;\n\"></div></div></div></p><div id=\"module_product_title_1\" class=\"pdp-block module\" style=\"margin: 0px;\npadding: 0px;\ncolor: rgb(0, 0, 0);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 12px;\nfont-style: normal;\nfont-variant-ligatures: normal;\nfont-variant-caps: normal;\nfont-weight: 400;\nletter-spacing: normal;\norphans: 2;\ntext-align: start;\ntext-indent: 0px;\ntext-transform: none;\nwidows: 2;\nword-spacing: 0px;\n-webkit-text-stroke-width: 0px;\nwhite-space: normal;\nbackground-color: rgb(255, 255, 255);\ntext-decoration-thickness: initial;\ntext-decoration-style: initial;\ntext-decoration-color: initial;\n\"><div class=\"pdp-product-title\" style=\"margin: 13px 0px 11px;\npadding: 0px;\n\"><div class=\"pdp-mod-product-badge-wrapper\" style=\"margin: 4px 0px 0px;\npadding: 0px;\n\"><span class=\"pdp-mod-product-badge-title\" style=\"margin: 0px;\npadding: 0px;\ncolor: rgb(33, 33, 33);\nfont-size: 22px;\nfont-weight: 400;\nword-break: break-word;\noverflow-wrap: break-word;\n\">Mattress Topper Soft Additional Bedding Pad Corner Strap</span></div></div></div>', NULL, 0, 0, NULL, 1, '2024-02-04 12:38:35', '2025-09-09 02:37:15'),
(58, 'Waterproof Mattress Encasement Cover Bed Bug Proof Dust Mite Proof Mattress Protector Hypoallergenic Breathable Bed Mattress Cover', 'waterproof-mattress-encasement-cover-bed-bug-proof-dust-mite-proof-mattress-protector-hypoallergenic-breathable-bed-mattress-cover-58', 3, 15, 65, NULL, 'P0058', 2800, 35000, 3300, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Waterproof Mattress Encasement Cover Bed Bug Proof Dust Mite Proof Mattress Protector Hypoallergenic Breathable Bed Mattress Cover</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 12:39:56', '2025-09-09 02:37:15'),
(59, 'Inflatable Bed Air Mattress Durable Portable Inflatable Mattress Air Bed for Outdoor Indoor for Single', 'inflatable-bed-air-mattress-durable-portable-inflatable-mattress-air-bed-for-outdoor-indoor-for-single-59', 3, 15, 66, NULL, 'P0059', 1500, 1900, 1600, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Inflatable Bed Air Mattress Durable Portable Inflatable Mattress Air Bed for Outdoor Indoor for Single</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 12:51:21', '2025-09-09 02:37:15'),
(60, 'intex single bed size dura beam standard 76cm*1.91m*25cm', 'intex-single-bed-size-dura-beam-standard-76cm*1.91m*25cm-60', 3, 15, 66, NULL, 'P0060', 1500, 1300, 1200, 50, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">intex single bed size dura beam standard 76cm*1.91m*25cm</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 12:52:18', '2025-09-09 02:37:15'),
(61, 'Howkingss Electronics Rice Cooker - 1.8 Ltr', 'howkingss-electronics-rice-cooker---1.8-ltr-61', 4, 25, 0, NULL, 'P0061', 3300, 3500, 3400, 50, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Howkingss Electronics Rice Cooker - 1.8 Ltr</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 12:55:35', '2025-09-09 02:37:15'),
(62, 'Kiam Rice Cooker 2.2 ltr SJBS-703', 'kiam-rice-cooker-2.2-ltr-sjbs-703-62', 4, 25, 0, NULL, 'P0062', 2300, 3000, 2600, 50, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Kiam Rice Cooker 2.2 ltr SJBS-703</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 12:57:19', '2025-09-09 02:37:15'),
(63, 'Mini size Travel Rice cooker bachelor mini multicooker', 'mini-size-travel-rice-cooker-bachelor-mini-multicooker-63', 4, 25, 0, NULL, 'P0063', 3900, 4500, 4100, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Mini size Travel Rice cooker bachelor mini multicooker</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 12:58:38', '2025-09-09 02:37:15'),
(64, 'Kiam Rice Cooker Joint Body 2.8 Ltr - Double pot (Aluminium Marble Coating Pot)- SJBS-8774', 'kiam-rice-cooker-joint-body-2.8-ltr---double-pot-(aluminium-marble-coating-pot)--sjbs-8774-64', 4, 25, 0, NULL, 'P0064', 2500, 4000, 3500, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Kiam Rice Cooker Joint Body 2.8 Ltr - Double pot (Aluminium Marble Coating Pot)- SJBS-8774</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 13:00:01', '2025-09-09 02:37:15'),
(65, '2 Pcs Exclusive Dinner Deep Plate 8.8\'Inch Black , Gift And Home Decoration - 2 Pcs Ceramic Dining Plate, Deep Plate,Cook Plate. CD:T00.', '2-pcs-exclusive-dinner-deep-plate-8.8\'inch-black-,-gift-and-home-decoration---2-pcs-ceramic-dining-plate,-deep-plate,cook-plate.-cd:t00.-65', 4, 20, 93, NULL, 'P0065', 1150, 1250, 1200, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">2 Pcs Exclusive Dinner Deep Plate 8.8\'Inch Black , Gift And Home Decoration - 2 Pcs Ceramic Dining Plate, Deep Plate,Cook Plate. CD:T00.</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 13:02:25', '2025-09-09 02:37:15'),
(66, '6 Piece Ice Cream Cup Set, Glass Firni Set & Bati Set / 6 pcs Glass Firni Bowl Set / Bowl & Dessert Sets - 31B', '6-piece-ice-cream-cup-set,-glass-firni-set-&-bati-set-6-pcs-glass-firni-bowl-set-bowl-&-dessert-sets---31b-66', 4, 20, 93, NULL, 'P0066', 720, 900, 800, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">6 Piece Ice Cream Cup Set, Glass Firni Set &amp;\nBati Set / 6 pcs Glass Firni Bowl Set / Bowl &amp;\nDessert Sets - 31B</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 13:03:45', '2025-09-09 02:37:15'),
(67, 'Crystal Glass Firni Set/Bati Set/Snack Bowl Set/Soup Set/Firni Bati Set-6 Pcs premium quality', 'crystal-glass-firni-set-bati-set-snack-bowl-set-soup-set-firni-bati-set-6-pcs-premium-quality-67', 4, 20, 93, NULL, 'P0067', 1500, 1850, 1600, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Crystal Glass Firni Set/Bati Set/Snack Bowl Set/Soup Set/Firni Bati Set-6 Pcs premium quality</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 13:05:03', '2025-09-09 02:37:15'),
(68, 'Stylish Melamine Bamboo Party Kebab/Chicken ball tray, Kabab Tray-3 pcs set', 'stylish-melamine-bamboo-party-kebab-chicken-ball-tray,-kabab-tray-3-pcs-set-68', 4, 20, 93, NULL, 'P0068', 1450, 1600, 1550, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Stylish Melamine Bamboo Party Kebab/Chicken ball tray, Kabab Tray-3 pcs set</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 13:07:11', '2025-09-09 02:37:15'),
(69, 'Pineapple Glassware 6pc and Jug 1pc (Fiver)', 'pineapple-glassware-6pc-and-jug-1pc-(fiver)-69', 4, 20, 94, NULL, 'P0069', 1200, 1450, 1350, 50, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Pineapple Glassware 6pc and Jug 1pc (Fiver)</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 13:10:55', '2025-09-09 02:37:15'),
(70, '250 ml Clear Glass Juice & Lacchi Glass set of 06 Pieces', '250-ml-clear-glass-juice-&-lacchi-glass-set-of-06-pieces-70', 4, 20, 94, NULL, 'P0070', 1300, 1500, 1450, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">250 ml Clear Glass Juice &amp;\nLacchi Glass set of 06 Pieces</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 13:13:14', '2025-09-09 02:37:15'),
(71, 'Pineapple Glassware (Fiver) 6pc', 'pineapple-glassware-(fiver)-6pc-71', 4, 20, 94, NULL, 'P0071', 500, 800, 600, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Pineapple Glassware (Fiver) 6pc</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 13:14:23', '2025-09-09 02:37:15'),
(72, 'Clear Glass 6 Piece Export Quality', 'clear-glass-6-piece-export-quality-72', 4, 20, 94, NULL, 'P0072', 699, 999, 799, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Clear Glass 6 Piece Export Quality</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-04 13:15:27', '2025-09-09 02:37:15'),
(73, 'Professional 6 Piece KitchenKnife Set', 'professional-6-piece-kitchenknife-set-73', 4, 21, 98, NULL, 'P0073', 599, 900, 700, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Professional 6 Piece KitchenKnife Set</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 08:28:44', '2025-09-09 02:37:15'),
(74, 'Indulge Durablity - Exceotional Quality - Ying guns stainless steel set (3 pack) - Innovative Design - Expression of Yourself', 'indulge-durablity---exceotional-quality---ying-guns-stainless-steel-set-(3-pack)---innovative-design---expression-of-yourself-74', 4, 21, 98, NULL, 'P0074', 500, 700, 599, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Indulge Durablity - Exceotional Quality - Ying guns stainless steel set (3 pack) - Innovative Design - Expression of Yourself</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 08:31:34', '2025-09-09 02:37:15'),
(75, 'Professional 6 Piece Stainless Steel KitchenKnife Set', 'professional-6-piece-stainless-steel-kitchenknife-set-75', 4, 21, 98, NULL, 'P0075', 800, 999, 899, 50, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Professional 6 Piece Stainless Steel KitchenKnife Set</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 08:38:26', '2025-09-09 02:37:15'),
(76, 'Professional 6 Piece colorful Kitchen Set', 'professional-6-piece-colorful-kitchen-set-76', 4, 21, 98, NULL, 'P0076', 230, 350, 299, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Professional 6 Piece colorful Kitchen Set</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 08:43:40', '2025-09-09 02:37:15'),
(77, 'Portable Microwave Oven for Cars Trucks Homes/Offices US Plug Gray', 'portable-microwave-oven-for-cars-trucks-homes-offices-us-plug-gray-77', 4, 23, 0, NULL, 'P0077', 3000, 3599, 3300, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Portable Microwave Oven for Cars Trucks Homes/Offices US Plug Gray</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 08:53:11', '2025-09-09 02:37:15'),
(78, 'WALTON MICROWAVE OVEN WMWO-M25ESK (25 Litter)', 'walton-microwave-oven-wmwo-m25esk-(25-litter)-78', 4, 23, 0, NULL, 'P0078', 4400, 6000, 5200, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">WALTON MICROWAVE OVEN WMWO-M25ESK (25 Litter)</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 08:59:26', '2025-09-09 02:37:15'),
(79, 'Electric 3 in one Breakfast Maker', 'electric-3-in-one-breakfast-maker-79', 4, 23, 0, NULL, 'P0079', 6000, 8000, 7000, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Electric 3 in one Breakfast Maker</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 09:03:56', '2025-09-09 02:37:15'),
(80, '3 in 1 Multi cooker Oven Breakfast maker 9 litter oven frying Pan coffee machine attached', '3-in-1-multi-cooker-oven-breakfast-maker-9-litter-oven-frying-pan-coffee-machine-attached-80', 4, 23, 0, NULL, 'P0080', 7000, 10500, 7500, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">3 in 1 Multi cooker Oven Breakfast maker 9 litter oven frying Pan coffee machine attached</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 09:27:19', '2025-09-09 02:37:15'),
(81, 'Lenovo m20 mouse wired notebook mini mouse', 'lenovo-m20-mouse-wired-notebook-mini-mouse-81', 5, 32, 105, NULL, 'P0081', 350, 500, 400, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Lenovo m20 mouse wired notebook mini mouse</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 09:42:57', '2025-09-09 02:37:15'),
(82, 'LENOVO M20 USB 3 BUTTON 1000 DPI WIRED MINI OPTICAL Gaming MOUSE Black', 'lenovo-m20-usb-3-button-1000-dpi-wired-mini-optical-gaming-mouse-black-82', 5, 32, 105, NULL, 'P0082', 400, 600, 450, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">LENOVO M20 USB 3 BUTTON 1000 DPI WIRED MINI OPTICAL Gaming MOUSE Black</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 09:44:10', '2025-09-09 02:37:15'),
(83, 'M6 7 color light gaming mouse-black/M133 Wireless Bluetooth-compatible Three-mode Transparent Mouse Rechargeable', 'm6-7-color-light-gaming-mouse-black-m133-wireless-bluetooth-compatible-three-mode-transparent-mouse-rechargeable-83', 5, 32, 105, NULL, 'P0083', 200, 350, 250, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">M6 7 color light gaming mouse-black/M133 Wireless Bluetooth-compatible Three-mode Transparent Mouse Rechargeable</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 09:45:27', '2025-09-09 02:37:15'),
(84, 'Hp M160 With 7-Color Rainbow LED Wired Mouse, Optical Gaming Mouse With Backlight, Suitable For Laptop PC Office Gaming Desktop', 'hp-m160-with-7-color-rainbow-led-wired-mouse,-optical-gaming-mouse-with-backlight,-suitable-for-laptop-pc-office-gaming-desktop-84', 5, 32, 105, NULL, 'P0084', 350, 600, 500, 50, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Hp M160 With 7-Color Rainbow LED Wired Mouse, Optical Gaming Mouse With Backlight, Suitable For Laptop PC Office Gaming Desktop</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 09:46:58', '2025-09-09 02:37:15'),
(85, 'Wireless Mouse, 10M, 1200DPI 2.4G ,Blutooth ,Rechargeable, USB, Wireless Gaming Mouse with Colorful LED Light for Windows', 'wireless-mouse,-10m,-1200dpi-2.4g-,blutooth-,rechargeable,-usb,-wireless-gaming-mouse-with-colorful-led-light-for-windows-85', 5, 32, 106, NULL, 'P0085', 550, 800, 600, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Wireless Mouse, 10M, 1200DPI 2.4G ,Blutooth ,Rechargeable, USB, Wireless Gaming Mouse with Colorful LED Light for Windows</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 09:55:22', '2025-09-09 02:37:15'),
(86, 'Fashion Wireless Mouse USB Optical Scroll Mice for PC Encounter', 'fashion-wireless-mouse-usb-optical-scroll-mice-for-pc-encounter-86', 5, 32, 106, NULL, 'P0086', 500, 680, 550, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Fashion Wireless Mouse USB Optical Scroll Mice for PC Encounter</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 09:56:48', '2024-02-05 09:56:48'),
(87, 'Wireless Mouse Bluetooth and 2.4GHz Dual Modes Rechargeable RGB Ergonomic Silent Click for PC iPad Laptop Cell Phone TV', 'wireless-mouse-bluetooth-and-2.4ghz-dual-modes-rechargeable-rgb-ergonomic-silent-click-for-pc-ipad-laptop-cell-phone-tv-87', 5, 32, 106, NULL, 'P0087', 400, 640, 490, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Wireless Mouse Bluetooth and 2.4GHz Dual Modes Rechargeable RGB Ergonomic Silent Click for PC iPad Laptop Cell Phone TV</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 09:58:10', '2024-02-05 09:58:10'),
(88, 'Wireless Silent Mouse - Mouse - Wireless Mouse - Mouse', 'wireless-silent-mouse---mouse---wireless-mouse---mouse-88', 5, 32, 106, NULL, 'P0088', 800, 1050, 999, 50, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Wireless Silent Mouse - Mouse - Wireless Mouse - Mouse</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 09:59:28', '2024-02-05 09:59:28');
INSERT INTO `products` (`id`, `name`, `slug`, `category_id`, `subcategory_id`, `childcategory_id`, `brand_id`, `product_code`, `purchase_price`, `old_price`, `new_price`, `stock`, `pro_unit`, `pro_video`, `description`, `meta_description`, `topsale`, `feature_product`, `campaign_id`, `status`, `created_at`, `updated_at`) VALUES
(89, 'Rechargeable wireless mouse 2.4G mechanical mouse Gaming Mouse Rechargeable Wireless Mouse 2400 DPI Ergonomic 6 Keys RGB LED Mouse For Computer Fidelity design', 'rechargeable-wireless-mouse-2.4g-mechanical-mouse-gaming-mouse-rechargeable-wireless-mouse-2400-dpi-ergonomic-6-keys-rgb-led-mouse-for-computer-fidelity-design-89', 5, 32, 107, NULL, 'P0089', 700, 800, 750, 50, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Rechargeable wireless mouse 2.4G mechanical mouse Gaming Mouse Rechargeable Wireless Mouse 2400 DPI Ergonomic 6 Keys RGB LED Mouse For Computer Fidelity design</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 10:01:01', '2024-02-05 10:01:01'),
(90, 'Wireless Gaming Mouse 7 Buttons LED Optical USB Computer Mouse Gamer Mice Silent Mouse For PC laptop', 'wireless-gaming-mouse-7-buttons-led-optical-usb-computer-mouse-gamer-mice-silent-mouse-for-pc-laptop-90', 5, 32, 107, NULL, 'P0090', 1600, 1800, 1750, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Wireless Gaming Mouse 7 Buttons LED Optical USB Computer Mouse Gamer Mice Silent Mouse For PC laptop</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 10:02:56', '2025-09-09 02:36:58'),
(91, 'M6 7 color light gaming mouse-black/M133 Wireless Bluetooth-compatible Three-mode Transparent Mouse Rechargeable', 'm6-7-color-light-gaming-mouse-black-m133-wireless-bluetooth-compatible-three-mode-transparent-mouse-rechargeable-91', 5, 32, 107, NULL, 'P0091', 850, 1200, 999, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">M6 7 color light gaming mouse-black/M133 Wireless Bluetooth-compatible Three-mode Transparent Mouse Rechargeable</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 10:04:28', '2025-09-09 02:36:58'),
(92, 'HAVIT MS1027 COOL RGB LED GAMING OPTICAL MOUSE', 'havit-ms1027-cool-rgb-led-gaming-optical-mouse-92', 5, 32, 107, NULL, 'P0092', 850, 950, 900, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">HAVIT MS1027 COOL RGB LED GAMING OPTICAL MOUSE</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 10:07:17', '2024-02-05 10:07:17'),
(93, '12-Inch Lcd Writing Tablet Serves As An Erasable E-Writer And Office Writing Board For Convenient Note-Taking And Sketching', '12-inch-lcd-writing-tablet-serves-as-an-erasable-e-writer-and-office-writing-board-for-convenient-note-taking-and-sketching-93', 6, 39, 119, NULL, 'P0093', 4500, 5000, 4800, 50, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">12-Inch Lcd Writing Tablet Serves As An Erasable E-Writer And Office Writing Board For Convenient Note-Taking And Sketching</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 10:14:43', '2025-09-09 02:36:58'),
(94, 'Kids LCD Handwriting Bulletin Board Small Blackboard Writing Tablet With Pen Digital Drawing Electronic Imagine Pad 8.5inch', 'kids-lcd-handwriting-bulletin-board-small-blackboard-writing-tablet-with-pen-digital-drawing-electronic-imagine-pad-8.5inch-94', 6, 39, 119, NULL, 'P0094', 200, 300, 250, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Kids LCD Handwriting Bulletin Board Small Blackboard Writing Tablet With Pen Digital Drawing Electronic Imagine Pad 8.5inch</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 10:17:20', '2024-02-05 10:17:20'),
(95, '8.5 Inch LCD Writing Tablet Drawing Board', '8.5-inch-lcd-writing-tablet-drawing-board-96', 6, 39, 119, NULL, 'P0095', 150, 250, 200, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">8.5 Inch LCD Writing Tablet Drawing Board</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 10:18:31', '2024-02-05 10:22:12'),
(96, 'China Magic Slate Writing Board Drawing Board For Baby', 'china-magic-slate-writing-board-drawing-board-for-baby-96', 6, 39, 119, NULL, 'P0096', 150, 300, 199, 50, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">China Magic Slate Writing Board Drawing Board For Baby</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 10:20:50', '2024-02-05 10:20:50'),
(97, 'HIKVISION DS-2CE16D0T-LPFS Full Color 2MP 3.6mm 25m IR Audio Built CC Camera', 'hikvision-ds-2ce16d0t-lpfs-full-color-2mp-3.6mm-25m-ir-audio-built-cc-camera-97', 6, 40, 122, NULL, 'P0097', 1580, 1800, 1650, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">HIKVISION DS-2CE16D0T-LPFS Full Color 2MP 3.6mm 25m IR Audio Built CC Camera</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 10:40:07', '2024-02-05 10:40:07'),
(98, 'Wifi ip camera v380 ip camera 360 degrees cctv camera a wireless mini cc camera ip webcam wireless cCTV camera 360 degree ip camera', 'wifi-ip-camera-v380-ip-camera-360-degrees-cctv-camera-a-wireless-mini-cc-camera-ip-webcam-wireless-cctv-camera-360-degree-ip-camera-98', 6, 40, 122, NULL, 'P0098', 2800, 3999, 3000, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Wifi ip camera v380 ip camera 360 degrees cctv camera a wireless mini cc camera ip webcam wireless cCTV camera 360 degree ip camera</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 10:41:55', '2025-09-09 02:36:58'),
(99, 'Wifi IP Camera V380 IP Camera 360 Degree CCTV Camera A Wireless Mini Cc Camera IP Webcam Wireless CCTV Camera 360 Degree IP Camera', 'wifi-ip-camera-v380-ip-camera-360-degree-cctv-camera-a-wireless-mini-cc-camera-ip-webcam-wireless-cctv-camera-360-degree-ip-camera-99', 6, 40, 122, NULL, 'P0099', 5000, NULL, 5550, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Wifi IP Camera V380 IP Camera 360 Degree CCTV Camera A Wireless Mini Cc Camera IP Webcam Wireless CCTV Camera 360 Degree IP Camera</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 10:44:09', '2025-09-09 02:36:58'),
(100, 'WiFi IP Camera V380 IP Camera 360 Degree CCTV Camera a Wireless Mini CC Camera IP Webcam Wireless CCTV Camera 360 Degree IP Camera', 'wifi-ip-camera-v380-ip-camera-360-degree-cctv-camera-a-wireless-mini-cc-camera-ip-webcam-wireless-cctv-camera-360-degree-ip-camera-100', 6, 40, 122, NULL, 'P0100', 2500, 3000, 2700, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">WiFi IP Camera V380 IP Camera 360 Degree CCTV Camera a Wireless Mini CC Camera IP Webcam Wireless CCTV Camera 360 Degree IP Camera</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 10:45:43', '2024-02-05 10:45:43'),
(101, 'A9 Mini WiFi Camera 1080P Full HD Night Vision - Cc Camera - Cc Camera', 'a9-mini-wifi-camera-1080p-full-hd-night-vision---cc-camera---cc-camera-101', 6, 40, 123, NULL, 'P0101', 2900, 3500, 3200, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">A9 Mini WiFi Camera 1080P Full HD Night Vision - Cc Camera - Cc Camera</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 10:52:03', '2024-02-05 10:52:03'),
(102, 'A9 Mini Camera WiFi Wireless Monitoring Security Protection Remote Monitor Camcorders Video Surveillance Smart Home', 'a9-mini-camera-wifi-wireless-monitoring-security-protection-remote-monitor-camcorders-video-surveillance-smart-home-102', 6, 40, 123, NULL, 'P0102', 5000, 6000, 5600, 410, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">A9 Mini Camera WiFi Wireless Monitoring Security Protection Remote Monitor Camcorders Video Surveillance Smart Home</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 10:57:35', '2024-02-05 10:57:35'),
(103, 'HD 1080P Smart Home Security Camera 2.4G WiFi Camera Night Vision Motion Detection Alarm Baby Monitor Remote Video Surveillance', 'hd-1080p-smart-home-security-camera-2.4g-wifi-camera-night-vision-motion-detection-alarm-baby-monitor-remote-video-surveillance-138', 6, 40, 123, NULL, 'P0103', 3000, 4000, 3500, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\r\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\r\nHelvetica Neue&quot;\r\n, Helvetica, sans-serif;\r\nfont-size: 22px;\r\n\">HD 1080P Smart Home Security Camera 2.4G WiFi Camera Night Vision Motion Detection Alarm Baby Monitor Remote Video Surveillance</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 11:00:07', '2025-09-09 02:36:01'),
(104, 'HP 250 G10 i3 (1315u) Laptop with 13th Gen 8GB RAM 512GB SSD 15.6\" FHD IPS Backlight KB Silver and 2 Year Warranty', 'hp-250-g10-i3-(1315u)-laptop-with-13th-gen-8gb-ram-512gb-ssd-15.6\"-fhd-ips-backlight-kb-silver-and-2-year-warranty-104', 6, 42, 0, NULL, 'P0104', 50120, 60000, 56000, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">HP 250 G10 i3 (1315u) Laptop with 13th Gen 8GB RAM 512GB SSD 15.6\" FHD IPS Backlight KB Silver and 2 Year Warranty</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 11:01:58', '2025-09-09 02:36:58'),
(105, 'P 250 G8 11th Gen Core i3-1115G4 3 to 4.1GHz, 8GB, 1TB HDD, 15.6 FHD Laptop', 'p-250-g8-11th-gen-core-i3-1115g4-3-to-4.1ghz,-8gb,-1tb-hdd,-15.6-fhd-laptop-105', 6, 42, 0, NULL, 'P0105', 56000, 60500, 50000, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">P 250 G8 11th Gen Core i3-1115G4 3 to 4.1GHz, 8GB, 1TB HDD, 15.6 FHD Laptop</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 11:02:50', '2024-02-05 11:02:50'),
(106, 'Asus ExpertBook BR1100FK #BP0629# Intel Celeron N4500 1.1 to 2.8GHz, 4GB, 128GB eMMC, Windows 10 Home, 11.6 HD Touch Laptop', 'asus-expertbook-br1100fk-#bp0629#-intel-celeron-n4500-1.1-to-2.8ghz,-4gb,-128gb-emmc,-windows-10-home,-11.6-hd-touch-laptop-107', 6, 42, 0, NULL, 'P0106', 68000, 80000, 70000, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Asus ExpertBook BR1100FK #BP0629# Intel Celeron N4500 1.1 to 2.8GHz, 4GB, 128GB eMMC, Windows 10 Home, 11.6 HD Touch Laptop</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 11:04:27', '2025-09-09 02:36:58'),
(107, 'Lenovo IdeaPad D330-10IGL Intel Celeron N4020 Detachable 2 In 1 Laptop 10.1-inch Display - 4GB RAM 128GB eMMC 5.1 Storage', 'lenovo-ideapad-d330-10igl-intel-celeron-n4020-detachable-2-in-1-laptop-10.1-inch-display---4gb-ram-128gb-emmc-5.1-storage-107', 6, 42, 0, NULL, 'P0107', 43000, 49000, 46000, 41, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Lenovo IdeaPad D330-10IGL Intel Celeron N4020 Detachable 2 In 1 Laptop 10.1-inch Display - 4GB RAM 128GB eMMC 5.1 Storage</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 11:06:03', '2025-09-09 02:38:18'),
(108, 'Full HD 1080P Waterproof Sports Action Camera 12MP - Black', 'full-hd-1080p-waterproof-sports-action-camera-12mp---black-138', 6, 43, 0, NULL, 'P0108', 45000, 55000, 50000, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\r\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\r\nHelvetica Neue&quot;\r\n, Helvetica, sans-serif;\r\nfont-size: 22px;\r\n\">Full HD 1080P Waterproof Sports Action Camera 12MP - Black</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 11:08:50', '2025-09-09 02:33:37'),
(109, 'PULUZ 61m Underwater Waterproof Housing Diving Case for DJI Osmo Action, with Buckle Basic Mount y Screw', 'puluz-61m-underwater-waterproof-housing-diving-case-for-dji-osmo-action,-with-buckle-basic-mount-y-screw-138', 6, 43, 0, NULL, 'P0109', 40000, 54000, 45000, 50, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\r\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\r\nHelvetica Neue&quot;\r\n, Helvetica, sans-serif;\r\nfont-size: 22px;\r\n\">PULUZ 61m Underwater Waterproof Housing Diving Case for DJI Osmo Action, with Buckle Basic Mount y Screw</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 11:10:17', '2025-09-09 02:33:10'),
(110, 'CANON EOS 750D 24.2 MP WITH 18-55MM IS STM LENS FULL HD WI-FI DSLR with DIGIC 6 image Processor and CMOS Sensor Camera', 'canon-eos-750d-24.2-mp-with-18-55mm-is-stm-lens-full-hd-wi-fi-dslr-with-digic-6-image-processor-and-cmos-sensor-camera-110', 6, 43, 0, NULL, 'P0110', 40000, 50000, 45000, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">CANON EOS 750D 24.2 MP WITH 18-55MM IS STM LENS FULL HD WI-FI DSLR with DIGIC 6 image Processor and CMOS Sensor Camera</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 11:13:22', '2024-02-05 11:13:22'),
(111, 'Digital Full HD 16x Digital Camera Professional Video Camcorder Vlogging Camera with Retractable Flashlight for YouTube- Black', 'digital-full-hd-16x-digital-camera-professional-video-camcorder-vlogging-camera-with-retractable-flashlight-for-youtube--black-138', 6, 43, 0, NULL, 'P0111', 80000, 89000, 75000, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\r\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\r\nHelvetica Neue&quot;\r\n, Helvetica, sans-serif;\r\nfont-size: 22px;\r\n\">Digital Full HD 16x Digital Camera Professional Video Camcorder Vlogging Camera with Retractable Flashlight for YouTube- Black</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 11:16:57', '2025-09-09 02:32:54'),
(112, 'Dexe Black hair shampoo one bottle 400ml', 'dexe-black-hair-shampoo-one-bottle-400ml-112', 8, 59, 149, NULL, 'P0112', 500, 800, 700, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Dexe Black hair shampoo one bottle 400ml</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 11:19:49', '2024-02-05 11:19:49'),
(113, 'Dexe Hair Building Fiber 22g- Black', 'dexe-hair-building-fiber-22g--black-113', 8, 59, 149, NULL, 'P0113', 400, 600, 550, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Dexe Hair Building Fiber 22g- Black</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 11:20:59', '2024-02-05 11:20:59'),
(114, 'Parachute Hair Oil Advansed Aloe Vera Enriched Coconut 250ml + Parachute Naturale Shampoo Anti Hair Fall 170ml (Free SkinPure Aloe Vera Gel 50g)', 'parachute-hair-oil-advansed-aloe-vera-enriched-coconut-250ml-+-parachute-naturale-shampoo-anti-hair-fall-170ml-(free-skinpure-aloe-vera-gel-50g)-138', 8, 59, 150, NULL, 'P0114', 200, 350, 300, 50, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\r\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\r\nHelvetica Neue&quot;\r\n, Helvetica, sans-serif;\r\nfont-size: 22px;\r\n\">Parachute Hair Oil Advansed Aloe Vera Enriched Coconut 250ml + Parachute Naturale Shampoo Anti Hair Fall 170ml (Free SkinPure Aloe Vera Gel 50g)</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 11:22:09', '2025-09-09 02:20:14'),
(115, 'Parachute Naturale Shampoo Nourishing Care 340ml (FREE Parachute Advansed Aloe Vera Hair Oil 150ml)', 'parachute-naturale-shampoo-nourishing-care-340ml-(free-parachute-advansed-aloe-vera-hair-oil-150ml)-115', 8, 59, 150, NULL, 'P0115', 200, 499, 395, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Parachute Naturale Shampoo Nourishing Care 340ml (FREE Parachute Advansed Aloe Vera Hair Oil 150ml)</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 11:23:10', '2024-02-05 11:23:10'),
(116, 'Parachute Naturale Shampoo Anti Hair Fall 340ml (FREE Parachute Advansed Aloe Vera Hair Oil 150ml)', 'parachute-naturale-shampoo-anti-hair-fall-340ml-(free-parachute-advansed-aloe-vera-hair-oil-150ml)-138', 8, 59, 150, NULL, 'P0116', 499, 699, 599, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\r\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\r\nHelvetica Neue&quot;\r\n, Helvetica, sans-serif;\r\nfont-size: 22px;\r\n\">Parachute Naturale Shampoo Anti Hair Fall 340ml (FREE Parachute Advansed Aloe Vera Hair Oil 150ml)</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 11:23:58', '2025-09-09 02:32:29'),
(117, 'PANTENE ESSENTIAL OILS MOISTURIZING SHAMPOO - 1.13L', 'pantene-essential-oils-moisturizing-shampoo---1.13l-131', 8, 59, 151, NULL, 'P0117', 3200, 3800, 3400, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">PANTENE ESSENTIAL OILS MOISTURIZING SHAMPOO - 1.13L</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 11:26:15', '2024-07-03 01:33:09'),
(118, 'Sunsilk Shampoo Freshness 375ml', 'sunsilk-shampoo-freshness-375ml-118', 8, 59, 151, NULL, 'P0118', 550, 650, 590, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Sunsilk Shampoo Freshness 375ml</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 11:27:12', '2024-02-05 11:27:12'),
(119, 'Parachute Naturale Shampoo Anti Hair Fall 340ml (FREE Parachute Advansed Aloe Vera Hair Oil 150ml)', 'parachute-naturale-shampoo-anti-hair-fall-340ml-(free-parachute-advansed-aloe-vera-hair-oil-150ml)-119', 8, 59, 149, NULL, 'P0119', 1100, 1500, 1300, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Parachute Naturale Shampoo Anti Hair Fall 340ml (FREE Parachute Advansed Aloe Vera Hair Oil 150ml)</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 11:28:10', '2024-02-05 11:28:10'),
(120, 'Parachute Naturale Shampoo Nourishing Care 340ml (FREE Parachute Advansed Aloe Vera Hair Oil 150ml)', 'parachute-naturale-shampoo-nourishing-care-340ml-(free-parachute-advansed-aloe-vera-hair-oil-150ml)-120', 8, 59, 149, NULL, 'P0120', 540, 700, 690, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Parachute Naturale Shampoo Nourishing Care 340ml (FREE Parachute Advansed Aloe Vera Hair Oil 150ml)</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 11:29:16', '2024-02-05 11:29:16'),
(121, 'Laikou Japan Sakura Cleanser - 50ml', 'laikou-japan-sakura-cleanser---50ml-121', 8, 56, 0, NULL, 'P0121', 500, 665, 550, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Laikou Japan Sakura Cleanser - 50ml</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 11:30:53', '2024-02-05 11:30:53'),
(122, 'Beardo Activated Charcoal Face Wash 100ml', 'beardo-activated-charcoal-face-wash-100ml-122', 8, 56, 0, NULL, 'P0122', 1150, 1400, 1300, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Beardo Activated Charcoal Face Wash 100ml</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 11:32:41', '2024-02-05 11:32:41'),
(123, 'Nivea Men Hydramax Multi-Protect Deep Cleansing Foam 100g', 'nivea-men-hydramax-multi-protect-deep-cleansing-foam-100g-138', 8, 56, 0, NULL, 'P0123', 500, 900, 600, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\r\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\r\nHelvetica Neue&quot;\r\n, Helvetica, sans-serif;\r\nfont-size: 22px;\r\n\">Nivea Men Hydramax Multi-Protect Deep Cleansing Foam 100g</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 11:39:07', '2025-09-09 02:19:20'),
(124, 'Dr. Davey black peel off mask with collagen & charcoal 120ml', 'dr.-davey-black-peel-off-mask-with-collagen-&-charcoal-120ml-124', 8, 57, 0, NULL, 'P0124', 350, 500, 399, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Dr. Davey black peel off mask with collagen &amp;\ncharcoal 120ml</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 13:00:26', '2024-02-05 13:00:26'),
(125, 'Lanbena Nose Plants Strips Mask Box - 30g', 'lanbena-nose-plants-strips-mask-box---30g-125', 8, 57, 0, NULL, 'P0125', 450, 700, 599, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Lanbena Nose Plants Strips Mask Box - 30g</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 13:02:06', '2024-02-05 13:02:06'),
(126, 'Women Curling Comb Round Hair Care Brush Hairbrush Salon Styling Dressing Beauty Salon', 'women-curling-comb-round-hair-care-brush-hairbrush-salon-styling-dressing-beauty-salon-126', 8, 55, 143, NULL, 'P0126', 130, 190, 150, 50, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Women Curling Comb Round Hair Care Brush Hairbrush Salon Styling Dressing Beauty Salon</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 13:04:02', '2024-02-05 13:04:02'),
(127, '4 IN 1 Hair Curlers Straightener Automatic Dryer Brush Hair Curler Hairstyle Curling Iron Big Wave Curler', '4-in-1-hair-curlers-straightener-automatic-dryer-brush-hair-curler-hairstyle-curling-iron-big-wave-curler-127', 8, 55, 143, NULL, 'P0127', 1500, 1700, 1600, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">4 IN 1 Hair Curlers Straightener Automatic Dryer Brush Hair Curler Hairstyle Curling Iron Big Wave Curler</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 13:05:12', '2024-02-05 13:05:12'),
(128, 'Nail Trimmer Wear-Resistant Adult Thick Nails Widen Teeth Heavy Duty Clippers', 'nail-trimmer-wear-resistant-adult-thick-nails-widen-teeth-heavy-duty-clippers-128', 8, 55, 144, NULL, 'P0128', 150, 300, 200, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Nail Trimmer Wear-Resistant Adult Thick Nails Widen Teeth Heavy Duty Clippers</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 13:06:28', '2024-02-05 13:06:28'),
(129, 'New Miss & Mrs Nail Polish For Women Shade –75', 'new-miss-&-mrs-nail-polish-for-women-shade-–75-129', 8, 55, 144, NULL, 'P0129', 200, 399, 299, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">New Miss &amp;\nMrs Nail Polish For Women Shade –75</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 13:09:01', '2024-02-05 13:09:01'),
(130, 'Fiama Shower Gel Peach & Avocado Body Wash with Skin Conditioners for Soft Moisturised Skin 250ml Bottle (Made in India)', 'fiama-shower-gel-peach-&-avocado-body-wash-with-skin-conditioners-for-soft-moisturised-skin-250ml-bottle-(made-in-india)-130', 8, 58, 0, NULL, 'P0130', 480, 699, 599, 100, NULL, NULL, '<p><span style=\"color: rgb(33, 33, 33);\nfont-family: Roboto, -apple-system, BlinkMacSystemFont, &quot;\nHelvetica Neue&quot;\n, Helvetica, sans-serif;\nfont-size: 22px;\n\">Fiama Shower Gel Peach &amp;\nAvocado Body Wash with Skin Conditioners for Soft Moisturised Skin 250ml Bottle (Made in India)</span><br></p>', NULL, 0, 0, NULL, 1, '2024-02-05 13:11:06', '2024-02-05 13:11:06'),
(131, 'Multifunctional Rotating 5 layer Round Vegetable Basket', 'multifunctional-rotating-5-layer-round-vegetable-basket-131', 4, 0, NULL, NULL, 'P0131', 2350, 4650, 3450, 5, NULL, NULL, '<p>💥 ছাড় ! ছাড় !! ধামাক্কা অফার !!!💥</p><p>🔥সারা বাংলাদেম ডেলিভারি চার্জ একদম ফ্রী!🔥</p><p><br></p><p>✅ No Compromise on Quality&nbsp;\n</p><p>✅ Multifunctional Rotating 5 layer Round Vegetable Rack</p><p><br></p><p>ওজনঃ ৫.৫+কেজি</p><p>সাইজঃ ৫ লেয়ার। (১৪×৯০×৩২ সে.মি.)</p><p>মেটেরিয়ালঃ কার্বন স্টিল।</p><p><br></p><p>রান্নাঘর সুন্দর ও পরিপাটি রাখতে বিভিন্ন ধরনের রান্নার প্রয়োজনীয় সামগ্রী রাখুন গুছিয়ে, পরিপাটি করে। শাকসবজি রাখার জন্যও পার্ফেক্ট🥒🥦🥔 এটাতে ৫টি স্তরে শাকসবজি সহ পেঁয়াজ🌰 রসুন🧄আলু ও ফলমূল🍓রাখতে পারবেন। 😴 জং ধরার কোনো ভয় নেই, উন্নতমানের ম্যাটেরিয়াল দিয়ে তৈরী।</p><p><br></p><p>✅ চায়না হতে আমদানিকৃত পণ্য</p><p><br></p><p>🕑 স্টক সীমিত তাই এখনই অর্ডার করুন 👇</p><p>✅ এখনি Order Now ক্লিক করুন।</p><p>🔘 Call:&nbsp;\n&nbsp;\n</p><p>01763-770005</p><p><br></p><p>👉 অফার👉অফার👉অফার</p><p>🔥সারা বাংলাদেম ডেলিভারি চার্জ একদম ফ্রী!🔥</p><p><br></p><p>📢 ডেলিভারী সময়ঃ ১-৩ কার্যদিবস।&nbsp;\n</p><p>📢 পণ্য হাতে পেয়ে মূল্য পরিশোধ করার সুযোগ।</p><p><br></p><ul><li class=\"\" style=\"margin-block: 0px;\nborder: 0px;\noutline: 0px;\nfont-size: 16px;\nvertical-align: baseline;\nbackground: transparent;\n\">Product Name: Kitchen Storage Rack Shelf</li><li class=\"\" style=\"margin-block: 0px;\nborder: 0px;\noutline: 0px;\nfont-size: 16px;\nvertical-align: baseline;\nbackground: transparent;\n\">Product style: floor type</li><li class=\"\" style=\"margin-block: 0px;\nborder: 0px;\noutline: 0px;\nfont-size: 16px;\nvertical-align: baseline;\nbackground: transparent;\n\">Product size:</li><li class=\"\" style=\"margin-block: 0px;\nborder: 0px;\noutline: 0px;\nfont-size: 16px;\nvertical-align: baseline;\nbackground: transparent;\n\">3 layers: 60cm X 34.5cm</li><li class=\"\" style=\"margin-block: 0px;\nborder: 0px;\noutline: 0px;\nfont-size: 16px;\nvertical-align: baseline;\nbackground: transparent;\n\">4 layers: 75.6cm X 34.5cm</li><li class=\"\" style=\"margin-block: 0px;\nborder: 0px;\noutline: 0px;\nfont-size: 16px;\nvertical-align: baseline;\nbackground: transparent;\n\">5 layers: 90cm X 34.5cm</li><li class=\"\" style=\"margin-block: 0px;\nborder: 0px;\noutline: 0px;\nfont-size: 16px;\nvertical-align: baseline;\nbackground: transparent;\n\">Product color: black</li><li class=\"\" style=\"margin-block: 0px;\nborder: 0px;\noutline: 0px;\nfont-size: 16px;\nvertical-align: baseline;\nbackground: transparent;\n\">Product material: Carbon steel of the lacquer that bake</li><li class=\"\" style=\"margin-block: 0px;\nborder: 0px;\noutline: 0px;\nfont-size: 16px;\nvertical-align: baseline;\nbackground: transparent;\n\">Storage scenario: Kitchen storage, bedroom storage, living room storage</li></ul>', NULL, 0, 0, NULL, 1, '2024-03-01 00:09:54', '2024-07-06 15:22:33'),
(133, 'Medjool Premium Dates', 'medjool-premium-dates-138', 9, 0, NULL, NULL, 'P0132', 1200, 1700, 1400, 2000, 'https://www.youtube.com/watch?v=Syt8fhwCB7k', NULL, '<p style=\"box-sizing: inherit;\r\ncolor: rgba(37, 37, 37, 0.75);\r\nfont-family: &quot;\r\nQuattrocento Sans&quot;\r\n, sans-serif;\r\nfont-size: 16px;\r\nletter-spacing: 0.6px;\r\n\">Medjool dates are rightfully known as the King of Dates.</p><p style=\"box-sizing: inherit;\r\ncolor: rgba(37, 37, 37, 0.75);\r\nfont-family: &quot;\r\nQuattrocento Sans&quot;\r\n, sans-serif;\r\nfont-size: 16px;\r\nletter-spacing: 0.6px;\r\n\">The world\'s oldest cultivated fruit, they originated in North Africa, likely Morocco, where they were reserved for royalty.</p><p style=\"box-sizing: inherit;\r\ncolor: rgba(37, 37, 37, 0.75);\r\nfont-family: &quot;\r\nQuattrocento Sans&quot;\r\n, sans-serif;\r\nfont-size: 16px;\r\nletter-spacing: 0.6px;\r\n\">With their large size, juicy flesh and sweet, caramel-like flavour, these dates are highly prized worldwide.</p><p style=\"box-sizing: inherit;\r\ncolor: rgba(37, 37, 37, 0.75);\r\nfont-family: &quot;\r\nQuattrocento Sans&quot;\r\n, sans-serif;\r\nfont-size: 16px;\r\nletter-spacing: 0.6px;\r\n\"><br></p><p style=\"box-sizing: inherit;\r\ncolor: rgba(37, 37, 37, 0.75);\r\nfont-family: &quot;\r\nQuattrocento Sans&quot;\r\n, sans-serif;\r\nfont-size: 16px;\r\nletter-spacing: 0.6px;\r\n\"><span style=\"letter-spacing: 0.6px;\r\n\">Medjool dates are among the most prized world-wide both for their unique taste, size, and for the fact that growing them well, to ensure superior quality, is highly labour intensive.&nbsp;\r\n&nbsp;\r\n</span></p><p style=\"box-sizing: inherit;\r\ncolor: rgba(37, 37, 37, 0.75);\r\nfont-family: &quot;\r\nQuattrocento Sans&quot;\r\n, sans-serif;\r\nfont-size: 16px;\r\nletter-spacing: 0.6px;\r\n\"><span class=\"text_exposed_show\" style=\"box-sizing: inherit;\r\n\"><span style=\"box-sizing: inherit;\r\n\">On our farm, this starts from high quality imported tissue culture&nbsp;\r\nseedlings, to&nbsp;\r\nremoving thorns off the date fronds, to hand pollinating each female palm several times, to removing strands of dates entirely and finally thinning each strand&nbsp;\r\n</span>(removing fruit) to provide better air flow and allow each date to reach it\'s potential. All that before hand harvesting! This is done when dates reach the exact ripeness needed, and are picked to leave the rest to ripen;\r\nthey are then laid in racks to dry in Bahariya\'s glorious sun and checked/ rotated daily until they reach just the right humidity.<span style=\"box-sizing: inherit;\r\n\">&nbsp;\r\n</span><br style=\"box-sizing: inherit;\r\n\"><br style=\"box-sizing: inherit;\r\n\">A lot of work, but work we do with passion, simply because we believe that the end results, and a quality product, are worth it.</span></p><p style=\"box-sizing: inherit;\r\ncolor: rgba(37, 37, 37, 0.75);\r\nfont-family: &quot;\r\nQuattrocento Sans&quot;\r\n, sans-serif;\r\nfont-size: 16px;\r\nletter-spacing: 0.6px;\r\n\">&nbsp;\r\n</p><p style=\"box-sizing: inherit;\r\ncolor: rgba(37, 37, 37, 0.75);\r\nfont-family: &quot;\r\nQuattrocento Sans&quot;\r\n, sans-serif;\r\nfont-size: 16px;\r\nletter-spacing: 0.6px;\r\n\"><br></p>', NULL, 0, 0, NULL, 1, '2024-08-15 09:09:23', '2025-09-09 02:18:47'),
(136, 'Sample', 'sample-136', 9, 0, NULL, NULL, 'P0136', 90, 120, 30, 100, NULL, NULL, '<p>Thanks for being with us.</p>', NULL, 0, 0, NULL, 1, '2024-09-30 19:34:55', '2024-10-01 16:13:22');
INSERT INTO `products` (`id`, `name`, `slug`, `category_id`, `subcategory_id`, `childcategory_id`, `brand_id`, `product_code`, `purchase_price`, `old_price`, `new_price`, `stock`, `pro_unit`, `pro_video`, `description`, `meta_description`, `topsale`, `feature_product`, `campaign_id`, `status`, `created_at`, `updated_at`) VALUES
(137, 'AI In Schools-Bengali', 'ai-in-schools-bengali-137', 9, 0, NULL, NULL, 'P0137', 600, 1200, 700, 2000, NULL, NULL, '<p><img src=\"data:image/jpeg;\nbase64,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\" data-filename=\"11.jpg\" style=\"width: 462px;\n\"><img src=\"data:image/jpeg;\nbase64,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\" data-filename=\"23.jpg\" style=\"width: 536px;\n\"><br></p>', NULL, 0, 0, NULL, 1, '2025-02-17 19:04:04', '2025-02-17 19:04:04');
INSERT INTO `products` (`id`, `name`, `slug`, `category_id`, `subcategory_id`, `childcategory_id`, `brand_id`, `product_code`, `purchase_price`, `old_price`, `new_price`, `stock`, `pro_unit`, `pro_video`, `description`, `meta_description`, `topsale`, `feature_product`, `campaign_id`, `status`, `created_at`, `updated_at`) VALUES
(138, 'Vest-Style Plus Size Sports Bra', 'vest-style-plus-size-sports-bra-139', 2, 60, 0, 18, 'P0138', 290, 1199, 749, 180, NULL, '_7R_48QQBNI', '<div class=\"index_module_AiSummary__content__p__497e669f\" style=\"box-sizing: inherit; -webkit-font-smoothing: antialiased; word-break: break-word; overflow-wrap: break-word; color: rgb(51, 71, 112); font-family: Jost, sans-serif; font-size: 16px; letter-spacing: 0.16px;\"><label class=\"index_module_AiSummary__content__p__label__497e669f\" style=\"box-sizing: inherit; -webkit-font-smoothing: antialiased; word-break: break-word; overflow-wrap: break-word; touch-action: manipulation; transition: 0.2s ease-in-out;\"><h1 class=\"product_title entry-title\" style=\"box-sizing: inherit; -webkit-font-smoothing: antialiased; word-break: break-word; overflow-wrap: break-word; margin-top: 0px; margin-bottom: 3px; padding: 0px; font-weight: 700; line-height: 1.25; font-family: Jost, sans-serif; color: rgb(10, 33, 79); font-size: 3.2rem; text-decoration-line: inherit; clear: none; letter-spacing: 0.65px;\">New Wireless Vest-Style Plus Size Sports Bra for Elderly Women Front Closure Wide Straps Solid Pattern Logo Cup Cross-Border</h1></label></div><div class=\"index_module_AiSummary__content__p__497e669f\" style=\"box-sizing: inherit; -webkit-font-smoothing: antialiased; word-break: break-word; overflow-wrap: break-word; color: rgb(51, 71, 112); font-family: Jost, sans-serif; font-size: 16px; letter-spacing: 0.16px;\"><label class=\"index_module_AiSummary__content__p__label__497e669f\" style=\"box-sizing: inherit; -webkit-font-smoothing: antialiased; word-break: break-word; overflow-wrap: break-word; touch-action: manipulation; transition: 0.2s ease-in-out;\">Feature highlights:</label>This wireless vest-style sports bra is designed for elderly women, featuring a&nbsp;<span class=\"index_module_AiSummary__content__p__bold__497e669f\" style=\"box-sizing: inherit; -webkit-font-smoothing: antialiased; word-break: break-word; overflow-wrap: break-word;\">front closure and wide adjustable straps</span>&nbsp;for maximum comfort. Made from a Spandex/Nylon blend, it offers a wire-free design with&nbsp;<span class=\"index_module_AiSummary__content__p__bold__497e669f\" data-spm-anchor-id=\"a2700.details.0.i111.79481b30OkPl4R\" style=\"box-sizing: inherit; -webkit-font-smoothing: antialiased; word-break: break-word; overflow-wrap: break-word;\">removable chest pads</span>, ensuring breathability and flexibility. Its thin, lightweight material is perfect for summer wear, while the solid pattern provides a sleek look. With needle detection for added safety and hand wash care instructions, this product guarantees both quality and durability.</div><div class=\"index_module_AiSummary__content__p__497e669f\" data-spm-anchor-id=\"a2700.details.0.i110.79481b30OkPl4R\" style=\"box-sizing: inherit; -webkit-font-smoothing: antialiased; word-break: break-word; overflow-wrap: break-word; color: rgb(51, 71, 112); font-family: Jost, sans-serif; font-size: 16px; letter-spacing: 0.16px;\"><label class=\"index_module_AiSummary__content__p__label__497e669f\" style=\"box-sizing: inherit; -webkit-font-smoothing: antialiased; word-break: break-word; overflow-wrap: break-word; touch-action: manipulation; transition: 0.2s ease-in-out;\">Supplier highlights:</label>This merchant is both a manufacturer and trader, offering&nbsp;<span class=\"index_module_AiSummary__content__p__bold__497e669f\" style=\"box-sizing: inherit; -webkit-font-smoothing: antialiased; word-break: break-word; overflow-wrap: break-word;\">full customization, design customization</span>, and sample customization services,&nbsp;<span class=\"index_module_AiSummary__content__p__bold__497e669f\" style=\"box-sizing: inherit; -webkit-font-smoothing: antialiased; word-break: break-word; overflow-wrap: break-word;\">exporting mainly to Australia, the United States, and Bangladesh</span>&nbsp;with a positive review rate of 86.7%.</div><div class=\"index_module_AiSummary__content__p__497e669f\" data-spm-anchor-id=\"a2700.details.0.i110.79481b30OkPl4R\" style=\"box-sizing: inherit; -webkit-font-smoothing: antialiased; word-break: break-word; overflow-wrap: break-word; color: rgb(51, 71, 112); font-family: Jost, sans-serif; font-size: 16px; letter-spacing: 0.16px;\"><br></div><div class=\"index_module_AiSummary__content__p__497e669f\" data-spm-anchor-id=\"a2700.details.0.i110.79481b30OkPl4R\" style=\"box-sizing: inherit; -webkit-font-smoothing: antialiased; word-break: break-word; overflow-wrap: break-word; color: rgb(51, 71, 112); font-family: Jost, sans-serif; font-size: 16px; letter-spacing: 0.16px;\"><br></div>', NULL, 1, 0, NULL, 1, '2025-09-05 10:42:30', '2025-09-09 06:11:10'),
(139, 'Nursing Bra', 'nursing-bra-139', 2, 60, 0, 18, 'P0139', 310, 1290, 799, 150, NULL, NULL, '<p>Wirefree Push Up Bras Women Lace Underwear Female</p><p>Gather Tube Tops Bra Intimates Brassiere Plus Size</p><p>Bralette Lingerie</p><p>Mold Cup Thickness: Thin Mold Cup</p><p>Sexually Suggestive:No</p><p>Pattern Type: Solid</p><p>Mold Cup Thickness:Thin Mold Cup</p><p>Sexually Suggestive:No</p><p>Pattern Type: Solid</p><p>Decoration: Lace</p><p>Support Type:Wire Free</p><p>Style:everyday</p><p>Closure Type: Back Closure, Three Hook-and-eye</p><p>Strap Type: Adjusted-straps</p><p>Cup Shape: Three Quarters (3/4 Cup)</p><p>Bra Style:seamless, push up</p><p>rial: COTTON, POLYESTER</p><p>Brand Name:HARKO</p><p>Origin: Mainland China</p><p>CN:Guangdong</p><p>Item Type:BRAS</p><p>Gender:WOMEN</p>', NULL, 1, 0, NULL, 1, '2025-09-09 06:03:38', '2025-10-29 15:01:04'),
(140, 'Nursing Bra – Feed with Freedom!', 'nursing-bra-–-feed-with-freedom!-140', 2, 60, 0, 18, 'P0140', 320, 890, 690, 180, NULL, NULL, 'শিক্ষিত ও স্টাইলিশ মায়েদের জন্য সেরা চায়না ইম্পোর্টেড নার্সিং ব্রা!\r\n100% অরিজিনাল ইম্পোর্টেড AirNatura নার্সিং ব্রা, বিশেষভাবে শিক্ষিত ও ব্যস্ত মায়েদের জন্য ডিজাইন করা, যারা আরাম, স্টাইল এবং গুণগত মানকে গুরুত্ব দেন:\r\n✅ নরম ও শ্বাস-প্রশ্বাসযোগ্য – প্রতিদিনের আরামদায়ক ব্যবহার, ওয়্যার-ফ্রি ডিজাইন\r\n✅ এক হাত দিয়ে ড্রপ-ডাউন কাপস – চলাফেরার সময় সহজভাবে ব্যবহারযোগ্য\r\n✅ স্ট্রেচি সাপোর্ট – গর্ভাবস্থা ও পরে আপনার শরীরের সাথে মানিয়ে যায়\r\n✅ অ্যাডজাস্টেবল স্ট্র্যাপ ও ব্যান্ড – দিনের সকল সময় নিখুঁত ফিট\r\n✅ ডিসক্রিট কোয়িক-রিলিজ কাপস – যেকোনো সময়ে ঝামেলাহীন ব্যবহার\r\n📏 উপলব্ধ সাইজ: 36 | 38 | 40 | 42 | 44\r\n🎁 ১–৪ পিস কিনলে উপভোগ করুন ১৫%–২০% ছাড়!\r\nদৈনন্দিন ব্যবহার, ঘুম, এবং ব্যস্ত মায়েদের জীবন – কারণ শিক্ষিত মায়েরা পায় বিশেষ আরাম!', NULL, 1, 0, NULL, 1, '2025-10-29 15:23:13', '2025-10-29 15:23:13'),
(141, 'Wirefree Push Up Bra Women Lace Tube Top Style Bra.', 'wirefree-push-up-bra-women-lace-tube-top-style-bra.-141', 2, 60, 0, 18, 'P0141', 320, 1290, 669, 180, NULL, NULL, 'Wirefree Push Up Bra Women Lace Tube Top Style Bra Gathered Breathable Breasts Full Cup Lace No Steel Ring Underwear Lenceria.Main fabric composition: Polyester fiber (polyester)\r\n\r\nSize: 34/75, 36/80, 38/85, 40/90, 42/95\r\n\r\nColor: Skin tone, black, milky gray, bean paste, bright\r\n\r\nred, brownish red\r\n\r\nCup type: 3/4 cup\r\n\r\nType of mold cup: Thin mold cup\r\n\r\nBuckle type: Rear three row buckle\r\n\r\nShoulder strap type: Fixed shoulder strap\r\n\r\nFunction: gathering, breathable, anti glare, adjustable', NULL, 1, 0, NULL, 1, '2025-10-30 09:33:08', '2025-10-30 09:33:08');

-- --------------------------------------------------------

--
-- Table structure for table `productsizes`
--

CREATE TABLE `productsizes` (
  `id` int(10) UNSIGNED NOT NULL,
  `product_id` int(11) NOT NULL,
  `size_id` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `productsizes`
--

INSERT INTO `productsizes` (`id`, `product_id`, `size_id`, `created_at`, `updated_at`) VALUES
(1, 1, 12, '2024-02-05 09:40:29', '2024-02-05 09:40:29'),
(2, 1, 13, '2024-02-05 09:40:29', '2024-02-05 09:40:29'),
(4, 1, 15, '2024-02-05 09:40:29', '2024-02-05 09:40:29'),
(5, 35, 7, '2024-02-05 09:54:29', '2024-02-05 09:54:29'),
(6, 35, 8, '2024-02-05 09:54:29', '2024-02-05 09:54:29'),
(7, 35, 9, '2024-02-05 09:54:29', '2024-02-05 09:54:29'),
(8, 28, 6, '2024-02-05 14:06:19', '2024-02-05 14:06:19'),
(9, 28, 7, '2024-02-05 14:06:19', '2024-02-05 14:06:19'),
(10, 28, 8, '2024-02-05 14:06:19', '2024-02-05 14:06:19'),
(11, 28, 9, '2024-02-05 14:06:19', '2024-02-05 14:06:19'),
(12, 2, 6, '2024-02-05 14:07:27', '2024-02-05 14:07:27'),
(13, 2, 7, '2024-02-05 14:07:27', '2024-02-05 14:07:27'),
(14, 2, 8, '2024-02-05 14:07:27', '2024-02-05 14:07:27'),
(15, 131, 6, '2024-03-13 00:28:08', '2024-03-13 00:28:08'),
(16, 131, 7, '2024-03-13 00:28:08', '2024-03-13 00:28:08'),
(17, 131, 8, '2024-03-13 00:28:08', '2024-03-13 00:28:08'),
(18, 131, 9, '2024-03-13 00:28:08', '2024-03-13 00:28:08'),
(19, 131, 10, '2024-03-13 00:28:08', '2024-03-13 00:28:08'),
(20, 117, 6, '2024-07-03 01:33:09', '2024-07-03 01:33:09'),
(21, 117, 7, '2024-07-03 01:33:09', '2024-07-03 01:33:09'),
(22, 117, 8, '2024-07-03 01:33:09', '2024-07-03 01:33:09'),
(23, 117, 9, '2024-07-03 01:33:09', '2024-07-03 01:33:09'),
(24, 1, 10, '2024-07-06 15:29:32', '2024-07-06 15:29:32'),
(25, 132, 7, '2024-07-06 17:39:48', '2024-07-06 17:39:48'),
(26, 132, 8, '2024-07-06 17:39:48', '2024-07-06 17:39:48'),
(28, 138, 15, '2025-09-05 10:42:30', '2025-09-05 10:42:30'),
(34, 138, 16, '2025-09-09 06:11:10', '2025-09-09 06:11:10'),
(35, 138, 17, '2025-09-09 06:11:10', '2025-09-09 06:11:10'),
(36, 138, 18, '2025-09-09 06:11:10', '2025-09-09 06:11:10'),
(37, 138, 19, '2025-09-09 06:11:10', '2025-09-09 06:11:10'),
(38, 138, 20, '2025-09-09 06:11:10', '2025-09-09 06:11:10'),
(39, 138, 21, '2025-09-09 06:11:10', '2025-09-09 06:11:10'),
(46, 139, 7, '2025-10-29 15:01:04', '2025-10-29 15:01:04'),
(47, 140, 16, '2025-10-29 15:23:13', '2025-10-29 15:23:13'),
(48, 140, 17, '2025-10-29 15:23:13', '2025-10-29 15:23:13'),
(49, 140, 18, '2025-10-29 15:23:13', '2025-10-29 15:23:13'),
(50, 140, 19, '2025-10-29 15:23:13', '2025-10-29 15:23:13'),
(51, 140, 20, '2025-10-29 15:23:13', '2025-10-29 15:23:13'),
(52, 140, 21, '2025-10-29 15:23:13', '2025-10-29 15:23:13'),
(53, 141, 15, '2025-10-30 09:33:08', '2025-10-30 09:33:08'),
(54, 141, 16, '2025-10-30 09:33:08', '2025-10-30 09:33:08'),
(55, 141, 17, '2025-10-30 09:33:08', '2025-10-30 09:33:08'),
(56, 141, 18, '2025-10-30 09:33:08', '2025-10-30 09:33:08'),
(57, 141, 19, '2025-10-30 09:33:08', '2025-10-30 09:33:08'),
(58, 141, 20, '2025-10-30 09:33:08', '2025-10-30 09:33:08'),
(59, 141, 21, '2025-10-30 09:33:08', '2025-10-30 09:33:08');

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(55) NOT NULL,
  `ratting` varchar(4) NOT NULL,
  `review` text NOT NULL,
  `product_id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `status` varchar(55) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `reviews`
--

INSERT INTO `reviews` (`id`, `name`, `email`, `ratting`, `review`, `product_id`, `customer_id`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Omor Faruk', 'N / A', '5', 'Nice product,,,', 75, 13, 'pending', '2024-02-05 08:49:50', '2024-07-06 15:31:14'),
(2, 'Samiul Alom', 'N / A', '5', 'nice product', 123, 11, 'pending', '2024-02-10 08:00:20', '2024-02-10 08:00:20'),
(3, 'Samiul Alom', 'N / A', '5', 'nice product', 99, 11, 'pending', '2024-02-10 09:33:38', '2024-02-10 09:33:38'),
(4, 'MD. ASLAM UDDIN', 'N / A', '5', 'yjgh', 13, 37, 'pending', '2024-07-06 14:39:58', '2024-07-06 14:39:58'),
(5, 'aa', 'N / A', '5', 'good', 40, 40, 'pending', '2024-07-06 16:29:09', '2024-07-06 16:29:09'),
(6, 'aa', 'N / A', '3', 'sdfsf', 40, 40, 'pending', '2024-07-06 16:29:33', '2024-07-06 16:29:33'),
(7, 'aa', 'N / A', '5', 'mmmm', 40, 40, 'pending', '2024-07-06 16:29:48', '2024-07-06 16:29:48'),
(8, 'Sipu', 'N / A', '5', 'Premium quality', 72, 64, 'pending', '2025-09-05 08:31:25', '2025-09-05 08:31:25');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'web', '2023-01-11 06:33:09', '2023-01-11 06:33:09'),
(3, 'Editor', 'web', '2023-01-19 06:41:33', '2023-01-19 06:41:33'),
(4, 'Salesman', 'web', '2023-01-19 06:42:28', '2023-01-19 06:42:28');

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
(2, 1),
(3, 1),
(4, 1),
(5, 1),
(5, 4),
(6, 1),
(6, 4),
(7, 1),
(7, 3),
(7, 4),
(8, 1),
(8, 4),
(9, 1),
(10, 1),
(11, 1),
(12, 1),
(13, 1),
(14, 1),
(15, 1),
(16, 1),
(17, 1),
(18, 1),
(19, 1),
(20, 1),
(21, 1),
(22, 1),
(23, 1),
(24, 1),
(25, 1),
(26, 1),
(27, 1),
(28, 1),
(29, 1),
(30, 1),
(31, 1),
(32, 1),
(33, 1),
(34, 1),
(35, 1),
(36, 1),
(37, 1),
(38, 1),
(39, 1),
(40, 1),
(41, 1),
(42, 1),
(43, 1),
(44, 1),
(49, 1),
(50, 1),
(51, 1),
(52, 1),
(53, 1),
(54, 1),
(55, 1),
(56, 1),
(69, 1),
(70, 1),
(71, 1),
(72, 1),
(73, 1),
(74, 1),
(75, 1),
(76, 1);

-- --------------------------------------------------------

--
-- Table structure for table `shippings`
--

CREATE TABLE `shippings` (
  `id` int(10) UNSIGNED NOT NULL,
  `order_id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `name` varchar(155) NOT NULL,
  `phone` varchar(55) NOT NULL,
  `address` varchar(256) DEFAULT NULL,
  `area` varchar(256) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `shippings`
--

INSERT INTO `shippings` (`id`, `order_id`, `customer_id`, `name`, `phone`, `address`, `area`, `created_at`, `updated_at`) VALUES
(112, 112, 54, 'MD SHAH ALAM', '01710013170', '5/F, Girish Chakraborty Road, Mymensingh - 2200', 'ঢাকার বাহিরে  ১২০ টাকা ', '2025-09-09 09:36:32', '2025-09-09 09:36:32'),
(113, 113, 64, 'Medjool Premium Dates', '01616066699', 'মুন্সিগঞ্জ', 'ঢাকার ভিতরে ৭০ টাকা', '2025-09-11 03:17:59', '2025-09-11 03:17:59'),
(114, 114, 67, 'Marjana', '01972906629', 'Cumilla sadar', 'ঢাকার বাহিরে  ১২০ টাকা ', '2025-11-01 05:16:12', '2025-11-01 05:16:12');

-- --------------------------------------------------------

--
-- Table structure for table `shipping_charges`
--

CREATE TABLE `shipping_charges` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `amount` int(11) NOT NULL,
  `status` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `shipping_charges`
--

INSERT INTO `shipping_charges` (`id`, `name`, `amount`, `status`, `created_at`, `updated_at`) VALUES
(1, 'ঢাকার ভিতরে ৭০ টাকা', 70, '1', '2023-08-04 10:34:54', '2025-09-04 13:31:30'),
(2, 'ঢাকার বাহিরে  ১২০ টাকা ', 120, '1', '2023-08-04 10:35:57', '2023-10-27 10:50:28');

-- --------------------------------------------------------

--
-- Table structure for table `sizes`
--

CREATE TABLE `sizes` (
  `id` int(10) UNSIGNED NOT NULL,
  `sizeName` varchar(255) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sizes`
--

INSERT INTO `sizes` (`id`, `sizeName`, `status`, `created_at`, `updated_at`) VALUES
(14, '32', '1', '2024-02-05 09:39:34', '2024-02-05 09:39:34'),
(15, '34', '1', '2024-02-05 09:39:39', '2024-02-05 09:39:39'),
(16, '36', '1', '2025-09-06 16:09:18', '2025-09-06 16:09:18'),
(17, '38', '1', '2025-09-06 16:09:26', '2025-09-06 16:09:26'),
(18, '40', '1', '2025-09-06 16:09:33', '2025-09-06 16:09:33'),
(19, '42', '1', '2025-09-06 16:09:42', '2025-09-06 16:09:42'),
(20, '44', '1', '2025-09-06 16:09:51', '2025-09-06 16:09:51'),
(21, '46', '1', '2025-09-06 16:09:59', '2025-09-06 16:09:59');

-- --------------------------------------------------------

--
-- Table structure for table `sms_gateways`
--

CREATE TABLE `sms_gateways` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `url` varchar(99) DEFAULT NULL,
  `api_key` varchar(155) DEFAULT NULL,
  `serderid` varchar(155) DEFAULT NULL,
  `order` varchar(11) DEFAULT NULL,
  `forget_pass` varchar(11) DEFAULT NULL,
  `password_g` varchar(11) DEFAULT NULL,
  `status` varchar(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sms_gateways`
--

INSERT INTO `sms_gateways` (`id`, `url`, `api_key`, `serderid`, `order`, `forget_pass`, `password_g`, `status`, `created_at`, `updated_at`) VALUES
(1, 'https://msg.elitbuzz-bd.com/smsapi', 'C200954268c815e6ac0765.04463687', '8809601012812', '1', '1', '1', '1', '2024-02-06 11:29:46', '2025-10-12 11:20:43');

-- --------------------------------------------------------

--
-- Table structure for table `social_media`
--

CREATE TABLE `social_media` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `icon` varchar(255) NOT NULL,
  `link` varchar(155) NOT NULL,
  `color` varchar(20) DEFAULT NULL,
  `status` tinyint(4) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `social_media`
--

INSERT INTO `social_media` (`id`, `title`, `icon`, `link`, `color`, `status`, `created_at`, `updated_at`) VALUES
(2, 'Facebook', 'fab fa-facebook-f', 'https://www.facebook.com/mauunBD', '#f78345', 1, '2023-02-12 11:32:20', '2024-08-15 06:54:20'),
(3, 'Official Mail', 'fab fa-google', 'signaturedigital.ltd@gmail.com', '#c53302', 1, '2023-02-14 03:29:41', '2024-08-15 06:50:22');

-- --------------------------------------------------------

--
-- Table structure for table `subcategories`
--

CREATE TABLE `subcategories` (
  `id` int(10) UNSIGNED NOT NULL,
  `subcategoryName` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `category_id` int(11) NOT NULL,
  `image` text DEFAULT NULL,
  `meta_title` varchar(191) DEFAULT NULL,
  `meta_description` longtext DEFAULT NULL,
  `status` tinyint(4) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `subcategories`
--

INSERT INTO `subcategories` (`id`, `subcategoryName`, `slug`, `category_id`, `image`, `meta_title`, `meta_description`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Pants', 'pants', 1, NULL, 'Pants', '<p>Pants<br></p>', 1, '2024-02-03 09:05:26', '2024-07-06 15:25:25'),
(2, 'Punjabi', 'punjabi', 1, NULL, 'Punjabi', '<p>Punjabi<br></p>', 1, '2024-02-03 09:06:54', '2024-02-03 09:06:54'),
(3, 'T-Shirts', 't-shirts', 1, NULL, 'T-Shirts', '<p>T-Shirts<br></p>', 1, '2024-02-03 09:07:28', '2024-02-03 09:07:28'),
(4, 'Shirt', 'shirt', 1, NULL, 'Shirt', '<p>Shirt<br></p>', 1, '2024-02-03 09:07:53', '2024-02-03 09:07:53'),
(5, 'Polo Shirts', 'polo-shirts', 1, NULL, 'Polo Shirts', '<p>Polo Shirts<br></p>', 1, '2024-02-03 09:08:23', '2024-02-03 09:08:23'),
(6, 'Watches', 'watches', 1, NULL, 'Watches', '<p>Watches<br></p>', 1, '2024-02-03 09:08:48', '2024-02-03 09:08:48'),
(7, 'Shoes & Sandals', 'shoes-&-sandals', 1, NULL, 'Shoes & Sandals', '<p>Shoes &amp;\nSandals<br></p>', 1, '2024-02-03 09:09:18', '2024-02-03 09:09:18'),
(8, 'Blazer', 'blazer', 1, NULL, 'Blazer', '<p>Blazer<br></p>', 1, '2024-02-03 09:09:39', '2024-02-03 09:09:39'),
(9, 'Sharee', 'sharee', 2, NULL, 'Sharee', '<p>Sharee<br></p>', 1, '2024-02-03 09:11:05', '2024-02-03 09:11:05'),
(10, 'Salwar Kameez', 'salwar-kameez', 2, NULL, 'Salwar Kameez', '<p>Salwar Kameez<br></p>', 1, '2024-02-03 09:11:28', '2024-02-03 09:11:28'),
(11, 'Kurti', 'kurti', 2, NULL, 'Kurti', '<p>Kurti<br></p>', 1, '2024-02-03 09:11:52', '2024-02-03 09:11:52'),
(12, 'Watch', 'watch', 2, NULL, 'Watch', '<p>Watch<br></p>', 1, '2024-02-03 09:13:10', '2024-02-03 09:13:10'),
(13, 'Bags & Purse', 'bags-&-purse', 2, NULL, 'Bags & Purse', '<p>Bags &amp;\nPurse<br></p>', 1, '2024-02-03 09:13:49', '2024-02-03 09:13:49'),
(14, 'Home Appliance', 'home-appliance', 3, NULL, 'Home Appliance', '<p>Home Appliance<br></p>', 1, '2024-02-03 09:16:13', '2024-02-03 09:16:13'),
(15, 'Furniture', 'furniture', 3, NULL, 'Furniture', '<p>Furniture<br></p>', 1, '2024-02-03 09:16:58', '2024-02-03 09:16:58'),
(16, 'Tools & Machinery', 'tools-&-machinery', 3, NULL, 'Tools & Machinery', '<p>Tools &amp;\nMachinery<br></p>', 1, '2024-02-03 09:17:35', '2024-02-03 09:17:35'),
(17, 'Toilet Accessories', 'toilet-accessories', 3, NULL, 'Toilet Accessories', '<p>Toilet Accessories<br></p>', 1, '2024-02-03 09:17:58', '2024-02-03 09:17:58'),
(18, 'Daily Needs', 'daily-needs', 3, NULL, 'Daily Needs', '<p>Daily Needs<br></p>', 1, '2024-02-03 09:18:28', '2024-02-03 09:18:28'),
(19, 'Fan', 'fan', 3, NULL, 'Fan', '<p>Fan<br></p>', 1, '2024-02-03 09:19:02', '2024-02-03 09:19:02'),
(20, 'Crockeries', 'crockeries', 4, NULL, 'Crockeries', '<p>Crockeries<br></p>', 1, '2024-02-03 09:20:15', '2024-02-03 09:20:15'),
(21, 'Knife', 'knife', 4, NULL, 'Knife', '<p>Knife<br></p>', 1, '2024-02-03 09:20:58', '2024-02-03 09:20:58'),
(22, 'Roti/ Noodles', 'roti/-noodles', 4, NULL, 'Roti/ Noodles', '<p>Roti/ Noodles<br></p>', 1, '2024-02-03 09:21:16', '2024-02-03 09:22:10'),
(23, 'Oven', 'oven', 4, NULL, 'Oven', '<p>Oven<br></p>', 1, '2024-02-03 09:22:57', '2024-02-03 09:24:05'),
(24, 'Pressure Cooker', 'pressure-cooker', 4, NULL, 'Pressure Cooker', '<p>Pressure Cooke<br></p>', 1, '2024-02-03 09:24:20', '2024-02-03 09:24:20'),
(25, 'Rice Cooker', 'rice-cooker', 4, NULL, 'Rice Cooker', '<p>Rice Cooker<br></p>', 1, '2024-02-03 09:24:54', '2024-02-03 09:24:54'),
(26, 'Cookware-Set', 'cookware-set', 4, NULL, 'Cookware-Set', '<p>Cookware-Set<br></p>', 1, '2024-02-03 09:25:19', '2024-02-03 09:26:16'),
(27, 'Barbecue Grill', 'barbecue-grill', 4, NULL, 'Barbecue Grill', '<p>Barbecue Grill<br></p>', 1, '2024-02-03 09:26:37', '2024-02-03 09:26:37'),
(28, 'MultiCooker', 'multicooker', 4, NULL, 'MultiCooker', '<p>MultiCooker<br></p>', 1, '2024-02-03 09:27:59', '2024-02-03 09:27:59'),
(29, 'Mixer & Grinder', 'mixer-&-grinder', 4, NULL, 'Mixer & Grinder', '<p>Mixer &amp;\nGrinder<br></p>', 1, '2024-02-03 09:28:43', '2024-02-03 09:28:43'),
(30, 'Frying Pan', 'frying-pan', 4, NULL, 'Frying Pan', '<p>Frying Pan<br></p>', 1, '2024-02-03 09:29:09', '2024-02-03 09:29:09'),
(31, 'Knife Sharpner', 'knife-sharpner', 4, NULL, 'Knife Sharpner', '<p>Knife Sharpner<br></p>', 1, '2024-02-03 09:29:42', '2024-02-03 09:29:42'),
(32, 'Mouse', 'mouse', 5, NULL, 'Mouse', '<p>Mouse<br></p>', 1, '2024-02-03 09:33:31', '2024-02-03 09:33:31'),
(33, 'KeyBoard', 'keyboard', 5, NULL, 'KeyBoard', '<p>KeyBoard<br></p>', 1, '2024-02-03 09:34:35', '2024-02-03 09:34:35'),
(34, 'Monitor', 'monitor', 5, NULL, 'Monitor', '<p>Monitor<br></p>', 1, '2024-02-03 09:35:05', '2024-02-03 09:35:05'),
(35, 'Speaker/ Microphone', 'speaker/-microphone', 5, NULL, 'Speaker/ Microphone', '<p>Speaker/ Microphone<br></p>', 1, '2024-02-03 09:35:39', '2024-02-03 09:35:39'),
(36, 'HeadPhone', 'headphone', 5, NULL, 'HeadPhone', '<p>HeadPhone<br></p>', 1, '2024-02-03 09:36:08', '2024-02-03 09:36:08'),
(37, 'Web Cam', 'web-cam', 5, NULL, 'Web Cam', '<p>Web Cam<br></p>', 1, '2024-02-03 09:36:51', '2024-02-03 09:36:51'),
(38, 'Network Accessories', 'network-accessories', 5, NULL, 'Network Accessories', '<p>Network Accessories<br></p>', 1, '2024-02-03 09:37:21', '2024-02-03 09:37:21'),
(39, 'Tab', 'tab', 6, NULL, 'Tab', '<p>Tab<br></p>', 1, '2024-02-03 09:38:26', '2024-02-03 09:38:26'),
(40, 'Security Gadgets', 'security-gadgets', 6, NULL, 'Security Gadgets', '<p>Security Gadgets<br></p>', 1, '2024-02-03 09:38:42', '2024-02-03 09:38:42'),
(41, 'Television', 'television', 6, NULL, 'Television', '<p>Television<br></p>', 1, '2024-02-03 09:39:08', '2024-07-06 15:25:18'),
(42, 'Laptop', 'laptop', 6, NULL, 'Laptop', '<p>Laptop<br></p>', 1, '2024-02-03 09:39:36', '2024-02-03 09:39:36'),
(43, 'Camera', 'camera', 6, NULL, 'Camera', '<p>Camera<br></p>', 1, '2024-02-03 09:39:59', '2024-02-03 09:39:59'),
(44, 'Smart Watch', 'smart-watch', 6, NULL, 'Smart Watch', '<p>Smart Watch<br></p>', 1, '2024-02-03 09:40:22', '2024-02-03 09:40:22'),
(45, 'Game Console', 'game-console', 6, NULL, 'Game Console', '<p>Game Console<br></p>', 1, '2024-02-03 09:41:17', '2024-02-03 09:41:17'),
(46, 'Voice Recorder', 'voice-recorder', 6, NULL, 'Voice Recorder', '<p>Voice Recorder<br></p>', 1, '2024-02-03 09:41:52', '2024-02-03 09:41:52'),
(47, 'Android TV Box', 'android-tv-box', 6, NULL, 'Android TV Box', '<p>Android TV Box<br></p>', 1, '2024-02-03 09:42:16', '2024-02-03 09:42:16'),
(48, 'Bed-Sheet & Cover', 'bed-sheet-&-cover', 7, NULL, 'Bed-Sheet & Cover', '<p>Bed-Sheet &amp;\nCover<br></p>', 1, '2024-02-03 09:42:59', '2024-02-03 09:42:59'),
(49, 'Furniture', 'furniture', 7, NULL, 'Furniture', '<p>Furniture<br></p>', 1, '2024-02-03 09:43:23', '2024-02-03 09:43:23'),
(50, 'Pillow & Cushion', 'pillow-&-cushion', 7, NULL, 'Pillow & Cushion', '<p>Pillow &amp;\nCushion<br></p>', 1, '2024-02-03 09:43:59', '2024-02-03 09:43:59'),
(51, 'Curtain', 'curtain', 7, NULL, 'Curtain', '<p>Curtain<br></p>', 1, '2024-02-03 09:44:48', '2024-02-03 09:44:48'),
(52, 'Photo Frame', 'photo-frame', 7, NULL, 'Photo Frame', '<p>Photo Frame<br></p>', 1, '2024-02-03 09:45:22', '2024-02-03 09:45:22'),
(53, 'Show-Piece', 'show-piece', 7, NULL, 'Show-Piece', '<p>Show-Piece<br></p>', 1, '2024-02-03 09:45:51', '2024-02-03 09:45:51'),
(54, 'Nokshi Kantha', 'nokshi-kantha', 7, NULL, 'Nokshi Kantha', '<p>Nokshi Kantha<br></p>', 1, '2024-02-03 09:46:17', '2024-02-03 09:46:17'),
(55, 'Cream & Lotion', 'cream-&-lotion', 8, NULL, 'Cream & Lotion', '<p>Cream &amp;\nLotion<br></p>', 1, '2024-02-03 09:46:58', '2024-02-03 09:46:58'),
(56, 'Face Wash', 'face-wash', 8, NULL, 'Face Wash', '<p>Face Wash<br></p>', 1, '2024-02-03 09:47:31', '2024-02-03 09:47:31'),
(57, 'Face Peeling Mask', 'face-peeling-mask', 8, NULL, 'Face Peeling Mask', '<p>Face Peeling Mask<br></p>', 1, '2024-02-03 09:48:09', '2024-02-03 09:48:09'),
(58, 'Soap & Body Wash', 'soap-&-body-wash', 8, NULL, 'Soap & Body Wash', '<p>Soap &amp;\nBody Wash<br></p>', 1, '2024-02-03 09:48:47', '2024-02-03 09:48:47'),
(59, 'Shampo', 'shampo', 8, NULL, 'Shampo', '<p>Shampo<br></p>', 1, '2024-02-03 09:49:20', '2024-02-03 09:49:20'),
(60, 'Inner Ware', 'inner-ware', 2, NULL, NULL, NULL, 1, '2025-09-05 10:36:19', '2025-09-05 10:36:19');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `image` varchar(255) NOT NULL,
  `status` tinyint(4) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `image`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'admin@gmail.com', NULL, '$2a$04$RT7dZqFUF.jLrZ4WqQ48O.Qb8LBawbKbpolGLw4n8V5oMtQQjVmua', 'DwUhTVvZqOKyCuj3MZHxQLwAnzi4IY7JDDExWxS2bZdpTGH9Qit10C3LmhAb', 'public/uploads/users/1707537558-faveicon.webp', 1, '2023-01-11 06:33:08', '2024-02-10 03:59:18'),
(8, 'Md sabbir', 'visionprobd5@gmail.com', NULL, '$2y$10$S.zz4AXuG.TiFgfChtKRT.o/XF6U1AF40Em.mMFzp8W7Gv9DjBwZS', 'CFbryx77dGsgEOlFllYfIVJG0iUNuWmQdRphqEH6sCPQNqVBzyqHqp02cFxq', 'public/uploads/users/1761106495-e4340217-f1f9-4d16-8141-e3b7a0b5ca79.webp', 1, '2025-10-22 04:14:55', '2025-10-22 04:14:55');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `banners`
--
ALTER TABLE `banners`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `banner_categories`
--
ALTER TABLE `banner_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `campaigns`
--
ALTER TABLE `campaigns`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `campaign_reviews`
--
ALTER TABLE `campaign_reviews`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `childcategories`
--
ALTER TABLE `childcategories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `colors`
--
ALTER TABLE `colors`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `courierapis`
--
ALTER TABLE `courierapis`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `create_pages`
--
ALTER TABLE `create_pages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `districts`
--
ALTER TABLE `districts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ecom_pixels`
--
ALTER TABLE `ecom_pixels`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `general_settings`
--
ALTER TABLE `general_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `google_tag_managers`
--
ALTER TABLE `google_tag_managers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ip_blocks`
--
ALTER TABLE `ip_blocks`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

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
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `order_details`
--
ALTER TABLE `order_details`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `order_statuses`
--
ALTER TABLE `order_statuses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `payment_gateways`
--
ALTER TABLE `payment_gateways`
  ADD PRIMARY KEY (`id`);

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
-- Indexes for table `productcolors`
--
ALTER TABLE `productcolors`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `productimages`
--
ALTER TABLE `productimages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `productsizes`
--
ALTER TABLE `productsizes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Indexes for table `shippings`
--
ALTER TABLE `shippings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `shipping_charges`
--
ALTER TABLE `shipping_charges`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sizes`
--
ALTER TABLE `sizes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sms_gateways`
--
ALTER TABLE `sms_gateways`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `social_media`
--
ALTER TABLE `social_media`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `subcategories`
--
ALTER TABLE `subcategories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `banners`
--
ALTER TABLE `banners`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `banner_categories`
--
ALTER TABLE `banner_categories`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `brands`
--
ALTER TABLE `brands`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `campaigns`
--
ALTER TABLE `campaigns`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `campaign_reviews`
--
ALTER TABLE `campaign_reviews`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `childcategories`
--
ALTER TABLE `childcategories`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=152;

--
-- AUTO_INCREMENT for table `colors`
--
ALTER TABLE `colors`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=74;

--
-- AUTO_INCREMENT for table `courierapis`
--
ALTER TABLE `courierapis`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `create_pages`
--
ALTER TABLE `create_pages`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=68;

--
-- AUTO_INCREMENT for table `general_settings`
--
ALTER TABLE `general_settings`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `google_tag_managers`
--
ALTER TABLE `google_tag_managers`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=81;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=115;

--
-- AUTO_INCREMENT for table `order_details`
--
ALTER TABLE `order_details`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=122;

--
-- AUTO_INCREMENT for table `order_statuses`
--
ALTER TABLE `order_statuses`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=115;

--
-- AUTO_INCREMENT for table `payment_gateways`
--
ALTER TABLE `payment_gateways`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=77;

--
-- AUTO_INCREMENT for table `productcolors`
--
ALTER TABLE `productcolors`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `productimages`
--
ALTER TABLE `productimages`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=216;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=142;

--
-- AUTO_INCREMENT for table `productsizes`
--
ALTER TABLE `productsizes`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=60;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `shippings`
--
ALTER TABLE `shippings`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=115;

--
-- AUTO_INCREMENT for table `sizes`
--
ALTER TABLE `sizes`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `sms_gateways`
--
ALTER TABLE `sms_gateways`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `subcategories`
--
ALTER TABLE `subcategories`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
