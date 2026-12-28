using System;

namespace QuanLyLuong.DTO
{
    public class NhanVienDTO
    {
        public string MaNV { get; set; }
        public string HoTen { get; set; }
        public DateTime? NgaySinh { get; set; }     // null: chưa cập nhật
        public string GioiTinh { get; set; }        // null: chưa cập nhật
        public string SoDienThoai { get; set; }     // null: chưa cập nhật
        public string MaPhongBan { get; set; }
        public string TenPhongBan { get; set; }     // thuộc tính hiển thị
        public string MaChucVu { get; set; }
        public string TenChucVu { get; set; }       // thuộc tính hiển thị
        public decimal LuongCoBan { get; set; }
        public bool DangLamViec { get; set; }
    }
}
