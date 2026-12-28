using System;

namespace QuanLyLuong.DTO
{
    public class BangLuongDTO
    {
        public int MaBangLuong { get; set; }
        public int MaKyLuong { get; set; }
        public int Thang { get; set; }                      // thuộc tính hiển thị
        public int Nam { get; set; }                        // thuộc tính hiển thị
        public int NgayCongChuan { get; set; }              // thuộc tính hiển thị
        public string TenKy { get { return Thang.ToString("D2") + "/" + Nam; } }
        public string MaPhongBan { get; set; }
        public string TenPhongBan { get; set; }             // thuộc tính hiển thị
        public int NguoiLap { get; set; }
        public string TenNguoiLap { get; set; }             // thuộc tính hiển thị
        public DateTime NgayLap { get; set; }
        public string TrangThai { get; set; }
        public decimal TongQuyLuong { get; set; }
        public int? NguoiDuyet { get; set; }                // null: chưa duyệt hoặc chưa bị từ chối
        public string TenNguoiDuyet { get; set; }           // thuộc tính hiển thị
        public DateTime? NgayDuyet { get; set; }            // null: chưa duyệt hoặc chưa bị từ chối
        public string LyDoTuChoi { get; set; }              // null: không có lý do từ chối
    }
}
