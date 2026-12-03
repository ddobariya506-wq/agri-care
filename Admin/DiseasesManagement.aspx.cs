using System;
using System.Data;
using System.Web.UI.WebControls;

namespace WebApplication2.Admin
{
    public partial class DiseasesManagement : System.Web.UI.Page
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
            gvDiseases.DataSource = dt;
            gvDiseases.DataBind();
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            string name = txtName.Text.Trim();
            if (string.IsNullOrEmpty(name))
            {
                ShowMsg("Disease name is required.", false);
                return;
            }

            if (string.IsNullOrEmpty(hfEditId.Value))
            {
                Db.Exec(
                    "INSERT INTO Diseases(Name, Crop, Category, Symptoms, Treatment, ImageUrl) VALUES(@n,@c,@cat,@s,@t,@img)",
                    Db.P("@n", name),
                    Db.P("@c", txtCrop.Text.Trim()),
                    Db.P("@cat", ddlCategory.SelectedValue),
                    Db.P("@s", txtSymptoms.Text.Trim()),
                    Db.P("@t", txtTreatment.Text.Trim()),
                    Db.P("@img", txtImageUrl.Text.Trim())
                );
                ShowMsg("Disease added successfully.", true);
            }
            else
            {
                int id = Convert.ToInt32(hfEditId.Value);
                Db.Exec(
                    "UPDATE Diseases SET Name=@n, Crop=@c, Category=@cat, Symptoms=@s, Treatment=@t, ImageUrl=@img WHERE Id=@id",
                    Db.P("@n", name),
                    Db.P("@c", txtCrop.Text.Trim()),
                    Db.P("@cat", ddlCategory.SelectedValue),
                    Db.P("@s", txtSymptoms.Text.Trim()),
                    Db.P("@t", txtTreatment.Text.Trim()),
                    Db.P("@img", txtImageUrl.Text.Trim()),
                    Db.P("@id", id)
                );
                ShowMsg("Disease updated successfully.", true);
            }

            ClearForm();
            LoadDiseases();
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            ClearForm();
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadDiseases();
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            LoadDiseases();
        }

        protected void gvDiseases_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);
            if (e.CommandName == "EditRow")
            {
                DataTable dt = Db.Table("SELECT * FROM Diseases WHERE Id=@id", Db.P("@id", id));
                if (dt.Rows.Count > 0)
                {
                    DataRow r = dt.Rows[0];
                    hfEditId.Value = id.ToString();
                    txtName.Text = Convert.ToString(r["Name"]);
                    txtCrop.Text = Convert.ToString(r["Crop"]);
                    string cat = Convert.ToString(r["Category"]);
                    if (ddlCategory.Items.FindByValue(cat) != null) ddlCategory.SelectedValue = cat;
                    txtSymptoms.Text = Convert.ToString(r["Symptoms"]);
                    txtTreatment.Text = Convert.ToString(r["Treatment"]);
                    txtImageUrl.Text = Convert.ToString(r["ImageUrl"]);
                    litFormTitle.Text = "Edit Disease";
                    btnSave.Text = "Update Disease";
                    btnCancel.Visible = true;
                }
            }
            else if (e.CommandName == "DeleteRow")
            {
                Db.Exec("DELETE FROM Diseases WHERE Id=@id", Db.P("@id", id));
                ShowMsg("Disease deleted.", true);
                LoadDiseases();
            }
        }

        private void ClearForm()
        {
            hfEditId.Value = "";
            txtName.Text = "";
            txtCrop.Text = "";
            txtSymptoms.Text = "";
            txtTreatment.Text = "";
            txtImageUrl.Text = "";
            ddlCategory.SelectedIndex = 0;
            litFormTitle.Text = "Add New Disease";
            btnSave.Text = "Save Disease";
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
