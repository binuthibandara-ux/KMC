using System;

namespace Business
{
    public class Event
    {
        public int EventId { get; set; }
        public string Title { get; set; }
        public string Description { get; set; }
        public DateTime EventDate { get; set; }
        public string Location { get; set; }
        public string EventType { get; set; }
        public int Capacity { get; set; }
        public decimal TicketPrice { get; set; }
        public int OrganizerId { get; set; }
        public string OrganizerName { get; set; }
        public string Status { get; set; }
        public DateTime CreatedAt { get; set; }
    }
}
