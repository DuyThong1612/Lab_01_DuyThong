<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="BT2.aspx.cs" Inherits="Lab_01.BT2" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Đăng ký thông tin</title>
    <style>
        .container {
            width: 650px;
            margin: 25px auto;
            border: 1px solid #2196f3;
            font-family: Arial, sans-serif;
            background: #fff;
        }
        .header {
            background-color: #17a2b8;
            color: #111;
            text-align: center;
            padding: 10px;
            font-size: 24px;
            font-weight: bold;
        }
        .form-body {
            padding: 20px;
        }
        .form-row {
            display: flex;
            align-items: flex-start;
            margin-bottom: 12px;
        }
        .form-label {
            width: 120px;
            text-align: right;
            padding-right: 12px;
            font-size: 13px;
            padding-top: 4px;
        }
        .form-control {
            flex: 1;
            max-width: 360px;
        }
        .txt-input {
            width: 100%;
            padding: 5px 8px;
            box-sizing: border-box;
        }
        .ddl-input {
            width: 100%;
            padding: 5px 8px;
            box-sizing: border-box;
        }
        .lst-input {
            width: 100%;
            height: 75px;
            padding: 4px;
            box-sizing: border-box;
        }
        .btn-group {
            margin-left: 132px;
            margin-top: 15px;
        }
        .btn-submit {
            background-color: #28a745;
            color: #fff;
            border: none;
            padding: 6px 16px;
            cursor: pointer;
            border-radius: 3px;
        }
        .btn-reset {
            background-color: #dc3545;
            color: #fff;
            border: none;
            padding: 6px 14px;
            cursor: pointer;
            border-radius: 3px;
            margin-left: 6px;
        }
        .result-box {
            padding: 15px 30px 25px 30px;
            font-size: 14px;
        }
        .result-box ul {
            list-style-type: disc;
            padding-left: 20px;
            margin: 0;
        }
        .result-box li {
            margin-bottom: 8px;
        }
        .img-preview {
            width: 110px;
            height: auto;
            display: block;
            margin-top: 6px;
            border: 1px solid #ddd;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="header">ĐĂNG KÝ THÔNG TIN</div>

            <div class="form-body">
                <div class="form-row">
                    <asp:Label ID="lblHoTen" runat="server" Text="Họ và tên:" CssClass="form-label"></asp:Label>
                    <div class="form-control">
                        <asp:TextBox ID="txtHoTen" runat="server" CssClass="txt-input"></asp:TextBox>
                    </div>
                </div>

                <div class="form-row">
                    <asp:Label ID="lblNgaySinh" runat="server" Text="Ngày sinh:" CssClass="form-label"></asp:Label>
                    <div class="form-control">
                        <asp:TextBox ID="txtNgaySinh" runat="server" TextMode="Date" CssClass="txt-input"></asp:TextBox>
                    </div>
                </div>

                <div class="form-row">
                    <asp:Label ID="lblGioiTinh" runat="server" Text="Giới tính:" CssClass="form-label"></asp:Label>
                    <div class="form-control">
                        <asp:RadioButton ID="rdoNam" runat="server" Text="Nam" GroupName="GioiTinh" Checked="true" />
                        <asp:RadioButton ID="rdoNu" runat="server" Text="Nữ" GroupName="GioiTinh" />
                    </div>
                </div>

                <div class="form-row">
                    <asp:Label ID="lblTrinhDo" runat="server" Text="Trình độ:" CssClass="form-label"></asp:Label>
                    <div class="form-control">
                        <asp:DropDownList ID="ddlTrinhDo" runat="server" CssClass="ddl-input"></asp:DropDownList>
                    </div>
                </div>

                <div class="form-row">
                    <asp:Label ID="lblNgheNghiep" runat="server" Text="Nghề nghiệp:" CssClass="form-label"></asp:Label>
                    <div class="form-control">
                        <asp:ListBox ID="lstNgheNghiep" runat="server" CssClass="lst-input"></asp:ListBox>
                    </div>
                </div>

                <div class="form-row">
                    <asp:Label ID="lblHinh" runat="server" Text="Hình:" CssClass="form-label"></asp:Label>
                    <div class="form-control">
                        <asp:FileUpload ID="fuHinh" runat="server" accept="image/*" />
                    </div>
                </div>

                <div class="form-row">
                    <asp:Label ID="lblSoThich" runat="server" Text="Sở thích:" CssClass="form-label"></asp:Label>
                    <div class="form-control">
                        <asp:CheckBoxList ID="cblSoThich" runat="server"></asp:CheckBoxList>
                    </div>
                </div>

                <div class="btn-group">
                    <asp:Button ID="btnGui" runat="server" Text="Gửi" CssClass="btn-submit" OnClick="btnGui_Click" />
                    <asp:Button ID="btnLamLai" runat="server" Text="Làm lại" CssClass="btn-reset" OnClick="btnLamLai_Click" />
                </div>
            </div>

            <asp:Panel ID="pnlKetQua" runat="server" Visible="false">
                <div class="header">KẾT QUẢ ĐĂNG KÝ</div>
                <div class="result-box">
                    <asp:Literal ID="litKetQua" runat="server"></asp:Literal>
                </div>
            </asp:Panel>
        </div>
    </form>
</body>
</html>
