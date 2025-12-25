using System;
using System.Collections.Generic;
using System.Linq;
using System.Windows;
using System.Windows.Controls;
using QLCafe.Models;
using QLCafe.Services;

namespace QLCafe.Views
{
    public partial class DatMonView : UserControl
    {
        private int _currentBanId = 0;
        private int _currentHoaDonId = 0;
        private List<ChiTietHoaDon> _chiTietTam = new List<ChiTietHoaDon>();

        public DatMonView()
        {
            InitializeComponent();
            LoadData();
        }

        private void LoadData()
        {
            LoadLoaiMon();
            LoadBan();
            LoadMonAn();
        }

        private void LoadLoaiMon()
        {
            var loaiMon = LoaiMonService.GetAll();
            CmbLoaiMon.Items.Clear();
            CmbLoaiMon.Items.Add(new LoaiMon { Id = 0, TenLoai = "Tất cả" });
            foreach (var lm in loaiMon)
            {
                CmbLoaiMon.Items.Add(lm);
            }
            CmbLoaiMon.DisplayMemberPath = "TenLoai";
            CmbLoaiMon.SelectedIndex = 0;
        }

        private void LoadBan()
        {
            var ban = BanService.GetAll();
            CmbBan.ItemsSource = ban;
            CmbBan.DisplayMemberPath = "TenBan";
            if (CmbBan.Items.Count > 0)
            {
                CmbBan.SelectedIndex = 0;
            }
        }

        private void LoadMonAn()
        {
            var monAn = MonAnService.GetAll().Where(m => m.TrangThai == "con_ban").ToList();
            ItemsControlMonAn.ItemsSource = monAn;
        }

        private void CmbLoaiMon_SelectionChanged(object sender, SelectionChangedEventArgs e)
        {
            FilterMonAn();
        }

        private void TxtTimKiem_TextChanged(object sender, TextChangedEventArgs e)
        {
            FilterMonAn();
        }

        private void FilterMonAn()
        {
            string keyword = TxtTimKiem?.Text ?? "";
            int? loaiMonId = null;
            
            if (CmbLoaiMon?.SelectedItem is LoaiMon selected && selected.Id > 0)
            {
                loaiMonId = selected.Id;
            }

            var monAn = MonAnService.Search(keyword, loaiMonId)
                .Where(m => m.TrangThai == "con_ban").ToList();
            ItemsControlMonAn.ItemsSource = monAn;
        }

        private void MonAnCard_Click(object sender, System.Windows.Input.MouseButtonEventArgs e)
        {
            if (sender is Border border && border.DataContext is MonAn monAn)
            {
                if (_currentBanId == 0)
                {
                    MessageBox.Show("Vui lòng chọn bàn trước!", "Thông báo", MessageBoxButton.OK, MessageBoxImage.Warning);
                    return;
                }

                // Kiểm tra xem món đã có trong đơn chưa
                var existing = _chiTietTam.FirstOrDefault(ct => ct.MonAnId == monAn.Id && ct.Id == 0);
                if (existing != null)
                {
                    existing.SoLuong++;
                    existing.ThanhTien = existing.SoLuong * existing.DonGia;
                }
                else
                {
                    // Kiểm tra xem có trong DB chưa
                    var existingInDb = _chiTietTam.FirstOrDefault(ct => ct.MonAnId == monAn.Id && ct.Id > 0);
                    if (existingInDb != null)
                    {
                        // Cần update trong DB
                        existingInDb.SoLuong++;
                        existingInDb.ThanhTien = existingInDb.SoLuong * existingInDb.DonGia;
                        if (_currentHoaDonId > 0)
                        {
                            HoaDonService.UpdateChiTiet(existingInDb.Id, existingInDb.SoLuong);
                        }
                    }
                    else
                    {
                        _chiTietTam.Add(new ChiTietHoaDon
                        {
                            Id = 0,
                            MonAnId = monAn.Id,
                            TenMon = monAn.TenMon,
                            SoLuong = 1,
                            DonGia = monAn.GiaBan,
                            ThanhTien = monAn.GiaBan
                        });
                    }
                }

                RefreshChiTiet();
            }
        }

        private void CmbBan_SelectionChanged(object sender, SelectionChangedEventArgs e)
        {
            if (CmbBan.SelectedItem is Ban ban)
            {
                _currentBanId = ban.Id;
                LoadHoaDon();
            }
        }

        private void LoadHoaDon()
        {
            var hoaDon = HoaDonService.GetByBanId(_currentBanId);
            if (hoaDon != null)
            {
                _currentHoaDonId = hoaDon.Id;
                _chiTietTam = hoaDon.ChiTiet.ToList();
            }
            else
            {
                _currentHoaDonId = 0;
                _chiTietTam.Clear();
            }
            RefreshChiTiet();
        }

        private void RefreshChiTiet()
        {
            DgChiTiet.ItemsSource = null;
            DgChiTiet.ItemsSource = _chiTietTam;

            decimal tongTien = _chiTietTam.Sum(ct => ct.ThanhTien);
            decimal vat = tongTien * 0.1m;
            decimal thanhTien = tongTien + vat;

            TxtTongTien.Text = $"{tongTien:N0} đ";
            TxtVAT.Text = $"{vat:N0} đ";
            TxtThanhTien.Text = $"{thanhTien:N0} đ";
        }

        private void BtnSuaSL_Click(object sender, RoutedEventArgs e)
        {
            if (sender is Button btn && btn.Tag is int id)
            {
                var chiTiet = _chiTietTam.FirstOrDefault(ct => ct.Id == id);
                if (chiTiet != null)
                {
                    var dialog = new SoLuongDialog(chiTiet.SoLuong);
                    if (dialog.ShowDialog() == true)
                    {
                        chiTiet.SoLuong = dialog.SoLuong;
                        chiTiet.ThanhTien = chiTiet.SoLuong * chiTiet.DonGia;
                        RefreshChiTiet();
                    }
                }
            }
        }

        private void BtnXoa_Click(object sender, RoutedEventArgs e)
        {
            if (sender is Button btn && btn.Tag is int id)
            {
                var chiTiet = _chiTietTam.FirstOrDefault(ct => ct.Id == id);
                if (chiTiet != null)
                {
                    if (id > 0)
                    {
                        // Xóa từ database
                        if (HoaDonService.DeleteChiTiet(id))
                        {
                            _chiTietTam.Remove(chiTiet);
                            RefreshChiTiet();
                        }
                    }
                    else
                    {
                        // Xóa từ danh sách tạm
                        _chiTietTam.Remove(chiTiet);
                        RefreshChiTiet();
                    }
                }
            }
        }

        private void BtnTaoDon_Click(object sender, RoutedEventArgs e)
        {
            if (_currentBanId == 0)
            {
                MessageBox.Show("Vui lòng chọn bàn!", "Thông báo", MessageBoxButton.OK, MessageBoxImage.Warning);
                return;
            }

            if (_chiTietTam.Count == 0)
            {
                MessageBox.Show("Vui lòng chọn ít nhất một món!", "Thông báo", MessageBoxButton.OK, MessageBoxImage.Warning);
                return;
            }

            try
            {
                // Tạo hoặc lấy hóa đơn
                if (_currentHoaDonId == 0)
                {
                    _currentHoaDonId = HoaDonService.CreateHoaDon(_currentBanId, MainWindow.CurrentUser.Id);
                    BanService.UpdateTrangThai(_currentBanId, "dang_phuc_vu");
                }

                // Thêm chi tiết vào database
                foreach (var ct in _chiTietTam)
                {
                    if (ct.Id == 0) // Chưa có trong DB
                    {
                        HoaDonService.AddChiTiet(_currentHoaDonId, ct.MonAnId, ct.SoLuong, ct.DonGia);
                    }
                }

                MessageBox.Show("Tạo đơn hàng thành công!", "Thông báo", MessageBoxButton.OK, MessageBoxImage.Information);
                LoadHoaDon();
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Lỗi: {ex.Message}", "Lỗi", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }
    }
}

