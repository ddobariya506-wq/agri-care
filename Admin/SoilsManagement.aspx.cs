using System;
using System.Data;
using System.Web.UI.WebControls;

namespace WebApplication2.Admin
{
    public partial class SoilsManagement : System.Web.UI.Page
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
                LoadSoils();
            }
        }

        private void LoadSoils()
        {
            gvSoils.DataSource = Db.Table("SELECT Id, Name, Description, SuitableCrops, Tips FROM Soils ORDER BY Id DESC");
            gvSoils.DataBind();
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            string name = txtName.Text.Trim();
            if (string.IsNullOrEmpty(name))
            {
                ShowMsg("Soil name is required.", false);
                return;
            }

            if (string.IsNullOrEmpty(hfEditId.Value))
            {
                Db.Exec("INSERT INTO Soils(Name, Description, SuitableCrops, Tips) VALUES(@n,@d,@c,@t)",
                    Db.P("@n", name), Db.P("@d", txtDescription.Text.Trim()), Db.P("@c", txtSuitableCrops.Text.Trim()), Db.P("@t", txtTips.Text.Trim()));
                ShowMsg("Soil type added successfully.", true);
            }
            else
            {
                int id = Convert.ToInt32(hfEditId.Value);
                Db.Exec("UPDATE Soils SET Name=@n, Description=@d, SuitableCrops=@c, Tips=@t WHERE Id=@id",
                    Db.P("@n", name), Db.P("@d", txtDescription.Text.Trim()), Db.P("@c", txtSuitableCrops.Text.Trim()), Db.P("@t", txtTips.Text.Trim()), Db.P("@id", id));
                ShowMsg("Soil type updated successfully.", true);
            }

            ClearForm();
            LoadSoils();
        }

        protected void btnCancel_Click(object sender, EventArgs e) { ClearForm(); }

        protected void gvSoils_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);
            if (e.CommandName == "EditRow")
            {
                DataTable dt = Db.Table("SELECT * FROM Soils WHERE Id=@id", Db.P("@id", id));
                if (dt.Rows.Count > 0)
                {
                    DataRow r = dt.Rows[0];
                    hfEditId.Value = id.ToString();
                    txtName.Text = Convert.ToString(r["Name"]);
                    txtDescription.Text = Convert.ToString(r["Description"]);
                    txtSuitableCrops.Text = Convert.ToString(r["SuitableCrops"]);
                    txtTips.Text = Convert.ToString(r["Tips"]);
                    litFormTitle.Text = "Edit Soil Type";
                    btnSave.Text = "Update Soil";
                    btnCancel.Visible = true;
                }
            }
            else if (e.CommandName == "DeleteRow")
            {
                Db.Exec("DELETE FROM Soils WHERE Id=@id", Db.P("@id", id));
                ShowMsg("Soil type deleted.", true);
                LoadSoils();
            }
        }

        private void ClearForm()
        {
            hfEditId.Value = "";
            txtName.Text = "";
            txtDescription.Text = "";
            txtSuitableCrops.Text = "";
            txtTips.Text = "";
            litFormTitle.Text = "Add New Soil Type";
            btnSave.Text = "Save Soil";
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
