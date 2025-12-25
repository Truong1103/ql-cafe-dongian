using System;
using System.Collections.Generic;
using System.Data;
using MySql.Data.MySqlClient;
using QLCafe.Database;
using QLCafe.Models;

namespace QLCafe.Services
{
    public class HoaDonService
    {
        public static int CreateHoaDon(int banId, int nhanVienId)
        {
            string query = @"INSERT INTO hoa_don (ban_id, nhan_vien_id, trang_thai) 
                           VALUES (@banId, @nhanVienId, 'chua_thanh_toan');
                           SELECT LAST_INSERT_ID();";
            var parameters = new MySqlParameter[]
            {
                new MySqlParameter("@banId", banId),
                new MySqlParameter("@nhanVienId", nhanVienId)
            };
            var result = DatabaseHelper.ExecuteScalar(query, parameters);
            return Convert.ToInt32(result);
        }

        public static bool AddChiTiet(int hoaDonId, int monAnId, int soLuong, decimal donGia)
        {
            decimal thanhTien = soLuong * donGia;
            string query = @"INSERT INTO chi_tiet_hoa_don (hoa_don_id, mon_an_id, so_luong, don_gia, thanh_tien) 
                           VALUES (@hoaDonId, @monAnId, @soLuong, @donGia, @thanhTien)";
            var parameters = new MySqlParameter[]
            {
                new MySqlParameter("@hoaDonId", hoaDonId),
                new MySqlParameter("@monAnId", monAnId),
                new MySqlParameter("@soLuong", soLuong),
                new MySqlParameter("@donGia", donGia),
                new MySqlParameter("@thanhTien", thanhTien)
            };
            if (DatabaseHelper.ExecuteNonQuery(query, parameters) > 0)
            {
                UpdateTongTien(hoaDonId);
                return true;
            }
            return false;
        }

        public static bool UpdateChiTiet(int chiTietId, int soLuong)
        {
            string query = @"UPDATE chi_tiet_hoa_don 
                           SET so_luong = @soLuong, thanh_tien = so_luong * don_gia 
                           WHERE id = @id";
            var parameters = new MySqlParameter[]
            {
                new MySqlParameter("@id", chiTietId),
                new MySqlParameter("@soLuong", soLuong)
            };
            if (DatabaseHelper.ExecuteNonQuery(query, parameters) > 0)
            {
                var chiTiet = GetChiTietById(chiTietId);
                if (chiTiet != null)
                {
                    UpdateTongTien(chiTiet.HoaDonId);
                }
                return true;
            }
            return false;
        }

        public static bool DeleteChiTiet(int chiTietId)
        {
            string query = "SELECT hoa_don_id FROM chi_tiet_hoa_don WHERE id = @id";
            var dt = DatabaseHelper.ExecuteQuery(query, new MySqlParameter("@id", chiTietId));
            int hoaDonId = 0;
            if (dt.Rows.Count > 0)
            {
                hoaDonId = Convert.ToInt32(dt.Rows[0]["hoa_don_id"]);
            }

            query = "DELETE FROM chi_tiet_hoa_don WHERE id = @id";
            if (DatabaseHelper.ExecuteNonQuery(query, new MySqlParameter("@id", chiTietId)) > 0)
            {
                if (hoaDonId > 0)
                {
                    UpdateTongTien(hoaDonId);
                }
                return true;
            }
            return false;
        }

        private static void UpdateTongTien(int hoaDonId)
        {
            string query = @"UPDATE hoa_don 
                           SET tong_tien = (SELECT COALESCE(SUM(thanh_tien), 0) FROM chi_tiet_hoa_don WHERE hoa_don_id = @id),
                               vat = (SELECT COALESCE(SUM(thanh_tien), 0) FROM chi_tiet_hoa_don WHERE hoa_don_id = @id) * 0.1,
                               thanh_tien = (SELECT COALESCE(SUM(thanh_tien), 0) FROM chi_tiet_hoa_don WHERE hoa_don_id = @id) * 1.1
                           WHERE id = @id";
            DatabaseHelper.ExecuteNonQuery(query, new MySqlParameter("@id", hoaDonId));
        }

        public static HoaDon GetByBanId(int banId)
        {
            string query = @"SELECT h.*, b.ten_ban, nv.ho_ten 
                           FROM hoa_don h
                           INNER JOIN ban b ON h.ban_id = b.id
                           INNER JOIN nhan_vien nv ON h.nhan_vien_id = nv.id
                           WHERE h.ban_id = @banId AND h.trang_thai = 'chua_thanh_toan'
                           ORDER BY h.id DESC LIMIT 1";
            var dt = DatabaseHelper.ExecuteQuery(query, new MySqlParameter("@banId", banId));
            if (dt.Rows.Count > 0)
            {
                var row = dt.Rows[0];
                var hoaDon = new HoaDon
                {
                    Id = Convert.ToInt32(row["id"]),
                    BanId = Convert.ToInt32(row["ban_id"]),
                    TenBan = row["ten_ban"].ToString(),
                    NhanVienId = Convert.ToInt32(row["nhan_vien_id"]),
                    TenNhanVien = row["ho_ten"].ToString(),
                    NgayTao = Convert.ToDateTime(row["ngay_tao"]),
                    TongTien = Convert.ToDecimal(row["tong_tien"]),
                    VAT = Convert.ToDecimal(row["vat"]),
                    ThanhTien = Convert.ToDecimal(row["thanh_tien"]),
                    TrangThai = row["trang_thai"].ToString()
                };
                hoaDon.ChiTiet = GetChiTietByHoaDonId(hoaDon.Id);
                return hoaDon;
            }
            return null;
        }

        public static List<ChiTietHoaDon> GetChiTietByHoaDonId(int hoaDonId)
        {
            var list = new List<ChiTietHoaDon>();
            string query = @"SELECT ct.*, m.ten_mon 
                           FROM chi_tiet_hoa_don ct
                           INNER JOIN mon_an m ON ct.mon_an_id = m.id
                           WHERE ct.hoa_don_id = @hoaDonId";
            var dt = DatabaseHelper.ExecuteQuery(query, new MySqlParameter("@hoaDonId", hoaDonId));
            foreach (DataRow row in dt.Rows)
            {
                list.Add(new ChiTietHoaDon
                {
                    Id = Convert.ToInt32(row["id"]),
                    HoaDonId = Convert.ToInt32(row["hoa_don_id"]),
                    MonAnId = Convert.ToInt32(row["mon_an_id"]),
                    TenMon = row["ten_mon"].ToString(),
                    SoLuong = Convert.ToInt32(row["so_luong"]),
                    DonGia = Convert.ToDecimal(row["don_gia"]),
                    ThanhTien = Convert.ToDecimal(row["thanh_tien"])
                });
            }
            return list;
        }

        public static ChiTietHoaDon GetChiTietById(int id)
        {
            string query = @"SELECT ct.*, m.ten_mon 
                           FROM chi_tiet_hoa_don ct
                           INNER JOIN mon_an m ON ct.mon_an_id = m.id
                           WHERE ct.id = @id";
            var dt = DatabaseHelper.ExecuteQuery(query, new MySqlParameter("@id", id));
            if (dt.Rows.Count > 0)
            {
                var row = dt.Rows[0];
                return new ChiTietHoaDon
                {
                    Id = Convert.ToInt32(row["id"]),
                    HoaDonId = Convert.ToInt32(row["hoa_don_id"]),
                    MonAnId = Convert.ToInt32(row["mon_an_id"]),
                    TenMon = row["ten_mon"].ToString(),
                    SoLuong = Convert.ToInt32(row["so_luong"]),
                    DonGia = Convert.ToDecimal(row["don_gia"]),
                    ThanhTien = Convert.ToDecimal(row["thanh_tien"])
                };
            }
            return null;
        }

        public static bool ThanhToan(int hoaDonId)
        {
            string query = @"UPDATE hoa_don 
                           SET trang_thai = 'da_thanh_toan' 
                           WHERE id = @id";
            if (DatabaseHelper.ExecuteNonQuery(query, new MySqlParameter("@id", hoaDonId)) > 0)
            {
                var hoaDon = GetById(hoaDonId);
                if (hoaDon != null)
                {
                    BanService.UpdateTrangThai(hoaDon.BanId, "trong");
                }
                return true;
            }
            return false;
        }

        public static HoaDon GetById(int id)
        {
            string query = @"SELECT h.*, b.ten_ban, nv.ho_ten 
                           FROM hoa_don h
                           INNER JOIN ban b ON h.ban_id = b.id
                           INNER JOIN nhan_vien nv ON h.nhan_vien_id = nv.id
                           WHERE h.id = @id";
            var dt = DatabaseHelper.ExecuteQuery(query, new MySqlParameter("@id", id));
            if (dt.Rows.Count > 0)
            {
                var row = dt.Rows[0];
                var hoaDon = new HoaDon
                {
                    Id = Convert.ToInt32(row["id"]),
                    BanId = Convert.ToInt32(row["ban_id"]),
                    TenBan = row["ten_ban"].ToString(),
                    NhanVienId = Convert.ToInt32(row["nhan_vien_id"]),
                    TenNhanVien = row["ho_ten"].ToString(),
                    NgayTao = Convert.ToDateTime(row["ngay_tao"]),
                    TongTien = Convert.ToDecimal(row["tong_tien"]),
                    VAT = Convert.ToDecimal(row["vat"]),
                    ThanhTien = Convert.ToDecimal(row["thanh_tien"]),
                    TrangThai = row["trang_thai"].ToString()
                };
                hoaDon.ChiTiet = GetChiTietByHoaDonId(hoaDon.Id);
                return hoaDon;
            }
            return null;
        }

        public static List<HoaDon> GetHoaDonByDate(DateTime fromDate, DateTime toDate)
        {
            var list = new List<HoaDon>();
            string query = @"SELECT h.*, b.ten_ban, nv.ho_ten 
                           FROM hoa_don h
                           INNER JOIN ban b ON h.ban_id = b.id
                           INNER JOIN nhan_vien nv ON h.nhan_vien_id = nv.id
                           WHERE DATE(h.ngay_tao) BETWEEN @fromDate AND @toDate 
                           AND h.trang_thai = 'da_thanh_toan'
                           ORDER BY h.ngay_tao DESC";
            var parameters = new MySqlParameter[]
            {
                new MySqlParameter("@fromDate", fromDate.Date),
                new MySqlParameter("@toDate", toDate.Date)
            };
            var dt = DatabaseHelper.ExecuteQuery(query, parameters);
            foreach (DataRow row in dt.Rows)
            {
                var hoaDon = new HoaDon
                {
                    Id = Convert.ToInt32(row["id"]),
                    BanId = Convert.ToInt32(row["ban_id"]),
                    TenBan = row["ten_ban"].ToString(),
                    NhanVienId = Convert.ToInt32(row["nhan_vien_id"]),
                    TenNhanVien = row["ho_ten"].ToString(),
                    NgayTao = Convert.ToDateTime(row["ngay_tao"]),
                    TongTien = Convert.ToDecimal(row["tong_tien"]),
                    VAT = Convert.ToDecimal(row["vat"]),
                    ThanhTien = Convert.ToDecimal(row["thanh_tien"]),
                    TrangThai = row["trang_thai"].ToString()
                };
                hoaDon.ChiTiet = GetChiTietByHoaDonId(hoaDon.Id);
                list.Add(hoaDon);
            }
            return list;
        }
    }
}

