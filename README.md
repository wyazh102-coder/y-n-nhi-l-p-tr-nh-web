# Tầng Trà

Website thực hành bán trà sữa và thanh toán mô phỏng. Project dùng ASP.NET MVC 5, .NET Framework 4.8, EF6, LINQ, ADO.NET và SQL Server.

## Chạy trên máy chấm

1. Giải nén toàn bộ ZIP. Cài workload **ASP.NET and web development**, **IIS Express** và bộ phát triển **.NET Framework 4.8** cho Visual Studio. Máy cần có ít nhất một SQL Server cục bộ, chẳng hạn **SQL Server Express** hoặc **SQL Server Express LocalDB**.
2. Mở `TraSuaYN.sln`, khôi phục NuGet nếu Visual Studio yêu cầu, rồi chọn **Debug → Start Without Debugging**. Trang mặc định là http://localhost:5268/.
3. Khi chạy trong IIS Express, web tìm database `2311556923` trên `localhost\SQLEXPRESS`, `(localdb)\MSSQLLocalDB` và SQL Server mặc định tại `localhost`. Web ưu tiên database đã có. Nếu chưa có schema, web thử chạy script đi kèm bằng tài khoản Windows đang chạy Visual Studio. Lần đầu có thể mất thêm thời gian để khởi động SQL và nạp dữ liệu.

## Dựng database bằng SSMS khi cần

1. Kết nối đúng SQL Server cục bộ bằng **Windows Authentication**. Dùng tài khoản có quyền tạo database hoặc đề nghị người quản trị SQL chạy script.
2. Mở và chạy toàn bộ `database/2311556923.sql` trong SSMS. Script tương thích SQL Server 2019, dựng 5 bảng, 3 nhóm và 8 món. Nếu database đã có đủ bảng thì script giữ dữ liệu hiện tại. Nếu database có schema dở dang hoặc bảng của ứng dụng khác, script báo lỗi để kiểm tra.
3. Chạy lại web bằng tài khoản Windows có quyền đọc và ghi dữ liệu của database này. Với SQL Server có tên khác các instance mặc định ở trên, chỉnh `Data Source` trong kết nối `TeaContext` của `TraSuaYN/Web.config` và đặt `AutoConfigureLocalDatabase` thành `false`.
4. Tài khoản mẫu trên localhost là `demo@yntea.test` với mật khẩu `YN-Demo!2026`. Đây là tài khoản dùng với dữ liệu thực hành.

Dùng cấu hình kết nối và quy trình triển khai riêng của hosting khoa. Chế độ tự dựng database chỉ chạy dưới IIS Express. Script ở trên dùng cho máy cục bộ.

Bộ kiểm thử trong `tests/integration.py` tạo đơn mô phỏng. Chỉ chạy trên database thử. Ảnh món WebP có sẵn trong project.
