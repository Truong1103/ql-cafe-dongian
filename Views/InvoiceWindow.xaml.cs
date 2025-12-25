using System.Windows;
using System.Windows.Controls;
using QLCafe.Models;

namespace QLCafe.Views
{
    public partial class InvoiceWindow : Window
    {
        private HoaDon _hoaDon;

        public InvoiceWindow(HoaDon hoaDon)
        {
            InitializeComponent();
            _hoaDon = hoaDon;
            DataContext = _hoaDon;
            DgChiTiet.ItemsSource = _hoaDon.ChiTiet;
        }

        private void BtnIn_Click(object sender, RoutedEventArgs e)
        {
            PrintDialog printDialog = new PrintDialog();
            if (printDialog.ShowDialog() == true)
            {
                printDialog.PrintVisual(this, "Hóa đơn");
                MessageBox.Show("In hóa đơn thành công!", "Thông báo", MessageBoxButton.OK, MessageBoxImage.Information);
            }
        }
    }
}

