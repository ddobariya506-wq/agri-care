using System;
using System.Data;

namespace WebApplication2.Pages
{
    public partial class FertilizerDetail : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                DbInit.Run();
                int id;
                if (!int.TryParse(Request.QueryString["id"], out id))
                {
                    Response.Redirect("Fertilizers.aspx");
                    return;
                }

                DataTable dt = Db.Table("SELECT Id, Name, Type, UsedFor, DosePerAcreKg, Description, ImageUrl FROM Fertilizers WHERE Id=@id", Db.P("@id", id));
                if (dt.Rows.Count == 0)
                {
                    Response.Redirect("Fertilizers.aspx");
                    return;
                }

                DataRow r = dt.Rows[0];
                string name = Convert.ToString(r["Name"]);
                string type = Convert.ToString(r["Type"]);
                string usedFor = Convert.ToString(r["UsedFor"]);
                string dose = Convert.ToString(r["DosePerAcreKg"]);
                string desc = Convert.ToString(r["Description"]);
                string img = Convert.ToString(r["ImageUrl"]);

                Page.Title = name + " - AgriCare";
                lblName.Text = Server.HtmlEncode(name);
                lblSubtitle.Text = Server.HtmlEncode((string.IsNullOrEmpty(type) ? "Fertilizer" : type) + " fertilizer guide for " + (string.IsNullOrEmpty(usedFor) ? "crops" : usedFor));
                lblType.Text = Server.HtmlEncode(string.IsNullOrEmpty(type) ? "-" : type);
                lblUsedFor.Text = Server.HtmlEncode(string.IsNullOrEmpty(usedFor) ? "All crops" : usedFor);
                lblDose.Text = Server.HtmlEncode((string.IsNullOrEmpty(dose) ? "0" : dose) + " kg / acre");
                lblDescription.Text = Server.HtmlEncode(string.IsNullOrEmpty(desc) ? "Balanced nutrient support for healthy crop yield." : desc);

                if (!string.IsNullOrWhiteSpace(img))
                {
                    imgFertilizer.ImageUrl = img;
                }
                else
                {
                    string n = name.ToLowerInvariant();
                    if (n.Contains("urea")) imgFertilizer.ImageUrl = "https://images.unsplash.com/photo-1625246333195-78d9c38ad449?auto=format&fit=crop&w=1200&q=80";
                    else if (n.Contains("dap")) imgFertilizer.ImageUrl = "https://images.unsplash.com/photo-1500937386664-56d1dfef3854?auto=format&fit=crop&w=1200&q=80";
                    else if (n.Contains("npk")) imgFertilizer.ImageUrl = "https://images.unsplash.com/photo-1532187863486-abf9dbad1b69?auto=format&fit=crop&w=1200&q=80";
                    else if (n.Contains("vermi") || n.Contains("compost")) imgFertilizer.ImageUrl = "https://images.unsplash.com/photo-1516253593875-bd7ba052fbc5?auto=format&fit=crop&w=1200&q=80";
                    else imgFertilizer.ImageUrl = "https://images.unsplash.com/photo-1628352081506-83c43123ed6d?auto=format&fit=crop&w=1200&q=80";
                }
                imgFertilizer.AlternateText = name;
            }
        }
    }
}
