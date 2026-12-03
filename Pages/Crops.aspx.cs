using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace WebApplication2.Pages
{
    public partial class Crops : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                DbInit.Run();
                LoadCrops("All");
            }
        }

        private void LoadCrops(string season)
        {
            string q = txtSearch.Text.Trim();
            var ps = new List<SqlParameter>();
            string sql = "SELECT Id, Name, Season, Soil, Water, Duration, Description, Tips, ImageUrl FROM Crops WHERE 1=1";

            if (!string.IsNullOrEmpty(season) && season != "All")
            {
                sql += " AND Season = @s";
                ps.Add(Db.P("@s", season));
            }
            if (!string.IsNullOrEmpty(q))
            {
                sql += " AND (Name LIKE @q OR Soil LIKE @q OR Description LIKE @q)";
                ps.Add(Db.P("@q", "%" + q + "%"));
            }
            sql += " ORDER BY Id DESC";

            DataTable dt = Db.Table(sql, ps.ToArray());
            rptCrops.DataSource = dt;
            rptCrops.DataBind();
            lblEmpty.Visible = dt.Rows.Count == 0;
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadCrops("All");
        }

        protected void btnFilter_Click(object sender, EventArgs e)
        {
            Button btn = sender as Button;
            string season = btn != null ? btn.CommandArgument : "All";
            LoadCrops(season);
        }

        protected string GetCropImage(object nameObj, object imgObj)
        {
            string img = Convert.ToString(imgObj);
            if (!string.IsNullOrWhiteSpace(img)) return img;

            string n = Convert.ToString(nameObj).ToLowerInvariant();
            if (n.Contains("wheat")) return "https://images.unsplash.com/photo-1574323347407-f5e1ad6d020b?q=80&w=600&auto=format&fit=crop";
            if (n.Contains("rice")) return "https://images.unsplash.com/photo-1586771107445-d3ca888129ff?q=80&w=600&auto=format&fit=crop";
            if (n.Contains("cotton")) return "https://images.unsplash.com/photo-1605000797499-95a51c5269ae?q=80&w=600&auto=format&fit=crop";
            if (n.Contains("groundnut")) return "https://images.unsplash.com/photo-1567427017947-545c5f8d16ad?q=80&w=600&auto=format&fit=crop";
            if (n.Contains("maize") || n.Contains("corn")) return "https://images.unsplash.com/photo-1551754655-cd27e38d2076?q=80&w=600&auto=format&fit=crop";
            return "https://images.unsplash.com/photo-1500382017468-9049fed747ef?q=80&w=600&auto=format&fit=crop";
        }
    }
}
