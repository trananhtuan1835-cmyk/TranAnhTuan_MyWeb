-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th12 30, 2026 lúc 09:08 AM
-- Phiên bản máy phục vụ: 10.11.16-MariaDB
-- Phiên bản PHP: 8.3.36

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `myshop`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `brands`
--

CREATE TABLE `brands` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `slug` varchar(150) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `brands`
--

INSERT INTO `brands` (`id`, `name`, `slug`, `description`, `image`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Apple', 'apple', 'Thương hiệu công nghệ đến từ Mỹ', 'brands/apple.png', 1, '2026-12-30 15:02:10', '2026-12-30 15:02:10'),
(2, 'Samsung', 'samsung', 'Tập đoàn điện tử Hàn Quốc', 'brands/samsung.png', 1, '2026-12-30 15:02:10', '2026-12-30 15:02:10'),
(3, 'Sony', 'sony', 'Thương hiệu âm thanh và điện tử Nhật Bản', 'brands/sony.png', 1, '2026-12-30 15:02:10', '2026-12-30 15:02:10'),
(4, 'ASUS', 'asus', 'Laptop gaming, ultrabook và linh kiện Đài Loan', 'brands/asus.png', 1, '2026-12-30 15:02:10', '2026-12-30 15:02:10'),
(5, 'Xiaomi', 'xiaomi', 'Thiết bị công nghệ hiệu năng cao từ Trung Quốc', 'brands/xiaomi.png', 1, '2026-12-30 15:02:10', '2026-12-30 15:02:10');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `slug` varchar(150) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`, `description`, `image`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Điện thoại', 'dien-thoai', 'Smartphone các dòng cao cấp đến phổ thông', NULL, 1, '2026-12-30 15:01:40', '2026-12-30 15:01:40'),
(2, 'Laptop', 'laptop', 'Máy tính xách tay văn phòng, gaming, đồ họa', NULL, 1, '2026-12-30 15:01:40', '2026-12-30 15:01:40'),
(3, 'Máy tính bảng', 'may-tinh-bang', 'Tablet phục vụ học tập, giải trí và công việc', NULL, 1, '2026-12-30 15:01:40', '2026-12-30 15:01:40'),
(4, 'Phụ kiện', 'phu-kien', 'Tai nghe, chuột, bàn phím, sạc dự phòng', NULL, 1, '2026-12-30 15:01:40', '2026-12-30 15:01:40'),
(5, 'Đồng hồ thông minh', 'dong-ho-thong-minh', 'Smartwatch theo dõi sức khỏe và thể thao', NULL, 1, '2026-12-30 15:01:40', '2026-12-30 15:01:40');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `brand_id` int(11) DEFAULT NULL,
  `sku` varchar(50) DEFAULT NULL,
  `name` varchar(200) NOT NULL,
  `slug` varchar(250) DEFAULT NULL,
  `price` decimal(12,2) NOT NULL DEFAULT 0.00,
  `sale_price` decimal(12,2) DEFAULT NULL,
  `quantity` int(11) NOT NULL DEFAULT 0,
  `image` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `is_featured` tinyint(4) NOT NULL DEFAULT 0,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `products`
--

INSERT INTO `products` (`id`, `category_id`, `brand_id`, `sku`, `name`, `slug`, `price`, `sale_price`, `quantity`, `image`, `description`, `is_featured`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 1, NULL, 'iPhone 16 Pro Max 256GB', 'iphone-16-pro-max-256gb', 32990000.00, NULL, 25, 'products/ip16pm.jpg', 'Chip A18 Pro, khung titan, màn hình 6.9 inch Super Retina XDR.', 0, 1, '2026-12-30 15:03:59', '2026-12-30 15:03:59'),
(2, 1, 1, NULL, 'iPhone 15 128GB', 'iphone-15-128gb', 19490000.00, NULL, 40, 'products/ip15.jpg', 'Dynamic Island, camera chính 48MP, cổng sạc USB-C.', 0, 1, '2026-12-30 15:03:59', '2026-12-30 15:03:59'),
(3, 1, 1, NULL, 'iPhone 16e 128GB', 'iphone-16e-128gb', 16990000.00, NULL, 35, 'products/ip16e.jpg', 'Thiết kế gọn nhẹ, hỗ trợ Apple Intelligence, pin bền bỉ.', 0, 1, '2026-12-30 15:03:59', '2026-12-30 15:03:59'),
(4, 1, 2, NULL, 'Samsung Galaxy S24 Ultra 256GB', 'samsung-galaxy-s24-ultra-256gb', 28990000.00, NULL, 30, 'products/s24u.jpg', 'Tích hợp Galaxy AI, bút S-Pen, khung titan, camera 200MP.', 0, 1, '2026-12-30 15:03:59', '2026-12-30 15:03:59'),
(5, 1, 2, NULL, 'Samsung Galaxy A55 5G 128GB', 'samsung-galaxy-a55-5g-128gb', 8990000.00, NULL, 50, 'products/a55.jpg', 'Màn hình Super AMOLED 120Hz, kháng nước IP67.', 0, 1, '2026-12-30 15:03:59', '2026-12-30 15:03:59'),
(6, 1, 5, NULL, 'Xiaomi 14 256GB', 'xiaomi-14-256gb', 19990000.00, NULL, 20, 'products/xm14.jpg', 'Ống kính Leica, chip Snapdragon 8 Gen 3, sạc nhanh 90W.', 0, 1, '2026-12-30 15:03:59', '2026-12-30 15:03:59'),
(7, 2, 1, NULL, 'MacBook Air M3 13 inch 16GB/256GB', 'macbook-air-m3-13-16gb-256gb', 26490000.00, NULL, 15, 'products/mba-m3.jpg', 'Chip Apple M3, mỏng nhẹ, thời lượng pin lên đến 18 giờ.', 0, 1, '2026-12-30 15:03:59', '2026-12-30 15:03:59'),
(8, 2, 1, NULL, 'MacBook Pro 14 M3 Pro 18GB/512GB', 'macbook-pro-14-m3-pro-512gb', 47990000.00, NULL, 10, 'products/mbp-m3p.jpg', 'Màn hình Liquid Retina XDR, tối ưu cho lập trình và dựng phim.', 0, 1, '2026-12-30 15:03:59', '2026-12-30 15:03:59'),
(9, 2, 4, NULL, 'ASUS ROG Zephyrus G14 OLED', 'asus-rog-zephyrus-g14-oled', 45990000.00, NULL, 8, 'products/rog-g14.jpg', 'Laptop gaming mỏng nhẹ, màn hình OLED 3K 120Hz, RTX 4060.', 0, 1, '2026-12-30 15:03:59', '2026-12-30 15:03:59'),
(10, 2, 4, NULL, 'ASUS Zenbook 14 OLED UX3405', 'asus-zenbook-14-oled-ux3405', 26990000.00, NULL, 18, 'products/zenbook14.jpg', 'Chip Intel Core Ultra 5, màn hình OLED sắc nét, nặng 1.2kg.', 0, 1, '2026-12-30 15:03:59', '2026-12-30 15:03:59'),
(11, 2, 4, NULL, 'ASUS TUF Gaming A15 FA507', 'asus-tuf-gaming-a15-fa507', 23990000.00, NULL, 16, 'products/tuf-a15.jpg', 'Tản nhiệt mạnh mẽ, màn hình 144Hz, phù hợp game thủ.', 0, 1, '2026-12-30 15:03:59', '2026-12-30 15:03:59'),
(12, 2, 2, NULL, 'Samsung Galaxy Book4 Pro 14', 'samsung-galaxy-book4-pro-14', 36990000.00, NULL, 12, 'products/book4-pro.jpg', 'Màn hình cảm ứng Dynamic AMOLED 2X, kết nối hệ sinh thái Galaxy.', 0, 1, '2026-12-30 15:03:59', '2026-12-30 15:03:59'),
(13, 3, 1, NULL, 'iPad Air M2 11 inch Wi-Fi 128GB', 'ipad-air-m2-11-wifi-128gb', 15990000.00, NULL, 22, 'products/ipad-air-m2.jpg', 'Hỗ trợ Apple Pencil Pro, hiệu năng vượt trội với chip M2.', 0, 1, '2026-12-30 15:03:59', '2026-12-30 15:03:59'),
(14, 3, 1, NULL, 'iPad Pro M4 11 inch Wi-Fi 256GB', 'ipad-pro-m4-11-wifi-256gb', 28490000.00, NULL, 9, 'products/ipad-pro-m4.jpg', 'Màn hình Ultra Retina XDR tandem OLED siêu mỏng.', 0, 1, '2026-12-30 15:03:59', '2026-12-30 15:03:59'),
(15, 3, 1, NULL, 'iPad 10th Gen Wi-Fi 64GB', 'ipad-10-wifi-64gb', 8990000.00, NULL, 34, 'products/ipad-10.jpg', 'Màn hình Liquid Retina 10.9 inch, cổng USB-C tiện lợi.', 0, 1, '2026-12-30 15:03:59', '2026-12-30 15:03:59'),
(16, 3, 2, NULL, 'Samsung Galaxy Tab S9 FE Wi-Fi 128GB', 'samsung-galaxy-tab-s9-fe-128gb', 8490000.00, NULL, 28, 'products/tab-s9-fe.jpg', 'Kèm bút S-Pen, kháng nước IP68, màn hình 90Hz.', 0, 1, '2026-12-30 15:03:59', '2026-12-30 15:03:59'),
(17, 3, 2, NULL, 'Samsung Galaxy Tab S9 Ultra 256GB', 'samsung-galaxy-tab-s9-ultra-256gb', 25990000.00, NULL, 11, 'products/tab-s9-ultra.jpg', 'Màn hình lớn 14.6 inch Dynamic AMOLED 2X, đa nhiệm mạnh.', 0, 1, '2026-12-30 15:03:59', '2026-12-30 15:03:59'),
(18, 3, 5, NULL, 'Xiaomi Pad 6 8GB/256GB', 'xiaomi-pad-6-8gb-256gb', 8290000.00, NULL, 35, 'products/pad-6.jpg', 'Màn hình 2.8K 144Hz, 4 loa Dolby Atmos, Snapdragon 870.', 0, 1, '2026-12-30 15:03:59', '2026-12-30 15:03:59'),
(19, 4, 3, NULL, 'Tai nghe Sony WH-1000XM5', 'tai-nghe-sony-wh-1000xm5', 7290000.00, NULL, 20, 'products/xm5.jpg', 'Chống ồn chủ động đỉnh cao, thời lượng pin 30 giờ.', 0, 1, '2026-12-30 15:03:59', '2026-12-30 15:03:59'),
(20, 4, 3, NULL, 'Tai nghe Sony WF-1000XM5', 'tai-nghe-sony-wf-1000xm5', 6290000.00, NULL, 27, 'products/wf-xm5.jpg', 'Tai nghe true wireless chống ồn, hỗ trợ Hi-Res Audio Wireless.', 0, 1, '2026-12-30 15:03:59', '2026-12-30 15:03:59'),
(21, 4, 3, NULL, 'Loa di động Sony ULT Field 1', 'loa-sony-ult-field-1', 2990000.00, NULL, 19, 'products/ult-field-1.jpg', 'Âm trầm mạnh mẽ, chuẩn kháng nước bụi IP67.', 0, 1, '2026-12-30 15:03:59', '2026-12-30 15:03:59'),
(22, 4, 1, NULL, 'Tai nghe Apple AirPods Pro 2 USB-C', 'apple-airpods-pro-2-usb-c', 5690000.00, NULL, 45, 'products/airpods-pro-2.jpg', 'Chống ồn chủ động thế hệ mới, âm thanh không gian.', 0, 1, '2026-12-30 15:03:59', '2026-12-30 15:03:59'),
(23, 4, 4, NULL, 'Chuột không dây ASUS ROG Harpe Ace', 'asus-rog-harpe-ace', 2490000.00, NULL, 30, 'products/harpe-ace.jpg', 'Trọng lượng 54g, cảm biến quang học 36.000 DPI.', 0, 1, '2026-12-30 15:03:59', '2026-12-30 15:03:59'),
(24, 4, 5, NULL, 'Sạc dự phòng Xiaomi 20000mAh 50W', 'sac-du-phong-xiaomi-20000mah-50w', 990000.00, NULL, 60, 'products/pb-20k-50w.jpg', 'Sạc nhanh cho cả điện thoại và laptop qua cổng Type-C.', 0, 1, '2026-12-30 15:03:59', '2026-12-30 15:03:59'),
(25, 5, 1, NULL, 'Apple Watch Series 10 GPS 42mm', 'apple-watch-series-10-gps-42mm', 10490000.00, NULL, 18, 'products/aws10-42.jpg', 'Thiết kế mỏng hơn, màn hình OLED góc rộng, theo dõi giấc ngủ.', 0, 1, '2026-12-30 15:03:59', '2026-12-30 15:03:59'),
(26, 5, 1, NULL, 'Apple Watch Ultra 2 GPS + Cellular 49mm', 'apple-watch-ultra-2-49mm', 21490000.00, NULL, 7, 'products/awu2.jpg', 'Vỏ titan 49mm, GPS tần số kép, pin tối đa 72 giờ.', 0, 1, '2026-12-30 15:03:59', '2026-12-30 15:03:59'),
(27, 5, 2, NULL, 'Samsung Galaxy Watch 7 40mm', 'samsung-galaxy-watch-7-40mm', 6990000.00, NULL, 25, 'products/gw7-40.jpg', 'Chip Exynos W1000 3nm, định vị GPS băng tần kép.', 0, 1, '2026-12-30 15:03:59', '2026-12-30 15:03:59'),
(28, 5, 2, NULL, 'Samsung Galaxy Watch Ultra 47mm', 'samsung-galaxy-watch-ultra-47mm', 15990000.00, NULL, 14, 'products/gw-ultra.jpg', 'Khung titan cấp độ hàng không, chống nước 10ATM.', 0, 1, '2026-12-30 15:03:59', '2026-12-30 15:03:59'),
(29, 5, 5, NULL, 'Xiaomi Watch S3', 'xiaomi-watch-s3', 3190000.00, NULL, 32, 'products/watch-s3.jpg', 'Viền bezel tháo rời, pin lên đến 15 ngày.', 0, 1, '2026-12-30 15:03:59', '2026-12-30 15:03:59'),
(30, 5, 5, NULL, 'Xiaomi Smart Band 9 Pro', 'xiaomi-smart-band-9-pro', 1690000.00, NULL, 55, 'products/band-9-pro.jpg', 'Màn hình AMOLED viền mỏng, tích hợp GPS độc lập.', 0, 1, '2026-12-30 15:03:59', '2026-12-30 15:03:59');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `fullname` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `role` varchar(20) NOT NULL DEFAULT 'customer',
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `users`
--
INSERT INTO `users` (`id`, `fullname`, `username`, `email`, `password_hash`, `phone`, `address`, `avatar`, `role`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Trần Anh Tuấn', 'TranAnhTuan', 'trananhtuan1835@gmail.com','$2y$10$RxAhD09U8GIGurFjQPkv6.VGI/kk.5eOVW5uwhu7/ZC9dzw9lqwhi
', '0348877276', 'Quảng Ngãi', '../assets/images/avatar/avt1.jpg', 'admin', 1, '2026-12-30 15:04:59', '2026-12-30 15:04:59'),
(2, 'Hồ ngọc Hương Nhi', 'HoNgocHuongNhi', 'hongochuongnhi@gmail.com','$2y$10$8JzC4cOyuK.uIeIcJvpAv.jd86xeyRnw3D0gmwgLO/NIufyHECggi', '0361873676', 'Hồ Chí Minh', '../assets/images/avatar/avt2.jpg', 'customer', 1, '2026-12-30 15:04:59', '2026-12-30 15:04:59'),
(3, 'Trần Nhật Tường', 'TranNhatTruong', 'trannhattruong@gmail.com','$2y$10$Yw3/82IyCEgZQ7QY/jsdDuPK6gtS63vE4JeQm.I2daInPzIA65Ciu', '0348429942', 'Bình Định', '../assets/images/avatar/avt3.jpg', 'customer', 1, '2026-12-30 15:04:59', '2026-12-30 15:04:59');

--
-- Cấu trúc bảng cho bảng `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Chỉ mục cho bảng `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Chỉ mục cho bảng `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `sku` (`sku`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `brand_id` (`brand_id`);

--
-- Chỉ mục cho bảng `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `brands`
--
ALTER TABLE `brands`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT cho bảng `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Ràng buộc đối với các bảng kết xuất
--

--
-- Ràng buộc cho bảng `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`),
  ADD CONSTRAINT `products_ibfk_2` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
