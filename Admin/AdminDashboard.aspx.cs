using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication2.Pages
{
    public partial class AdminDashboard : System.Web.UI.Page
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
                LoadDashboardMetrics();
                LoadUsers();
                LoadCrops();
                LoadFarmerRequests();
            }
        }

        private void LoadDashboardMetrics()
        {
            using (SqlConnection con = Db.GetConnection())
            {
                con.Open();

                using (SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM Users", con))
                {
                    lblTotalUsers.Text = Convert.ToString(cmd.ExecuteScalar());
                }

                using (SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM Crops", con))
                {
                    lblTotalCrops.Text = Convert.ToString(cmd.ExecuteScalar());
                }

                using (SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM Diseases", con))
                {
                    lblTotalDiseases.Text = Convert.ToString(cmd.ExecuteScalar());
                }

                using (SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM FarmerRequests WHERE Status = @Status", con))
                {
                    cmd.Parameters.AddWithValue("@Status", "Pending");
                    lblPendingRequests.Text = Convert.ToString(cmd.ExecuteScalar());
                }
            }
        }

        private void LoadUsers()
        {
            using (SqlConnection con = Db.GetConnection())
            {
                string sql = "SELECT TOP 10 FullName, Role, ISNULL(NULLIF(Village, ''), '-') AS Village, Status FROM Users ORDER BY Id DESC";
                using (SqlCommand cmd = new SqlCommand(sql, con))
                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    gvUsers.DataSource = dt;
                    gvUsers.DataBind();
                }
            }
        }

        private void LoadCrops()
        {
            using (SqlConnection con = Db.GetConnection())
            {
                string sql = "SELECT TOP 10 ISNULL(Name, '-') AS Name, ISNULL(Season, '-') AS Season, ISNULL(Soil, '-') AS Soil, ISNULL(Water, '-') AS Water FROM Crops";
                using (SqlCommand cmd = new SqlCommand(sql, con))
                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    gvCrops.DataSource = dt;
                    gvCrops.DataBind();
                }
            }
        }

        private void LoadFarmerRequests()
        {
            using (SqlConnection con = Db.GetConnection())
            {
                string sql = "SELECT Id, UserName, RequestType, Subject, Message, Status, AdminReply, CreatedAt FROM FarmerRequests ORDER BY Id DESC";
                using (SqlCommand cmd = new SqlCommand(sql, con))
                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    gvRequests.DataSource = dt;
                    gvRequests.DataBind();
                }
            }
        }

        protected void gvRequests_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "ApproveReq" || e.CommandName == "RejectReq")
            {
                int reqId = Convert.ToInt32(e.CommandArgument);
                GridViewRow row = ((Control)e.CommandSource).NamingContainer as GridViewRow;
                string customReply = "";
                if (row != null)
                {
                    TextBox txt = row.FindControl("txtAdminMsg") as TextBox;
                    if (txt != null) customReply = txt.Text.Trim();
                }

                string newStatus = e.CommandName == "ApproveReq" ? "Approved" : "Rejected";
                if (string.IsNullOrEmpty(customReply))
                {
                    customReply = newStatus == "Approved" ? "Approved by Admin" : "Rejected by Admin";
                }

                using (SqlConnection con = Db.GetConnection())
                {
                    con.Open();
                    string sql = "UPDATE FarmerRequests SET Status = @Status, AdminReply = @Reply WHERE Id = @Id";
                    using (SqlCommand cmd = new SqlCommand(sql, con))
                    {
                        cmd.Parameters.AddWithValue("@Status", newStatus);
                        cmd.Parameters.AddWithValue("@Reply", customReply);
                        cmd.Parameters.AddWithValue("@Id", reqId);
                        cmd.ExecuteNonQuery();
                    }
                }
                LoadDashboardMetrics();
                LoadFarmerRequests();
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("../Pages/Login.aspx");
        }
    }
}
