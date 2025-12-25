using System;
using System.Globalization;
using System.Windows.Data;

namespace QLCafe.Converters
{
    public class TrangThaiToTextConverter : IValueConverter
    {
        public object Convert(object value, Type targetType, object parameter, CultureInfo culture)
        {
            if (value is string trangThai)
            {
                return trangThai switch
                {
                    "con_ban" => "Còn bán",
                    "het_mon" => "Hết món",
                    _ => trangThai
                };
            }
            return value;
        }

        public object ConvertBack(object value, Type targetType, object parameter, CultureInfo culture)
        {
            throw new NotImplementedException();
        }
    }

    public class TrangThaiToColorConverter : IValueConverter
    {
        public object Convert(object value, Type targetType, object parameter, CultureInfo culture)
        {
            if (value is string trangThai)
            {
                return trangThai switch
                {
                    "con_ban" => "#27AE60",
                    "het_mon" => "#E74C3C",
                    _ => "#95A5A6"
                };
            }
            return "#95A5A6";
        }

        public object ConvertBack(object value, Type targetType, object parameter, CultureInfo culture)
        {
            throw new NotImplementedException();
        }
    }

    public class TrangThaiBanToTextConverter : IValueConverter
    {
        public object Convert(object value, Type targetType, object parameter, CultureInfo culture)
        {
            if (value is string trangThai)
            {
                return trangThai switch
                {
                    "trong" => "Trống",
                    "dang_phuc_vu" => "Đang phục vụ",
                    "da_thanh_toan" => "Đã thanh toán",
                    _ => trangThai
                };
            }
            return value;
        }

        public object ConvertBack(object value, Type targetType, object parameter, CultureInfo culture)
        {
            throw new NotImplementedException();
        }
    }

    public class TrangThaiBanToColorConverter : IValueConverter
    {
        public object Convert(object value, Type targetType, object parameter, CultureInfo culture)
        {
            if (value is string trangThai)
            {
                return trangThai switch
                {
                    "trong" => "#27AE60",
                    "dang_phuc_vu" => "#E67E22",
                    "da_thanh_toan" => "#3498DB",
                    _ => "#95A5A6"
                };
            }
            return "#95A5A6";
        }

        public object ConvertBack(object value, Type targetType, object parameter, CultureInfo culture)
        {
            throw new NotImplementedException();
        }
    }

    public class VaiTroConverter : IValueConverter
    {
        public object Convert(object value, Type targetType, object parameter, CultureInfo culture)
        {
            if (value is string vaiTro)
            {
                return vaiTro switch
                {
                    "quan_ly" => "Quản lý",
                    "nhan_vien" => "Nhân viên",
                    _ => vaiTro
                };
            }
            return value;
        }

        public object ConvertBack(object value, Type targetType, object parameter, CultureInfo culture)
        {
            throw new NotImplementedException();
        }
    }

    public class TrangThaiNVConverter : IValueConverter
    {
        public object Convert(object value, Type targetType, object parameter, CultureInfo culture)
        {
            if (value is string trangThai)
            {
                return trangThai switch
                {
                    "dang_lam" => "Đang làm",
                    "nghi_viec" => "Nghỉ việc",
                    _ => trangThai
                };
            }
            return value;
        }

        public object ConvertBack(object value, Type targetType, object parameter, CultureInfo culture)
        {
            throw new NotImplementedException();
        }
    }
}

