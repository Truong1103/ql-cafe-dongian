using System;
using System.Collections.Generic;

namespace QLCafe.Models
{
    public class HoaDon
    {
        public int Id { get; set; }
        public int BanId { get; set; }
        public string TenBan { get; set; }
        public int NhanVienId { get; set; }
        public string TenNhanVien { get; set; }
        public DateTime NgayTao { get; set; }
        public decimal TongTien { get; set; }
        public decimal VAT { get; set; }
        public decimal ThanhTien { get; set; }
        public string TrangThai { get; set; }
        public List<ChiTietHoaDon> ChiTiet { get; set; } = new List<ChiTietHoaDon>();
    }
}

