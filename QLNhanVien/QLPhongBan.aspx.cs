using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace QLNhanVien
{
    public partial class QLPhongBan : System.Web.UI.Page
    {
        private string ConnStr => ConfigurationManager.ConnectionStrings["QLNhanVienConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void CapNhatThongTinPhongBan(object sender, EventArgs e)
        {
            if (DropDownList1.SelectedItem != null)
            {
                string[] parts = DropDownList1.SelectedItem.Text.Split('-');
                string tenPhong = parts.Length > 1 ? parts[1].Trim() : DropDownList1.SelectedItem.Text;
                lblTenPhongBan.Text = $"{tenPhong} ({DropDownList1.SelectedValue.Trim()})";
            }
            else
            {
                lblTenPhongBan.Text = "(Chưa có phòng ban)";
            }
        }

        protected void GridView1_DataBound(object sender, EventArgs e)
        {
            int soDong = GridView1.Rows.Count;
            lblThongKe.Text = $"Hiển thị {soDong} / {soDong} nhân viên";
        }

        protected void GridView1_RowDeleted(object sender, GridViewDeletedEventArgs e)
        {
            if (e.Exception == null)
            {
                HienThongBao("Xóa nhân viên thành công!", true);
            }
            else
            {
                HienThongBao("Không thể xóa nhân viên: " + e.Exception.Message, false);
                e.ExceptionHandled = true;
            }
        }

        protected void btnXoaPhongBan_Click(object sender, EventArgs e)
        {
            if (DropDownList1.SelectedItem == null)
            {
                HienThongBao("Không có phòng ban nào để xóa.", false);
                return;
            }

            string maPhong = DropDownList1.SelectedValue.Trim();
            string tenHienThi = DropDownList1.SelectedItem.Text;

            try
            {
                using (SqlConnection conn = new SqlConnection(ConnStr))
                {
                    conn.Open();

                    using (SqlCommand cmdCheck = new SqlCommand(
                        "SELECT COUNT(*) FROM [NhanVien] WHERE RTRIM([MaPhong]) = @MaPhong", conn))
                    {
                        cmdCheck.Parameters.AddWithValue("@MaPhong", maPhong);
                        int soNV = Convert.ToInt32(cmdCheck.ExecuteScalar());

                        if (soNV > 0)
                        {
                            HienThongBao($"Không thể xóa phòng ban \"{tenHienThi}\" vì đang có {soNV} nhân viên trực thuộc!", false);
                            return;
                        }
                    }

                    using (SqlCommand cmdDelete = new SqlCommand(
                        "DELETE FROM [PhongBan] WHERE RTRIM([MaPhong]) = @MaPhong", conn))
                    {
                        cmdDelete.Parameters.AddWithValue("@MaPhong", maPhong);
                        cmdDelete.ExecuteNonQuery();
                    }
                }

                DropDownList1.DataBind();
                GridView1.DataBind();
                HienThongBao($"Xóa phòng ban \"{tenHienThi}\" thành công!", true);
            }
            catch (Exception ex)
            {
                HienThongBao("Lỗi khi xóa phòng ban: " + ex.Message, false);
            }
        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "SuaNV")
            {
                string maNV = e.CommandArgument.ToString();
            }
        }

        private void HienThongBao(string noiDung, bool thanhCong)
        {
            lblThongBaoPB.Text = noiDung;
            lblThongBaoPB.CssClass = thanhCong ? "alert-box alert-success" : "alert-box alert-error";
            lblThongBaoPB.Visible = true;
        }

        protected void GridView1_RowUpdated(object sender, GridViewUpdatedEventArgs e)
        {
            if (e.Exception == null)
            {
                HienThongBao("Cập nhật thông tin nhân viên thành công!", true);
            }
            else
            {
                HienThongBao("Không thể cập nhật nhân viên: " + e.Exception.Message, false);
                e.ExceptionHandled = true;
            }
        }
    }
}