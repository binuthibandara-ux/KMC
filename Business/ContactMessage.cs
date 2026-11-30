using System;

namespace Business
{
    public class ContactMessage
    {
        public int MessageId { get; set; }
        public string SenderName { get; set; }
        public string SenderEmail { get; set; }
        public string Subject { get; set; }
        public string MessageBody { get; set; }
        public DateTime SubmittedAt { get; set; }
        public string Status { get; set; }
    }
}
