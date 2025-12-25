using System;
using System.Windows;
using System.Windows.Controls;
using QLCafe.Models;
using QLCafe.Services;

namespace QLCafe.Views
{
    public partial class ThanhToanView : UserControl
    {
        private int _currentBanId = 0;
        private HoaDon _currentHoaDon = null;

        public ThanhToanView()
        {
            InitializeComponent();
            LoadData();
        }

        private void LoadData()
        {
            var ban = BanService.GetAll();
            ItemsControlBan.ItemsSource = ban;
        }

        private void BanCard_Click(object sender, System.Windows.Input.MouseButtonEventArgs e)
        {
            if (sender is Border border && border.DataContext is Ban ban)
            {
                _currentBanId = ban.Id;
                LoadHoaDon();
            }
        }

        private void LoadHoaDon()
        {
            _currentHoaDon = HoaDonService.GetByBanId(_currentBanId);
            if (_currentHoaDon != null && _currentHoaDon.ChiTiet.Count > 0)
            {
                DgChiTiet.ItemsSource = _currentHoaDon.ChiTiet;
                TxtTongTien.Text = $"{_currentHoaDon.TongTien:N0} đ";
                TxtVAT.Text = $"{_currentHoaDon.VAT:N0} đ";
                TxtThanhTien.Text = $"{_currentHoaDon.ThanhTien:N0} đ";
            }
            else
            {
                DgChiTiet.ItemsSource = null;
                TxtTongTien.Text = "0 đ";
                TxtVAT.Text = "0 đ";
                TxtThanhTien.Text = "0 đ";
            }
        }

        private void BtnThanhToan_Click(object sender, RoutedEventArgs e)
        {
            if (_currentHoaDon == null)
            {
                MessageBox.Show("Vui lòng chọn bàn có đơn hàng!", "Thông báo", MessageBoxButton.OK, MessageBoxImage.Warning);
                return;
            }

            if (_currentHoaDon.ChiTiet.Count == 0)
            {
                MessageBox.Show("Đơn hàng trống!", "Thông báo", MessageBoxButton.OK, MessageBoxImage.Warning);
                return;
            }

            if (MessageBox.Show($"Xác nhận thanh toán cho {_currentHoaDon.TenBan}?\nTổng tiền: {_currentHoaDon.ThanhTien:N0} đ", 
                "Xác nhận thanh toán", MessageBoxButton.YesNo, MessageBoxImage.Question) == MessageBoxResult.Yes)
            {
                try
                {
                    if (HoaDonService.ThanhToan(_currentHoaDon.Id))
                    {
                        MessageBox.Show("Thanh toán thành công!", "Thông báo", MessageBoxButton.OK, MessageBoxImage.Information);
                        
                        // In hóa đơn (có thể mở rộng)
                        PrintInvoice();
                        
                        LoadData();
                        _currentHoaDon = null;
                        DgChiTiet.ItemsSource = null;
                        TxtTongTien.Text = "0 đ";
                        TxtVAT.Text = "0 đ";
                        TxtThanhTien.Text = "0 đ";
                    }
                    else
                    {
                        MessageBox.Show("Thanh toán thất bại!", "Lỗi", MessageBoxButton.OK, MessageBoxImage.Error);
                    }
                }
                catch (Exception ex)
                {
                    MessageBox.Show($"Lỗi: {ex.Message}", "Lỗi", MessageBoxButton.OK, MessageBoxImage.Error);
                }
            }
        }

        private void PrintInvoice()
        {
            // Có thể mở rộng để in hóa đơn
            var invoiceWindow = new InvoiceWindow(_currentHoaDon);
            invoiceWindow.ShowDialog();
        }
    }
}

