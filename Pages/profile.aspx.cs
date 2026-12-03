using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace WebApplication2.Pages
{
    public partial class UserProfile : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            UnobtrusiveValidationMode = System.Web.UI.UnobtrusiveValidationMode.None;

            if (Session["UserId"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadProfileData();
                LoadUserRequests();
                SetEditState(false);
            }
        }

        private void LoadProfileData()
        {
            int userId = Convert.ToInt32(Session["UserId"]);

            using (SqlConnection con = Db.GetConnection())
            {
                con.Open();
                string sql = "SELECT FullName, Email, Phone, Village, District, State, LandArea, Role FROM Users WHERE Id = @Id";
                using (SqlCommand cmd = new SqlCommand(sql, con))
                {
                    cmd.Parameters.AddWithValue("@Id", userId);
                    using (SqlDataReader dr = cmd.ExecuteReader())
                    {
                        if (dr.Read())
                        {
                            lblName.Text = Convert.ToString(dr["FullName"]);
                            lblEmail.Text = Convert.ToString(dr["Email"]);
                            lblMobile.Text = Convert.ToString(dr["Phone"]);
                            lblRole.Text = Convert.ToString(dr["Role"]);
                            txtVillage.Text = Convert.ToString(dr["Village"]);
                            txtDistrict.Text = Convert.ToString(dr["District"]);
                            txtState.Text = Convert.ToString(dr["State"]);
                            txtLandArea.Text = Convert.ToString(dr["LandArea"]);
                        }
                    }
                }
            }
        }

        private void LoadUserRequests()
        {
            int userId = Convert.ToInt32(Session["UserId"]);

            using (SqlConnection con = Db.GetConnection())
            {
                con.Open();

                using (SqlCommand totalCmd = new SqlCommand("SELECT COUNT(*) FROM FarmerRequests WHERE UserId = @UserId", con))
                {
                    totalCmd.Parameters.AddWithValue("@UserId", userId);
                    lblTotalReq.Text = Convert.ToString(totalCmd.ExecuteScalar());
                }

                using (SqlCommand pendCmd = new SqlCommand("SELECT COUNT(*) FROM FarmerRequests WHERE UserId = @UserId AND Status = 'Pending'", con))
                {
                    pendCmd.Parameters.AddWithValue("@UserId", userId);
                    lblPendingReq.Text = Convert.ToString(pendCmd.ExecuteScalar());
                }

                using (SqlCommand compCmd = new SqlCommand("SELECT COUNT(*) FROM FarmerRequests WHERE UserId = @UserId AND Status <> 'Pending'", con))
                {
                    compCmd.Parameters.AddWithValue("@UserId", userId);
                    lblCompletedReq.Text = Convert.ToString(compCmd.ExecuteScalar());
                }

                string listSql = "SELECT RequestType, Subject, Status, AdminReply, CreatedAt FROM FarmerRequests WHERE UserId = @UserId ORDER BY Id DESC";
                using (SqlCommand listCmd = new SqlCommand(listSql, con))
                {
                    listCmd.Parameters.AddWithValue("@UserId", userId);
                    using (SqlDataAdapter da = new SqlDataAdapter(listCmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);
                        gvMyRequests.DataSource = dt;
                        gvMyRequests.DataBind();
                    }
                }
            }
        }

        private void SetEditState(bool isEditable)
        {
            txtVillage.ReadOnly = !isEditable;
            txtDistrict.ReadOnly = !isEditable;
            txtState.ReadOnly = !isEditable;
            txtLandArea.ReadOnly = !isEditable;

            string cssClass = isEditable ? "form-input editable-active" : "form-input form-disabled";
            txtVillage.CssClass = cssClass;
            txtDistrict.CssClass = cssClass;
            txtState.CssClass = cssClass;
            txtLandArea.CssClass = cssClass;

            btnSave.Enabled = isEditable;
            btnEdit.Enabled = !isEditable;

            if (isEditable)
            {
                txtVillage.Focus();
            }
        }

        protected void btnEdit_Click(object sender, EventArgs e)
        {
            SetEditState(true);
            lblStatusMsg.Text = "You can now edit your details below.";
            lblStatusMsg.CssClass = "status-msg status-info";
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            int userId = Convert.ToInt32(Session["UserId"]);

            using (SqlConnection con = Db.GetConnection())
            {
                con.Open();
                string sql = "UPDATE Users SET Village = @Village, District = @District, State = @State, LandArea = @LandArea WHERE Id = @Id";
                using (SqlCommand cmd = new SqlCommand(sql, con))
                {
                    cmd.Parameters.AddWithValue("@Village", txtVillage.Text.Trim());
                    cmd.Parameters.AddWithValue("@District", txtDistrict.Text.Trim());
                    cmd.Parameters.AddWithValue("@State", txtState.Text.Trim());
                    cmd.Parameters.AddWithValue("@LandArea", txtLandArea.Text.Trim());
                    cmd.Parameters.AddWithValue("@Id", userId);
                    cmd.ExecuteNonQuery();
                }
            }

            SetEditState(false);
            lblStatusMsg.Text = "Profile changes saved successfully!";
            lblStatusMsg.CssClass = "status-msg status-success";
        }

        protected void btnSubmitRequest_Click(object sender, EventArgs e)
        {
            string subject = txtReqSubject.Text.Trim();
            string message = txtReqMessage.Text.Trim();

            if (string.IsNullOrEmpty(subject) || string.IsNullOrEmpty(message))
            {
                lblReqMsg.Text = "Please enter subject and message.";
                lblReqMsg.CssClass = "status-msg status-info";
                return;
            }

            int userId = Convert.ToInt32(Session["UserId"]);
            string userName = Convert.ToString(Session["UserName"] ?? "");
            string userEmail = Convert.ToString(Session["UserEmail"] ?? "");

            using (SqlConnection con = Db.GetConnection())
            {
                con.Open();
                string sql = "INSERT INTO FarmerRequests (UserId, UserName, UserEmail, RequestType, Subject, Message, Status) VALUES (@UserId, @UserName, @UserEmail, @RequestType, @Subject, @Message, @Status)";
                using (SqlCommand cmd = new SqlCommand(sql, con))
                {
                    cmd.Parameters.AddWithValue("@UserId", userId);
                    cmd.Parameters.AddWithValue("@UserName", userName);
                    cmd.Parameters.AddWithValue("@UserEmail", userEmail);
                    cmd.Parameters.AddWithValue("@RequestType", ddlReqType.SelectedValue);
                    cmd.Parameters.AddWithValue("@Subject", subject);
                    cmd.Parameters.AddWithValue("@Message", message);
                    cmd.Parameters.AddWithValue("@Status", "Pending");
                    cmd.ExecuteNonQuery();
                }
            }

            txtReqSubject.Text = "";
            txtReqMessage.Text = "";
            lblReqMsg.Text = "Request submitted! Admin will review it soon.";
            lblReqMsg.CssClass = "status-msg status-success";
            LoadUserRequests();
        }
    }
}
