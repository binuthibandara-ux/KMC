<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="kmc.Default" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Kandy Municipal Council (KMC) - City Events Platform</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet" />
    <style>
        .hero-banner {
            background: linear-gradient(rgba(15, 23, 42, 0.85), rgba(30, 58, 138, 0.85)), url('images/kandy-bg.png');
            background-size: cover; background-position: center; color: white; padding: 3.5rem 1rem; border-radius: 0 0 1.5rem 1.5rem; margin-bottom: 2.5rem;
        }
        .payment-processing-spinner { width: 4rem; height: 4rem; }
        .success-checkmark-icon { font-size: 4rem; color: #198754; animation: popIn 0.4s ease-out; }
        @keyframes popIn { 0% { transform: scale(0); opacity: 0; } 80% { transform: scale(1.1); } 100% { transform: scale(1); opacity: 1; } }
    </style>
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
                            <a class="nav-link text-white active fw-bold" href="Default.aspx"><i class="fa-solid fa-house me-1"></i> Home</a>
                        </li>
                        <li class="nav-item me-2">
                            <a class="nav-link text-white" href="About.aspx"><i class="fa-solid fa-circle-info me-1"></i> About Us</a>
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
                            <li class="nav-item me-2">
                                <asp:Label ID="lblUserWelcome" runat="server" CssClass="text-white me-2"></asp:Label>
                            </li>
                            <li class="nav-item">
                                <a href="Default.aspx?action=logout" class="btn btn-danger btn-sm rounded-pill px-3"><i class="fa-solid fa-right-from-bracket me-1"></i> Logout</a>
                            </li>
                        </asp:Panel>
                    </ul>
                </div>
            </div>
        </nav>

        <div class="hero-banner text-center">
            <div class="container">
                <h1 class="display-5 fw-bold mb-3">Discover City Events in Kandy</h1>
                <p class="lead mx-auto opacity-90">Official Service-Oriented Platform for Kandy Municipal Council City-Wide Event Discovery and Management.</p>
            </div>
        </div>

        <div class="container mb-5">
            <div class="card p-4 shadow-sm mb-4 border-0 rounded-4">
                <h5 class="fw-bold mb-3 text-primary"><i class="fa-solid fa-magnifying-glass me-2"></i>Search & Filter Events</h5>
                <div class="row g-3">
                    <div class="col-md-4">
                        <asp:TextBox ID="txtSearchKeyword" runat="server" CssClass="form-control" Placeholder="Search by title, location or keyword..."></asp:TextBox>
                    </div>
                    <div class="col-md-3">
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
                        <asp:TextBox ID="txtEventDate" runat="server" TextMode="Date" CssClass="form-control"></asp:TextBox>
                    </div>
                    <div class="col-md-2">
                        <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn btn-primary w-100 fw-bold" OnClick="btnSearch_Click" CausesValidation="false" />
                    </div>
                </div>
            </div>

            <asp:Label ID="lblMessage" runat="server" CssClass="alert d-block text-center fw-bold" Visible="false"></asp:Label>

            <div id="events-section">
                <h3 class="fw-bold mb-4"><i class="fa-solid fa-list-check me-2 text-primary"></i>Upcoming City Events</h3>
                <div class="row g-4">
                    <asp:Repeater ID="rptEvents" runat="server" OnItemDataBound="rptEvents_ItemDataBound">
                        <ItemTemplate>
                            <div class="col-md-4">
                                <div class="card shadow-sm h-100 border-0 p-3 rounded-3">
                                    <div class="d-flex justify-content-between align-items-start mb-2">
                                        <span class="badge bg-primary-subtle text-primary border border-primary-subtle rounded-pill px-3 py-1"><asp:Literal ID="litEventType" runat="server" Text="Cultural" /></span>
                                        <asp:Literal ID="litTicketPrice" runat="server" />
                                    </div>
                                    <h5 class="fw-bold card-title text-dark mb-1"><asp:Literal ID="litTitle" runat="server" Text="Esala Perahera Cultural Procession" /></h5>
                                    <div class="small text-muted mb-2"><i class="fa-solid fa-user me-1"></i><asp:Literal ID="litOrganizerName" runat="server" Text="Kandy Cultural Board" /></div>
                                    <asp:Literal ID="litRegisteredBadge" runat="server" />
                                    <p class="card-text text-secondary small text-truncate mt-1" style="max-height: 48px;"><asp:Literal ID="litDescription" runat="server" Text="Grand annual cultural festival in Kandy." /></p>
                                    <hr class="my-2" />
                                    <div class="small text-muted mb-2">
                                        <div class="mb-1"><i class="fa-solid fa-calendar text-primary me-2"></i><asp:Literal ID="litEventDate" runat="server" Text="August 18, 2026 - 06:00 PM" /></div>
                                        <div class="mb-1"><i class="fa-solid fa-location-dot text-danger me-2"></i><asp:Literal ID="litLocation" runat="server" Text="Kandy Lake Round" /></div>
                                        <div><i class="fa-solid fa-users text-success me-2"></i><asp:Literal ID="litCapacityInfo" runat="server" Text="Capacity: 5000 seats" /></div>
                                    </div>
                                    <div class="mt-auto pt-2">
                                        <asp:PlaceHolder ID="phRegisterButton" runat="server">
                                            <asp:HyperLink ID="hlRegister" runat="server" CssClass="btn btn-outline-primary btn-sm w-100 fw-bold">
                                                <i class="fa-solid fa-pen-to-square me-1"></i> Register / Book Ticket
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
        </div>

        <div class="modal fade" id="loginPromptModal" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content rounded-4 border-0 shadow">
                    <div class="modal-header bg-warning text-dark border-0">
                        <h5 class="modal-title fw-bold"><i class="fa-solid fa-user-lock me-2"></i>Account Required</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body text-center p-4">
                        <i class="fa-solid fa-lock fs-1 text-warning mb-3"></i>
                        <h5 class="fw-bold mb-2">Please Login or Create an Account</h5>
                        <p class="text-secondary small mb-3">Event ticket registrations are reserved for registered users. Please sign in to your KMC account or register as a new user to book event tickets.</p>
                        <div class="d-grid gap-2">
                            <a href="Login.aspx" class="btn btn-primary fw-bold py-2"><i class="fa-solid fa-right-to-bracket me-1"></i> Sign In / Create Account</a>
                            <button type="button" class="btn btn-light btn-sm text-secondary" data-bs-dismiss="modal">Browse Events First</button>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Ticket Booking Modal -->
        <div class="modal fade" id="registerModal" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content rounded-4 border-0 shadow">
                    <div class="modal-header bg-primary text-white border-0">
                        <h5 class="modal-title fw-bold"><i class="fa-solid fa-user-plus me-2"></i>Event Ticket Booking</h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body p-4">
                        <asp:HiddenField ID="hdnRegEventId" runat="server" />
                        <input type="hidden" id="hdnUnitPrice" value="0" />

                        <div class="mb-3">
                            <label class="form-label fw-bold">Selected Event</label>
                            <asp:TextBox ID="txtRegEventTitle" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                        </div>
                        <div class="row g-2 mb-3">
                            <div class="col-md-7">
                                <label class="form-label fw-bold">Participant Name</label>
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
                        <div class="card bg-light border-primary p-3 rounded-3 mt-3">
                            <div class="d-flex justify-content-between align-items-center mb-1">
                                <span class="text-secondary small fw-bold">Price per Ticket:</span>
                                <span id="spnUnitPrice" class="fw-bold text-dark">Rs. 0.00</span>
                            </div>
                            <div class="d-flex justify-content-between align-items-center border-top pt-2 mt-1">
                                <span class="fw-bold text-dark">Total Amount Due:</span>
                                <span id="spnTotalAmount" class="fw-bold text-primary fs-5">Rs. 0.00</span>
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer border-0">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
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
                            <div class="spinner-border text-primary payment-processing-spinner mb-3" role="status"></div>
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

        <footer class="bg-dark text-white text-center py-4 mt-5">
            <div class="container">
                <p class="mb-0 text-muted small">&copy; 2026 Kandy Municipal Council (KMC). All Rights Reserved.</p>
            </div>
        </footer>
    </form>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function openRegisterModal(eventId, title, price) {
            document.getElementById('<%= hdnRegEventId.ClientID %>').value = eventId;
            document.getElementById('<%= txtRegEventTitle.ClientID %>').value = title;
            document.getElementById('hdnUnitPrice').value = price;
            updateBookingSummary();
            new bootstrap.Modal(document.getElementById('registerModal')).show();
        }

        function openLoginPromptModal() {
            new bootstrap.Modal(document.getElementById('loginPromptModal')).show();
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
