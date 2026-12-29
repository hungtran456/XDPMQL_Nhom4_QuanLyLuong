using System;

namespace QuanLyLuong.DTO
{
    public class NguoiDungDTO
    {
        public int MaNguoiDung { get; set; }
        public string MaNV { get; set; }            // null: tài khoản Quản trị viên
        public string HoTen { get; set; }           // thuộc tính hiển thị
        public string TenDangNhap { get; set; }
        public string VaiTro { get; set; }          // Quản trị viên, Kế toán lương, Giám đốc, Nhân viên
        public bool HoatDong { get; set; }
    }
}
