using System.Windows;
using System.Windows.Controls;
using QLCafe.Services;

namespace QLCafe.Views
{
    public partial class QuanLyBanView : UserControl
    {
        public QuanLyBanView()
        {
            InitializeComponent();
            LoadData();
        }

        private void LoadData()
        {
            var ban = BanService.GetAll();
            ItemsControlBan.ItemsSource = ban;
        }

        private void BtnThem_Click(object sender, RoutedEventArgs e)
        {
            var dialog = new BanDialog();
            if (dialog.ShowDialog() == true)
            {
                LoadData();
            }
        }

        private void BtnSua_Click(object sender, RoutedEventArgs e)
        {
            if (sender is Button btn && btn.Tag is int id)
            {
                var ban = BanService.GetById(id);
                if (ban != null)
                {
                    var dialog = new BanDialog(ban);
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
                if (MessageBox.Show("Bạn có chắc muốn xóa bàn này?", "Xác nhận", 
                    MessageBoxButton.YesNo, MessageBoxImage.Question) == MessageBoxResult.Yes)
                {
                    if (BanService.Delete(id))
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

