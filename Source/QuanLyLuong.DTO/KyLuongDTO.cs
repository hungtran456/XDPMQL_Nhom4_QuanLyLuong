using System;

namespace QuanLyLuong.DTO
{
    public class KyLuongDTO
    {
        public int MaKyLuong { get; set; }
        public int Thang { get; set; }
        public int Nam { get; set; }
        public int NgayCongChuan { get; set; }
        public bool DangMo { get; set; }
        public string TenKy { get { return Thang.ToString("D2") + "/" + Nam; } }
    }
}
