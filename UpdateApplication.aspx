<%@ Page Title="Home" Language="C#" MasterPageFile="~/main.Master" AutoEventWireup="true" CodeBehind="UpdateApplication.aspx.cs" Inherits="LoanApp.UpdateApplication" %>

<asp:Content ID="ContentHead" ContentPlaceHolderID="head" runat="server">
    <title>Home - HDFC Loans</title>
</asp:Content>

<asp:Content ID="ContentMain" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <h2>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Update Lone Application.</h2>
    <asp:Label ID="Label9" runat="server" Text="Loan No.:"></asp:Label>
&nbsp;
<asp:TextBox ID="txtLoanNo" runat="server"></asp:TextBox>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
<asp:Button ID="Button4" runat="server" Text="Get Loan Details" OnClick="Button4_Click" />
<br />
<br />
    <asp:Label ID="Label1" runat="server" Text="Saving Account No. :"></asp:Label>
<asp:TextBox ID="txtAccountNo" runat="server" OnTextChanged="txtAccountNo_TextChanged"></asp:TextBox>
<br />
<br />
<asp:Label ID="Label2" runat="server" Text="Account Holder Name:"></asp:Label>
<asp:TextBox ID="txtHolderName" runat="server"></asp:TextBox><br />
<br />
<asp:Label ID="Label3" runat="server" Text="Loan Category:"></asp:Label>
<asp:DropDownList ID="ddlCategory" runat="server"></asp:DropDownList></asp:DropDownList>
<br />
<br />
<asp:Label ID="Label4" runat="server" Text="Loan Type:"></asp:Label>
<asp:DropDownList ID="ddlType" runat="server"></asp:DropDownList></asp:DropDownList>
<br />
<br />
<asp:Label ID="Label5" runat="server" Text="Loan Issue Date:"></asp:Label>
<asp:TextBox ID="txtDate" runat="server"></asp:TextBox><br />
<br />
<asp:Label ID="Label6" runat="server" Text="Loan Amount:"></asp:Label>
<asp:TextBox ID="txtAmount" runat="server"></asp:TextBox><br />
<br />
<asp:Label ID="Label7" runat="server" Text="Current Address:"></asp:Label>
<asp:TextBox ID="txtAddress" runat="server" TextMode="MultiLine"></asp:TextBox><br />
<asp:Label ID="Label8" runat="server" Text="Loan Remarks:"></asp:Label>
<asp:TextBox ID="txtRemarks" runat="server" TextMode="MultiLine"></asp:TextBox>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
<asp:Button ID="Button2" runat="server" Text="Update Application" OnClick="Button2_Click" />
<p>&nbsp;</p>

</asp:Content>