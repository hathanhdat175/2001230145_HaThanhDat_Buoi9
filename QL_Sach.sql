CREATE DATABASE	QL_Sach	
USE QL_Sach



-- Bảng CHUDE (Chủ đề)
CREATE TABLE CHUDE (
    MaCD INT PRIMARY KEY,
    TenChuDe NVARCHAR(255) NOT NULL
);

-- Bảng NHAXUATBAN (Nhà xuất bản)
CREATE TABLE NHAXUATBAN (
    MaNXB INT PRIMARY KEY,
    TenNXB NVARCHAR(255) NOT NULL,
    DiaChi NVARCHAR(255),
    DienThoai NVARCHAR(20)
);

-- Bảng TACGIA (Tác giả)
CREATE TABLE TACGIA (
    MaTG INT PRIMARY KEY,
    TenTG NVARCHAR(255) NOT NULL,
    DiaChi NVARCHAR(255),
    DienThoai NVARCHAR(20)
);

-- Bảng KHACHHANG (Khách hàng)
CREATE TABLE KHACHHANG (
    MaKH INT PRIMARY KEY,
    HoTen NVARCHAR(255) NOT NULL,
    TaiKhoan NVARCHAR(50) NOT NULL UNIQUE,
    MatKhau NVARCHAR(50) NOT NULL,
    Email NVARCHAR(100),
    DiaChi NVARCHAR(255),
    DienThoai NVARCHAR(20),
    NgaySinh DATE
);

-- Bảng SACH (Sách)
-- Bảng này chứa thông tin chính về sản phẩm (sách)
CREATE TABLE SACH (
    MaSach INT PRIMARY KEY,
    TenSach NVARCHAR(255) NOT NULL,
    GiaBan DECIMAL(18, 2),
    MoTa NTEXT,
    AnhBia NVARCHAR(255),
    NgayCapNhat DATE,
    SoLuongTon INT,
    MaCD INT,
    MaNXB INT,
    CONSTRAINT FK_Sach_ChuDe FOREIGN KEY (MaCD) REFERENCES CHUDE(MaCD),
    CONSTRAINT FK_Sach_NXB FOREIGN KEY (MaNXB) REFERENCES NHAXUATBAN(MaNXB)
);

-- Bảng VIETSACH (Viết sách - Bảng quan hệ nhiều-nhiều giữa Tác giả và Sách)
CREATE TABLE VIETSACH (
    MaTG INT,
    MaSach INT,
    VaiTro NVARCHAR(50),
    PRIMARY KEY (MaTG, MaSach),
    CONSTRAINT FK_VietSach_TacGia FOREIGN KEY (MaTG) REFERENCES TACGIA(MaTG),
    CONSTRAINT FK_VietSach_Sach FOREIGN KEY (MaSach) REFERENCES SACH(MaSach)
);

-- Bảng DONDATHANG (Đơn đặt hàng)
CREATE TABLE DONDATHANG (
    MaDonHang INT PRIMARY KEY,
    DaThanhToan BIT,
    TinhTrangGiaoHang NVARCHAR(50),
    NgayDat DATE,
    NgayGiao DATE,
    MaKH INT,
    CONSTRAINT FK_DonHang_KhachHang FOREIGN KEY (MaKH) REFERENCES KHACHHANG(MaKH)
);

-- Bảng CHITIETDONTHANG (Chi tiết đơn hàng - Bảng quan hệ nhiều-nhiều giữa Sách và Đơn đặt hàng)
CREATE TABLE CHITIETDONTHANG (
    MaDonHang INT,
    MaSach INT,
    SoLuong INT,
    DonGia DECIMAL(18, 2),
    PRIMARY KEY (MaDonHang, MaSach),
    CONSTRAINT FK_ChiTiet_DonHang FOREIGN KEY (MaDonHang) REFERENCES DONDATHANG(MaDonHang),
    CONSTRAINT FK_ChiTiet_Sach FOREIGN KEY (MaSach) REFERENCES SACH(MaSach)
);




-- 1. Thêm dữ liệu cho Bảng CHUDE

INSERT INTO CHUDE (MaCD, TenChuDe) VALUES
(1, N'Lập trình'),
(2, N'Văn học'),
(3, N'Khoa học'),
(4, N'Kinh tế'),
(5, N'Sách thiếu nhi');
GO

-- 2. Thêm dữ liệu cho Bảng NHAXUATBAN
PRINT N'Đang thêm dữ liệu vào Bảng NHAXUATBAN...'
INSERT INTO NHAXUATBAN (MaNXB, TenNXB, DiaChi, DienThoai) VALUES
(101, N'NXB Trẻ', N'161B Lý Chính Thắng, Phường 7, Quận 3, TP. HCM', N'02839316289'),
(102, N'NXB Kim Đồng', N'55 Quang Trung, Hai Bà Trưng, Hà Nội', N'02439434730'),
(103, N'NXB Tổng hợp TP.HCM', N'62 Nguyễn Thị Minh Khai, Quận 1, TP. HCM', N'02838225340'),
(104, N'NXB Giáo Dục', N'81 Trần Hưng Đạo, Hoàn Kiếm, Hà Nội', N'02438220801');
GO

-- 3. Thêm dữ liệu cho Bảng TACGIA
PRINT N'Đang thêm dữ liệu vào Bảng TACGIA...'
INSERT INTO TACGIA (MaTG, TenTG, DiaChi, DienThoai) VALUES
(201, N'Nguyễn Nhật Ánh', N'Quận Phú Nhuận, TP.HCM', N'N/A'),
(202, N'Robert C. Martin', N'USA', N'N/A'),
(203, N'Yuval Noah Harari', N'Israel', N'N/A'),
(204, N'J.K. Rowling', N'United Kingdom', N'N/A');
GO

-- 4. Thêm dữ liệu cho Bảng KHACHHANG
PRINT N'Đang thêm dữ liệu vào Bảng KHACHHANG...'
INSERT INTO KHACHHANG (MaKH, HoTen, TaiKhoan, MatKhau, Email, DiaChi, DienThoai, NgaySinh) VALUES
(301, N'Trần Văn An', N'anvan', N'123456', N'an.tran@example.com', N'123 Lê Lợi, Quận 1, TP.HCM', N'0901234567', '1995-05-10'),
(302, N'Lê Thị Bình', N'binhle', N'abcxyz', N'binh.le@example.com', N'456 Hai Bà Trưng, Quận Hoàn Kiếm, Hà Nội', N'0912345678', '1998-11-20'),
(303, N'Nguyễn Văn Cường', N'cuongnv', N'matkhau1', N'cuong.nguyen@example.com', N'789 Nguyễn Văn Cừ, Quận 5, TP.HCM', N'0987654321', '1990-03-15');
GO

-- 5. Thêm dữ liệu cho Bảng SACH
PRINT N'Đang thêm dữ liệu vào Bảng SACH...'
INSERT INTO SACH (MaSach, TenSach, GiaBan, MoTa, AnhBia, NgayCapNhat, SoLuongTon, MaCD, MaNXB) VALUES
(401, N'Clean Code', 350000.00, N'Sách kinh điển về cách viết code sạch, dễ bảo trì.', N'clean_code.jpg', '2023-01-15', 50, 1, 101),
(402, N'Cho tôi xin một vé đi tuổi thơ', 120000.00, N'Truyện dài của Nguyễn Nhật Ánh, một tác phẩm best-seller.', N've_di_tuoi_tho.jpg', '2023-02-20', 100, 2, 102),
(403, N'Sapiens: Lược sử loài người', 280000.00, N'Một cái nhìn sâu sắc về lịch sử và tương lai của loài người.', N'sapiens.jpg', '2023-03-10', 70, 3, 101),
(404, N'Harry Potter và Hòn đá Phù thủy', 180000.00, N'Tập đầu tiên trong series truyện Harry Potter nổi tiếng.', N'harry_potter_1.jpg', '2023-04-05', 120, 2, 102),
(405, N'Dế Mèn Phiêu Lưu Ký', 75000.00, N'Tác phẩm văn học thiếu nhi kinh điển của Tô Hoài.', N'de_men.jpg', '2023-05-01', 200, 5, 102),
(406, N'Giáo trình Lập trình C#', 210000.00, N'Giáo trình cơ bản và nâng cao về ngôn ngữ C#.', N'lap_trinh_csharp.jpg', '2023-06-11', 40, 1, 104);
GO

-- 6. Thêm dữ liệu cho Bảng VIETSACH (Bảng quan hệ Sách - Tác giả)
PRINT N'Đang thêm dữ liệu vào Bảng VIETSACH...'
INSERT INTO VIETSACH (MaTG, MaSach, VaiTro) VALUES
(202, 401, N'Tác giả chính'),
(201, 402, N'Tác giả chính'),
(203, 403, N'Tác giả chính'),
(204, 404, N'Tác giả chính');
-- (Lưu ý: Sách 405 và 406 chưa có tác giả trong bảng TACGIA, bạn có thể thêm nếu muốn)
GO

-- 7. Thêm dữ liệu cho Bảng DONDATHANG
PRINT N'Đang thêm dữ liệu vào Bảng DONDATHANG...'
INSERT INTO DONDATHANG (MaDonHang, DaThanhToan, TinhTrangGiaoHang, NgayDat, NgayGiao, MaKH) VALUES
(501, 1, N'Đã giao hàng', '2023-10-01', '2023-10-05', 301),
(502, 0, N'Đang xử lý', '2023-10-20', NULL, 302),
(503, 1, N'Đang giao hàng', '2023-10-22', NULL, 301);
GO

-- 8. Thêm dữ liệu cho Bảng CHITIETDONTHANG
PRINT N'Đang thêm dữ liệu vào Bảng CHITIETDONTHANG...'
INSERT INTO CHITIETDONTHANG (MaDonHang, MaSach, SoLuong, DonGia) VALUES
(501, 401, 1, 350000.00), -- Đơn 501 mua 1 cuốn Clean Code
(501, 402, 2, 120000.00), -- Đơn 501 mua 2 cuốn Vé đi tuổi thơ
(502, 403, 1, 280000.00), -- Đơn 502 mua 1 cuốn Sapiens
(503, 404, 1, 180000.00); -- Đơn 503 mua 1 cuốn Harry Potter
GO

PRINT N'Hoàn tất thêm dữ liệu mẫu!'

