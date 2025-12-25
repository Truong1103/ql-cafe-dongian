using System;
using System.Collections.Generic;
using System.Data;
using MySql.Data.MySqlClient;
using QLCafe.Database;
using QLCafe.Models;

namespace QLCafe.Services
{
    public class BanService
    {
        public static List<Ban> GetAll()
        {
            var list = new List<Ban>();
            string query = "SELECT * FROM ban ORDER BY ten_ban";
            var dt = DatabaseHelper.ExecuteQuery(query);
            foreach (DataRow row in dt.Rows)
            {
                list.Add(new Ban
                {
                    Id = Convert.ToInt32(row["id"]),
                    TenBan = row["ten_ban"].ToString(),
                    TrangThai = row["trang_thai"].ToString(),
                    SoGhe = Convert.ToInt32(row["so_ghe"])
                });
            }
            return list;
        }

        public static Ban GetById(int id)
        {
            string query = "SELECT * FROM ban WHERE id = @id";
            var dt = DatabaseHelper.ExecuteQuery(query, new MySqlParameter("@id", id));
            if (dt.Rows.Count > 0)
            {
                var row = dt.Rows[0];
                return new Ban
                {
                    Id = Convert.ToInt32(row["id"]),
                    TenBan = row["ten_ban"].ToString(),
                    TrangThai = row["trang_thai"].ToString(),
                    SoGhe = Convert.ToInt32(row["so_ghe"])
                };
            }
            return null;
        }

        public static bool Add(Ban ban)
        {
            string query = "INSERT INTO ban (ten_ban, trang_thai, so_ghe) VALUES (@tenBan, @trangThai, @soGhe)";
            var parameters = new MySqlParameter[]
            {
                new MySqlParameter("@tenBan", ban.TenBan),
                new MySqlParameter("@trangThai", ban.TrangThai),
                new MySqlParameter("@soGhe", ban.SoGhe)
            };
            return DatabaseHelper.ExecuteNonQuery(query, parameters) > 0;
        }

        public static bool Update(Ban ban)
        {
            string query = "UPDATE ban SET ten_ban = @tenBan, trang_thai = @trangThai, so_ghe = @soGhe WHERE id = @id";
            var parameters = new MySqlParameter[]
            {
                new MySqlParameter("@id", ban.Id),
                new MySqlParameter("@tenBan", ban.TenBan),
                new MySqlParameter("@trangThai", ban.TrangThai),
                new MySqlParameter("@soGhe", ban.SoGhe)
            };
            return DatabaseHelper.ExecuteNonQuery(query, parameters) > 0;
        }

        public static bool Delete(int id)
        {
            string query = "DELETE FROM ban WHERE id = @id";
            return DatabaseHelper.ExecuteNonQuery(query, new MySqlParameter("@id", id)) > 0;
        }

        public static bool UpdateTrangThai(int banId, string trangThai)
        {
            string query = "UPDATE ban SET trang_thai = @trangThai WHERE id = @id";
            var parameters = new MySqlParameter[]
            {
                new MySqlParameter("@id", banId),
                new MySqlParameter("@trangThai", trangThai)
            };
            return DatabaseHelper.ExecuteNonQuery(query, parameters) > 0;
        }
    }
}

