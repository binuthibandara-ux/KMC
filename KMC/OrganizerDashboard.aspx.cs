using System;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Business;

namespace kmc
{
    public partial class OrganizerDashboard : System.Web.UI.Page
    {
        private EMS emsService = new EMS();

        protected void Page_Load(object sender, EventArgs e)
        {
            Response.Cache.SetCacheability(HttpCacheability.NoCache);
            Response.Cache.SetExpires(DateTime.UtcNow.AddHours(-1));
            Response.Cache.SetNoStore();

            User user = Session["LoggedInUser"] as User;
            if (user == null || (user.Role != "Organizer" && user.Role != "Admin"))
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                lblOrganizerName.Text = "<i class='fa-solid fa-user-check me-1'></i> " + user.FullName;
                LoadOrganizerDashboard(true);
            }
        }

        private void LoadOrganizerDashboard(bool populateDropdown = false)
        {
            try
            {
                User user = Session["LoggedInUser"] as User;
                List<Event> allEvents = emsService.GetAllEvents();
                List<Event> myEvents = new List<Event>();
                int activeCount = 0;
                int pendingCount = 0;

                foreach (Event evt in allEvents)
                {
                    if (evt.OrganizerId == user.UserId || user.Role == "Admin")
                    {
                        myEvents.Add(evt);
                        if (evt.Status == "Active") activeCount++;
                        else if (evt.Status == "Pending") pendingCount++;
                    }
                }

                rptOrganizerEvents.DataSource = myEvents;
                rptOrganizerEvents.DataBind();

                lblTotalEvents.Text = myEvents.Count.ToString();
                lblActiveEvents.Text = activeCount.ToString();
                lblPendingEvents.Text = pendingCount.ToString();

                if (populateDropdown)
                {
                    string currentVal = ddlFilterEvent.SelectedValue;
                    ddlFilterEvent.Items.Clear();
                    ddlFilterEvent.Items.Add(new ListItem("All Organized Events (Master Roster)", "All"));
                    foreach (Event evt in myEvents)
                    {
                        ddlFilterEvent.Items.Add(new ListItem(string.Format("[#{0}] {1}", evt.EventId, evt.Title), evt.EventId.ToString()));
                    }

                    if (!string.IsNullOrEmpty(currentVal) && ddlFilterEvent.Items.FindByValue(currentVal) != null)
                    {
                        ddlFilterEvent.SelectedValue = currentVal;
                    }
                }

                ApplyRosterFilter(myEvents);

                // Revenue Analytics
                List<EventRevenueSummary> revSummaries = emsService.GetRevenueSummaries(user.UserId);
                rptOrganizerRevenue.DataSource = revSummaries;
                rptOrganizerRevenue.DataBind();

                decimal totalRevenue = 0m;
                int totalTickets = 0;
                string topEventTitle = "N/A";
                decimal maxRev = -1m;

                foreach (var s in revSummaries)
                {
                    totalRevenue += s.TotalRevenue;
                    totalTickets += s.TicketsSold;
                    if (s.TotalRevenue > maxRev)
                    {
                        maxRev = s.TotalRevenue;
                        topEventTitle = s.EventTitle;
                    }
                }

                lblOrganizerTotalRevenue.Text = string.Format("Rs. {0:N2}", totalRevenue);
                lblOrganizerTicketsSold.Text = totalTickets.ToString();
                lblOrganizerTopEvent.Text = topEventTitle;
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading dashboard: " + ex.Message, "alert-danger");
            }
        }

        private void ApplyRosterFilter(List<Event> myEvents = null)
        {
            User user = Session["LoggedInUser"] as User;
            if (myEvents == null)
            {
                List<Event> allEvents = emsService.GetAllEvents();
                myEvents = new List<Event>();
                foreach (Event evt in allEvents)
                {
                    if (evt.OrganizerId == user.UserId || user.Role == "Admin")
                    {
                        myEvents.Add(evt);
                    }
                }
            }

            string filterVal = ddlFilterEvent.SelectedValue;
            List<Registration> roster = new List<Registration>();

            if (filterVal == "All" || string.IsNullOrEmpty(filterVal))
            {
                foreach (Event evt in myEvents)
                {
                    roster.AddRange(emsService.GetRegistrationsByEvent(evt.EventId));
                }
            }
            else
            {
                int selectedEventId = Convert.ToInt32(filterVal);
                roster = emsService.GetRegistrationsByEvent(selectedEventId);
            }

            rptMasterRoster.DataSource = roster;
            rptMasterRoster.DataBind();

            lblTotalRegistrations.Text = roster.Count.ToString();
        }

        protected void ddlFilterEvent_SelectedIndexChanged(object sender, EventArgs e)
        {
            hdnActiveTab.Value = "roster-panel";
            ApplyRosterFilter();
        }

        protected void btnTriggerFilterEvent_Click(object sender, EventArgs e)
        {
            hdnActiveTab.Value = "roster-panel";
            ApplyRosterFilter();
        }

        protected void rptOrganizerEvents_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
            {
                Event evt = (Event)e.Item.DataItem;
                Literal litId = (Literal)e.Item.FindControl("litId");
                Literal litTitle = (Literal)e.Item.FindControl("litTitle");
                Literal litType = (Literal)e.Item.FindControl("litType");
                Literal litDate = (Literal)e.Item.FindControl("litDate");
                Literal litLocation = (Literal)e.Item.FindControl("litLocation");
                Literal litCapacity = (Literal)e.Item.FindControl("litCapacity");
                Literal litPrice = (Literal)e.Item.FindControl("litPrice");
                Literal litStatus = (Literal)e.Item.FindControl("litStatus");
                Literal litAttendeeCount = (Literal)e.Item.FindControl("litAttendeeCount");
                HyperLink hlViewAttendees = (HyperLink)e.Item.FindControl("hlViewAttendees");
                HyperLink hlEdit = (HyperLink)e.Item.FindControl("hlEdit");
                HyperLink hlDelete = (HyperLink)e.Item.FindControl("hlDelete");

                List<Registration> eventRegs = emsService.GetRegistrationsByEvent(evt.EventId);
                int regCount = eventRegs != null ? eventRegs.Count : 0;

                if (litId != null) litId.Text = evt.EventId.ToString();
                if (litTitle != null) litTitle.Text = evt.Title;
                if (litType != null) litType.Text = evt.EventType;
                if (litDate != null) litDate.Text = evt.EventDate.ToString("yyyy-MM-dd HH:mm");
                if (litLocation != null) litLocation.Text = evt.Location;
                if (litCapacity != null) litCapacity.Text = evt.Capacity.ToString();
                if (litPrice != null)
                {
                    litPrice.Text = evt.TicketPrice > 0 ? "Rs. " + evt.TicketPrice.ToString("N2") : "<span class='badge bg-success'>FREE</span>";
                }
                if (litAttendeeCount != null) litAttendeeCount.Text = regCount.ToString();

                if (litStatus != null)
                {
                    string badgeCss = evt.Status == "Active" ? "bg-success" : (evt.Status == "Pending" ? "bg-warning text-dark" : "bg-danger");
                    litStatus.Text = string.Format("<span class='badge {0}'>{1}</span>", badgeCss, evt.Status);
                }

                if (hlViewAttendees != null)
                {
                    hlViewAttendees.Attributes["onclick"] = string.Format("filterByEventId('{0}'); return false;", evt.EventId);
                    hlViewAttendees.NavigateUrl = "#";
                }

                if (hlEdit != null)
                {
                    string dateIso = evt.EventDate.ToString("yyyy-MM-ddTHH:mm");
                    hlEdit.Attributes["onclick"] = string.Format(
                        "openEditModal({0}, '{1}', '{2}', '{3}', '{4}', '{5}', {6}, {7}); return false;",
                        evt.EventId,
                        HttpUtility.JavaScriptStringEncode(evt.Title),
                        HttpUtility.JavaScriptStringEncode(evt.Description),
                        dateIso,
                        HttpUtility.JavaScriptStringEncode(evt.EventType),
                        HttpUtility.JavaScriptStringEncode(evt.Location),
                        evt.Capacity,
                        evt.TicketPrice
                    );
                    hlEdit.NavigateUrl = "#";
                }

                if (hlDelete != null)
                {
                    hlDelete.Attributes["onclick"] = string.Format("deleteEvent({0}); return false;", evt.EventId);
                    hlDelete.NavigateUrl = "#";
                }
            }
        }

        protected void rptOrganizerRevenue_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
            {
                EventRevenueSummary s = (EventRevenueSummary)e.Item.DataItem;
                Literal litEventId = (Literal)e.Item.FindControl("litEventId");
                Literal litTitle = (Literal)e.Item.FindControl("litTitle");
                Literal litType = (Literal)e.Item.FindControl("litType");
                Literal litUnitPrice = (Literal)e.Item.FindControl("litUnitPrice");
                Literal litTicketsSold = (Literal)e.Item.FindControl("litTicketsSold");
                Literal litOccupancy = (Literal)e.Item.FindControl("litOccupancy");
                Literal litGrossRevenue = (Literal)e.Item.FindControl("litGrossRevenue");
                Literal litStatus = (Literal)e.Item.FindControl("litStatus");

                if (litEventId != null) litEventId.Text = s.EventId.ToString();
                if (litTitle != null) litTitle.Text = s.EventTitle;
                if (litType != null) litType.Text = s.EventType;
                if (litUnitPrice != null) litUnitPrice.Text = s.TicketPrice > 0 ? "Rs. " + s.TicketPrice.ToString("N2") : "<span class='badge bg-success'>FREE</span>";
                if (litTicketsSold != null) litTicketsSold.Text = s.TicketsSold.ToString();
                if (litOccupancy != null) litOccupancy.Text = string.Format("{0}% ({1}/{2})", s.OccupancyPercentage, s.TicketsSold, s.Capacity);
                if (litGrossRevenue != null) litGrossRevenue.Text = string.Format("Rs. {0:N2}", s.TotalRevenue);
                if (litStatus != null)
                {
                    string css = s.Status == "Active" ? "bg-success" : (s.Status == "Pending" ? "bg-warning text-dark" : "bg-secondary");
                    litStatus.Text = string.Format("<span class='badge {0}'>{1}</span>", css, s.Status);
                }
            }
        }

        protected void rptMasterRoster_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
            {
                Registration reg = (Registration)e.Item.DataItem;
                Literal litRegId = (Literal)e.Item.FindControl("litRegId");
                Literal litEventTitle = (Literal)e.Item.FindControl("litEventTitle");
                Literal litName = (Literal)e.Item.FindControl("litName");
                Literal litEmail = (Literal)e.Item.FindControl("litEmail");
                Literal litContact = (Literal)e.Item.FindControl("litContact");
                Literal litRegDate = (Literal)e.Item.FindControl("litRegDate");
                Literal litUserType = (Literal)e.Item.FindControl("litUserType");

                if (litRegId != null) litRegId.Text = reg.RegistrationId.ToString();
                if (litEventTitle != null) litEventTitle.Text = reg.EventTitle;
                if (litName != null) litName.Text = reg.ParticipantName;
                if (litEmail != null) litEmail.Text = reg.ParticipantEmail;
                if (litContact != null) litContact.Text = reg.ContactNumber;
                if (litRegDate != null) litRegDate.Text = reg.RegistrationDate.ToString("yyyy-MM-dd HH:mm");
                if (litUserType != null)
                {
                    litUserType.Text = reg.UserId.HasValue ? "<span class='badge bg-info text-dark'>Registered User</span>" : "<span class='badge bg-secondary'>Guest</span>";
                }
            }
        }

        protected void btnSaveEvent_Click(object sender, EventArgs e)
        {
            try
            {
                string title = txtTitle.Text.Trim();
                string desc = txtDesc.Text.Trim();
                string dateStr = txtDate.Text;
                string type = ddlType.SelectedValue;
                string loc = txtLocation.Text.Trim();
                string capStr = txtCapacity.Text.Trim();
                string priceStr = txtPrice.Text.Trim();

                if (string.IsNullOrEmpty(title) || string.IsNullOrEmpty(desc) || string.IsNullOrEmpty(dateStr) || string.IsNullOrEmpty(loc))
                {
                    ShowMessage("Validation Error: Title, Description, Date/Time, and Location are required fields.", "alert-warning");
                    return;
                }

                int cap = 100;
                int.TryParse(capStr, out cap);
                if (cap <= 0) cap = 100;

                decimal price = 0m;
                decimal.TryParse(priceStr, out price);

                User user = Session["LoggedInUser"] as User;
                int eventId = emsService.CreateEvent(title, desc, dateStr, loc, type, cap, price, user.UserId, user.Role);
                ShowMessage(string.Format("Event '{0}' submitted successfully (ID: #{1})! Sent to KMC Administrator for review.", title, eventId), "alert-success");

                txtTitle.Text = "";
                txtDesc.Text = "";
                txtLocation.Text = "";
                txtPrice.Text = "";
                LoadOrganizerDashboard(true);
            }
            catch (Exception ex)
            {
                ShowMessage("Error submitting event: " + ex.Message, "alert-danger");
            }
        }

        protected void btnUpdateEvent_Click(object sender, EventArgs e)
        {
            try
            {
                string title = txtEditTitle.Text.Trim();
                string desc = txtEditDesc.Text.Trim();
                string dateStr = txtEditDate.Text;
                string type = ddlEditType.SelectedValue;
                string loc = txtEditLocation.Text.Trim();
                string capStr = txtEditCapacity.Text.Trim();
                string priceStr = txtEditPrice.Text.Trim();

                if (string.IsNullOrEmpty(title) || string.IsNullOrEmpty(desc) || string.IsNullOrEmpty(dateStr) || string.IsNullOrEmpty(loc))
                {
                    ShowMessage("Validation Error: Title, Description, Date/Time, and Location are required fields.", "alert-warning");
                    return;
                }

                int cap = 100;
                int.TryParse(capStr, out cap);

                decimal price = 0m;
                decimal.TryParse(priceStr, out price);

                User user = Session["LoggedInUser"] as User;
                int eventId = Convert.ToInt32(hdnEditEventId.Value);
                bool success = emsService.UpdateEvent(eventId, title, desc, dateStr, loc, type, cap, price, user.UserId, user.Role);
                if (success)
                {
                    ShowMessage(string.Format("Event #{0} updated successfully! Modified details re-submitted to KMC Administrator for approval.", eventId), "alert-warning");
                    LoadOrganizerDashboard(true);
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Update error: " + ex.Message, "alert-danger");
            }
        }

        protected void btnTriggerDelete_Click(object sender, EventArgs e)
        {
            try
            {
                User user = Session["LoggedInUser"] as User;
                int eventId = Convert.ToInt32(hdnDeleteId.Value);
                bool success = emsService.DeleteEvent(eventId, user.UserId, user.Role);
                if (success)
                {
                    ShowMessage("Event #" + eventId + " deleted successfully.", "alert-success");
                    LoadOrganizerDashboard(true);
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Delete error: " + ex.Message, "alert-danger");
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
