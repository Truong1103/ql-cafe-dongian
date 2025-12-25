-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th12 25, 2025 lúc 08:58 AM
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
-- Cơ sở dữ liệu: `ql_cafe`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `ban`
--

CREATE TABLE `ban` (
  `id` int(11) NOT NULL,
  `ten_ban` varchar(50) NOT NULL,
  `trang_thai` enum('trong','dang_phuc_vu','da_thanh_toan') DEFAULT 'trong',
  `so_ghe` int(11) DEFAULT 4
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `ban`
--

INSERT INTO `ban` (`id`, `ten_ban`, `trang_thai`, `so_ghe`) VALUES
(1, 'Bàn 1', 'trong', 4),
(2, 'Bàn 2', 'trong', 4),
(3, 'Bàn 3', 'trong', 6),
(4, 'Bàn 4', 'trong', 4),
(5, 'Bàn 5', 'trong', 2),
(6, 'Bàn 6', 'trong', 8);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `chi_tiet_hoa_don`
--

CREATE TABLE `chi_tiet_hoa_don` (
  `id` int(11) NOT NULL,
  `hoa_don_id` int(11) NOT NULL,
  `mon_an_id` int(11) NOT NULL,
  `so_luong` int(11) NOT NULL DEFAULT 1,
  `don_gia` decimal(10,2) NOT NULL,
  `thanh_tien` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `chi_tiet_hoa_don`
--

INSERT INTO `chi_tiet_hoa_don` (`id`, `hoa_don_id`, `mon_an_id`, `so_luong`, `don_gia`, `thanh_tien`) VALUES
(1, 1, 8, 1, 40000.00, 40000.00),
(2, 1, 1, 2, 15000.00, 30000.00),
(3, 1, 2, 1, 20000.00, 20000.00),
(4, 2, 2, 2, 20000.00, 40000.00),
(5, 2, 5, 1, 25000.00, 25000.00),
(6, 2, 8, 1, 40000.00, 40000.00),
(7, 3, 3, 2, 35000.00, 70000.00),
(8, 3, 6, 1, 30000.00, 30000.00),
(9, 3, 7, 1, 35000.00, 35000.00),
(10, 4, 1, 1, 15000.00, 15000.00),
(11, 4, 4, 2, 10000.00, 20000.00),
(12, 4, 5, 1, 25000.00, 25000.00),
(13, 5, 3, 1, 35000.00, 35000.00),
(14, 5, 6, 2, 30000.00, 60000.00),
(15, 6, 2, 2, 20000.00, 40000.00),
(16, 6, 8, 1, 40000.00, 40000.00),
(17, 7, 2, 1, 20000.00, 20000.00),
(18, 7, 5, 1, 25000.00, 25000.00),
(19, 7, 4, 1, 10000.00, 10000.00),
(20, 8, 3, 1, 35000.00, 35000.00),
(21, 8, 7, 1, 35000.00, 35000.00),
(22, 8, 8, 1, 40000.00, 40000.00),
(23, 9, 3, 2, 35000.00, 70000.00),
(24, 9, 6, 2, 30000.00, 60000.00),
(25, 9, 8, 1, 40000.00, 40000.00),
(26, 10, 1, 2, 15000.00, 30000.00),
(27, 10, 4, 1, 10000.00, 10000.00),
(28, 10, 5, 1, 25000.00, 25000.00),
(29, 11, 2, 2, 20000.00, 40000.00),
(30, 11, 6, 1, 30000.00, 30000.00),
(31, 12, 2, 1, 20000.00, 20000.00),
(32, 12, 5, 1, 25000.00, 25000.00),
(33, 12, 8, 1, 40000.00, 40000.00),
(34, 13, 3, 2, 35000.00, 70000.00),
(35, 13, 7, 1, 35000.00, 35000.00),
(36, 13, 6, 1, 30000.00, 30000.00),
(37, 14, 1, 2, 15000.00, 30000.00),
(38, 14, 4, 2, 10000.00, 20000.00),
(39, 15, 3, 1, 35000.00, 35000.00),
(40, 15, 6, 1, 30000.00, 30000.00),
(41, 15, 7, 1, 35000.00, 35000.00),
(42, 16, 2, 2, 20000.00, 40000.00),
(43, 16, 5, 1, 25000.00, 25000.00),
(44, 16, 8, 1, 40000.00, 40000.00),
(45, 17, 1, 2, 15000.00, 30000.00),
(46, 17, 2, 1, 20000.00, 20000.00),
(47, 18, 3, 1, 35000.00, 35000.00),
(48, 18, 7, 1, 35000.00, 35000.00),
(49, 18, 8, 1, 40000.00, 40000.00),
(50, 19, 3, 2, 35000.00, 70000.00),
(51, 19, 6, 2, 30000.00, 60000.00),
(52, 20, 2, 2, 20000.00, 40000.00),
(53, 20, 5, 1, 25000.00, 25000.00),
(54, 21, 3, 1, 35000.00, 35000.00),
(55, 21, 6, 1, 30000.00, 30000.00),
(56, 21, 8, 1, 40000.00, 40000.00),
(57, 22, 1, 1, 15000.00, 15000.00),
(58, 22, 4, 2, 10000.00, 20000.00),
(59, 22, 5, 1, 25000.00, 25000.00),
(60, 23, 2, 1, 20000.00, 20000.00),
(61, 23, 5, 1, 25000.00, 25000.00),
(62, 23, 8, 1, 40000.00, 40000.00),
(63, 24, 3, 2, 35000.00, 70000.00),
(64, 24, 7, 1, 35000.00, 35000.00),
(65, 25, 1, 2, 15000.00, 30000.00),
(66, 25, 4, 1, 10000.00, 10000.00),
(67, 25, 5, 1, 25000.00, 25000.00),
(68, 26, 3, 1, 35000.00, 35000.00),
(69, 26, 6, 2, 30000.00, 60000.00),
(70, 27, 3, 2, 35000.00, 70000.00),
(71, 27, 8, 1, 40000.00, 40000.00),
(72, 27, 7, 1, 35000.00, 35000.00),
(73, 28, 2, 2, 20000.00, 40000.00),
(74, 28, 5, 1, 25000.00, 25000.00),
(75, 29, 3, 1, 35000.00, 35000.00),
(76, 29, 7, 1, 35000.00, 35000.00),
(77, 29, 8, 1, 40000.00, 40000.00),
(78, 30, 1, 1, 15000.00, 15000.00),
(79, 30, 2, 1, 20000.00, 20000.00),
(80, 30, 5, 1, 25000.00, 25000.00),
(81, 31, 2, 2, 20000.00, 40000.00),
(82, 31, 6, 1, 30000.00, 30000.00),
(83, 32, 1, 2, 15000.00, 30000.00),
(84, 32, 4, 2, 10000.00, 20000.00),
(85, 33, 3, 1, 35000.00, 35000.00),
(86, 33, 6, 1, 30000.00, 30000.00),
(87, 33, 8, 1, 40000.00, 40000.00),
(88, 34, 3, 2, 35000.00, 70000.00),
(89, 34, 7, 1, 35000.00, 35000.00),
(90, 34, 6, 1, 30000.00, 30000.00),
(91, 35, 3, 2, 35000.00, 70000.00),
(92, 35, 6, 2, 30000.00, 60000.00),
(93, 35, 8, 1, 40000.00, 40000.00),
(94, 36, 2, 2, 20000.00, 40000.00),
(95, 36, 5, 1, 25000.00, 25000.00),
(96, 37, 3, 1, 35000.00, 35000.00),
(97, 37, 6, 2, 30000.00, 60000.00),
(98, 38, 1, 1, 15000.00, 15000.00),
(99, 38, 4, 2, 10000.00, 20000.00),
(100, 38, 5, 1, 25000.00, 25000.00),
(101, 40, 8, 1, 40000.00, 40000.00),
(102, 40, 5, 2, 25000.00, 50000.00),
(103, 41, 7, 1, 35000.00, 35000.00),
(104, 41, 6, 1, 30000.00, 30000.00),
(105, 41, 1, 1, 15000.00, 15000.00);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `hoa_don`
--

CREATE TABLE `hoa_don` (
  `id` int(11) NOT NULL,
  `ban_id` int(11) NOT NULL,
  `nhan_vien_id` int(11) NOT NULL,
  `ngay_tao` datetime DEFAULT current_timestamp(),
  `tong_tien` decimal(10,2) DEFAULT 0.00,
  `vat` decimal(10,2) DEFAULT 0.00,
  `thanh_tien` decimal(10,2) DEFAULT 0.00,
  `trang_thai` enum('chua_thanh_toan','da_thanh_toan') DEFAULT 'chua_thanh_toan'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `hoa_don`
--

INSERT INTO `hoa_don` (`id`, `ban_id`, `nhan_vien_id`, `ngay_tao`, `tong_tien`, `vat`, `thanh_tien`, `trang_thai`) VALUES
(1, 1, 1, '2025-12-25 14:26:38', 40000.00, 4000.00, 44000.00, 'da_thanh_toan'),
(2, 1, 2, '2025-12-11 22:40:12', 50000.00, 5000.00, 55000.00, 'da_thanh_toan'),
(3, 2, 2, '2025-12-12 00:40:12', 70000.00, 7000.00, 77000.00, 'da_thanh_toan'),
(4, 3, 3, '2025-12-12 04:40:12', 120000.00, 12000.00, 132000.00, 'da_thanh_toan'),
(5, 1, 2, '2025-12-12 23:40:12', 40000.00, 4000.00, 44000.00, 'da_thanh_toan'),
(6, 4, 3, '2025-12-13 05:40:12', 95000.00, 9500.00, 104500.00, 'da_thanh_toan'),
(7, 5, 2, '2025-12-13 06:40:12', 60000.00, 6000.00, 66000.00, 'da_thanh_toan'),
(8, 2, 3, '2025-12-13 22:40:12', 55000.00, 5500.00, 60500.00, 'da_thanh_toan'),
(9, 3, 2, '2025-12-14 01:40:12', 80000.00, 8000.00, 88000.00, 'da_thanh_toan'),
(10, 6, 3, '2025-12-14 07:40:12', 150000.00, 15000.00, 165000.00, 'da_thanh_toan'),
(11, 1, 2, '2025-12-15 00:40:12', 45000.00, 4500.00, 49500.00, 'da_thanh_toan'),
(12, 4, 2, '2025-12-15 03:40:12', 70000.00, 7000.00, 77000.00, 'da_thanh_toan'),
(13, 2, 3, '2025-12-15 23:40:12', 60000.00, 6000.00, 66000.00, 'da_thanh_toan'),
(14, 3, 2, '2025-12-16 02:40:12', 110000.00, 11000.00, 121000.00, 'da_thanh_toan'),
(15, 5, 3, '2025-12-16 05:40:12', 50000.00, 5000.00, 55000.00, 'da_thanh_toan'),
(16, 1, 2, '2025-12-16 22:40:12', 75000.00, 7500.00, 82500.00, 'da_thanh_toan'),
(17, 4, 3, '2025-12-17 04:40:12', 85000.00, 8500.00, 93500.00, 'da_thanh_toan'),
(18, 2, 2, '2025-12-18 00:40:13', 50000.00, 5000.00, 55000.00, 'da_thanh_toan'),
(19, 3, 3, '2025-12-18 01:40:13', 90000.00, 9000.00, 99000.00, 'da_thanh_toan'),
(20, 6, 2, '2025-12-18 06:40:13', 130000.00, 13000.00, 143000.00, 'da_thanh_toan'),
(21, 1, 3, '2025-12-18 23:40:13', 65000.00, 6500.00, 71500.00, 'da_thanh_toan'),
(22, 4, 2, '2025-12-19 03:40:13', 80000.00, 8000.00, 88000.00, 'da_thanh_toan'),
(23, 5, 3, '2025-12-19 05:40:13', 55000.00, 5500.00, 60500.00, 'da_thanh_toan'),
(24, 2, 2, '2025-12-19 22:40:13', 70000.00, 7000.00, 77000.00, 'da_thanh_toan'),
(25, 3, 3, '2025-12-20 02:40:13', 100000.00, 10000.00, 110000.00, 'da_thanh_toan'),
(26, 1, 2, '2025-12-21 00:40:13', 45000.00, 4500.00, 49500.00, 'da_thanh_toan'),
(27, 4, 3, '2025-12-21 04:40:13', 95000.00, 9500.00, 104500.00, 'da_thanh_toan'),
(28, 6, 2, '2025-12-21 07:40:13', 120000.00, 12000.00, 132000.00, 'da_thanh_toan'),
(29, 2, 3, '2025-12-21 23:40:13', 60000.00, 6000.00, 66000.00, 'da_thanh_toan'),
(30, 3, 2, '2025-12-22 01:40:13', 85000.00, 8500.00, 93500.00, 'da_thanh_toan'),
(31, 1, 2, '2025-12-22 22:40:13', 55000.00, 5500.00, 60500.00, 'da_thanh_toan'),
(32, 4, 3, '2025-12-23 03:40:13', 70000.00, 7000.00, 77000.00, 'da_thanh_toan'),
(33, 5, 2, '2025-12-23 05:40:13', 50000.00, 5000.00, 55000.00, 'da_thanh_toan'),
(34, 2, 3, '2025-12-24 00:40:13', 80000.00, 8000.00, 88000.00, 'da_thanh_toan'),
(35, 3, 2, '2025-12-24 02:40:13', 110000.00, 11000.00, 121000.00, 'da_thanh_toan'),
(36, 6, 3, '2025-12-24 06:40:13', 140000.00, 14000.00, 154000.00, 'da_thanh_toan'),
(37, 1, 2, '2025-12-24 23:40:13', 65000.00, 6500.00, 71500.00, 'da_thanh_toan'),
(38, 4, 3, '2025-12-25 04:40:13', 90000.00, 9000.00, 99000.00, 'da_thanh_toan'),
(39, 5, 2, '2025-12-25 06:40:13', 55000.00, 5500.00, 60500.00, 'da_thanh_toan'),
(40, 1, 1, '2025-12-25 14:47:56', 90000.00, 9000.00, 99000.00, 'da_thanh_toan'),
(41, 5, 1, '2025-12-25 14:48:11', 80000.00, 8000.00, 88000.00, 'da_thanh_toan');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `loai_mon`
--

CREATE TABLE `loai_mon` (
  `id` int(11) NOT NULL,
  `ten_loai` varchar(100) NOT NULL,
  `mo_ta` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `loai_mon`
--

INSERT INTO `loai_mon` (`id`, `ten_loai`, `mo_ta`) VALUES
(1, 'Cà phê', 'Các loại cà phê'),
(2, 'Trà', 'Các loại trà'),
(3, 'Nước ép', 'Nước ép trái cây'),
(4, 'Sinh tố', 'Sinh tố các loại'),
(5, 'Bánh ngọt', 'Bánh ngọt, bánh kem'),
(6, 'Đồ ăn nhanh', 'Sandwich, burger, pizza'),
(7, 'Bánh pía', 'Đặc sản miền Tây');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `mon_an`
--

CREATE TABLE `mon_an` (
  `id` int(11) NOT NULL,
  `ten_mon` varchar(200) NOT NULL,
  `loai_mon_id` int(11) NOT NULL,
  `gia_ban` decimal(10,2) NOT NULL,
  `hinh_anh` varchar(500) DEFAULT NULL,
  `trang_thai` enum('con_ban','het_mon') DEFAULT 'con_ban',
  `mo_ta` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `mon_an`
--

INSERT INTO `mon_an` (`id`, `ten_mon`, `loai_mon_id`, `gia_ban`, `hinh_anh`, `trang_thai`, `mo_ta`) VALUES
(1, 'Cà phê đen', 1, 15000.00, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTnzaGrOUtxqKhzboDxM1tV-62Ev08jxBLTlw&s', 'con_ban', ''),
(2, 'Cà phê sữa', 1, 20000.00, 'https://www.huongnghiepaau.com/wp-content/uploads/2024/07/cong-thuc-lam-ca-phe-sua-tuoi.jpg', 'con_ban', ''),
(3, 'Cappuccino', 1, 35000.00, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTHvKHKSY3gt9Ngk8jbhqqMkWK_TefIUVPY_w&s', 'con_ban', ''),
(4, 'Trà đá', 2, 10000.00, 'https://cdn.tienphong.vn/images/a6bf4f60924201126af6849ca45a398000817fa5dd6fb0c23f843852a5fadf4de116fec0feac1787579ff9d32b2120dac0f941d44837a4adfdf8fe6a8dd07fc7/tai-xuong-7504.jpg', 'con_ban', ''),
(5, 'Trà sữa', 2, 25000.00, 'https://94farm.vn/wp-content/uploads/2024/05/2024-05-19-23-23-14-BR8S41.png', 'con_ban', ''),
(6, 'Nước ép cam', 3, 30000.00, 'https://suckhoedoisong.qltns.mediacdn.vn/324455921873985536/2022/2/19/cach-lam-nuoc-cam-ep-ngon-va-thom-ket-hop-voi-le-va-gung-5-1645248090817401855254.jpg', 'con_ban', ''),
(7, 'Sinh tố dâu', 4, 35000.00, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ0Gt84s3_TB3kCtJ4snH1R8Aad6s-dHloq5w&s', 'con_ban', ''),
(8, 'Bánh mì sandwich', 6, 40000.00, 'https://cdn2.fptshop.com.vn/unsafe/1920x0/filters:format(webp):quality(75)/banh_mi_sandwich_kep_trung_xuc_xich_thumb_a363cd599b.JPG', 'con_ban', '');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nhan_vien`
--

CREATE TABLE `nhan_vien` (
  `id` int(11) NOT NULL,
  `ho_ten` varchar(100) NOT NULL,
  `tai_khoan` varchar(50) NOT NULL,
  `mat_khau` varchar(255) NOT NULL,
  `vai_tro` enum('quan_ly','nhan_vien') DEFAULT 'nhan_vien',
  `dien_thoai` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `trang_thai` enum('dang_lam','nghi_viec') DEFAULT 'dang_lam'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `nhan_vien`
--

INSERT INTO `nhan_vien` (`id`, `ho_ten`, `tai_khoan`, `mat_khau`, `vai_tro`, `dien_thoai`, `email`, `trang_thai`) VALUES
(1, 'Admin', 'admin', 'admin123', 'quan_ly', NULL, NULL, 'dang_lam'),
(2, 'Nguyễn Văn A', 'nva', '123456', 'nhan_vien', NULL, NULL, 'dang_lam'),
(3, 'Trần Thị B', 'ttb', '123456', 'nhan_vien', NULL, NULL, 'dang_lam'),
(4, 'Nguyễn Tùng Lâm', 'TungLam', '123456', 'nhan_vien', '0909090909', 'nguyentunglam@gmail.com', 'dang_lam');

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `ban`
--
ALTER TABLE `ban`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ten_ban` (`ten_ban`);

--
-- Chỉ mục cho bảng `chi_tiet_hoa_don`
--
ALTER TABLE `chi_tiet_hoa_don`
  ADD PRIMARY KEY (`id`),
  ADD KEY `mon_an_id` (`mon_an_id`),
  ADD KEY `idx_hoa_don_id` (`hoa_don_id`);

--
-- Chỉ mục cho bảng `hoa_don`
--
ALTER TABLE `hoa_don`
  ADD PRIMARY KEY (`id`),
  ADD KEY `nhan_vien_id` (`nhan_vien_id`),
  ADD KEY `idx_ngay_tao` (`ngay_tao`),
  ADD KEY `idx_ban_id` (`ban_id`);

--
-- Chỉ mục cho bảng `loai_mon`
--
ALTER TABLE `loai_mon`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ten_loai` (`ten_loai`);

--
-- Chỉ mục cho bảng `mon_an`
--
ALTER TABLE `mon_an`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_ten_mon` (`ten_mon`),
  ADD KEY `idx_loai_mon` (`loai_mon_id`);

--
-- Chỉ mục cho bảng `nhan_vien`
--
ALTER TABLE `nhan_vien`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `tai_khoan` (`tai_khoan`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `ban`
--
ALTER TABLE `ban`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT cho bảng `chi_tiet_hoa_don`
--
ALTER TABLE `chi_tiet_hoa_don`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=106;

--
-- AUTO_INCREMENT cho bảng `hoa_don`
--
ALTER TABLE `hoa_don`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=42;

--
-- AUTO_INCREMENT cho bảng `loai_mon`
--
ALTER TABLE `loai_mon`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT cho bảng `mon_an`
--
ALTER TABLE `mon_an`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT cho bảng `nhan_vien`
--
ALTER TABLE `nhan_vien`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `chi_tiet_hoa_don`
--
ALTER TABLE `chi_tiet_hoa_don`
  ADD CONSTRAINT `chi_tiet_hoa_don_ibfk_1` FOREIGN KEY (`hoa_don_id`) REFERENCES `hoa_don` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `chi_tiet_hoa_don_ibfk_2` FOREIGN KEY (`mon_an_id`) REFERENCES `mon_an` (`id`);

--
-- Các ràng buộc cho bảng `hoa_don`
--
ALTER TABLE `hoa_don`
  ADD CONSTRAINT `hoa_don_ibfk_1` FOREIGN KEY (`ban_id`) REFERENCES `ban` (`id`),
  ADD CONSTRAINT `hoa_don_ibfk_2` FOREIGN KEY (`nhan_vien_id`) REFERENCES `nhan_vien` (`id`);

--
-- Các ràng buộc cho bảng `mon_an`
--
ALTER TABLE `mon_an`
  ADD CONSTRAINT `mon_an_ibfk_1` FOREIGN KEY (`loai_mon_id`) REFERENCES `loai_mon` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
