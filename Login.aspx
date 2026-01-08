<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="LoanApp.Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        #form1 {
            margin-left: 160px;
        }
        .auto-style1 {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server" class="auto-style1">
        <strong>User Login</strong><p>
            &nbsp;</p>
        <p>
            Email:<asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>
        </p>
        <p>
            Password:<asp:TextBox ID="txtPassword" runat="server" TextMode="Password"></asp:TextBox><asp:Label ID="lblError" runat="server" ForeColor="Red"></asp:Label>
        </p>
        <p>
            &nbsp;</p>
        <p>
&nbsp;<asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Sign in" />
        </p>
    </form>
</body>
</html>
