using System;
using System.Data;
using System.Web.UI.WebControls;

namespace WebApplication2.Admin
{
    public partial class CropsManagement : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null || !string.Equals(Convert.ToString(Session["UserRole"]), "Admin", StringComparison.OrdinalIgnoreCase))
            {
                Response.Redirect("../Pages/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                DbInit.Run();
                LoadCrops();
            }
        }

        private void LoadCrops()
        {
            string q = txtSearch.Text.Trim();
            string sql = string.IsNullOrEmpty(q)
                ? "SELECT Id, Name, Season, Soil, Water, Duration, Description, Tips, ImageUrl FROM Crops ORDER BY Id DESC"
                : "SELECT Id, Name, Season, Soil, Water, Duration, Description, Tips, ImageUrl FROM Crops WHERE Name LIKE @q OR Season LIKE @q OR Soil LIKE @q ORDER BY Id DESC";

            DataTable dt = string.IsNullOrEmpty(q) ? Db.Table(sql) : Db.Table(sql, Db.P("@q", "%" + q + "%"));
            gvCrops.DataSource = dt;
            gvCrops.DataBind();
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            string name = txtName.Text.Trim();
            if (string.IsNullOrEmpty(name))
            {
                ShowMsg("Crop name is required.", false);
                return;
            }

            if (string.IsNullOrEmpty(hfEditId.Value))
            {
                Db.Exec(
                    "INSERT INTO Crops(Name, Season, Soil, Water, Duration, Description, Tips, ImageUrl) VALUES(@n,@s,@soil,@w,@d,@desc,@tips,@img)",
                    Db.P("@n", name),
                    Db.P("@s", ddlSeason.SelectedValue),
                    Db.P("@soil", txtSoil.Text.Trim()),
                    Db.P("@w", ddlWater.SelectedValue),
                    Db.P("@d", txtDuration.Text.Trim()),
                    Db.P("@desc", txtDescription.Text.Trim()),
                    Db.P("@tips", txtTips.Text.Trim()),
                    Db.P("@img", txtImageUrl.Text.Trim())
                );
                ShowMsg("Crop added successfully.", true);
            }
            else
            {
                int id = Convert.ToInt32(hfEditId.Value);
                Db.Exec(
                    "UPDATE Crops SET Name=@n, Season=@s, Soil=@soil, Water=@w, Duration=@d, Description=@desc, Tips=@tips, ImageUrl=@img WHERE Id=@id",
                    Db.P("@n", name),
                    Db.P("@s", ddlSeason.SelectedValue),
                    Db.P("@soil", txtSoil.Text.Trim()),
                    Db.P("@w", ddlWater.SelectedValue),
                    Db.P("@d", txtDuration.Text.Trim()),
                    Db.P("@desc", txtDescription.Text.Trim()),
                    Db.P("@tips", txtTips.Text.Trim()),
                    Db.P("@img", txtImageUrl.Text.Trim()),
                    Db.P("@id", id)
                );
                ShowMsg("Crop updated successfully.", true);
            }

            ClearForm();
            LoadCrops();
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            ClearForm();
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadCrops();
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            LoadCrops();
        }

        protected void gvCrops_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);
            if (e.CommandName == "EditRow")
            {
                DataTable dt = Db.Table("SELECT * FROM Crops WHERE Id=@id", Db.P("@id", id));
                if (dt.Rows.Count > 0)
                {
                    DataRow r = dt.Rows[0];
                    hfEditId.Value = id.ToString();
                    txtName.Text = Convert.ToString(r["Name"]);
                    string season = Convert.ToString(r["Season"]);
                    if (ddlSeason.Items.FindByValue(season) != null) ddlSeason.SelectedValue = season;
                    txtSoil.Text = Convert.ToString(r["Soil"]);
                    string water = Convert.ToString(r["Water"]);
                    if (ddlWater.Items.FindByValue(water) != null) ddlWater.SelectedValue = water;
                    txtDuration.Text = Convert.ToString(r["Duration"]);
                    txtDescription.Text = Convert.ToString(r["Description"]);
                    txtTips.Text = Convert.ToString(r["Tips"]);
                    txtImageUrl.Text = Convert.ToString(r["ImageUrl"]);
                    litFormTitle.Text = "Edit Crop";
                    btnSave.Text = "Update Crop";
                    btnCancel.Visible = true;
                }
            }
            else if (e.CommandName == "DeleteRow")
            {
                Db.Exec("DELETE FROM Crops WHERE Id=@id", Db.P("@id", id));
                ShowMsg("Crop deleted.", true);
                LoadCrops();
            }
        }

        private void ClearForm()
        {
            hfEditId.Value = "";
            txtName.Text = "";
            txtSoil.Text = "";
            txtDuration.Text = "";
            txtDescription.Text = "";
            txtTips.Text = "";
            txtImageUrl.Text = "";
            ddlSeason.SelectedIndex = 0;
            ddlWater.SelectedValue = "Moderate";
            litFormTitle.Text = "Add New Crop";
            btnSave.Text = "Save Crop";
            btnCancel.Visible = false;
        }

        private void ShowMsg(string msg, bool ok)
        {
            lblMsg.Visible = true;
            lblMsg.Text = Server.HtmlEncode(msg);
            lblMsg.CssClass = ok ? "msg-ok" : "msg-err";
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("../Pages/Login.aspx");
        }
    }
}
