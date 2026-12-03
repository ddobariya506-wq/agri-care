using System;

namespace WebApplication2.Pages
{
    public partial class About : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // About page load logic
            }
        }
    }
}