# ỨNG DỤNG QUẢN LÝ QUÁN CAFÉ (OFFLINE)

Ứng dụng quản lý quán café chạy offline, hỗ trợ quản lý menu, bàn, order theo bàn và thanh toán.

## Công nghệ sử dụng

- **Ngôn ngữ**: C# (.NET 8.0)
- **Giao diện**: WPF (Windows Presentation Foundation)
- **Cơ sở dữ liệu**: MySQL (XAMPP)
- **Kết nối CSDL**: ADO.NET
- **Thư viện**:
  - MySql.Data (9.1.0)
  - LiveCharts.Wpf (0.9.7) - cho biểu đồ thống kê

## Yêu cầu hệ thống

- Windows 10 trở lên
- .NET 8.0 SDK
- XAMPP (để chạy MySQL)
- Visual Studio 2022 hoặc Visual Studio Code

## Cài đặt

### 1. Cài đặt .NET 8.0 SDK

Tải và cài đặt từ: https://dotnet.microsoft.com/download/dotnet/8.0

Kiểm tra cài đặt:

```bash
dotnet --version
```

### 2. Cài đặt XAMPP và MySQL

1. Tải và cài đặt XAMPP từ [https://www.apachefriends.org/](https://www.apachefriends.org/)
2. Khởi động XAMPP Control Panel
3. Start MySQL service (nút Start bên cạnh MySQL)

### 3. Tạo Database

**Cách 1: Sử dụng phpMyAdmin**

1. Mở trình duyệt: http://localhost/phpmyadmin
2. Chọn tab "Import"
3. Chọn file `Database/Schema.sql`
4. Click "Go"

**Cách 2: Sử dụng Command Line**

```bash
cd Database
mysql -u root -p < Schema.sql
```

### 4. Cấu hình kết nối Database

Mở file `Database/DatabaseHelper.cs` và kiểm tra connection string:

```csharp
private static string connectionString = "Server=localhost;Database=ql_cafe;Uid=root;Pwd=;Port=3306;";
```

Nếu MySQL của bạn có mật khẩu, thay đổi `Pwd=` thành `Pwd=your_password;`

### 5. Build và chạy ứng dụng

Mở Terminal/PowerShell tại thư mục project:

```bash
# Di chuyển đến thư mục project
cd C:\DULIEU_HDD\ql-cafe

# Restore packages
dotnet restore

# Build project
dotnet build

# Chạy ứng dụng
dotnet run
```

**Hoặc sử dụng Visual Studio:**

- Mở file `QLCafe.csproj` trong Visual Studio 2022
- Nhấn F5 để chạy

**Xem hướng dẫn chi tiết:** Xem file `HUONG_DAN_CHAY.md` để biết thêm chi tiết.

## Đăng nhập

Tài khoản mặc định:

- **Tài khoản**: `admin`
- **Mật khẩu**: `admin123`
- **Vai trò**: Quản lý

Hoặc:

- **Tài khoản**: `nva`
- **Mật khẩu**: `123456`
- **Vai trò**: Nhân viên

## Chức năng chính

### 1. Quản lý món ăn - thức uống

- Thêm, sửa, xóa món ăn/thức uống
- Tìm kiếm theo tên hoặc loại món
- Hiển thị menu dạng thẻ (card) với hình ảnh
- Quản lý trạng thái: còn bán / hết món

### 2. Quản lý bàn

- Thêm, sửa, xóa bàn
- Quản lý trạng thái bàn: trống, đang phục vụ, đã thanh toán
- Hiển thị danh sách bàn với màu sắc trực quan

### 3. Đặt món (Order)

- Chọn bàn và đặt món từ menu
- Tự động tính số lượng và tiền từng món
- Chỉnh sửa, xóa món trong order
- Mỗi bàn tương ứng một hóa đơn riêng

### 4. Quản lý nhân viên (Chỉ quản lý)

- Thêm, sửa, xóa thông tin nhân viên
- Phân quyền: quản lý, nhân viên phục vụ
- Ghi nhận nhân viên tạo order và thanh toán

### 5. Thanh toán & hóa đơn

- Tạo hóa đơn cho bàn
- Tính tổng tiền và VAT (10%)
- Hiển thị chi tiết hóa đơn
- Hỗ trợ in hóa đơn

### 6. Thống kê & báo cáo (Chỉ quản lý)

- Thống kê doanh thu theo ngày, tuần
- Thống kê số lượng hóa đơn
- Biểu đồ cột: Doanh thu theo ngày
- Biểu đồ tròn: Món bán chạy

## Cấu trúc dự án

```
QLCafe/
├── Database/
│   ├── DatabaseHelper.cs      # Lớp kết nối và thao tác database
│   └── Schema.sql             # Script tạo database và dữ liệu mẫu
├── Models/
│   ├── MonAn.cs               # Model món ăn
│   ├── LoaiMon.cs             # Model loại món
│   ├── Ban.cs                 # Model bàn
│   ├── NhanVien.cs            # Model nhân viên
│   ├── HoaDon.cs              # Model hóa đơn
│   └── ChiTietHoaDon.cs       # Model chi tiết hóa đơn
├── Services/
│   ├── MonAnService.cs        # Service quản lý món ăn
│   ├── LoaiMonService.cs      # Service quản lý loại món
│   ├── BanService.cs          # Service quản lý bàn
│   ├── NhanVienService.cs     # Service quản lý nhân viên
│   └── HoaDonService.cs       # Service quản lý hóa đơn
├── Views/
│   ├── LoginWindow.xaml       # Màn hình đăng nhập
│   ├── QuanLyMonView.xaml     # Màn hình quản lý món
│   ├── QuanLyBanView.xaml     # Màn hình quản lý bàn
│   ├── DatMonView.xaml        # Màn hình đặt món
│   ├── QuanLyNhanVienView.xaml # Màn hình quản lý nhân viên
│   ├── ThanhToanView.xaml     # Màn hình thanh toán
│   └── ThongKeView.xaml       # Màn hình thống kê
├── Converters/
│   └── TrangThaiConverter.cs  # Converters cho binding
├── MainWindow.xaml            # Giao diện chính với sidebar
├── App.xaml                   # Application entry point
├── Styles.xaml                # Styles và resources
└── QLCafe.csproj             # Project file
```

## Lưu ý

1. **Hình ảnh món ăn**: Hiện tại ứng dụng hỗ trợ đường dẫn hình ảnh. Bạn có thể:

   - Lưu hình ảnh vào thư mục `Images/` trong project
   - Sử dụng đường dẫn tuyệt đối hoặc URL
   - Để trống nếu không có hình ảnh

2. **In hóa đơn**: Chức năng in hóa đơn sử dụng PrintDialog của Windows. Bạn có thể mở rộng để in trực tiếp ra máy in.

3. **Bảo mật**: Mật khẩu hiện tại được lưu dạng plain text. Nên mã hóa mật khẩu trong môi trường production.

## Phát triển tiếp

Các tính năng có thể mở rộng:

- Mã hóa mật khẩu
- Export báo cáo ra Excel/PDF
- Quản lý kho nguyên liệu
- Tích hợp máy in hóa đơn
- Backup/Restore database
- Multi-language support

## Tác giả

Ứng dụng được phát triển cho mục đích học tập và quản lý quán café nhỏ.

## License

MIT License
