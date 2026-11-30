using System;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Business;

namespace kmc
{
    public partial class Default : System.Web.UI.Page
    {
        private EMS emsService = new EMS();

        protected void Page_Load(object sender, EventArgs e)
        {
            Response.Cache.SetCacheability(HttpCacheability.NoCache);
            Response.Cache.SetExpires(DateTime.UtcNow.AddHours(-1));
            Response.Cache.SetNoStore();

            Page.ClientScript.GetPostBackEventReference(this, "");

            if (Request.QueryString["action"] == "logout" || Request.QueryString["logout"] == "true")
            {
                PerformLogout();
                return;
            }

            if (!IsPostBack)
            {
                LoadEvents();
            }

            UpdateNavState();
        }

        private void PerformLogout()
        {
            Session["LoggedInUser"] = null;
            Session.Clear();
            Session.Abandon();
            Session.RemoveAll();

            if (Request.Cookies["ASP.NET_SessionId"] != null)
            {
                Response.Cookies["ASP.NET_SessionId"].Value = string.Empty;
                Response.Cookies["ASP.NET_SessionId"].Expires = DateTime.Now.AddMonths(-20);
            }

            Response.Redirect("Default.aspx", true);
        }

        private void LoadEvents()
        {
            try
            {
                string keyword = txtSearchKeyword.Text.Trim();
                string eventType = ddlEventType.SelectedValue;
                string dateStr = txtEventDate.Text;

                List<Event> events = emsService.SearchEvents(keyword, eventType, dateStr, null);
                rptEvents.DataSource = events;
                rptEvents.DataBind();
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading events: " + ex.Message, "alert-danger");
            }
        }

        protected void rptEvents_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
            {
                User user = Session["LoggedInUser"] as User;
                Event evt = (Event)e.Item.DataItem;

                Literal litEventType = (Literal)e.Item.FindControl("litEventType");
                Literal litOrganizerName = (Literal)e.Item.FindControl("litOrganizerName");
                Literal litTitle = (Literal)e.Item.FindControl("litTitle");
                Literal litRegisteredBadge = (Literal)e.Item.FindControl("litRegisteredBadge");
                Literal litDescription = (Literal)e.Item.FindControl("litDescription");
                Literal litEventDate = (Literal)e.Item.FindControl("litEventDate");
                Literal litLocation = (Literal)e.Item.FindControl("litLocation");
                Literal litCapacityInfo = (Literal)e.Item.FindControl("litCapacityInfo");
                Literal litTicketPrice = (Literal)e.Item.FindControl("litTicketPrice");
                PlaceHolder phRegisterButton = (PlaceHolder)e.Item.FindControl("phRegisterButton");
                PlaceHolder phRegisteredButton = (PlaceHolder)e.Item.FindControl("phRegisteredButton");
                HyperLink hlRegister = (HyperLink)e.Item.FindControl("hlRegister");

                int regCount = emsService.GetRegistrationCountForEvent(evt.EventId);
                int remaining = Math.Max(0, evt.Capacity - regCount);

                if (litEventType != null) litEventType.Text = evt.EventType;
                if (litOrganizerName != null) litOrganizerName.Text = evt.OrganizerName;
                if (litTitle != null) litTitle.Text = evt.Title;
                if (litDescription != null) litDescription.Text = evt.Description;
                if (litEventDate != null) litEventDate.Text = evt.EventDate.ToString("MMMM dd, yyyy - hh:mm tt");
                if (litLocation != null) litLocation.Text = evt.Location;

                if (litCapacityInfo != null)
                {
                    litCapacityInfo.Text = string.Format("Capacity: {0} seats (<span class='text-success fw-bold'>{1} Remaining</span>)", evt.Capacity, remaining);
                }

                if (litTicketPrice != null)
                {
                    litTicketPrice.Text = evt.TicketPrice > 0 ? string.Format("<span class='badge bg-warning text-dark fs-6 fw-bold px-3 py-1 me-1'><i class='fa-solid fa-tag me-1'></i>Rs. {0:N2}</span>", evt.TicketPrice) : "<span class='badge bg-success fs-6 fw-bold px-3 py-1 me-1'><i class='fa-solid fa-gift me-1'></i>FREE</span>";
                }

                bool isRegistered = user != null && emsService.IsUserRegisteredForEvent(evt.EventId, user.UserId);

                if (isRegistered)
                {
                    if (litRegisteredBadge != null)
                    {
                        litRegisteredBadge.Text = "<span class='badge bg-success small mt-1 d-inline-block'><i class='fa-solid fa-circle-check me-1'></i> Registered</span>";
                    }
                    if (phRegisterButton != null) phRegisterButton.Visible = false;
                    if (phRegisteredButton != null) phRegisteredButton.Visible = true;
                }
                else
                {
                    if (phRegisterButton != null) phRegisterButton.Visible = true;
                    if (phRegisteredButton != null) phRegisteredButton.Visible = false;

                    if (hlRegister != null)
                    {
                        if (user != null)
                        {
                            hlRegister.Text = "<i class='fa-solid fa-pen-to-square me-1'></i> Register / Book Ticket";
                            hlRegister.CssClass = "btn btn-outline-primary btn-sm w-100 fw-bold";
                            hlRegister.Attributes["onclick"] = string.Format("openRegisterModal({0}, '{1}', {2}); return false;", evt.EventId, HttpUtility.JavaScriptStringEncode(evt.Title), evt.TicketPrice);
                            hlRegister.NavigateUrl = "#";
                        }
                        else
                        {
                            hlRegister.Text = "<i class='fa-solid fa-lock me-1'></i> Login to Register";
                            hlRegister.CssClass = "btn btn-outline-warning text-dark btn-sm w-100 fw-bold";
                            hlRegister.Attributes["onclick"] = "openLoginPromptModal(); return false;";
                            hlRegister.NavigateUrl = "Login.aspx";
                        }
                    }
                }
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadEvents();
        }

        protected void btnSubmitRegistration_Click(object sender, EventArgs e)
        {
            try
            {
                User user = Session["LoggedInUser"] as User;
                if (user == null)
                {
                    Response.Redirect("Login.aspx");
                    return;
                }

                int eventId = 0;
                int.TryParse(hdnRegEventId.Value, out eventId);
                if (eventId <= 0)
                {
                    ShowMessage("Registration failed: Invalid event selected.", "alert-danger");
                    return;
                }

                string name = txtParticipantName.Text.Trim();
                string email = txtParticipantEmail.Text.Trim();
                string contact = txtParticipantContact.Text.Trim();
                int seatsToBook = 1;
                int.TryParse(txtSeatsToBook.Text.Trim(), out seatsToBook);
                if (seatsToBook < 1) seatsToBook = 1;

                if (string.IsNullOrEmpty(name) || string.IsNullOrEmpty(email))
                {
                    ShowMessage("Validation Error: Participant Name and Email are required.", "alert-warning");
                    return;
                }

                int regId = emsService.RegisterParticipant(eventId, user.UserId.ToString(), name, email, contact, seatsToBook);
                ShowMessage(string.Format("Registration & Payment Successful! {0} ticket pass(es) confirmed. Ticket ID: #{1}.", seatsToBook, regId), "alert-success");

                txtParticipantName.Text = "";
                txtParticipantEmail.Text = "";
                txtParticipantContact.Text = "";
                LoadEvents();
            }
            catch (Exception ex)
            {
                ShowMessage("Registration failed: " + ex.Message, "alert-danger");
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            PerformLogout();
        }

        private void UpdateNavState()
        {
            User user = Session["LoggedInUser"] as User;
            if (user != null)
            {
                pnlGuestNav.Visible = false;
                pnlUserNav.Visible = true;

                lblUserWelcome.Text = string.Format("<i class='fa-solid fa-user-circle me-1'></i> {0} <span class='badge bg-warning text-dark ms-1'>{1}</span>", user.FullName, user.Role);

                if (user.Role == "Admin")
                {
                    hlRoleDashboard.NavigateUrl = "AdminDashboard.aspx";
                    hlRoleDashboard.Text = "<i class='fa-solid fa-user-shield me-1'></i> Admin Dashboard";
                }
                else if (user.Role == "Organizer")
                {
                    hlRoleDashboard.NavigateUrl = "OrganizerDashboard.aspx";
                    hlRoleDashboard.Text = "<i class='fa-solid fa-building me-1'></i> Organizer Dashboard";
                }
                else
                {
                    hlRoleDashboard.NavigateUrl = "UserDashboard.aspx";
                    hlRoleDashboard.Text = "<i class='fa-solid fa-ticket me-1'></i> My Registrations";
                }
            }
            else
            {
                pnlGuestNav.Visible = true;
                pnlUserNav.Visible = false;
            }
        }

        private void ShowMessage(string msg, string cssClass)
        {
            lblMessage.Text = msg;
            lblMessage.CssClass = "alert " + cssClass + " d-block text-center fw-bold my-3";
            lblMessage.Visible = true;
        }
    }
}
