using System;
using System.Windows.Forms;
using QuanLyLuong.BLL;

namespace QuanLyLuong.GUI
{
    public partial class FormKiemTraKetNoi : Form
    {
        public FormKiemTraKetNoi()
        {
            InitializeComponent();
        }

        private void FormKiemTraKetNoi_Load(object sender, EventArgs e)
        {
            try
            {
                var dsPhongBan = new PhongBanBLL().GetAll();
                dgvPhongBan.DataSource = dsPhongBan;
                lblKetQua.Text = "Kết nối thành công: " + dsPhongBan.Count + " phòng ban.";
            }
            catch (Exception ex)
            {
                lblKetQua.Text = "Không kết nối được CSDL: " + ex.Message;
            }
        }
    }
}
