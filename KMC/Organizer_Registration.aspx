<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Organizer_Registration.aspx.cs" Inherits="KMC.Organizer_Registration" %>


<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Add Organizer</title>

    <!-- CSS -->
    <link rel="stylesheet" href="css/organizer_registration.css" />

    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
</head>

<body>

<div class="register-container">
    <form id="form1" runat="server" class="form-box">

        <h2>Add Organizer</h2>
        <p class="subtitle">Create a new organizer account</p>

        <!-- Full Name -->
        <div class="form-group">
            <label>Full Name</label>
            <asp:TextBox ID="txtName" runat="server" CssClass="input"></asp:TextBox>
        </div>

        <!-- Organization Name -->
        <div class="form-group">
            <label>Organization Name</label>
            <asp:TextBox ID="txtOrgName" runat="server" CssClass="input"></asp:TextBox>
        </div>

        <!-- Email -->
        <div class="form-group">
            <label>Email</label>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="input"></asp:TextBox>
        </div>

        <!-- Phone -->
        <div class="form-group">
            <label>Phone</label>
            <asp:TextBox ID="txtPhone" runat="server" CssClass="input"></asp:TextBox>
        </div>

        <!-- Username -->
        <div class="form-group">
            <label>Username</label>
            <asp:TextBox ID="txtUsername" runat="server" CssClass="input"></asp:TextBox>
        </div>

        <!-- Password -->
        <div class="form-group password-box">
            <label>Password</label>
            <asp:TextBox ID="txtPassword" runat="server"
                TextMode="Password" CssClass="input"></asp:TextBox>

            <span class="eye-icon" onclick="togglePassword('<%= txtPassword.ClientID %>', 'icon1')">
                <i id="icon1" class="fas fa-eye"></i>
            </span>
        </div>

        <!-- Submit Button -->
        <asp:Button ID="btnRegister" runat="server"
            Text="Create Organizer"
            CssClass="btn-register"
            OnClick="btnRegister_Click" />

        <!-- Message -->
        <asp:Label ID="lblMsg" runat="server" CssClass="message"></asp:Label>

    </form>
</div>

<!-- JS -->
<script src="js/organizer_registration.js"></script>

</body>
</html>