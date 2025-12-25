-- Tạo database
CREATE DATABASE IF NOT EXISTS ql_cafe;
USE ql_cafe;

-- Bảng Loại món
CREATE TABLE IF NOT EXISTS loai_mon (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ten_loai VARCHAR(100) NOT NULL,
    mo_ta TEXT,
    UNIQUE(ten_loai)
);

-- Bảng Món ăn/Thức uống
CREATE TABLE IF NOT EXISTS mon_an (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ten_mon VARCHAR(200) NOT NULL,
    loai_mon_id INT NOT NULL,
    gia_ban DECIMAL(10,2) NOT NULL,
    hinh_anh VARCHAR(500),
    trang_thai ENUM('con_ban', 'het_mon') DEFAULT 'con_ban',
    mo_ta TEXT,
    FOREIGN KEY (loai_mon_id) REFERENCES loai_mon(id) ON DELETE RESTRICT,
    INDEX idx_ten_mon (ten_mon),
    INDEX idx_loai_mon (loai_mon_id)
);

-- Bảng Bàn
CREATE TABLE IF NOT EXISTS ban (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ten_ban VARCHAR(50) NOT NULL,
    trang_thai ENUM('trong', 'dang_phuc_vu', 'da_thanh_toan') DEFAULT 'trong',
    so_ghe INT DEFAULT 4,
    UNIQUE(ten_ban)
);

-- Bảng Nhân viên
CREATE TABLE IF NOT EXISTS nhan_vien (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ho_ten VARCHAR(100) NOT NULL,
    tai_khoan VARCHAR(50) NOT NULL UNIQUE,
    mat_khau VARCHAR(255) NOT NULL,
    vai_tro ENUM('quan_ly', 'nhan_vien') DEFAULT 'nhan_vien',
    dien_thoai VARCHAR(20),
    email VARCHAR(100),
    trang_thai ENUM('dang_lam', 'nghi_viec') DEFAULT 'dang_lam'
);

-- Bảng Hóa đơn
CREATE TABLE IF NOT EXISTS hoa_don (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ban_id INT NOT NULL,
    nhan_vien_id INT NOT NULL,
    ngay_tao DATETIME DEFAULT CURRENT_TIMESTAMP,
    tong_tien DECIMAL(10,2) DEFAULT 0,
    vat DECIMAL(10,2) DEFAULT 0,
    thanh_tien DECIMAL(10,2) DEFAULT 0,
    trang_thai ENUM('chua_thanh_toan', 'da_thanh_toan') DEFAULT 'chua_thanh_toan',
    FOREIGN KEY (ban_id) REFERENCES ban(id) ON DELETE RESTRICT,
    FOREIGN KEY (nhan_vien_id) REFERENCES nhan_vien(id) ON DELETE RESTRICT,
    INDEX idx_ngay_tao (ngay_tao),
    INDEX idx_ban_id (ban_id)
);

-- Bảng Chi tiết hóa đơn
CREATE TABLE IF NOT EXISTS chi_tiet_hoa_don (
    id INT AUTO_INCREMENT PRIMARY KEY,
    hoa_don_id INT NOT NULL,
    mon_an_id INT NOT NULL,
    so_luong INT NOT NULL DEFAULT 1,
    don_gia DECIMAL(10,2) NOT NULL,
    thanh_tien DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (hoa_don_id) REFERENCES hoa_don(id) ON DELETE CASCADE,
    FOREIGN KEY (mon_an_id) REFERENCES mon_an(id) ON DELETE RESTRICT,
    INDEX idx_hoa_don_id (hoa_don_id)
);

-- Insert dữ liệu mẫu
INSERT INTO loai_mon (ten_loai, mo_ta) VALUES
('Cà phê', 'Các loại cà phê'),
('Trà', 'Các loại trà'),
('Nước ép', 'Nước ép trái cây'),
('Sinh tố', 'Sinh tố các loại'),
('Bánh ngọt', 'Bánh ngọt, bánh kem'),
('Đồ ăn nhanh', 'Sandwich, burger, pizza');

INSERT INTO mon_an (ten_mon, loai_mon_id, gia_ban, trang_thai) VALUES
('Cà phê đen', 1, 15000, 'con_ban'),
('Cà phê sữa', 1, 20000, 'con_ban'),
('Cappuccino', 1, 35000, 'con_ban'),
('Trà đá', 2, 10000, 'con_ban'),
('Trà sữa', 2, 25000, 'con_ban'),
('Nước ép cam', 3, 30000, 'con_ban'),
('Sinh tố dâu', 4, 35000, 'con_ban'),
('Bánh mì sandwich', 6, 40000, 'con_ban');

INSERT INTO ban (ten_ban, trang_thai, so_ghe) VALUES
('Bàn 1', 'trong', 4),
('Bàn 2', 'trong', 4),
('Bàn 3', 'trong', 6),
('Bàn 4', 'trong', 4),
('Bàn 5', 'trong', 2),
('Bàn 6', 'trong', 8);

INSERT INTO nhan_vien (ho_ten, tai_khoan, mat_khau, vai_tro) VALUES
('Admin', 'admin', 'admin123', 'quan_ly'),
('Nguyễn Văn A', 'nva', '123456', 'nhan_vien'),
('Trần Thị B', 'ttb', '123456', 'nhan_vien');

-- Insert dữ liệu mẫu hóa đơn cho các ngày trước (để test thống kê)
-- Hóa đơn 14 ngày trước
INSERT INTO hoa_don (ban_id, nhan_vien_id, ngay_tao, tong_tien, vat, thanh_tien, trang_thai) VALUES
(1, 2, DATE_SUB(NOW(), INTERVAL 14 DAY) + INTERVAL 8 HOUR, 50000, 5000, 55000, 'da_thanh_toan'),
(2, 2, DATE_SUB(NOW(), INTERVAL 14 DAY) + INTERVAL 10 HOUR, 70000, 7000, 77000, 'da_thanh_toan'),
(3, 3, DATE_SUB(NOW(), INTERVAL 14 DAY) + INTERVAL 14 HOUR, 120000, 12000, 132000, 'da_thanh_toan');

-- Chi tiết hóa đơn 14 ngày trước
INSERT INTO chi_tiet_hoa_don (hoa_don_id, mon_an_id, so_luong, don_gia, thanh_tien) VALUES
(1, 1, 2, 15000, 30000), (1, 2, 1, 20000, 20000),
(2, 2, 2, 20000, 40000), (2, 5, 1, 25000, 25000), (2, 8, 1, 40000, 40000),
(3, 3, 2, 35000, 70000), (3, 6, 1, 30000, 30000), (3, 7, 1, 35000, 35000);

-- Hóa đơn 13 ngày trước
INSERT INTO hoa_don (ban_id, nhan_vien_id, ngay_tao, tong_tien, vat, thanh_tien, trang_thai) VALUES
(1, 2, DATE_SUB(NOW(), INTERVAL 13 DAY) + INTERVAL 9 HOUR, 40000, 4000, 44000, 'da_thanh_toan'),
(4, 3, DATE_SUB(NOW(), INTERVAL 13 DAY) + INTERVAL 15 HOUR, 95000, 9500, 104500, 'da_thanh_toan'),
(5, 2, DATE_SUB(NOW(), INTERVAL 13 DAY) + INTERVAL 16 HOUR, 60000, 6000, 66000, 'da_thanh_toan');

INSERT INTO chi_tiet_hoa_don (hoa_don_id, mon_an_id, so_luong, don_gia, thanh_tien) VALUES
(4, 1, 1, 15000, 15000), (4, 4, 2, 10000, 20000), (4, 5, 1, 25000, 25000),
(5, 3, 1, 35000, 35000), (5, 6, 2, 30000, 60000),
(6, 2, 2, 20000, 40000), (6, 8, 1, 40000, 40000);

-- Hóa đơn 12 ngày trước
INSERT INTO hoa_don (ban_id, nhan_vien_id, ngay_tao, tong_tien, vat, thanh_tien, trang_thai) VALUES
(2, 3, DATE_SUB(NOW(), INTERVAL 12 DAY) + INTERVAL 8 HOUR, 55000, 5500, 60500, 'da_thanh_toan'),
(3, 2, DATE_SUB(NOW(), INTERVAL 12 DAY) + INTERVAL 11 HOUR, 80000, 8000, 88000, 'da_thanh_toan'),
(6, 3, DATE_SUB(NOW(), INTERVAL 12 DAY) + INTERVAL 17 HOUR, 150000, 15000, 165000, 'da_thanh_toan');

INSERT INTO chi_tiet_hoa_don (hoa_don_id, mon_an_id, so_luong, don_gia, thanh_tien) VALUES
(7, 2, 1, 20000, 20000), (7, 5, 1, 25000, 25000), (7, 4, 1, 10000, 10000),
(8, 3, 1, 35000, 35000), (8, 7, 1, 35000, 35000), (8, 8, 1, 40000, 40000),
(9, 3, 2, 35000, 70000), (9, 6, 2, 30000, 60000), (9, 8, 1, 40000, 40000);

-- Hóa đơn 11 ngày trước
INSERT INTO hoa_don (ban_id, nhan_vien_id, ngay_tao, tong_tien, vat, thanh_tien, trang_thai) VALUES
(1, 2, DATE_SUB(NOW(), INTERVAL 11 DAY) + INTERVAL 10 HOUR, 45000, 4500, 49500, 'da_thanh_toan'),
(4, 2, DATE_SUB(NOW(), INTERVAL 11 DAY) + INTERVAL 13 HOUR, 70000, 7000, 77000, 'da_thanh_toan');

INSERT INTO chi_tiet_hoa_don (hoa_don_id, mon_an_id, so_luong, don_gia, thanh_tien) VALUES
(10, 1, 2, 15000, 30000), (10, 4, 1, 10000, 10000), (10, 5, 1, 25000, 25000),
(11, 2, 2, 20000, 40000), (11, 6, 1, 30000, 30000);

-- Hóa đơn 10 ngày trước
INSERT INTO hoa_don (ban_id, nhan_vien_id, ngay_tao, tong_tien, vat, thanh_tien, trang_thai) VALUES
(2, 3, DATE_SUB(NOW(), INTERVAL 10 DAY) + INTERVAL 9 HOUR, 60000, 6000, 66000, 'da_thanh_toan'),
(3, 2, DATE_SUB(NOW(), INTERVAL 10 DAY) + INTERVAL 12 HOUR, 110000, 11000, 121000, 'da_thanh_toan'),
(5, 3, DATE_SUB(NOW(), INTERVAL 10 DAY) + INTERVAL 15 HOUR, 50000, 5000, 55000, 'da_thanh_toan');

INSERT INTO chi_tiet_hoa_don (hoa_don_id, mon_an_id, so_luong, don_gia, thanh_tien) VALUES
(12, 2, 1, 20000, 20000), (12, 5, 1, 25000, 25000), (12, 8, 1, 40000, 40000),
(13, 3, 2, 35000, 70000), (13, 7, 1, 35000, 35000), (13, 6, 1, 30000, 30000),
(14, 1, 2, 15000, 30000), (14, 4, 2, 10000, 20000);

-- Hóa đơn 9 ngày trước
INSERT INTO hoa_don (ban_id, nhan_vien_id, ngay_tao, tong_tien, vat, thanh_tien, trang_thai) VALUES
(1, 2, DATE_SUB(NOW(), INTERVAL 9 DAY) + INTERVAL 8 HOUR, 75000, 7500, 82500, 'da_thanh_toan'),
(4, 3, DATE_SUB(NOW(), INTERVAL 9 DAY) + INTERVAL 14 HOUR, 85000, 8500, 93500, 'da_thanh_toan');

INSERT INTO chi_tiet_hoa_don (hoa_don_id, mon_an_id, so_luong, don_gia, thanh_tien) VALUES
(15, 3, 1, 35000, 35000), (15, 6, 1, 30000, 30000), (15, 7, 1, 35000, 35000),
(16, 2, 2, 20000, 40000), (16, 5, 1, 25000, 25000), (16, 8, 1, 40000, 40000);

-- Hóa đơn 8 ngày trước
INSERT INTO hoa_don (ban_id, nhan_vien_id, ngay_tao, tong_tien, vat, thanh_tien, trang_thai) VALUES
(2, 2, DATE_SUB(NOW(), INTERVAL 8 DAY) + INTERVAL 10 HOUR, 50000, 5000, 55000, 'da_thanh_toan'),
(3, 3, DATE_SUB(NOW(), INTERVAL 8 DAY) + INTERVAL 11 HOUR, 90000, 9000, 99000, 'da_thanh_toan'),
(6, 2, DATE_SUB(NOW(), INTERVAL 8 DAY) + INTERVAL 16 HOUR, 130000, 13000, 143000, 'da_thanh_toan');

INSERT INTO chi_tiet_hoa_don (hoa_don_id, mon_an_id, so_luong, don_gia, thanh_tien) VALUES
(17, 1, 2, 15000, 30000), (17, 2, 1, 20000, 20000),
(18, 3, 1, 35000, 35000), (18, 7, 1, 35000, 35000), (18, 8, 1, 40000, 40000),
(19, 3, 2, 35000, 70000), (19, 6, 2, 30000, 60000);

-- Hóa đơn 7 ngày trước
INSERT INTO hoa_don (ban_id, nhan_vien_id, ngay_tao, tong_tien, vat, thanh_tien, trang_thai) VALUES
(1, 3, DATE_SUB(NOW(), INTERVAL 7 DAY) + INTERVAL 9 HOUR, 65000, 6500, 71500, 'da_thanh_toan'),
(4, 2, DATE_SUB(NOW(), INTERVAL 7 DAY) + INTERVAL 13 HOUR, 80000, 8000, 88000, 'da_thanh_toan'),
(5, 3, DATE_SUB(NOW(), INTERVAL 7 DAY) + INTERVAL 15 HOUR, 55000, 5500, 60500, 'da_thanh_toan');

INSERT INTO chi_tiet_hoa_don (hoa_don_id, mon_an_id, so_luong, don_gia, thanh_tien) VALUES
(20, 2, 2, 20000, 40000), (20, 5, 1, 25000, 25000),
(21, 3, 1, 35000, 35000), (21, 6, 1, 30000, 30000), (21, 8, 1, 40000, 40000),
(22, 1, 1, 15000, 15000), (22, 4, 2, 10000, 20000), (22, 5, 1, 25000, 25000);

-- Hóa đơn 6 ngày trước
INSERT INTO hoa_don (ban_id, nhan_vien_id, ngay_tao, tong_tien, vat, thanh_tien, trang_thai) VALUES
(2, 2, DATE_SUB(NOW(), INTERVAL 6 DAY) + INTERVAL 8 HOUR, 70000, 7000, 77000, 'da_thanh_toan'),
(3, 3, DATE_SUB(NOW(), INTERVAL 6 DAY) + INTERVAL 12 HOUR, 100000, 10000, 110000, 'da_thanh_toan');

INSERT INTO chi_tiet_hoa_don (hoa_don_id, mon_an_id, so_luong, don_gia, thanh_tien) VALUES
(23, 2, 1, 20000, 20000), (23, 5, 1, 25000, 25000), (23, 8, 1, 40000, 40000),
(24, 3, 2, 35000, 70000), (24, 7, 1, 35000, 35000);

-- Hóa đơn 5 ngày trước
INSERT INTO hoa_don (ban_id, nhan_vien_id, ngay_tao, tong_tien, vat, thanh_tien, trang_thai) VALUES
(1, 2, DATE_SUB(NOW(), INTERVAL 5 DAY) + INTERVAL 10 HOUR, 45000, 4500, 49500, 'da_thanh_toan'),
(4, 3, DATE_SUB(NOW(), INTERVAL 5 DAY) + INTERVAL 14 HOUR, 95000, 9500, 104500, 'da_thanh_toan'),
(6, 2, DATE_SUB(NOW(), INTERVAL 5 DAY) + INTERVAL 17 HOUR, 120000, 12000, 132000, 'da_thanh_toan');

INSERT INTO chi_tiet_hoa_don (hoa_don_id, mon_an_id, so_luong, don_gia, thanh_tien) VALUES
(25, 1, 2, 15000, 30000), (25, 4, 1, 10000, 10000), (25, 5, 1, 25000, 25000),
(26, 3, 1, 35000, 35000), (26, 6, 2, 30000, 60000),
(27, 3, 2, 35000, 70000), (27, 8, 1, 40000, 40000), (27, 7, 1, 35000, 35000);

-- Hóa đơn 4 ngày trước
INSERT INTO hoa_don (ban_id, nhan_vien_id, ngay_tao, tong_tien, vat, thanh_tien, trang_thai) VALUES
(2, 3, DATE_SUB(NOW(), INTERVAL 4 DAY) + INTERVAL 9 HOUR, 60000, 6000, 66000, 'da_thanh_toan'),
(3, 2, DATE_SUB(NOW(), INTERVAL 4 DAY) + INTERVAL 11 HOUR, 85000, 8500, 93500, 'da_thanh_toan');

INSERT INTO chi_tiet_hoa_don (hoa_don_id, mon_an_id, so_luong, don_gia, thanh_tien) VALUES
(28, 2, 2, 20000, 40000), (28, 5, 1, 25000, 25000),
(29, 3, 1, 35000, 35000), (29, 7, 1, 35000, 35000), (29, 8, 1, 40000, 40000);

-- Hóa đơn 3 ngày trước
INSERT INTO hoa_don (ban_id, nhan_vien_id, ngay_tao, tong_tien, vat, thanh_tien, trang_thai) VALUES
(1, 2, DATE_SUB(NOW(), INTERVAL 3 DAY) + INTERVAL 8 HOUR, 55000, 5500, 60500, 'da_thanh_toan'),
(4, 3, DATE_SUB(NOW(), INTERVAL 3 DAY) + INTERVAL 13 HOUR, 70000, 7000, 77000, 'da_thanh_toan'),
(5, 2, DATE_SUB(NOW(), INTERVAL 3 DAY) + INTERVAL 15 HOUR, 50000, 5000, 55000, 'da_thanh_toan');

INSERT INTO chi_tiet_hoa_don (hoa_don_id, mon_an_id, so_luong, don_gia, thanh_tien) VALUES
(30, 1, 1, 15000, 15000), (30, 2, 1, 20000, 20000), (30, 5, 1, 25000, 25000),
(31, 2, 2, 20000, 40000), (31, 6, 1, 30000, 30000),
(32, 1, 2, 15000, 30000), (32, 4, 2, 10000, 20000);

-- Hóa đơn 2 ngày trước
INSERT INTO hoa_don (ban_id, nhan_vien_id, ngay_tao, tong_tien, vat, thanh_tien, trang_thai) VALUES
(2, 3, DATE_SUB(NOW(), INTERVAL 2 DAY) + INTERVAL 10 HOUR, 80000, 8000, 88000, 'da_thanh_toan'),
(3, 2, DATE_SUB(NOW(), INTERVAL 2 DAY) + INTERVAL 12 HOUR, 110000, 11000, 121000, 'da_thanh_toan'),
(6, 3, DATE_SUB(NOW(), INTERVAL 2 DAY) + INTERVAL 16 HOUR, 140000, 14000, 154000, 'da_thanh_toan');

INSERT INTO chi_tiet_hoa_don (hoa_don_id, mon_an_id, so_luong, don_gia, thanh_tien) VALUES
(33, 3, 1, 35000, 35000), (33, 6, 1, 30000, 30000), (33, 8, 1, 40000, 40000),
(34, 3, 2, 35000, 70000), (34, 7, 1, 35000, 35000), (34, 6, 1, 30000, 30000),
(35, 3, 2, 35000, 70000), (35, 6, 2, 30000, 60000), (35, 8, 1, 40000, 40000);

-- Hóa đơn 1 ngày trước
INSERT INTO hoa_don (ban_id, nhan_vien_id, ngay_tao, tong_tien, vat, thanh_tien, trang_thai) VALUES
(1, 2, DATE_SUB(NOW(), INTERVAL 1 DAY) + INTERVAL 9 HOUR, 65000, 6500, 71500, 'da_thanh_toan'),
(4, 3, DATE_SUB(NOW(), INTERVAL 1 DAY) + INTERVAL 14 HOUR, 90000, 9000, 99000, 'da_thanh_toan'),
(5, 2, DATE_SUB(NOW(), INTERVAL 1 DAY) + INTERVAL 16 HOUR, 55000, 5500, 60500, 'da_thanh_toan');

INSERT INTO chi_tiet_hoa_don (hoa_don_id, mon_an_id, so_luong, don_gia, thanh_tien) VALUES
(36, 2, 2, 20000, 40000), (36, 5, 1, 25000, 25000),
(37, 3, 1, 35000, 35000), (37, 6, 2, 30000, 60000),
(38, 1, 1, 15000, 15000), (38, 4, 2, 10000, 20000), (38, 5, 1, 25000, 25000);

-- Insert dữ liệu mẫu hóa đơn cho các ngày trước (để test thống kê)
-- Hóa đơn 14 ngày trước
INSERT INTO hoa_don (ban_id, nhan_vien_id, ngay_tao, tong_tien, vat, thanh_tien, trang_thai) VALUES
(1, 2, DATE_SUB(NOW(), INTERVAL 14 DAY) + INTERVAL 8 HOUR, 50000, 5000, 55000, 'da_thanh_toan'),
(2, 2, DATE_SUB(NOW(), INTERVAL 14 DAY) + INTERVAL 10 HOUR, 70000, 7000, 77000, 'da_thanh_toan'),
(3, 3, DATE_SUB(NOW(), INTERVAL 14 DAY) + INTERVAL 14 HOUR, 120000, 12000, 132000, 'da_thanh_toan');

-- Chi tiết hóa đơn 14 ngày trước
INSERT INTO chi_tiet_hoa_don (hoa_don_id, mon_an_id, so_luong, don_gia, thanh_tien) VALUES
(1, 1, 2, 15000, 30000), (1, 2, 1, 20000, 20000),
(2, 2, 2, 20000, 40000), (2, 5, 1, 25000, 25000), (2, 8, 1, 40000, 40000),
(3, 3, 2, 35000, 70000), (3, 6, 1, 30000, 30000), (3, 7, 1, 35000, 35000);

-- Hóa đơn 13 ngày trước
INSERT INTO hoa_don (ban_id, nhan_vien_id, ngay_tao, tong_tien, vat, thanh_tien, trang_thai) VALUES
(1, 2, DATE_SUB(NOW(), INTERVAL 13 DAY) + INTERVAL 9 HOUR, 40000, 4000, 44000, 'da_thanh_toan'),
(4, 3, DATE_SUB(NOW(), INTERVAL 13 DAY) + INTERVAL 15 HOUR, 95000, 9500, 104500, 'da_thanh_toan'),
(5, 2, DATE_SUB(NOW(), INTERVAL 13 DAY) + INTERVAL 16 HOUR, 60000, 6000, 66000, 'da_thanh_toan');

INSERT INTO chi_tiet_hoa_don (hoa_don_id, mon_an_id, so_luong, don_gia, thanh_tien) VALUES
(4, 1, 1, 15000, 15000), (4, 4, 2, 10000, 20000), (4, 5, 1, 25000, 25000),
(5, 3, 1, 35000, 35000), (5, 6, 2, 30000, 60000),
(6, 2, 2, 20000, 40000), (6, 8, 1, 40000, 40000);

-- Hóa đơn 12 ngày trước
INSERT INTO hoa_don (ban_id, nhan_vien_id, ngay_tao, tong_tien, vat, thanh_tien, trang_thai) VALUES
(2, 3, DATE_SUB(NOW(), INTERVAL 12 DAY) + INTERVAL 8 HOUR, 55000, 5500, 60500, 'da_thanh_toan'),
(3, 2, DATE_SUB(NOW(), INTERVAL 12 DAY) + INTERVAL 11 HOUR, 80000, 8000, 88000, 'da_thanh_toan'),
(6, 3, DATE_SUB(NOW(), INTERVAL 12 DAY) + INTERVAL 17 HOUR, 150000, 15000, 165000, 'da_thanh_toan');

INSERT INTO chi_tiet_hoa_don (hoa_don_id, mon_an_id, so_luong, don_gia, thanh_tien) VALUES
(7, 2, 1, 20000, 20000), (7, 5, 1, 25000, 25000), (7, 4, 1, 10000, 10000),
(8, 3, 1, 35000, 35000), (8, 7, 1, 35000, 35000), (8, 8, 1, 40000, 40000),
(9, 3, 2, 35000, 70000), (9, 6, 2, 30000, 60000), (9, 8, 1, 40000, 40000);

-- Hóa đơn 11 ngày trước
INSERT INTO hoa_don (ban_id, nhan_vien_id, ngay_tao, tong_tien, vat, thanh_tien, trang_thai) VALUES
(1, 2, DATE_SUB(NOW(), INTERVAL 11 DAY) + INTERVAL 10 HOUR, 45000, 4500, 49500, 'da_thanh_toan'),
(4, 2, DATE_SUB(NOW(), INTERVAL 11 DAY) + INTERVAL 13 HOUR, 70000, 7000, 77000, 'da_thanh_toan');

INSERT INTO chi_tiet_hoa_don (hoa_don_id, mon_an_id, so_luong, don_gia, thanh_tien) VALUES
(10, 1, 2, 15000, 30000), (10, 4, 1, 10000, 10000), (10, 5, 1, 25000, 25000),
(11, 2, 2, 20000, 40000), (11, 6, 1, 30000, 30000);

-- Hóa đơn 10 ngày trước
INSERT INTO hoa_don (ban_id, nhan_vien_id, ngay_tao, tong_tien, vat, thanh_tien, trang_thai) VALUES
(2, 3, DATE_SUB(NOW(), INTERVAL 10 DAY) + INTERVAL 9 HOUR, 60000, 6000, 66000, 'da_thanh_toan'),
(3, 2, DATE_SUB(NOW(), INTERVAL 10 DAY) + INTERVAL 12 HOUR, 110000, 11000, 121000, 'da_thanh_toan'),
(5, 3, DATE_SUB(NOW(), INTERVAL 10 DAY) + INTERVAL 15 HOUR, 50000, 5000, 55000, 'da_thanh_toan');

INSERT INTO chi_tiet_hoa_don (hoa_don_id, mon_an_id, so_luong, don_gia, thanh_tien) VALUES
(12, 2, 1, 20000, 20000), (12, 5, 1, 25000, 25000), (12, 8, 1, 40000, 40000),
(13, 3, 2, 35000, 70000), (13, 7, 1, 35000, 35000), (13, 6, 1, 30000, 30000),
(14, 1, 2, 15000, 30000), (14, 4, 2, 10000, 20000);

-- Hóa đơn 9 ngày trước
INSERT INTO hoa_don (ban_id, nhan_vien_id, ngay_tao, tong_tien, vat, thanh_tien, trang_thai) VALUES
(1, 2, DATE_SUB(NOW(), INTERVAL 9 DAY) + INTERVAL 8 HOUR, 75000, 7500, 82500, 'da_thanh_toan'),
(4, 3, DATE_SUB(NOW(), INTERVAL 9 DAY) + INTERVAL 14 HOUR, 85000, 8500, 93500, 'da_thanh_toan');

INSERT INTO chi_tiet_hoa_don (hoa_don_id, mon_an_id, so_luong, don_gia, thanh_tien) VALUES
(15, 3, 1, 35000, 35000), (15, 6, 1, 30000, 30000), (15, 7, 1, 35000, 35000),
(16, 2, 2, 20000, 40000), (16, 5, 1, 25000, 25000), (16, 8, 1, 40000, 40000);

-- Hóa đơn 8 ngày trước
INSERT INTO hoa_don (ban_id, nhan_vien_id, ngay_tao, tong_tien, vat, thanh_tien, trang_thai) VALUES
(2, 2, DATE_SUB(NOW(), INTERVAL 8 DAY) + INTERVAL 10 HOUR, 50000, 5000, 55000, 'da_thanh_toan'),
(3, 3, DATE_SUB(NOW(), INTERVAL 8 DAY) + INTERVAL 11 HOUR, 90000, 9000, 99000, 'da_thanh_toan'),
(6, 2, DATE_SUB(NOW(), INTERVAL 8 DAY) + INTERVAL 16 HOUR, 130000, 13000, 143000, 'da_thanh_toan');

INSERT INTO chi_tiet_hoa_don (hoa_don_id, mon_an_id, so_luong, don_gia, thanh_tien) VALUES
(17, 1, 2, 15000, 30000), (17, 2, 1, 20000, 20000),
(18, 3, 1, 35000, 35000), (18, 7, 1, 35000, 35000), (18, 8, 1, 40000, 40000),
(19, 3, 2, 35000, 70000), (19, 6, 2, 30000, 60000);

-- Hóa đơn 7 ngày trước
INSERT INTO hoa_don (ban_id, nhan_vien_id, ngay_tao, tong_tien, vat, thanh_tien, trang_thai) VALUES
(1, 3, DATE_SUB(NOW(), INTERVAL 7 DAY) + INTERVAL 9 HOUR, 65000, 6500, 71500, 'da_thanh_toan'),
(4, 2, DATE_SUB(NOW(), INTERVAL 7 DAY) + INTERVAL 13 HOUR, 80000, 8000, 88000, 'da_thanh_toan'),
(5, 3, DATE_SUB(NOW(), INTERVAL 7 DAY) + INTERVAL 15 HOUR, 55000, 5500, 60500, 'da_thanh_toan');

INSERT INTO chi_tiet_hoa_don (hoa_don_id, mon_an_id, so_luong, don_gia, thanh_tien) VALUES
(20, 2, 2, 20000, 40000), (20, 5, 1, 25000, 25000),
(21, 3, 1, 35000, 35000), (21, 6, 1, 30000, 30000), (21, 8, 1, 40000, 40000),
(22, 1, 1, 15000, 15000), (22, 4, 2, 10000, 20000), (22, 5, 1, 25000, 25000);

-- Hóa đơn 6 ngày trước
INSERT INTO hoa_don (ban_id, nhan_vien_id, ngay_tao, tong_tien, vat, thanh_tien, trang_thai) VALUES
(2, 2, DATE_SUB(NOW(), INTERVAL 6 DAY) + INTERVAL 8 HOUR, 70000, 7000, 77000, 'da_thanh_toan'),
(3, 3, DATE_SUB(NOW(), INTERVAL 6 DAY) + INTERVAL 12 HOUR, 100000, 10000, 110000, 'da_thanh_toan');

INSERT INTO chi_tiet_hoa_don (hoa_don_id, mon_an_id, so_luong, don_gia, thanh_tien) VALUES
(23, 2, 1, 20000, 20000), (23, 5, 1, 25000, 25000), (23, 8, 1, 40000, 40000),
(24, 3, 2, 35000, 70000), (24, 7, 1, 35000, 35000);

-- Hóa đơn 5 ngày trước
INSERT INTO hoa_don (ban_id, nhan_vien_id, ngay_tao, tong_tien, vat, thanh_tien, trang_thai) VALUES
(1, 2, DATE_SUB(NOW(), INTERVAL 5 DAY) + INTERVAL 10 HOUR, 45000, 4500, 49500, 'da_thanh_toan'),
(4, 3, DATE_SUB(NOW(), INTERVAL 5 DAY) + INTERVAL 14 HOUR, 95000, 9500, 104500, 'da_thanh_toan'),
(6, 2, DATE_SUB(NOW(), INTERVAL 5 DAY) + INTERVAL 17 HOUR, 120000, 12000, 132000, 'da_thanh_toan');

INSERT INTO chi_tiet_hoa_don (hoa_don_id, mon_an_id, so_luong, don_gia, thanh_tien) VALUES
(25, 1, 2, 15000, 30000), (25, 4, 1, 10000, 10000), (25, 5, 1, 25000, 25000),
(26, 3, 1, 35000, 35000), (26, 6, 2, 30000, 60000),
(27, 3, 2, 35000, 70000), (27, 8, 1, 40000, 40000), (27, 7, 1, 35000, 35000);

-- Hóa đơn 4 ngày trước
INSERT INTO hoa_don (ban_id, nhan_vien_id, ngay_tao, tong_tien, vat, thanh_tien, trang_thai) VALUES
(2, 3, DATE_SUB(NOW(), INTERVAL 4 DAY) + INTERVAL 9 HOUR, 60000, 6000, 66000, 'da_thanh_toan'),
(3, 2, DATE_SUB(NOW(), INTERVAL 4 DAY) + INTERVAL 11 HOUR, 85000, 8500, 93500, 'da_thanh_toan');

INSERT INTO chi_tiet_hoa_don (hoa_don_id, mon_an_id, so_luong, don_gia, thanh_tien) VALUES
(28, 2, 2, 20000, 40000), (28, 5, 1, 25000, 25000),
(29, 3, 1, 35000, 35000), (29, 7, 1, 35000, 35000), (29, 8, 1, 40000, 40000);

-- Hóa đơn 3 ngày trước
INSERT INTO hoa_don (ban_id, nhan_vien_id, ngay_tao, tong_tien, vat, thanh_tien, trang_thai) VALUES
(1, 2, DATE_SUB(NOW(), INTERVAL 3 DAY) + INTERVAL 8 HOUR, 55000, 5500, 60500, 'da_thanh_toan'),
(4, 3, DATE_SUB(NOW(), INTERVAL 3 DAY) + INTERVAL 13 HOUR, 70000, 7000, 77000, 'da_thanh_toan'),
(5, 2, DATE_SUB(NOW(), INTERVAL 3 DAY) + INTERVAL 15 HOUR, 50000, 5000, 55000, 'da_thanh_toan');

INSERT INTO chi_tiet_hoa_don (hoa_don_id, mon_an_id, so_luong, don_gia, thanh_tien) VALUES
(30, 1, 1, 15000, 15000), (30, 2, 1, 20000, 20000), (30, 5, 1, 25000, 25000),
(31, 2, 2, 20000, 40000), (31, 6, 1, 30000, 30000),
(32, 1, 2, 15000, 30000), (32, 4, 2, 10000, 20000);

-- Hóa đơn 2 ngày trước
INSERT INTO hoa_don (ban_id, nhan_vien_id, ngay_tao, tong_tien, vat, thanh_tien, trang_thai) VALUES
(2, 3, DATE_SUB(NOW(), INTERVAL 2 DAY) + INTERVAL 10 HOUR, 80000, 8000, 88000, 'da_thanh_toan'),
(3, 2, DATE_SUB(NOW(), INTERVAL 2 DAY) + INTERVAL 12 HOUR, 110000, 11000, 121000, 'da_thanh_toan'),
(6, 3, DATE_SUB(NOW(), INTERVAL 2 DAY) + INTERVAL 16 HOUR, 140000, 14000, 154000, 'da_thanh_toan');

INSERT INTO chi_tiet_hoa_don (hoa_don_id, mon_an_id, so_luong, don_gia, thanh_tien) VALUES
(33, 3, 1, 35000, 35000), (33, 6, 1, 30000, 30000), (33, 8, 1, 40000, 40000),
(34, 3, 2, 35000, 70000), (34, 7, 1, 35000, 35000), (34, 6, 1, 30000, 30000),
(35, 3, 2, 35000, 70000), (35, 6, 2, 30000, 60000), (35, 8, 1, 40000, 40000);

-- Hóa đơn 1 ngày trước
INSERT INTO hoa_don (ban_id, nhan_vien_id, ngay_tao, tong_tien, vat, thanh_tien, trang_thai) VALUES
(1, 2, DATE_SUB(NOW(), INTERVAL 1 DAY) + INTERVAL 9 HOUR, 65000, 6500, 71500, 'da_thanh_toan'),
(4, 3, DATE_SUB(NOW(), INTERVAL 1 DAY) + INTERVAL 14 HOUR, 90000, 9000, 99000, 'da_thanh_toan'),
(5, 2, DATE_SUB(NOW(), INTERVAL 1 DAY) + INTERVAL 16 HOUR, 55000, 5500, 60500, 'da_thanh_toan');

INSERT INTO chi_tiet_hoa_don (hoa_don_id, mon_an_id, so_luong, don_gia, thanh_tien) VALUES
(36, 2, 2, 20000, 40000), (36, 5, 1, 25000, 25000),
(37, 3, 1, 35000, 35000), (37, 6, 2, 30000, 60000),
(38, 1, 1, 15000, 15000), (38, 4, 2, 10000, 20000), (38, 5, 1, 25000, 25000);

