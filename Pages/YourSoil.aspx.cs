using System;

namespace WebApplication2.Pages
{
    public partial class YourSoil : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                DbInit.Run();
                rptSoils.DataSource = Db.Table("SELECT Id, Name, Description, SuitableCrops, Tips FROM Soils ORDER BY Id ASC");
                rptSoils.DataBind();
            }
        }

        protected void btnLearnMore_Click(object sender, EventArgs e)
        {
            Response.Redirect("Crops.aspx");
        }
    }
}
