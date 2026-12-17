<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="QLNhanVien.aspx.cs" Inherits="QLNhanVien.QLNhanVien" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <title>Quản lý nhân viên</title>
    <style type="text/css">
        * {
            box-sizing: border-box;
        }

        .gv-input {
            width: 100%;
            min-width: 75px;
            height: 32px;
            padding: 3px 6px;
            font-size: 13px;
            font-family: inherit;
            border: 1px solid #93b4d8;
            border-radius: 4px;
            outline: none;
        }

            .gv-input:focus {
                border-color: #1877f2;
                box-shadow: 0 0 0 2px rgba(24, 119, 242, 0.15);
            }

        .btn-save {
            background-color: #2f8c3a;
        }

        .btn-cancel {
            background-color: #6b7280;
        }

        body {
            font-family: "Segoe UI", Arial, sans-serif;
            background-color: #f8f9fb;
            margin: 0;
            padding: 20px;
            color: #212529;
        }

        .page-container {
            max-width: 1400px;
            width: 96%;
            margin: 0 auto;
        }

        .card-box {
            background-color: #ffffff;
            border: 1px solid #aebed4;
            border-radius: 8px;
            overflow: hidden;
            margin-bottom: 22px;
            box-shadow: 0 1px 3px rgba(0, 0, 0, 0.05);
        }

        .card-header {
            background-color: #b8d8f8;
            color: #0b3d91;
            font-size: 18px;
            font-weight: 700;
            padding: 12px 18px;
            border-bottom: 1px solid #9cc0e6;
        }

        .card-body {
            padding: 20px 22px;
        }

        /* Form 2 cột */
        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            column-gap: 56px;
            row-gap: 12px;
        }

        .form-group {
            display: grid;
            grid-template-columns: 135px 1fr;
            align-items: center;
            gap: 12px;
        }

        .form-label {
            font-size: 14px;
            font-weight: 700;
            color: #1f2937;
        }

        .req {
            color: #dc2626;
        }

        .form-control {
            width: 100%;
            height: 36px;
            padding: 6px 12px;
            font-size: 14px;
            font-family: inherit;
            color: #1f2937;
            background-color: #ffffff;
            border: 1px solid #b5c2d1;
            border-radius: 6px;
            outline: none;
        }

            .form-control:focus {
                border-color: #1877f2;
                box-shadow: 0 0 0 2px rgba(24, 119, 242, 0.15);
            }

            .form-control[readonly] {
                background-color: #f1f5f9;
                color: #475569;
            }

        .rbl-gioitinh {
            border-collapse: collapse;
        }

            .rbl-gioitinh td {
                padding-right: 36px;
                font-size: 14px;
                color: #1f2937;
            }

            .rbl-gioitinh input[type="radio"] {
                margin-right: 6px;
                cursor: pointer;
            }

            .rbl-gioitinh label {
                cursor: pointer;
            }

        .form-actions {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 18px;
            margin-top: 20px;
        }

        .btn-form {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
            padding: 9px 22px;
            font-size: 14px;
            font-weight: 600;
            font-family: inherit;
            border-radius: 6px;
            cursor: pointer;
            text-decoration: none;
            transition: opacity 0.15s ease;
        }

            .btn-form:hover {
                opacity: 0.92;
            }

        .btn-add {
            background-color: #2f8c3a;
            color: #ffffff;
            border: 1px solid #267730;
        }

        .btn-reset {
            background-color: #f1f4f8;
            color: #1f2937;
            border: 1px solid #cbd5e1;
        }

        .btn-search {
            background-color: #1877f2;
            color: #ffffff;
            border: 1px solid #1565c0;
            height: 36px;
            padding: 0 18px;
        }

        /* Hộp thông báo */
        .alert-box {
            display: block;
            margin-top: 14px;
            padding: 10px 14px;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 600;
            text-align: center;
        }

        .alert-success {
            background-color: #dcfce7;
            color: #166534;
            border: 1px solid #86efac;
        }

        .alert-error {
            background-color: #fee2e2;
            color: #991b1b;
            border: 1px solid #fca5a5;
        }

        /* Thanh tìm kiếm */
        .search-bar {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 16px;
            flex-wrap: wrap;
        }

        .search-input {
            width: 320px;
            max-width: 100%;
        }

        /* Bảng GridView */
        .table-wrapper {
            width: 100%;
            overflow-x: auto;
        }

        .gv-nhanvien {
            width: 100%;
            border-collapse: collapse;
            font-size: 14px;
            background-color: #ffffff;
        }

            .gv-nhanvien th {
                background-color: #dbeafe;
                color: #0b3d91;
                font-weight: 700;
                text-align: center;
                padding: 10px 7px;
                border: 1px solid #d7dee8;
                white-space: nowrap;
            }

            .gv-nhanvien td {
                padding: 9px 7px;
                border: 1px solid #e1e6ed;
                color: #1f2937;
                vertical-align: middle;
                text-align: center;
                white-space: nowrap;
            }

            .gv-nhanvien tr:hover td {
                background-color: #f8fbff;
            }

            .gv-nhanvien td.text-left {
                text-align: left;
                padding-left: 14px;
            }

        .action-group {
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .btn-action {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 5px;
            padding: 5px 11px;
            font-size: 13px;
            font-weight: 600;
            color: #ffffff !important;
            text-decoration: none;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

            .btn-action:hover {
                opacity: 0.9;
            }

        .btn-edit {
            background-color: #1877f2;
        }

        .btn-delete {
            background-color: #ea4335;
        }

        .btn-action svg {
            width: 13px;
            height: 13px;
            fill: currentColor;
        }

        /* Chân bảng + phân trang */
        .table-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 16px;
            font-size: 14px;
            color: #212529;
            flex-wrap: wrap;
            gap: 10px;
        }

        .pager-bar {
            display: inline-flex;
            align-items: center;
            border: 1px solid #cbd5e1;
            border-radius: 6px;
            overflow: hidden;
            background-color: #ffffff;
        }

        .pager-btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            min-width: 34px;
            height: 34px;
            padding: 0 10px;
            font-size: 14px;
            font-weight: 500;
            color: #1f2937;
            text-decoration: none;
            border-right: 1px solid #cbd5e1;
            background-color: #ffffff;
            cursor: pointer;
        }

            .pager-btn:last-child {
                border-right: none;
            }

            .pager-btn:hover {
                background-color: #f1f5f9;
            }

            .pager-btn.active {
                background-color: #1877f2;
                color: #ffffff;
                font-weight: 600;
            }

            .pager-btn.disabled {
                color: #94a3b8;
                pointer-events: none;
                cursor: default;
            }

        @media (max-width: 820px) {
            .form-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="page-container">

            <asp:SqlDataSource ID="SqlDataSourcePhongBan" runat="server"
                ConnectionString="<%$ ConnectionStrings:QLNhanVienConnectionString %>"
                SelectCommand="SELECT [MaPhong], [TenPhong] FROM [PhongBan]"></asp:SqlDataSource>

            <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                ConnectionString="<%$ ConnectionStrings:QLNhanVienConnectionString %>"
                SelectCommand="SELECT nv.[MaNV], nv.[HoTen], nv.[NgaySinh], RTRIM(nv.[GioiTinh]) AS GioiTinh, nv.[DiaChi], nv.[DienThoai], nv.[Email], RTRIM(nv.[MaPhong]) AS MaPhong, pb.[TenPhong] FROM [NhanVien] nv LEFT JOIN [PhongBan] pb ON nv.[MaPhong] = pb.[MaPhong] WHERE (@TuKhoa = N'' OR nv.[HoTen] LIKE N'%' + @TuKhoa + N'%')" InsertCommand="INSERT INTO [NhanVien] ([MaNV], [HoTen], [NgaySinh], [GioiTinh], [DiaChi], [DienThoai], [Email], [MaPhong]) VALUES (@MaNV, @HoTen, @NgaySinh, @GioiTinh, @DiaChi, @DienThoai, @Email, @MaPhong)"
                UpdateCommand="UPDATE [NhanVien] SET [HoTen] = @HoTen, [NgaySinh] = @NgaySinh, [GioiTinh] = @GioiTinh, [DiaChi] = @DiaChi, [DienThoai] = @DienThoai, [Email] = @Email, [MaPhong] = @MaPhong WHERE [MaNV] = @MaNV"
                DeleteCommand="DELETE FROM [NhanVien] WHERE [MaNV] = @MaNV"
                OnSelected="SqlDataSource1_Selected">
                <SelectParameters>
                    <asp:ControlParameter ControlID="txtTimKiem" Name="TuKhoa" PropertyName="Text"
                        Type="String" ConvertEmptyStringToNull="false" DefaultValue="" />
                </SelectParameters>
                <InsertParameters>
                    <asp:Parameter Name="MaNV" Type="String" />
                    <asp:Parameter Name="HoTen" Type="String" />
                    <asp:Parameter Name="NgaySinh" Type="DateTime" />
                    <asp:Parameter Name="GioiTinh" Type="String" />
                    <asp:Parameter Name="DiaChi" Type="String" />
                    <asp:Parameter Name="DienThoai" Type="String" />
                    <asp:Parameter Name="Email" Type="String" />
                    <asp:Parameter Name="MaPhong" Type="String" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="HoTen" Type="String" />
                    <asp:Parameter Name="NgaySinh" Type="DateTime" />
                    <asp:Parameter Name="GioiTinh" Type="String" />
                    <asp:Parameter Name="DiaChi" Type="String" />
                    <asp:Parameter Name="DienThoai" Type="String" />
                    <asp:Parameter Name="Email" Type="String" />
                    <asp:Parameter Name="MaPhong" Type="String" />
                    <asp:Parameter Name="MaNV" Type="String" />
                </UpdateParameters>
                <DeleteParameters>
                    <asp:Parameter Name="MaNV" Type="String" />
                </DeleteParameters>
            </asp:SqlDataSource>

            <!-- Khung Thêm / Cập nhật nhân viên -->
            <div class="card-box">
                <div class="card-header">
                    <asp:Label ID="lblFormTitle" runat="server" Text="Thêm nhân viên mới"></asp:Label>
                </div>
                <div class="card-body">
                    <div class="form-grid">
                        <div class="form-group">
                            <label for="txtMaNV" class="form-label">Mã nhân viên <span class="req">*</span>:</label>
                            <asp:TextBox ID="txtMaNV" runat="server" CssClass="form-control" placeholder="VD: NV06"></asp:TextBox>
                        </div>

                        <div class="form-group">
                            <label for="txtDiaChi" class="form-label">Địa chỉ:</label>
                            <asp:TextBox ID="txtDiaChi" runat="server" CssClass="form-control" placeholder="VD: TP.HCM"></asp:TextBox>
                        </div>

                        <div class="form-group">
                            <label for="txtHoTen" class="form-label">Họ tên <span class="req">*</span>:</label>
                            <asp:TextBox ID="txtHoTen" runat="server" CssClass="form-control" placeholder="VD: Nguyễn Văn Minh"></asp:TextBox>
                        </div>

                        <div class="form-group">
                            <label for="txtDienThoai" class="form-label">Điện thoại:</label>
                            <asp:TextBox ID="txtDienThoai" runat="server" CssClass="form-control" placeholder="VD: 0906666666"></asp:TextBox>
                        </div>

                        <div class="form-group">
                            <label for="txtNgaySinh" class="form-label">Ngày sinh:</label>
                            <asp:TextBox ID="txtNgaySinh" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                        </div>

                        <div class="form-group">
                            <label for="txtEmail" class="form-label">Email:</label>
                            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" placeholder="VD: minh@gmail.com"></asp:TextBox>
                        </div>

                        <div class="form-group">
                            <label class="form-label">Giới tính:</label>
                            <asp:RadioButtonList ID="rblGioiTinh" runat="server" RepeatDirection="Horizontal" CssClass="rbl-gioitinh">
                                <asp:ListItem Value="Nam" Selected="True">Nam</asp:ListItem>
                                <asp:ListItem Value="Nữ">Nữ</asp:ListItem>
                            </asp:RadioButtonList>
                        </div>

                        <div class="form-group">
                            <label for="ddlPhongBan" class="form-label">Phòng ban <span class="req">*</span>:</label>
                            <asp:DropDownList ID="ddlPhongBan" runat="server" CssClass="form-control"
                                DataSourceID="SqlDataSourcePhongBan"
                                DataTextField="TenPhong"
                                DataValueField="MaPhong">
                            </asp:DropDownList>
                        </div>
                    </div>

                    <div class="form-actions">
                        <asp:LinkButton ID="btnThem" runat="server" CssClass="btn-form btn-add" OnClick="btnThem_Click">
                            <span id="iconAdd" runat="server">&#43;</span>
                            <asp:Label ID="lblBtnText" runat="server" Text="Thêm nhân viên"></asp:Label>
                        </asp:LinkButton>

                        <asp:LinkButton ID="btnLamMoi" runat="server" CssClass="btn-form btn-reset" OnClick="btnLamMoi_Click" CausesValidation="false">
    <svg width="15" height="15" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true">
        <path d="M17.65 6.35A7.958 7.958 0 0 0 12 4c-4.42 0-7.99 3.58-7.99 8s3.57 8 7.99 8c3.73 0 6.84-2.55 7.73-6h-2.08A5.99 5.99 0 0 1 12 18c-3.31 0-6-2.69-6-6s2.69-6 6-6c1.66 0 3.14.69 4.22 1.78L13 11h7V4l-2.35 2.35z" />
    </svg>
    Làm mới
                        </asp:LinkButton>
                    </div>

                    <br />

                    <asp:Label ID="lblThongBao" runat="server" Visible="false"></asp:Label>
                </div>
            </div>

            <!-- Khung Danh sách nhân viên -->
            <div class="card-box">
                <div class="card-header">
                    Danh sách nhân viên
                </div>

   Danh sách nhân viên
                </div>

                <div class="card-body">
                    <div class="search-bar">
                        <asp:TextBox ID="txtTimKiem" runat="server" CssClass="form-control search-input"
                            placeholder="Nhập họ tên nhân viên cần tìm..."></asp:TextBox>
                        <asp:LinkButton ID="btnTimKiem" runat="server" CssClass="btn-form btn-search" OnClick="btnTimKiem_Click">
                            Tìm kiếm
                        </asp:LinkButton>
                        <asp:LinkButton ID="btnHienTatCa" runat="server" CssClass="btn-form btn-reset" OnClick="btnHienTatCa_Click">
                            Tất cả
                        </asp:LinkButton>
                    </div>

                    <div class="table-wrapper">
                        <asp:GridView ID="GridView1" runat="server"
                            AutoGenerateColumns="False"
                            DataKeyNames="MaNV"
                            DataSourceID="SqlDataSource1"
                            CssClass="gv-nhanvien"
                            GridLines="None"
                            AllowPaging="True"
                            PageSize="5"
                            EmptyDataText="Không tìm thấy nhân viên nào."
                            OnDataBound="GridView1_DataBound"
                            OnRowUpdated="GridView1_RowUpdated"
                            OnRowDeleted="GridView1_RowDeleted"
                            OnPageIndexChanging="GridView1_PageIndexChanging">
                            <PagerSettings Visible="false" />
                            <Columns>
                                <asp:TemplateField HeaderText="#">
                                    <ItemTemplate>
                                        <%# Container.DataItemIndex + 1 %>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:BoundField DataField="MaNV" HeaderText="Mã NV" ReadOnly="True" />

                                <asp:TemplateField HeaderText="Họ tên">
                                    <ItemTemplate>
                                        <%# Eval("HoTen") %>
                                    </ItemTemplate>
                                    <EditItemTemplate>
                                        <asp:TextBox ID="txtHoTenEdit" runat="server" Text='<%# Bind("HoTen") %>' CssClass="gv-input" Style="min-width: 145px;" />
                                    </EditItemTemplate>
                                    <ItemStyle CssClass="text-left" />
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Ngày sinh">
                                    <ItemTemplate>
                                        <%# Eval("NgaySinh", "{0:dd/MM/yyyy}") %>
                                    </ItemTemplate>
                                    <EditItemTemplate>
                                        <asp:TextBox ID="txtNgaySinhEdit" runat="server" Text='<%# Bind("NgaySinh", "{0:yyyy-MM-dd}") %>' TextMode="Date" CssClass="gv-input" />
                                    </EditItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Giới tính">
                                    <ItemTemplate>
                                        <%# Eval("GioiTinh") %>
                                    </ItemTemplate>
                                    <EditItemTemplate>
                                        <asp:DropDownList ID="ddlGioiTinhEdit" runat="server" SelectedValue='<%# Bind("GioiTinh") %>' CssClass="gv-input" Style="min-width: 72px;">
                                            <asp:ListItem Value="Nam">Nam</asp:ListItem>
                                            <asp:ListItem Value="Nữ">Nữ</asp:ListItem>
                                        </asp:DropDownList>
                                    </EditItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Địa chỉ">
                                    <ItemTemplate>
                                        <%# Eval("DiaChi") %>
                                    </ItemTemplate>
                                    <EditItemTemplate>
                                        <asp:TextBox ID="txtDiaChiEdit" runat="server" Text='<%# Bind("DiaChi") %>' CssClass="gv-input" />
                                    </EditItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Điện thoại">
                                    <ItemTemplate>
                                        <%# Eval("DienThoai") %>
                                    </ItemTemplate>
                                    <EditItemTemplate>
                                        <asp:TextBox ID="txtDienThoaiEdit" runat="server" Text='<%# Bind("DienThoai") %>' CssClass="gv-input" />
                                    </EditItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Email">
                                    <ItemTemplate>
                                        <%# Eval("Email") %>
                                    </ItemTemplate>
                                    <EditItemTemplate>
                                        <asp:TextBox ID="txtEmailEdit" runat="server" Text='<%# Bind("Email") %>' CssClass="gv-input" Style="min-width: 145px;" />
                                    </EditItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Phòng ban">
                                    <ItemTemplate>
                                        <%# Eval("MaPhong") %>
                                    </ItemTemplate>
                                    <EditItemTemplate>
                                        <asp:DropDownList ID="ddlPhongBanEdit" runat="server"
                                            DataSourceID="SqlDataSourcePhongBan"
                                            DataTextField="TenPhong"
                                            DataValueField="MaPhong"
                                            SelectedValue='<%# Bind("MaPhong") %>'
                                            CssClass="gv-input" Style="min-width: 135px;">
                                        </asp:DropDownList>
                                    </EditItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Thao tác">
                                    <ItemTemplate>
                                        <div class="action-group">
                                            <asp:LinkButton ID="btnSua" runat="server" CssClass="btn-action btn-edit"
                                                CommandName="Edit">
                        <svg viewBox="0 0 24 24" aria-hidden="true">
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <path d="M3 17.25V21h3.75L17.81 9.94l-3.75-3.75L3 17.25zM20.71 7.04a1.003 1.003 0 0 0 0-1.42l-2.34-2.34a1.003 1.003 0 0 0-1.42 0l-1.83 1.83 3.75 3.75 1.84-1.82z"/>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; </svg>
                        Sửa
                                            </asp:LinkButton>

                                            <asp:LinkButton ID="btnXoa" runat="server" CssClass="btn-action btn-delete"
                                                CommandName="Delete"
                                                OnClientClick="return confirm('Bạn có chắc chắn muốn xóa nhân viên này?');">
                        <svg viewBox="0 0 24 24" aria-hidden="true">
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <path d="M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z"/>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; </svg>
                        Xóa
                                            </asp:LinkButton>
                                        </div>
                                    </ItemTemplate>
                                    <EditItemTemplate>
                                        <div class="action-group">
                                            <asp:LinkButton ID="btnLuu" runat="server" CssClass="btn-action btn-save"
                                                CommandName="Update">
                        Lưu
                                            </asp:LinkButton>

                                            <asp:LinkButton ID="btnHuy" runat="server" CssClass="btn-action btn-cancel"
                                                CommandName="Cancel" CausesValidation="false">
                        Hủy
                                            </asp:LinkButton>
                                        </div>
                                    </EditItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>
                    </div>

                    <div class="table-footer">
                        <asp:Label ID="lblThongKe" runat="server" Text="Hiển thị 0 / 0 nhân viên"></asp:Label>

                        <div class="pager-bar">
                            <asp:LinkButton ID="btnPrev" runat="server" CssClass="pager-btn" OnClick="btnPrev_Click">&laquo;</asp:LinkButton>
                            <asp:Repeater ID="rptPages" runat="server" OnItemCommand="rptPages_ItemCommand">
                                <ItemTemplate>
                                    <asp:LinkButton ID="btnPage" runat="server"
                                        CommandName="Page"
                                        CommandArgument='<%# Eval("PageIndex") %>'
                                        CssClass='<%# (bool)Eval("IsCurrent") ? "pager-btn active" : "pager-btn" %>'
                                        Text='<%# Eval("PageNumber") %>'>
                                    </asp:LinkButton>
                                </ItemTemplate>
                            </asp:Repeater>
                            <asp:LinkButton ID="btnNext" runat="server" CssClass="pager-btn" OnClick="btnNext_Click">&raquo;</asp:LinkButton>
                        </div>
                    </div>
                </div>
            </div>

        </div>
    </form>
</body>
</html>
