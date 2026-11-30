<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="UserDashboard.aspx.cs" Inherits="kmc.UserDashboard" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>KMC Portal - Resident Workspace</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet" />
    <style>
        .payment-processing-spinner { width: 4rem; height: 4rem; }
        .success-checkmark-icon { font-size: 4rem; color: #198754; animation: popIn 0.4s ease-out; }
        @keyframes popIn { 0% { transform: scale(0); opacity: 0; } 80% { transform: scale(1.1); } 100% { transform: scale(1); opacity: 1; } }
    </style>
</head>
<body class="bg-light text-dark">
    <form id="form1" runat="server">
        <nav class="navbar navbar-expand-lg navbar-dark bg-success shadow-sm py-3">
            <div class="container">
                <a class="navbar-brand fw-bold fs-4 d-flex align-items-center" href="Default.aspx">
                    <i class="fa-solid fa-user-gear me-2"></i> Resident Portal
                </a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#userNavbar">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="userNavbar">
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
                        <asp:Label ID="lblUserName" runat="server" CssClass="text-white fw-bold me-3"></asp:Label>
                        <a href="Default.aspx?action=logout" class="btn btn-danger btn-sm rounded-pill px-3"><i class="fa-solid fa-right-from-bracket me-1"></i> Logout</a>
                    </div>
                </div>
            </div>
        </nav>

        <div class="container my-4">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <div>
                    <h3 class="fw-bold text-success mb-1"><i class="fa-solid fa-house-user me-2"></i>Resident Event Portal</h3>
                    <p class="text-muted mb-0">Browse approved city events, register for tickets, and track your active passes.</p>
                </div>
            </div>

            <div class="row g-3 mb-4">
                <div class="col-md-6">
                    <div class="card shadow-sm border-0 border-start border-primary border-4 p-4 rounded-3">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <small class="text-muted fw-bold uppercase">Upcoming City Events</small>
                                <h2 class="fw-bold text-primary mb-0"><asp:Label ID="lblCityEventsCount" runat="server" Text="0"></asp:Label></h2>
                            </div>
                            <i class="fa-solid fa-calendar-check fs-1 text-primary opacity-50"></i>
                        </div>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="card shadow-sm border-0 border-start border-success border-4 p-4 rounded-3">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <small class="text-muted fw-bold uppercase">My Registered Ticket Passes</small>
                                <h2 class="fw-bold text-success mb-0"><asp:Label ID="lblMyRegCount" runat="server" Text="0"></asp:Label></h2>
                            </div>
                            <i class="fa-solid fa-ticket fs-1 text-success opacity-50"></i>
                        </div>
                    </div>
                </div>
            </div>

            <asp:Label ID="lblMessage" runat="server" CssClass="alert d-block text-center fw-bold" Visible="false"></asp:Label>

            <ul class="nav nav-tabs nav-fill mb-4 fw-bold" id="residentTabs" role="tablist">
                <li class="nav-item" role="presentation">
                    <button class="nav-link active text-primary" id="browse-tab" data-bs-toggle="tab" data-bs-target="#browse-panel" type="button">
                        <i class="fa-solid fa-compass me-1"></i> Browse & Register All Events
                    </button>
                </li>
                <li class="nav-item" role="presentation">
                    <button class="nav-link text-success" id="my-tickets-tab" data-bs-toggle="tab" data-bs-target="#my-tickets-panel" type="button">
                        <i class="fa-solid fa-bookmark me-1"></i> My Ticket Registrations
                    </button>
                </li>
            </ul>

            <div class="tab-content" id="residentTabsContent">
                <div class="tab-pane fade show active" id="browse-panel" role="tabpanel">
                    <div class="card p-4 shadow-sm mb-4 border-0 rounded-4">
                        <h5 class="fw-bold mb-3 text-primary"><i class="fa-solid fa-magnifying-glass me-2"></i>Search KMC Events</h5>
                        <div class="row g-3">
                            <div class="col-md-5">
                                <asp:TextBox ID="txtSearchKeyword" runat="server" CssClass="form-control" Placeholder="Search by title or location..."></asp:TextBox>
                            </div>
                            <div class="col-md-4">
                                <asp:DropDownList ID="ddlEventType" runat="server" CssClass="form-select">
                                    <asp:ListItem Text="All Event Types" Value="All"></asp:ListItem>
                                    <asp:ListItem Text="Cultural" Value="Cultural"></asp:ListItem>
                                    <asp:ListItem Text="Festival" Value="Festival"></asp:ListItem>
                                    <asp:ListItem Text="Sports" Value="Sports"></asp:ListItem>
                                    <asp:ListItem Text="Exhibition" Value="Exhibition"></asp:ListItem>
                                    <asp:ListItem Text="Community" Value="Community"></asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            <div class="col-md-3">
                                <asp:Button ID="btnSearch" runat="server" Text="Filter Events" CssClass="btn btn-primary w-100 fw-bold" OnClick="btnSearch_Click" CausesValidation="false" />
                            </div>
                        </div>
                    </div>

                    <div class="row g-4 mb-4">
                        <asp:Repeater ID="rptAvailableEvents" runat="server" OnItemDataBound="rptAvailableEvents_ItemDataBound">
                            <ItemTemplate>
                                <div class="col-md-4">
                                    <div class="card shadow-sm h-100 border-0 p-3 rounded-3">
                                        <div class="d-flex justify-content-between align-items-start mb-2">
                                            <span class="badge bg-success-subtle text-success border border-success-subtle rounded-pill px-3 py-1"><asp:Literal ID="litEventType" runat="server" Text="Cultural" /></span>
                                            <asp:Literal ID="litTicketPrice" runat="server" />
                                        </div>
                                        <h5 class="fw-bold card-title text-dark mb-1"><asp:Literal ID="litTitle" runat="server" Text="Esala Perahera Procession" /></h5>
                                        <div class="small text-muted mb-2"><i class="fa-solid fa-user me-1"></i><asp:Literal ID="litOrganizerName" runat="server" Text="Kandy Cultural Board" /></div>
                                        <asp:Literal ID="litRegisteredBadge" runat="server" />
                                        <p class="card-text text-secondary small text-truncate mt-1" style="max-height: 48px;"><asp:Literal ID="litDescription" runat="server" Text="Grand annual cultural festival." /></p>
                                        <hr class="my-2" />
                                        <div class="small text-muted mb-3">
                                            <div class="mb-1"><i class="fa-solid fa-calendar text-primary me-2"></i><asp:Literal ID="litEventDate" runat="server" Text="2026-08-18 18:00" /></div>
                                            <div class="mb-1"><i class="fa-solid fa-location-dot text-danger me-2"></i><asp:Literal ID="litLocation" runat="server" Text="Kandy Lake Round" /></div>
                                            <div><i class="fa-solid fa-users text-success me-2"></i><asp:Literal ID="litCapacityInfo" runat="server" Text="Capacity: 5000 seats" /></div>
                                        </div>
                                        <div class="mt-auto pt-2">
                                            <asp:PlaceHolder ID="phRegisterButton" runat="server">
                                                <asp:HyperLink ID="hlRegisterEvent" runat="server" CssClass="btn btn-success btn-sm w-100 fw-bold">
                                                    <i class="fa-solid fa-check-circle me-1"></i> Register / Book Ticket
                                                </asp:HyperLink>
                                            </asp:PlaceHolder>
                                            <asp:PlaceHolder ID="phRegisteredButton" runat="server" Visible="false">
                                                <button type="button" class="btn btn-outline-success btn-sm w-100 fw-bold disabled">
                                                    <i class="fa-solid fa-check-double me-1"></i> Registered for Event
                                                </button>
                                            </asp:PlaceHolder>
                                        </div>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                </div>

                <div class="tab-pane fade" id="my-tickets-panel" role="tabpanel">
                    <div class="card p-4 shadow-sm border-0 rounded-4 mb-4">
                        <h5 class="fw-bold mb-3 text-success"><i class="fa-solid fa-ticket text-success me-2"></i>My Active Ticket Registrations</h5>
                        <div class="table-responsive">
                            <table class="table table-hover align-middle">
                                <thead class="table-success">
                                    <tr>
                                        <th>Ticket ID</th>
                                        <th>Event Title</th>
                                        <th>Registered Name</th>
                                        <th>Email</th>
                                        <th>Registration Date</th>
                                        <th>Status</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <asp:Repeater ID="rptUserRegs" runat="server" OnItemDataBound="rptUserRegs_ItemDataBound">
                                        <ItemTemplate>
                                            <tr>
                                                <td>#<asp:Literal ID="litRegId" runat="server" Text="1" /></td>
                                                <td class="fw-bold"><asp:Literal ID="litEventTitle" runat="server" Text="Esala Perahera Procession" /></td>
                                                <td><asp:Literal ID="litName" runat="server" Text="Kasun Perera" /></td>
                                                <td><asp:Literal ID="litEmail" runat="server" Text="kasun@gmail.com" /></td>
                                                <td><asp:Literal ID="litRegDate" runat="server" Text="2026-08-01 10:00" /></td>
                                                <td><span class="badge bg-success"><asp:Literal ID="litStatus" runat="server" Text="Confirmed" /></span></td>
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

        <!-- Ticket Booking Modal -->
        <div class="modal fade" id="registerModal" tabindex="-1">
            <div class="modal-dialog">
                <div class="modal-content rounded-4 border-0 shadow">
                    <div class="modal-header bg-success text-white border-0">
                        <h5 class="modal-title fw-bold"><i class="fa-solid fa-ticket me-2"></i>Confirm Event Ticket Booking</h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body p-4">
                        <asp:HiddenField ID="hdnRegisterEventId" runat="server" />
                        <input type="hidden" id="hdnUnitPrice" value="0" />

                        <div class="mb-3">
                            <label class="form-label fw-bold">Selected Event</label>
                            <asp:TextBox ID="txtRegEventTitle" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                        </div>
                        <div class="row g-2 mb-3">
                            <div class="col-md-7">
                                <label class="form-label fw-bold">Participant Full Name</label>
                                <asp:TextBox ID="txtParticipantName" runat="server" CssClass="form-control" Placeholder="Enter full name"></asp:TextBox>
                            </div>
                            <div class="col-md-5">
                                <label class="form-label fw-bold">Seats / Tickets</label>
                                <asp:TextBox ID="txtSeatsToBook" runat="server" TextMode="Number" CssClass="form-control" Text="1" min="1" max="10" oninput="updateBookingSummary()"></asp:TextBox>
                            </div>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-bold">Email Address</label>
                            <asp:TextBox ID="txtParticipantEmail" runat="server" TextMode="Email" CssClass="form-control" Placeholder="Enter email address"></asp:TextBox>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-bold">Contact Number</label>
                            <asp:TextBox ID="txtParticipantContact" runat="server" CssClass="form-control" Placeholder="Enter contact number"></asp:TextBox>
                        </div>

                        <!-- Ticket Price Calculation Display -->
                        <div class="card bg-light border-success p-3 rounded-3 mt-3">
                            <div class="d-flex justify-content-between align-items-center mb-1">
                                <span class="text-secondary small fw-bold">Price per Ticket:</span>
                                <span id="spnUnitPrice" class="fw-bold text-dark">Rs. 0.00</span>
                            </div>
                            <div class="d-flex justify-content-between align-items-center border-top pt-2 mt-1">
                                <span class="fw-bold text-dark">Total Amount Due:</span>
                                <span id="spnTotalAmount" class="fw-bold text-success fs-5">Rs. 0.00</span>
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer border-0">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                        <button type="button" id="btnProceedPayment" class="btn btn-success fw-bold" onclick="startPaymentFlow()">
                            <i class="fa-solid fa-credit-card me-1"></i> Proceed to Payment
                        </button>
                        <asp:Button ID="btnSubmitRegistration" runat="server" Style="display:none;" OnClick="btnSubmitRegistration_Click" CausesValidation="false" />
                    </div>
                </div>
            </div>
        </div>

        <!-- Payment Gateway Modal -->
        <div class="modal fade" id="paymentGatewayModal" tabindex="-1" data-bs-backdrop="static">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content rounded-4 border-0 shadow">
                    <div class="modal-header bg-dark text-white border-0">
                        <h5 class="modal-title fw-bold"><i class="fa-solid fa-shield-halved text-success me-2"></i>KMC Secure Payment Gateway</h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body p-4" id="paymentModalContent">
                        <div class="d-flex justify-content-between align-items-center bg-light p-3 rounded-3 mb-3 border">
                            <div>
                                <small class="text-muted d-block">Payable Amount</small>
                                <span id="payModalAmount" class="fw-bold fs-4 text-success">Rs. 0.00</span>
                            </div>
                            <i class="fa-brands fa-cc-visa text-primary fs-1"></i>
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-bold small">Cardholder Name</label>
                            <input type="text" id="payCardName" class="form-control" placeholder="Name as printed on card" />
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-bold small">Card Number</label>
                            <div class="input-group">
                                <input type="text" id="payCardNumber" class="form-control" placeholder="1234 5678 9101 1121" maxlength="19" />
                                <span class="input-group-text bg-white"><i class="fa-solid fa-lock text-muted"></i></span>
                            </div>
                        </div>
                        <div class="row g-2 mb-4">
                            <div class="col-6">
                                <label class="form-label fw-bold small">Expiry Date</label>
                                <input type="text" id="payExpiry" class="form-control" placeholder="MM/YY" maxlength="5" />
                            </div>
                            <div class="col-6">
                                <label class="form-label fw-bold small">CVV / CVC</label>
                                <input type="password" id="payCvv" class="form-control" placeholder="123" maxlength="4" />
                            </div>
                        </div>

                        <button type="button" class="btn btn-success w-100 fw-bold py-2 fs-6" onclick="processPaymentAnimation()">
                            <i class="fa-solid fa-lock me-1"></i> Pay Now & Complete Ticket Order
                        </button>
                    </div>

                    <div class="modal-body p-5 text-center d-none" id="paymentAnimationContainer">
                        <div id="processingState">
                            <div class="spinner-border text-success payment-processing-spinner mb-3" role="status"></div>
                            <h5 class="fw-bold">Processing Secure Payment...</h5>
                            <p class="text-muted small">Communicating with KMC Central Payment Gateway.</p>
                            <div class="progress mt-3" style="height: 6px;">
                                <div class="progress-bar progress-bar-striped progress-bar-animated bg-success" style="width: 100%;"></div>
                            </div>
                        </div>

                        <div id="successState" class="d-none">
                            <i class="fa-solid fa-circle-check success-checkmark-icon mb-3"></i>
                            <h4 class="fw-bold text-success">Payment Approved!</h4>
                            <p class="text-secondary small mb-0">Ticket booking confirmed. Generating your digital pass...</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <asp:HiddenField ID="hdnCancelId" runat="server" />
        <asp:Button ID="btnTriggerCancel" runat="server" OnClick="btnTriggerCancel_Click" CausesValidation="false" Style="display:none;" />
    </form>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function openRegisterModal(eventId, title, price) {
            document.getElementById('<%= hdnRegisterEventId.ClientID %>').value = eventId;
            document.getElementById('<%= txtRegEventTitle.ClientID %>').value = title;
            document.getElementById('hdnUnitPrice').value = price;
            updateBookingSummary();
            new bootstrap.Modal(document.getElementById('registerModal')).show();
        }

        function updateBookingSummary() {
            var unitPrice = parseFloat(document.getElementById('hdnUnitPrice').value) || 0;
            var seats = parseInt(document.getElementById('<%= txtSeatsToBook.ClientID %>').value) || 1;
            if (seats < 1) seats = 1;
            var total = unitPrice * seats;

            var unitTxt = unitPrice > 0 ? "Rs. " + unitPrice.toLocaleString('en-US', { minimumFractionDigits: 2 }) : "FREE";
            var totalTxt = total > 0 ? "Rs. " + total.toLocaleString('en-US', { minimumFractionDigits: 2 }) : "FREE (Rs. 0.00)";

            document.getElementById('spnUnitPrice').innerText = unitTxt;
            document.getElementById('spnTotalAmount').innerText = totalTxt;
            document.getElementById('payModalAmount').innerText = totalTxt;

            var btnPay = document.getElementById('btnProceedPayment');
            if (total === 0) {
                btnPay.innerHTML = '<i class="fa-solid fa-circle-check me-1"></i> Confirm Free Booking';
            } else {
                btnPay.innerHTML = '<i class="fa-solid fa-credit-card me-1"></i> Proceed to Payment (' + totalTxt + ')';
            }
        }

        function startPaymentFlow() {
            var name = document.getElementById('<%= txtParticipantName.ClientID %>').value.trim();
            var email = document.getElementById('<%= txtParticipantEmail.ClientID %>').value.trim();
            if (!name || !email) {
                alert("Please enter Participant Name and Email Address.");
                return;
            }

            var unitPrice = parseFloat(document.getElementById('hdnUnitPrice').value) || 0;
            if (unitPrice === 0) {
                __doPostBack('<%= btnSubmitRegistration.UniqueID %>', '');
                return;
            }

            bootstrap.Modal.getInstance(document.getElementById('registerModal')).hide();
            new bootstrap.Modal(document.getElementById('paymentGatewayModal')).show();
        }

        function processPaymentAnimation() {
            var cardNum = document.getElementById('payCardNumber').value.trim();
            if (!cardNum) {
                alert("Please enter card details.");
                return;
            }

            document.getElementById('paymentModalContent').classList.add('d-none');
            document.getElementById('paymentAnimationContainer').classList.remove('d-none');
            document.getElementById('processingState').classList.remove('d-none');
            document.getElementById('successState').classList.add('d-none');

            setTimeout(function () {
                document.getElementById('processingState').classList.add('d-none');
                document.getElementById('successState').classList.remove('d-none');

                setTimeout(function () {
                    var payModalEl = document.getElementById('paymentGatewayModal');
                    var payModalObj = bootstrap.Modal.getInstance(payModalEl);
                    if (payModalObj) payModalObj.hide();

                    if (typeof __doPostBack === 'function') {
                        __doPostBack('<%= btnSubmitRegistration.UniqueID %>', '');
                    } else {
                        document.getElementById('<%= btnSubmitRegistration.ClientID %>').click();
                    }
                }, 1000);
            }, 1200);
        }
    </script>
</body>
</html>
