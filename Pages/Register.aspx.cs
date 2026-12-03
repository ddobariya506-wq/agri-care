using System;
using System.Data.SqlClient;
using System.Web.UI;

namespace WebApplication2.Pages
{
    public partial class Register : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            UnobtrusiveValidationMode = System.Web.UI.UnobtrusiveValidationMode.None;

            if (!IsPostBack)
            {
                lblMsg.Text = "";
            }
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            try
            {
                DbInit.Run();
                string fullName = txtName.Text.Trim();
                string email = txtEmail.Text.Trim();
                string mobile = txtMobile.Text.Trim();
                string password = txtPassword.Text.Trim();

                using (SqlConnection con = Db.GetConnection())
                {
                    con.Open();

                    // Check if email already exists
                    using (SqlCommand checkCmd = new SqlCommand("SELECT COUNT(*) FROM Users WHERE Email = @Email", con))
                    {
                        checkCmd.Parameters.AddWithValue("@Email", email);
                        int existing = Convert.ToInt32(checkCmd.ExecuteScalar());
                        if (existing > 0)
                        {
                            lblMsg.Text = "This email is already registered. Please sign in.";
                            return;
                        }
                    }

                    // Insert new user with parameterized query
                    string insertSql = "INSERT INTO Users (FullName, Email, Phone, PasswordHash, Role, Status) VALUES (@FullName, @Email, @Phone, @PasswordHash, @Role, @Status)";
                    using (SqlCommand cmd = new SqlCommand(insertSql, con))
                    {
                        cmd.Parameters.AddWithValue("@FullName", fullName);
                        cmd.Parameters.AddWithValue("@Email", email);
                        cmd.Parameters.AddWithValue("@Phone", mobile);
                        cmd.Parameters.AddWithValue("@PasswordHash", Auth.Hash(password));
                        cmd.Parameters.AddWithValue("@Role", "User");
                        cmd.Parameters.AddWithValue("@Status", "Active");
                        cmd.ExecuteNonQuery();
                    }
                }

                Response.Redirect("Login.aspx?registered=true");
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Registration failed: " + ex.Message;
            }
        }
    }
}
