using System;
using System.Windows;
using QLCafe.Models;
using QLCafe.Services;

namespace QLCafe.Views
{
    public partial class MonAnDialog : Window
    {
        private MonAn _monAn;

        public MonAnDialog(MonAn monAn = null)
        {
            InitializeComponent();
            _monAn = monAn;
            LoadLoaiMon();
            
            if (_monAn != null)
            {
                TxtTenMon.Text = _monAn.TenMon;
                TxtGiaBan.Text = _monAn.GiaBan.ToString();
                TxtHinhAnh.Text = _monAn.HinhAnh;
                
                foreach (var item in CmbLoaiMon.Items)
                {
                    if (item is LoaiMon lm && lm.Id == _monAn.LoaiMonId)
                    {
                        CmbLoaiMon.SelectedItem = item;
                        break;
                    }
                }

                foreach (var item in CmbTrangThai.Items)
                {
                    if (item is System.Windows.Controls.ComboBoxItem cbi && cbi.Tag?.ToString() == _monAn.TrangThai)
                    {
                        CmbTrangThai.SelectedItem = item;
                        break;
                    }
                }
            }
            else
            {
                CmbTrangThai.SelectedIndex = 0;
            }
        }

        private void LoadLoaiMon()
        {
            var loaiMon = LoaiMonService.GetAll();
            CmbLoaiMon.ItemsSource = loaiMon;
            CmbLoaiMon.DisplayMemberPath = "TenLoai";
            if (CmbLoaiMon.Items.Count > 0)
            {
                CmbLoaiMon.SelectedIndex = 0;
            }
        }

        private void BtnLuu_Click(object sender, RoutedEventArgs e)
        {
            if (string.IsNullOrWhiteSpace(TxtTenMon.Text))
            {
                MessageBox.Show("Vui lòng nhập tên món!", "Thông báo", MessageBoxButton.OK, MessageBoxImage.Warning);
                return;
            }

            if (CmbLoaiMon.SelectedItem == null)
            {
                MessageBox.Show("Vui lòng chọn loại món!", "Thông báo", MessageBoxButton.OK, MessageBoxImage.Warning);
                return;
            }

            if (!decimal.TryParse(TxtGiaBan.Text, out decimal giaBan) || giaBan <= 0)
            {
                MessageBox.Show("Vui lòng nhập giá bán hợp lệ!", "Thông báo", MessageBoxButton.OK, MessageBoxImage.Warning);
                return;
            }

            var loaiMon = CmbLoaiMon.SelectedItem as LoaiMon;
            var trangThai = (CmbTrangThai.SelectedItem as System.Windows.Controls.ComboBoxItem)?.Tag?.ToString() ?? "con_ban";

            if (_monAn == null)
            {
                _monAn = new MonAn
                {
                    TenMon = TxtTenMon.Text,
                    LoaiMonId = loaiMon.Id,
                    GiaBan = giaBan,
                    HinhAnh = TxtHinhAnh.Text,
                    TrangThai = trangThai
                };

                if (MonAnService.Add(_monAn))
                {
                    MessageBox.Show("Thêm món thành công!", "Thông báo", MessageBoxButton.OK, MessageBoxImage.Information);
                    DialogResult = true;
                }
                else
                {
                    MessageBox.Show("Thêm món thất bại!", "Lỗi", MessageBoxButton.OK, MessageBoxImage.Error);
                }
            }
            else
            {
                _monAn.TenMon = TxtTenMon.Text;
                _monAn.LoaiMonId = loaiMon.Id;
                _monAn.GiaBan = giaBan;
                _monAn.HinhAnh = TxtHinhAnh.Text;
                _monAn.TrangThai = trangThai;

                if (MonAnService.Update(_monAn))
                {
                    MessageBox.Show("Cập nhật món thành công!", "Thông báo", MessageBoxButton.OK, MessageBoxImage.Information);
                    DialogResult = true;
                }
                else
                {
                    MessageBox.Show("Cập nhật món thất bại!", "Lỗi", MessageBoxButton.OK, MessageBoxImage.Error);
                }
            }
        }

        private void BtnHuy_Click(object sender, RoutedEventArgs e)
        {
            DialogResult = false;
            Close();
        }
    }
}

