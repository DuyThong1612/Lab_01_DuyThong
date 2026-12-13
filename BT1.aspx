<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="BT1.aspx.cs" Inherits="Lab_01.BT1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>TÍNH TOÁN ĐƠN GIẢN</title>
    <style>
        .box {
            width: 420px;
            margin: 40px auto;
            border: 1px solid #2196f3;
            font-family: Arial, sans-serif;
        }
        .header {
            background-color: #17a2b8;
            color: #111;
            text-align: center;
            padding: 10px;
            font-size: 24px;
            font-weight: bold;
        }
        .body {
            padding: 20px;
            text-align: center;
        }
        .row {
            margin-bottom: 12px;
        }
        .lbl {
            display: inline-block;
            width: 80px;
            text-align: right;
            margin-right: 8px;
            font-size: 14px;
        }
        .txt {
            width: 140px;
            padding: 4px 6px;
        }
        .btn-group {
            margin: 16px 0 20px 0;
        }
        .btn {
            padding: 7px 14px;
            border: none;
            color: #fff;
            cursor: pointer;
            margin: 0 3px;
            font-size: 13px;
        }
        .btn-cong { background-color: #0d6efd; }
        .btn-tru  { background-color: #dc3545; }
        .btn-nhan { background-color: #ffc107; color: #111; }
        .btn-chia { background-color: #6c757d; }

        .lbl-kq {
            color: #dc3545;
            display: inline-block;
            width: 80px;
            text-align: right;
            margin-right: 8px;
            font-size: 14px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="box">
            <div class="header">Tính toán đơn giản</div>
            <div class="body">
                <div class="row">
                    <asp:Label ID="lblSo1" runat="server" Text="Nhập số 1:" CssClass="lbl"></asp:Label>
                    <asp:TextBox ID="txtSo1" runat="server" CssClass="txt"></asp:TextBox>
                </div>

                <div class="row">
                    <asp:Label ID="lblSo2" runat="server" Text="Nhập số 2:" CssClass="lbl"></asp:Label>
                    <asp:TextBox ID="txtSo2" runat="server" CssClass="txt"></asp:TextBox>
                </div>

                <div class="btn-group">
                    <asp:Button ID="btnCong" runat="server" Text="Cộng" CssClass="btn btn-cong" OnClick="btnCong_Click" />
                    <asp:Button ID="btnTru" runat="server" Text="Trừ" CssClass="btn btn-tru" OnClick="btnTru_Click" />
                    <asp:Button ID="btnNhan" runat="server" Text="Nhân" CssClass="btn btn-nhan" OnClick="btnNhan_Click" />
                    <asp:Button ID="btnChia" runat="server" Text="Chia" CssClass="btn btn-chia" OnClick="btnChia_Click" />
                </div>

                <div class="row">
                    <asp:Label ID="lblKetQua" runat="server" Text="Kết quả" CssClass="lbl-kq"></asp:Label>
                    <asp:TextBox ID="txtKetQua" runat="server" CssClass="txt" ReadOnly="true"></asp:TextBox>
                </div>
            </div>
        </div>
    </form>
</body>
</html>
