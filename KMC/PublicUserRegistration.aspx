<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PublicUserRegistration.aspx.cs" Inherits="KMC.PublicUserRegistration" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Public User - Registration</title>
    <link rel="stylesheet" href="css/registration.css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="register-container">
          <h2>Event Registration</h2>
            <asp:HiddenField ID="hfEventID" runat="server" />
            <asp:Label ID="Label1" runat="server" Text="Full Name"></asp:Label>
            <asp:TextBox ID="txtFullName" runat="server" CssClass="input-box"></asp:TextBox>

            <asp:Label ID="Label2" runat="server" Text="Email"></asp:Label>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="input-box"></asp:TextBox>

            <asp:Label ID="Label3" runat="server" Text="Phone"></asp:Label>
            <asp:TextBox ID="txtPhone" runat="server" CssClass="input-box"></asp:TextBox>

            <asp:Button ID="Button1" runat="server" Text="Register" CssClass="btn-register" OnClick="btnRegister_Click"/>

            <asp:Label ID="lblMsg" runat="server" ForeColor="Green"></asp:Label>

        </div>
    </form>
</body>
</html>
