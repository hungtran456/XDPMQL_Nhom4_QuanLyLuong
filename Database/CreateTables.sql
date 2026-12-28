/* ============================================================================
   ĐỀ TÀI: XÂY DỰNG PHẦN MỀM QUẢN LÝ LƯƠNG NHÂN VIÊN CHO DOANH NGHIỆP
   Nhóm 4 – Lớp LTMT2-K16 (HACTECH)
   Tệp: Database/CreateTables.sql
   Mục đích: Tạo CSDL QuanLyLuong, 07 bảng và toàn bộ ràng buộc toàn vẹn
             (PK_, FK_, UQ_, CK_, DF_) theo thứ tự phụ thuộc khóa ngoại.
   Thứ tự chạy: CreateTables.sql -> StoredProcedures.sql -> SampleData.sql -> TestScripts.sql
   ============================================================================ */

IF DB_ID(N'QuanLyLuong') IS NULL
BEGIN
    CREATE DATABASE QuanLyLuong;
END;
GO

USE QuanLyLuong;
GO

-- Xóa các bảng theo thứ tự ngược khóa ngoại nếu chạy lại kịch bản
DROP TABLE IF EXISTS ChiTietBangLuong;
DROP TABLE IF EXISTS BangLuong;
DROP TABLE IF EXISTS NguoiDung;
DROP TABLE IF EXISTS NhanVien;
DROP TABLE IF EXISTS KyLuong;
DROP TABLE IF EXISTS ChucVu;
DROP TABLE IF EXISTS PhongBan;
GO

/* ============================================================================
   1. Bảng PhongBan (Danh mục phòng ban)
   ============================================================================ */
CREATE TABLE PhongBan (
    MaPhongBan  VARCHAR(10)   NOT NULL,
    TenPhongBan NVARCHAR(50)  NOT NULL,
    HoatDong    BIT           NOT NULL
        CONSTRAINT DF_PhongBan_HoatDong DEFAULT 1,

    CONSTRAINT PK_PhongBan PRIMARY KEY (MaPhongBan),
    CONSTRAINT UQ_PhongBan_TenPhongBan UNIQUE (TenPhongBan)
);
GO

/* ============================================================================
   2. Bảng ChucVu (Danh mục chức vụ)
   ============================================================================ */
CREATE TABLE ChucVu (
    MaChucVu  VARCHAR(10)   NOT NULL,
    TenChucVu NVARCHAR(50)  NOT NULL,
    HoatDong  BIT           NOT NULL
        CONSTRAINT DF_ChucVu_HoatDong DEFAULT 1,

    CONSTRAINT PK_ChucVu PRIMARY KEY (MaChucVu),
    CONSTRAINT UQ_ChucVu_TenChucVu UNIQUE (TenChucVu)
);
GO

/* ============================================================================
   3. Bảng KyLuong (Danh mục kỳ lương)
   ============================================================================ */
CREATE TABLE KyLuong (
    MaKyLuong     INT IDENTITY(1,1) NOT NULL,
    Thang         INT               NOT NULL,
    Nam           INT               NOT NULL,
    NgayCongChuan INT               NOT NULL
        CONSTRAINT DF_KyLuong_NgayCongChuan DEFAULT 22,
    DangMo        BIT               NOT NULL
        CONSTRAINT DF_KyLuong_DangMo DEFAULT 1,

    CONSTRAINT PK_KyLuong PRIMARY KEY (MaKyLuong),
    CONSTRAINT UQ_KyLuong_ThangNam UNIQUE (Thang, Nam),
    CONSTRAINT CK_KyLuong_Thang CHECK (Thang BETWEEN 1 AND 12),
    CONSTRAINT CK_KyLuong_Nam CHECK (Nam BETWEEN 2000 AND 2100),
    CONSTRAINT CK_KyLuong_NgayCongChuan CHECK (NgayCongChuan BETWEEN 1 AND 31)
);
GO

/* ============================================================================
   4. Bảng NhanVien (Hồ sơ nhân viên)
   ============================================================================ */
CREATE TABLE NhanVien (
    MaNV        VARCHAR(10)    NOT NULL,
    HoTen       NVARCHAR(50)   NOT NULL,
    NgaySinh    DATE           NULL,
    GioiTinh    NVARCHAR(5)    NULL,
    SoDienThoai VARCHAR(12)    NULL,
    MaPhongBan  VARCHAR(10)    NOT NULL,
    MaChucVu    VARCHAR(10)    NOT NULL,
    LuongCoBan  DECIMAL(18,0)  NOT NULL
        CONSTRAINT DF_NhanVien_LuongCoBan DEFAULT 0,
    DangLamViec BIT            NOT NULL
        CONSTRAINT DF_NhanVien_DangLamViec DEFAULT 1,

    CONSTRAINT PK_NhanVien PRIMARY KEY (MaNV),
    CONSTRAINT FK_NhanVien_PhongBan FOREIGN KEY (MaPhongBan)
        REFERENCES PhongBan(MaPhongBan),
    CONSTRAINT FK_NhanVien_ChucVu FOREIGN KEY (MaChucVu)
        REFERENCES ChucVu(MaChucVu),
    CONSTRAINT CK_NhanVien_GioiTinh CHECK (GioiTinh IS NULL OR GioiTinh IN (N'Nam', N'Nữ', N'Khác')),
    CONSTRAINT CK_NhanVien_LuongCoBan CHECK (LuongCoBan >= 0)
);
GO

/* ============================================================================
   5. Bảng NguoiDung (Tài khoản đăng nhập & phân quyền 4 vai trò)
   ============================================================================ */
CREATE TABLE NguoiDung (
    MaNguoiDung INT IDENTITY(1,1) NOT NULL,
    MaNV        VARCHAR(10)       NULL,
    TenDangNhap VARCHAR(30)       NOT NULL,
    MatKhauBam  CHAR(64)          NOT NULL,
    VaiTro      NVARCHAR(20)      NOT NULL,
    HoatDong    BIT               NOT NULL
        CONSTRAINT DF_NguoiDung_HoatDong DEFAULT 1,

    CONSTRAINT PK_NguoiDung PRIMARY KEY (MaNguoiDung),
    CONSTRAINT UQ_NguoiDung_TenDangNhap UNIQUE (TenDangNhap),
    CONSTRAINT FK_NguoiDung_NhanVien FOREIGN KEY (MaNV)
        REFERENCES NhanVien(MaNV),
    CONSTRAINT CK_NguoiDung_VaiTro CHECK (
        VaiTro IN (N'Quản trị viên', N'Kế toán lương', N'Giám đốc', N'Nhân viên')
    ),
    CONSTRAINT CK_NguoiDung_MaNV CHECK (
        VaiTro = N'Quản trị viên' OR MaNV IS NOT NULL
    )
);
GO

/* ============================================================================
   6. Bảng BangLuong (Chứng từ Master – Bảng lương phòng ban theo kỳ)
   ============================================================================ */
CREATE TABLE BangLuong (
    MaBangLuong  INT IDENTITY(1,1) NOT NULL,
    MaKyLuong    INT               NOT NULL,
    MaPhongBan   VARCHAR(10)       NOT NULL,
    NguoiLap     INT               NOT NULL,
    NgayLap      DATETIME          NOT NULL
        CONSTRAINT DF_BangLuong_NgayLap DEFAULT GETDATE(),
    TrangThai    NVARCHAR(15)      NOT NULL
        CONSTRAINT DF_BangLuong_TrangThai DEFAULT N'Nháp',
    TongQuyLuong DECIMAL(18,0)     NOT NULL
        CONSTRAINT DF_BangLuong_TongQuyLuong DEFAULT 0,
    NguoiDuyet   INT               NULL,
    NgayDuyet    DATETIME          NULL,
    LyDoTuChoi   NVARCHAR(200)     NULL,

    CONSTRAINT PK_BangLuong PRIMARY KEY (MaBangLuong),
    CONSTRAINT FK_BangLuong_KyLuong FOREIGN KEY (MaKyLuong)
        REFERENCES KyLuong(MaKyLuong),
    CONSTRAINT FK_BangLuong_PhongBan FOREIGN KEY (MaPhongBan)
        REFERENCES PhongBan(MaPhongBan),
    CONSTRAINT FK_BangLuong_NguoiLap FOREIGN KEY (NguoiLap)
        REFERENCES NguoiDung(MaNguoiDung),
    CONSTRAINT FK_BangLuong_NguoiDuyet FOREIGN KEY (NguoiDuyet)
        REFERENCES NguoiDung(MaNguoiDung),
    CONSTRAINT CK_BangLuong_TrangThai CHECK (
        TrangThai IN (N'Nháp', N'Chờ duyệt', N'Bị từ chối', N'Đã khóa', N'Đã hủy')
    ),
    CONSTRAINT CK_BangLuong_TongQuyLuong CHECK (TongQuyLuong >= 0),
    CONSTRAINT CK_BangLuong_Duyet CHECK (
        TrangThai NOT IN (N'Đã khóa', N'Bị từ chối')
        OR (NguoiDuyet IS NOT NULL AND NgayDuyet IS NOT NULL)
    ),
    CONSTRAINT CK_BangLuong_TuChoi CHECK (
        TrangThai <> N'Bị từ chối'
        OR (LyDoTuChoi IS NOT NULL AND LEN(LTRIM(RTRIM(LyDoTuChoi))) > 0)
    )
);
GO

/* ============================================================================
   7. Bảng ChiTietBangLuong (Chứng từ Detail – Khóa chính ghép MaBangLuong, MaNV)
   ============================================================================ */
CREATE TABLE ChiTietBangLuong (
    MaBangLuong INT            NOT NULL,
    MaNV        VARCHAR(10)    NOT NULL,
    SoNgayCong  DECIMAL(4,1)   NOT NULL
        CONSTRAINT DF_ChiTietBangLuong_SoNgayCong DEFAULT 0,
    LuongCoBan  DECIMAL(18,0)  NOT NULL,
    TenChucVu   NVARCHAR(50)   NOT NULL,
    PhuCap      DECIMAL(18,0)  NOT NULL
        CONSTRAINT DF_ChiTietBangLuong_PhuCap DEFAULT 0,
    Thuong      DECIMAL(18,0)  NOT NULL
        CONSTRAINT DF_ChiTietBangLuong_Thuong DEFAULT 0,
    KhauTru     DECIMAL(18,0)  NOT NULL
        CONSTRAINT DF_ChiTietBangLuong_KhauTru DEFAULT 0,
    ThucLinh    DECIMAL(18,0)  NOT NULL
        CONSTRAINT DF_ChiTietBangLuong_ThucLinh DEFAULT 0,

    CONSTRAINT PK_ChiTietBangLuong PRIMARY KEY (MaBangLuong, MaNV),
    CONSTRAINT FK_ChiTietBangLuong_BangLuong FOREIGN KEY (MaBangLuong)
        REFERENCES BangLuong(MaBangLuong) ON DELETE NO ACTION,
    CONSTRAINT FK_ChiTietBangLuong_NhanVien FOREIGN KEY (MaNV)
        REFERENCES NhanVien(MaNV),
    CONSTRAINT CK_ChiTietBangLuong_SoNgayCong CHECK (SoNgayCong BETWEEN 0 AND 31),
    CONSTRAINT CK_ChiTietBangLuong_LuongCoBan CHECK (LuongCoBan >= 0),
    CONSTRAINT CK_ChiTietBangLuong_PhuCap CHECK (PhuCap >= 0),
    CONSTRAINT CK_ChiTietBangLuong_Thuong CHECK (Thuong >= 0),
    CONSTRAINT CK_ChiTietBangLuong_KhauTru CHECK (KhauTru >= 0),
    CONSTRAINT CK_ChiTietBangLuong_ThucLinh CHECK (ThucLinh >= 0)
);
GO

PRINT N'Tạo CSDL QuanLyLuong và 07 bảng thành công.';
GO
