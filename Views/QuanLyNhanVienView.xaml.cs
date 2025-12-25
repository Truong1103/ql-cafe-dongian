using System.Windows;
using System.Windows.Controls;
using QLCafe.Services;

namespace QLCafe.Views
{
    public partial class QuanLyNhanVienView : UserControl
    {
        public QuanLyNhanVienView()
        {
            InitializeComponent();
            LoadData();
        }

        private void LoadData()
        {
            var nhanVien = NhanVienService.GetAll();
            DgNhanVien.ItemsSource = nhanVien;
        }

        private void BtnThem_Click(object sender, RoutedEventArgs e)
        {
            var dialog = new NhanVienDialog();
            if (dialog.ShowDialog() == true)
            {
                LoadData();
            }
        }

        private void BtnSua_Click(object sender, RoutedEventArgs e)
        {
            if (sender is Button btn && btn.Tag is int id)
            {
                var nhanVien = NhanVienService.GetById(id);
                if (nhanVien != null)
                {
                    var dialog = new NhanVienDialog(nhanVien);
                    if (dialog.ShowDialog() == true)
                    {
                        LoadData();
                    }
                }
            }
        }

        private void BtnXoa_Click(object sender, RoutedEventArgs e)
        {
            if (sender is Button btn && btn.Tag is int id)
            {
                if (MessageBox.Show("Bạn có chắc muốn xóa nhân viên này?", "Xác nhận", 
                    MessageBoxButton.YesNo, MessageBoxImage.Question) == MessageBoxResult.Yes)
                {
                    if (NhanVienService.Delete(id))
                    {
                        MessageBox.Show("Xóa thành công!", "Thông báo", MessageBoxButton.OK, MessageBoxImage.Information);
                        LoadData();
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

