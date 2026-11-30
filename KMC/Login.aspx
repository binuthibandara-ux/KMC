<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="kmc.Login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>KMC Portal - Login & Sign Up</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet" />
</head>
<body class="bg-light text-dark min-vh-100 d-flex align-items-center justify-content-center py-5">
    <form id="form1" runat="server" class="w-100" style="max-width: 480px;">
        <div class="card border-0 shadow-lg rounded-4 p-4 p-md-5 bg-white mx-3">
            <div class="text-center mb-4">
                <a href="Default.aspx" class="text-decoration-none">
                    <h3 class="fw-bold text-dark"><i class="fa-solid fa-landmark text-primary me-2"></i>KMC City Events</h3>
                </a>
                <p class="text-muted small mb-0">Role-Based Authentication Portal</p>
            </div>

            <asp:Label ID="lblMessage" runat="server" CssClass="alert d-block text-center fw-bold small" Visible="false"></asp:Label>

            <ul class="nav nav-pills nav-justified mb-4" id="pills-tab" role="tablist">
                <li class="nav-item" role="presentation">
                    <button class="nav-link active fw-bold" id="pills-login-tab" data-bs-toggle="pill" data-bs-target="#pills-login" type="button"><i class="fa-solid fa-lock me-1"></i> Sign In</button>
                </li>
                <li class="nav-item" role="presentation">
                    <button class="nav-link fw-bold" id="pills-register-tab" data-bs-toggle="pill" data-bs-target="#pills-register" type="button"><i class="fa-solid fa-user-plus me-1"></i> Create Account</button>
                </li>
            </ul>

            <div class="tab-content" id="pills-tabContent">
                <div class="tab-pane fade show active" id="pills-login" role="tabpanel">
                    <div class="mb-3">
                        <label class="form-label fw-bold small">Username</label>
                        <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" Placeholder="Enter your username"></asp:TextBox>
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-bold small">Password</label>
                        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control" Placeholder="Enter your password"></asp:TextBox>
                    </div>
                    <div class="mb-4">
                        <asp:Button ID="btnLogin" runat="server" Text="Sign In" CssClass="btn btn-primary w-100 fw-bold py-2" OnClick="btnLogin_Click" />
                    </div>
                </div>

                <div class="tab-pane fade" id="pills-register" role="tabpanel">
                    <div class="mb-2">
                        <label class="form-label fw-bold small">Username</label>
                        <asp:TextBox ID="txtRegUsername" runat="server" CssClass="form-control form-control-sm" Placeholder="Choose a username"></asp:TextBox>
                    </div>
                    <div class="mb-2">
                        <label class="form-label fw-bold small">Password</label>
                        <asp:TextBox ID="txtRegPassword" runat="server" TextMode="Password" CssClass="form-control form-control-sm" Placeholder="Choose a password"></asp:TextBox>
                    </div>
                    <div class="mb-2">
                        <label class="form-label fw-bold small">Full Name</label>
                        <asp:TextBox ID="txtRegFullName" runat="server" CssClass="form-control form-control-sm" Placeholder="Enter your full name"></asp:TextBox>
                    </div>
                    <div class="mb-2">
                        <label class="form-label fw-bold small">Email Address</label>
                        <asp:TextBox ID="txtRegEmail" runat="server" TextMode="Email" CssClass="form-control form-control-sm" Placeholder="Enter email address"></asp:TextBox>
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-bold small">Account Role</label>
                        <asp:DropDownList ID="ddlRegRole" runat="server" CssClass="form-select form-select-sm">
                            <asp:ListItem Text="Registered User (Resident)" Value="RegisteredUser"></asp:ListItem>
                            <asp:ListItem Text="Event Organizer" Value="Organizer"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <asp:Button ID="btnRegister" runat="server" Text="Create Account" CssClass="btn btn-success w-100 fw-bold py-2" OnClick="btnRegister_Click" />
                </div>
            </div>

            <div class="text-center mt-4">
                <a href="Default.aspx" class="text-decoration-none small text-secondary"><i class="fa-solid fa-arrow-left me-1"></i> Continue as Guest / Back to Portal</a>
            </div>
        </div>
    </form>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
