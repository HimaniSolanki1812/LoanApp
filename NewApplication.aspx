<%@ Page Title="NewApplication" Language="C#" MasterPageFile="~/main.Master" AutoEventWireup="true" CodeBehind="NewApplication.aspx.cs" Inherits="LoanApp.NewApplication" %>

<asp:Content ID="ContentHead" ContentPlaceHolderID="head" runat="server">
    <title>Home - HDFC Loans</title>
</asp:Content>

<asp:Content ID="ContentMain" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <h2>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; New Loan Application </h2>
    <asp:Label ID="Label1" runat="server" Text="Saving Account No. :"></asp:Label>
<asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
<asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="TextBox1" ErrorMessage="Account no. is required" ForeColor="Red">*</asp:RequiredFieldValidator>
<br />
<br />
<asp:Label ID="Label2" runat="server" Text="Account Holder Name:"></asp:Label>
<asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
<asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="TextBox2" ErrorMessage="Holder name is required" ForeColor="Red">*</asp:RequiredFieldValidator>
<br />
<br />
<asp:Label ID="Label3" runat="server" Text="Loan Category:"></asp:Label>
<asp:DropDownList ID="DropDownList1" runat="server" Height="62px" Width="140px">
</asp:DropDownList>
<br />
<br />
<asp:Label ID="Label4" runat="server" Text="Loan Type:"></asp:Label>
<asp:DropDownList ID="DropDownList2" runat="server" Height="60px" Width="159px">
</asp:DropDownList>
<br />
<br />
<asp:Label ID="Label5" runat="server" Text="Loan Issue Date:"></asp:Label>
<asp:TextBox ID="TextBox4" runat="server"></asp:TextBox>
<asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="TextBox4" ErrorMessage="Issue date is required " ForeColor="Red">*</asp:RequiredFieldValidator>
<br />
<br />
<asp:Label ID="Label6" runat="server" Text="Loan Amount:"></asp:Label>
<asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
<asp:RangeValidator ID="RangeValidator1" runat="server" ControlToValidate="TextBox3" ErrorMessage=" amount is required" ForeColor="Red" MaximumValue="20000" MinimumValue="5000" SetFocusOnError="True" Type="Integer">*</asp:RangeValidator>
<br />
<br />
<asp:Label ID="Label7" runat="server" Text="Current Address:"></asp:Label>
<textarea id="TextArea1" cols="20" name="S1" rows="2"></textarea><asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Address i srequired" ForeColor="Red" ControlToValidate="DropDownList1">*</asp:RequiredFieldValidator>
<br />
<br />
<asp:Label ID="Label8" runat="server" Text="Loan Remarks:"></asp:Label>
<textarea id="TextArea2" cols="20" name="S2" rows="2"></textarea><asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ErrorMessage="Remarks is required" ForeColor="Red" ControlToValidate="DropDownList2">*</asp:RequiredFieldValidator>
<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
<asp:Button ID="Button2" runat="server" Text="Submit Application " />

</asp:Content>