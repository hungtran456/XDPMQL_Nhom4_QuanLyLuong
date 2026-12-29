using System.Collections.Generic;
using QuanLyLuong.DAL;
using QuanLyLuong.DTO;

namespace QuanLyLuong.BLL
{
    public class PhongBanBLL
    {
        private readonly PhongBanDAL dal = new PhongBanDAL();

        public List<PhongBanDTO> GetAll()
        {
            return dal.GetAll();
        }
    }
}
