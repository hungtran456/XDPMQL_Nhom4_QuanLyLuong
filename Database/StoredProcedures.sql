/* ============================================================================
   ĐỀ TÀI: XÂY DỰNG PHẦN MỀM QUẢN LÝ LƯƠNG NHÂN VIÊN CHO DOANH NGHIỆP
   Nhóm 4 – Lớp LTMT2-K16 (HACTECH)
   Tệp: Database/StoredProcedures.sql
   Mục đích: Xây dựng hệ thống Stored Procedure (tiền tố usp_) gồm 05 nhóm
             theo đúng Mục V của giảng viên; phát lỗi bằng THROW 50001..50020.
   Thứ tự chạy: CreateTables.sql -> StoredProcedures.sql -> SampleData.sql -> TestScripts.sql
   ============================================================================ */

USE QuanLyLuong;
GO

/* ============================================================================
   NHÓM 1 – QUẢN LÝ DANH MỤC (PhongBan, ChucVu, NhanVien, KyLuong)
   ============================================================================ */

-- 1.1. Phòng ban
CREATE OR ALTER PROCEDURE usp_PhongBan_DanhSach
    @ChiDangHoatDong BIT = 0
AS
BEGIN
    SET NOCOUNT ON;
    SELECT MaPhongBan, TenPhongBan, HoatDong
    FROM PhongBan
    WHERE @ChiDangHoatDong = 0 OR HoatDong = 1
    ORDER BY MaPhongBan;
END;
GO

CREATE OR ALTER PROCEDURE usp_PhongBan_Them
    @MaPhongBan  VARCHAR(10),
    @TenPhongBan NVARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (SELECT 1 FROM PhongBan WHERE MaPhongBan = @MaPhongBan)
        THROW 50001, N'Mã phòng ban đã tồn tại.', 1;
    IF EXISTS (SELECT 1 FROM PhongBan WHERE TenPhongBan = @TenPhongBan)
        THROW 50001, N'Tên phòng ban đã tồn tại.', 1;

    INSERT INTO PhongBan (MaPhongBan, TenPhongBan, HoatDong)
    VALUES (@MaPhongBan, @TenPhongBan, 1);
END;
GO

CREATE OR ALTER PROCEDURE usp_PhongBan_Sua
    @MaPhongBan  VARCHAR(10),
    @TenPhongBan NVARCHAR(50),
    @HoatDong    BIT
AS
BEGIN
    SET NOCOUNT ON;
    IF NOT EXISTS (SELECT 1 FROM PhongBan WHERE MaPhongBan = @MaPhongBan)
        THROW 50002, N'Không tìm thấy phòng ban cần cập nhật.', 1;
    IF EXISTS (SELECT 1 FROM PhongBan WHERE TenPhongBan = @TenPhongBan AND MaPhongBan <> @MaPhongBan)
        THROW 50001, N'Tên phòng ban đã trùng với phòng ban khác.', 1;

    UPDATE PhongBan
    SET TenPhongBan = @TenPhongBan,
        HoatDong    = @HoatDong
    WHERE MaPhongBan = @MaPhongBan;
END;
GO

CREATE OR ALTER PROCEDURE usp_PhongBan_Xoa
    @MaPhongBan VARCHAR(10)
AS
BEGIN
    SET NOCOUNT ON;
    IF NOT EXISTS (SELECT 1 FROM PhongBan WHERE MaPhongBan = @MaPhongBan)
        THROW 50002, N'Không tìm thấy phòng ban cần xóa.', 1;
    IF EXISTS (SELECT 1 FROM NhanVien WHERE MaPhongBan = @MaPhongBan)
        OR EXISTS (SELECT 1 FROM BangLuong WHERE MaPhongBan = @MaPhongBan)
        THROW 50003, N'Phòng ban đã có nhân viên hoặc bảng lương phát sinh, không thể xóa (hãy chuyển sang ngừng hoạt động – QT11).', 1;

    DELETE FROM PhongBan WHERE MaPhongBan = @MaPhongBan;
END;
GO

-- 1.2. Chức vụ
CREATE OR ALTER PROCEDURE usp_ChucVu_DanhSach
    @ChiDangHoatDong BIT = 0
AS
BEGIN
    SET NOCOUNT ON;
    SELECT MaChucVu, TenChucVu, HoatDong
    FROM ChucVu
    WHERE @ChiDangHoatDong = 0 OR HoatDong = 1
    ORDER BY MaChucVu;
END;
GO

CREATE OR ALTER PROCEDURE usp_ChucVu_Them
    @MaChucVu  VARCHAR(10),
    @TenChucVu NVARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (SELECT 1 FROM ChucVu WHERE MaChucVu = @MaChucVu)
        THROW 50001, N'Mã chức vụ đã tồn tại.', 1;
    IF EXISTS (SELECT 1 FROM ChucVu WHERE TenChucVu = @TenChucVu)
        THROW 50001, N'Tên chức vụ đã tồn tại.', 1;

    INSERT INTO ChucVu (MaChucVu, TenChucVu, HoatDong)
    VALUES (@MaChucVu, @TenChucVu, 1);
END;
GO

CREATE OR ALTER PROCEDURE usp_ChucVu_Sua
    @MaChucVu  VARCHAR(10),
    @TenChucVu NVARCHAR(50),
    @HoatDong  BIT
AS
BEGIN
    SET NOCOUNT ON;
    IF NOT EXISTS (SELECT 1 FROM ChucVu WHERE MaChucVu = @MaChucVu)
        THROW 50002, N'Không tìm thấy chức vụ cần cập nhật.', 1;
    IF EXISTS (SELECT 1 FROM ChucVu WHERE TenChucVu = @TenChucVu AND MaChucVu <> @MaChucVu)
        THROW 50001, N'Tên chức vụ đã trùng với chức vụ khác.', 1;

    UPDATE ChucVu
    SET TenChucVu = @TenChucVu,
        HoatDong  = @HoatDong
    WHERE MaChucVu = @MaChucVu;
END;
GO

CREATE OR ALTER PROCEDURE usp_ChucVu_Xoa
    @MaChucVu VARCHAR(10)
AS
BEGIN
    SET NOCOUNT ON;
    IF NOT EXISTS (SELECT 1 FROM ChucVu WHERE MaChucVu = @MaChucVu)
        THROW 50002, N'Không tìm thấy chức vụ cần xóa.', 1;
    IF EXISTS (SELECT 1 FROM NhanVien WHERE MaChucVu = @MaChucVu)
        THROW 50003, N'Chức vụ đã gắn với nhân viên, không thể xóa (hãy chuyển sang ngừng hoạt động – QT11).', 1;

    DELETE FROM ChucVu WHERE MaChucVu = @MaChucVu;
END;
GO

-- 1.3. Nhân viên (nạp lưới dùng usp_NhanVien_TimKiem)
CREATE OR ALTER PROCEDURE usp_NhanVien_Them
    @MaNV        VARCHAR(10),
    @HoTen       NVARCHAR(50),
    @NgaySinh    DATE           = NULL,
    @GioiTinh    NVARCHAR(5)    = NULL,
    @SoDienThoai VARCHAR(12)    = NULL,
    @MaPhongBan  VARCHAR(10),
    @MaChucVu    VARCHAR(10),
    @LuongCoBan  DECIMAL(18,0)
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (SELECT 1 FROM NhanVien WHERE MaNV = @MaNV)
        THROW 50001, N'Mã nhân viên đã tồn tại.', 1;
    IF @LuongCoBan < 0
        THROW 50004, N'Lương cơ bản không được âm (QT04).', 1;
    IF NOT EXISTS (SELECT 1 FROM PhongBan WHERE MaPhongBan = @MaPhongBan AND HoatDong = 1)
        THROW 50002, N'Phòng ban không tồn tại hoặc đã ngừng hoạt động.', 1;
    IF NOT EXISTS (SELECT 1 FROM ChucVu WHERE MaChucVu = @MaChucVu AND HoatDong = 1)
        THROW 50002, N'Chức vụ không tồn tại hoặc đã ngừng hoạt động.', 1;

    INSERT INTO NhanVien (MaNV, HoTen, NgaySinh, GioiTinh, SoDienThoai, MaPhongBan, MaChucVu, LuongCoBan, DangLamViec)
    VALUES (@MaNV, @HoTen, @NgaySinh, @GioiTinh, @SoDienThoai, @MaPhongBan, @MaChucVu, @LuongCoBan, 1);
END;
GO

CREATE OR ALTER PROCEDURE usp_NhanVien_Sua
    @MaNV        VARCHAR(10),
    @HoTen       NVARCHAR(50),
    @NgaySinh    DATE           = NULL,
    @GioiTinh    NVARCHAR(5)    = NULL,
    @SoDienThoai VARCHAR(12)    = NULL,
    @MaPhongBan  VARCHAR(10),
    @MaChucVu    VARCHAR(10),
    @LuongCoBan  DECIMAL(18,0),
    @DangLamViec BIT
AS
BEGIN
    SET NOCOUNT ON;
    IF NOT EXISTS (SELECT 1 FROM NhanVien WHERE MaNV = @MaNV)
        THROW 50002, N'Không tìm thấy nhân viên cần cập nhật.', 1;
    IF @LuongCoBan < 0
        THROW 50004, N'Lương cơ bản không được âm (QT04).', 1;
    IF NOT EXISTS (SELECT 1 FROM PhongBan WHERE MaPhongBan = @MaPhongBan AND HoatDong = 1)
        THROW 50002, N'Phòng ban không tồn tại hoặc đã ngừng hoạt động.', 1;
    IF NOT EXISTS (SELECT 1 FROM ChucVu WHERE MaChucVu = @MaChucVu AND HoatDong = 1)
        THROW 50002, N'Chức vụ không tồn tại hoặc đã ngừng hoạt động.', 1;

    UPDATE NhanVien
    SET HoTen       = @HoTen,
        NgaySinh    = @NgaySinh,
        GioiTinh    = @GioiTinh,
        SoDienThoai = @SoDienThoai,
        MaPhongBan  = @MaPhongBan,
        MaChucVu    = @MaChucVu,
        LuongCoBan  = @LuongCoBan,
        DangLamViec = @DangLamViec
    WHERE MaNV = @MaNV;
END;
GO

CREATE OR ALTER PROCEDURE usp_NhanVien_Xoa
    @MaNV VARCHAR(10)
AS
BEGIN
    SET NOCOUNT ON;
    IF NOT EXISTS (SELECT 1 FROM NhanVien WHERE MaNV = @MaNV)
        THROW 50002, N'Không tìm thấy nhân viên cần xóa.', 1;
    IF EXISTS (SELECT 1 FROM ChiTietBangLuong WHERE MaNV = @MaNV)
        OR EXISTS (SELECT 1 FROM NguoiDung WHERE MaNV = @MaNV)
        THROW 50003, N'Nhân viên đã phát sinh bảng lương hoặc có tài khoản, không thể xóa (hãy chuyển sang nghỉ việc – QT11).', 1;

    DELETE FROM NhanVien WHERE MaNV = @MaNV;
END;
GO

-- 1.4. Kỳ lương (QT01: chỉ 1 kỳ mở; QT05: chặn sửa ngày công chuẩn; QT11: đóng kỳ)
CREATE OR ALTER PROCEDURE usp_KyLuong_DanhSach
    @ChiDangMo BIT = 0
AS
BEGIN
    SET NOCOUNT ON;
    SELECT MaKyLuong, Thang, Nam, NgayCongChuan, DangMo
    FROM KyLuong
    WHERE @ChiDangMo = 0 OR DangMo = 1
    ORDER BY Nam DESC, Thang DESC;
END;
GO

CREATE OR ALTER PROCEDURE usp_KyLuong_Them
    @Thang         INT,
    @Nam           INT,
    @NgayCongChuan INT = 22
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (SELECT 1 FROM KyLuong WHERE DangMo = 1)
        THROW 50005, N'Hiện vẫn còn kỳ lương đang mở; chỉ được mở kỳ mới khi kỳ trước đã đóng (QT01).', 1;
    IF EXISTS (SELECT 1 FROM KyLuong WHERE Thang = @Thang AND Nam = @Nam)
        THROW 50001, N'Kỳ lương tháng/năm này đã tồn tại.', 1;
    IF @NgayCongChuan NOT BETWEEN 1 AND 31
        THROW 50004, N'Ngày công chuẩn phải nằm trong khoảng từ 1 đến 31.', 1;

    INSERT INTO KyLuong (Thang, Nam, NgayCongChuan, DangMo)
    VALUES (@Thang, @Nam, @NgayCongChuan, 1);

    SELECT CAST(SCOPE_IDENTITY() AS INT) AS MaKyLuong;
END;
GO

CREATE OR ALTER PROCEDURE usp_KyLuong_Sua
    @MaKyLuong     INT,
    @NgayCongChuan INT
AS
BEGIN
    SET NOCOUNT ON;
    IF NOT EXISTS (SELECT 1 FROM KyLuong WHERE MaKyLuong = @MaKyLuong)
        THROW 50002, N'Không tìm thấy kỳ lương cần cập nhật.', 1;
    IF EXISTS (SELECT 1 FROM KyLuong WHERE MaKyLuong = @MaKyLuong AND DangMo = 0)
        THROW 50006, N'Kỳ lương đã đóng, không thể sửa ngày công chuẩn.', 1;
    IF EXISTS (SELECT 1 FROM BangLuong WHERE MaKyLuong = @MaKyLuong AND TrangThai <> N'Đã hủy')
        THROW 50007, N'Kỳ lương đã phát sinh bảng lương hiệu lực, không được sửa ngày công chuẩn (QT05).', 1;
    IF @NgayCongChuan NOT BETWEEN 1 AND 31
        THROW 50004, N'Ngày công chuẩn phải nằm trong khoảng từ 1 đến 31.', 1;

    UPDATE KyLuong
    SET NgayCongChuan = @NgayCongChuan
    WHERE MaKyLuong = @MaKyLuong;
END;
GO

CREATE OR ALTER PROCEDURE usp_KyLuong_Dong
    @MaKyLuong INT
AS
BEGIN
    SET NOCOUNT ON;
    IF NOT EXISTS (SELECT 1 FROM KyLuong WHERE MaKyLuong = @MaKyLuong)
        THROW 50002, N'Không tìm thấy kỳ lương cần đóng.', 1;
    IF EXISTS (SELECT 1 FROM KyLuong WHERE MaKyLuong = @MaKyLuong AND DangMo = 0)
        THROW 50006, N'Kỳ lương này đã được đóng trước đó.', 1;
    IF EXISTS (
        SELECT 1 FROM BangLuong
        WHERE MaKyLuong = @MaKyLuong
          AND TrangThai IN (N'Nháp', N'Chờ duyệt', N'Bị từ chối')
    )
        THROW 50008, N'Không thể đóng kỳ lương vì vẫn còn bảng lương ở trạng thái Nháp, Chờ duyệt hoặc Bị từ chối (QT11).', 1;

    UPDATE KyLuong
    SET DangMo = 0
    WHERE MaKyLuong = @MaKyLuong;
END;
GO

/* ============================================================================
   NHÓM 2 – TÀI KHOẢN & ĐĂNG NHẬP (NguoiDung)
   ============================================================================ */

CREATE OR ALTER PROCEDURE usp_NguoiDung_DangNhap
    @TenDangNhap VARCHAR(30),
    @MatKhauBam  CHAR(64)
AS
BEGIN
    SET NOCOUNT ON;
    SELECT nd.MaNguoiDung, nd.MaNV, nv.HoTen, nd.TenDangNhap, nd.VaiTro, nd.HoatDong
    FROM NguoiDung nd
    LEFT JOIN NhanVien nv ON nd.MaNV = nv.MaNV
    WHERE nd.TenDangNhap = @TenDangNhap
      AND nd.MatKhauBam  = @MatKhauBam
      AND nd.HoatDong    = 1;
END;
GO

CREATE OR ALTER PROCEDURE usp_NguoiDung_DanhSach
AS
BEGIN
    SET NOCOUNT ON;
    SELECT nd.MaNguoiDung, nd.MaNV, nv.HoTen, nd.TenDangNhap, nd.VaiTro, nd.HoatDong
    FROM NguoiDung nd
    LEFT JOIN NhanVien nv ON nd.MaNV = nv.MaNV
    ORDER BY nd.MaNguoiDung;
END;
GO

CREATE OR ALTER PROCEDURE usp_NguoiDung_Them
    @MaNV        VARCHAR(10)  = NULL,
    @TenDangNhap VARCHAR(30),
    @MatKhauBam  CHAR(64),
    @VaiTro      NVARCHAR(20)
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (SELECT 1 FROM NguoiDung WHERE TenDangNhap = @TenDangNhap)
        THROW 50001, N'Tên đăng nhập đã tồn tại.', 1;
    IF @VaiTro <> N'Quản trị viên' AND @MaNV IS NULL
        THROW 50009, N'Tài khoản nghiệp vụ bắt buộc phải gắn với một mã nhân viên.', 1;
    IF @MaNV IS NOT NULL
    BEGIN
        IF NOT EXISTS (SELECT 1 FROM NhanVien WHERE MaNV = @MaNV)
            THROW 50002, N'Mã nhân viên không tồn tại.', 1;
        IF EXISTS (SELECT 1 FROM NguoiDung WHERE MaNV = @MaNV)
            THROW 50009, N'Nhân viên này đã được cấp tài khoản đăng nhập.', 1;
    END;

    INSERT INTO NguoiDung (MaNV, TenDangNhap, MatKhauBam, VaiTro, HoatDong)
    VALUES (@MaNV, @TenDangNhap, @MatKhauBam, @VaiTro, 1);

    SELECT CAST(SCOPE_IDENTITY() AS INT) AS MaNguoiDung;
END;
GO

CREATE OR ALTER PROCEDURE usp_NguoiDung_Sua
    @MaNguoiDung INT,
    @MaNV        VARCHAR(10)  = NULL,
    @VaiTro      NVARCHAR(20),
    @HoatDong    BIT,
    @MatKhauBam  CHAR(64)     = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF NOT EXISTS (SELECT 1 FROM NguoiDung WHERE MaNguoiDung = @MaNguoiDung)
        THROW 50002, N'Không tìm thấy tài khoản cần cập nhật.', 1;
    IF @VaiTro <> N'Quản trị viên' AND @MaNV IS NULL
        THROW 50009, N'Tài khoản nghiệp vụ bắt buộc phải gắn với một mã nhân viên.', 1;
    IF @MaNV IS NOT NULL
    BEGIN
        IF NOT EXISTS (SELECT 1 FROM NhanVien WHERE MaNV = @MaNV)
            THROW 50002, N'Mã nhân viên không tồn tại.', 1;
        IF EXISTS (SELECT 1 FROM NguoiDung WHERE MaNV = @MaNV AND MaNguoiDung <> @MaNguoiDung)
            THROW 50009, N'Nhân viên này đã được gắn với một tài khoản khác.', 1;
    END;

    UPDATE NguoiDung
    SET MaNV       = @MaNV,
        VaiTro     = @VaiTro,
        HoatDong   = @HoatDong,
        MatKhauBam = ISNULL(@MatKhauBam, MatKhauBam)
    WHERE MaNguoiDung = @MaNguoiDung;
END;
GO

/* ============================================================================
   NHÓM 3 – NGHIỆP VỤ BẢNG LƯƠNG (Master – Detail & Phê duyệt)
   ============================================================================ */

-- 3.1. Lập bảng lương phòng ban (luôn lưu trạng thái Nháp; trả MaBangLuong)
CREATE OR ALTER PROCEDURE usp_BangLuong_Them
    @MaKyLuong   INT,
    @MaPhongBan  VARCHAR(10),
    @NguoiLap    INT,
    @MaBangLuong INT = NULL OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

    -- QT01: Kỳ lương phải đang mở
    IF NOT EXISTS (SELECT 1 FROM KyLuong WHERE MaKyLuong = @MaKyLuong AND DangMo = 1)
        THROW 50010, N'Kỳ lương không tồn tại hoặc đã đóng, không thể lập bảng lương (QT01).', 1;

    -- Kiểm tra phòng ban hoạt động
    IF NOT EXISTS (SELECT 1 FROM PhongBan WHERE MaPhongBan = @MaPhongBan AND HoatDong = 1)
        THROW 50002, N'Phòng ban không tồn tại hoặc đã ngừng hoạt động.', 1;

    -- UC01-A5: Không cho lập bảng lương rỗng khi phòng ban chưa có nhân viên đang làm việc
    IF NOT EXISTS (SELECT 1 FROM NhanVien WHERE MaPhongBan = @MaPhongBan AND DangLamViec = 1)
        THROW 50020, N'Phòng ban chưa có nhân viên đang làm việc, không thể lập bảng lương rỗng (UC01-A5).', 1;

    -- QT02: Mỗi phòng ban chỉ có 01 bảng lương hiệu lực trong kỳ (thay cho filtered unique index)
    IF EXISTS (
        SELECT 1 FROM BangLuong
        WHERE MaKyLuong  = @MaKyLuong
          AND MaPhongBan = @MaPhongBan
          AND TrangThai <> N'Đã hủy'
    )
        THROW 50011, N'Phòng ban này đã có bảng lương còn hiệu lực trong kỳ lương hiện tại (QT02).', 1;

    INSERT INTO BangLuong (MaKyLuong, MaPhongBan, NguoiLap, NgayLap, TrangThai, TongQuyLuong)
    VALUES (@MaKyLuong, @MaPhongBan, @NguoiLap, GETDATE(), N'Nháp', 0);

    SET @MaBangLuong = CAST(SCOPE_IDENTITY() AS INT);
    SELECT @MaBangLuong AS MaBangLuong;
END;
GO

-- 3.2. Thêm 01 dòng chi tiết bảng lương (chốt lương & chức vụ, tính thực lĩnh, cộng tổng quỹ)
CREATE OR ALTER PROCEDURE usp_ChiTietBangLuong_Them
    @MaBangLuong INT,
    @MaNV        VARCHAR(10),
    @SoNgayCong  DECIMAL(4,1),
    @PhuCap      DECIMAL(18,0) = 0,
    @Thuong      DECIMAL(18,0) = 0,
    @KhauTru     DECIMAL(18,0) = 0
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    DECLARE @MaKyLuong     INT,
            @TrangThai     NVARCHAR(15),
            @DangMo        BIT,
            @NgayCongChuan INT,
            @LuongCoBan    DECIMAL(18,0),
            @TenChucVu     NVARCHAR(50),
            @ThucLinh      DECIMAL(18,0);

    SELECT @MaKyLuong     = bl.MaKyLuong,
           @TrangThai     = bl.TrangThai,
           @DangMo        = kl.DangMo,
           @NgayCongChuan = kl.NgayCongChuan
    FROM BangLuong bl
    INNER JOIN KyLuong kl ON bl.MaKyLuong = kl.MaKyLuong
    WHERE bl.MaBangLuong = @MaBangLuong;

    IF @MaKyLuong IS NULL
        THROW 50002, N'Không tìm thấy bảng lương.', 1;

    -- QT01 & QT06
    IF @DangMo = 0
        THROW 50010, N'Kỳ lương đã đóng, không thể thêm hoặc sửa chi tiết bảng lương (QT01).', 1;
    IF @TrangThai NOT IN (N'Nháp', N'Bị từ chối')
        THROW 50012, N'Chỉ được chỉnh sửa chi tiết khi bảng lương đang ở trạng thái Nháp hoặc Bị từ chối (QT06).', 1;

    -- QT03: Số ngày công hợp lệ (0 <= SoNgayCong <= NgayCongChuan + 5 và <= 31)
    IF @SoNgayCong < 0 OR @SoNgayCong > 31 OR @SoNgayCong > (@NgayCongChuan + 5)
        THROW 50013, N'Số ngày công không hợp lệ: phải từ 0 đến tối đa (Ngày công chuẩn + 5) và không quá 31 ngày (QT03).', 1;

    -- QT04: Các khoản tiền không âm
    IF @PhuCap < 0 OR @Thuong < 0 OR @KhauTru < 0
        THROW 50014, N'Phụ cấp, thưởng và khấu trừ phải lớn hơn hoặc bằng 0 (QT04).', 1;

    -- QT09: Mỗi nhân viên tối đa 01 dòng trong các bảng lương còn hiệu lực cùng kỳ
    IF EXISTS (
        SELECT 1
        FROM ChiTietBangLuong ct
        INNER JOIN BangLuong bl ON ct.MaBangLuong = bl.MaBangLuong
        WHERE bl.MaKyLuong = @MaKyLuong
          AND bl.TrangThai <> N'Đã hủy'
          AND ct.MaNV = @MaNV
    )
        THROW 50015, N'Nhân viên này đã có dòng lương ở bảng lương còn hiệu lực trong cùng kỳ lương (QT09).', 1;

    -- QT05: Lấy bản chốt Lương cơ bản và Tên chức vụ từ NhanVien & ChucVu
    SELECT @LuongCoBan = nv.LuongCoBan,
           @TenChucVu  = cv.TenChucVu
    FROM NhanVien nv
    INNER JOIN ChucVu cv ON nv.MaChucVu = cv.MaChucVu
    WHERE nv.MaNV = @MaNV;

    IF @LuongCoBan IS NULL
        THROW 50002, N'Không tìm thấy hồ sơ nhân viên.', 1;

    -- QT08: Tính Thực lĩnh và làm tròn đến đơn vị đồng (không nhận từ form)
    SET @ThucLinh = ROUND(
        (CAST(@LuongCoBan AS DECIMAL(18,6)) / @NgayCongChuan) * @SoNgayCong
        + @PhuCap + @Thuong - @KhauTru,
        0
    );

    -- QT04: Thực lĩnh không được âm
    IF @ThucLinh < 0
        THROW 50016, N'Khoản khấu trừ vượt quá thu nhập làm Thực lĩnh bị âm, không thể lưu (QT04).', 1;

    INSERT INTO ChiTietBangLuong (
        MaBangLuong, MaNV, SoNgayCong, LuongCoBan, TenChucVu, PhuCap, Thuong, KhauTru, ThucLinh
    )
    VALUES (
        @MaBangLuong, @MaNV, @SoNgayCong, @LuongCoBan, @TenChucVu, @PhuCap, @Thuong, @KhauTru, @ThucLinh
    );

    -- Cập nhật TongQuyLuong trên bảng Master (dữ liệu bị thay đổi trong cùng giao tác)
    UPDATE BangLuong
    SET TongQuyLuong = TongQuyLuong + @ThucLinh
    WHERE MaBangLuong = @MaBangLuong;
END;
GO

-- 3.3. Xóa toàn bộ dòng chi tiết của bảng lương khi sửa (đưa TongQuyLuong về 0)
CREATE OR ALTER PROCEDURE usp_ChiTietBangLuong_XoaTheoBang
    @MaBangLuong INT
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @TrangThai NVARCHAR(15), @DangMo BIT;
    SELECT @TrangThai = bl.TrangThai, @DangMo = kl.DangMo
    FROM BangLuong bl
    INNER JOIN KyLuong kl ON bl.MaKyLuong = kl.MaKyLuong
    WHERE bl.MaBangLuong = @MaBangLuong;

    IF @TrangThai IS NULL
        THROW 50002, N'Không tìm thấy bảng lương.', 1;
    IF @DangMo = 0
        THROW 50010, N'Kỳ lương đã đóng, không thể sửa bảng lương (QT01).', 1;
    IF @TrangThai NOT IN (N'Nháp', N'Bị từ chối')
        THROW 50012, N'Chỉ được sửa bảng lương khi đang ở trạng thái Nháp hoặc Bị từ chối (QT06).', 1;

    DELETE FROM ChiTietBangLuong WHERE MaBangLuong = @MaBangLuong;

    UPDATE BangLuong
    SET TongQuyLuong = 0
    WHERE MaBangLuong = @MaBangLuong;
END;
GO

-- 3.4. Gửi duyệt bảng lương (Nháp / Bị từ chối -> Chờ duyệt)
CREATE OR ALTER PROCEDURE usp_BangLuong_GuiDuyet
    @MaBangLuong INT
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @TrangThai NVARCHAR(15), @DangMo BIT;
    SELECT @TrangThai = bl.TrangThai, @DangMo = kl.DangMo
    FROM BangLuong bl
    INNER JOIN KyLuong kl ON bl.MaKyLuong = kl.MaKyLuong
    WHERE bl.MaBangLuong = @MaBangLuong;

    IF @TrangThai IS NULL
        THROW 50002, N'Không tìm thấy bảng lương.', 1;
    IF @DangMo = 0
        THROW 50010, N'Kỳ lương đã đóng, không thể gửi duyệt (QT01).', 1;
    IF @TrangThai NOT IN (N'Nháp', N'Bị từ chối')
        THROW 50012, N'Chỉ được gửi duyệt bảng lương đang ở trạng thái Nháp hoặc Bị từ chối (QT06).', 1;
    IF NOT EXISTS (SELECT 1 FROM ChiTietBangLuong WHERE MaBangLuong = @MaBangLuong)
        THROW 50017, N'Bảng lương chưa có dòng chi tiết nhân viên nào, không thể gửi duyệt.', 1;

    UPDATE BangLuong
    SET TrangThai = N'Chờ duyệt'
    WHERE MaBangLuong = @MaBangLuong;
END;
GO

-- 3.5. Hủy bảng lương (Nháp / Bị từ chối -> Đã hủy)
CREATE OR ALTER PROCEDURE usp_BangLuong_Huy
    @MaBangLuong INT
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @TrangThai NVARCHAR(15), @DangMo BIT;
    SELECT @TrangThai = bl.TrangThai, @DangMo = kl.DangMo
    FROM BangLuong bl
    INNER JOIN KyLuong kl ON bl.MaKyLuong = kl.MaKyLuong
    WHERE bl.MaBangLuong = @MaBangLuong;

    IF @TrangThai IS NULL
        THROW 50002, N'Không tìm thấy bảng lương.', 1;
    IF @DangMo = 0
        THROW 50010, N'Kỳ lương đã đóng, không thể hủy bảng lương (QT01).', 1;
    IF @TrangThai NOT IN (N'Nháp', N'Bị từ chối')
        THROW 50012, N'Chỉ được hủy bảng lương khi đang ở trạng thái Nháp hoặc Bị từ chối (QT06).', 1;

    UPDATE BangLuong
    SET TrangThai = N'Đã hủy'
    WHERE MaBangLuong = @MaBangLuong;
END;
GO

-- 3.6. Giám đốc Duyệt & Khóa bảng lương (Chờ duyệt -> Đã khóa; đặt LyDoTuChoi = NULL)
CREATE OR ALTER PROCEDURE usp_BangLuong_Duyet
    @MaBangLuong INT,
    @NguoiDuyet  INT
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @TrangThai NVARCHAR(15);
    SELECT @TrangThai = TrangThai FROM BangLuong WHERE MaBangLuong = @MaBangLuong;

    IF @TrangThai IS NULL
        THROW 50002, N'Không tìm thấy bảng lương.', 1;
    IF @TrangThai <> N'Chờ duyệt'
        THROW 50018, N'Chỉ được duyệt và khóa bảng lương đang ở trạng thái Chờ duyệt (QT07).', 1;

    UPDATE BangLuong
    SET TrangThai  = N'Đã khóa',
        NguoiDuyet = @NguoiDuyet,
        NgayDuyet  = GETDATE(),
        LyDoTuChoi = NULL
    WHERE MaBangLuong = @MaBangLuong;
END;
GO

-- 3.7. Giám đốc Từ chối bảng lương (Chờ duyệt -> Bị từ chối; bắt buộc có LyDoTuChoi)
CREATE OR ALTER PROCEDURE usp_BangLuong_TuChoi
    @MaBangLuong INT,
    @NguoiDuyet  INT,
    @LyDoTuChoi  NVARCHAR(200)
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @TrangThai NVARCHAR(15);
    SELECT @TrangThai = TrangThai FROM BangLuong WHERE MaBangLuong = @MaBangLuong;

    IF @TrangThai IS NULL
        THROW 50002, N'Không tìm thấy bảng lương.', 1;
    IF @TrangThai <> N'Chờ duyệt'
        THROW 50018, N'Chỉ được từ chối bảng lương đang ở trạng thái Chờ duyệt (QT07).', 1;
    IF @LyDoTuChoi IS NULL OR LEN(LTRIM(RTRIM(@LyDoTuChoi))) = 0
        THROW 50019, N'Bắt buộc phải nhập lý do khi từ chối bảng lương (QT07).', 1;

    UPDATE BangLuong
    SET TrangThai  = N'Bị từ chối',
        NguoiDuyet = @NguoiDuyet,
        NgayDuyet  = GETDATE(),
        LyDoTuChoi = LTRIM(RTRIM(@LyDoTuChoi))
    WHERE MaBangLuong = @MaBangLuong;
END;
GO

/* ============================================================================
   NHÓM 4 – TRA CỨU & TÌM KIẾM
   ============================================================================ */

CREATE OR ALTER PROCEDURE usp_NhanVien_TimKiem
    @TuKhoa      NVARCHAR(50) = NULL,
    @MaPhongBan  VARCHAR(10)  = NULL,
    @MaChucVu    VARCHAR(10)  = NULL,
    @DangLamViec BIT          = NULL
AS
BEGIN
    SET NOCOUNT ON;
    SELECT nv.MaNV, nv.HoTen, nv.NgaySinh, nv.GioiTinh, nv.SoDienThoai,
           nv.MaPhongBan, pb.TenPhongBan,
           nv.MaChucVu, cv.TenChucVu,
           nv.LuongCoBan, nv.DangLamViec
    FROM NhanVien nv
    INNER JOIN PhongBan pb ON nv.MaPhongBan = pb.MaPhongBan
    INNER JOIN ChucVu cv   ON nv.MaChucVu   = cv.MaChucVu
    WHERE (@TuKhoa IS NULL OR @TuKhoa = N'' OR nv.MaNV LIKE N'%' + @TuKhoa + N'%' OR nv.HoTen LIKE N'%' + @TuKhoa + N'%')
      AND (@MaPhongBan IS NULL OR @MaPhongBan = '' OR nv.MaPhongBan = @MaPhongBan)
      AND (@MaChucVu   IS NULL OR @MaChucVu   = '' OR nv.MaChucVu   = @MaChucVu)
      AND (@DangLamViec IS NULL OR nv.DangLamViec = @DangLamViec)
    ORDER BY nv.MaPhongBan, nv.MaNV;
END;
GO

CREATE OR ALTER PROCEDURE usp_BangLuong_TimKiem
    @MaKyLuong  INT          = NULL,
    @MaPhongBan VARCHAR(10)  = NULL,
    @TrangThai  NVARCHAR(15) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    SELECT bl.MaBangLuong, bl.MaKyLuong, kl.Thang, kl.Nam, kl.NgayCongChuan,
           bl.MaPhongBan, pb.TenPhongBan,
           bl.NguoiLap, ndLap.TenDangNhap AS TenNguoiLap, bl.NgayLap,
           bl.TrangThai, bl.TongQuyLuong,
           bl.NguoiDuyet, ndDuyet.TenDangNhap AS TenNguoiDuyet, bl.NgayDuyet, bl.LyDoTuChoi
    FROM BangLuong bl
    INNER JOIN KyLuong kl        ON bl.MaKyLuong  = kl.MaKyLuong
    INNER JOIN PhongBan pb       ON bl.MaPhongBan = pb.MaPhongBan
    INNER JOIN NguoiDung ndLap   ON bl.NguoiLap   = ndLap.MaNguoiDung
    LEFT  JOIN NguoiDung ndDuyet ON bl.NguoiDuyet = ndDuyet.MaNguoiDung
    WHERE (@MaKyLuong  IS NULL OR bl.MaKyLuong  = @MaKyLuong)
      AND (@MaPhongBan IS NULL OR @MaPhongBan = '' OR bl.MaPhongBan = @MaPhongBan)
      AND (@TrangThai  IS NULL OR @TrangThai  = N'' OR bl.TrangThai  = @TrangThai)
    ORDER BY kl.Nam DESC, kl.Thang DESC, bl.MaBangLuong DESC;
END;
GO

CREATE OR ALTER PROCEDURE usp_BangLuong_LayChiTiet
    @MaBangLuong INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT ct.MaBangLuong, ct.MaNV, nv.HoTen, ct.TenChucVu,
           ct.SoNgayCong, ct.LuongCoBan,
           CAST(ROUND((CAST(ct.LuongCoBan AS DECIMAL(18,6)) / kl.NgayCongChuan) * ct.SoNgayCong, 0) AS DECIMAL(18,0)) AS LuongTheoCong,
           ct.PhuCap, ct.Thuong, ct.KhauTru, ct.ThucLinh,
           kl.Thang, kl.Nam, kl.NgayCongChuan, pb.TenPhongBan, bl.TrangThai, bl.TongQuyLuong
    FROM ChiTietBangLuong ct
    INNER JOIN BangLuong bl ON ct.MaBangLuong = bl.MaBangLuong
    INNER JOIN KyLuong kl   ON bl.MaKyLuong   = kl.MaKyLuong
    INNER JOIN PhongBan pb  ON bl.MaPhongBan  = pb.MaPhongBan
    INNER JOIN NhanVien nv  ON ct.MaNV        = nv.MaNV
    WHERE ct.MaBangLuong = @MaBangLuong
    ORDER BY ct.MaNV;
END;
GO

CREATE OR ALTER PROCEDURE usp_PhieuLuong_CaNhan
    @MaNV      VARCHAR(10),
    @MaKyLuong INT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    -- QT10: Chỉ trả phiếu lương của đúng @MaNV thuộc các bảng lương Đã khóa
    SELECT kl.MaKyLuong, kl.Thang, kl.Nam, kl.NgayCongChuan,
           pb.TenPhongBan, ct.MaNV, nv.HoTen, ct.TenChucVu,
           ct.SoNgayCong, ct.LuongCoBan,
           CAST(ROUND((CAST(ct.LuongCoBan AS DECIMAL(18,6)) / kl.NgayCongChuan) * ct.SoNgayCong, 0) AS DECIMAL(18,0)) AS LuongTheoCong,
           ct.PhuCap, ct.Thuong, ct.KhauTru, ct.ThucLinh, bl.NgayDuyet
    FROM ChiTietBangLuong ct
    INNER JOIN BangLuong bl ON ct.MaBangLuong = bl.MaBangLuong
    INNER JOIN KyLuong kl   ON bl.MaKyLuong   = kl.MaKyLuong
    INNER JOIN PhongBan pb  ON bl.MaPhongBan  = pb.MaPhongBan
    INNER JOIN NhanVien nv  ON ct.MaNV        = nv.MaNV
    WHERE ct.MaNV      = @MaNV
      AND bl.TrangThai = N'Đã khóa'
      AND (@MaKyLuong IS NULL OR kl.MaKyLuong = @MaKyLuong)
    ORDER BY kl.Nam DESC, kl.Thang DESC;
END;
GO

/* ============================================================================
   NHÓM 5 – THỐNG KÊ & BÁO CÁO
   ============================================================================ */

CREATE OR ALTER PROCEDURE usp_BaoCao_QuyLuongTheoPhongBan
    @MaKyLuong INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT pb.MaPhongBan, pb.TenPhongBan,
           COUNT(ct.MaNV) AS SoNhanVien,
           SUM(CAST(ROUND((CAST(ct.LuongCoBan AS DECIMAL(18,6)) / kl.NgayCongChuan) * ct.SoNgayCong, 0) AS DECIMAL(18,0))) AS TongLuongTheoCong,
           SUM(ct.PhuCap)   AS TongPhuCap,
           SUM(ct.Thuong)   AS TongThuong,
           SUM(ct.KhauTru)  AS TongKhauTru,
           bl.TongQuyLuong
    FROM BangLuong bl
    INNER JOIN KyLuong kl           ON bl.MaKyLuong   = kl.MaKyLuong
    INNER JOIN PhongBan pb          ON bl.MaPhongBan  = pb.MaPhongBan
    INNER JOIN ChiTietBangLuong ct  ON bl.MaBangLuong = ct.MaBangLuong
    WHERE bl.MaKyLuong = @MaKyLuong
      AND bl.TrangThai = N'Đã khóa'
    GROUP BY pb.MaPhongBan, pb.TenPhongBan, bl.TongQuyLuong
    ORDER BY pb.MaPhongBan;
END;
GO

CREATE OR ALTER PROCEDURE usp_BaoCao_QuyLuongTheoThang
    @Nam INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT kl.Thang, kl.Nam,
           COUNT(bl.MaBangLuong) AS SoBangLuongDaKhoa,
           ISNULL(SUM(bl.TongQuyLuong), 0) AS TongQuyLuongCongTy
    FROM KyLuong kl
    LEFT JOIN BangLuong bl
        ON kl.MaKyLuong = bl.MaKyLuong AND bl.TrangThai = N'Đã khóa'
    WHERE kl.Nam = @Nam
    GROUP BY kl.Thang, kl.Nam
    ORDER BY kl.Thang;
END;
GO

PRINT N'Tạo thành công toàn bộ 32 Stored Procedure (05 nhóm usp_).';
GO
