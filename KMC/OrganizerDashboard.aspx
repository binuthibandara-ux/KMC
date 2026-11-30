<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="OrganizerDashboard.aspx.cs" Inherits="kmc.OrganizerDashboard" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>KMC Portal - Event Organizer Workspace</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet" />
</head>
<body class="bg-light text-dark">
    <form id="form1" runat="server">
        <asp:HiddenField ID="hdnActiveTab" runat="server" Value="events-panel" />

        <nav class="navbar navbar-expand-lg navbar-dark bg-primary shadow-sm py-3">
            <div class="container">
                <a class="navbar-brand fw-bold fs-4 d-flex align-items-center" href="Default.aspx">
                    <i class="fa-solid fa-calendar-check me-2"></i> Organizer Workspace
                </a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#orgNavbar">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="orgNavbar">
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
                        <asp:Label ID="lblOrganizerName" runat="server" CssClass="text-white fw-bold me-3"></asp:Label>
                        <a href="Default.aspx?action=logout" class="btn btn-danger btn-sm rounded-pill px-3"><i class="fa-solid fa-right-from-bracket me-1"></i> Logout</a>
                    </div>
                </div>
            </div>
        </nav>

        <div class="container my-4">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <div>
                    <h3 class="fw-bold text-primary mb-1"><i class="fa-solid fa-building-user me-2"></i>Event Organizer Control Center</h3>
                    <p class="text-muted mb-0">Create new events, track Admin approvals, manage participant registrations, and view revenue reports.</p>
                </div>
                <button type="button" class="btn btn-success fw-bold px-4 shadow-sm" onclick="showCreateModal()">
                    <i class="fa-solid fa-plus me-1"></i> Submit New Event
                </button>
            </div>

            <div class="row g-3 mb-4">
                <div class="col-md-3">
                    <div class="card shadow-sm border-0 border-start border-primary border-4 p-3 rounded-3">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <small class="text-muted fw-bold uppercase">Total Events</small>
                                <h2 class="fw-bold text-primary mb-0"><asp:Label ID="lblTotalEvents" runat="server" Text="0"></asp:Label></h2>
                            </div>
                            <i class="fa-solid fa-calendar-days fs-1 text-primary opacity-50"></i>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card shadow-sm border-0 border-start border-success border-4 p-3 rounded-3">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <small class="text-muted fw-bold uppercase">Active Published</small>
                                <h2 class="fw-bold text-success mb-0"><asp:Label ID="lblActiveEvents" runat="server" Text="0"></asp:Label></h2>
                            </div>
                            <i class="fa-solid fa-circle-check fs-1 text-success opacity-50"></i>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card shadow-sm border-0 border-start border-warning border-4 p-3 rounded-3">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <small class="text-muted fw-bold uppercase">Pending Approval</small>
                                <h2 class="fw-bold text-warning mb-0"><asp:Label ID="lblPendingEvents" runat="server" Text="0"></asp:Label></h2>
                            </div>
                            <i class="fa-solid fa-hourglass-half fs-1 text-warning opacity-50"></i>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card shadow-sm border-0 border-start border-info border-4 p-3 rounded-3">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <small class="text-muted fw-bold uppercase">Total Attendees</small>
                                <h2 class="fw-bold text-info mb-0"><asp:Label ID="lblTotalRegistrations" runat="server" Text="0"></asp:Label></h2>
                            </div>
                            <i class="fa-solid fa-users fs-1 text-info opacity-50"></i>
                        </div>
                    </div>
                </div>
            </div>

            <asp:Label ID="lblMessage" runat="server" CssClass="alert d-block text-center fw-bold" Visible="false"></asp:Label>

            <ul class="nav nav-tabs nav-fill mb-4 fw-bold" id="orgTabs" role="tablist">
                <li class="nav-item" role="presentation">
                    <button class="nav-link active text-primary" id="events-tab" data-bs-toggle="tab" data-bs-target="#events-panel" type="button">
                        <i class="fa-solid fa-list-check me-1"></i> Managed Events & Status
                    </button>
                </li>
                <li class="nav-item" role="presentation">
                    <button class="nav-link text-success" id="roster-tab" data-bs-toggle="tab" data-bs-target="#roster-panel" type="button">
                        <i class="fa-solid fa-clipboard-user me-1"></i> Attendees Event Roster
                    </button>
                </li>
                <li class="nav-item" role="presentation">
                    <button class="nav-link text-warning" id="revenue-tab" data-bs-toggle="tab" data-bs-target="#revenue-panel" type="button">
                        <i class="fa-solid fa-chart-line me-1"></i> Revenue & Earnings
                    </button>
                </li>
            </ul>

            <div class="tab-content" id="orgTabsContent">
                <div class="tab-pane fade show active" id="events-panel" role="tabpanel">
                    <div class="card p-4 shadow-sm border-0 rounded-4 mb-4">
                        <h5 class="fw-bold mb-3 text-primary"><i class="fa-solid fa-calendar-week me-2"></i>My Organized Events List</h5>
                        <div class="table-responsive">
                            <table class="table table-hover align-middle">
                                <thead class="table-primary">
                                    <tr>
                                        <th>ID</th>
                                        <th>Title</th>
                                        <th>Type</th>
                                        <th>Event Date</th>
                                        <th>Location</th>
                                        <th>Ticket Price</th>
                                        <th>Capacity</th>
                                        <th>Status</th>
                                        <th>Actions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <asp:Repeater ID="rptOrganizerEvents" runat="server" OnItemDataBound="rptOrganizerEvents_ItemDataBound">
                                        <ItemTemplate>
                                            <tr>
                                                <td>#<asp:Literal ID="litId" runat="server" Text="1" /></td>
                                                <td class="fw-bold"><asp:Literal ID="litTitle" runat="server" Text="Esala Perahera Cultural Procession" /></td>
                                                <td><span class="badge bg-primary"><asp:Literal ID="litType" runat="server" Text="Cultural" /></span></td>
                                                <td><asp:Literal ID="litDate" runat="server" Text="2026-08-18 18:00" /></td>
                                                <td><asp:Literal ID="litLocation" runat="server" Text="Kandy Lake Round" /></td>
                                                <td class="fw-bold text-success"><asp:Literal ID="litPrice" runat="server" /></td>
                                                <td><asp:Literal ID="litCapacity" runat="server" Text="5000" /> seats</td>
                                                <td><asp:Literal ID="litStatus" runat="server" Text="Active" /></td>
                                                <td>
                                                    <asp:HyperLink ID="hlViewAttendees" runat="server" CssClass="btn btn-outline-success btn-sm me-1 fw-bold">
                                                        <i class="fa-solid fa-users me-1"></i> Attendees (<asp:Literal ID="litAttendeeCount" runat="server" Text="0" />)
                                                    </asp:HyperLink>
                                                    <asp:HyperLink ID="hlEdit" runat="server" CssClass="btn btn-outline-primary btn-sm me-1">
                                                        <i class="fa-solid fa-pen-to-square"></i> Edit
                                                    </asp:HyperLink>
                                                    <asp:HyperLink ID="hlDelete" runat="server" CssClass="btn btn-outline-danger btn-sm">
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

                <div class="tab-pane fade" id="roster-panel" role="tabpanel">
                    <div class="card p-4 shadow-sm border-0 rounded-4 mb-4">
                        <div class="d-flex justify-content-between align-items-center mb-3 flex-wrap gap-2">
                            <h5 class="fw-bold text-success mb-0"><i class="fa-solid fa-users me-2"></i>Participant Ticket Bookings</h5>
                            <div class="d-flex align-items-center">
                                <label class="fw-bold me-2 small text-muted text-nowrap"><i class="fa-solid fa-filter me-1"></i>Filter Event:</label>
                                <asp:DropDownList ID="ddlFilterEvent" runat="server" CssClass="form-select form-select-sm border-success fw-bold" AutoPostBack="true" OnSelectedIndexChanged="ddlFilterEvent_SelectedIndexChanged">
                                </asp:DropDownList>
                            </div>
                        </div>
                        <div class="table-responsive">
                            <table class="table table-hover align-middle">
                                <thead class="table-success">
                                    <tr>
                                        <th>Ticket ID</th>
                                        <th>Event Title</th>
                                        <th>Participant Name</th>
                                        <th>Email</th>
                                        <th>Contact Number</th>
                                        <th>Booking Date</th>
                                        <th>Type</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <asp:Repeater ID="rptMasterRoster" runat="server" OnItemDataBound="rptMasterRoster_ItemDataBound">
                                        <ItemTemplate>
                                            <tr>
                                                <td>#<asp:Literal ID="litRegId" runat="server" Text="1" /></td>
                                                <td class="fw-bold"><asp:Literal ID="litEventTitle" runat="server" Text="Esala Perahera" /></td>
                                                <td><asp:Literal ID="litName" runat="server" Text="Kasun Perera" /></td>
                                                <td><asp:Literal ID="litEmail" runat="server" Text="kasun@gmail.com" /></td>
                                                <td><asp:Literal ID="litContact" runat="server" Text="0771234567" /></td>
                                                <td><asp:Literal ID="litRegDate" runat="server" Text="2026-08-01 10:00" /></td>
                                                <td><asp:Literal ID="litUserType" runat="server" Text="Registered User" /></td>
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
                        <div class="col-md-4">
                            <div class="card shadow-sm border-0 border-start border-warning border-4 p-4 rounded-3">
                                <small class="text-muted fw-bold uppercase">Total Organized Revenue</small>
                                <h2 class="fw-bold text-warning mb-0"><asp:Label ID="lblOrganizerTotalRevenue" runat="server" Text="Rs. 0.00"></asp:Label></h2>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="card shadow-sm border-0 border-start border-success border-4 p-4 rounded-3">
                                <small class="text-muted fw-bold uppercase">Total Tickets Sold</small>
                                <h2 class="fw-bold text-success mb-0"><asp:Label ID="lblOrganizerTicketsSold" runat="server" Text="0"></asp:Label></h2>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="card shadow-sm border-0 border-start border-info border-4 p-4 rounded-3">
                                <small class="text-muted fw-bold uppercase">Top Grossing Event</small>
                                <h5 class="fw-bold text-info mb-0 text-truncate"><asp:Label ID="lblOrganizerTopEvent" runat="server" Text="N/A"></asp:Label></h5>
                            </div>
                        </div>
                    </div>

                    <div class="card p-4 shadow-sm border-0 rounded-4 mb-4">
                        <h5 class="fw-bold mb-3 text-warning"><i class="fa-solid fa-file-invoice-dollar me-2"></i>Event Revenue & Ticket Sales Breakdown</h5>
                        <div class="table-responsive">
                            <table class="table table-hover align-middle">
                                <thead class="table-warning text-dark">
                                    <tr>
                                        <th>Event ID</th>
                                        <th>Event Title</th>
                                        <th>Type</th>
                                        <th>Ticket Price</th>
                                        <th>Tickets Sold</th>
                                        <th>Capacity Occupancy</th>
                                        <th>Total Revenue</th>
                                        <th>Status</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <asp:Repeater ID="rptOrganizerRevenue" runat="server" OnItemDataBound="rptOrganizerRevenue_ItemDataBound">
                                        <ItemTemplate>
                                            <tr>
                                                <td>#<asp:Literal ID="litEventId" runat="server" /></td>
                                                <td class="fw-bold"><asp:Literal ID="litTitle" runat="server" /></td>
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
                    <div class="modal-header bg-primary text-white border-0">
                        <h5 class="modal-title fw-bold"><i class="fa-solid fa-plus me-2"></i>Create New Event</h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body p-4">
                        <div class="alert alert-info py-2 small">
                            <i class="fa-solid fa-info-circle me-1"></i> Newly created events will be sent to the KMC Administrator for review and approval before publishing.
                        </div>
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
                                <asp:TextBox ID="txtCapacity" runat="server" TextMode="Number" CssClass="form-control" Placeholder="e.g. 200"></asp:TextBox>
                            </div>
                            <div class="col-md-3">
                                <label class="form-label fw-bold">Ticket Price (LKR)</label>
                                <asp:TextBox ID="txtPrice" runat="server" TextMode="Number" step="0.01" CssClass="form-control" Placeholder="e.g. 1500 (0 = Free)"></asp:TextBox>
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer border-0">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                        <asp:Button ID="btnSaveEvent" runat="server" Text="Submit for Approval" CssClass="btn btn-primary fw-bold" OnClick="btnSaveEvent_Click" CausesValidation="false" />
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade" id="editModal" tabindex="-1">
            <div class="modal-dialog modal-lg">
                <div class="modal-content rounded-4 border-0 shadow">
                    <div class="modal-header bg-primary text-white border-0">
                        <h5 class="modal-title fw-bold"><i class="fa-solid fa-pen-to-square me-2"></i>Edit Event Details</h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body p-4">
                        <div class="alert alert-warning py-2 small fw-bold">
                            <i class="fa-solid fa-triangle-exclamation me-1"></i> Saving changes will send this event back to the Administrator for approval before re-publishing.
                        </div>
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
                        <asp:Button ID="btnUpdateEvent" runat="server" Text="Save & Submit for Re-Approval" CssClass="btn btn-warning fw-bold text-dark" OnClick="btnUpdateEvent_Click" CausesValidation="false" />
                    </div>
                </div>
            </div>
        </div>

        <asp:HiddenField ID="hdnDeleteId" runat="server" />
        <asp:Button ID="btnTriggerDelete" runat="server" OnClick="btnTriggerDelete_Click" CausesValidation="false" Style="display:none;" />
        <asp:Button ID="btnTriggerFilterEvent" runat="server" OnClick="btnTriggerFilterEvent_Click" CausesValidation="false" Style="display:none;" />
    </form>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        document.addEventListener('DOMContentLoaded', function () {
            var tabTriggerBtns = document.querySelectorAll('button[data-bs-toggle="tab"]');
            tabTriggerBtns.forEach(function (btn) {
                btn.addEventListener('shown.bs.tab', function (e) {
                    var targetId = e.target.getAttribute('data-bs-target').replace('#', '');
                    document.getElementById('<%= hdnActiveTab.ClientID %>').value = targetId;
                });
            });

            var activeTabId = document.getElementById('<%= hdnActiveTab.ClientID %>').value;
            if (activeTabId) {
                var activeBtn = document.querySelector('button[data-bs-target="#' + activeTabId + '"]');
                if (activeBtn) {
                    var tab = new bootstrap.Tab(activeBtn);
                    tab.show();
                }
            }
        });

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
        function deleteEvent(id) {
            if (confirm("Are you sure you want to delete Event #" + id + "?")) {
                document.getElementById('<%= hdnDeleteId.ClientID %>').value = id;
                document.getElementById('<%= btnTriggerDelete.ClientID %>').click();
            }
        }
        function filterByEventId(eventId) {
            var ddl = document.getElementById('<%= ddlFilterEvent.ClientID %>');
            var hdnTab = document.getElementById('<%= hdnActiveTab.ClientID %>');
            if (ddl) {
                ddl.value = eventId;
                if (hdnTab) hdnTab.value = 'roster-panel';
                document.getElementById('<%= btnTriggerFilterEvent.ClientID %>').click();
            }
        }
    </script>
</body>
</html>
