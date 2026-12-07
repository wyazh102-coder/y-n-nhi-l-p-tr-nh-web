# Tầng Trà (project YN)
Website thực hành bán trà sữa, không thu tiền thật.

- ASP.NET MVC 5, .NET Framework 4.8, EF6, LINQ, ADO.NET, SQL Server.
- Mở `TraSuaYN.sln` bằng Visual Studio với workload ASP.NET and web development và targeting pack .NET Framework 4.8. Khôi phục NuGet, chạy IIS Express.
- SQL Server Express: Windows Authentication, `.\SQLEXPRESS`, database độc lập `TraSuaYN`, tự khởi tạo 5 bảng, 3 nhóm, 8 món và tài khoản mẫu lần đầu. Cấu hình trong Web.config dùng cho localhost, không đưa thông tin xác thực hosting vào source.
- Tài khoản localhost: `demo@yntea.test` / `YN-Demo!2026`. Chỉ dùng dữ liệu giả. Trước khi lên hosting phải bỏ tài khoản công khai hoặc cô lập dữ liệu thử.
- Từ thư mục source: `dotnet restore TraSuaYN.sln`, `dotnet build TraSuaYN.sln --no-restore`, `powershell -File scripts/Start-Local.ps1`. Cổng mặc định: 5268.
- Kiểm tra: `python -X utf8 tests/integration.py http://localhost:5268`. Test tạo đơn mô phỏng trong database riêng.

## Ảnh đồ uống
Tám hình ảnh trong menu là ảnh minh họa kiểu chụp món, được tạo riêng cho bài thực hành Tầng Trà. Không dùng ảnh từ quán khác. File WebP tự lưu trong project; không cần Internet để tải ảnh.
