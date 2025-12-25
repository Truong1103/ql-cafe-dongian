using System.Windows;
using QLCafe.Models;
using QLCafe.Services;

namespace QLCafe.Views
{
    public partial class LoaiMonDialog : Window
    {
        private LoaiMon _loaiMon;

        public LoaiMonDialog(LoaiMon loaiMon = null)
        {
            InitializeComponent();
            _loaiMon = loaiMon;
            
            if (_loaiMon != null)
            {
                TxtTenLoai.Text = _loaiMon.TenLoai;
                TxtMoTa.Text = _loaiMon.MoTa;
            }
        }

        private void BtnLuu_Click(object sender, RoutedEventArgs e)
        {
            if (string.IsNullOrWhiteSpace(TxtTenLoai.Text))
            {
                MessageBox.Show("Vui lòng nhập tên loại món!", "Thông báo", MessageBoxButton.OK, MessageBoxImage.Warning);
                return;
            }

            if (_loaiMon == null)
            {
                _loaiMon = new LoaiMon
                {
                    TenLoai = TxtTenLoai.Text,
                    MoTa = TxtMoTa.Text
                };

                if (LoaiMonService.Add(_loaiMon))
                {
                    MessageBox.Show("Thêm loại món thành công!", "Thông báo", MessageBoxButton.OK, MessageBoxImage.Information);
                    DialogResult = true;
                }
                else
                {
                    MessageBox.Show("Thêm loại món thất bại!", "Lỗi", MessageBoxButton.OK, MessageBoxImage.Error);
                }
            }
            else
            {
                _loaiMon.TenLoai = TxtTenLoai.Text;
                _loaiMon.MoTa = TxtMoTa.Text;

                if (LoaiMonService.Update(_loaiMon))
                {
                    MessageBox.Show("Cập nhật loại món thành công!", "Thông báo", MessageBoxButton.OK, MessageBoxImage.Information);
                    DialogResult = true;
                }
                else
                {
                    MessageBox.Show("Cập nhật loại món thất bại!", "Lỗi", MessageBoxButton.OK, MessageBoxImage.Error);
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

