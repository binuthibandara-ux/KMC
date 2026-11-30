using System;
using System.Collections.Generic;
using System.Web.Services;
using Business;

namespace kmc
{
    [WebService(Namespace = "http://kandy.gov.lk/services/ems")]
    [WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
    [System.ComponentModel.ToolboxItem(false)]
    [System.Web.Script.Services.ScriptService]
    public class EMS : System.Web.Services.WebService
    {
        private EventManager eventManager = new EventManager();
        private UserManager userManager = new UserManager();
        private RegistrationManager registrationManager = new RegistrationManager();
        private ContactManager contactManager = new ContactManager();

        [WebMethod(Description = "Authenticate any user account (Admin, Organizer, or RegisteredUser).")]
        public User AuthenticateUser(string username, string password)
        {
            return userManager.Authenticate(username, password);
        }

        [WebMethod(Description = "Register a new user account (Role: RegisteredUser or Organizer).")]
        public int RegisterUser(string username, string password, string fullName, string email, string role)
        {
            User u = new User
            {
                Username = username,
                Password = password,
                FullName = fullName,
                Email = email,
                Role = string.IsNullOrEmpty(role) ? "RegisteredUser" : role
            };
            return userManager.RegisterUser(u);
        }

        [WebMethod(Description = "Retrieve all registered user accounts (Admin only).")]
        public List<User> GetAllUsers(string requestingRole)
        {
            return userManager.GetAllUsers(requestingRole);
        }

        [WebMethod(Description = "Update a user's role (Admin only).")]
        public bool UpdateUserRole(int userId, string newRole, string requestingRole)
        {
            return userManager.UpdateUserRole(userId, newRole, requestingRole);
        }

        [WebMethod(Description = "Retrieve all registered KMC events.")]
        public List<Event> GetAllEvents()
        {
            return eventManager.GetAllEvents();
        }

        [WebMethod(Description = "Retrieve all pending events awaiting Admin approval.")]
        public List<Event> GetPendingEvents(string requestingRole)
        {
            return eventManager.GetPendingEvents(requestingRole);
        }

        [WebMethod(Description = "Approve a pending event to make it public (Admin only).")]
        public bool ApproveEvent(int eventId, string requestingRole)
        {
            return eventManager.ApproveEvent(eventId, requestingRole);
        }

        [WebMethod(Description = "Reject a pending event (Admin only).")]
        public bool RejectEvent(int eventId, string requestingRole)
        {
            return eventManager.RejectEvent(eventId, requestingRole);
        }

        [WebMethod(Description = "Search events by keyword, type, and date range.")]
        public List<Event> SearchEvents(string keyword, string eventType, string startDateStr, string endDateStr)
        {
            DateTime? startDate = null;
            DateTime? endDate = null;
            DateTime sDate, eDate;

            if (!string.IsNullOrEmpty(startDateStr) && DateTime.TryParse(startDateStr, out sDate)) startDate = sDate;
            if (!string.IsNullOrEmpty(endDateStr) && DateTime.TryParse(endDateStr, out eDate)) endDate = eDate;

            return eventManager.SearchEvents(keyword, eventType, startDate, endDate);
        }

        [WebMethod(Description = "Get details of a specific event by ID.")]
        public Event GetEventById(int eventId)
        {
            return eventManager.GetEventById(eventId);
        }

        [WebMethod(Description = "Retrieve event revenue analytics summaries.")]
        public List<EventRevenueSummary> GetRevenueSummaries(int? organizerId)
        {
            return eventManager.GetRevenueSummaries(organizerId);
        }

        [WebMethod(Description = "Create a new event with ticket price (Admin and Organizers only).")]
        public int CreateEvent(string title, string description, string eventDateStr, string location, string eventType, int capacity, decimal ticketPrice, int organizerId, string requestingRole)
        {
            DateTime eventDate;
            if (!DateTime.TryParse(eventDateStr, out eventDate))
            {
                throw new ArgumentException("Invalid event date format.");
            }

            Event evt = new Event
            {
                Title = title,
                Description = description,
                EventDate = eventDate,
                Location = location,
                EventType = eventType,
                Capacity = capacity,
                TicketPrice = ticketPrice,
                OrganizerId = organizerId
            };

            return eventManager.CreateEvent(evt, requestingRole);
        }

        [WebMethod(Description = "Update an event. Admin can update any event; Organizer can update their own.")]
        public bool UpdateEvent(int eventId, string title, string description, string eventDateStr, string location, string eventType, int capacity, decimal ticketPrice, int requestingUserId, string requestingRole)
        {
            DateTime eventDate;
            if (!DateTime.TryParse(eventDateStr, out eventDate))
            {
                throw new ArgumentException("Invalid event date format.");
            }

            Event evt = new Event
            {
                EventId = eventId,
                Title = title,
                Description = description,
                EventDate = eventDate,
                Location = location,
                EventType = eventType,
                Capacity = capacity,
                TicketPrice = ticketPrice
            };

            return eventManager.UpdateEvent(evt, requestingUserId, requestingRole);
        }

        [WebMethod(Description = "Delete an event. Admin can delete any event; Organizer can delete their own.")]
        public bool DeleteEvent(int eventId, int requestingUserId, string requestingRole)
        {
            return eventManager.DeleteEvent(eventId, requestingUserId, requestingRole);
        }

        [WebMethod(Description = "Register a participant for an event with specified seat count (Supports Guest & RegisteredUser).")]
        public int RegisterParticipant(int eventId, string userIdStr, string participantName, string participantEmail, string contactNumber, int seatsToBook = 1)
        {
            int? userId = null;
            int parsedId;
            if (!string.IsNullOrEmpty(userIdStr) && int.TryParse(userIdStr, out parsedId))
            {
                userId = parsedId;
            }

            return registrationManager.RegisterParticipant(eventId, userId, participantName, participantEmail, contactNumber, seatsToBook);
        }

        [WebMethod(Description = "Check if a resident user is registered for an event.")]
        public bool IsUserRegisteredForEvent(int eventId, int userId)
        {
            return registrationManager.IsUserRegisteredForEvent(eventId, userId);
        }

        [WebMethod(Description = "Get confirmed registration count for an event.")]
        public int GetRegistrationCountForEvent(int eventId)
        {
            return registrationManager.GetRegistrationCountForEvent(eventId);
        }

        [WebMethod(Description = "Get all registrations for a specific event.")]
        public List<Registration> GetRegistrationsByEvent(int eventId)
        {
            return registrationManager.GetRegistrationsByEvent(eventId);
        }

        [WebMethod(Description = "Get registrations for a logged-in RegisteredUser.")]
        public List<Registration> GetRegistrationsByUser(int userId)
        {
            return registrationManager.GetRegistrationsByUser(userId);
        }

        [WebMethod(Description = "Cancel a registration (Admin or the registered user).")]
        public bool CancelRegistration(int registrationId, int requestingUserId, string requestingRole)
        {
            return registrationManager.CancelRegistration(registrationId, requestingUserId, requestingRole);
        }

        [WebMethod(Description = "Save a contact inquiry message into the database.")]
        public int SaveContactMessage(string senderName, string senderEmail, string subject, string messageBody)
        {
            return contactManager.SaveContactMessage(senderName, senderEmail, subject, messageBody);
        }

        [WebMethod(Description = "Retrieve all contact inquiry messages (Admin only).")]
        public List<ContactMessage> GetAllContactMessages(string requestingRole)
        {
            return contactManager.GetAllContactMessages(requestingRole);
        }

        [WebMethod(Description = "Mark a contact inquiry message as read (Admin only).")]
        public bool MarkMessageAsRead(int messageId, string requestingRole)
        {
            return contactManager.MarkMessageAsRead(messageId, requestingRole);
        }

        [WebMethod(Description = "Delete a contact inquiry message (Admin only).")]
        public bool DeleteContactMessage(int messageId, string requestingRole)
        {
            return contactManager.DeleteMessage(messageId, requestingRole);
        }

        [WebMethod(Description = "Ping service health check.")]
        public string HealthCheck()
        {
            return "KMC EMS Web Service is online and operational. Roles supported: Admin, Organizer, RegisteredUser, Guest. Server Time: " + DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss");
        }
    }
}
