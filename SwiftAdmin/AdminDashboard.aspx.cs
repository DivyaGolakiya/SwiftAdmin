using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace SwiftAdmin
{
    public partial class AdminDashboard : Page
    {
        // ───────────────────────────────────────────────
        // Page lifecycle
        // ───────────────────────────────────────────────

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!User.Identity.IsAuthenticated)
            {
                FormsAuthentication.RedirectToLoginPage();
                return;
            }

            litUsername.Text = Server.HtmlEncode(User.Identity.Name);

            if (!IsPostBack)
            {
                BindGrid();
                UpdateStats();
            }
        }

        // ───────────────────────────────────────────────
        // Logout
        // ───────────────────────────────────────────────

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            FormsAuthentication.SignOut();
            Response.Redirect("~/Login.aspx", true);
        }

        // ───────────────────────────────────────────────
        // Add / Save product
        // ───────────────────────────────────────────────

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            int editId;
            if (!int.TryParse(hfEditId.Value, out editId))
                editId = 0;
            string name   = txtName.Text.Trim();
            decimal price;
            int     stock;

            if (!decimal.TryParse(txtPrice.Text.Trim(), out price) || price < 0)
            {
                ShowError("Please enter a valid price.");
                return;
            }
            if (!int.TryParse(txtStock.Text.Trim(), out stock) || stock < 0)
            {
                ShowError("Please enter a valid stock quantity.");
                return;
            }

            if (editId == 0)
            {
                InsertProduct(name, price, stock);
                ShowSuccess("Product added successfully.");
            }
            else
            {
                UpdateProduct(editId, name, price, stock);
                ShowSuccess("Product updated successfully.");
            }

            ClearForm();
            BindGrid();
            UpdateStats();
        }

        // ───────────────────────────────────────────────
        // GridView row command (Edit / Delete)
        // ───────────────────────────────────────────────

        protected void gvProducts_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id;
            if (!int.TryParse(e.CommandArgument.ToString(), out id))
                return;

            if (e.CommandName == "DeleteProduct")
            {
                DeleteProduct(id);
                ShowSuccess("Product deleted.");
                ClearForm();
                BindGrid();
                UpdateStats();
            }
            else if (e.CommandName == "EditProduct")
            {
                LoadProductIntoForm(id);
            }
        }

        // ───────────────────────────────────────────────
        // Cancel edit
        // ───────────────────────────────────────────────

        protected void btnCancelEdit_Click(object sender, EventArgs e)
        {
            ClearForm();
        }

        // ───────────────────────────────────────────────
        // Helper: stock badge CSS class (called from markup)
        // ───────────────────────────────────────────────

        public string GetStockBadge(int stock)
        {
            if (stock == 0)   return "bg-danger";
            if (stock < 10)   return "bg-warning text-dark";
            return "bg-success";
        }

        // ───────────────────────────────────────────────
        // Data access – Products CRUD
        // ───────────────────────────────────────────────

        private string ConnectionString =>
            ConfigurationManager.ConnectionStrings["SwiftAdminDB"].ConnectionString;

        private void BindGrid()
        {
            const string sql = "SELECT ProductID AS Id, Name, Price, StockCount AS Stock FROM dbo.Products ORDER BY ProductID";
            using (var conn = new SqlConnection(ConnectionString))
            using (var cmd  = new SqlCommand(sql, conn))
            {
                var adapter = new SqlDataAdapter(cmd);
                var dt      = new DataTable();
                adapter.Fill(dt);

                gvProducts.DataSource = dt;
                gvProducts.DataBind();

                litGridCount.Text = dt.Rows.Count.ToString();
            }
        }

        private void UpdateStats()
        {
            const string sql = @"
                SELECT
                    COUNT(*)                                                      AS Total,
                    SUM(CASE WHEN StockCount = 0               THEN 1 ELSE 0 END) AS OutOfStock,
                    SUM(CASE WHEN StockCount > 0 AND StockCount < 10 THEN 1 ELSE 0 END) AS LowStock
                FROM dbo.Products";

            using (var conn = new SqlConnection(ConnectionString))
            using (var cmd  = new SqlCommand(sql, conn))
            {
                conn.Open();
                using (var reader = cmd.ExecuteReader(CommandBehavior.SingleRow))
                {
                    if (reader.Read())
                    {
                        litTotalProducts.Text = reader["Total"].ToString();
                        litOutOfStock.Text    = reader["OutOfStock"].ToString();
                        litLowStock.Text      = reader["LowStock"].ToString();
                    }
                }
            }
        }

        private void InsertProduct(string name, decimal price, int stock)
        {
            const string sql = @"
                INSERT INTO dbo.Products (Name, Price, StockCount)
                VALUES (@Name, @Price, @Stock)";

            using (var conn = new SqlConnection(ConnectionString))
            using (var cmd  = new SqlCommand(sql, conn))
            {
                cmd.Parameters.AddWithValue("@Name",  name);
                cmd.Parameters.AddWithValue("@Price", price);
                cmd.Parameters.AddWithValue("@Stock", stock);
                conn.Open();
                cmd.ExecuteNonQuery();
            }
        }

        private void UpdateProduct(int id, string name, decimal price, int stock)
        {
            const string sql = @"
                UPDATE dbo.Products
                SET Name = @Name, Price = @Price, StockCount = @Stock
                WHERE ProductID = @Id";

            using (var conn = new SqlConnection(ConnectionString))
            using (var cmd  = new SqlCommand(sql, conn))
            {
                cmd.Parameters.AddWithValue("@Id",    id);
                cmd.Parameters.AddWithValue("@Name",  name);
                cmd.Parameters.AddWithValue("@Price", price);
                cmd.Parameters.AddWithValue("@Stock", stock);
                conn.Open();
                cmd.ExecuteNonQuery();
            }
        }

        private void DeleteProduct(int id)
        {
            const string sql = "DELETE FROM dbo.Products WHERE ProductID = @Id";

            using (var conn = new SqlConnection(ConnectionString))
            using (var cmd  = new SqlCommand(sql, conn))
            {
                cmd.Parameters.AddWithValue("@Id", id);
                conn.Open();
                cmd.ExecuteNonQuery();
            }
        }

        private void LoadProductIntoForm(int id)
        {
            const string sql = "SELECT ProductID AS Id, Name, Price, StockCount AS Stock FROM dbo.Products WHERE ProductID = @Id";

            using (var conn = new SqlConnection(ConnectionString))
            using (var cmd  = new SqlCommand(sql, conn))
            {
                cmd.Parameters.AddWithValue("@Id", id);
                conn.Open();
                using (var reader = cmd.ExecuteReader(CommandBehavior.SingleRow))
                {
                    if (reader.Read())
                    {
                        hfEditId.Value   = reader["Id"].ToString();
                        txtName.Text     = reader["Name"].ToString();
                        txtPrice.Text    = ((decimal)reader["Price"]).ToString("0.00");
                        txtStock.Text    = reader["Stock"].ToString();

                        litFormTitle.Text    = "✏️ Edit Product";
                        btnCancelEdit.Visible = true;
                    }
                }
            }
        }

        // ───────────────────────────────────────────────
        // UI helpers
        // ───────────────────────────────────────────────

        private void ClearForm()
        {
            hfEditId.Value        = "0";
            txtName.Text          = string.Empty;
            txtPrice.Text         = string.Empty;
            txtStock.Text         = string.Empty;
            litFormTitle.Text     = "➕ Add New Product";
            btnCancelEdit.Visible = false;
        }

        private void ShowSuccess(string message)
        {
            pnlSuccess.Visible = true;
            litSuccess.Text    = Server.HtmlEncode(message);
            pnlError.Visible   = false;
        }

        private void ShowError(string message)
        {
            pnlError.Visible   = true;
            litError.Text      = Server.HtmlEncode(message);
            pnlSuccess.Visible = false;
        }
    }
}
