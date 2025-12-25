using System.Windows;
using QLCafe.Models;
using QLCafe.Services;

namespace QLCafe.Views
{
    public partial class NhanVienDialog : Window
    {
        private NhanVien _nhanVien;

        public NhanVienDialog(NhanVien nhanVien = null)
        {
            InitializeComponent();
            _nhanVien = nhanVien;
            
            if (_nhanVien != null)
            {
                TxtHoTen.Text = _nhanVien.HoTen;
                TxtTaiKhoan.Text = _nhanVien.TaiKhoan;
                TxtDienThoai.Text = _nhanVien.DienThoai;
                TxtEmail.Text = _nhanVien.Email;
                
                foreach (var item in CmbVaiTro.Items)
                {
                    if (item is System.Windows.Controls.ComboBoxItem cbi && cbi.Tag?.ToString() == _nhanVien.VaiTro)
                    {
                        CmbVaiTro.SelectedItem = item;
                        break;
                    }
                }

                foreach (var item in CmbTrangThai.Items)
                {
                    if (item is System.Windows.Controls.ComboBoxItem cbi && cbi.Tag?.ToString() == _nhanVien.TrangThai)
                    {
                        CmbTrangThai.SelectedItem = item;
                        break;
                    }
                }
            }
            else
            {
                CmbVaiTro.SelectedIndex = 0;
                CmbTrangThai.SelectedIndex = 0;
            }
        }

        private void BtnLuu_Click(object sender, RoutedEventArgs e)
        {
            if (string.IsNullOrWhiteSpace(TxtHoTen.Text))
            {
                MessageBox.Show("Vui lòng nhập họ tên!", "Thông báo", MessageBoxButton.OK, MessageBoxImage.Warning);
                return;
            }

            if (string.IsNullOrWhiteSpace(TxtTaiKhoan.Text))
            {
                MessageBox.Show("Vui lòng nhập tài khoản!", "Thông báo", MessageBoxButton.OK, MessageBoxImage.Warning);
                return;
            }

            string matKhau = TxtMatKhau.Password;
            if (_nhanVien == null && string.IsNullOrEmpty(matKhau))
            {
                MessageBox.Show("Vui lòng nhập mật khẩu!", "Thông báo", MessageBoxButton.OK, MessageBoxImage.Warning);
                return;
            }

            var vaiTro = (CmbVaiTro.SelectedItem as System.Windows.Controls.ComboBoxItem)?.Tag?.ToString() ?? "nhan_vien";
            var trangThai = (CmbTrangThai.SelectedItem as System.Windows.Controls.ComboBoxItem)?.Tag?.ToString() ?? "dang_lam";

            if (_nhanVien == null)
            {
                _nhanVien = new NhanVien
                {
                    HoTen = TxtHoTen.Text,
                    TaiKhoan = TxtTaiKhoan.Text,
                    MatKhau = matKhau,
                    VaiTro = vaiTro,
                    DienThoai = TxtDienThoai.Text,
                    Email = TxtEmail.Text,
                    TrangThai = trangThai
                };

                if (NhanVienService.Add(_nhanVien))
                {
                    MessageBox.Show("Thêm nhân viên thành công!", "Thông báo", MessageBoxButton.OK, MessageBoxImage.Information);
                    DialogResult = true;
                }
                else
                {
                    MessageBox.Show("Thêm nhân viên thất bại!", "Lỗi", MessageBoxButton.OK, MessageBoxImage.Error);
                }
            }
            else
            {
                _nhanVien.HoTen = TxtHoTen.Text;
                _nhanVien.TaiKhoan = TxtTaiKhoan.Text;
                if (!string.IsNullOrEmpty(matKhau))
                {
                    _nhanVien.MatKhau = matKhau;
                }
                _nhanVien.VaiTro = vaiTro;
                _nhanVien.DienThoai = TxtDienThoai.Text;
                _nhanVien.Email = TxtEmail.Text;
                _nhanVien.TrangThai = trangThai;

                if (NhanVienService.Update(_nhanVien))
                {
                    MessageBox.Show("Cập nhật nhân viên thành công!", "Thông báo", MessageBoxButton.OK, MessageBoxImage.Information);
                    DialogResult = true;
                }
                else
                {
                    MessageBox.Show("Cập nhật nhân viên thất bại!", "Lỗi", MessageBoxButton.OK, MessageBoxImage.Error);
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

