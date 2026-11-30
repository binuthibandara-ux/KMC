using System;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Business;

namespace kmc
{
    public partial class UserDashboard : System.Web.UI.Page
    {
        private EMS emsService = new EMS();

        protected void Page_Load(object sender, EventArgs e)
        {
            Response.Cache.SetCacheability(HttpCacheability.NoCache);
            Response.Cache.SetExpires(DateTime.UtcNow.AddHours(-1));
            Response.Cache.SetNoStore();

            Page.ClientScript.GetPostBackEventReference(this, "");

            User user = Session["LoggedInUser"] as User;
            if (user == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                lblUserName.Text = "<i class='fa-solid fa-user-circle me-1'></i> " + user.FullName;
                LoadResidentDashboard();
            }
        }

        private void LoadResidentDashboard()
        {
            try
            {
                User user = Session["LoggedInUser"] as User;

                List<Registration> userRegs = emsService.GetRegistrationsByUser(user.UserId);
                rptUserRegs.DataSource = userRegs;
                rptUserRegs.DataBind();
                lblMyRegCount.Text = userRegs.Count.ToString();

                LoadAvailableEvents();
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading resident dashboard: " + ex.Message, "alert-danger");
            }
        }

        private void LoadAvailableEvents()
        {
            string keyword = txtSearchKeyword.Text.Trim();
            string eventType = ddlEventType.SelectedValue;

            List<Event> activeEvents = emsService.SearchEvents(keyword, eventType, null, null);
            rptAvailableEvents.DataSource = activeEvents;
            rptAvailableEvents.DataBind();

            lblCityEventsCount.Text = activeEvents.Count.ToString();
        }

        protected void rptUserRegs_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
            {
                Registration reg = (Registration)e.Item.DataItem;
                Literal litRegId = (Literal)e.Item.FindControl("litRegId");
                Literal litEventTitle = (Literal)e.Item.FindControl("litEventTitle");
                Literal litName = (Literal)e.Item.FindControl("litName");
                Literal litEmail = (Literal)e.Item.FindControl("litEmail");
                Literal litRegDate = (Literal)e.Item.FindControl("litRegDate");
                Literal litStatus = (Literal)e.Item.FindControl("litStatus");

                if (litRegId != null) litRegId.Text = reg.RegistrationId.ToString();
                if (litEventTitle != null) litEventTitle.Text = reg.EventTitle;
                if (litName != null) litName.Text = reg.ParticipantName;
                if (litEmail != null) litEmail.Text = reg.ParticipantEmail;
                if (litRegDate != null) litRegDate.Text = reg.RegistrationDate.ToString("yyyy-MM-dd HH:mm");
                if (litStatus != null) litStatus.Text = reg.Status;
            }
        }

        protected void rptAvailableEvents_ItemDataBound(object sender, RepeaterItemEventArgs e)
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
                HyperLink hlRegisterEvent = (HyperLink)e.Item.FindControl("hlRegisterEvent");

                int regCount = emsService.GetRegistrationCountForEvent(evt.EventId);
                int remaining = Math.Max(0, evt.Capacity - regCount);

                if (litEventType != null) litEventType.Text = evt.EventType;
                if (litOrganizerName != null) litOrganizerName.Text = evt.OrganizerName;
                if (litTitle != null) litTitle.Text = evt.Title;
                if (litDescription != null) litDescription.Text = evt.Description;
                if (litEventDate != null) litEventDate.Text = evt.EventDate.ToString("yyyy-MM-dd HH:mm");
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

                    if (hlRegisterEvent != null)
                    {
                        hlRegisterEvent.Attributes["onclick"] = string.Format("openRegisterModal({0}, '{1}', {2}); return false;", evt.EventId, HttpUtility.JavaScriptStringEncode(evt.Title), evt.TicketPrice);
                        hlRegisterEvent.NavigateUrl = "#";
                    }
                }
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadAvailableEvents();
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
                int.TryParse(hdnRegisterEventId.Value, out eventId);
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
                    ShowMessage("Validation Error: Participant Name and Email are required for ticket booking.", "alert-warning");
                    return;
                }

                int regId = emsService.RegisterParticipant(eventId, user.UserId.ToString(), name, email, contact, seatsToBook);
                ShowMessage(string.Format("Success! Payment verified & {0} ticket pass(es) confirmed for '{1}'. Added to your Resident Pass list.", seatsToBook, txtRegEventTitle.Text), "alert-success");

                txtParticipantName.Text = "";
                txtParticipantEmail.Text = "";
                txtParticipantContact.Text = "";

                LoadResidentDashboard();
            }
            catch (Exception ex)
            {
                ShowMessage("Registration failed: " + ex.Message, "alert-danger");
            }
        }

        protected void btnTriggerCancel_Click(object sender, EventArgs e)
        {
            try
            {
                User user = Session["LoggedInUser"] as User;
                int regId = Convert.ToInt32(hdnCancelId.Value);
                bool success = emsService.CancelRegistration(regId, user.UserId, user.Role);
                if (success)
                {
                    ShowMessage("Registration #" + regId + " cancelled successfully.", "alert-success");
                    LoadResidentDashboard();
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Cancel error: " + ex.Message, "alert-danger");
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
