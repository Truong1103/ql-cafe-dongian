using System.Windows;
using QLCafe.Models;
using QLCafe.Services;

namespace QLCafe.Views
{
    public partial class BanDialog : Window
    {
        private Ban _ban;

        public BanDialog(Ban ban = null)
        {
            InitializeComponent();
            _ban = ban;
            
            if (_ban != null)
            {
                TxtTenBan.Text = _ban.TenBan;
                TxtSoGhe.Text = _ban.SoGhe.ToString();
                
                foreach (var item in CmbTrangThai.Items)
                {
                    if (item is System.Windows.Controls.ComboBoxItem cbi && cbi.Tag?.ToString() == _ban.TrangThai)
                    {
                        CmbTrangThai.SelectedItem = item;
                        break;
                    }
                }
            }
            else
            {
                CmbTrangThai.SelectedIndex = 0;
                TxtSoGhe.Text = "4";
            }
        }

        private void BtnLuu_Click(object sender, RoutedEventArgs e)
        {
            if (string.IsNullOrWhiteSpace(TxtTenBan.Text))
            {
                MessageBox.Show("Vui lòng nhập tên bàn!", "Thông báo", MessageBoxButton.OK, MessageBoxImage.Warning);
                return;
            }

            if (!int.TryParse(TxtSoGhe.Text, out int soGhe) || soGhe <= 0)
            {
                MessageBox.Show("Vui lòng nhập số ghế hợp lệ!", "Thông báo", MessageBoxButton.OK, MessageBoxImage.Warning);
                return;
            }

            var trangThai = (CmbTrangThai.SelectedItem as System.Windows.Controls.ComboBoxItem)?.Tag?.ToString() ?? "trong";

            if (_ban == null)
            {
                _ban = new Ban
                {
                    TenBan = TxtTenBan.Text,
                    SoGhe = soGhe,
                    TrangThai = trangThai
                };

                if (BanService.Add(_ban))
                {
                    MessageBox.Show("Thêm bàn thành công!", "Thông báo", MessageBoxButton.OK, MessageBoxImage.Information);
                    DialogResult = true;
                }
                else
                {
                    MessageBox.Show("Thêm bàn thất bại!", "Lỗi", MessageBoxButton.OK, MessageBoxImage.Error);
                }
            }
            else
            {
                _ban.TenBan = TxtTenBan.Text;
                _ban.SoGhe = soGhe;
                _ban.TrangThai = trangThai;

                if (BanService.Update(_ban))
                {
                    MessageBox.Show("Cập nhật bàn thành công!", "Thông báo", MessageBoxButton.OK, MessageBoxImage.Information);
                    DialogResult = true;
                }
                else
                {
                    MessageBox.Show("Cập nhật bàn thất bại!", "Lỗi", MessageBoxButton.OK, MessageBoxImage.Error);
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

