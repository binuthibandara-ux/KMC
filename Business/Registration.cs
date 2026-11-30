using System;

namespace Business
{
    public class Registration
    {
        public int RegistrationId { get; set; }
        public int EventId { get; set; }
        public int? UserId { get; set; } // Nullable: NULL for Guest, Populated for RegisteredUser
        public string EventTitle { get; set; }
        public string ParticipantName { get; set; }
        public string ParticipantEmail { get; set; }
        public string ContactNumber { get; set; }
        public DateTime RegistrationDate { get; set; }
        public string Status { get; set; }
    }
}
