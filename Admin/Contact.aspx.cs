using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication2
{
    public partial class Contact : System.Web.UI.Page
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
                LoadData();
            }
        }

        private void LoadData()
        {
            string q = txtSearch.Text.Trim();
            string status = ddlFilterStatus.SelectedValue;

            var ps = new List<SqlParameter>();
            string sql = "SELECT Id, UserName, UserEmail, RequestType, Subject, Message, Status, AdminReply, CreatedAt FROM FarmerRequests WHERE 1=1";
            if (!string.IsNullOrEmpty(q))
            {
                sql += " AND (UserName LIKE @q OR Subject LIKE @q OR Message LIKE @q)";
                ps.Add(Db.P("@q", "%" + q + "%"));
            }
            if (status != "All")
            {
                sql += " AND Status = @s";
                ps.Add(Db.P("@s", status));
            }
            sql += " ORDER BY Id DESC";

            gvRequests.DataSource = Db.Table(sql, ps.ToArray());
            gvRequests.DataBind();

            gvContacts.DataSource = Db.Table("SELECT Id, Name, Email, Message, Status, AdminReply, CreatedAt FROM ContactMessages ORDER BY Id DESC");
            gvContacts.DataBind();
        }

        protected void btnFilter_Click(object sender, EventArgs e)
        {
            LoadData();
        }

        protected void gvRequests_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);
            if (e.CommandName == "QuickApprove")
            {
                Db.Exec("UPDATE FarmerRequests SET Status='Approved', AdminReply=ISNULL(NULLIF(AdminReply,''),'Approved by Admin') WHERE Id=@id", Db.P("@id", id));
                ShowMsg("Request approved.", true);
                LoadData();
            }
            else if (e.CommandName == "SelectReq")
            {
                DataTable dt = Db.Table("SELECT * FROM FarmerRequests WHERE Id=@id", Db.P("@id", id));
                if (dt.Rows.Count > 0)
                {
                    DataRow r = dt.Rows[0];
                    hfTargetType.Value = "Request";
                    hfTargetId.Value = id.ToString();
                    lblSelectedTarget.Text = Server.HtmlEncode("Replying to Request #" + id + " from " + Convert.ToString(r["UserName"]));
                    litFarmerMessage.Text = "<strong>" + Server.HtmlEncode(Convert.ToString(r["Subject"])) + "</strong><br/>" + Server.HtmlEncode(Convert.ToString(r["Message"]));
                    string st = Convert.ToString(r["Status"]);
                    if (ddlReplyStatus.Items.FindByValue(st) != null) ddlReplyStatus.SelectedValue = st;
                    txtAdminReply.Text = Convert.ToString(r["AdminReply"]);
                }
            }
            else if (e.CommandName == "DeleteReq")
            {
                Db.Exec("DELETE FROM FarmerRequests WHERE Id=@id", Db.P("@id", id));
                ShowMsg("Request deleted.", true);
                LoadData();
            }
        }

        protected void gvContacts_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);
            if (e.CommandName == "SelectMsg")
            {
                DataTable dt = Db.Table("SELECT * FROM ContactMessages WHERE Id=@id", Db.P("@id", id));
                if (dt.Rows.Count > 0)
                {
                    DataRow r = dt.Rows[0];
                    hfTargetType.Value = "Contact";
                    hfTargetId.Value = id.ToString();
                    lblSelectedTarget.Text = Server.HtmlEncode("Replying to Contact #" + id + " from " + Convert.ToString(r["Name"]));
                    litFarmerMessage.Text = Server.HtmlEncode(Convert.ToString(r["Message"]));
                    string st = Convert.ToString(r["Status"]);
                    if (ddlReplyStatus.Items.FindByValue(st) != null) ddlReplyStatus.SelectedValue = st;
                    else ddlReplyStatus.SelectedValue = "Replied";
                    txtAdminReply.Text = Convert.ToString(r["AdminReply"]);
                }
            }
            else if (e.CommandName == "DeleteMsg")
            {
                Db.Exec("DELETE FROM ContactMessages WHERE Id=@id", Db.P("@id", id));
                ShowMsg("Contact message deleted.", true);
                LoadData();
            }
        }

        protected void btnSendReply_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(hfTargetId.Value) || string.IsNullOrEmpty(hfTargetType.Value))
            {
                ShowMsg("Please select a request or contact message first.", false);
                return;
            }

            int id = Convert.ToInt32(hfTargetId.Value);
            string status = ddlReplyStatus.SelectedValue;
            string reply = txtAdminReply.Text.Trim();
            if (string.IsNullOrEmpty(reply)) reply = status + " by Admin";

            if (hfTargetType.Value == "Request")
            {
                Db.Exec("UPDATE FarmerRequests SET Status=@s, AdminReply=@r WHERE Id=@id",
                    Db.P("@s", status), Db.P("@r", reply), Db.P("@id", id));
            }
            else
            {
                Db.Exec("UPDATE ContactMessages SET Status=@s, AdminReply=@r WHERE Id=@id",
                    Db.P("@s", status), Db.P("@r", reply), Db.P("@id", id));
            }

            ShowMsg("Status and message saved successfully.", true);
            LoadData();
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
