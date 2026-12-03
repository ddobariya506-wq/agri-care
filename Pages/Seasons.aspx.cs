using System;

namespace WebApplication2.Pages
{
    public partial class Seasons : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                DbInit.Run();
                rptSeasons.DataSource = Db.Table("SELECT Id, Name, Months, Description FROM Seasons ORDER BY Id ASC");
                rptSeasons.DataBind();
            }
        }
    }
}
