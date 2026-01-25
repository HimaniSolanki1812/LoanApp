using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace LoanApp
{
    public partial class DiscardApplication : System.Web.UI.Page
    {
        string cs = @"Data Source=(LocalDB)\MSSQLLocalDB;
                      AttachDbFilename=C:\Users\admin\Documents\loan_application.mdf;
                      Integrated Security=True;
                      Encrypt=False";
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Populate Loan Category Dropdown
                DropDownList1.Items.Add("Home Loan");
                DropDownList1.Items.Add("Personal Loan");
                DropDownList1.Items.Add("Education Loan");

                // Populate Loan Type Dropdown
                DropDownList2.Items.Add("Fixed");
                DropDownList2.Items.Add("Floating");
            }
        }

        protected void Button4_Click1(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(TextBox5.Text))
            {
                Response.Write("<script>alert('Please enter Loan Number')</script>");
                return;
            }

            using (SqlConnection con = new SqlConnection(cs))
            {
                string q = @"SELECT l.*, a.ActHolderName 
                             FROM Loan l
                             INNER JOIN Account a ON l.AccountNo = a.SavingActNo
                             WHERE l.LoanNo = @no";

                SqlCommand cmd = new SqlCommand(q, con);
                cmd.Parameters.AddWithValue("@no", TextBox5.Text.Trim());

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    TextBox1.Text = dr["AccountNo"].ToString();
                    TextBox2.Text = dr["ActHolderName"].ToString(); // set holder name
                    TextArea2.Text = dr["LoanRemarks"].ToString();
                    DropDownList1.SelectedValue = dr["LoanCategory"].ToString();
                    DropDownList2.SelectedValue = dr["LoanType"].ToString();
                    TextBox4.Text = dr["IssueDate"].ToString();
                    TextBox3.Text = dr["Amount"].ToString();
                    TextArea1.Text = dr["CurrentAddress"].ToString();
                }
                else
                {
                    Response.Write("<script>alert('Loan Not Found')</script>");
                    ClearFields();
                }
            }
        }

        protected void Button3_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(TextBox5.Text))
            {
                Response.Write("<script>alert('Please enter Loan Number to discard')</script>");
                return;
            }

            using (SqlConnection con = new SqlConnection(cs))
            {
                string q = "DELETE FROM Loan WHERE LoanNo=@no";
                SqlCommand cmd = new SqlCommand(q, con);
                cmd.Parameters.AddWithValue("@no", TextBox5.Text.Trim());

                con.Open();
                int rows = cmd.ExecuteNonQuery();

                if (rows > 0)
                {
                    Response.Write("<script>alert('Loan Application Discarded Successfully')</script>");
                    ClearFields();
                }
                else
                {
                    Response.Write("<script>alert('Loan Not Found')</script>");
                }
            }
        }

        protected void TextBox2_TextChanged(object sender, EventArgs e)
        {
            string name = "";
            using (SqlConnection con = new SqlConnection(cs))
            {
                string q = "SELECT ActHolderName FROM Account WHERE SavingActNo=@acc";
                SqlCommand cmd = new SqlCommand(q, con);
                cmd.Parameters.AddWithValue("@acc", TextBox1.Text.Trim()); // account number from TextBox

                con.Open();
                object result = cmd.ExecuteScalar();
                if (result != null)
                    name = result.ToString();
            }

            TextBox2.Text = name; // set holder name in TextBox
        }
        private void ClearFields()
        {
            TextBox5.Text = "";
            TextBox1.Text = "";
            TextBox2.Text = "";
            DropDownList1.SelectedIndex = 0;
            DropDownList2.SelectedIndex = 0;
            TextBox4.Text = "";
            TextBox3.Text = "";
            TextArea1.Text = "";
            TextArea2.Text = "";
        }

        protected void TextBox1_TextChanged(object sender, EventArgs e)
        {
        }
    }
}