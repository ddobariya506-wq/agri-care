using System;
using System.Data;

namespace WebApplication2.Pages
{
    public partial class Diseases : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                DbInit.Run();
                LoadDiseases();
            }
        }

        private void LoadDiseases()
        {
            string q = txtSearch.Text.Trim();
            string sql = string.IsNullOrEmpty(q)
                ? "SELECT Id, Name, Crop, Category, Symptoms, Treatment, ImageUrl FROM Diseases ORDER BY Id DESC"
                : "SELECT Id, Name, Crop, Category, Symptoms, Treatment, ImageUrl FROM Diseases WHERE Name LIKE @q OR Crop LIKE @q OR Symptoms LIKE @q ORDER BY Id DESC";

            DataTable dt = string.IsNullOrEmpty(q) ? Db.Table(sql) : Db.Table(sql, Db.P("@q", "%" + q + "%"));
            rptDiseases.DataSource = dt;
            rptDiseases.DataBind();
            lblEmpty.Visible = dt.Rows.Count == 0;
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadDiseases();
        }

        protected string GetDiseaseImage(object nameObj, object imgObj)
        {
            string img = Convert.ToString(imgObj);
            if (!string.IsNullOrWhiteSpace(img)) return img;

            string n = Convert.ToString(nameObj).ToLowerInvariant();
            if (n.Contains("rust")) return "https://images.unsplash.com/photo-1574323347407-f5e1ad6d020b?q=80&w=600&auto=format&fit=crop";
            if (n.Contains("blast")) return "https://images.unsplash.com/photo-1586771107445-d3ca888129ff?q=80&w=600&auto=format&fit=crop";
            if (n.Contains("wilt")) return "https://images.unsplash.com/photo-1595855759920-86582396756a?q=80&w=600&auto=format&fit=crop";
            return "https://images.unsplash.com/photo-1591857177580-dc82b9ac4e1e?q=80&w=600&auto=format&fit=crop";
        }
    }
}
