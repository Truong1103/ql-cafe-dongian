using System;
using System.Collections.Generic;
using System.Data;
using MySql.Data.MySqlClient;
using QLCafe.Database;
using QLCafe.Models;

namespace QLCafe.Services
{
    public class NhanVienService
    {
        public static List<NhanVien> GetAll()
        {
            var list = new List<NhanVien>();
            string query = "SELECT * FROM nhan_vien ORDER BY ho_ten";
            var dt = DatabaseHelper.ExecuteQuery(query);
            foreach (DataRow row in dt.Rows)
            {
                list.Add(new NhanVien
                {
                    Id = Convert.ToInt32(row["id"]),
                    HoTen = row["ho_ten"].ToString(),
                    TaiKhoan = row["tai_khoan"].ToString(),
                    MatKhau = row["mat_khau"].ToString(),
                    VaiTro = row["vai_tro"].ToString(),
                    DienThoai = row["dien_thoai"]?.ToString() ?? "",
                    Email = row["email"]?.ToString() ?? "",
                    TrangThai = row["trang_thai"].ToString()
                });
            }
            return list;
        }

        public static NhanVien GetById(int id)
        {
            string query = "SELECT * FROM nhan_vien WHERE id = @id";
            var dt = DatabaseHelper.ExecuteQuery(query, new MySqlParameter("@id", id));
            if (dt.Rows.Count > 0)
            {
                var row = dt.Rows[0];
                return new NhanVien
                {
                    Id = Convert.ToInt32(row["id"]),
                    HoTen = row["ho_ten"].ToString(),
                    TaiKhoan = row["tai_khoan"].ToString(),
                    MatKhau = row["mat_khau"].ToString(),
                    VaiTro = row["vai_tro"].ToString(),
                    DienThoai = row["dien_thoai"]?.ToString() ?? "",
                    Email = row["email"]?.ToString() ?? "",
                    TrangThai = row["trang_thai"].ToString()
                };
            }
            return null;
        }

        public static NhanVien Login(string taiKhoan, string matKhau)
        {
            string query = "SELECT * FROM nhan_vien WHERE tai_khoan = @taiKhoan AND mat_khau = @matKhau AND trang_thai = 'dang_lam'";
            var parameters = new MySqlParameter[]
            {
                new MySqlParameter("@taiKhoan", taiKhoan),
                new MySqlParameter("@matKhau", matKhau)
            };
            var dt = DatabaseHelper.ExecuteQuery(query, parameters);
            if (dt.Rows.Count > 0)
            {
                var row = dt.Rows[0];
                return new NhanVien
                {
                    Id = Convert.ToInt32(row["id"]),
                    HoTen = row["ho_ten"].ToString(),
                    TaiKhoan = row["tai_khoan"].ToString(),
                    MatKhau = row["mat_khau"].ToString(),
                    VaiTro = row["vai_tro"].ToString(),
                    DienThoai = row["dien_thoai"]?.ToString() ?? "",
                    Email = row["email"]?.ToString() ?? "",
                    TrangThai = row["trang_thai"].ToString()
                };
            }
            return null;
        }

        public static bool Add(NhanVien nhanVien)
        {
            string query = @"INSERT INTO nhan_vien (ho_ten, tai_khoan, mat_khau, vai_tro, dien_thoai, email, trang_thai) 
                           VALUES (@hoTen, @taiKhoan, @matKhau, @vaiTro, @dienThoai, @email, @trangThai)";
            var parameters = new MySqlParameter[]
            {
                new MySqlParameter("@hoTen", nhanVien.HoTen),
                new MySqlParameter("@taiKhoan", nhanVien.TaiKhoan),
                new MySqlParameter("@matKhau", nhanVien.MatKhau),
                new MySqlParameter("@vaiTro", nhanVien.VaiTro),
                new MySqlParameter("@dienThoai", nhanVien.DienThoai ?? ""),
                new MySqlParameter("@email", nhanVien.Email ?? ""),
                new MySqlParameter("@trangThai", nhanVien.TrangThai)
            };
            return DatabaseHelper.ExecuteNonQuery(query, parameters) > 0;
        }

        public static bool Update(NhanVien nhanVien)
        {
            string query = @"UPDATE nhan_vien 
                           SET ho_ten = @hoTen, tai_khoan = @taiKhoan, mat_khau = @matKhau, 
                               vai_tro = @vaiTro, dien_thoai = @dienThoai, email = @email, trang_thai = @trangThai 
                           WHERE id = @id";
            var parameters = new MySqlParameter[]
            {
                new MySqlParameter("@id", nhanVien.Id),
                new MySqlParameter("@hoTen", nhanVien.HoTen),
                new MySqlParameter("@taiKhoan", nhanVien.TaiKhoan),
                new MySqlParameter("@matKhau", nhanVien.MatKhau),
                new MySqlParameter("@vaiTro", nhanVien.VaiTro),
                new MySqlParameter("@dienThoai", nhanVien.DienThoai ?? ""),
                new MySqlParameter("@email", nhanVien.Email ?? ""),
                new MySqlParameter("@trangThai", nhanVien.TrangThai)
            };
            return DatabaseHelper.ExecuteNonQuery(query, parameters) > 0;
        }

        public static bool Delete(int id)
        {
            string query = "DELETE FROM nhan_vien WHERE id = @id";
            return DatabaseHelper.ExecuteNonQuery(query, new MySqlParameter("@id", id)) > 0;
        }
    }
}

