using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Security.Cryptography;
using System.Text;
using System.Web.Security;
using System.Web.UI;

namespace SwiftAdmin
{
    public partial class Login : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // If the user is already authenticated, redirect to the dashboard
            if (User.Identity.IsAuthenticated)
            {
                Response.Redirect("~/AdminDashboard.aspx", true);
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
                return;

            string username = txtUsername.Text.Trim();
            string password = txtPassword.Text; // do NOT trim passwords

            if (ValidateUser(username, password))
            {
                FormsAuthentication.RedirectFromLoginPage(username, false);
            }
            else
            {
                pnlError.Visible = true;
                litError.Text = "Invalid username or password. Please try again.";
            }
        }

        /// <summary>
        /// Checks the Admins table for a matching username + SHA-256 password hash.
        /// </summary>
        private bool ValidateUser(string username, string password)
        {
            string hashedPassword = ComputeSha256Hash(password);
            string connStr = ConfigurationManager.ConnectionStrings["SwiftAdminDB"].ConnectionString;

            const string sql = @"
                SELECT COUNT(1)
                FROM   dbo.Admins
                WHERE  Username = @Username
                AND    Password = @Password";

            using (var conn = new SqlConnection(connStr))
            using (var cmd = new SqlCommand(sql, conn))
            {
                cmd.Parameters.AddWithValue("@Username", username);
                cmd.Parameters.AddWithValue("@Password", hashedPassword);

                conn.Open();
                int count = (int)cmd.ExecuteScalar();
                return count > 0;
            }
        }

        /// <summary>
        /// Returns a lowercase hex-encoded SHA-256 hash of the input string.
        /// </summary>
        private static string ComputeSha256Hash(string input)
        {
            using (var sha256 = SHA256.Create())
            {
                byte[] bytes = sha256.ComputeHash(Encoding.UTF8.GetBytes(input));
                var sb = new StringBuilder(64);
                foreach (byte b in bytes)
                    sb.Append(b.ToString("x2"));
                return sb.ToString();
            }
        }
    }
}
