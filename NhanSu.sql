
    CREATE DATABASE QLNhanSu;
GO

-- Sử dụng cơ sở dữ liệu vừa tạo
USE QLNhanSu;
GO

-- ---- TẠO BẢNG PHÒNG BAN (tbl_Department) ----
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tbl_Department]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[tbl_Department](
        [DeptId] [int] IDENTITY(1,1) NOT NULL, -- Khóa chính, tự động tăng
        [Name] [nvarchar](100) NULL,
        CONSTRAINT [PK_tbl_Department] PRIMARY KEY CLUSTERED ([DeptId] ASC)
    );
    PRINT 'Đã tạo bảng tbl_Department.';
END
GO

-- ---- TẠO BẢNG NHÂN VIÊN (tbl_Employee) ----
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tbl_Employee]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[tbl_Employee](
        [Id] [int] IDENTITY(1,1) NOT NULL, -- Khóa chính, tự động tăng
        [Name] [nvarchar](100) NULL,
        [Gender] [nvarchar](10) NULL,
        [City] [nvarchar](100) NULL,
        [Image] [nvarchar](255) NULL, -- Thêm cột Image (dựa trên các chức năng)
        [DeptId] [int] NULL, -- Khóa ngoại, cho phép NULL
        CONSTRAINT [PK_tbl_Employee] PRIMARY KEY CLUSTERED ([Id] ASC)
    );
    PRINT 'Đã tạo bảng tbl_Employee.';
END
GO

-- ---- TẠO KHÓA NGOẠI ----
-- Kiểm tra xem khóa ngoại đã tồn tại chưa
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[dbo].[FK_Employee_Department]') AND parent_object_id = OBJECT_ID(N'[dbo].[tbl_Employee]'))
BEGIN
    ALTER TABLE [dbo].[tbl_Employee]  WITH CHECK 
    ADD CONSTRAINT [FK_Employee_Department] FOREIGN KEY([DeptId])
    REFERENCES [dbo].[tbl_Department] ([DeptId]);

    ALTER TABLE [dbo].[tbl_Employee] CHECK CONSTRAINT [FK_Employee_Department];
    
    PRINT 'Đã tạo khóa ngoại FK_Employee_Department.';
END
GO

-- ---- THÊM DỮ LIỆU MẪU ----

-- Thêm dữ liệu vào tbl_Department (dựa trên trang 68)
-- Dùng SET IDENTITY_INSERT để chèn ID cụ thể
SET IDENTITY_INSERT [dbo].[tbl_Department] ON;

IF NOT EXISTS (SELECT 1 FROM [dbo].[tbl_Department] WHERE DeptId = 1)
    INSERT INTO [dbo].[tbl_Department] ([DeptId], [Name]) VALUES (1, N'Khoa CNTT');
IF NOT EXISTS (SELECT 1 FROM [dbo].[tbl_Department] WHERE DeptId = 2)
    INSERT INTO [dbo].[tbl_Department] ([DeptId], [Name]) VALUES (2, N'Khoa Ngoại Ngữ');
IF NOT EXISTS (SELECT 1 FROM [dbo].[tbl_Department] WHERE DeptId = 3)
    INSERT INTO [dbo].[tbl_Department] ([DeptId], [Name]) VALUES (3, N'Khoa Tài Chính');
IF NOT EXISTS (SELECT 1 FROM [dbo].[tbl_Department] WHERE DeptId = 4)
    INSERT INTO [dbo].[tbl_Department] ([DeptId], [Name]) VALUES (4, N'Khoa Thực Phẩm');
IF NOT EXISTS (SELECT 1 FROM [dbo].[tbl_Department] WHERE DeptId = 5)
    INSERT INTO [dbo].[tbl_Department] ([DeptId], [Name]) VALUES (5, N'Phòng Đào Tạo');

SET IDENTITY_INSERT [dbo].[tbl_Department] OFF;
PRINT 'Đã thêm dữ liệu mẫu vào tbl_Department.';
GO

-- Thêm dữ liệu vào tbl_Employee (dựa trên trang 68)
SET IDENTITY_INSERT [dbo].[tbl_Employee] ON;

IF NOT EXISTS (SELECT 1 FROM [dbo].[tbl_Employee] WHERE Id = 1)
    INSERT INTO [dbo].[tbl_Employee] ([Id], [Name], [Gender], [City], [DeptId], [Image]) VALUES (1, N'Nguyễn Hải Yến', N'Nữ', N'Đà Lạt', 1, N'anh1.jpg');
IF NOT EXISTS (SELECT 1 FROM [dbo].[tbl_Employee] WHERE Id = 2)
    INSERT INTO [dbo].[tbl_Employee] ([Id], [Name], [Gender], [City], [DeptId], [Image]) VALUES (2, N'Trương Mạnh Hùng', N'Nam', N'TP.HCM', 1, N'anh2.jpg');
IF NOT EXISTS (SELECT 1 FROM [dbo].[tbl_Employee] WHERE Id = 3)
    INSERT INTO [dbo].[tbl_Employee] ([Id], [Name], [Gender], [City], [DeptId], [Image]) VALUES (3, N'Đinh Duy Minh', N'Nam', N'Thái Bình', 2, N'anh3.jpg');
IF NOT EXISTS (SELECT 1 FROM [dbo].[tbl_Employee] WHERE Id = 4)
    INSERT INTO [dbo].[tbl_Employee] ([Id], [Name], [Gender], [City], [DeptId], [Image]) VALUES (4, N'Ngô Thị Nguyệt', N'Nữ', N'Long An', 2, N'anh4.jpg');
IF NOT EXISTS (SELECT 1 FROM [dbo].[tbl_Employee] WHERE Id = 5)
    INSERT INTO [dbo].[tbl_Employee] ([Id], [Name], [Gender], [City], [DeptId], [Image]) VALUES (5, N'Đào Minh Châu', N'Nữ', N'Bạc Liêu', 3, N'anh5.jpg');
IF NOT EXISTS (SELECT 1 FROM [dbo].[tbl_Employee] WHERE Id = 14)
    INSERT INTO [dbo].[tbl_Employee] ([Id], [Name], [Gender], [City], [DeptId], [Image]) VALUES (14, N'Phan Thị Ngọc Mai', N'Nữ', N'Bến Tre', 3, N'anh6.jpg');
IF NOT EXISTS (SELECT 1 FROM [dbo].[tbl_Employee] WHERE Id = 15)
    INSERT INTO [dbo].[tbl_Employee] ([Id], [Name], [Gender], [City], [DeptId], [Image]) VALUES (15, N'Trương Nguyễn Quỳnh Anh', N'Nữ', N'TP.HCM', 4, N'anh7.jpg');
IF NOT EXISTS (SELECT 1 FROM [dbo].[tbl_Employee] WHERE Id = 16)
    INSERT INTO [dbo].[tbl_Employee] ([Id], [Name], [Gender], [City], [DeptId], [Image]) VALUES (16, N'Lê Thanh Liêm', N'Nam', N'TP.HCM', 4, N'anh8.jpg');
IF NOT EXISTS (SELECT 1 FROM [dbo].[tbl_Employee] WHERE Id = 17)
    INSERT INTO [dbo].[tbl_Employee] ([Id], [Name], [Gender], [City], [DeptId], [Image]) VALUES (17, N'bbb', N'Nữ', N'TP.HCM', 5, N'anh9.jpg');

SET IDENTITY_INSERT [dbo].[tbl_Employee] OFF;
PRINT 'Đã thêm dữ liệu mẫu vào tbl_Employee.';
GO

PRINT 'Hoàn tất tạo CSDL QLNhanSu.';
