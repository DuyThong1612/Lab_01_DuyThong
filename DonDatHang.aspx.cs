using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Lab_01
{
    public partial class DonDatHang : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ddlBanh.Items.Clear();
                ddlBanh.Items.Add("Bánh Croissant bơ");
                ddlBanh.Items.Add("Bánh bò nướng");
                ddlBanh.Items.Add("Patés chauds");
                ddlBanh.Items.Add("Hamburger");
            }
        }
    }
}