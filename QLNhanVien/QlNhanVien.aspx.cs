using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace QLNhanVien
{
    public partial class QLNhanVien : System.Web.UI.Page
    {
        private string ConnStr => ConfigurationManager.ConnectionStrings["QLNhanVienConnectionString"].ConnectionString;

        private bool IsEditMode
        {
            get { return ViewState["IsEditMode"] != null && (bool)ViewState["IsEditMode"]; }
            set { ViewState["IsEditMode"] = value; }
        }

        private int TotalRecords
        {
            get { return ViewState["TotalRecords"] != null ? (int)ViewState["TotalRecords"] : 0; }
            set { ViewState["TotalRecords"] = value; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void SqlDataSource1_Selected(object sender, SqlDataSourceStatusEventArgs e)
        {
            TotalRecords = e.AffectedRows;
        }

        protected void GridView1_DataBound(object sender, EventArgs e)
        {
            int hienThi = GridView1.Rows.Count;
            lblThongKe.Text = $"Hiển thị {hienThi} / {TotalRecords} nhân viên";
            BindPager();
        }

        private void BindPager()
        {
            int pageCount = GridView1.PageCount;
            if (pageCount <= 0) pageCount = 1;

            var pages = new List<object>();
            for (int i = 0; i < pageCount; i++)
            {
                pages.Add(new
                {
                    PageIndex = i,
                    PageNumber = i + 1,
                    IsCurrent = (i == GridView1.PageIndex)
                });
            }

            rptPages.DataSource = pages;
            rptPages.DataBind();

            btnPrev.CssClass = GridView1.PageIndex <= 0 ? "pager-btn disabled" : "pager-btn";
            btnNext.CssClass = GridView1.PageIndex >= pageCount - 1 ? "pager-btn disabled" : "pager-btn";
        }

        protected void rptPages_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Page")
            {
                GridView1.PageIndex = int.Parse(e.CommandArgument.ToString());
                GridView1.DataBind();
            }
        }

        protected void btnPrev_Click(object sender, EventArgs e)
        {
            if (GridView1.PageIndex > 0)
            {
                GridView1.PageIndex--;
                GridView1.DataBind();
            }
        }

        protected void btnNext_Click(object sender, EventArgs e)
        {
            if (GridView1.PageIndex < GridView1.PageCount - 1)
            {
                GridView1.PageIndex++;
                GridView1.DataBind();
            }
        }

        protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            GridView1.PageIndex = e.NewPageIndex;
            GridView1.DataBind();
        }

        // Câu 15: Tìm kiếm theo họ tên
        protected void btnTimKiem_Click(object sender, EventArgs e)
        {
            txtTimKiem.Text = txtTimKiem.Text.Trim();
            GridView1.PageIndex = 0;
            GridView1.DataBind();
        }

        protected void btnHienTatCa_Click(object sender, EventArgs e)
        {
            txtTimKiem.Text = "";
            GridView1.PageIndex = 0;
            GridView1.DataBind();
        }

        // Câu 16: Kiểm tra trùng mã nhân viên trên toàn bộ bảng NhanVien
        private bool MaNVTonTai(string maNV)
        {
            using (SqlConnection conn = new SqlConnection(ConnStr))
            using (SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM [NhanVien] WHERE RTRIM([MaNV]) = @MaNV", conn))
            {
                cmd.Parameters.AddWithValue("@MaNV", maNV);
                conn.Open();
                int count = Convert.ToInt32(cmd.ExecuteScalar());
                return count > 0;
            }
        }

        // Câu 16 & 17: Thêm / Sửa nhân viên + thông báo thành công
        protected void btnThem_Click(object sender, EventArgs e)
        {
            string maNV = txtMaNV.Text.Trim();
            string hoTen = txtHoTen.Text.Trim();

            if (string.IsNullOrEmpty(maNV) || string.IsNullOrEmpty(hoTen) || string.IsNullOrEmpty(ddlPhongBan.SelectedValue))
            {
                HienThongBao("Vui lòng nhập đầy đủ các trường bắt buộc (*).", false);
                return;
            }

            try
            {
                string ngaySinh = txtNgaySinh.Text;
                if (IsEditMode)
                {
                    SqlDataSource1.UpdateParameters["MaNV"].DefaultValue = maNV;
                    SqlDataSource1.UpdateParameters["HoTen"].DefaultValue = hoTen;
                    SqlDataSource1.UpdateParameters["NgaySinh"].DefaultValue = string.IsNullOrEmpty(ngaySinh) ? null : ngaySinh;
                    SqlDataSource1.UpdateParameters["GioiTinh"].DefaultValue = rblGioiTinh.SelectedValue;
                    SqlDataSource1.UpdateParameters["DiaChi"].DefaultValue = txtDiaChi.Text.Trim();
                    SqlDataSource1.UpdateParameters["DienThoai"].DefaultValue = txtDienThoai.Text.Trim();
                    SqlDataSource1.UpdateParameters["Email"].DefaultValue = txtEmail.Text.Trim();
                    SqlDataSource1.UpdateParameters["MaPhong"].DefaultValue = ddlPhongBan.SelectedValue;

                    SqlDataSource1.Update();
                    ResetForm();
                    HienThongBao($"Cập nhật nhân viên {maNV} thành công!", true);
                }
                else
                {
                    if (MaNVTonTai(maNV))
                    {
                        HienThongBao($"Mã nhân viên \"{maNV}\" đã tồn tại. Vui lòng nhập mã khác!", false);
                        txtMaNV.Focus();
                        return;
                    }

                    SqlDataSource1.InsertParameters["MaNV"].DefaultValue = maNV;
                    SqlDataSource1.InsertParameters["HoTen"].DefaultValue = hoTen;
                    SqlDataSource1.InsertParameters["NgaySinh"].DefaultValue = string.IsNullOrEmpty(ngaySinh) ? null : ngaySinh;
                    SqlDataSource1.InsertParameters["GioiTinh"].DefaultValue = rblGioiTinh.SelectedValue;
                    SqlDataSource1.InsertParameters["DiaChi"].DefaultValue = txtDiaChi.Text.Trim();
                    SqlDataSource1.InsertParameters["DienThoai"].DefaultValue = txtDienThoai.Text.Trim();
                    SqlDataSource1.InsertParameters["Email"].DefaultValue = txtEmail.Text.Trim();
                    SqlDataSource1.InsertParameters["MaPhong"].DefaultValue = ddlPhongBan.SelectedValue;

                    SqlDataSource1.Insert();
                    ResetForm();
                    HienThongBao($"Thêm nhân viên mới {maNV} thành công!", true);
                }

                GridView1.DataBind();
            }
            catch (Exception ex)
            {
                HienThongBao("Lỗi: " + ex.Message, false);
            }
        }

        // Câu 17: Thông báo khi xóa nhân viên thành công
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

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "SuaNV")
            {
                string maNV = e.CommandArgument.ToString().Trim();
                using (SqlConnection conn = new SqlConnection(ConnStr))
                using (SqlCommand cmd = new SqlCommand("SELECT * FROM [NhanVien] WHERE RTRIM([MaNV]) = @MaNV", conn))
                {
                    cmd.Parameters.AddWithValue("@MaNV", maNV);
                    conn.Open();
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            txtMaNV.Text = reader["MaNV"].ToString().Trim();
                            txtMaNV.ReadOnly = true;
                            txtHoTen.Text = reader["HoTen"].ToString();
                            txtDiaChi.Text = reader["DiaChi"].ToString();
                            txtDienThoai.Text = reader["DienThoai"].ToString();
                            txtEmail.Text = reader["Email"].ToString();

                            txtNgaySinh.Text = reader["NgaySinh"] != DBNull.Value
                                ? Convert.ToDateTime(reader["NgaySinh"]).ToString("yyyy-MM-dd")
                                : "";

                            string gioiTinh = reader["GioiTinh"].ToString().Trim();
                            if (rblGioiTinh.Items.FindByValue(gioiTinh) != null)
                                rblGioiTinh.SelectedValue = gioiTinh;

                            string maPhong = reader["MaPhong"].ToString().Trim();
                            if (ddlPhongBan.Items.FindByValue(maPhong) != null)
                                ddlPhongBan.SelectedValue = maPhong;

                            IsEditMode = true;
                            lblFormTitle.Text = "Cập nhật thông tin nhân viên";
                            lblBtnText.Text = "Cập nhật";
                            iconAdd.Visible = false;
                            lblThongBao.Visible = false;
                        }
                    }
                }
            }
        }

        protected void btnLamMoi_Click(object sender, EventArgs e)
        {
            ResetForm();
            lblThongBao.Visible = false;
        }

        private void ResetForm()
        {
            txtMaNV.Text = "";
            txtMaNV.ReadOnly = false;
            txtHoTen.Text = "";
            txtNgaySinh.Text = "";
            txtDiaChi.Text = "";
            txtDienThoai.Text = "";
            txtEmail.Text = "";
            rblGioiTinh.SelectedValue = "Nam";
            if (ddlPhongBan.Items.Count > 0)
                ddlPhongBan.SelectedIndex = 0;

            IsEditMode = false;
            lblFormTitle.Text = "Thêm nhân viên mới";
            lblBtnText.Text = "Thêm nhân viên";
            iconAdd.Visible = true;
        }

        private void HienThongBao(string noiDung, bool thanhCong)
        {
            lblThongBao.Text = noiDung;
            lblThongBao.CssClass = thanhCong ? "alert-box alert-success" : "alert-box alert-error";
            lblThongBao.Visible = true;
        }
    }
}