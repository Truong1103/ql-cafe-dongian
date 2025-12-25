using System;
using System.Linq;
using System.Windows;
using System.Windows.Controls;
using QLCafe.Models;
using QLCafe.Services;

namespace QLCafe.Views
{
    public partial class QuanLyMonView : UserControl
    {
        public QuanLyMonView()
        {
            InitializeComponent();
            try
            {
                LoadData();
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Lỗi khi tải dữ liệu: {ex.Message}", "Lỗi", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        private void LoadData()
        {
            LoadLoaiMon();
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

        private void LoadMonAn()
        {
            var monAn = MonAnService.GetAll();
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

            var monAn = MonAnService.Search(keyword, loaiMonId);
            ItemsControlMonAn.ItemsSource = monAn;
        }

        private void BtnThem_Click(object sender, RoutedEventArgs e)
        {
            var dialog = new MonAnDialog();
            if (dialog.ShowDialog() == true)
            {
                LoadMonAn();
            }
        }

        private void BtnSua_Click(object sender, RoutedEventArgs e)
        {
            if (sender is Button btn && btn.Tag is int id)
            {
                var monAn = MonAnService.GetById(id);
                if (monAn != null)
                {
                    var dialog = new MonAnDialog(monAn);
                    if (dialog.ShowDialog() == true)
                    {
                        LoadMonAn();
                    }
                }
            }
        }

        private void BtnXoa_Click(object sender, RoutedEventArgs e)
        {
            if (sender is Button btn && btn.Tag is int id)
            {
                if (MessageBox.Show("Bạn có chắc muốn xóa món này?", "Xác nhận", 
                    MessageBoxButton.YesNo, MessageBoxImage.Question) == MessageBoxResult.Yes)
                {
                    if (MonAnService.Delete(id))
                    {
                        MessageBox.Show("Xóa thành công!", "Thông báo", MessageBoxButton.OK, MessageBoxImage.Information);
                        LoadMonAn();
                    }
                    else
                    {
                        MessageBox.Show("Xóa thất bại!", "Lỗi", MessageBoxButton.OK, MessageBoxImage.Error);
                    }
                }
            }
        }
    }
}

