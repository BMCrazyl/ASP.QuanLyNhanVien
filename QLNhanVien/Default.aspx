<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="QLNhanVien.Default" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <title>Hệ thống quản lý nhân viên</title>
    <style type="text/css">
        * {
            box-sizing: border-box;
        }

        body {
            font-family: "Segoe UI", Arial, sans-serif;
            background-color: #f8f9fb;
            margin: 0;
            padding: 40px 20px;
            color: #212529;
        }

        .page-container {
            max-width: 820px;
            margin: 0 auto;
        }

        .card-box {
            background-color: #ffffff;
            border: 1px solid #aebed4;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 2px 6px rgba(0, 0, 0, 0.05);
        }

        .card-header {
            background-color: #b8d8f8;
            color: #0b3d91;
            font-size: 22px;
            font-weight: 700;
            padding: 16px 24px;
            border-bottom: 1px solid #9cc0e6;
            text-align: center;
        }

        .card-body {
            padding: 32px 28px;
        }

        .subtitle {
            text-align: center;
            color: #4b5563;
            font-size: 15px;
            margin: 0 0 28px 0;
        }

        .menu-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 22px;
        }

        .menu-item {
            border: 1px solid #d7dee8;
            border-radius: 8px;
            padding: 24px 20px;
            text-align: center;
            background-color: #f8fbff;
            transition: border-color 0.15s ease, box-shadow 0.15s ease;
        }

        .menu-item:hover {
            border-color: #1877f2;
            box-shadow: 0 4px 12px rgba(24, 119, 242, 0.1);
        }

        .menu-icon {
            width: 48px;
            height: 48px;
            margin: 0 auto 14px auto;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .icon-nv {
            background-color: #dbeafe;
            color: #0b3d91;
        }

        .icon-pb {
            background-color: #dcfce7;
            color: #166534;
        }

        .menu-title {
            font-size: 17px;
            font-weight: 700;
            color: #0b3d91;
            margin: 0 0 8px 0;
        }

        .menu-desc {
            font-size: 13px;
            color: #4b5563;
            margin: 0 0 18px 0;
            line-height: 1.5;
        }

        .btn-nav {
            display: inline-block;
            padding: 9px 22px;
            font-size: 14px;
            font-weight: 600;
            color: #ffffff !important;
            text-decoration: none;
            border-radius: 6px;
            transition: opacity 0.15s ease;
        }

        .btn-nav:hover {
            opacity: 0.9;
        }

        .btn-blue {
            background-color: #1877f2;
        }

        .btn-green {
            background-color: #2f8c3a;
        }

        @media (max-width: 640px) {
            .menu-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="page-container">
            <div class="card-box">
                <div class="card-header">
                    Quản lý nhân viên
                </div>

                <div class="card-body">
                    <p class="subtitle">Chọn chức năng bạn muốn sử dụng</p>

                    <div class="menu-grid">
                        <!-- Thẻ Quản lý nhân viên -->
                        <div class="menu-item">
                            <div class="menu-icon icon-nv">
                                <svg width="26" height="26" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true">
                                    <path d="M12 12c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm0 2c-2.67 0-8 1.34-8 4v2h16v-2c0-2.66-5.33-4-8-4z" />
                                </svg>
                            </div>
                            <h3 class="menu-title">Quản lý nhân viên</h3>
                            <p class="menu-desc">Thêm mới, cập nhật, xóa và xem danh sách nhân viên.</p>
                            <asp:HyperLink ID="hlNhanVien" runat="server"
                                NavigateUrl="~/QLNhanVien.aspx"
                                CssClass="btn-nav btn-blue">Vào trang Nhân viên</asp:HyperLink>
                        </div>

                        <!-- Thẻ Quản lý phòng ban -->
                        <div class="menu-item">
                            <div class="menu-icon icon-pb">
                                <svg width="26" height="26" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true">
                                    <path d="M16 11c1.66 0 2.99-1.34 2.99-3S17.66 5 16 5s-3 1.34-3 3 1.34 3 3 3zm-8 0c1.66 0 2.99-1.34 2.99-3S9.66 5 8 5 5 6.34 5 8s1.34 3 3 3zm0 2c-2.33 0-7 1.17-7 3.5V19h14v-2.5C15 14.17 10.33 13 8 13zm8 0c-.29 0-.62.02-.97.05 1.16.84 1.97 1.97 1.97 3.45V19h6v-2.5c0-2.33-4.67-3.5-7-3.5z" />
                                </svg>
                            </div>
                            <h3 class="menu-title">Quản lý phòng ban</h3>
                            <p class="menu-desc">Chọn phòng ban và xem danh sách nhân viên trực thuộc.</p>
                            <asp:HyperLink ID="hlPhongBan" runat="server"
                                NavigateUrl="~/QLPhongBan.aspx"
                                CssClass="btn-nav btn-green">Vào trang Phòng ban</asp:HyperLink>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </form>
</body>
</html>