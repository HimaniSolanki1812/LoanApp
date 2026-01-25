<%@ Page Title="NewApplication" Language="C#" MasterPageFile="~/main.Master" AutoEventWireup="true" CodeBehind="NewApplication.aspx.cs" Inherits="LoanApp.NewApplication" %>

<asp:Content ID="ContentHead" ContentPlaceHolderID="head" runat="server">
    <title>Home - HDFC Loans</title>
</asp:Content>

<asp:Content ID="ContentMain" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <h2>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; New Loan Application </h2>
    <asp:Label ID="Label1" runat="server" Text="Saving Account No. :"></asp:Label>
<asp:TextBox ID="txtAccountNo" runat="server" AutoPostBack="True" OnTextChanged="txtAccountNo_TextChanged"></asp:TextBox>
<asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtAccountNo" ErrorMessage="Account no. is required" ForeColor="Red">*</asp:RequiredFieldValidator>
<br />
<br />
<asp:Label ID="Label2" runat="server" Text="Account Holder Name:"></asp:Label>
<asp:TextBox ID="txtHolderName" runat="server" ReadOnly="True"></asp:TextBox>
<asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtHolderName" ErrorMessage="Holder name is required" ForeColor="Red">*</asp:RequiredFieldValidator>
<br />
<br />
<asp:Label ID="Label3" runat="server" Text="Loan Category:"></asp:Label>
<asp:DropDownList ID="ddlLoanCategory" runat="server" Height="62px" Width="140px">
    <asp:ListItem>select</asp:ListItem>
    <asp:ListItem>Home Loan</asp:ListItem>
    <asp:ListItem>Education Loan </asp:ListItem>
    <asp:ListItem>Vehical Loan</asp:ListItem>
    <asp:ListItem>Personal Loan</asp:ListItem>
</asp:DropDownList>
<br />
<br />
<asp:Label ID="Label4" runat="server" Text="Loan Type:"></asp:Label>
<asp:DropDownList ID="ddlLoanType" runat="server" Height="60px" Width="159px">
    <asp:ListItem>select</asp:ListItem>
    <asp:ListItem>Fixed</asp:ListItem>
    <asp:ListItem>Floating</asp:ListItem>
</asp:DropDownList>
<br />
<br />
<asp:Label ID="Label5" runat="server" Text="Loan Issue Date:"></asp:Label>
<asp:TextBox ID="txtIssueDate" runat="server"></asp:TextBox>
<asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="txtIssueDate" ErrorMessage="Issue date is required " ForeColor="Red">*</asp:RequiredFieldValidator>
<br />
<br />
<asp:Label ID="Label6" runat="server" Text="Loan Amount:"></asp:Label>
<asp:TextBox ID="txtLoanAmount" runat="server"></asp:TextBox>
<asp:RangeValidator ID="RangeValidator1" runat="server" ControlToValidate="txtLoanAmount" ErrorMessage=" amount is required" ForeColor="Red" MaximumValue="20000" MinimumValue="5000" SetFocusOnError="True" Type="Integer">*</asp:RangeValidator>
<br />
<br />
<asp:Label ID="Label7" runat="server" Text="Current Address:"></asp:Label>
<textarea id="txtAddress" runat="server" cols="20" name="S1" rows="2"></textarea><asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Address is required" ForeColor="Red" ControlToValidate="txtAddress">*</asp:RequiredFieldValidator>
<br />
<br />
<asp:Label ID="Label8" runat="server" Text="Loan Remarks:"></asp:Label>
<textarea id="txtRemarks" runat="server" cols="20" name="S2" rows="2"></textarea><asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ErrorMessage="Remarks is required" ForeColor="Red" ControlToValidate="txtRemarks">*</asp:RequiredFieldValidator>
<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
<asp:Button ID="Button2" runat="server" Text="Submit Application " OnClick="Button2_Click1" />

&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
        <asp:Label ID="lblMessage" runat="server" Text="Label"></asp:Label>

</asp:Content>