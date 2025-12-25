using System;
using System.Collections.Generic;
using System.Data;
using MySql.Data.MySqlClient;
using QLCafe.Database;
using QLCafe.Models;

namespace QLCafe.Services
{
    public class MonAnService
    {
        public static List<MonAn> GetAll()
        {
            var list = new List<MonAn>();
            string query = @"SELECT m.*, l.ten_loai 
                           FROM mon_an m 
                           INNER JOIN loai_mon l ON m.loai_mon_id = l.id 
                           ORDER BY m.ten_mon";
            var dt = DatabaseHelper.ExecuteQuery(query);
            foreach (DataRow row in dt.Rows)
            {
                list.Add(new MonAn
                {
                    Id = Convert.ToInt32(row["id"]),
                    TenMon = row["ten_mon"].ToString(),
                    LoaiMonId = Convert.ToInt32(row["loai_mon_id"]),
                    TenLoaiMon = row["ten_loai"].ToString(),
                    GiaBan = Convert.ToDecimal(row["gia_ban"]),
                    HinhAnh = row["hinh_anh"]?.ToString() ?? "",
                    TrangThai = row["trang_thai"].ToString(),
                    MoTa = row["mo_ta"]?.ToString() ?? ""
                });
            }
            return list;
        }

        public static List<MonAn> Search(string keyword, int? loaiMonId = null)
        {
            var list = new List<MonAn>();
            string query = @"SELECT m.*, l.ten_loai 
                           FROM mon_an m 
                           INNER JOIN loai_mon l ON m.loai_mon_id = l.id 
                           WHERE 1=1";
            var parameters = new List<MySqlParameter>();

            if (!string.IsNullOrEmpty(keyword))
            {
                query += " AND (m.ten_mon LIKE @keyword OR l.ten_loai LIKE @keyword)";
                parameters.Add(new MySqlParameter("@keyword", $"%{keyword}%"));
            }

            if (loaiMonId.HasValue)
            {
                query += " AND m.loai_mon_id = @loaiMonId";
                parameters.Add(new MySqlParameter("@loaiMonId", loaiMonId.Value));
            }

            query += " ORDER BY m.ten_mon";

            var dt = DatabaseHelper.ExecuteQuery(query, parameters.ToArray());
            foreach (DataRow row in dt.Rows)
            {
                list.Add(new MonAn
                {
                    Id = Convert.ToInt32(row["id"]),
                    TenMon = row["ten_mon"].ToString(),
                    LoaiMonId = Convert.ToInt32(row["loai_mon_id"]),
                    TenLoaiMon = row["ten_loai"].ToString(),
                    GiaBan = Convert.ToDecimal(row["gia_ban"]),
                    HinhAnh = row["hinh_anh"]?.ToString() ?? "",
                    TrangThai = row["trang_thai"].ToString(),
                    MoTa = row["mo_ta"]?.ToString() ?? ""
                });
            }
            return list;
        }

        public static MonAn GetById(int id)
        {
            string query = @"SELECT m.*, l.ten_loai 
                           FROM mon_an m 
                           INNER JOIN loai_mon l ON m.loai_mon_id = l.id 
                           WHERE m.id = @id";
            var dt = DatabaseHelper.ExecuteQuery(query, new MySqlParameter("@id", id));
            if (dt.Rows.Count > 0)
            {
                var row = dt.Rows[0];
                return new MonAn
                {
                    Id = Convert.ToInt32(row["id"]),
                    TenMon = row["ten_mon"].ToString(),
                    LoaiMonId = Convert.ToInt32(row["loai_mon_id"]),
                    TenLoaiMon = row["ten_loai"].ToString(),
                    GiaBan = Convert.ToDecimal(row["gia_ban"]),
                    HinhAnh = row["hinh_anh"]?.ToString() ?? "",
                    TrangThai = row["trang_thai"].ToString(),
                    MoTa = row["mo_ta"]?.ToString() ?? ""
                };
            }
            return null;
        }

        public static bool Add(MonAn monAn)
        {
            string query = @"INSERT INTO mon_an (ten_mon, loai_mon_id, gia_ban, hinh_anh, trang_thai, mo_ta) 
                           VALUES (@tenMon, @loaiMonId, @giaBan, @hinhAnh, @trangThai, @moTa)";
            var parameters = new MySqlParameter[]
            {
                new MySqlParameter("@tenMon", monAn.TenMon),
                new MySqlParameter("@loaiMonId", monAn.LoaiMonId),
                new MySqlParameter("@giaBan", monAn.GiaBan),
                new MySqlParameter("@hinhAnh", monAn.HinhAnh ?? ""),
                new MySqlParameter("@trangThai", monAn.TrangThai),
                new MySqlParameter("@moTa", monAn.MoTa ?? "")
            };
            return DatabaseHelper.ExecuteNonQuery(query, parameters) > 0;
        }

        public static bool Update(MonAn monAn)
        {
            string query = @"UPDATE mon_an 
                           SET ten_mon = @tenMon, loai_mon_id = @loaiMonId, gia_ban = @giaBan, 
                               hinh_anh = @hinhAnh, trang_thai = @trangThai, mo_ta = @moTa 
                           WHERE id = @id";
            var parameters = new MySqlParameter[]
            {
                new MySqlParameter("@id", monAn.Id),
                new MySqlParameter("@tenMon", monAn.TenMon),
                new MySqlParameter("@loaiMonId", monAn.LoaiMonId),
                new MySqlParameter("@giaBan", monAn.GiaBan),
                new MySqlParameter("@hinhAnh", monAn.HinhAnh ?? ""),
                new MySqlParameter("@trangThai", monAn.TrangThai),
                new MySqlParameter("@moTa", monAn.MoTa ?? "")
            };
            return DatabaseHelper.ExecuteNonQuery(query, parameters) > 0;
        }

        public static bool Delete(int id)
        {
            string query = "DELETE FROM mon_an WHERE id = @id";
            return DatabaseHelper.ExecuteNonQuery(query, new MySqlParameter("@id", id)) > 0;
        }
    }
}

