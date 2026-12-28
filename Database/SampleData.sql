/* ============================================================================
   ĐỀ TÀI: XÂY DỰNG PHẦN MỀM QUẢN LÝ LƯƠNG NHÂN VIÊN CHO DOANH NGHIỆP
   Nhóm 4 – Lớp LTMT2-K16 (HACTECH)
   Tệp: Database/SampleData.sql
   Mục đích: Nạp dữ liệu mẫu đầy đủ theo Mục VI:
             - 04 phòng ban, 05 chức vụ, 16 nhân viên (01 nghỉ việc, 01 đổi phòng)
             - 06 tài khoản đủ 04 vai trò (mật khẩu mẫu "123456" băm SHA-256)
             - 03 kỳ lương (02 kỳ đã đóng, duy nhất 01 kỳ đang mở: 11/2026)
             - Toàn bộ bảng lương đủ 05 trạng thái được tạo 100% bằng EXEC thủ tục
               (không INSERT tay) để ThucLinh và TongQuyLuong luôn chính xác.
   Thứ tự chạy: CreateTables.sql -> StoredProcedures.sql -> SampleData.sql -> TestScripts.sql
   ============================================================================ */

USE QuanLyLuong;
GO

SET NOCOUNT ON;
GO

-- ============================================================================
-- 1. PHÒNG BAN (04 phòng ban)
-- ============================================================================
EXEC usp_PhongBan_Them 'PB_HCNS', N'Phòng Hành chính – Nhân sự';
EXEC usp_PhongBan_Them 'PB_KT',   N'Phòng Kế toán';
EXEC usp_PhongBan_Them 'PB_KD',   N'Phòng Kinh doanh';
EXEC usp_PhongBan_Them 'PB_KYT',  N'Phòng Kỹ thuật';
GO

-- ============================================================================
-- 2. CHỨC VỤ (05 chức vụ)
-- ============================================================================
EXEC usp_ChucVu_Them 'CV_GD', N'Giám đốc';
EXEC usp_ChucVu_Them 'CV_TP', N'Trưởng phòng';
EXEC usp_ChucVu_Them 'CV_KT', N'Kế toán lương';
EXEC usp_ChucVu_Them 'CV_KS', N'Kỹ sư';
EXEC usp_ChucVu_Them 'CV_NV', N'Nhân viên';
GO

-- ============================================================================
-- 3. NHÂN VIÊN (16 nhân viên: đủ 4 phòng ban, 01 nghỉ việc NV015, 01 đổi phòng NV016)
-- ============================================================================
-- Phòng Kỹ thuật (NV001, NV002 khớp ví dụ Bảng 1.2)
EXEC usp_NhanVien_Them 'NV001', N'Nguyễn Văn An',     '1995-03-15', N'Nam', '0912345001', 'PB_KYT',  'CV_KS', 11000000;
EXEC usp_NhanVien_Them 'NV002', N'Trần Thị Bình',     '1997-07-22', N'Nữ',  '0912345002', 'PB_KYT',  'CV_NV',  9000000;
-- Ban Giám đốc & Phòng Hành chính - Nhân sự
EXEC usp_NhanVien_Them 'NV003', N'Lê Minh Cường',     '1985-01-10', N'Nam', '0912345003', 'PB_HCNS', 'CV_GD', 25000000;
EXEC usp_NhanVien_Them 'NV004', N'Phạm Thị Dung',     '1991-11-05', N'Nữ',  '0912345004', 'PB_HCNS', 'CV_TP', 14000000;
EXEC usp_NhanVien_Them 'NV007', N'Đỗ Thanh Hà',       '1998-06-18', N'Nữ',  '0912345007', 'PB_HCNS', 'CV_NV',  8500000;
EXEC usp_NhanVien_Them 'NV008', N'Vũ Quốc Huy',       '1996-09-25', N'Nam', '0912345008', 'PB_HCNS', 'CV_NV',  8500000;
-- Phòng Kế toán
EXEC usp_NhanVien_Them 'NV005', N'Hoàng Thị Lan',     '1993-04-12', N'Nữ',  '0912345005', 'PB_KT',   'CV_KT', 12000000;
EXEC usp_NhanVien_Them 'NV006', N'Ngô Đức Mạnh',      '1994-08-30', N'Nam', '0912345006', 'PB_KT',   'CV_TP', 15000000;
EXEC usp_NhanVien_Them 'NV009', N'Bùi Thị Ngọc',      '1999-02-14', N'Nữ',  '0912345009', 'PB_KT',   'CV_NV',  9000000;
-- Phòng Kinh doanh
EXEC usp_NhanVien_Them 'NV010', N'Đặng Văn Phong',    '1990-12-01', N'Nam', '0912345010', 'PB_KD',   'CV_TP', 14500000;
EXEC usp_NhanVien_Them 'NV011', N'Trịnh Thị Quỳnh',   '1996-05-19', N'Nữ',  '0912345011', 'PB_KD',   'CV_NV',  9500000;
EXEC usp_NhanVien_Them 'NV012', N'Lý Hoàng Sơn',      '1997-10-08', N'Nam', '0912345012', 'PB_KD',   'CV_NV',  9000000;
EXEC usp_NhanVien_Them 'NV013', N'Phan Thị Tâm',      '1998-03-27', N'Nữ',  '0912345013', 'PB_KD',   'CV_NV',  8800000;
EXEC usp_NhanVien_Them 'NV014', N'Nguyễn Hữu Thắng',  '1995-07-11', N'Nam', '0912345014', 'PB_KYT',  'CV_KS', 11500000;
-- NV015: Nhân viên nghỉ việc (sẽ chuyển DangLamViec = 0 sau khi chốt kỳ 09/2026)
EXEC usp_NhanVien_Them 'NV015', N'Trần Quốc Tuấn',    '1994-01-20', N'Nam', '0912345015', 'PB_KD',   'CV_NV',  8500000;
-- NV016: Nhân viên chuyển phòng (tháng 10 ở PB_KD, tháng 11 chuyển sang PB_KYT)
EXEC usp_NhanVien_Them 'NV016', N'Lê Thị Uyên',       '1998-09-09', N'Nữ',  '0912345016', 'PB_KD',   'CV_NV',  9200000;
GO

-- ============================================================================
-- 4. TÀI KHOẢN NGƯỜI DÙNG (06 tài khoản đủ 04 vai trò; SHA-256 của "123456")
-- ============================================================================
DECLARE @Hash123456 CHAR(64) = '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92';

EXEC usp_NguoiDung_Them NULL,    'admin',   @Hash123456, N'Quản trị viên';  -- MaNguoiDung = 1
EXEC usp_NguoiDung_Them 'NV005', 'ketoan',  @Hash123456, N'Kế toán lương';  -- MaNguoiDung = 2
EXEC usp_NguoiDung_Them 'NV003', 'giamdoc', @Hash123456, N'Giám đốc';       -- MaNguoiDung = 3
EXEC usp_NguoiDung_Them 'NV001', 'nv001',   @Hash123456, N'Nhân viên';      -- MaNguoiDung = 4
EXEC usp_NguoiDung_Them 'NV002', 'nv002',   @Hash123456, N'Nhân viên';      -- MaNguoiDung = 5
EXEC usp_NguoiDung_Them 'NV006', 'nv006',   @Hash123456, N'Nhân viên';      -- MaNguoiDung = 6
GO

-- ============================================================================
-- 5. KỲ LƯƠNG & BẢNG LƯƠNG MẪU (TẠO 100% BẰNG THỦ TỤC – ĐỦ 05 TRẠNG THÁI)
-- ============================================================================
DECLARE @MaKy9  INT, @MaKy10 INT, @MaKy11 INT;
DECLARE @MaBL   INT;
DECLARE @KeToan INT = (SELECT MaNguoiDung FROM NguoiDung WHERE TenDangNhap = 'ketoan');
DECLARE @GiamDoc INT = (SELECT MaNguoiDung FROM NguoiDung WHERE TenDangNhap = 'giamdoc');

-- ----------------------------------------------------------------------------
-- 5.1. KỲ THÁNG 09/2026 (22 công chuẩn -> Duyệt & Khóa -> Đóng kỳ)
-- ----------------------------------------------------------------------------
EXEC usp_KyLuong_Them @Thang = 9, @Nam = 2026, @NgayCongChuan = 22;
SET @MaKy9 = (SELECT MaKyLuong FROM KyLuong WHERE Thang = 9 AND Nam = 2026);

EXEC usp_BangLuong_Them @MaKy9, 'PB_KYT', @KeToan, @MaBL OUTPUT;
EXEC usp_ChiTietBangLuong_Them @MaBL, 'NV001', 22.0, 1500000,  500000, 500000;
EXEC usp_ChiTietBangLuong_Them @MaBL, 'NV002', 22.0, 1000000,  300000, 300000;
EXEC usp_ChiTietBangLuong_Them @MaBL, 'NV014', 21.5, 1200000,  500000, 400000;
EXEC usp_BangLuong_GuiDuyet @MaBL;
EXEC usp_BangLuong_Duyet @MaBL, @GiamDoc;

EXEC usp_BangLuong_Them @MaKy9, 'PB_KD', @KeToan, @MaBL OUTPUT;
EXEC usp_ChiTietBangLuong_Them @MaBL, 'NV010', 22.0, 2000000, 1500000, 600000;
EXEC usp_ChiTietBangLuong_Them @MaBL, 'NV011', 21.0, 1000000,  800000, 300000;
EXEC usp_ChiTietBangLuong_Them @MaBL, 'NV015', 20.0,  500000,       0, 200000;
EXEC usp_BangLuong_GuiDuyet @MaBL;
EXEC usp_BangLuong_Duyet @MaBL, @GiamDoc;

EXEC usp_KyLuong_Dong @MaKy9;

-- NV015 nghỉ việc sau kỳ 09/2026 (dùng cờ DangLamViec = 0 theo QT11)
EXEC usp_NhanVien_Sua 'NV015', N'Trần Quốc Tuấn', '1994-01-20', N'Nam', '0912345015', 'PB_KD', 'CV_NV', 8500000, 0;

-- ----------------------------------------------------------------------------
-- 5.2. KỲ THÁNG 10/2026 (22 công chuẩn -> Duyệt & Khóa -> Đóng kỳ)
-- ----------------------------------------------------------------------------
EXEC usp_KyLuong_Them @Thang = 10, @Nam = 2026, @NgayCongChuan = 22;
SET @MaKy10 = (SELECT MaKyLuong FROM KyLuong WHERE Thang = 10 AND Nam = 2026);

EXEC usp_BangLuong_Them @MaKy10, 'PB_KYT', @KeToan, @MaBL OUTPUT;
EXEC usp_ChiTietBangLuong_Them @MaBL, 'NV001', 22.0, 1500000,  800000, 500000;
EXEC usp_ChiTietBangLuong_Them @MaBL, 'NV002', 22.0, 1000000,  500000, 300000;
EXEC usp_BangLuong_GuiDuyet @MaBL;
EXEC usp_BangLuong_Duyet @MaBL, @GiamDoc;

EXEC usp_BangLuong_Them @MaKy10, 'PB_KD', @KeToan, @MaBL OUTPUT;
EXEC usp_ChiTietBangLuong_Them @MaBL, 'NV010', 22.0, 2000000, 2000000, 600000;
EXEC usp_ChiTietBangLuong_Them @MaBL, 'NV011', 22.0, 1000000, 1000000, 300000;
EXEC usp_ChiTietBangLuong_Them @MaBL, 'NV016', 22.0,  800000,  500000, 200000; -- NV016 ở PB_KD kỳ 10
EXEC usp_BangLuong_GuiDuyet @MaBL;
EXEC usp_BangLuong_Duyet @MaBL, @GiamDoc;

EXEC usp_KyLuong_Dong @MaKy10;

-- (Giữ NV016 ở PB_KD khi lập bảng lương kỳ 11 rồi chuyển phòng giữa kỳ để minh họa QT09)

-- ----------------------------------------------------------------------------
-- 5.3. KỲ THÁNG 11/2026 (22 công chuẩn – ĐANG MỞ; tạo đủ 05 trạng thái!)
-- ----------------------------------------------------------------------------
EXEC usp_KyLuong_Them @Thang = 11, @Nam = 2026, @NgayCongChuan = 22;
SET @MaKy11 = (SELECT MaKyLuong FROM KyLuong WHERE Thang = 11 AND Nam = 2026);

-- (A) PB_KYT -> Trạng thái: ĐÃ KHÓA (khớp chính xác ví dụ Bảng 1.2: 13.000.000 + 9.790.909 = 22.790.909)
EXEC usp_BangLuong_Them @MaKy11, 'PB_KYT', @KeToan, @MaBL OUTPUT;
EXEC usp_ChiTietBangLuong_Them @MaBL, 'NV001', 22.0, 1500000, 1000000, 500000; -- 13.000.000
EXEC usp_ChiTietBangLuong_Them @MaBL, 'NV002', 21.0, 1000000,  500000, 300000; --  9.790.909
EXEC usp_BangLuong_GuiDuyet @MaBL;
EXEC usp_BangLuong_Duyet @MaBL, @GiamDoc;

-- (B) PB_KD bản 1 -> Trạng thái: ĐÃ HỦY (nhập nhầm nên hủy để lập lại bản mới theo QT02, QT06)
EXEC usp_BangLuong_Them @MaKy11, 'PB_KD', @KeToan, @MaBL OUTPUT;
EXEC usp_ChiTietBangLuong_Them @MaBL, 'NV010', 20.0, 1000000, 0, 0;
EXEC usp_BangLuong_Huy @MaBL;

-- (C) PB_KD bản 2 -> Trạng thái: CHỜ DUYỆT (có NV016 trước khi chuyển phòng giữa kỳ)
EXEC usp_BangLuong_Them @MaKy11, 'PB_KD', @KeToan, @MaBL OUTPUT;
EXEC usp_ChiTietBangLuong_Them @MaBL, 'NV010', 22.0, 2000000, 1500000, 500000;
EXEC usp_ChiTietBangLuong_Them @MaBL, 'NV011', 21.5, 1000000,  800000, 300000;
EXEC usp_ChiTietBangLuong_Them @MaBL, 'NV012', 22.0,  800000,  500000, 200000;
EXEC usp_ChiTietBangLuong_Them @MaBL, 'NV013', 20.0,  800000,       0, 200000;
EXEC usp_ChiTietBangLuong_Them @MaBL, 'NV016', 22.0,  800000,  300000, 200000;
EXEC usp_BangLuong_GuiDuyet @MaBL;

-- NV016 chuyển phòng từ PB_KD sang PB_KYT giữa kỳ 11/2026 (dùng kiểm thử QT09 ở TC04)
EXEC usp_NhanVien_Sua 'NV016', N'Lê Thị Uyên', '1998-09-09', N'Nữ', '0912345016', 'PB_KYT', 'CV_NV', 9200000, 1;

-- (D) PB_HCNS -> Trạng thái: BỊ TỪ CHỐI (kèm lý do từ chối hợp lệ theo QT07)
EXEC usp_BangLuong_Them @MaKy11, 'PB_HCNS', @KeToan, @MaBL OUTPUT;
EXEC usp_ChiTietBangLuong_Them @MaBL, 'NV003', 22.0, 3000000, 2000000, 1000000;
EXEC usp_ChiTietBangLuong_Them @MaBL, 'NV004', 22.0, 1500000, 1000000,  500000;
EXEC usp_ChiTietBangLuong_Them @MaBL, 'NV007', 21.0,  800000,  300000,  200000;
EXEC usp_ChiTietBangLuong_Them @MaBL, 'NV008', 22.0,  800000,       0,  200000;
EXEC usp_BangLuong_GuiDuyet @MaBL;
EXEC usp_BangLuong_TuChoi @MaBL, @GiamDoc, N'Kiểm tra lại khoản phụ cấp tháng 11 của NV007 trước khi gửi duyệt lại.';

-- (E) PB_KT -> Trạng thái: NHÁP (chưa thêm NV009 để dùng cho TC02, TC03; tổng mẫu vẫn đúng 25 dòng chi tiết)
EXEC usp_BangLuong_Them @MaKy11, 'PB_KT', @KeToan, @MaBL OUTPUT;
EXEC usp_ChiTietBangLuong_Them @MaBL, 'NV005', 22.0, 1200000,  800000, 400000;
EXEC usp_ChiTietBangLuong_Them @MaBL, 'NV006', 22.0, 1800000, 1000000, 500000;
GO

PRINT N'Nạp dữ liệu mẫu thành công (đủ 04 phòng ban, 05 chức vụ, 16 nhân viên, 04 vai trò, 03 kỳ lương, 05 trạng thái bảng lương).';
GO
