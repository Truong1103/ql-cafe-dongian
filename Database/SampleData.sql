-- Dữ liệu mẫu cho thống kê
-- Chạy file này sau khi đã import Schema.sql
-- Hoặc chạy trực tiếp trong phpMyAdmin

USE ql_cafe;

-- Xóa dữ liệu cũ nếu có (tùy chọn)
-- DELETE FROM chi_tiet_hoa_don;
-- DELETE FROM hoa_don;

-- Hóa đơn 14 ngày trước
INSERT INTO hoa_don (ban_id, nhan_vien_id, ngay_tao, tong_tien, vat, thanh_tien, trang_thai) VALUES
(1, 2, DATE_SUB(NOW(), INTERVAL 14 DAY) + INTERVAL 8 HOUR, 50000, 5000, 55000, 'da_thanh_toan'),
(2, 2, DATE_SUB(NOW(), INTERVAL 14 DAY) + INTERVAL 10 HOUR, 70000, 7000, 77000, 'da_thanh_toan'),
(3, 3, DATE_SUB(NOW(), INTERVAL 14 DAY) + INTERVAL 14 HOUR, 120000, 12000, 132000, 'da_thanh_toan');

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

