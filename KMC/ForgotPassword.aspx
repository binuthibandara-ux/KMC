<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ForgotPassword.aspx.cs" Inherits="KMC.ForgotPassword" %>




<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Forgot Password</title>

  
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">

 
    <link rel="stylesheet" href="css/forgotpassword.css">
</head>

<body>
    <form id="form1" runat="server">
        <main class="login-main">

            <div class="login-container">
                <h2>Forgot Password</h2>

               
                <div class="form-group">
                    <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" Placeholder="Enter Username"></asp:TextBox>
                </div>

               
                <div class="form-group">
                    <asp:TextBox ID="txtNewPassword" runat="server" TextMode="Password"
                        CssClass="form-control" Placeholder="New Password"></asp:TextBox>
                </div>

                
                <div class="form-group password-group">
                    <div class="password-wrapper">
                        <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password"
                            CssClass="form-control" Placeholder="Confirm Password"></asp:TextBox>

                        <span id="toggleConfirmPassword" class="show-hide">
                            <i class="fas fa-eye" id="toggleConfirmIcon"></i>
                        </span>
                    </div>
                </div>

                
                <div class="form-group">
                    <asp:Button ID="btnReset" runat="server" Text="Reset Password"
                        CssClass="login-btn" OnClick="btnReset_Click" />
                </div>

               
                <asp:Label ID="lblMsg" runat="server" ForeColor="Red"></asp:Label>

               
                <div class="register-link">
                    <a href="Login.aspx">Back to Login</a>
                </div>

            </div>

            <footer class="minimal-footer">
                <p>© 2026 KMC Event System</p>
            </footer>

        </main>
    </form>

 
    <script src="js/forgotpassword.js"></script>
</body>
</html>
