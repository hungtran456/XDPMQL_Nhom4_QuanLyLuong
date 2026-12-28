using System;

namespace QuanLyLuong.DTO
{
    public class ChiTietBangLuongDTO
    {
        public int MaBangLuong { get; set; }
        public string MaNV { get; set; }
        public string HoTen { get; set; }               // thuộc tính hiển thị
        public string TenChucVu { get; set; }
        public decimal SoNgayCong { get; set; }
        public decimal LuongCoBan { get; set; }
        public decimal LuongTheoCong { get; set; }      // giá trị tính toán
        public decimal PhuCap { get; set; }
        public decimal Thuong { get; set; }
        public decimal KhauTru { get; set; }
        public decimal ThucLinh { get; set; }
    }
}
