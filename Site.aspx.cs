using System;
using System.Data.SqlClient;

namespace MyWebApp
{
    public partial class Site : System.Web.UI.Page
    {
        protected void btnSave_Click(object sender, EventArgs e)
        {
            string date = txtDate.Text;
            string type = ddlType.SelectedValue;
            string upload = ddlUpload.SelectedValue;

            if (string.IsNullOrEmpty(date) || string.IsNullOrEmpty(type) || string.IsNullOrEmpty(upload))
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "❌ Please fill all fields!";
                return;
            }

            string connectionString = "Data Source=localhost;Initial Catalog=Test_DB;User ID=sa;Password=Nitol@123;";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                // Insert into Table_1
                string query = "INSERT INTO Table_1 (DbDate, DbType, DbUpload) VALUES (@date, @type, @upload)";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@date", date);
                cmd.Parameters.AddWithValue("@type", type);
                cmd.Parameters.AddWithValue("@upload", upload);

                conn.Open();
                cmd.ExecuteNonQuery();
                conn.Close();
            }

            lblMessage.ForeColor = System.Drawing.Color.Green;
            lblMessage.Text = "✅ Data Saved Successfully!";
        }
    }
}
