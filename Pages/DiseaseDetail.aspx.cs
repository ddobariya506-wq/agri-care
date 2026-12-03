using System;
using System.Data;

namespace WebApplication2.Pages
{
    public partial class DiseaseDetail : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                DbInit.Run();
                int id;
                if (!int.TryParse(Request.QueryString["id"], out id))
                {
                    Response.Redirect("Diseases.aspx");
                    return;
                }

                DataTable dt = Db.Table("SELECT Id, Name, Crop, Category, Symptoms, Treatment, ImageUrl FROM Diseases WHERE Id=@id", Db.P("@id", id));
                if (dt.Rows.Count == 0)
                {
                    Response.Redirect("Diseases.aspx");
                    return;
                }

                DataRow r = dt.Rows[0];
                string name = Convert.ToString(r["Name"]);
                string crop = Convert.ToString(r["Crop"]);
                string cat = Convert.ToString(r["Category"]);
                string symp = Convert.ToString(r["Symptoms"]);
                string treat = Convert.ToString(r["Treatment"]);
                string img = Convert.ToString(r["ImageUrl"]);

                Page.Title = name + " - AgriCare";
                lblName.Text = Server.HtmlEncode(name);
                lblSubtitle.Text = Server.HtmlEncode("Affects: " + (string.IsNullOrEmpty(crop) ? "Various Crops" : crop));
                lblCrop.Text = Server.HtmlEncode(string.IsNullOrEmpty(crop) ? "-" : crop);
                lblCategory.Text = Server.HtmlEncode(string.IsNullOrEmpty(cat) ? "Fungal" : cat);
                lblSymptoms.Text = Server.HtmlEncode(string.IsNullOrEmpty(symp) ? "No symptoms recorded." : symp);
                lblTreatment.Text = Server.HtmlEncode(string.IsNullOrEmpty(treat) ? "Consult local agriculture officer for targeted fungicide/bactericide." : treat);

                if (!string.IsNullOrWhiteSpace(img))
                {
                    imgDisease.ImageUrl = img;
                }
                else
                {
                    string n = name.ToLowerInvariant();
                    if (n.Contains("rust")) imgDisease.ImageUrl = "https://images.unsplash.com/photo-1574323347407-f5e1ad6d020b?auto=format&fit=crop&w=1200&q=80";
                    else if (n.Contains("blast")) imgDisease.ImageUrl = "https://images.unsplash.com/photo-1586771107445-d3ca888129ff?auto=format&fit=crop&w=1200&q=80";
                    else if (n.Contains("wilt")) imgDisease.ImageUrl = "https://images.unsplash.com/photo-1595855759920-86582396756a?auto=format&fit=crop&w=1200&q=80";
                    else imgDisease.ImageUrl = "https://images.unsplash.com/photo-1591857177580-dc82b9ac4e1e?auto=format&fit=crop&w=1200&q=80";
                }
                imgDisease.AlternateText = name;
            }
        }
    }
}
