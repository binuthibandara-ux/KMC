using System;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Business;

namespace kmc
{
    public partial class AdminDashboard : System.Web.UI.Page
    {
        private EMS emsService = new EMS();

        protected void Page_Load(object sender, EventArgs e)
        {
            Response.Cache.SetCacheability(HttpCacheability.NoCache);
            Response.Cache.SetExpires(DateTime.UtcNow.AddHours(-1));
            Response.Cache.SetNoStore();

            User user = Session["LoggedInUser"] as User;
            if (user == null || user.Role != "Admin")
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                lblAdminName.Text = "<i class='fa-solid fa-user-shield me-1'></i> " + user.FullName;
                LoadDashboard();
            }
        }

        private void LoadDashboard()
        {
            try
            {
                User user = Session["LoggedInUser"] as User;

                // Load Pending Events
                List<Event> pendingList = emsService.GetPendingEvents(user.Role);
                rptPendingEvents.DataSource = pendingList;
                rptPendingEvents.DataBind();
                lblPendingCount.Text = pendingList.Count.ToString();

                // Load All Events
                List<Event> allEvents = emsService.GetAllEvents();
                rptAdminEvents.DataSource = allEvents;
                rptAdminEvents.DataBind();
                lblTotalEventsCount.Text = allEvents.Count.ToString();

                // Load Users
                List<User> usersList = emsService.GetAllUsers(user.Role);
                rptUsers.DataSource = usersList;
                rptUsers.DataBind();
                lblUsersCount.Text = usersList.Count.ToString();

                // Load Contact Inquiry Messages
                List<ContactMessage> messages = emsService.GetAllContactMessages(user.Role);
                rptContactMessages.DataSource = messages;
                rptContactMessages.DataBind();
                int unread = messages.FindAll(m => m.Status == "Unread").Count;
                lblUnreadMessagesCount.Text = unread.ToString();

                // Load City Revenue Analytics
                List<EventRevenueSummary> adminRevSummaries = emsService.GetRevenueSummaries(null);
                rptAdminRevenue.DataSource = adminRevSummaries;
                rptAdminRevenue.DataBind();

                decimal totalRevenue = 0m;
                int totalTickets = 0;
                string topEventTitle = "N/A";
                decimal maxRev = -1m;
                Dictionary<string, decimal> orgRevenueMap = new Dictionary<string, decimal>();

                foreach (var s in adminRevSummaries)
                {
                    totalRevenue += s.TotalRevenue;
                    totalTickets += s.TicketsSold;
                    if (s.TotalRevenue > maxRev)
                    {
                        maxRev = s.TotalRevenue;
                        topEventTitle = s.EventTitle;
                    }

                    if (!string.IsNullOrEmpty(s.OrganizerName))
                    {
                        if (!orgRevenueMap.ContainsKey(s.OrganizerName)) orgRevenueMap[s.OrganizerName] = 0m;
                        orgRevenueMap[s.OrganizerName] += s.TotalRevenue;
                    }
                }

                string topOrgName = "N/A";
                decimal maxOrgRev = -1m;
                foreach (var kvp in orgRevenueMap)
                {
                    if (kvp.Value > maxOrgRev)
                    {
                        maxOrgRev = kvp.Value;
                        topOrgName = kvp.Key;
                    }
                }

                lblAdminTotalRevenue.Text = string.Format("Rs. {0:N2}", totalRevenue);
                lblAdminTotalTickets.Text = totalTickets.ToString();
                lblAdminTopEvent.Text = topEventTitle;
                lblAdminTopOrganizer.Text = topOrgName;
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading dashboard: " + ex.Message, "alert-danger");
            }
        }

        protected void rptPendingEvents_ItemDataBound(object sender, RepeaterItemEventArgs e)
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
                Literal litOrganizer = (Literal)e.Item.FindControl("litOrganizer");
                HyperLink hlApprove = (HyperLink)e.Item.FindControl("hlApprove");
                HyperLink hlReject = (HyperLink)e.Item.FindControl("hlReject");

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
                if (litOrganizer != null) litOrganizer.Text = evt.OrganizerName;

                if (hlApprove != null)
                {
                    hlApprove.Attributes["onclick"] = string.Format("triggerAction('approve_event', {0}); return false;", evt.EventId);
                    hlApprove.NavigateUrl = "#";
                }
                if (hlReject != null)
                {
                    hlReject.Attributes["onclick"] = string.Format("triggerAction('reject_event', {0}); return false;", evt.EventId);
                    hlReject.NavigateUrl = "#";
                }
            }
        }

        protected void rptAdminEvents_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
            {
                Event evt = (Event)e.Item.DataItem;
                Literal litId = (Literal)e.Item.FindControl("litId");
                Literal litTitle = (Literal)e.Item.FindControl("litTitle");
                Literal litType = (Literal)e.Item.FindControl("litType");
                Literal litDate = (Literal)e.Item.FindControl("litDate");
                Literal litLocation = (Literal)e.Item.FindControl("litLocation");
                Literal litPrice = (Literal)e.Item.FindControl("litPrice");
                Literal litStatus = (Literal)e.Item.FindControl("litStatus");
                Literal litOrganizer = (Literal)e.Item.FindControl("litOrganizer");
                HyperLink hlEdit = (HyperLink)e.Item.FindControl("hlEdit");
                HyperLink hlDelete = (HyperLink)e.Item.FindControl("hlDelete");

                if (litId != null) litId.Text = evt.EventId.ToString();
                if (litTitle != null) litTitle.Text = evt.Title;
                if (litType != null) litType.Text = evt.EventType;
                if (litDate != null) litDate.Text = evt.EventDate.ToString("yyyy-MM-dd HH:mm");
                if (litLocation != null) litLocation.Text = evt.Location;
                if (litPrice != null)
                {
                    litPrice.Text = evt.TicketPrice > 0 ? "Rs. " + evt.TicketPrice.ToString("N2") : "<span class='badge bg-success'>FREE</span>";
                }
                if (litOrganizer != null) litOrganizer.Text = evt.OrganizerName;

                if (litStatus != null)
                {
                    string badgeCss = evt.Status == "Active" ? "bg-success" : (evt.Status == "Pending" ? "bg-warning text-dark" : "bg-secondary");
                    litStatus.Text = string.Format("<span class='badge {0}'>{1}</span>", badgeCss, evt.Status);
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
                    hlDelete.Attributes["onclick"] = string.Format("if(confirm('Delete event #{0}?')) triggerAction('delete_event', {0}); return false;", evt.EventId);
                    hlDelete.NavigateUrl = "#";
                }
            }
        }

        protected void rptAdminRevenue_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
            {
                EventRevenueSummary s = (EventRevenueSummary)e.Item.DataItem;
                Literal litEventId = (Literal)e.Item.FindControl("litEventId");
                Literal litTitle = (Literal)e.Item.FindControl("litTitle");
                Literal litOrganizer = (Literal)e.Item.FindControl("litOrganizer");
                Literal litType = (Literal)e.Item.FindControl("litType");
                Literal litUnitPrice = (Literal)e.Item.FindControl("litUnitPrice");
                Literal litTicketsSold = (Literal)e.Item.FindControl("litTicketsSold");
                Literal litOccupancy = (Literal)e.Item.FindControl("litOccupancy");
                Literal litGrossRevenue = (Literal)e.Item.FindControl("litGrossRevenue");
                Literal litStatus = (Literal)e.Item.FindControl("litStatus");

                if (litEventId != null) litEventId.Text = s.EventId.ToString();
                if (litTitle != null) litTitle.Text = s.EventTitle;
                if (litOrganizer != null) litOrganizer.Text = s.OrganizerName;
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

        protected void rptUsers_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
            {
                User u = (User)e.Item.DataItem;
                Literal litUserId = (Literal)e.Item.FindControl("litUserId");
                Literal litUsername = (Literal)e.Item.FindControl("litUsername");
                Literal litFullName = (Literal)e.Item.FindControl("litFullName");
                Literal litEmail = (Literal)e.Item.FindControl("litEmail");
                Literal litRole = (Literal)e.Item.FindControl("litRole");
                Literal litCreated = (Literal)e.Item.FindControl("litCreated");
                HyperLink hlPromote = (HyperLink)e.Item.FindControl("hlPromote");

                if (litUserId != null) litUserId.Text = u.UserId.ToString();
                if (litUsername != null) litUsername.Text = u.Username;
                if (litFullName != null) litFullName.Text = u.FullName;
                if (litEmail != null) litEmail.Text = u.Email;
                if (litRole != null) litRole.Text = u.Role;
                if (litCreated != null) litCreated.Text = u.CreatedAt.ToString("yyyy-MM-dd");

                if (hlPromote != null)
                {
                    if (u.Role == "Admin")
                    {
                        hlPromote.Visible = false;
                    }
                    else
                    {
                        string nextRole = (u.Role == "RegisteredUser") ? "Organizer" : "Admin";
                        hlPromote.Text = "<i class='fa-solid fa-arrow-up me-1'></i> Make " + nextRole;
                        hlPromote.Attributes["onclick"] = string.Format("if(confirm('Promote {0} to {1}?')) triggerAction('promote_{2}', {3}); return false;", u.Username, nextRole, nextRole.ToLower(), u.UserId);
                        hlPromote.NavigateUrl = "#";
                    }
                }
            }
        }

        protected void rptContactMessages_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
            {
                ContactMessage msg = (ContactMessage)e.Item.DataItem;
                Literal litMsgId = (Literal)e.Item.FindControl("litMsgId");
                Literal litSenderName = (Literal)e.Item.FindControl("litSenderName");
                Literal litSenderEmail = (Literal)e.Item.FindControl("litSenderEmail");
                Literal litSubject = (Literal)e.Item.FindControl("litSubject");
                Literal litMessageBody = (Literal)e.Item.FindControl("litMessageBody");
                Literal litDate = (Literal)e.Item.FindControl("litDate");
                Literal litStatus = (Literal)e.Item.FindControl("litStatus");
                HyperLink hlMarkRead = (HyperLink)e.Item.FindControl("hlMarkRead");
                HyperLink hlDeleteMsg = (HyperLink)e.Item.FindControl("hlDeleteMsg");

                if (litMsgId != null) litMsgId.Text = msg.MessageId.ToString();
                if (litSenderName != null) litSenderName.Text = msg.SenderName;
                if (litSenderEmail != null) litSenderEmail.Text = msg.SenderEmail;
                if (litSubject != null) litSubject.Text = msg.Subject;
                if (litMessageBody != null) litMessageBody.Text = msg.MessageBody;
                if (litDate != null) litDate.Text = msg.SubmittedAt.ToString("yyyy-MM-dd HH:mm");

                if (litStatus != null)
                {
                    string css = msg.Status == "Unread" ? "bg-warning text-dark" : "bg-secondary";
                    litStatus.Text = string.Format("<span class='badge {0}'>{1}</span>", css, msg.Status);
                }

                if (hlMarkRead != null)
                {
                    if (msg.Status == "Read")
                    {
                        hlMarkRead.Visible = false;
                    }
                    else
                    {
                        hlMarkRead.Attributes["onclick"] = string.Format("triggerAction('mark_msg_read', {0}); return false;", msg.MessageId);
                        hlMarkRead.NavigateUrl = "#";
                    }
                }

                if (hlDeleteMsg != null)
                {
                    hlDeleteMsg.Attributes["onclick"] = string.Format("if(confirm('Delete inquiry message #{0}?')) triggerAction('delete_msg', {0}); return false;", msg.MessageId);
                    hlDeleteMsg.NavigateUrl = "#";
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

                int cap = 500;
                int.TryParse(capStr, out cap);
                if (cap <= 0) cap = 500;

                decimal price = 0m;
                decimal.TryParse(priceStr, out price);

                User user = Session["LoggedInUser"] as User;
                int eventId = emsService.CreateEvent(title, desc, dateStr, loc, type, cap, price, user.UserId, user.Role);
                ShowMessage(string.Format("Admin created event '{0}' (ID: #{1}) successfully!", title, eventId), "alert-success");

                txtTitle.Text = "";
                txtDesc.Text = "";
                txtLocation.Text = "";
                txtPrice.Text = "";
                LoadDashboard();
            }
            catch (Exception ex)
            {
                ShowMessage("Error creating event: " + ex.Message, "alert-danger");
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

                int cap = 500;
                int.TryParse(capStr, out cap);

                decimal price = 0m;
                decimal.TryParse(priceStr, out price);

                User user = Session["LoggedInUser"] as User;
                int eventId = Convert.ToInt32(hdnEditEventId.Value);
                bool success = emsService.UpdateEvent(eventId, title, desc, dateStr, loc, type, cap, price, user.UserId, user.Role);
                if (success)
                {
                    ShowMessage("Event #" + eventId + " updated successfully!", "alert-success");
                    LoadDashboard();
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Update error: " + ex.Message, "alert-danger");
            }
        }

        protected void btnTriggerAction_Click(object sender, EventArgs e)
        {
            try
            {
                User user = Session["LoggedInUser"] as User;
                string action = hdnActionType.Value;
                int targetId = Convert.ToInt32(hdnActionId.Value);

                if (action == "approve_event")
                {
                    bool ok = emsService.ApproveEvent(targetId, user.Role);
                    if (ok) ShowMessage("Event #" + targetId + " approved and published to public portal!", "alert-success");
                }
                else if (action == "reject_event")
                {
                    bool ok = emsService.RejectEvent(targetId, user.Role);
                    if (ok) ShowMessage("Event #" + targetId + " has been rejected.", "alert-warning");
                }
                else if (action == "delete_event")
                {
                    bool ok = emsService.DeleteEvent(targetId, user.UserId, user.Role);
                    if (ok) ShowMessage("Event #" + targetId + " deleted successfully.", "alert-success");
                }
                else if (action == "promote_organizer")
                {
                    bool ok = emsService.UpdateUserRole(targetId, "Organizer", user.Role);
                    if (ok) ShowMessage("User #" + targetId + " promoted to Event Organizer!", "alert-success");
                }
                else if (action == "promote_admin")
                {
                    bool ok = emsService.UpdateUserRole(targetId, "Admin", user.Role);
                    if (ok) ShowMessage("User #" + targetId + " promoted to Administrator!", "alert-success");
                }
                else if (action == "mark_msg_read")
                {
                    bool ok = emsService.MarkMessageAsRead(targetId, user.Role);
                    if (ok) ShowMessage("Contact inquiry message #" + targetId + " marked as Read.", "alert-success");
                }
                else if (action == "delete_msg")
                {
                    bool ok = emsService.DeleteContactMessage(targetId, user.Role);
                    if (ok) ShowMessage("Contact inquiry message #" + targetId + " deleted from database.", "alert-success");
                }

                LoadDashboard();
            }
            catch (Exception ex)
            {
                ShowMessage("Action error: " + ex.Message, "alert-danger");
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
