using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Lab_01
{
    public partial class BT1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        private bool LayHaiSo(out double so1, out double so2)
        {
            so1 = 0;
            so2 = 0;

            bool hopLe1 = double.TryParse(txtSo1.Text.Trim(), out so1);
            bool hopLe2 = double.TryParse(txtSo2.Text.Trim(), out so2);

            if (!hopLe1 || !hopLe2)
            {
                txtKetQua.Text = "Số không hợp lệ";
                return false;
            }
            return true;
        }

        protected void btnCong_Click(object sender, EventArgs e)
        {
            if (LayHaiSo(out double so1, out double so2))
            {
                txtKetQua.Text = (so1 + so2).ToString();
            }
        }

        protected void btnTru_Click(object sender, EventArgs e)
        {
            if (LayHaiSo(out double so1, out double so2))
            {
                txtKetQua.Text = (so1 - so2).ToString();
            }
        }

        protected void btnNhan_Click(object sender, EventArgs e)
        {
            if (LayHaiSo(out double so1, out double so2))
            {
                txtKetQua.Text = (so1 * so2).ToString();
            }
        }

        protected void btnChia_Click(object sender, EventArgs e)
        {
            if (LayHaiSo(out double so1, out double so2))
            {
                if (so2 == 0)
                {
                    txtKetQua.Text = "Không thể chia cho 0";
                }
                else
                {
                    txtKetQua.Text = (so1 / so2).ToString();
                }
            }
        }
    }
}