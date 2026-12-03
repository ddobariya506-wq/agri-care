using System;
using System.Data;
using System.Web.UI.WebControls;

namespace WebApplication2.Admin
{
    public partial class FertilizersManagement : System.Web.UI.Page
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
                LoadFertilizers();
            }
        }

        private void LoadFertilizers()
        {
            string q = txtSearch.Text.Trim();
            string sql = string.IsNullOrEmpty(q)
                ? "SELECT Id, Name, Type, UsedFor, DosePerAcreKg, Description, ImageUrl FROM Fertilizers ORDER BY Id DESC"
                : "SELECT Id, Name, Type, UsedFor, DosePerAcreKg, Description, ImageUrl FROM Fertilizers WHERE Name LIKE @q OR Type LIKE @q OR UsedFor LIKE @q ORDER BY Id DESC";

            DataTable dt = string.IsNullOrEmpty(q) ? Db.Table(sql) : Db.Table(sql, Db.P("@q", "%" + q + "%"));
            gvFertilizers.DataSource = dt;
            gvFertilizers.DataBind();
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            string name = txtName.Text.Trim();
            if (string.IsNullOrEmpty(name))
            {
                ShowMsg("Fertilizer name is required.", false);
                return;
            }

            int dose = 0;
            int.TryParse(txtDose.Text.Trim(), out dose);

            if (string.IsNullOrEmpty(hfEditId.Value))
            {
                Db.Exec(
                    "INSERT INTO Fertilizers(Name, Type, UsedFor, DosePerAcreKg, Description, ImageUrl) VALUES(@n,@t,@u,@d,@desc,@img)",
                    Db.P("@n", name),
                    Db.P("@t", ddlType.SelectedValue),
                    Db.P("@u", txtUsedFor.Text.Trim()),
                    Db.P("@d", dose),
                    Db.P("@desc", txtDescription.Text.Trim()),
                    Db.P("@img", txtImageUrl.Text.Trim())
                );
                ShowMsg("Fertilizer added successfully.", true);
            }
            else
            {
                int id = Convert.ToInt32(hfEditId.Value);
                Db.Exec(
                    "UPDATE Fertilizers SET Name=@n, Type=@t, UsedFor=@u, DosePerAcreKg=@d, Description=@desc, ImageUrl=@img WHERE Id=@id",
                    Db.P("@n", name),
                    Db.P("@t", ddlType.SelectedValue),
                    Db.P("@u", txtUsedFor.Text.Trim()),
                    Db.P("@d", dose),
                    Db.P("@desc", txtDescription.Text.Trim()),
                    Db.P("@img", txtImageUrl.Text.Trim()),
                    Db.P("@id", id)
                );
                ShowMsg("Fertilizer updated successfully.", true);
            }

            ClearForm();
            LoadFertilizers();
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            ClearForm();
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadFertilizers();
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            LoadFertilizers();
        }

        protected void gvFertilizers_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);
            if (e.CommandName == "EditRow")
            {
                DataTable dt = Db.Table("SELECT * FROM Fertilizers WHERE Id=@id", Db.P("@id", id));
                if (dt.Rows.Count > 0)
                {
                    DataRow r = dt.Rows[0];
                    hfEditId.Value = id.ToString();
                    txtName.Text = Convert.ToString(r["Name"]);
                    string type = Convert.ToString(r["Type"]);
                    if (ddlType.Items.FindByValue(type) != null) ddlType.SelectedValue = type;
                    txtUsedFor.Text = Convert.ToString(r["UsedFor"]);
                    txtDose.Text = Convert.ToString(r["DosePerAcreKg"]);
                    txtDescription.Text = Convert.ToString(r["Description"]);
                    txtImageUrl.Text = Convert.ToString(r["ImageUrl"]);
                    litFormTitle.Text = "Edit Fertilizer";
                    btnSave.Text = "Update Fertilizer";
                    btnCancel.Visible = true;
                }
            }
            else if (e.CommandName == "DeleteRow")
            {
                Db.Exec("DELETE FROM Fertilizers WHERE Id=@id", Db.P("@id", id));
                ShowMsg("Fertilizer deleted.", true);
                LoadFertilizers();
            }
        }

        private void ClearForm()
        {
            hfEditId.Value = "";
            txtName.Text = "";
            txtUsedFor.Text = "";
            txtDose.Text = "";
            txtDescription.Text = "";
            txtImageUrl.Text = "";
            ddlType.SelectedIndex = 0;
            litFormTitle.Text = "Add New Fertilizer";
            btnSave.Text = "Save Fertilizer";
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
