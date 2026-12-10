# Tầng Trà (project YN)
Website thực hành bán trà sữa, không thu tiền thật.

## hướng dẫn

1. Giải nén source. Trong SSMS, kết nối `localhost\SQLEXPRESS` bằng Windows Authentication rồi mở và chạy toàn bộ [`database/2311556923.sql`](database/2311556923.sql). Khi thành công, kết quả hiển thị cơ sở dữ liệu `2311556923`, 3 danh mục và 8 món.
2. Nếu SSMS dùng tên instance khác, mở [`TraSuaYN/Web.config`](TraSuaYN/Web.config) và đổi `Data Source` trong chuỗi kết nối `TeaContext` thành tên máy chủ vừa kết nối thành công. Giữ `Initial Catalog=2311556923`.
3. Mở [`TraSuaYN.sln`](TraSuaYN.sln) bằng Visual Studio có ASP.NET and web development và .NET Framework 4.8 Targeting Pack. Khôi phục NuGet, chọn **IIS Express**, rồi nhấn **Ctrl+F5**.
4. Mở **Thực đơn** để kiểm dữ liệu. Dùng tài khoản thử cục bộ bên dưới để thử Giỏ hàng → Thanh toán mô phỏng → Hóa đơn.

- ASP.NET MVC 5, .NET Framework 4.8, EF6, LINQ, ADO.NET, SQL Server.
- Mở `TraSuaYN.sln` bằng Visual Studio với workload ASP.NET and web development và targeting pack .NET Framework 4.8. Khôi phục NuGet, chạy IIS Express.
- **Dựng DB để chấm bài:** trong SSMS, kết nối `localhost\SQLEXPRESS` với Windows Authentication, mở và chạy toàn bộ `database/2311556923.sql` (UTF-8). Hoặc chạy từ thư mục mã nguồn: `sqlcmd -S "localhost\SQLEXPRESS" -E -C -b -f 65001 -i "database\2311556923.sql"`.
- Script tạo DB `2311556923`, 5 bảng, các chỉ mục/ràng buộc, 3 nhóm, 8 món và một tài khoản thử. Chạy lại không xóa hoặc đặt lại dữ liệu. Mặc định `Web.config` trỏ vào DB này và bật `DatabaseProvisionedBySql`, nên phải chạy SQL trước khi mở web.
- Thiết lập này chỉ dành cho bản nộp cục bộ. Không chạy script và không chép `Web.config` này lên hosting khoa.
- Tài khoản localhost: `demo@yntea.test` / `YN-Demo!2026`. Chỉ dùng dữ liệu giả. Trước khi lên hosting phải bỏ tài khoản công khai hoặc cô lập dữ liệu thử.
- Từ thư mục source: `dotnet restore TraSuaYN.sln`, `dotnet build TraSuaYN.sln --no-restore`, `powershell -File scripts/Start-Local.ps1`. Cổng mặc định: 5268.
- Kiểm tra: `python -X utf8 tests/integration.py http://localhost:5268`. Test tạo đơn mô phỏng; chỉ chạy trên máy cục bộ với dữ liệu thử.

## Ảnh đồ uống
Tám hình ảnh trong menu là ảnh minh họa kiểu chụp món, được tạo riêng cho bài thực hành Tầng Trà. Không dùng ảnh từ quán khác. File WebP tự lưu trong project; không cần Internet để tải ảnh.
