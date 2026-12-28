/* ============================================================================
   ĐỀ TÀI: XÂY DỰNG PHẦN MỀM QUẢN LÝ LƯƠNG NHÂN VIÊN CHO DOANH NGHIỆP
   Nhóm 4 – Lớp LTMT2-K16 (HACTECH)
   Tệp: Database/TestScripts.sql
   Mục đích: Kiểm thử toàn bộ các ca kiểm thử bằng EXEC theo đúng Mục VI của giảng viên.
             - Kiểm tra CHÍNH XÁC mã lỗi mong đợi (ERROR_NUMBER()) ở từng ca.
             - Báo [KHÔNG ĐẠT] nếu không phát sinh lỗi hoặc sai mã lỗi.
             - Kiểm chứng số dòng và TongQuyLuong của @BL_Nhap không đổi sau TC02–TC04.
             - Dùng đúng nhân viên PB_KT (NV009) cho TC02–TC03 và NV016 đổi phòng cho TC04.
             - Phủ đủ 4/4 trường hợp sửa & hủy với trạng thái Chờ duyệt và Đã khóa (TC08a/b, TC09a/b).
   ============================================================================ */

USE QuanLyLuong;
GO

SET NOCOUNT ON;
GO

DECLARE @MaKy10   INT = (SELECT MaKyLuong FROM KyLuong WHERE Thang = 10 AND Nam = 2026); -- Đã đóng
DECLARE @MaKy11   INT = (SELECT MaKyLuong FROM KyLuong WHERE Thang = 11 AND Nam = 2026); -- Đang mở
DECLARE @KeToan   INT = (SELECT MaNguoiDung FROM NguoiDung WHERE TenDangNhap = 'ketoan');
DECLARE @GiamDoc  INT = (SELECT MaNguoiDung FROM NguoiDung WHERE TenDangNhap = 'giamdoc');
DECLARE @BL_Khoa  INT = (SELECT TOP 1 MaBangLuong FROM BangLuong WHERE MaKyLuong = @MaKy11 AND MaPhongBan = 'PB_KYT' AND TrangThai = N'Đã khóa');
DECLARE @BL_Cho   INT = (SELECT TOP 1 MaBangLuong FROM BangLuong WHERE MaKyLuong = @MaKy11 AND MaPhongBan = 'PB_KD'  AND TrangThai = N'Chờ duyệt');
DECLARE @BL_Nhap  INT = (SELECT TOP 1 MaBangLuong FROM BangLuong WHERE MaKyLuong = @MaKy11 AND MaPhongBan = 'PB_KT'  AND TrangThai = N'Nháp');

DECLARE @SoDongTruoc INT, @SoDongSau INT;
DECLARE @TongTruoc   DECIMAL(18,0), @TongSau DECIMAL(18,0);

PRINT N'====================================================================';
PRINT N'TC01: Kiểm chứng công thức Bảng 1.2 (NV001=13.000.000, NV002=9.790.909, Tổng=22.790.909)';
PRINT N'====================================================================';
EXEC usp_BangLuong_LayChiTiet @BL_Khoa;

-- Ghi nhận trạng thái @BL_Nhap trước TC02–TC04 để chứng minh không lưu dữ liệu sai
SELECT @SoDongTruoc = COUNT(*) FROM ChiTietBangLuong WHERE MaBangLuong = @BL_Nhap;
SELECT @TongTruoc   = TongQuyLuong FROM BangLuong WHERE MaBangLuong = @BL_Nhap;

PRINT N'--- TC02: Ngày công vượt chuẩn + 5 (NV009 thuộc PB_KT, 28 > 22+5=27) -> Mong đợi lỗi 50013 (QT03) ---';
BEGIN TRY
    BEGIN TRAN;
    EXEC usp_ChiTietBangLuong_Them @BL_Nhap, 'NV009', 28.0, 0, 0, 0;
    ROLLBACK TRAN;
    PRINT N'TC02 [KHÔNG ĐẠT] - Không phát sinh lỗi như mong đợi.';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRAN;
    IF ERROR_NUMBER() = 50013
        PRINT N'TC02 [ĐẠT] Mã lỗi ' + CAST(ERROR_NUMBER() AS NVARCHAR(10)) + N': ' + ERROR_MESSAGE();
    ELSE
        PRINT N'TC02 [KHÔNG ĐẠT] Mong đợi 50013 nhưng nhận ' + CAST(ERROR_NUMBER() AS NVARCHAR(10)) + N': ' + ERROR_MESSAGE();
END CATCH;

PRINT N'--- TC03: Khấu trừ làm thực lĩnh âm (NV009 thuộc PB_KT) -> Mong đợi lỗi 50016 (QT04) ---';
BEGIN TRY
    BEGIN TRAN;
    EXEC usp_ChiTietBangLuong_Them @BL_Nhap, 'NV009', 10.0, 0, 0, 50000000;
    ROLLBACK TRAN;
    PRINT N'TC03 [KHÔNG ĐẠT] - Không phát sinh lỗi như mong đợi.';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRAN;
    IF ERROR_NUMBER() = 50016
        PRINT N'TC03 [ĐẠT] Mã lỗi ' + CAST(ERROR_NUMBER() AS NVARCHAR(10)) + N': ' + ERROR_MESSAGE();
    ELSE
        PRINT N'TC03 [KHÔNG ĐẠT] Mong đợi 50016 nhưng nhận ' + CAST(ERROR_NUMBER() AS NVARCHAR(10)) + N': ' + ERROR_MESSAGE();
END CATCH;

PRINT N'--- TC04: Nhân viên đổi phòng giữa kỳ (NV016 đã có dòng ở PB_KD kỳ 11) -> Mong đợi lỗi 50015 (QT09) ---';
BEGIN TRY
    BEGIN TRAN;
    EXEC usp_ChiTietBangLuong_Them @BL_Nhap, 'NV016', 22.0, 0, 0, 0;
    ROLLBACK TRAN;
    PRINT N'TC04 [KHÔNG ĐẠT] - Không phát sinh lỗi như mong đợi.';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRAN;
    IF ERROR_NUMBER() = 50015
        PRINT N'TC04 [ĐẠT] Mã lỗi ' + CAST(ERROR_NUMBER() AS NVARCHAR(10)) + N': ' + ERROR_MESSAGE();
    ELSE
        PRINT N'TC04 [KHÔNG ĐẠT] Mong đợi 50015 nhưng nhận ' + CAST(ERROR_NUMBER() AS NVARCHAR(10)) + N': ' + ERROR_MESSAGE();
END CATCH;

-- Kiểm chứng số dòng và TongQuyLuong của @BL_Nhap không đổi sau TC02–TC04
SELECT @SoDongSau = COUNT(*) FROM ChiTietBangLuong WHERE MaBangLuong = @BL_Nhap;
SELECT @TongSau   = TongQuyLuong FROM BangLuong WHERE MaBangLuong = @BL_Nhap;
IF @SoDongSau = @SoDongTruoc AND @TongSau = @TongTruoc
    PRINT N'Kiểm chứng không lưu dữ liệu sai sau TC02–TC04 [ĐẠT]: SoDong=' + CAST(@SoDongSau AS NVARCHAR(10)) + N'/' + CAST(@SoDongTruoc AS NVARCHAR(10))
        + N', TongQuyLuong=' + CAST(@TongSau AS NVARCHAR(20)) + N'/' + CAST(@TongTruoc AS NVARCHAR(20));
ELSE
    PRINT N'Kiểm chứng không lưu dữ liệu sai sau TC02–TC04 [KHÔNG ĐẠT]: SoDong=' + CAST(@SoDongSau AS NVARCHAR(10)) + N'/' + CAST(@SoDongTruoc AS NVARCHAR(10))
        + N', TongQuyLuong=' + CAST(@TongSau AS NVARCHAR(20)) + N'/' + CAST(@TongTruoc AS NVARCHAR(20));

PRINT N'--- TC05: Lập bảng lương thứ hai cho cùng phòng ban trong kỳ (PB_KYT kỳ 11) -> Mong đợi lỗi 50011 (QT02) ---';
BEGIN TRY
    BEGIN TRAN;
    EXEC usp_BangLuong_Them @MaKy11, 'PB_KYT', @KeToan;
    ROLLBACK TRAN;
    PRINT N'TC05 [KHÔNG ĐẠT] - Không phát sinh lỗi như mong đợi.';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRAN;
    IF ERROR_NUMBER() = 50011
        PRINT N'TC05 [ĐẠT] Mã lỗi ' + CAST(ERROR_NUMBER() AS NVARCHAR(10)) + N': ' + ERROR_MESSAGE();
    ELSE
        PRINT N'TC05 [KHÔNG ĐẠT] Mong đợi 50011 nhưng nhận ' + CAST(ERROR_NUMBER() AS NVARCHAR(10)) + N': ' + ERROR_MESSAGE();
END CATCH;

PRINT N'--- TC06: Lập bảng lương khi kỳ đã đóng (kỳ 10/2026) -> Mong đợi lỗi 50010 (QT01) ---';
BEGIN TRY
    BEGIN TRAN;
    EXEC usp_BangLuong_Them @MaKy10, 'PB_HCNS', @KeToan;
    ROLLBACK TRAN;
    PRINT N'TC06 [KHÔNG ĐẠT] - Không phát sinh lỗi như mong đợi.';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRAN;
    IF ERROR_NUMBER() = 50010
        PRINT N'TC06 [ĐẠT] Mã lỗi ' + CAST(ERROR_NUMBER() AS NVARCHAR(10)) + N': ' + ERROR_MESSAGE();
    ELSE
        PRINT N'TC06 [KHÔNG ĐẠT] Mong đợi 50010 nhưng nhận ' + CAST(ERROR_NUMBER() AS NVARCHAR(10)) + N': ' + ERROR_MESSAGE();
END CATCH;

PRINT N'--- TC07: Mở kỳ mới (12/2026) khi kỳ cũ (11/2026) chưa đóng -> Mong đợi lỗi 50005 (QT01) ---';
BEGIN TRY
    BEGIN TRAN;
    EXEC usp_KyLuong_Them 12, 2026, 22;
    ROLLBACK TRAN;
    PRINT N'TC07 [KHÔNG ĐẠT] - Không phát sinh lỗi như mong đợi.';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRAN;
    IF ERROR_NUMBER() = 50005
        PRINT N'TC07 [ĐẠT] Mã lỗi ' + CAST(ERROR_NUMBER() AS NVARCHAR(10)) + N': ' + ERROR_MESSAGE();
    ELSE
        PRINT N'TC07 [KHÔNG ĐẠT] Mong đợi 50005 nhưng nhận ' + CAST(ERROR_NUMBER() AS NVARCHAR(10)) + N': ' + ERROR_MESSAGE();
END CATCH;

PRINT N'--- TC08a: Sửa (xóa chi tiết) bảng lương đang Chờ duyệt -> Mong đợi lỗi 50012 (QT06) ---';
BEGIN TRY
    BEGIN TRAN;
    EXEC usp_ChiTietBangLuong_XoaTheoBang @BL_Cho;
    ROLLBACK TRAN;
    PRINT N'TC08a [KHÔNG ĐẠT] - Không phát sinh lỗi như mong đợi.';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRAN;
    IF ERROR_NUMBER() = 50012
        PRINT N'TC08a [ĐẠT] Mã lỗi ' + CAST(ERROR_NUMBER() AS NVARCHAR(10)) + N': ' + ERROR_MESSAGE();
    ELSE
        PRINT N'TC08a [KHÔNG ĐẠT] Mong đợi 50012 nhưng nhận ' + CAST(ERROR_NUMBER() AS NVARCHAR(10)) + N': ' + ERROR_MESSAGE();
END CATCH;

PRINT N'--- TC08b: Hủy bảng lương đang Chờ duyệt -> Mong đợi lỗi 50012 (QT06) ---';
BEGIN TRY
    BEGIN TRAN;
    EXEC usp_BangLuong_Huy @BL_Cho;
    ROLLBACK TRAN;
    PRINT N'TC08b [KHÔNG ĐẠT] - Không phát sinh lỗi như mong đợi.';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRAN;
    IF ERROR_NUMBER() = 50012
        PRINT N'TC08b [ĐẠT] Mã lỗi ' + CAST(ERROR_NUMBER() AS NVARCHAR(10)) + N': ' + ERROR_MESSAGE();
    ELSE
        PRINT N'TC08b [KHÔNG ĐẠT] Mong đợi 50012 nhưng nhận ' + CAST(ERROR_NUMBER() AS NVARCHAR(10)) + N': ' + ERROR_MESSAGE();
END CATCH;

PRINT N'--- TC09a: Sửa (xóa chi tiết) bảng lương Đã khóa -> Mong đợi lỗi 50012 (QT06) ---';
BEGIN TRY
    BEGIN TRAN;
    EXEC usp_ChiTietBangLuong_XoaTheoBang @BL_Khoa;
    ROLLBACK TRAN;
    PRINT N'TC09a [KHÔNG ĐẠT] - Không phát sinh lỗi như mong đợi.';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRAN;
    IF ERROR_NUMBER() = 50012
        PRINT N'TC09a [ĐẠT] Mã lỗi ' + CAST(ERROR_NUMBER() AS NVARCHAR(10)) + N': ' + ERROR_MESSAGE();
    ELSE
        PRINT N'TC09a [KHÔNG ĐẠT] Mong đợi 50012 nhưng nhận ' + CAST(ERROR_NUMBER() AS NVARCHAR(10)) + N': ' + ERROR_MESSAGE();
END CATCH;

PRINT N'--- TC09b: Hủy bảng lương Đã khóa -> Mong đợi lỗi 50012 (QT06) ---';
BEGIN TRY
    BEGIN TRAN;
    EXEC usp_BangLuong_Huy @BL_Khoa;
    ROLLBACK TRAN;
    PRINT N'TC09b [KHÔNG ĐẠT] - Không phát sinh lỗi như mong đợi.';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRAN;
    IF ERROR_NUMBER() = 50012
        PRINT N'TC09b [ĐẠT] Mã lỗi ' + CAST(ERROR_NUMBER() AS NVARCHAR(10)) + N': ' + ERROR_MESSAGE();
    ELSE
        PRINT N'TC09b [KHÔNG ĐẠT] Mong đợi 50012 nhưng nhận ' + CAST(ERROR_NUMBER() AS NVARCHAR(10)) + N': ' + ERROR_MESSAGE();
END CATCH;

PRINT N'--- TC10: Từ chối bảng lương với lý do rỗng -> Mong đợi lỗi 50019 (QT07) ---';
BEGIN TRY
    BEGIN TRAN;
    EXEC usp_BangLuong_TuChoi @BL_Cho, @GiamDoc, N'   ';
    ROLLBACK TRAN;
    PRINT N'TC10 [KHÔNG ĐẠT] - Không phát sinh lỗi như mong đợi.';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRAN;
    IF ERROR_NUMBER() = 50019
        PRINT N'TC10 [ĐẠT] Mã lỗi ' + CAST(ERROR_NUMBER() AS NVARCHAR(10)) + N': ' + ERROR_MESSAGE();
    ELSE
        PRINT N'TC10 [KHÔNG ĐẠT] Mong đợi 50019 nhưng nhận ' + CAST(ERROR_NUMBER() AS NVARCHAR(10)) + N': ' + ERROR_MESSAGE();
END CATCH;

PRINT N'--- TC11: Duyệt lại bảng lương Đã khóa -> Mong đợi lỗi 50018 (QT07) ---';
BEGIN TRY
    BEGIN TRAN;
    EXEC usp_BangLuong_Duyet @BL_Khoa, @GiamDoc;
    ROLLBACK TRAN;
    PRINT N'TC11 [KHÔNG ĐẠT] - Không phát sinh lỗi như mong đợi.';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRAN;
    IF ERROR_NUMBER() = 50018
        PRINT N'TC11 [ĐẠT] Mã lỗi ' + CAST(ERROR_NUMBER() AS NVARCHAR(10)) + N': ' + ERROR_MESSAGE();
    ELSE
        PRINT N'TC11 [KHÔNG ĐẠT] Mong đợi 50018 nhưng nhận ' + CAST(ERROR_NUMBER() AS NVARCHAR(10)) + N': ' + ERROR_MESSAGE();
END CATCH;

PRINT N'--- TC12: Đóng kỳ 11/2026 khi còn bảng Nháp, Chờ duyệt hoặc Bị từ chối -> Mong đợi lỗi 50008 (QT11) ---';
BEGIN TRY
    BEGIN TRAN;
    EXEC usp_KyLuong_Dong @MaKy11;
    ROLLBACK TRAN;
    PRINT N'TC12 [KHÔNG ĐẠT] - Không phát sinh lỗi như mong đợi.';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRAN;
    IF ERROR_NUMBER() = 50008
        PRINT N'TC12 [ĐẠT] Mã lỗi ' + CAST(ERROR_NUMBER() AS NVARCHAR(10)) + N': ' + ERROR_MESSAGE();
    ELSE
        PRINT N'TC12 [KHÔNG ĐẠT] Mong đợi 50008 nhưng nhận ' + CAST(ERROR_NUMBER() AS NVARCHAR(10)) + N': ' + ERROR_MESSAGE();
END CATCH;

PRINT N'--- TC13: Sửa ngày công chuẩn kỳ 11/2026 khi đã có bảng lương hiệu lực -> Mong đợi lỗi 50007 (QT05) ---';
BEGIN TRY
    BEGIN TRAN;
    EXEC usp_KyLuong_Sua @MaKy11, 24;
    ROLLBACK TRAN;
    PRINT N'TC13 [KHÔNG ĐẠT] - Không phát sinh lỗi như mong đợi.';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRAN;
    IF ERROR_NUMBER() = 50007
        PRINT N'TC13 [ĐẠT] Mã lỗi ' + CAST(ERROR_NUMBER() AS NVARCHAR(10)) + N': ' + ERROR_MESSAGE();
    ELSE
        PRINT N'TC13 [KHÔNG ĐẠT] Mong đợi 50007 nhưng nhận ' + CAST(ERROR_NUMBER() AS NVARCHAR(10)) + N': ' + ERROR_MESSAGE();
END CATCH;

PRINT N'--- TC14: Nhân viên chỉ thấy phiếu lương của mình ở các kỳ Đã khóa (QT10) ---';
-- NV001 có 3 kỳ Đã khóa (09, 10, 11/2026); NV005 chỉ có bảng Nháp ở kỳ 11 -> phải trả 0 dòng!
EXEC usp_PhieuLuong_CaNhan 'NV001', NULL;
EXEC usp_PhieuLuong_CaNhan 'NV005', NULL;

PRINT N'--- Bổ sung kiểm chứng 02 thủ tục báo cáo thống kê ---';
EXEC usp_BaoCao_QuyLuongTheoPhongBan @MaKy11;
EXEC usp_BaoCao_QuyLuongTheoThang 2026;
GO
