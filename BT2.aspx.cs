using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Lab_01
{
    public partial class BT2 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                KhoiTaoDuLieu();
            }
        }

        private void KhoiTaoDuLieu()
        {
            ddlTrinhDo.Items.Clear();
            ddlTrinhDo.Items.Add(new ListItem("Trung cấp", "Trung cấp"));
            ddlTrinhDo.Items.Add(new ListItem("Cao đẳng", "Cao đẳng"));
            ddlTrinhDo.Items.Add(new ListItem("Đại học", "Đại học"));
            ddlTrinhDo.Items.Add(new ListItem("Sau đại học", "Sau đại học"));
            ddlTrinhDo.SelectedValue = "Cao đẳng";

            // 2. Khởi tạo ListBox Nghề nghiệp
            lstNgheNghiep.Items.Clear();
            lstNgheNghiep.Items.Add(new ListItem("Kỹ sư", "Kỹ sư"));
            lstNgheNghiep.Items.Add(new ListItem("Bác sĩ", "Bác sĩ"));
            lstNgheNghiep.Items.Add(new ListItem("Công nhân", "Công nhân"));
            lstNgheNghiep.Items.Add(new ListItem("Lập trình viên", "Lập trình viên"));
            lstNgheNghiep.Items.Add(new ListItem("Giáo viên", "Giáo viên"));
            lstNgheNghiep.SelectedIndex = 2;

            // 3. Khởi tạo CheckBoxList Sở thích
            cblSoThich.Items.Clear();
            cblSoThich.Items.Add(new ListItem("Chơi game", "Chơi game"));
            cblSoThich.Items.Add(new ListItem("Nghe nhạc", "Nghe nhạc"));
            cblSoThich.Items.Add(new ListItem("Xem phim", "Xem phim"));
            cblSoThich.Items.Add(new ListItem("Du lịch", "Du lịch"));
            cblSoThich.Items.Add(new ListItem("Mua sắm", "Mua sắm"));
        }

        protected void btnGui_Click(object sender, EventArgs e)
        {
            string hoTen = txtHoTen.Text.Trim();
            string ngaySinh = txtNgaySinh.Text.Trim();
            string gioiTinh = rdoNu.Checked ? "Nữ" : "Nam";
            string trinhDo = ddlTrinhDo.SelectedValue;
            string ngheNghiep = lstNgheNghiep.SelectedItem != null ? lstNgheNghiep.SelectedItem.Text : "";

            // Lấy danh sách sở thích đã chọn
            List<string> dsSoThich = new List<string>();
            foreach (ListItem item in cblSoThich.Items)
            {
                if (item.Selected)
                {
                    dsSoThich.Add(item.Text);
                }
            }
            string soThichText = string.Join(", ", dsSoThich);

            // Xử lý upload hình vào thư mục ~/Uploads
            string hinhHtml = "<em>Không có ảnh</em>";
            if (fuHinh.HasFile)
            {
                string ext = Path.GetExtension(fuHinh.FileName).ToLower();
                string[] allowedExts = { ".jpg", ".jpeg", ".png", ".gif", ".webp" };

                if (Array.Exists(allowedExts, x => x == ext))
                {
                    string folderPath = Server.MapPath("~/Uploads/");
                    if (!Directory.Exists(folderPath))
                    {
                        Directory.CreateDirectory(folderPath);
                    }

                    string fileName = Guid.NewGuid().ToString("N") + ext;
                    string fullPath = Path.Combine(folderPath, fileName);
                    fuHinh.SaveAs(fullPath);

                    string imageUrl = ResolveUrl("~/Uploads/" + fileName);
                    hinhHtml = $"<img src='{imageUrl}' alt='Ảnh đại diện' class='img-preview' />";
                }
                else
                {
                    hinhHtml = "<span style='color:red;'>Định dạng ảnh không hợp lệ (chỉ nhận jpg, jpeg, png, gif, webp).</span>";
                }
            }

            // Hiển thị kết quả trả về client
            StringBuilder sb = new StringBuilder();
            sb.Append("<ul>");
            sb.Append($"<li>Họ tên: <strong>{Server.HtmlEncode(hoTen)}</strong></li>");
            sb.Append($"<li>Ngày sinh: <strong>{Server.HtmlEncode(ngaySinh)}</strong></li>");
            sb.Append($"<li>Giới tính: <strong>{Server.HtmlEncode(gioiTinh)}</strong></li>");
            sb.Append($"<li>Trình độ: <strong>{Server.HtmlEncode(trinhDo)}</strong></li>");
            sb.Append($"<li>Nghề nghiệp: <strong>{Server.HtmlEncode(ngheNghiep)}</strong></li>");
            sb.Append($"<li>Ảnh:<br/>{hinhHtml}</li>");
            sb.Append($"<li>Sở thích: <strong>{Server.HtmlEncode(soThichText)}</strong></li>");
            sb.Append("</ul>");

            litKetQua.Text = sb.ToString();
            pnlKetQua.Visible = true;
        }

        protected void btnLamLai_Click(object sender, EventArgs e)
        {
            txtHoTen.Text = string.Empty;
            txtNgaySinh.Text = string.Empty;
            rdoNam.Checked = true;
            rdoNu.Checked = false;
            ddlTrinhDo.SelectedIndex = 0;
            lstNgheNghiep.ClearSelection();

            foreach (ListItem item in cblSoThich.Items)
            {
                item.Selected = false;
            }

            pnlKetQua.Visible = false;
            litKetQua.Text = string.Empty;
        }
    }
}