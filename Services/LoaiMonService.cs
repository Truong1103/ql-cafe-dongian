using System;
using System.Collections.Generic;
using System.Data;
using MySql.Data.MySqlClient;
using QLCafe.Database;
using QLCafe.Models;

namespace QLCafe.Services
{
    public class LoaiMonService
    {
        public static List<LoaiMon> GetAll()
        {
            var list = new List<LoaiMon>();
            string query = "SELECT * FROM loai_mon ORDER BY ten_loai";
            var dt = DatabaseHelper.ExecuteQuery(query);
            foreach (DataRow row in dt.Rows)
            {
                list.Add(new LoaiMon
                {
                    Id = Convert.ToInt32(row["id"]),
                    TenLoai = row["ten_loai"].ToString(),
                    MoTa = row["mo_ta"]?.ToString() ?? ""
                });
            }
            return list;
        }

        public static LoaiMon GetById(int id)
        {
            string query = "SELECT * FROM loai_mon WHERE id = @id";
            var dt = DatabaseHelper.ExecuteQuery(query, new MySqlParameter("@id", id));
            if (dt.Rows.Count > 0)
            {
                var row = dt.Rows[0];
                return new LoaiMon
                {
                    Id = Convert.ToInt32(row["id"]),
                    TenLoai = row["ten_loai"].ToString(),
                    MoTa = row["mo_ta"]?.ToString() ?? ""
                };
            }
            return null;
        }

        public static bool Add(LoaiMon loaiMon)
        {
            string query = "INSERT INTO loai_mon (ten_loai, mo_ta) VALUES (@tenLoai, @moTa)";
            var parameters = new MySqlParameter[]
            {
                new MySqlParameter("@tenLoai", loaiMon.TenLoai),
                new MySqlParameter("@moTa", loaiMon.MoTa ?? "")
            };
            return DatabaseHelper.ExecuteNonQuery(query, parameters) > 0;
        }

        public static bool Update(LoaiMon loaiMon)
        {
            string query = "UPDATE loai_mon SET ten_loai = @tenLoai, mo_ta = @moTa WHERE id = @id";
            var parameters = new MySqlParameter[]
            {
                new MySqlParameter("@id", loaiMon.Id),
                new MySqlParameter("@tenLoai", loaiMon.TenLoai),
                new MySqlParameter("@moTa", loaiMon.MoTa ?? "")
            };
            return DatabaseHelper.ExecuteNonQuery(query, parameters) > 0;
        }

        public static bool Delete(int id)
        {
            // Kiểm tra xem có món nào đang sử dụng loại này không
            string checkQuery = "SELECT COUNT(*) FROM mon_an WHERE loai_mon_id = @id";
            var count = DatabaseHelper.ExecuteScalar(checkQuery, new MySqlParameter("@id", id));
            if (Convert.ToInt32(count) > 0)
            {
                throw new Exception("Không thể xóa loại món này vì đang có món sử dụng!");
            }

            string query = "DELETE FROM loai_mon WHERE id = @id";
            return DatabaseHelper.ExecuteNonQuery(query, new MySqlParameter("@id", id)) > 0;
        }
    }
}

