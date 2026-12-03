using System;
using System.Web.UI;

namespace WebApplication2.Pages
{
    public partial class Logout : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/Pages/Home.aspx");
        }
    }
}
