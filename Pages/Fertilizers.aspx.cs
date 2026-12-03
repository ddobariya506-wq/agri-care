using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;

namespace WebApplication2.Pages
{
    public partial class Fertilizers : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                DbInit.Run();
                LoadFertilizers();
            }
        }

        private void LoadFertilizers()
        {
            string q = txtSearch.Text.Trim();
            string type = ddlTypeFilter.SelectedValue;
            var ps = new List<SqlParameter>();
            string sql = "SELECT Id, Name, Type, UsedFor, DosePerAcreKg, Description, ImageUrl FROM Fertilizers WHERE 1=1";

            if (type != "All")
            {
                sql += " AND Type = @t";
                ps.Add(Db.P("@t", type));
            }
            if (!string.IsNullOrEmpty(q))
            {
                sql += " AND (Name LIKE @q OR UsedFor LIKE @q OR Description LIKE @q)";
                ps.Add(Db.P("@q", "%" + q + "%"));
            }
            sql += " ORDER BY Id DESC";

            DataTable dt = Db.Table(sql, ps.ToArray());
            rptFertilizers.DataSource = dt;
            rptFertilizers.DataBind();
            lblEmpty.Visible = dt.Rows.Count == 0;
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadFertilizers();
        }

        protected string GetFertilizerImage(object nameObj, object imgObj)
        {
            string img = Convert.ToString(imgObj);
            if (!string.IsNullOrWhiteSpace(img)) return img;

            string n = Convert.ToString(nameObj).ToLowerInvariant();
            if (n.Contains("urea")) return "https://images.unsplash.com/photo-1625246333195-78d9c38ad449?q=80&w=600&auto=format&fit=crop";
            if (n.Contains("dap")) return "https://images.unsplash.com/photo-1500937386664-56d1dfef3854?q=80&w=600&auto=format&fit=crop";
            if (n.Contains("npk")) return "https://images.unsplash.com/photo-1532187863486-abf9dbad1b69?q=80&w=600&auto=format&fit=crop";
            if (n.Contains("vermi") || n.Contains("compost")) return "https://images.unsplash.com/photo-1516253593875-bd7ba052fbc5?q=80&w=600&auto=format&fit=crop";
            return "https://images.unsplash.com/photo-1628352081506-83c43123ed6d?q=80&w=600&auto=format&fit=crop";
        }
    }
}
