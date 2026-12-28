using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace QuanLyLuong.DAL
{
    public static class DataProvider
    {
        private static readonly string chuoiKetNoi =
            ConfigurationManager.ConnectionStrings["QuanLyLuong"].ConnectionString;

        public static SqlConnection TaoKetNoi()
        {
            return new SqlConnection(chuoiKetNoi);
        }

        private static SqlCommand TaoLenh(SqlConnection ketNoi,
            SqlTransaction giaoTac,
            string tenThuTuc, SqlParameter[] thamSo)
        {
            SqlCommand lenh = new SqlCommand(tenThuTuc, ketNoi, giaoTac);
            lenh.CommandType = CommandType.StoredProcedure;
            if (thamSo != null) lenh.Parameters.AddRange(thamSo);
            return lenh;
        }

        // Truy vấn trả về bảng dữ liệu
        public static DataTable ExecuteQuery(string tenThuTuc,
            params SqlParameter[] thamSo)
        {
            using (SqlConnection ketNoi = TaoKetNoi())
            using (SqlCommand lenh = TaoLenh(ketNoi, null, tenThuTuc, thamSo))
            using (SqlDataAdapter boDoc = new SqlDataAdapter(lenh))
            {
                DataTable bang = new DataTable();
                boDoc.Fill(bang);
                return bang;
            }
        }

        // Thêm, sửa, xóa; trả về số dòng bị tác động
        public static int ExecuteNonQuery(string tenThuTuc,
            params SqlParameter[] thamSo)
        {
            using (SqlConnection ketNoi = TaoKetNoi())
            using (SqlCommand lenh = TaoLenh(ketNoi, null, tenThuTuc, thamSo))
            {
                ketNoi.Open();
                return lenh.ExecuteNonQuery();
            }
        }

        // Trả về một giá trị (ô đầu tiên của kết quả)
        public static object ExecuteScalar(string tenThuTuc,
            params SqlParameter[] thamSo)
        {
            using (SqlConnection ketNoi = TaoKetNoi())
            using (SqlCommand lenh = TaoLenh(ketNoi, null, tenThuTuc, thamSo))
            {
                ketNoi.Open();
                return lenh.ExecuteScalar();
            }
        }

        // Dùng trong giao tác (Bài 7)
        public static int ExecuteNonQuery(SqlConnection ketNoi,
            SqlTransaction giaoTac,
            string tenThuTuc, params SqlParameter[] thamSo)
        {
            using (SqlCommand lenh = TaoLenh(ketNoi, giaoTac, tenThuTuc, thamSo))
            {
                return lenh.ExecuteNonQuery();
            }
        }
    }
}
