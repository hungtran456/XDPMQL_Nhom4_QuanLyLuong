using System;
using System.Collections.Generic;
using System.Data;
using QuanLyLuong.DTO;

namespace QuanLyLuong.DAL
{
    public class PhongBanDAL
    {
        public List<PhongBanDTO> GetAll()
        {
            DataTable bang = DataProvider.ExecuteQuery("usp_PhongBan_DanhSach");
            List<PhongBanDTO> ds = new List<PhongBanDTO>();
            foreach (DataRow r in bang.Rows)
            {
                ds.Add(new PhongBanDTO
                {
                    MaPhongBan = r["MaPhongBan"].ToString(),
                    TenPhongBan = r["TenPhongBan"].ToString(),
                    HoatDong = Convert.ToBoolean(r["HoatDong"])
                });
            }
            return ds;
        }
    }
}
