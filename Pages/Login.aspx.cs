using System;
using System.Data.SqlClient;
using System.Web.UI;

namespace WebApplication2.Pages
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            UnobtrusiveValidationMode = System.Web.UI.UnobtrusiveValidationMode.None;

            if (!IsPostBack)
            {
                lblMsg.Text = "";

                if (Request.QueryString["registered"] == "true")
                {
                    lblMsg.Text = "Account created successfully! Please sign in.";
                    lblMsg.Style["color"] = "#16a34a";
                }
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            string userInput = txtUser.Text.Trim();
            string password = txtPassword.Text.Trim();
            string selectedRole = (hfRole.Value ?? "User").Trim();

            try
            {
                DbInit.Run();
                using (SqlConnection con = Db.GetConnection())
                {
                    con.Open();

                    string sql = "SELECT Id, FullName, Email, Phone, PasswordHash, Role FROM Users WHERE Email = @Input OR Phone = @Input";
                    using (SqlCommand cmd = new SqlCommand(sql, con))
                    {
                        cmd.Parameters.AddWithValue("@Input", userInput);

                        using (SqlDataReader dr = cmd.ExecuteReader())
                        {
                            if (!dr.Read())
                            {
                                lblMsg.Text = "Invalid email/phone or password.";
                                return;
                            }

                            string storedHash = Convert.ToString(dr["PasswordHash"]);
                            bool validPassword = Auth.Verify(password, storedHash) || storedHash == password;
                            if (!validPassword)
                            {
                                lblMsg.Text = "Invalid email/phone or password.";
                                return;
                            }

                            string dbRole = Convert.ToString(dr["Role"]);
                            if (string.Equals(selectedRole, "Admin", StringComparison.OrdinalIgnoreCase) &&
                                !string.Equals(dbRole, "Admin", StringComparison.OrdinalIgnoreCase))
                            {
                                lblMsg.Text = "This account does not have Admin access.";
                                return;
                            }

                            Session["UserId"] = Convert.ToInt32(dr["Id"]);
                            Session["UserName"] = Convert.ToString(dr["FullName"]);
                            Session["UserEmail"] = Convert.ToString(dr["Email"]);
                            Session["Username"] = Convert.ToString(dr["Email"]);
                            Session["UserRole"] = dbRole;
                            Session["Role"] = dbRole;

                            if (string.Equals(dbRole, "Admin", StringComparison.OrdinalIgnoreCase))
                            {
                                Response.Redirect("~/Admin/AdminDashboard.aspx");
                            }
                            else
                            {
                                Response.Redirect("~/Pages/Home.aspx");
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Login failed: " + ex.Message;
            }
        }
    }
}
