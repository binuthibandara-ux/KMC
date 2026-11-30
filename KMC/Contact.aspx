<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="kmc.Contact" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Contact Us - Kandy Municipal Council City Events</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet" />
</head>
<body class="bg-light text-dark">
    <form id="form1" runat="server">
        <nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow-sm py-3">
            <div class="container">
                <a class="navbar-brand d-flex align-items-center fw-bold fs-4" href="Default.aspx">
                    <i class="fa-solid fa-landmark me-2 text-warning"></i> KMC City Events Portal
                </a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="navbarNav">
                    <ul class="navbar-nav ms-auto align-items-center">
                        <li class="nav-item me-2">
                            <a class="nav-link text-white" href="Default.aspx"><i class="fa-solid fa-house me-1"></i> Home</a>
                        </li>
                        <li class="nav-item me-2">
                            <a class="nav-link text-white" href="About.aspx"><i class="fa-solid fa-circle-info me-1"></i> About Us</a>
                        </li>
                        <li class="nav-item me-3">
                            <a class="nav-link text-white active fw-bold" href="Contact.aspx"><i class="fa-solid fa-envelope me-1"></i> Contact Us</a>
                        </li>
                        <asp:Panel ID="pnlGuestNav" runat="server" RenderMode="UnorderedList" CssClass="d-flex align-items-center mb-0 ps-0">
                            <li class="nav-item me-2">
                                <a href="Login.aspx" class="btn btn-outline-light btn-sm rounded-pill px-3"><i class="fa-solid fa-lock me-1"></i> Login / Sign Up</a>
                            </li>
                        </asp:Panel>
                        <asp:Panel ID="pnlUserNav" runat="server" Visible="false" RenderMode="UnorderedList" CssClass="d-flex align-items-center mb-0 ps-0">
                            <li class="nav-item me-2">
                                <asp:HyperLink ID="hlRoleDashboard" runat="server" CssClass="btn btn-warning btn-sm rounded-pill px-3 fw-bold"></asp:HyperLink>
                            </li>
                            <li class="nav-item">
                                <a href="Default.aspx?action=logout" class="btn btn-danger btn-sm rounded-pill px-3"><i class="fa-solid fa-right-from-bracket me-1"></i> Logout</a>
                            </li>
                        </asp:Panel>
                    </ul>
                </div>
            </div>
        </nav>

        <div class="bg-primary text-white text-center py-5 shadow-sm mb-4">
            <div class="container">
                <h1 class="display-5 fw-bold mb-2">Get in Touch with KMC</h1>
                <p class="lead mx-auto opacity-90">Have questions about city events, organizer approvals, or ticket bookings? We are here to help.</p>
            </div>
        </div>

        <div class="container my-5">
            <div class="row g-4">
                <div class="col-md-5">
                    <div class="card shadow-sm border-0 border-start border-primary border-4 p-4 h-100 rounded-3">
                        <h4 class="fw-bold text-primary mb-4"><i class="fa-solid fa-building-columns me-2"></i>Municipal Headquarters</h4>
                        
                        <div class="d-flex align-items-start mb-4">
                            <div class="bg-primary text-white rounded-circle p-3 me-3">
                                <i class="fa-solid fa-location-dot fs-5"></i>
                            </div>
                            <div>
                                <h6 class="fw-bold mb-1">Official Address</h6>
                                <p class="text-secondary small mb-0">Town Hall, Kandy 20000, Central Province, Sri Lanka.</p>
                            </div>
                        </div>

                        <div class="d-flex align-items-start mb-4">
                            <div class="bg-primary text-white rounded-circle p-3 me-3">
                                <i class="fa-solid fa-phone fs-5"></i>
                            </div>
                            <div>
                                <h6 class="fw-bold mb-1">General Inquiries</h6>
                                <p class="text-secondary small mb-0">+94 (0)81 222 2223 / +94 (0)81 223 4220</p>
                            </div>
                        </div>

                        <div class="d-flex align-items-start mb-4">
                            <div class="bg-primary text-white rounded-circle p-3 me-3">
                                <i class="fa-solid fa-envelope fs-5"></i>
                            </div>
                            <div>
                                <h6 class="fw-bold mb-1">Email Address</h6>
                                <p class="text-secondary small mb-0">info@kandy.gov.lk / events@kandy.gov.lk</p>
                            </div>
                        </div>

                        <div class="d-flex align-items-start">
                            <div class="bg-primary text-white rounded-circle p-3 me-3">
                                <i class="fa-solid fa-clock fs-5"></i>
                            </div>
                            <div>
                                <h6 class="fw-bold mb-1">Office Operating Hours</h6>
                                <p class="text-secondary small mb-0">Monday – Friday: 8:30 AM – 4:15 PM<br />Weekends & Public Holidays: Closed</p>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-md-7">
                    <div class="card shadow-sm border-0 p-4 rounded-3">
                        <h4 class="fw-bold text-dark mb-3"><i class="fa-solid fa-paper-plane text-primary me-2"></i>Send Us a Message</h4>
                        <p class="text-muted small mb-4">Fill out the inquiry form below and our events management team will respond within 24 hours.</p>

                        <asp:Label ID="lblMessage" runat="server" CssClass="alert d-block text-center fw-bold mb-3" Visible="false"></asp:Label>

                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="form-label fw-bold">Your Full Name</label>
                                <asp:TextBox ID="txtName" runat="server" CssClass="form-control" Placeholder="e.g. Kasun Perera"></asp:TextBox>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-bold">Email Address</label>
                                <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" CssClass="form-control" Placeholder="e.g. kasun@gmail.com"></asp:TextBox>
                            </div>
                            <div class="col-md-12">
                                <label class="form-label fw-bold">Inquiry Subject</label>
                                <asp:TextBox ID="txtSubject" runat="server" CssClass="form-control" Placeholder="e.g. Organizer Registration / Event Ticket Inquiry"></asp:TextBox>
                            </div>
                            <div class="col-md-12">
                                <label class="form-label fw-bold">Message Details</label>
                                <asp:TextBox ID="txtBody" runat="server" TextMode="MultiLine" Rows="4" CssClass="form-control" Placeholder="Type your question or feedback here..."></asp:TextBox>
                            </div>
                            <div class="col-md-12 mt-4">
                                <asp:Button ID="btnSendMessage" runat="server" Text="Send Message" CssClass="btn btn-primary fw-bold px-4 py-2" OnClick="btnSendMessage_Click" CausesValidation="false" />
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <footer class="bg-dark text-white text-center py-4 mt-5">
            <div class="container">
                <p class="mb-0 text-muted small">&copy; 2026 Kandy Municipal Council (KMC). All Rights Reserved.</p>
            </div>
        </footer>
    </form>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
