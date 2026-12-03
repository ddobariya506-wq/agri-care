using System;
using System.Data;

namespace WebApplication2.Pages
{
    public partial class CropDetail : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                DbInit.Run();
                int id;
                if (!int.TryParse(Request.QueryString["id"], out id))
                {
                    Response.Redirect("Crops.aspx");
                    return;
                }

                DataTable dt = Db.Table("SELECT Id, Name, Season, Soil, Water, Duration, Description, Tips, ImageUrl FROM Crops WHERE Id=@id", Db.P("@id", id));
                if (dt.Rows.Count == 0)
                {
                    Response.Redirect("Crops.aspx");
                    return;
                }

                DataRow r = dt.Rows[0];
                string name = Convert.ToString(r["Name"]);
                string season = Convert.ToString(r["Season"]);
                string soil = Convert.ToString(r["Soil"]);
                string water = Convert.ToString(r["Water"]);
                string duration = Convert.ToString(r["Duration"]);
                string desc = Convert.ToString(r["Description"]);
                string tips = Convert.ToString(r["Tips"]);
                string img = Convert.ToString(r["ImageUrl"]);

                Page.Title = name + " - AgriCare";
                lblName.Text = Server.HtmlEncode(name);
                lblSubtitle.Text = Server.HtmlEncode(string.IsNullOrEmpty(desc) ? "Complete cultivation guide" : desc);
                lblSeason.Text = Server.HtmlEncode(string.IsNullOrEmpty(season) ? "-" : season);
                lblSoil.Text = Server.HtmlEncode(string.IsNullOrEmpty(soil) ? "-" : soil);
                lblWater.Text = Server.HtmlEncode(string.IsNullOrEmpty(water) ? "-" : water);
                lblDuration.Text = Server.HtmlEncode(string.IsNullOrEmpty(duration) ? "-" : duration);
                lblDescription.Text = Server.HtmlEncode(string.IsNullOrEmpty(desc) ? "Detailed crop overview." : desc);
                lblTips.Text = Server.HtmlEncode(string.IsNullOrEmpty(tips) ? "Follow recommended spacing, timely weeding, and balanced fertilization." : tips);
                lblWaterSoilGuide.Text = Server.HtmlEncode(name + " grows best in " + (string.IsNullOrEmpty(soil) ? "well-drained soil" : soil) + " with " + (string.IsNullOrEmpty(water) ? "moderate" : water.ToLower()) + " irrigation.");
                lblHarvestGuide.Text = Server.HtmlEncode("Grown in " + (string.IsNullOrEmpty(season) ? "seasonal" : season) + " season with typical crop duration of " + (string.IsNullOrEmpty(duration) ? "standard maturity" : duration) + ". Harvest when grains/pods are fully mature.");

                if (!string.IsNullOrWhiteSpace(img))
                {
                    imgCrop.ImageUrl = img;
                }
                else
                {
                    string n = name.ToLowerInvariant();
                    if (n.Contains("wheat")) imgCrop.ImageUrl = "https://images.unsplash.com/photo-1574323347407-f5e1ad6d020b?auto=format&fit=crop&w=1200&q=80";
                    else if (n.Contains("rice")) imgCrop.ImageUrl = "https://images.unsplash.com/photo-1586771107445-d3ca888129ff?auto=format&fit=crop&w=1200&q=80";
                    else if (n.Contains("cotton")) imgCrop.ImageUrl = "https://images.unsplash.com/photo-1605000797499-95a51c5269ae?auto=format&fit=crop&w=1200&q=80";
                    else if (n.Contains("groundnut")) imgCrop.ImageUrl = "https://images.unsplash.com/photo-1567427017947-545c5f8d16ad?auto=format&fit=crop&w=1200&q=80";
                    else imgCrop.ImageUrl = "https://images.unsplash.com/photo-1500382017468-9049fed747ef?auto=format&fit=crop&w=1200&q=80";
                }
                imgCrop.AlternateText = name;
            }
        }
    }
}
