======================================
-- TẠO DATABASE
-- ======================================
CREATE DATABASE QLQuanBilliard_LTW2
GO

USE QLQuanBilliard_LTW2
GO

-- ======================================================
-- BẢNG KHU VỰC
-- ======================================================
CREATE TABLE KHUVUC (
    IDKHU NVARCHAR(50) PRIMARY KEY,
    TENKHU NVARCHAR(50),
    Ghichu NVARCHAR(255) NULL
);
GO

-- ======================================================
-- BẢNG NHÂN VIÊN
-- ======================================================
CREATE TABLE NHANVIEN (
    IDNV NVARCHAR(50) PRIMARY KEY,
    HOTENNV NVARCHAR(50),
    NGAYSINH DATETIME,
    GIOITINH BIT,               -- 0 = Nam, 1 = Nữ
    CCCD NVARCHAR(15) UNIQUE,
    SODT NVARCHAR(20),
    MATKHAU NVARCHAR(50),
    QUYENADMIN BIT,
    TENDANGNHAP NVARCHAR(50),
    HIENTHI BIT,
    NGHIVIEC BIT NOT NULL DEFAULT 1 -- 1 = Đã nghỉ, 0 = Đang làm
);
GO

-- ======================================================
-- BẢNG KHÁCH HÀNG
-- ======================================================
CREATE TABLE KHACHHANG (
    IDKH NVARCHAR(50) PRIMARY KEY,
    HOTEN NVARCHAR(50),
    DCHI NVARCHAR(100),
    SODT NVARCHAR(10)
);
GO

-- ======================================================
-- BẢNG BÀN
-- ======================================================
CREATE TABLE BAN (
    IDBAN NVARCHAR(50) PRIMARY KEY,
    IDKHU NVARCHAR(50),
    GIATIEN MONEY,
    TRANGTHAI BIT,               -- 0 = trống, 1 = đang sử dụng
    Ghichu NVARCHAR(255) NULL,
    FOREIGN KEY (IDKHU) REFERENCES KHUVUC(IDKHU)
);
GO

-- ======================================================
-- BẢNG PHIÊN CHƠI
-- ======================================================
CREATE TABLE PHIENCHOI (
    IDPHIEN NVARCHAR(50) PRIMARY KEY,
    IDBAN NVARCHAR(50),
    GIOBATDAU DATETIME,
    GIOKETTHUC DATETIME NULL,
    FOREIGN KEY (IDBAN) REFERENCES BAN(IDBAN)
);
GO

-- ======================================================
-- BẢNG LOẠI DỊCH VỤ
-- ======================================================
CREATE TABLE LOAIDICHVU (
    IDLOAI NVARCHAR(50) PRIMARY KEY,
    TENLOAI NVARCHAR(50)
);
GO

-- ======================================================
-- BẢNG DỊCH VỤ
-- ======================================================
CREATE TABLE DICHVU (
    IDDV NVARCHAR(50) PRIMARY KEY,
    TENDV NVARCHAR(50),
    IDLOAI NVARCHAR(50),
    GIATIEN MONEY,
    SOLUONG INT,
    HIENTHI BIT,
    IMGPATH NVARCHAR(255) NULL, -- Thêm cột IMGPATH
    FOREIGN KEY (IDLOAI) REFERENCES LOAIDICHVU(IDLOAI)
);
GO

-- ======================================================
-- BẢNG PHƯƠNG THỨC THANH TOÁN
-- ======================================================
CREATE TABLE PHUONGTHUCTHANHTOAN (
    IDPTTT NVARCHAR(50) PRIMARY KEY,
    TENPTTT NVARCHAR(50) NOT NULL,
    HIENTHI BIT DEFAULT 1
);
GO

-- ======================================================
-- BẢNG HÓA ĐƠN
-- ======================================================
CREATE TABLE HOADON (
    IDHD NVARCHAR(50) PRIMARY KEY,
    IDPHIEN NVARCHAR(50),
    IDKH NVARCHAR(50),
    IDNV NVARCHAR(50),
    NGAYLAP DATETIME,
    TONGTIEN MONEY,
    TRANGTHAI BIT,                -- 0 = chưa thanh toán, 1 = đã thanh toán
    IDPTTT NVARCHAR(50) NULL DEFAULT N'PTTT001', -- Thêm cột IDPTTT
    FOREIGN KEY (IDPHIEN) REFERENCES PHIENCHOI(IDPHIEN),
    FOREIGN KEY (IDKH) REFERENCES KHACHHANG(IDKH),
    FOREIGN KEY (IDNV) REFERENCES NHANVIEN(IDNV),
    CONSTRAINT FK_HOADON_PHUONGTHUCTHANHTOAN FOREIGN KEY (IDPTTT) REFERENCES PHUONGTHUCTHANHTOAN(IDPTTT)
);
GO

-- ======================================================
-- BẢNG HÓA ĐƠN – DỊCH VỤ (CHI TIẾT HÓA ĐƠN)
-- ======================================================
CREATE TABLE HOADONDV (
    IDHD NVARCHAR(50),
    IDDV NVARCHAR(50),
    SOLUONG INT,
    PRIMARY KEY (IDHD, IDDV),
    FOREIGN KEY (IDHD) REFERENCES HOADON(IDHD),
    FOREIGN KEY (IDDV) REFERENCES DICHVU(IDDV)
);
GO

INSERT INTO KHUVUC (IDKHU, TENKHU, GhiChu) VALUES
('KV001', N'Khu VIP', null),
('KV002', N'Khu Thường', null),
('KV003', N'Khu 3 Băng', null),
('KV004', N'Khu Lỗ', null),
('KV005', N'Khu Snooker', null),
('KV006', N'Khu Luyện Tập', null),
('KV007', N'Khu Thi Đấu', null),
('KV008', N'Khu Mini', null),
('KV009', N'Khu 9 Bi', null),
('KV010', N'Khu 10 Bi', null);
GO


INSERT INTO BAN (IDBAN, IDKHU, GIATIEN, TRANGTHAI, GhiChu) VALUES
('B001', 'KV001', 60000, 0, NULL),
('B002', 'KV001', 60000, 0, NULL),
('B003', 'KV002', 50000, 0, NULL),
('B004', 'KV002', 50000, 0, NULL),
('B005', 'KV003', 70000, 0, NULL),
('B006', 'KV004', 40000, 0, NULL),
('B007', 'KV005', 80000, 0, NULL),
('B008', 'KV006', 30000, 0, NULL),
('B009', 'KV007', 90000, 0, NULL),
('B010', 'KV008', 25000, 0, NULL);
GO


INSERT INTO BAN (IDBAN, IDKHU, GIATIEN, TRANGTHAI, GhiChu) VALUES
('B011', 'KV001', 60000, 0, NULL),
('B012', 'KV001', 60000, 0, NULL),
('B013', 'KV002', 50000, 0, NULL),
('B014', 'KV002', 50000, 0, NULL),
('B015', 'KV003', 70000, 0, NULL),
('B016', 'KV004', 40000, 0, NULL),
('B017', 'KV005', 80000, 0, NULL),
('B018', 'KV006', 30000, 0, NULL),
('B019', 'KV007', 90000, 0, NULL),
('B020', 'KV008', 25000, 0, NULL);
GO


INSERT INTO BAN (IDBAN, IDKHU, GIATIEN, TRANGTHAI, GhiChu) VALUES
('B021', 'KV001', 60000, 0, NULL),
('B022', 'KV001', 60000, 0, NULL),
('B023', 'KV002', 50000, 0, NULL),
('B024', 'KV002', 50000, 0, NULL),
('B025', 'KV003', 70000, 0, NULL),
('B026', 'KV004', 40000, 0, NULL),
('B027', 'KV005', 80000, 0, NULL),
('B028', 'KV006', 30000, 0, NULL),
('B029', 'KV007', 90000, 0, NULL),
('B030', 'KV008', 25000, 0, NULL);
GO

INSERT INTO KHACHHANG (IDKH, HOTEN, DCHI, SODT) VALUES
('KH001', N'Nguyễn Minh Hoàng',     N'Hà Nội',        '0900000001'),
('KH002', N'Trần Thị Thu Hà',       N'Hà Nội',        '0900000002'),
('KH003', N'Lê Đức Anh',            N'Hải Dương',     '0900000003'),
('KH004', N'Phạm Ngọc Hân',         N'Hải Phòng',     '0900000004'),
('KH005', N'Hoàng Gia Bảo',         N'Thanh Hóa',     '0900000005'),
('KH006', N'Đỗ Bích Phương',        N'Nghệ An',       '0900000006'),
('KH007', N'Bùi Quang Huy',         N'Hà Nội',        '0900000007'),
('KH008', N'Phan Thị Kim Ngân',     N'Hà Nội',        '0900000008'),
('KH009', N'Vũ Minh Tuấn',          N'Quảng Ninh',    '0900000009'),
('KH0010', N'Ngô Thanh Trúc',        N'Hà Nội',        '0900000010');
GO

INSERT INTO NHANVIEN
(IDNV, HOTENNV, NGAYSINH, GIOITINH, CCCD, SODT, MATKHAU, QUYENADMIN, TENDANGNHAP, HIENTHI, NGHIVIEC)
VALUES
('NV001', N'Nguyễn Văn Hùng',      '1998-01-15', 0, '001000000001', '0901000001', '12345678', 1, 'nv001', 1, 0),
('NV002', N'Trần Thị Thu Trang',   '2000-03-22', 1, '001000000002', '0901000002', '12345678', 0, 'nv002', 1, 0),
('NV003', N'Lê Hoàng Nam',         '1997-08-05', 0, '001000000003', '0901000003', '12345678', 0, 'nv003', 1, 0),
('NV004', N'Phạm Thị Hương',       '1999-11-10', 1, '001000000004', '0901000004', '12345678', 0, 'nv004', 1, 0),
('NV005', N'Hoàng Minh Tú',        '1998-04-19', 0, '001000000005', '0901000005', '12345678', 0, 'nv005', 1, 0),
('NV006', N'Đỗ Ngọc Ánh',          '2001-02-27', 1, '001000000006', '0901000006', '12345678', 0, 'nv006', 1, 0),
('NV007', N'Bùi Đức Long',         '1996-06-12', 0, '001000000007', '0901000007', '12345678', 0, 'nv007', 1, 0),
('NV008', N'Phan Hải Yến',         '2000-09-30', 1, '001000000008', '0901000008', '12345678', 0, 'nv008', 1, 0),
('NV009', N'Vũ Quốc Khánh',        '1997-12-25', 0, '001000000009', '0901000009', '12345678', 0, 'nv009', 1, 0),
('NV0010', N'Ngô Thị Mai',          '1995-05-08', 1, '001000000010', '0901000010', '12345678', 0, 'nv010', 1, 0);
GO


INSERT INTO LOAIDICHVU (IDLOAI, TENLOAI) VALUES
('LDV001', N'Đồ uống'),
('LDV002', N'Đồ ăn'),
('LDV003', N'Khác'),
('LDV004', N'Tráng miệng'),
('LDV005', N'Trà'),
('LDV006', N'Bim Bim');


INSERT INTO DICHVU (IDDV, TENDV, IDLOAI, GIATIEN, SOLUONG, HIENTHI, IMGPATH) VALUES
('DV001', N'7Up', 'LDV001', 15000, 100, 1, 'images/dichvu/7up.webp'),
('DV002', N'Coca Cola', 'LDV001', 15000, 100, 1, 'images/dichvu/CoCa.webp'),
('DV003', N'Pepsi', 'LDV001', 15000, 100, 1, 'images/dichvu/Pepsi.webp'),
('DV004', N'Fanta', 'LDV001', 15000, 100, 1, 'images/dichvu/Fanta.webp'),
('DV005', N'Bò Húc', 'LDV001', 20000, 100, 1, 'images/dichvu/BoHuc.webp'),
('DV006', N'Nước lọc', 'LDV001', 10000, 100, 1, 'images/dichvu/NuocLoc.webp'),
('DV007', N'Nước cam', 'LDV001', 20000, 100, 1, 'images/dichvu/NuocCam.webp'),
('DV008', N'Nước dừa', 'LDV001', 20000, 100, 1, 'images/dichvu/NuocDua.webp'),
('DV009', N'Nước chanh', 'LDV001', 15000, 100, 1, 'images/dichvu/NuocTranh.webp'),
('DV010', N'Tài Lộc lon lớn', 'LDV001', 20000, 100, 1, 'images/dichvu/TaiLocQuaLon.webp'),

('DV011', N'Trà đào', 'LDV005', 25000, 100, 1, 'images/dichvu/TraDao.webp'),
('DV012', N'Trà sữa', 'LDV005', 25000, 100, 1, 'images/dichvu/TraSua.webp'),
('DV013', N'Trà chanh', 'LDV005', 20000, 100, 1, 'images/dichvu/TraTranh.webp'),
('DV014', N'Trà gừng', 'LDV005', 20000, 100, 1, 'images/dichvu/TraGung.webp'),
('DV015', N'Sữa tươi trân châu', 'LDV005', 25000, 100, 1, 'images/dichvu/SuaTuoiTranTrau.webp'),

('DV016', N'Kem vani', 'LDV004', 15000, 100, 1, 'images/dichvu/KemVani.webp'),
('DV017', N'Sinh tố bơ', 'LDV004', 30000, 100, 1, 'images/dichvu/SinhToBo.webp'),
('DV018', N'Sinh tố xoài', 'LDV004', 30000, 100, 1, 'images/dichvu/SinhToSoai.webp'),

('DV019', N'Bánh mì pate', 'LDV002', 20000, 100, 1, 'images/dichvu/BanhMiPate.webp'),
('DV020', N'Bánh tráng trộn', 'LDV002', 20000, 100, 1, 'images/dichvu/BanhTrangTron.webp'),
('DV021', N'Khoai tây chiên', 'LDV002', 25000, 100, 1, 'images/dichvu/KhoaiTayChien.webp'),
('DV022', N'Khô gà', 'LDV002', 25000, 100, 1, 'images/dichvu/KhoGa.webp'),
('DV023', N'Mì tôm trứng xúc xích', 'LDV002', 30000, 100, 1, 'images/dichvu/MiTomTrungSucXic.webp'),
('DV024', N'Mì trộn', 'LDV002', 30000, 100, 1, 'images/dichvu/MiTron.webp'),
('DV025', N'Nem chua rán', 'LDV002', 25000, 100, 1, 'images/dichvu/NemChuaRan.webp'),
('DV026', N'Xúc xích', 'LDV002', 20000, 100, 1, 'images/dichvu/XucXich.webp'),

('DV027', N'Bim bim Lay''s', 'LDV006', 15000, 100, 1, 'images/dichvu/BimBimLays.webp'),
('DV028', N'Bim bim Oishi cay', 'LDV006', 15000, 100, 1, 'images/dichvu/BimBimOishiCay.webp'),

('DV029', N'Cà phê', 'LDV003', 20000, 100, 1, 'images/dichvu/Coffe.webp'),
('DV030', N'Bạc xỉu', 'LDV003', 20000, 100, 1, 'images/dichvu/BacXiu.webp'),
('DV031', N'Túi mù', 'LDV003', 15000, 100, 1, null)




INSERT INTO PHUONGTHUCTHANHTOAN (IDPTTT, TENPTTT, HIENTHI) VALUES
(N'PTTT001', N'Tiền mặt', 1),
(N'PTTT002', N'Chuyển khoản', 1),
(N'PTTT003', N'Thẻ ATM', 1);
GO

INSERT INTO PHIENCHOI (IDPHIEN, IDBAN, GIOBATDAU, GIOKETTHUC) VALUES
('PC01112025000001', 'B001', '2025-11-01 10:00', '2025-11-01 11:30'),
('PC02112025000002', 'B002', '2025-11-02 11:00', '2025-11-02 12:20'),
('PC03112025000003', 'B003', '2025-11-03 14:00', '2025-11-03 15:30'),
('PC04112025000004', 'B004', '2025-11-04 15:00', '2025-11-04 16:00'),
('PC05112025000005', 'B005', '2025-11-05 13:30', '2025-11-05 15:10'),
('PC06112025000006', 'B006', '2025-11-06 09:00', '2025-11-06 10:40'),
('PC07112025000007', 'B007', '2025-11-07 18:00', '2025-11-07 19:45'),
('PC08112025000008', 'B008', '2025-11-08 16:10', '2025-11-08 17:30'),
('PC09112025000009', 'B009', '2025-11-09 10:15', '2025-11-09 11:50'),
('PC10112025000010', 'B010', '2025-11-10 12:40', '2025-11-10 14:00'),

('PC11112025000011', 'B011', '2025-11-11 09:00', '2025-11-11 10:30'),
('PC12112025000012', 'B012', '2025-11-12 14:10', '2025-11-12 15:15'),
('PC13112025000013', 'B013', '2025-11-13 15:40', '2025-11-13 16:50'),
('PC14112025000014', 'B014', '2025-11-14 16:30', '2025-11-14 17:45'),
('PC15112025000015', 'B015', '2025-11-15 17:00', '2025-11-15 18:30'),
('PC16112025000016', 'B016', '2025-11-16 18:10', '2025-11-16 19:20'),
('PC17112025000017', 'B017', '2025-11-17 13:00', '2025-11-17 14:15'),
('PC18112025000018', 'B018', '2025-11-18 14:30', '2025-11-18 15:50'),
('PC19112025000019', 'B019', '2025-11-19 09:50', '2025-11-19 11:00'),
('PC20112025000020', 'B020', '2025-11-20 10:10', '2025-11-20 11:45');
GO

INSERT INTO HOADON (IDHD, IDPHIEN, IDKH, IDNV, NGAYLAP, TONGTIEN, TRANGTHAI, IDPTTT) VALUES
('HD01112025000001', 'PC01112025000001', 'KH001', 'NV001', '2025-11-01 11:35', 150000, 1, 'PTTT001'),
('HD02112025000002', 'PC02112025000002', 'KH002', 'NV002', '2025-11-02 12:25', 165000, 1, 'PTTT002'),
('HD03112025000003', 'PC03112025000003', 'KH003', 'NV003', '2025-11-03 15:32', 180000, 1, 'PTTT003'),
('HD04112025000004', 'PC04112025000004', 'KH004', 'NV004', '2025-11-04 16:05', 120000, 1, 'PTTT001'),
('HD05112025000005', 'PC05112025000005', 'KH005', 'NV005', '2025-11-05 15:20', 210000, 1, 'PTTT002'),
('HD06112025000006', 'PC06112025000006', 'KH006', 'NV006', '2025-11-06 10:45', 190000, 1, 'PTTT001'),
('HD07112025000007', 'PC07112025000007', 'KH007', 'NV007', '2025-11-07 19:50', 250000, 1, 'PTTT003'),
('HD08112025000008', 'PC08112025000008', 'KH008', 'NV008', '2025-11-08 17:35', 170000, 1, 'PTTT001'),
('HD09112025000009', 'PC09112025000009', 'KH009', 'NV009', '2025-11-09 11:55', 200000, 1, 'PTTT002'),
('HD10112025000010', 'PC10112025000010', 'KH0010', 'NV0010', '2025-11-10 14:05', 180000, 1, 'PTTT001'),

('HD11112025000011', 'PC11112025000011', 'KH001', 'NV001', '2025-11-11 10:35', 220000, 1, 'PTTT001'),
('HD12112025000012', 'PC12112025000012', 'KH002', 'NV002', '2025-11-12 15:17', 160000, 1, 'PTTT002'),
('HD13112025000013', 'PC13112025000013', 'KH003', 'NV003', '2025-11-13 16:55', 230000, 1, 'PTTT002'),
('HD14112025000014', 'PC14112025000014', 'KH004', 'NV004', '2025-11-14 17:50', 190000, 1, 'PTTT003'),
('HD15112025000015', 'PC15112025000015', 'KH005', 'NV005', '2025-11-15 18:35', 210000, 1, 'PTTT001'),
('HD16112025000016', 'PC16112025000016', 'KH006', 'NV006', '2025-11-16 19:25', 260000, 1, 'PTTT002'),
('HD17112025000017', 'PC17112025000017', 'KH007', 'NV007', '2025-11-17 14:20', 175000, 1, 'PTTT003'),
('HD18112025000018', 'PC18112025000018', 'KH008', 'NV008', '2025-11-18 15:55', 225000, 1, 'PTTT001'),
('HD19112025000019', 'PC19112025000019', 'KH009', 'NV009', '2025-11-19 11:10', 245000, 1, 'PTTT003'),
('HD20112025000020', 'PC20112025000020', 'KH0010', 'NV0010', '2025-11-20 11:55', 195000, 1, 'PTTT002');
GO


INSERT INTO HOADONDV (IDHD, IDDV, SOLUONG) VALUES
-- HD001
('HD01112025000001', 'DV001', 2),   -- 7Up
('HD01112025000001', 'DV021', 1),   -- Khoai tây chiên

-- HD002
('HD02112025000002', 'DV005', 1),   -- Bò Húc
('HD02112025000002', 'DV019', 1),   -- Bánh mì pate

-- HD003
('HD03112025000003', 'DV002', 2),   -- Coca Cola
('HD03112025000003', 'DV016', 1),   -- Kem vani

-- HD004
('HD04112025000004', 'DV003', 1),   -- Pepsi
('HD04112025000004', 'DV025', 1),   -- Nem chua rán

-- HD005
('HD05112025000005', 'DV010', 1),   -- Tài lộc
('HD05112025000005', 'DV020', 1),   -- Bánh tráng trộn

-- HD006
('HD06112025000006', 'DV004', 2),   -- Fanta
('HD06112025000006', 'DV022', 1),   -- Khô gà

-- HD007
('HD07112025000007', 'DV007', 1),   -- Nước cam
('HD07112025000007', 'DV023', 1),   -- Mì tôm trứng xúc xích

-- HD008
('HD08112025000008', 'DV009', 1),   -- Nước chanh
('HD08112025000008', 'DV017', 1),   -- Sinh tố bơ

-- HD009
('HD09112025000009', 'DV006', 2),   -- Nước lọc
('HD09112025000009', 'DV028', 1),   -- Bim bim Oishi cay

-- HD010
('HD10112025000010', 'DV001', 1),   -- 7Up
('HD10112025000010', 'DV024', 1),   -- Mì trộn

-- HD011
('HD11112025000011', 'DV011', 1),   -- Trà đào
('HD11112025000011', 'DV027', 1),   -- Bim bim Lays

-- HD012
('HD12112025000012', 'DV012', 2),   -- Trà sữa
('HD12112025000012', 'DV020', 1),   -- Bánh tráng trộn

-- HD013
('HD13112025000013', 'DV014', 1),   -- Trà gừng
('HD13112025000013', 'DV025', 1),   -- Nem chua rán

-- HD014
('HD14112025000014', 'DV015', 1),   -- Sữa tươi trân châu
('HD14112025000014', 'DV018', 1),   -- Sinh tố xoài

-- HD015
('HD15112025000015', 'DV005', 1),   -- Bò húc
('HD15112025000015', 'DV021', 1),   -- Khoai tây chiên

-- HD016
('HD16112025000016', 'DV003', 2),   -- Pepsi
('HD16112025000016', 'DV019', 1),   -- Bánh mì pate

-- HD017
('HD17112025000017', 'DV009', 1),   -- Nước chanh
('HD17112025000017', 'DV022', 1),   -- Khô gà

-- HD018
('HD18112025000018', 'DV002', 1),   -- Coca Cola
('HD18112025000018', 'DV017', 1),   -- Sinh tố bơ

-- HD019
('HD19112025000019', 'DV008', 1),   -- Nước dừa
('HD19112025000019', 'DV027', 1),   -- Bim bim Lays

-- HD020
('HD20112025000020', 'DV011', 1),   -- Trà đào
('HD20112025000020', 'DV024', 1);   -- Mì trộn
GO


