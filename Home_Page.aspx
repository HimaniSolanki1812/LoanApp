<%@ Page Title="Home" Language="C#" MasterPageFile="~/main.Master" AutoEventWireup="true" CodeBehind="Home_Page.aspx.cs" Inherits="LoanApp.Home_Page" %>

<asp:Content ID="ContentHead" ContentPlaceHolderID="head" runat="server">
    <title>Home - HDFC Loans</title>
</asp:Content>

<asp:Content ID="ContentMain" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <h2>Home Page</h2>
    <asp:Label ID="lblWelcome" runat="server" Text="Welcome to the place to fullfill your dreams for the family and social needs."></asp:Label>
</asp:Content>