using System;
using System.Windows;
using System.Windows.Controls;
using QLCafe.Views;

namespace QLCafe
{
    public partial class MainWindow : Window
    {
        public static Models.NhanVien CurrentUser { get; set; }

        public MainWindow()
        {
            InitializeComponent();
            ShowLogin();
        }

        private void ShowLogin()
        {
            var loginWindow = new LoginWindow();
            if (loginWindow.ShowDialog() == true)
            {
                CurrentUser = loginWindow.LoggedInUser;
                DataContext = this;
                UpdateUserDisplay();
                LoadDefaultView();
            }
            else
            {
                Application.Current.Shutdown();
            }
        }

        private void LoadDefaultView()
        {
            ContentArea.Content = new QuanLyBanView();
        }

        private void BtnQuanLyMon_Click(object sender, RoutedEventArgs e)
        {
            try
            {
                ContentArea.Content = new QuanLyMonView();
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Lỗi khi tải Quản lý món: {ex.Message}", "Lỗi", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        private void BtnQuanLyLoaiMon_Click(object sender, RoutedEventArgs e)
        {
            try
            {
                if (CurrentUser?.VaiTro == "quan_ly")
                {
                    ContentArea.Content = new QuanLyLoaiMonView();
                }
                else
                {
                    MessageBox.Show("Chỉ quản lý mới có quyền truy cập chức năng này!", "Thông báo", MessageBoxButton.OK, MessageBoxImage.Warning);
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Lỗi: {ex.Message}", "Lỗi", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        private void BtnQuanLyBan_Click(object sender, RoutedEventArgs e)
        {
            try
            {
                ContentArea.Content = new QuanLyBanView();
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Lỗi khi tải Quản lý bàn: {ex.Message}", "Lỗi", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        private void BtnDatMon_Click(object sender, RoutedEventArgs e)
        {
            try
            {
                ContentArea.Content = new DatMonView();
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Lỗi khi tải Đặt món: {ex.Message}", "Lỗi", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        private void BtnQuanLyNhanVien_Click(object sender, RoutedEventArgs e)
        {
            try
            {
                if (CurrentUser?.VaiTro == "quan_ly")
                {
                    ContentArea.Content = new QuanLyNhanVienView();
                }
                else
                {
                    MessageBox.Show("Chỉ quản lý mới có quyền truy cập chức năng này!", "Thông báo", MessageBoxButton.OK, MessageBoxImage.Warning);
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Lỗi: {ex.Message}", "Lỗi", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        private void BtnThanhToan_Click(object sender, RoutedEventArgs e)
        {
            try
            {
                ContentArea.Content = new ThanhToanView();
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Lỗi khi tải Thanh toán: {ex.Message}", "Lỗi", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        private void BtnThongKe_Click(object sender, RoutedEventArgs e)
        {
            try
            {
                if (CurrentUser?.VaiTro == "quan_ly")
                {
                    ContentArea.Content = new ThongKeView();
                }
                else
                {
                    MessageBox.Show("Chỉ quản lý mới có quyền truy cập chức năng này!", "Thông báo", MessageBoxButton.OK, MessageBoxImage.Warning);
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Lỗi: {ex.Message}", "Lỗi", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        private void BtnDangXuat_Click(object sender, RoutedEventArgs e)
        {
            if (MessageBox.Show("Bạn có chắc muốn đăng xuất?", "Xác nhận", MessageBoxButton.YesNo, MessageBoxImage.Question) == MessageBoxResult.Yes)
            {
                CurrentUser = null;
                ShowLogin();
            }
        }

        private void UpdateUserDisplay()
        {
            if (CurrentUser != null && TxtCurrentUser != null)
            {
                TxtCurrentUser.Text = $"Người dùng: {CurrentUser.HoTen}";
            }
        }
    }
}

