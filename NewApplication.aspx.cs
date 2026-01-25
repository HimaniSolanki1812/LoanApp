using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml.Linq;

namespace LoanApp
{
    public partial class NewApplication : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // You can populate your DropDownLists here if needed
                ddlLoanCategory.Items.Add("Home Loan");
                ddlLoanCategory.Items.Add("Personal Loan");
                ddlLoanCategory.Items.Add("Education Loan");

                ddlLoanType.Items.Add("Fixed");
                ddlLoanType.Items.Add("Floating");
            }
        }

        protected void Button2_Click(object sender, EventArgs e)
        {
        }

        protected void Button2_Click1(object sender, EventArgs e)
        {
            string constr = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=C:\Users\admin\Documents\loan_application.mdf;Integrated Security=True";

            using (SqlConnection con = new SqlConnection(constr))
            {
                try
                {
                    con.Open();

                    string query = @"INSERT INTO Loan
                (AccountNo, LoanCategory, LoanType, IssueDate, Amount, CurrentAddress, LoanRemarks)
                VALUES
                (@AccountNo, @LoanCategory, @LoanType, @IssueDate, @Amount, @CurrentAddress, @LoanRemarks)";

                    SqlCommand cmd = new SqlCommand(query, con);

                    cmd.Parameters.AddWithValue("@AccountNo", txtAccountNo.Text.Trim());
                    cmd.Parameters.AddWithValue("@LoanCategory", ddlLoanCategory.SelectedItem.Text);
                    cmd.Parameters.AddWithValue("@LoanType", ddlLoanType.SelectedItem.Text);
                    cmd.Parameters.AddWithValue("@IssueDate", txtIssueDate.Text.Trim());
                    cmd.Parameters.AddWithValue("@Amount", txtLoanAmount.Text.Trim());
                    cmd.Parameters.AddWithValue("@CurrentAddress", txtAddress.Value.Trim());
                    cmd.Parameters.AddWithValue("@LoanRemarks", txtRemarks.Value.Trim());

                    cmd.ExecuteNonQuery();

                    lblMessage.Text = "✅ Loan application submitted successfully!";
                    lblMessage.ForeColor = System.Drawing.Color.Green;
                }
                catch (Exception ex)
                {
                    lblMessage.Text = "❌ Error: " + ex.Message;
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                }
            }
        }
        protected void TextBox2_TextChanged(object sender, EventArgs e)
        {
            //if (txtAccountNo.Text.Length == 0)
            //{
            //    return;
            //}

            //string constr = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=C:\Users\admin\Documents\loan_application.mdf;Integrated Security=True;Connect Timeout=30;Encrypt=True";
            //SqlConnection con = new SqlConnection(constr);

            //try
            //{
            //    con.Open();

            //    string query = "select * from Account where SavingActNo = @SavingActNo";
            //    SqlCommand cmd = new SqlCommand(query, con);
            //    cmd.Parameters.AddWithValue("@SavingActNo", txtAccountNo.Text);

            //    SqlDataReader dr = cmd.ExecuteReader();

            //    if (dr.Read())
            //    {
            //        // fetch data here if needed
            //    }

            //    dr.Close();
            //    con.Close();
            //}
            //catch (Exception ex)
            //{
            //    Response.Write(ex.Message);
            //}
        }

        protected void txtAccountNo_TextChanged(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtAccountNo.Text))
                return;

            string constr = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=C:\Users\admin\Documents\loan_application.mdf;Integrated Security=True";

            using (SqlConnection con = new SqlConnection(constr))
            {
                con.Open();

                string query = "SELECT ActHolderName FROM Account WHERE SavingActNo=@acc";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@acc", txtAccountNo.Text.Trim());

                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                    txtHolderName.Text = dr["ActHolderName"].ToString();
                else
                    txtHolderName.Text = "Account Not Found";
            }
        }
    }
}
