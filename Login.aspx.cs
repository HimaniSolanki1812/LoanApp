using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace LoanApp
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string username = txtEmail.Text.Trim();
            
            string password = txtPassword.Text.Trim();

            SqlConnection con = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=C:\Users\admin\Documents\loan_application.mdf;Integrated Security=True;Connect Timeout=30");


            con.Open();   // ✅ Open

            string query = "SELECT * FROM Login " +
                           "WHERE UserEmail=@UserEmail AND Password=@Password";

            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@UserEmail", username);
            cmd.Parameters.AddWithValue("@Password", password);

            SqlDataReader dr = cmd.ExecuteReader();
            if (dr.Read())
            {
                Session["Email"] = txtEmail.Text;
                Response.Redirect("NewApplication.aspx");
            }
            con.Close();
        }
    }

    
}

