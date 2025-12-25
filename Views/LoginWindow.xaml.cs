using System.Windows;
using QLCafe.Services;
using QLCafe.Database;

namespace QLCafe.Views
{
    public partial class LoginWindow : Window
    {
        public Models.NhanVien LoggedInUser { get; set; }

        public LoginWindow()
        {
            InitializeComponent();
            
            // Test database connection
            if (!DatabaseHelper.TestConnection())
            {
                MessageBox.Show("Không thể kết nối đến database. Vui lòng kiểm tra XAMPP và MySQL!", 
                    "Lỗi kết nối", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        private void BtnDangNhap_Click(object sender, RoutedEventArgs e)
        {
            string taiKhoan = TxtTaiKhoan.Text.Trim();
            string matKhau = TxtMatKhau.Password;

            if (string.IsNullOrEmpty(taiKhoan) || string.IsNullOrEmpty(matKhau))
            {
                ShowError("Vui lòng nhập đầy đủ thông tin!");
                return;
            }

            var nhanVien = NhanVienService.Login(taiKhoan, matKhau);
            if (nhanVien != null)
            {
                LoggedInUser = nhanVien;
                DialogResult = true;
                Close();
            }
            else
            {
                ShowError("Tài khoản hoặc mật khẩu không đúng!");
            }
        }

        private void ShowError(string message)
        {
            TxtError.Text = message;
            TxtError.Visibility = Visibility.Visible;
        }
    }
}

