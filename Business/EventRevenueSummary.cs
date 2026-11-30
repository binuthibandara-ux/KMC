using System;

namespace Business
{
    public class EventRevenueSummary
    {
        public int EventId { get; set; }
        public string EventTitle { get; set; }
        public string EventType { get; set; }
        public string OrganizerName { get; set; }
        public decimal TicketPrice { get; set; }
        public int TicketsSold { get; set; }
        public int Capacity { get; set; }
        public decimal TotalRevenue { get; set; }
        public double OccupancyPercentage { get; set; }
        public string Status { get; set; }
    }
}
