using System;
using System.Web.UI;

namespace WebApplication2.Pages
{
    public partial class Home : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Home page initialization logic
            }
        }
    }
}