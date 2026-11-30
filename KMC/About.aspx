<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="kmc.About" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>About Us - Kandy Municipal Council City Events</title>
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
                            <a class="nav-link text-white active fw-bold" href="About.aspx"><i class="fa-solid fa-circle-info me-1"></i> About Us</a>
                        </li>
                        <li class="nav-item me-3">
                            <a class="nav-link text-white" href="Contact.aspx"><i class="fa-solid fa-envelope me-1"></i> Contact Us</a>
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
                <h1 class="display-5 fw-bold mb-2">About KMC City Events Platform</h1>
                <p class="lead mx-auto opacity-90">Empowering the historic city of Kandy with seamless event discovery, ticket bookings, and civic engagement.</p>
            </div>
        </div>

        <div class="container my-5">
            <div class="row g-4 mb-5">
                <div class="col-md-6">
                    <div class="card shadow-sm border-0 border-start border-primary border-4 p-4 h-100 rounded-3">
                        <div class="d-flex align-items-center mb-3">
                            <div class="bg-primary text-white rounded-circle p-3 me-3">
                                <i class="fa-solid fa-landmark fs-3"></i>
                            </div>
                            <h4 class="fw-bold mb-0 text-primary">Municipal Mission</h4>
                        </div>
                        <p class="text-secondary">The Kandy Municipal Council (KMC) is committed to promoting cultural heritage, community sports, art exhibitions, and civic festivals. This platform serves as a unified digital bridge connecting residents, organizers, and city administrators.</p>
                    </div>
                </div>

                <div class="col-md-6">
                    <div class="card shadow-sm border-0 border-start border-success border-4 p-4 h-100 rounded-3">
                        <div class="d-flex align-items-center mb-3">
                            <div class="bg-success text-white rounded-circle p-3 me-3">
                                <i class="fa-solid fa-network-wired fs-3"></i>
                            </div>
                            <h4 class="fw-bold mb-0 text-success">Service-Oriented Architecture</h4>
                        </div>
                        <p class="text-secondary">Built on robust Service-Oriented Computing principles, the system exposes central SOAP Web Services (<code>EMS.asmx</code>) and 4-tier Role-Based Access Control (Admin, Event Organizer, Registered Resident User, and Guest Visitors).</p>
                    </div>
                </div>
            </div>

            <h3 class="fw-bold mb-4 text-center text-dark"><i class="fa-solid fa-gem text-warning me-2"></i>Platform Core Features</h3>
            <div class="row g-4">
                <div class="col-md-3">
                    <div class="card text-center p-3 border-0 shadow-sm rounded-3 h-100">
                        <i class="fa-solid fa-user-shield text-danger fs-1 my-3"></i>
                        <h5 class="fw-bold">Admin Governance</h5>
                        <p class="small text-muted">Strict event approval workflow ensuring all public listings adhere to municipal quality and safety guidelines.</p>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card text-center p-3 border-0 shadow-sm rounded-3 h-100">
                        <i class="fa-solid fa-building text-primary fs-1 my-3"></i>
                        <h5 class="fw-bold">Organizer Hub</h5>
                        <p class="small text-muted">Dedicated workspace for event creation, live attendee roster management, and capacity analytics.</p>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card text-center p-3 border-0 shadow-sm rounded-3 h-100">
                        <i class="fa-solid fa-ticket text-success fs-1 my-3"></i>
                        <h5 class="fw-bold">Resident Ticket Passes</h5>
                        <p class="small text-muted">One-click event registration, ticket pass management, and real-time seat availability tracking.</p>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card text-center p-3 border-0 shadow-sm rounded-3 h-100">
                        <i class="fa-solid fa-lock text-warning fs-1 my-3"></i>
                        <h5 class="fw-bold">Secure Access</h5>
                        <p class="small text-muted">Cookie and session destruction protocols protecting resident data and administrative privileges.</p>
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
