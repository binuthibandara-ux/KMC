<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminDashboard.aspx.cs" Inherits="kmc.AdminDashboard" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>KMC Portal - Admin Control Center</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet" />
</head>
<body class="bg-light text-dark">
    <form id="form1" runat="server">
        <nav class="navbar navbar-expand-lg navbar-dark bg-danger shadow-sm py-3">
            <div class="container">
                <a class="navbar-brand fw-bold fs-4 d-flex align-items-center" href="Default.aspx">
                    <i class="fa-solid fa-user-shield me-2"></i> KMC Admin Control Center
                </a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#adminNavbar">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="adminNavbar">
                    <ul class="navbar-nav me-auto mb-2 mb-lg-0 ms-3">
                        <li class="nav-item me-2">
                            <a class="nav-link text-white" href="Default.aspx"><i class="fa-solid fa-house me-1"></i> Home</a>
                        </li>
                        <li class="nav-item me-2">
                            <a class="nav-link text-white" href="About.aspx"><i class="fa-solid fa-circle-info me-1"></i> About Us</a>
                        </li>
                        <li class="nav-item me-2">
                            <a class="nav-link text-white" href="Contact.aspx"><i class="fa-solid fa-envelope me-1"></i> Contact Us</a>
                        </li>
                    </ul>
                    <div class="d-flex align-items-center ms-auto">
                        <asp:Label ID="lblAdminName" runat="server" CssClass="text-white fw-bold me-3"></asp:Label>
                        <a href="Default.aspx?action=logout" class="btn btn-dark btn-sm rounded-pill px-3"><i class="fa-solid fa-right-from-bracket me-1"></i> Logout</a>
                    </div>
                </div>
            </div>
        </nav>

        <div class="container my-4">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <div>
                    <h3 class="fw-bold text-danger mb-1"><i class="fa-solid fa-sliders me-2"></i>System Administration & Approvals</h3>
                    <p class="text-muted mb-0">Manage User Accounts, Review Event Submissions, View Contact Inquiries, and Track City Revenue.</p>
                </div>
                <button type="button" class="btn btn-danger fw-bold px-4" onclick="showCreateModal()">
                    <i class="fa-solid fa-plus me-1"></i> Create Admin Event
                </button>
            </div>

            <div class="row g-3 mb-4">
                <div class="col-md-3">
                    <div class="card shadow-sm border-0 border-start border-danger border-4 p-3 rounded-3">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <small class="text-muted fw-bold uppercase">Pending Approvals</small>
                                <h2 class="fw-bold text-danger mb-0"><asp:Label ID="lblPendingCount" runat="server" Text="0"></asp:Label></h2>
                            </div>
                            <i class="fa-solid fa-hourglass-half fs-1 text-danger opacity-50"></i>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card shadow-sm border-0 border-start border-primary border-4 p-3 rounded-3">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <small class="text-muted fw-bold uppercase">Total Events</small>
                                <h2 class="fw-bold text-primary mb-0"><asp:Label ID="lblTotalEventsCount" runat="server" Text="0"></asp:Label></h2>
                            </div>
                            <i class="fa-solid fa-calendar-check fs-1 text-primary opacity-50"></i>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card shadow-sm border-0 border-start border-success border-4 p-3 rounded-3">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <small class="text-muted fw-bold uppercase">Registered Users</small>
                                <h2 class="fw-bold text-success mb-0"><asp:Label ID="lblUsersCount" runat="server" Text="0"></asp:Label></h2>
                            </div>
                            <i class="fa-solid fa-users fs-1 text-success opacity-50"></i>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card shadow-sm border-0 border-start border-info border-4 p-3 rounded-3">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <small class="text-muted fw-bold uppercase">Unread Inquiries</small>
                                <h2 class="fw-bold text-info mb-0"><asp:Label ID="lblUnreadMessagesCount" runat="server" Text="0"></asp:Label></h2>
                            </div>
                            <i class="fa-solid fa-comments fs-1 text-info opacity-50"></i>
                        </div>
                    </div>
                </div>
            </div>

            <asp:Label ID="lblMessage" runat="server" CssClass="alert d-block text-center fw-bold" Visible="false"></asp:Label>

            <ul class="nav nav-tabs nav-fill mb-4 fw-bold" id="adminTabs" role="tablist">
                <li class="nav-item" role="presentation">
                    <button class="nav-link active text-danger" id="pending-tab" data-bs-toggle="tab" data-bs-target="#pending-panel" type="button">
                        <i class="fa-solid fa-circle-exclamation me-1"></i> Pending Event Approvals
                    </button>
                </li>
                <li class="nav-item" role="presentation">
                    <button class="nav-link text-primary" id="events-tab" data-bs-toggle="tab" data-bs-target="#events-panel" type="button">
                        <i class="fa-solid fa-calendar-days me-1"></i> All System Events
                    </button>
                </li>
                <li class="nav-item" role="presentation">
                    <button class="nav-link text-success" id="users-tab" data-bs-toggle="tab" data-bs-target="#users-panel" type="button">
                        <i class="fa-solid fa-users-gear me-1"></i> User Accounts & Roles
                    </button>
                </li>
                <li class="nav-item" role="presentation">
                    <button class="nav-link text-info" id="messages-tab" data-bs-toggle="tab" data-bs-target="#messages-panel" type="button">
                        <i class="fa-solid fa-envelope me-1"></i> Contact Inquiries
                    </button>
                </li>
                <li class="nav-item" role="presentation">
                    <button class="nav-link text-warning" id="revenue-tab" data-bs-toggle="tab" data-bs-target="#revenue-panel" type="button">
                        <i class="fa-solid fa-chart-line me-1"></i> Revenue & Financials
                    </button>
                </li>
            </ul>

            <div class="tab-content" id="adminTabsContent">
                <div class="tab-pane fade show active" id="pending-panel" role="tabpanel">
                    <div class="card p-4 shadow-sm border-0 rounded-4 mb-4">
                        <h5 class="fw-bold mb-3 text-danger"><i class="fa-solid fa-clock me-2"></i>Events Awaiting Admin Approval</h5>
                        <div class="table-responsive">
                            <table class="table table-hover align-middle">
                                <thead class="table-danger">
                                    <tr>
                                        <th>ID</th>
                                        <th>Title</th>
                                        <th>Type</th>
                                        <th>Event Date</th>
                                        <th>Location</th>
                                        <th>Ticket Price</th>
                                        <th>Capacity</th>
                                        <th>Organizer</th>
                                        <th>Actions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <asp:Repeater ID="rptPendingEvents" runat="server" OnItemDataBound="rptPendingEvents_ItemDataBound">
                                        <ItemTemplate>
                                            <tr>
                                                <td>#<asp:Literal ID="litId" runat="server" Text="1" /></td>
                                                <td class="fw-bold"><asp:Literal ID="litTitle" runat="server" Text="Kandy Heritage Art & Crafts Fair" /></td>
                                                <td><span class="badge bg-warning text-dark"><asp:Literal ID="litType" runat="server" Text="Exhibition" /></span></td>
                                                <td><asp:Literal ID="litDate" runat="server" Text="2026-09-15 10:00" /></td>
                                                <td><asp:Literal ID="litLocation" runat="server" Text="Kandy City Center" /></td>
                                                <td class="fw-bold text-success"><asp:Literal ID="litPrice" runat="server" /></td>
                                                <td><asp:Literal ID="litCapacity" runat="server" Text="300" /></td>
                                                <td><asp:Literal ID="litOrganizer" runat="server" Text="Kandy Cultural Board" /></td>
                                                <td>
                                                    <asp:HyperLink ID="hlApprove" runat="server" CssClass="btn btn-success btn-sm me-1 fw-bold">
                                                        <i class="fa-solid fa-check"></i> Approve
                                                    </asp:HyperLink>
                                                    <asp:HyperLink ID="hlReject" runat="server" CssClass="btn btn-outline-danger btn-sm">
                                                        <i class="fa-solid fa-xmark"></i> Reject
                                                    </asp:HyperLink>
                                                </td>
                                            </tr>
                                        </ItemTemplate>
                                    </asp:Repeater>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>

                <div class="tab-pane fade" id="events-panel" role="tabpanel">
                    <div class="card p-4 shadow-sm border-0 rounded-4 mb-4">
                        <h5 class="fw-bold mb-3 text-primary"><i class="fa-solid fa-calendar-days me-2"></i>All KMC Events Master List</h5>
                        <div class="table-responsive">
                            <table class="table table-hover align-middle">
                                <thead class="table-dark">
                                    <tr>
                                        <th>ID</th>
                                        <th>Title</th>
                                        <th>Type</th>
                                        <th>Event Date</th>
                                        <th>Location</th>
                                        <th>Ticket Price</th>
                                        <th>Status</th>
                                        <th>Organizer</th>
                                        <th>Actions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <asp:Repeater ID="rptAdminEvents" runat="server" OnItemDataBound="rptAdminEvents_ItemDataBound">
                                        <ItemTemplate>
                                            <tr>
                                                <td>#<asp:Literal ID="litId" runat="server" Text="1" /></td>
                                                <td class="fw-bold"><asp:Literal ID="litTitle" runat="server" Text="Esala Perahera Procession" /></td>
                                                <td><span class="badge bg-danger"><asp:Literal ID="litType" runat="server" Text="Cultural" /></span></td>
                                                <td><asp:Literal ID="litDate" runat="server" Text="2026-08-18 18:00" /></td>
                                                <td><asp:Literal ID="litLocation" runat="server" Text="Kandy Lake Round" /></td>
                                                <td class="fw-bold text-success"><asp:Literal ID="litPrice" runat="server" /></td>
                                                <td><asp:Literal ID="litStatus" runat="server" Text="Active" /></td>
                                                <td><asp:Literal ID="litOrganizer" runat="server" Text="Kandy Cultural Board" /></td>
                                                <td>
                                                    <asp:HyperLink ID="hlEdit" runat="server" CssClass="btn btn-outline-primary btn-sm me-1">
                                                        <i class="fa-solid fa-pen-to-square"></i> Edit
                                                    </asp:HyperLink>
                                                    <asp:HyperLink ID="hlDelete" runat="server" CssClass="btn btn-outline-danger btn-sm me-1">
                                                        <i class="fa-solid fa-trash"></i> Delete
                                                    </asp:HyperLink>
                                                </td>
                                            </tr>
                                        </ItemTemplate>
                                    </asp:Repeater>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>

                <div class="tab-pane fade" id="users-panel" role="tabpanel">
                    <div class="card p-4 shadow-sm border-0 rounded-4 mb-4">
                        <h5 class="fw-bold mb-3 text-success"><i class="fa-solid fa-users-gear me-2"></i>User Accounts & Role Management</h5>
                        <div class="table-responsive">
                            <table class="table table-hover align-middle">
                                <thead class="table-success">
                                    <tr>
                                        <th>User ID</th>
                                        <th>Username</th>
                                        <th>Full Name</th>
                                        <th>Email</th>
                                        <th>Role</th>
                                        <th>Created Date</th>
                                        <th>Action</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <asp:Repeater ID="rptUsers" runat="server" OnItemDataBound="rptUsers_ItemDataBound">
                                        <ItemTemplate>
                                            <tr>
                                                <td>#<asp:Literal ID="litUserId" runat="server" Text="1" /></td>
                                                <td class="fw-bold"><asp:Literal ID="litUsername" runat="server" Text="organizer1" /></td>
                                                <td><asp:Literal ID="litFullName" runat="server" Text="Kandy Cultural Board" /></td>
                                                <td><asp:Literal ID="litEmail" runat="server" Text="cultural@kandy.gov.lk" /></td>
                                                <td><span class="badge bg-primary"><asp:Literal ID="litRole" runat="server" Text="Organizer" /></span></td>
                                                <td><asp:Literal ID="litCreated" runat="server" Text="2026-08-01" /></td>
                                                <td>
                                                    <asp:HyperLink ID="hlPromote" runat="server" CssClass="btn btn-sm btn-outline-primary me-1">
                                                        Promote Role
                                                    </asp:HyperLink>
                                                </td>
                                            </tr>
                                        </ItemTemplate>
                                    </asp:Repeater>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>

                <div class="tab-pane fade" id="messages-panel" role="tabpanel">
                    <div class="card p-4 shadow-sm border-0 rounded-4 mb-4">
                        <h5 class="fw-bold mb-3 text-info"><i class="fa-solid fa-comments me-2"></i>Resident & Guest Contact Messages (Saved in DB)</h5>
                        <div class="table-responsive">
                            <table class="table table-hover align-middle">
                                <thead class="table-info">
                                    <tr>
                                        <th>Msg ID</th>
                                        <th>Sender Name</th>
                                        <th>Email Address</th>
                                        <th>Subject</th>
                                        <th>Message Content</th>
                                        <th>Date Submitted</th>
                                        <th>Status</th>
                                        <th>Actions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <asp:Repeater ID="rptContactMessages" runat="server" OnItemDataBound="rptContactMessages_ItemDataBound">
                                        <ItemTemplate>
                                            <tr>
                                                <td>#<asp:Literal ID="litMsgId" runat="server" /></td>
                                                <td class="fw-bold"><asp:Literal ID="litSenderName" runat="server" /></td>
                                                <td><asp:Literal ID="litSenderEmail" runat="server" /></td>
                                                <td><asp:Literal ID="litSubject" runat="server" /></td>
                                                <td style="max-width: 250px;" class="text-truncate"><asp:Literal ID="litMessageBody" runat="server" /></td>
                                                <td><asp:Literal ID="litDate" runat="server" /></td>
                                                <td><asp:Literal ID="litStatus" runat="server" /></td>
                                                <td>
                                                    <asp:HyperLink ID="hlMarkRead" runat="server" CssClass="btn btn-sm btn-outline-success me-1 fw-bold">
                                                        <i class="fa-solid fa-check-double"></i> Mark Read
                                                    </asp:HyperLink>
                                                    <asp:HyperLink ID="hlDeleteMsg" runat="server" CssClass="btn btn-sm btn-outline-danger">
                                                        <i class="fa-solid fa-trash"></i> Delete
                                                    </asp:HyperLink>
                                                </td>
                                            </tr>
                                        </ItemTemplate>
                                    </asp:Repeater>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>

                <div class="tab-pane fade" id="revenue-panel" role="tabpanel">
                    <div class="row g-3 mb-4">
                        <div class="col-md-3">
                            <div class="card shadow-sm border-0 border-start border-warning border-4 p-3 rounded-3">
                                <small class="text-muted fw-bold uppercase">Total City Revenue</small>
                                <h3 class="fw-bold text-warning mb-0"><asp:Label ID="lblAdminTotalRevenue" runat="server" Text="Rs. 0.00"></asp:Label></h3>
                            </div>
                        </div>
                        <div class="col-md-3">
                            <div class="card shadow-sm border-0 border-start border-success border-4 p-3 rounded-3">
                                <small class="text-muted fw-bold uppercase">City Tickets Sold</small>
                                <h3 class="fw-bold text-success mb-0"><asp:Label ID="lblAdminTotalTickets" runat="server" Text="0"></asp:Label></h3>
                            </div>
                        </div>
                        <div class="col-md-3">
                            <div class="card shadow-sm border-0 border-start border-primary border-4 p-3 rounded-3">
                                <small class="text-muted fw-bold uppercase">Top Grossing Event</small>
                                <h6 class="fw-bold text-primary mb-0 text-truncate"><asp:Label ID="lblAdminTopEvent" runat="server" Text="N/A"></asp:Label></h6>
                            </div>
                        </div>
                        <div class="col-md-3">
                            <div class="card shadow-sm border-0 border-start border-info border-4 p-3 rounded-3">
                                <small class="text-muted fw-bold uppercase">Top Performing Organizer</small>
                                <h6 class="fw-bold text-info mb-0 text-truncate"><asp:Label ID="lblAdminTopOrganizer" runat="server" Text="N/A"></asp:Label></h6>
                            </div>
                        </div>
                    </div>

                    <div class="card p-4 shadow-sm border-0 rounded-4 mb-4">
                        <h5 class="fw-bold mb-3 text-warning"><i class="fa-solid fa-chart-line me-2"></i>KMC City-Wide Event Revenue & Ticket Sales Master Report</h5>
                        <div class="table-responsive">
                            <table class="table table-hover align-middle">
                                <thead class="table-warning text-dark">
                                    <tr>
                                        <th>Event ID</th>
                                        <th>Event Title</th>
                                        <th>Organizer</th>
                                        <th>Type</th>
                                        <th>Ticket Price</th>
                                        <th>Tickets Sold</th>
                                        <th>Occupancy Rate</th>
                                        <th>Gross Revenue (LKR)</th>
                                        <th>Status</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <asp:Repeater ID="rptAdminRevenue" runat="server" OnItemDataBound="rptAdminRevenue_ItemDataBound">
                                        <ItemTemplate>
                                            <tr>
                                                <td>#<asp:Literal ID="litEventId" runat="server" /></td>
                                                <td class="fw-bold"><asp:Literal ID="litTitle" runat="server" /></td>
                                                <td><asp:Literal ID="litOrganizer" runat="server" /></td>
                                                <td><asp:Literal ID="litType" runat="server" /></td>
                                                <td><asp:Literal ID="litUnitPrice" runat="server" /></td>
                                                <td><asp:Literal ID="litTicketsSold" runat="server" /></td>
                                                <td><asp:Literal ID="litOccupancy" runat="server" /></td>
                                                <td class="fw-bold text-success"><asp:Literal ID="litGrossRevenue" runat="server" /></td>
                                                <td><asp:Literal ID="litStatus" runat="server" /></td>
                                            </tr>
                                        </ItemTemplate>
                                    </asp:Repeater>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade" id="createModal" tabindex="-1">
            <div class="modal-dialog modal-lg">
                <div class="modal-content rounded-4 border-0 shadow">
                    <div class="modal-header bg-danger text-white border-0">
                        <h5 class="modal-title fw-bold"><i class="fa-solid fa-plus me-2"></i>Admin - Create New Event</h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body p-4">
                        <div class="row g-3">
                            <div class="col-md-12">
                                <label class="form-label fw-bold">Title</label>
                                <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control" Placeholder="Enter event title"></asp:TextBox>
                            </div>
                            <div class="col-md-12">
                                <label class="form-label fw-bold">Description</label>
                                <asp:TextBox ID="txtDesc" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control" Placeholder="Enter event description"></asp:TextBox>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-bold">Event Date & Time</label>
                                <asp:TextBox ID="txtDate" runat="server" TextMode="DateTimeLocal" CssClass="form-control"></asp:TextBox>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-bold">Event Type</label>
                                <asp:DropDownList ID="ddlType" runat="server" CssClass="form-select">
                                    <asp:ListItem Text="Cultural" Value="Cultural"></asp:ListItem>
                                    <asp:ListItem Text="Festival" Value="Festival"></asp:ListItem>
                                    <asp:ListItem Text="Sports" Value="Sports"></asp:ListItem>
                                    <asp:ListItem Text="Exhibition" Value="Exhibition"></asp:ListItem>
                                    <asp:ListItem Text="Community" Value="Community"></asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-bold">Location</label>
                                <asp:TextBox ID="txtLocation" runat="server" CssClass="form-control" Placeholder="Enter location"></asp:TextBox>
                            </div>
                            <div class="col-md-3">
                                <label class="form-label fw-bold">Capacity</label>
                                <asp:TextBox ID="txtCapacity" runat="server" TextMode="Number" CssClass="form-control" Placeholder="e.g. 500"></asp:TextBox>
                            </div>
                            <div class="col-md-3">
                                <label class="form-label fw-bold">Ticket Price (LKR)</label>
                                <asp:TextBox ID="txtPrice" runat="server" TextMode="Number" step="0.01" CssClass="form-control" Placeholder="e.g. 1500 (0 = Free)"></asp:TextBox>
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer border-0">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                        <asp:Button ID="btnSaveEvent" runat="server" Text="Create Event" CssClass="btn btn-danger fw-bold" OnClick="btnSaveEvent_Click" CausesValidation="false" />
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade" id="editModal" tabindex="-1">
            <div class="modal-dialog modal-lg">
                <div class="modal-content rounded-4 border-0 shadow">
                    <div class="modal-header bg-danger text-white border-0">
                        <h5 class="modal-title fw-bold"><i class="fa-solid fa-pen-to-square me-2"></i>Admin - Edit Event</h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body p-4">
                        <asp:HiddenField ID="hdnEditEventId" runat="server" />
                        <div class="row g-3">
                            <div class="col-md-12">
                                <label class="form-label fw-bold">Title</label>
                                <asp:TextBox ID="txtEditTitle" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>
                            <div class="col-md-12">
                                <label class="form-label fw-bold">Description</label>
                                <asp:TextBox ID="txtEditDesc" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control"></asp:TextBox>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-bold">Event Date & Time</label>
                                <asp:TextBox ID="txtEditDate" runat="server" TextMode="DateTimeLocal" CssClass="form-control"></asp:TextBox>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-bold">Event Type</label>
                                <asp:DropDownList ID="ddlEditType" runat="server" CssClass="form-select">
                                    <asp:ListItem Text="Cultural" Value="Cultural"></asp:ListItem>
                                    <asp:ListItem Text="Festival" Value="Festival"></asp:ListItem>
                                    <asp:ListItem Text="Sports" Value="Sports"></asp:ListItem>
                                    <asp:ListItem Text="Exhibition" Value="Exhibition"></asp:ListItem>
                                    <asp:ListItem Text="Community" Value="Community"></asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-bold">Location</label>
                                <asp:TextBox ID="txtEditLocation" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>
                            <div class="col-md-3">
                                <label class="form-label fw-bold">Capacity</label>
                                <asp:TextBox ID="txtEditCapacity" runat="server" TextMode="Number" CssClass="form-control"></asp:TextBox>
                            </div>
                            <div class="col-md-3">
                                <label class="form-label fw-bold">Ticket Price (LKR)</label>
                                <asp:TextBox ID="txtEditPrice" runat="server" TextMode="Number" step="0.01" CssClass="form-control"></asp:TextBox>
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer border-0">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                        <asp:Button ID="btnUpdateEvent" runat="server" Text="Save Changes" CssClass="btn btn-danger fw-bold" OnClick="btnUpdateEvent_Click" CausesValidation="false" />
                    </div>
                </div>
            </div>
        </div>

        <asp:HiddenField ID="hdnActionId" runat="server" />
        <asp:HiddenField ID="hdnActionType" runat="server" />
        <asp:Button ID="btnTriggerAction" runat="server" OnClick="btnTriggerAction_Click" CausesValidation="false" Style="display:none;" />
    </form>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function showCreateModal() {
            new bootstrap.Modal(document.getElementById('createModal')).show();
        }
        function openEditModal(id, title, desc, dateStr, type, location, capacity, price) {
            document.getElementById('<%= hdnEditEventId.ClientID %>').value = id;
            document.getElementById('<%= txtEditTitle.ClientID %>').value = title;
            document.getElementById('<%= txtEditDesc.ClientID %>').value = desc;
            document.getElementById('<%= txtEditDate.ClientID %>').value = dateStr;
            document.getElementById('<%= ddlEditType.ClientID %>').value = type;
            document.getElementById('<%= txtEditLocation.ClientID %>').value = location;
            document.getElementById('<%= txtEditCapacity.ClientID %>').value = capacity;
            document.getElementById('<%= txtEditPrice.ClientID %>').value = price;
            new bootstrap.Modal(document.getElementById('editModal')).show();
        }
        function triggerAction(action, id) {
            document.getElementById('<%= hdnActionType.ClientID %>').value = action;
            document.getElementById('<%= hdnActionId.ClientID %>').value = id;
            document.getElementById('<%= btnTriggerAction.ClientID %>').click();
        }
    </script>
</body>
</html>
