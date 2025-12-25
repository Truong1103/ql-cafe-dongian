using System.Windows;

namespace QLCafe.Views
{
    public partial class SoLuongDialog : Window
    {
        public int SoLuong { get; set; }

        public SoLuongDialog(int soLuongHienTai = 1)
        {
            InitializeComponent();
            TxtSoLuong.Text = soLuongHienTai.ToString();
            TxtSoLuong.SelectAll();
            TxtSoLuong.Focus();
        }

        private void BtnOK_Click(object sender, RoutedEventArgs e)
        {
            if (int.TryParse(TxtSoLuong.Text, out int soLuong) && soLuong > 0)
            {
                SoLuong = soLuong;
                DialogResult = true;
                Close();
            }
            else
            {
                MessageBox.Show("Vui lòng nhập số lượng hợp lệ!", "Thông báo", MessageBoxButton.OK, MessageBoxImage.Warning);
            }
        }

        private void BtnHuy_Click(object sender, RoutedEventArgs e)
        {
            DialogResult = false;
            Close();
        }
    }
}

