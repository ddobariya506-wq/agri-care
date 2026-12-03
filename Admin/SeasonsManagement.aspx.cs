using System;
using System.Data;
using System.Web.UI.WebControls;

namespace WebApplication2.Admin
{
    public partial class SeasonsManagement : System.Web.UI.Page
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
                LoadSeasons();
            }
        }

        private void LoadSeasons()
        {
            gvSeasons.DataSource = Db.Table("SELECT Id, Name, Months, Description FROM Seasons ORDER BY Id DESC");
            gvSeasons.DataBind();
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            string name = txtName.Text.Trim();
            if (string.IsNullOrEmpty(name))
            {
                ShowMsg("Season name is required.", false);
                return;
            }

            if (string.IsNullOrEmpty(hfEditId.Value))
            {
                Db.Exec("INSERT INTO Seasons(Name, Months, Description) VALUES(@n,@m,@d)",
                    Db.P("@n", name), Db.P("@m", txtMonths.Text.Trim()), Db.P("@d", txtDescription.Text.Trim()));
                ShowMsg("Season added successfully.", true);
            }
            else
            {
                int id = Convert.ToInt32(hfEditId.Value);
                Db.Exec("UPDATE Seasons SET Name=@n, Months=@m, Description=@d WHERE Id=@id",
                    Db.P("@n", name), Db.P("@m", txtMonths.Text.Trim()), Db.P("@d", txtDescription.Text.Trim()), Db.P("@id", id));
                ShowMsg("Season updated successfully.", true);
            }

            ClearForm();
            LoadSeasons();
        }

        protected void btnCancel_Click(object sender, EventArgs e) { ClearForm(); }

        protected void gvSeasons_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);
            if (e.CommandName == "EditRow")
            {
                DataTable dt = Db.Table("SELECT * FROM Seasons WHERE Id=@id", Db.P("@id", id));
                if (dt.Rows.Count > 0)
                {
                    DataRow r = dt.Rows[0];
                    hfEditId.Value = id.ToString();
                    txtName.Text = Convert.ToString(r["Name"]);
                    txtMonths.Text = Convert.ToString(r["Months"]);
                    txtDescription.Text = Convert.ToString(r["Description"]);
                    litFormTitle.Text = "Edit Season";
                    btnSave.Text = "Update Season";
                    btnCancel.Visible = true;
                }
            }
            else if (e.CommandName == "DeleteRow")
            {
                Db.Exec("DELETE FROM Seasons WHERE Id=@id", Db.P("@id", id));
                ShowMsg("Season deleted.", true);
                LoadSeasons();
            }
        }

        private void ClearForm()
        {
            hfEditId.Value = "";
            txtName.Text = "";
            txtMonths.Text = "";
            txtDescription.Text = "";
            litFormTitle.Text = "Add New Season";
            btnSave.Text = "Save Season";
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
