-- Tầng Trà | Cài đặt trên localhost\SQLEXPRESS. Không chạy trên hosting.
-- Chạy từ SSMS hoặc sqlcmd. Chạy lại không xóa hoặc thay dữ liệu hiện có.
USE [master];
GO
IF DB_ID(N'2311556923') IS NULL
    EXEC(N'CREATE DATABASE [2311556923]');
GO
USE [2311556923];
GO
SET NOCOUNT ON;
SET XACT_ABORT ON;
IF DB_NAME() <> N'2311556923'
    THROW 50001, N'Sai cơ sở dữ liệu đích.', 1;

DECLARE @present int = (
    SELECT COUNT(*) FROM sys.tables t
    INNER JOIN sys.schemas s ON s.schema_id=t.schema_id
    WHERE s.name=N'dbo' AND t.name IN (N'Categories',N'Products',N'Customers',N'Orders',N'OrderDetails')
);
IF @present NOT IN (0, 5)
    THROW 50002, N'DB có schema dở dang; không tự động ghi đè.', 1;

IF @present = 0 AND EXISTS (SELECT 1 FROM sys.tables WHERE is_ms_shipped = 0)
    THROW 50003, N'DB đã có bảng của ứng dụng khác; không tự động tạo bảng Tầng Trà.', 1;

IF @present = 0
BEGIN TRY
    BEGIN TRANSACTION;
    CREATE TABLE dbo.Categories (
        Id int IDENTITY(1,1) NOT NULL CONSTRAINT PK_Categories PRIMARY KEY,
        Name nvarchar(80) NOT NULL
    );
    CREATE TABLE dbo.Customers (
        Id int IDENTITY(1,1) NOT NULL CONSTRAINT PK_Customers PRIMARY KEY,
        Name nvarchar(100) NOT NULL,
        Email nvarchar(150) NOT NULL,
        PasswordHash nvarchar(300) NOT NULL
    );
    CREATE UNIQUE INDEX IX_Email ON dbo.Customers(Email);
    CREATE TABLE dbo.Products (
        Id int IDENTITY(1,1) NOT NULL CONSTRAINT PK_Products PRIMARY KEY,
        Name nvarchar(150) NOT NULL,
        Description nvarchar(2000) NOT NULL,
        Price decimal(18,2) NOT NULL,
        CategoryId int NOT NULL,
        Color nvarchar(20) NOT NULL,
        Badge nvarchar(40) NULL,
        IsActive bit NOT NULL,
        CONSTRAINT FK_Products_Categories FOREIGN KEY(CategoryId) REFERENCES dbo.Categories(Id) ON DELETE CASCADE
    );
    CREATE INDEX IX_CategoryId ON dbo.Products(CategoryId);
    CREATE TABLE dbo.Orders (
        Id int IDENTITY(1,1) NOT NULL CONSTRAINT PK_Orders PRIMARY KEY,
        CustomerId int NOT NULL,
        CustomerName nvarchar(100) NOT NULL,
        CreatedAt datetime NOT NULL,
        PaymentStatus nvarchar(40) NOT NULL,
        Total decimal(18,2) NOT NULL,
        CheckoutToken nvarchar(64) NOT NULL,
        CONSTRAINT FK_Orders_Customers FOREIGN KEY(CustomerId) REFERENCES dbo.Customers(Id) ON DELETE CASCADE
    );
    CREATE INDEX IX_CustomerId ON dbo.Orders(CustomerId);
    CREATE UNIQUE INDEX IX_CheckoutToken ON dbo.Orders(CheckoutToken);
    CREATE TABLE dbo.OrderDetails (
        Id int IDENTITY(1,1) NOT NULL CONSTRAINT PK_OrderDetails PRIMARY KEY,
        OrderId int NOT NULL,
        ProductId int NOT NULL,
        ProductName nvarchar(150) NOT NULL,
        UnitPrice decimal(18,2) NOT NULL,
        Quantity int NOT NULL,
        CONSTRAINT FK_OrderDetails_Orders FOREIGN KEY(OrderId) REFERENCES dbo.Orders(Id) ON DELETE CASCADE,
        CONSTRAINT FK_OrderDetails_Products FOREIGN KEY(ProductId) REFERENCES dbo.Products(Id)
    );
    CREATE INDEX IX_OrderId ON dbo.OrderDetails(OrderId);
    CREATE INDEX IX_ProductId ON dbo.OrderDetails(ProductId);

    SET IDENTITY_INSERT dbo.Categories ON;
    INSERT dbo.Categories (Id, Name) VALUES (1,N'Trà sữa'),(2,N'Pha kiểu Tầng Trà'),(3,N'Trà trái cây');
    SET IDENTITY_INSERT dbo.Categories OFF;

    SET IDENTITY_INSERT dbo.Products ON;
    INSERT dbo.Products (Id, Name, Description, Price, CategoryId, Color, Badge, IsActive) VALUES
        (1, N'Hồng trà kem muối', N'Hồng trà đậm vị, phủ một lớp kem sữa mặn nhẹ. Thành phần có sữa.', 41000, 1, N'amber', N'Đề xuất', 1),
        (2, N'Matcha dừa non', N'Matcha hòa với sữa dừa, thêm thạch dừa non mềm.', 52000, 2, N'jade', N'Món đặc biệt', 1),
        (3, N'Trà sữa mè đen', N'Mè đen rang thơm bùi, pha với trà đen và sữa. Thành phần có sữa.', 47000, 1, N'slate', N'', 1),
        (4, N'Ô long vải hồng', N'Ô long thanh cùng vải mọng, điểm một chút si rô hoa hồng.', 45000, 3, N'rose', N'Thanh mát', 1),
        (5, N'Trà tắc mật ong', N'Trà xanh pha tắc tươi và mật ong, chua nhẹ và thơm vỏ tắc.', 36000, 3, N'gold', N'', 1),
        (6, N'Trà sữa gạo rang', N'Trà gạo rang phảng phất mùi cốm, vị sữa dịu. Thành phần có sữa.', 44000, 1, N'cream', N'', 1),
        (7, N'Cacao cam đắng', N'Cacao đậm với hương vỏ cam, cân bằng bằng sữa lạnh. Thành phần có sữa.', 49000, 2, N'cocoa', N'', 1),
        (8, N'Trà mận hibiscus', N'Trà hoa bụp giấm chua thanh với mận đỏ, uống ngon khi lạnh.', 46000, 3, N'plum', N'', 1);
    SET IDENTITY_INSERT dbo.Products OFF;

    -- Tài khoản minh họa chỉ dành cho localhost; mật khẩu lưu dạng băm.
    INSERT dbo.Customers (Name, Email, PasswordHash)
    VALUES (N'Khách trải nghiệm Tầng Trà', N'demo@yntea.test', N'100000.UpoDF/QusqEKymDNJt5czg==.cG+f83ee2um5wDnazbwbQb28g+U62eduI41zP2cFTxA=');

    COMMIT TRANSACTION;
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
    THROW;
END CATCH;
GO
SELECT DB_NAME() AS DatabaseName,
       (SELECT COUNT(*) FROM dbo.Categories) AS Categories,
       (SELECT COUNT(*) FROM dbo.Products) AS Products;
GO
