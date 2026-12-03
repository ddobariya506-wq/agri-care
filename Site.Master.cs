using System;
using System.Web.UI;

namespace WebApplication2
{
    public partial class SiteMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            bool loggedIn = Auth.IsLoggedIn;
            phGuest.Visible = !loggedIn;
            phUser.Visible = loggedIn;
            phAdmin.Visible = Auth.IsAdmin;
            if (loggedIn) lblHello.Text = Server.HtmlEncode(Convert.ToString(Session["UserName"]));
        }

        protected void lnkLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/Pages/Home.aspx");
        }
    }
}
