using System.Windows;
using System.Windows.Controls;
using QLCafe.Services;

namespace QLCafe.Views
{
    public partial class QuanLyLoaiMonView : UserControl
    {
        public QuanLyLoaiMonView()
        {
            InitializeComponent();
            LoadData();
        }

        private void LoadData()
        {
            var loaiMon = LoaiMonService.GetAll();
            DgLoaiMon.ItemsSource = loaiMon;
        }

        private void BtnThem_Click(object sender, RoutedEventArgs e)
        {
            var dialog = new LoaiMonDialog();
            if (dialog.ShowDialog() == true)
            {
                LoadData();
            }
        }

        private void BtnSua_Click(object sender, RoutedEventArgs e)
        {
            if (sender is Button btn && btn.Tag is int id)
            {
                var loaiMon = LoaiMonService.GetById(id);
                if (loaiMon != null)
                {
                    var dialog = new LoaiMonDialog(loaiMon);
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
                if (MessageBox.Show("Bạn có chắc muốn xóa loại món này?", "Xác nhận", 
                    MessageBoxButton.YesNo, MessageBoxImage.Question) == MessageBoxResult.Yes)
                {
                    try
                    {
                        if (LoaiMonService.Delete(id))
                        {
                            MessageBox.Show("Xóa thành công!", "Thông báo", MessageBoxButton.OK, MessageBoxImage.Information);
                            LoadData();
                        }
                        else
                        {
                            MessageBox.Show("Xóa thất bại!", "Lỗi", MessageBoxButton.OK, MessageBoxImage.Error);
                        }
                    }
                    catch (System.Exception ex)
                    {
                        MessageBox.Show(ex.Message, "Lỗi", MessageBoxButton.OK, MessageBoxImage.Error);
                    }
                }
            }
        }
    }
}

