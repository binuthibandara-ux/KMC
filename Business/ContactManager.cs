using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using DataAccess;

namespace Business
{
    public class ContactManager
    {
        private DB_Operations dbOps = new DB_Operations();

        public int SaveContactMessage(string senderName, string senderEmail, string subject, string messageBody)
        {
            if (string.IsNullOrWhiteSpace(senderName)) throw new ArgumentException("Sender name is required.");
            if (string.IsNullOrWhiteSpace(senderEmail)) throw new ArgumentException("Sender email is required.");
            if (string.IsNullOrWhiteSpace(messageBody)) throw new ArgumentException("Message details are required.");

            string query = @"INSERT INTO dbo.ContactMessages (SenderName, SenderEmail, Subject, MessageBody, SubmittedAt, Status)
                            VALUES (@SenderName, @SenderEmail, @Subject, @MessageBody, GETDATE(), 'Unread');
                            SELECT SCOPE_IDENTITY();";

            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@SenderName", senderName.Trim()),
                new SqlParameter("@SenderEmail", senderEmail.Trim()),
                new SqlParameter("@Subject", string.IsNullOrWhiteSpace(subject) ? "General Inquiry" : subject.Trim()),
                new SqlParameter("@MessageBody", messageBody.Trim())
            };

            object result = dbOps.ExeScalar(query, parameters);
            return Convert.ToInt32(result);
        }

        public List<ContactMessage> GetAllContactMessages(string requestingRole)
        {
            if (requestingRole != "Admin")
            {
                throw new UnauthorizedAccessException("Permission denied. Only Administrators can view contact inquiry messages.");
            }

            List<ContactMessage> list = new List<ContactMessage>();
            string query = @"SELECT MessageId, SenderName, SenderEmail, Subject, MessageBody, SubmittedAt, Status 
                            FROM dbo.ContactMessages 
                            ORDER BY SubmittedAt DESC";

            DataTable dt = dbOps.ExeReader(query);
            foreach (DataRow row in dt.Rows)
            {
                list.Add(new ContactMessage
                {
                    MessageId = Convert.ToInt32(row["MessageId"]),
                    SenderName = row["SenderName"].ToString(),
                    SenderEmail = row["SenderEmail"].ToString(),
                    Subject = row["Subject"].ToString(),
                    MessageBody = row["MessageBody"].ToString(),
                    SubmittedAt = Convert.ToDateTime(row["SubmittedAt"]),
                    Status = row["Status"].ToString()
                });
            }
            return list;
        }

        public bool MarkMessageAsRead(int messageId, string requestingRole)
        {
            if (requestingRole != "Admin")
            {
                throw new UnauthorizedAccessException("Permission denied. Only Administrators can update message statuses.");
            }

            string query = "UPDATE dbo.ContactMessages SET Status = 'Read' WHERE MessageId = @MessageId";
            SqlParameter[] parameters = new SqlParameter[] { new SqlParameter("@MessageId", messageId) };
            return dbOps.ExeNonQuery(query, parameters) > 0;
        }

        public bool DeleteMessage(int messageId, string requestingRole)
        {
            if (requestingRole != "Admin")
            {
                throw new UnauthorizedAccessException("Permission denied. Only Administrators can delete contact messages.");
            }

            string query = "DELETE FROM dbo.ContactMessages WHERE MessageId = @MessageId";
            SqlParameter[] parameters = new SqlParameter[] { new SqlParameter("@MessageId", messageId) };
            return dbOps.ExeNonQuery(query, parameters) > 0;
        }
    }
}
