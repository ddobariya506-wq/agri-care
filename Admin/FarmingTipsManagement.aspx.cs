using System;
using System.Data;
using System.Web.UI.WebControls;

namespace WebApplication2
{
    public partial class FarmingTipsManagement : System.Web.UI.Page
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
                LoadTips();
            }
        }

        private void LoadTips()
        {
            string q = txtSearch.Text.Trim();
            string sql = string.IsNullOrEmpty(q)
                ? "SELECT Id, Title, Category, Content, CreatedAt FROM FarmingTips ORDER BY Id DESC"
                : "SELECT Id, Title, Category, Content, CreatedAt FROM FarmingTips WHERE Title LIKE @q OR Category LIKE @q OR Content LIKE @q ORDER BY Id DESC";

            DataTable dt = string.IsNullOrEmpty(q) ? Db.Table(sql) : Db.Table(sql, Db.P("@q", "%" + q + "%"));
            gvTips.DataSource = dt;
            gvTips.DataBind();
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            string title = txtTitle.Text.Trim();
            string content = txtContent.Text.Trim();
            if (string.IsNullOrEmpty(title) || string.IsNullOrEmpty(content))
            {
                ShowMsg("Title and content are required.", false);
                return;
            }

            if (string.IsNullOrEmpty(hfEditId.Value))
            {
                Db.Exec("INSERT INTO FarmingTips(Title, Category, Content) VALUES(@t,@c,@body)",
                    Db.P("@t", title), Db.P("@c", ddlCategory.SelectedValue), Db.P("@body", content));
                ShowMsg("Farming tip added successfully.", true);
            }
            else
            {
                int id = Convert.ToInt32(hfEditId.Value);
                Db.Exec("UPDATE FarmingTips SET Title=@t, Category=@c, Content=@body WHERE Id=@id",
                    Db.P("@t", title), Db.P("@c", ddlCategory.SelectedValue), Db.P("@body", content), Db.P("@id", id));
                ShowMsg("Farming tip updated successfully.", true);
            }

            ClearForm();
            LoadTips();
        }

        protected void btnCancel_Click(object sender, EventArgs e) { ClearForm(); }
        protected void btnSearch_Click(object sender, EventArgs e) { LoadTips(); }
        protected void btnReset_Click(object sender, EventArgs e) { txtSearch.Text = ""; LoadTips(); }

        protected void gvTips_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);
            if (e.CommandName == "EditRow")
            {
                DataTable dt = Db.Table("SELECT * FROM FarmingTips WHERE Id=@id", Db.P("@id", id));
                if (dt.Rows.Count > 0)
                {
                    DataRow r = dt.Rows[0];
                    hfEditId.Value = id.ToString();
                    txtTitle.Text = Convert.ToString(r["Title"]);
                    string cat = Convert.ToString(r["Category"]);
                    if (ddlCategory.Items.FindByValue(cat) != null) ddlCategory.SelectedValue = cat;
                    txtContent.Text = Convert.ToString(r["Content"]);
                    litFormTitle.Text = "Edit Farming Tip";
                    btnSave.Text = "Update Tip";
                    btnCancel.Visible = true;
                }
            }
            else if (e.CommandName == "DeleteRow")
            {
                Db.Exec("DELETE FROM FarmingTips WHERE Id=@id", Db.P("@id", id));
                ShowMsg("Farming tip deleted.", true);
                LoadTips();
            }
        }

        private void ClearForm()
        {
            hfEditId.Value = "";
            txtTitle.Text = "";
            txtContent.Text = "";
            ddlCategory.SelectedIndex = 0;
            litFormTitle.Text = "Add New Farming Tip";
            btnSave.Text = "Save Tip";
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
