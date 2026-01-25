using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace LoanApp
{
    public partial class UpdateApplication : System.Web.UI.Page
    {
        string cs = @"Data Source=(LocalDB)\MSSQLLocalDB;
                      AttachDbFilename=C:\Users\admin\Documents\loan_application.mdf;
                      Integrated Security=True;
                      Encrypt=False";
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ddlCategory.Items.Add("Home Loan");
                ddlCategory.Items.Add("Personal Loan");
                ddlCategory.Items.Add("Education Loan");

                ddlType.Items.Add("Fixed");
                ddlType.Items.Add("Floating");
            }
        }

        protected void Button4_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                string q = "SELECT * FROM Loan WHERE LoanNo=@no";
                SqlCommand cmd = new SqlCommand(q, con);
                cmd.Parameters.AddWithValue("@no", txtLoanNo.Text);

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    txtAccountNo.Text = dr["AccountNo"].ToString();
                    txtHolderName.Text = GetHolderName(dr["AccountNo"].ToString());
                    ddlCategory.SelectedValue = dr["LoanCategory"].ToString();
                    ddlType.SelectedValue = dr["LoanType"].ToString();
                    txtDate.Text = dr["IssueDate"].ToString();
                    txtAmount.Text = dr["Amount"].ToString();
                    txtAddress.Text = dr["CurrentAddress"].ToString();
                    txtRemarks.Text = dr["LoanRemarks"].ToString();
                }
                else
                {
                    Response.Write("<script>alert('Loan Not Found')</script>");
                }
            }
        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();

                // 1️⃣ Update Loan table
                string qLoan = @"UPDATE Loan SET
                        AccountNo=@acc,
                        LoanCategory=@cat,
                        LoanType=@type,
                        IssueDate=@date,
                        Amount=@amt,
                        CurrentAddress=@addr,
                        LoanRemarks=@rem
                        WHERE LoanNo=@no";

                SqlCommand cmdLoan = new SqlCommand(qLoan, con);
                cmdLoan.Parameters.AddWithValue("@acc", txtAccountNo.Text);
                cmdLoan.Parameters.AddWithValue("@cat", ddlCategory.SelectedValue);
                cmdLoan.Parameters.AddWithValue("@type", ddlType.SelectedValue);
                cmdLoan.Parameters.AddWithValue("@date", txtDate.Text);
                cmdLoan.Parameters.AddWithValue("@amt", txtAmount.Text);
                cmdLoan.Parameters.AddWithValue("@addr", txtAddress.Text);
                cmdLoan.Parameters.AddWithValue("@rem", txtRemarks.Text);
                cmdLoan.Parameters.AddWithValue("@no", txtLoanNo.Text);

                int loanRows = cmdLoan.ExecuteNonQuery();

                // 2️⃣ Update Account table for holder name
                string qAccount = @"UPDATE Account SET ActHolderName=@name WHERE SavingActNo=@acc";
                SqlCommand cmdAcc = new SqlCommand(qAccount, con);
                cmdAcc.Parameters.AddWithValue("@name", txtHolderName.Text);
                cmdAcc.Parameters.AddWithValue("@acc", txtAccountNo.Text);

                int accRows = cmdAcc.ExecuteNonQuery();

                if (loanRows > 0 && accRows > 0)
                    Response.Write("<script>alert('Changes Updated Successfully')</script>");
                else
                    Response.Write("<script>alert('Update Failed: Check LoanNo or AccountNo')</script>");
            }
        }

        protected void txtAccountNo_TextChanged(object sender, EventArgs e)
        {
            if (!string.IsNullOrEmpty(txtAccountNo.Text))
            {
                txtHolderName.Text = GetHolderName(txtAccountNo.Text);
            }
            else
            {
                txtHolderName.Text = "";
            }
        }
        private string GetHolderName(string accNo)
        {
            string name = "";

            using (SqlConnection con = new SqlConnection(cs))
            {
                string q = "SELECT ActHolderName FROM Account WHERE SavingActNo=@acc";
                SqlCommand cmd = new SqlCommand(q, con);
                cmd.Parameters.AddWithValue("@acc", accNo);

                con.Open();
                object result = cmd.ExecuteScalar();

                if (result != null)
                    name = result.ToString();
            }

            return name;
        }
    }
}