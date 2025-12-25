using System;
using System.Collections.Generic;
using System.Linq;
using System.Windows;
using System.Windows.Controls;
using LiveCharts;
using LiveCharts.Wpf;
using QLCafe.Services;

namespace QLCafe.Views
{
    public partial class ThongKeView : UserControl
    {
        public SeriesCollection SeriesCollection { get; set; }
        public SeriesCollection PieSeriesCollection { get; set; }

        public ThongKeView()
        {
            InitializeComponent();
            DataContext = this;
            DpFromDate.SelectedDate = DateTime.Now.AddDays(-7);
            DpToDate.SelectedDate = DateTime.Now;
            LoadThongKe();
        }

        private void BtnXem_Click(object sender, RoutedEventArgs e)
        {
            LoadThongKe();
        }

        private void LoadThongKe()
        {
            if (DpFromDate.SelectedDate == null || DpToDate.SelectedDate == null)
            {
                MessageBox.Show("Vui lòng chọn khoảng thời gian!", "Thông báo", MessageBoxButton.OK, MessageBoxImage.Warning);
                return;
            }

            var fromDate = DpFromDate.SelectedDate.Value;
            var toDate = DpToDate.SelectedDate.Value;

            var hoaDon = HoaDonService.GetHoaDonByDate(fromDate, toDate);

            // Thống kê doanh thu theo ngày
            var doanhThuTheoNgay = hoaDon
                .GroupBy(hd => hd.NgayTao.Date)
                .Select(g => new { Ngay = g.Key, DoanhThu = g.Sum(hd => hd.ThanhTien) })
                .OrderBy(x => x.Ngay)
                .ToList();

            SeriesCollection = new SeriesCollection();
            var columnSeries = new ColumnSeries
            {
                Title = "Doanh thu",
                Values = new ChartValues<decimal>(doanhThuTheoNgay.Select(x => x.DoanhThu))
            };
            SeriesCollection.Add(columnSeries);

            ChartDoanhThu.Series = SeriesCollection;

            // Thống kê món bán chạy
            var monBanChay = hoaDon
                .SelectMany(hd => hd.ChiTiet)
                .GroupBy(ct => ct.TenMon)
                .Select(g => new { TenMon = g.Key, SoLuong = g.Sum(ct => ct.SoLuong) })
                .OrderByDescending(x => x.SoLuong)
                .Take(5)
                .ToList();

            PieSeriesCollection = new SeriesCollection();
            foreach (var mon in monBanChay)
            {
                PieSeriesCollection.Add(new PieSeries
                {
                    Title = mon.TenMon,
                    Values = new ChartValues<int> { mon.SoLuong },
                    DataLabels = true
                });
            }

            ChartMonBanChay.Series = PieSeriesCollection;

            // Hiển thị thống kê số lượng hóa đơn
            int soLuongHoaDon = hoaDon.Count;
            decimal tongDoanhThu = hoaDon.Sum(hd => hd.ThanhTien);
            int soNgay = (toDate - fromDate).Days + 1;
            decimal doanhThuTB = soNgay > 0 ? tongDoanhThu / soNgay : 0;
            
            TxtTongHoaDon.Text = soLuongHoaDon.ToString("N0");
            TxtTongDoanhThu.Text = $"{tongDoanhThu:N0} đ";
            TxtDoanhThuTB.Text = $"{doanhThuTB:N0} đ";
        }
    }
}

