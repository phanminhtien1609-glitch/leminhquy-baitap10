-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1:3307
-- Thời gian đã tạo: Th4 16, 2026 lúc 04:54 AM
-- Phiên bản máy phục vụ: 10.4.32-MariaDB
-- Phiên bản PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `ecommerce_db`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `ten` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `categories`
--

INSERT INTO `categories` (`id`, `ten`) VALUES
(1, 'Laptop'),
(2, 'Phone'),
(3, 'Tablet'),
(4, 'PC'),
(5, 'Mouse'),
(6, 'Keyboard'),
(7, 'Screen'),
(8, 'Camera'),
(9, 'Speaker'),
(10, 'Accessory');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `customers`
--

CREATE TABLE `customers` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `ho_ten` varchar(255) DEFAULT NULL,
  `so_dien_thoai` varchar(20) DEFAULT NULL,
  `dia_chi` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `customers`
--

INSERT INTO `customers` (`id`, `user_id`, `ho_ten`, `so_dien_thoai`, `dia_chi`) VALUES
(1, 1, 'Nguyen A', '0901', 'HN'),
(2, 2, 'Nguyen B', '0902', 'HN'),
(3, 3, 'Nguyen C', '0903', 'HN'),
(4, 4, 'Nguyen D', '0904', 'HN'),
(5, 5, 'Nguyen E', '0905', 'HN'),
(6, 6, 'Nguyen F', '0906', 'HN'),
(7, 7, 'Nguyen G', '0907', 'HN'),
(8, 8, 'Nguyen H', '0908', 'HN'),
(9, 9, 'Nguyen I', '0909', 'HN'),
(10, 10, 'Admin', '0910', 'HN');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` enum('cho_xac_nhan','da_xac_nhan','dang_giao','da_giao','huy') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `orders`
--

INSERT INTO `orders` (`id`, `customer_id`, `created_at`, `status`) VALUES
(1, 1, '2026-04-16 02:53:52', 'da_giao'),
(2, 2, '2026-04-16 02:53:52', 'da_xac_nhan'),
(3, 3, '2026-04-16 02:53:52', 'dang_giao'),
(4, 4, '2026-04-16 02:53:52', 'da_giao'),
(6, 1, '2026-04-16 02:53:52', 'da_giao'),
(7, 2, '2026-04-16 02:53:52', 'da_giao'),
(8, 3, '2026-04-16 02:53:52', 'dang_giao'),
(9, 4, '2026-04-16 02:53:52', 'cho_xac_nhan');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `order_details`
--

CREATE TABLE `order_details` (
  `id` int(11) NOT NULL,
  `order_id` int(11) DEFAULT NULL,
  `product_id` int(11) DEFAULT NULL,
  `so_luong` int(11) DEFAULT NULL,
  `gia_ban` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `order_details`
--

INSERT INTO `order_details` (`id`, `order_id`, `product_id`, `so_luong`, `gia_ban`) VALUES
(1, 1, 1, 1, 1000.00),
(2, 2, 2, 1, 1200.00),
(3, 3, 3, 2, 500.00),
(4, 4, 4, 1, 700.00),
(5, 6, 1, 1, 1000.00),
(6, 6, 3, 1, 500.00),
(7, 7, 2, 2, 1200.00),
(8, 7, 5, 1, 400.00),
(9, 8, 6, 1, 1500.00),
(10, 9, 7, 2, 50.00);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `category_id` int(11) DEFAULT NULL,
  `ten` varchar(255) DEFAULT NULL,
  `mo_ta` text DEFAULT NULL,
  `gia` decimal(10,2) DEFAULT NULL,
  `so_luong` int(11) DEFAULT NULL,
  `hinh_anh` varchar(255) DEFAULT NULL,
  `trang_thai` enum('an','hien') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `products`
--

INSERT INTO `products` (`id`, `category_id`, `ten`, `mo_ta`, `gia`, `so_luong`, `hinh_anh`, `trang_thai`) VALUES
(1, 1, 'Laptop A', '...', 1000.00, 4, 'a.jpg', 'hien'),
(2, 1, 'Laptop B', '...', 1200.00, 13, 'b.jpg', 'hien'),
(3, 2, 'Phone A', '...', 500.00, 7, 'c.jpg', 'hien'),
(4, 2, 'Phone B', '...', 700.00, 19, 'd.jpg', 'hien'),
(5, 3, 'Tablet A', '...', 400.00, 8, 'e.jpg', 'hien'),
(6, 4, 'PC A', '...', 1500.00, 3, 'f.jpg', 'hien'),
(7, 5, 'Mouse A', '...', 50.00, 50, 'g.jpg', 'hien'),
(8, 6, 'Keyboard A', '...', 80.00, 30, 'h.jpg', 'hien'),
(9, 7, 'Screen A', '...', 200.00, 7, 'i.jpg', 'hien'),
(10, 8, 'Camera A', '...', 300.00, 2, 'j.jpg', 'hien');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(100) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `role` enum('admin','customer') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password`, `created_at`, `role`) VALUES
(1, 'user1', 'u1@gmail.com', '123', '2026-04-16 02:53:52', 'customer'),
(2, 'user2', 'u2@gmail.com', '123', '2026-04-16 02:53:52', 'customer'),
(3, 'user3', 'u3@gmail.com', '123', '2026-04-16 02:53:52', 'customer'),
(4, 'user4', 'u4@gmail.com', '123', '2026-04-16 02:53:52', 'customer'),
(5, 'user5', 'u5@gmail.com', '123', '2026-04-16 02:53:52', 'customer'),
(6, 'user6', 'u6@gmail.com', '123', '2026-04-16 02:53:52', 'customer'),
(7, 'user7', 'u7@gmail.com', '123', '2026-04-16 02:53:52', 'customer'),
(8, 'user8', 'u8@gmail.com', '123', '2026-04-16 02:53:52', 'customer'),
(9, 'user9', 'u9@gmail.com', '123', '2026-04-16 02:53:52', 'customer'),
(10, 'admin', 'admin@gmail.com', '123', '2026-04-16 02:53:52', 'admin');

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`);

--
-- Chỉ mục cho bảng `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `customer_id` (`customer_id`);

--
-- Chỉ mục cho bảng `order_details`
--
ALTER TABLE `order_details`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Chỉ mục cho bảng `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`);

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
-- AUTO_INCREMENT cho bảng `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT cho bảng `customers`
--
ALTER TABLE `customers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT cho bảng `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT cho bảng `order_details`
--
ALTER TABLE `order_details`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT cho bảng `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT cho bảng `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `customers`
--
ALTER TABLE `customers`
  ADD CONSTRAINT `customers_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Các ràng buộc cho bảng `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`);

--
-- Các ràng buộc cho bảng `order_details`
--
ALTER TABLE `order_details`
  ADD CONSTRAINT `order_details_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  ADD CONSTRAINT `order_details_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`);

--
-- Các ràng buộc cho bảng `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
