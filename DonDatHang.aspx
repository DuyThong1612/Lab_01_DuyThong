<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DonDatHang.aspx.cs" Inherits="Lab_01.DonDatHang" %>

<!DOCTYPE html>
<script runat="server">


    protected void btnThem_Click(object sender, EventArgs e)
    {
        if (ddlBanh.SelectedItem != null &&
                int.TryParse(txtSoLuong.Text.Trim(), out int soLuong) &&
                soLuong > 0)
        {
            string itemText = $"{ddlBanh.SelectedItem.Text} ({soLuong})";
            lstDanhSach.Items.Add(itemText);

            txtSoLuong.Text = string.Empty;
            txtSoLuong.Focus();
        }
    }

    protected void btnXoa_Click(object sender, EventArgs e)
    {
        for (int i = lstDanhSach.Items.Count - 1; i >= 0; i--)
        {
            if (lstDanhSach.Items[i].Selected)
            {
                lstDanhSach.Items.RemoveAt(i);
            }
        }
    }

    protected void btnHoaDon_Click(object sender, EventArgs e)
    {
        lblKhachHang.Text = Server.HtmlEncode(txtKhachHang.Text.Trim());
        lblDiaChi.Text = Server.HtmlEncode(txtDiaChi.Text.Trim());
        lblMaSoThue.Text = Server.HtmlEncode(txtMaSoThue.Text.Trim());

        StringBuilder sb = new StringBuilder();
        sb.Append("<table border='1' cellpadding='6' cellspacing='0' style='border-collapse:collapse; width:100%; border-color:#e57373;'>");

        foreach (ListItem item in lstDanhSach.Items)
        {
            string text = item.Text;
            int moNgoac = text.LastIndexOf('(');
            int dongNgoac = text.LastIndexOf(')');

            string tenBanh = text;
            string soLuongFormatted = string.Empty;

            if (moNgoac > -1 && dongNgoac > moNgoac)
            {
                tenBanh = text.Substring(0, moNgoac).Trim();
                string slStr = text.Substring(moNgoac + 1, dongNgoac - moNgoac - 1).Trim();

                if (int.TryParse(slStr, out int sl))
                {
                    soLuongFormatted = sl.ToString("N0"); // Ví dụ: 1500 -> 1,500
                }
                else
                {
                    soLuongFormatted = slStr;
                }
            }

            sb.Append("<tr>");
            sb.AppendFormat("<td>{0}</td>", Server.HtmlEncode(tenBanh));
            sb.AppendFormat("<td style='text-align:right; width:110px;'>{0}</td>", Server.HtmlEncode(soLuongFormatted));
            sb.Append("</tr>");
        }

        sb.Append("</table>");

        lblDanhSachHoaDon.Text = sb.ToString();
        pnlHoaDon.Visible = true;
    }

    protected void ddlBanh_SelectedIndexChanged(object sender, EventArgs e)
    {

    }
</script>


<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 700px;
        }
        .auto-style2 {
            text-align: right;
            height: 154px;
        }
        .auto-style3 {
            color: #339933;
        }
        .auto-style4 {
            height: 154px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <table align="center" cellpadding="7" cellspacing="0" class="auto-style1">
                <tr>
                    <td class="auto-style3" colspan="2" style="text-align: center; background-color: #66FF99"><strong>ĐƠN ĐẶT HÀNG</strong></td>
                </tr>
                <tr>
                    <td>Khách hàng:</td>
                    <td>
                        <asp:TextBox ID="txtKhachHang" runat="server" Width="348px"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td>Địa chỉ:</td>
                    <td>
                        <asp:TextBox ID="txtDiaChi" runat="server" Width="352px"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td>Mã số thuế:</td>
                    <td>
                        <asp:TextBox ID="txtMaSoThue" runat="server" Width="353px"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style4" style="text-align: center">Chọn các loại bánh sau:<br />
                        <asp:DropDownList ID="ddlBanh" runat="server" Width="173px" OnSelectedIndexChanged="ddlBanh_SelectedIndexChanged">
                            <asp:ListItem>Hamburger</asp:ListItem>
                            <asp:ListItem>Sandwich</asp:ListItem>
                            <asp:ListItem>BanhMi</asp:ListItem>
                            <asp:ListItem>Croissant</asp:ListItem>
                        </asp:DropDownList>
                        <br />
                        <br />
                        Số lượng:
                        <asp:TextBox ID="txtSoLuong" runat="server" Width="99px"></asp:TextBox>
&nbsp;cái.<br />
                        <asp:Button ID="btnThem" runat="server" OnClick="btnThem_Click" Text="Thêm" />
                    </td>
                    <td class="auto-style2">Danh sách bánh được đặt:<br />
                        <br />
                        <asp:ListBox ID="lstDanhSach" runat="server" style="margin-left: 0px" Width="347px"></asp:ListBox>
                        <br />
                        <asp:Button ID="btnXoa" runat="server" Text="Xóa" OnClick="btnXoa_Click" />
                        <br />
                        <br />
                    </td>
                </tr>
                <tr>
                    <td colspan="2" style="text-align: center">
                        <asp:Button ID="btnHoaDon" runat="server" Text="In đơn đặt hàng" OnClick="btnHoaDon_Click" />
                    </td>
                </tr>
            </table>
        </div>
        <asp:Panel ID="pnlHoaDon" runat="server" BackColor="White" BorderColor="Red" BorderStyle="Solid" BorderWidth="1px" Height="199px" style="text-align: center" Visible="False" Width="1168px">
            <asp:Label ID="lblTieuDeHD" runat="server" Text="HÓA ĐƠN ĐẶT HÀNG" Font-Bold="True"></asp:Label>
            <br />
            <br />
            <asp:Label ID="lblKhachHang" runat="server" Font-Italic="True" Text="Khách hàng:"></asp:Label>
            <br />
            <asp:Label ID="lblDiaChi" runat="server" Font-Italic="True" Text="Địa chỉ:"></asp:Label>
            <br />
            <asp:Label ID="lblMaSoThue" runat="server" Font-Italic="True" Text="Mã số thuế:"></asp:Label>
            <br />
            <br />
            <asp:Label ID="lblDatBanh" runat="server" Font-Bold="True" Text="Đặt các loại bánh sau:"></asp:Label>
            <br />
            <asp:Label ID="lblDanhSachHoaDon" runat="server" Text="Label"></asp:Label>
        </asp:Panel>
    </form>
</body>
</html>
