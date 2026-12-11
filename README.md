# Tầng Trà

Website thực hành bán trà sữa và thanh toán mô phỏng. Project dùng ASP.NET MVC 5, .NET Framework 4.8, EF6, LINQ, ADO.NET và SQL Server.

## Chạy trên máy chấm

1. Giải nén toàn bộ ZIP. Dùng Visual Studio có workload ASP.NET and web development, IIS Express và bộ phát triển .NET Framework 4.8.
2. Trong SSMS, kết nối **localhost** bằng **Windows Authentication**. Mở và chạy toàn bộ tệp [database/2311556923.sql](database/2311556923.sql). Tài khoản Windows cần có quyền tạo database.
3. Mở **TraSuaYN.sln**, khôi phục NuGet nếu được hỏi, chọn **IIS Express** và bấm **Start Without Debugging (Ctrl+F5)**. Địa chỉ mặc định là http://localhost:5268/.

Ứng dụng đã cấu hình sẵn SQL Server mặc định tại **localhost**, dùng Windows Authentication. Sau khi chạy script, Visual Studio dùng tài khoản Windows hiện tại để đọc và ghi dữ liệu.

- Tài khoản mẫu trên localhost là `demo@yntea.test` với mật khẩu `YN-Demo!2026`.

Bộ kiểm thử trong `tests/integration.py` tạo đơn mô phỏng. Chỉ chạy trên database thử. Ảnh món WebP có sẵn trong project.
