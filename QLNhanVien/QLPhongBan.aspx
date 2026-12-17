<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="QLPhongBan.aspx.cs" Inherits="QLNhanVien.QLPhongBan" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <title>Quản lý nhân viên theo phòng ban</title>
    <style type="text/css">
        * {
            box-sizing: border-box;
        }

        body {
            font-family: "Segoe UI", Arial, sans-serif;
            background-color: #f8f9fb;
            margin: 0;
            padding: 20px;
            color: #212529;
        }

        .page-container {
            max-width: 1120px;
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
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .card-body {
            padding: 18px 20px;
        }

        .filter-row {
            display: flex;
            align-items: center;
            gap: 28px;
        }

        .filter-label {
            font-size: 15px;
            font-weight: 700;
            color: #1f2937;
            margin-left: 16px;
        }

        .ddl-phongban {
            width: 390px;
            max-width: 100%;
            height: 38px;
            padding: 6px 12px;
            font-size: 15px;
            font-family: inherit;
            color: #1f2937;
            background-color: #ffffff;
            border: 1px solid #8ea0b5;
            border-radius: 6px;
            outline: none;
            cursor: pointer;
        }

            .ddl-phongban:focus {
                border-color: #1877f2;
                box-shadow: 0 0 0 2px rgba(24, 119, 242, 0.15);
            }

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
                padding: 11px 10px;
                border: 1px solid #d7dee8;
                white-space: nowrap;
            }

            .gv-nhanvien td {
                padding: 10px 10px;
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
            padding: 6px 12px;
            font-size: 13px;
            font-weight: 600;
            color: #ffffff !important;
            text-decoration: none;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: opacity 0.15s ease;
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

        .table-footer {
            margin-top: 22px;
            font-size: 14px;
            color: #212529;
        }

        .alert-box {
            display: block;
            margin-top: 14px;
            padding: 10px 14px;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 600;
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
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="page-container">

            <!-- Nguồn dữ liệu Phòng ban -->
            <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                ConnectionString="<%$ ConnectionStrings:QLNhanVienConnectionString %>"
                SelectCommand="SELECT [MaPhong], [TenPhong], (RTRIM([MaPhong]) + ' - ' + [TenPhong]) AS HienThi FROM [PhongBan]"></asp:SqlDataSource>

            <!-- Nguồn dữ liệu Nhân viên lọc theo phòng ban đang chọn -->
            <asp:SqlDataSource ID="SqlDataSource2" runat="server"
                ConnectionString="<%$ ConnectionStrings:QLNhanVienConnectionString %>"
                SelectCommand="SELECT [MaNV], [HoTen], [NgaySinh], [GioiTinh], [DiaChi], [DienThoai], [Email], [MaPhong] FROM [NhanVien] WHERE ([MaPhong] = @MaPhong)"
                DeleteCommand="DELETE FROM [NhanVien] WHERE [MaNV] = @MaNV">
                <SelectParameters>
                    <asp:ControlParameter ControlID="DropDownList1" Name="MaPhong" PropertyName="SelectedValue" Type="String" />
                </SelectParameters>
                <DeleteParameters>
                    <asp:Parameter Name="MaNV" Type="String" />
                </DeleteParameters>
            </asp:SqlDataSource>

            <!-- Khung chọn phòng ban -->
            <div class="card-box">
                <div class="card-header">
                    Chọn phòng ban để xem nhân viên
                </div>
                <div class="card-body">
                    <div class="filter-row">
                        <label for="DropDownList1" class="filter-label">Phòng ban:</label>
                        <asp:DropDownList ID="DropDownList1" runat="server"
                            CssClass="ddl-phongban"
                            DataSourceID="SqlDataSource1"
                            DataTextField="HienThi"
                            DataValueField="MaPhong"
                            AutoPostBack="true"
                            OnDataBound="CapNhatThongTinPhongBan"
                            OnSelectedIndexChanged="CapNhatThongTinPhongBan">
                        </asp:DropDownList>

                        <asp:LinkButton ID="btnXoaPhongBan" runat="server"
                            CssClass="btn-action btn-delete"
                            Style="height: 38px; padding: 0 16px;"
                            OnClick="btnXoaPhongBan_Click"
                            OnClientClick="return confirm('Bạn có chắc chắn muốn xóa phòng ban đang chọn?');"> Xóa phòng ban
                        </asp:LinkButton>
                    </div>
                    <asp:Label ID="lblThongBaoPB" runat="server" Visible="false"></asp:Label>
                </div>
            </div>
        </div>

        <!-- Khung danh sách nhân viên -->
        <div class="card-box">
            <div class="card-header">
                <svg width="24" height="24" viewBox="0 0 24 24" fill="#0b3d91" aria-hidden="true">
                    <path d="M16 11c1.66 0 2.99-1.34 2.99-3S17.66 5 16 5s-3 1.34-3 3 1.34 3 3 3zm-8 0c1.66 0 2.99-1.34 2.99-3S9.66 5 8 5 5 6.34 5 8s1.34 3 3 3zm0 2c-2.33 0-7 1.17-7 3.5V19h14v-2.5C15 14.17 10.33 13 8 13zm8 0c-.29 0-.62.02-.97.05 1.16.84 1.97 1.97 1.97 3.45V19h6v-2.5c0-2.33-4.67-3.5-7-3.5z" />
                </svg>
                <span>Danh sách nhân viên của phòng ban:
                        <asp:Label ID="lblTenPhongBan" runat="server" Text=""></asp:Label>
                </span>
            </div>

            <div class="card-body">
                <div class="table-wrapper">
                    <asp:GridView ID="GridView1" runat="server"
                        AutoGenerateColumns="False"
                        DataKeyNames="MaNV"
                        DataSourceID="SqlDataSource2"
                        CssClass="gv-nhanvien"
                        GridLines="None"
                        EmptyDataText="Chưa có nhân viên nào trong phòng ban này."
                        OnDataBound="GridView1_DataBound"
                        OnRowCommand="GridView1_RowCommand">
                        <Columns>
                            <asp:TemplateField HeaderText="#">
                                <ItemTemplate>
                                    <%# Container.DataItemIndex + 1 %>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:BoundField DataField="MaNV" HeaderText="Mã NV" ReadOnly="True" />

                            <asp:BoundField DataField="HoTen" HeaderText="Họ tên">
                                <ItemStyle CssClass="text-left" />
                            </asp:BoundField>

                            <asp:BoundField DataField="NgaySinh" HeaderText="Ngày sinh" DataFormatString="{0:dd/MM/yyyy}" />

                            <asp:BoundField DataField="GioiTinh" HeaderText="Giới tính" />

                            <asp:BoundField DataField="DiaChi" HeaderText="Địa chỉ" />

                            <asp:BoundField DataField="DienThoai" HeaderText="Điện thoại" />

                            <asp:BoundField DataField="Email" HeaderText="Email" />

                            <asp:TemplateField HeaderText="Thao tác">
                                <ItemTemplate>
                                    <div class="action-group">
                                        <asp:LinkButton ID="btnSua" runat="server" CssClass="btn-action btn-edit"
                                            CommandName="SuaNV" CommandArgument='<%# Eval("MaNV") %>'>
                                                <svg viewBox="0 0 24 24" aria-hidden="true">
                                                    <path d="M3 17.25V21h3.75L17.81 9.94l-3.75-3.75L3 17.25zM20.71 7.04a1.003 1.003 0 0 0 0-1.42l-2.34-2.34a1.003 1.003 0 0 0-1.42 0l-1.83 1.83 3.75 3.75 1.84-1.82z"/>
                                                </svg>
                                                Sửa
                                        </asp:LinkButton>

                                        <asp:LinkButton ID="btnXoa" runat="server" CssClass="btn-action btn-delete"
                                            CommandName="Delete"
                                            OnClientClick="return confirm('Bạn có chắc chắn muốn xóa nhân viên này?');">
                                                <svg viewBox="0 0 24 24" aria-hidden="true">
                                                    <path d="M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z"/>
                                                </svg>
                                                Xóa
                                        </asp:LinkButton>
                                    </div>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>

                <div class="table-footer">
                    <asp:Label ID="lblThongKe" runat="server" Text="Hiển thị 0 / 0 nhân viên"></asp:Label>
                </div>
            </div>
        </div>

        </div>
    </form>
</body>
</html>
