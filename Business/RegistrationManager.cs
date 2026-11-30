using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using DataAccess;

namespace Business
{
    public class RegistrationManager
    {
        private DB_Operations dbOps = new DB_Operations();
        private EventManager eventManager = new EventManager();

        public int RegisterParticipant(int eventId, int? userId, string participantName, string participantEmail, string contactNumber, int seatsToBook = 1)
        {
            if (string.IsNullOrWhiteSpace(participantName) || string.IsNullOrWhiteSpace(participantEmail))
            {
                throw new ArgumentException("Participant name and email are required.");
            }

            if (seatsToBook < 1) seatsToBook = 1;

            Event evt = eventManager.GetEventById(eventId);
            if (evt == null)
            {
                throw new InvalidOperationException("Event does not exist.");
            }

            int currentRegistrations = GetRegistrationCountForEvent(eventId);
            if (currentRegistrations + seatsToBook > evt.Capacity)
            {
                int remaining = evt.Capacity - currentRegistrations;
                throw new InvalidOperationException(string.Format("Registration failed: Only {0} seat(s) remaining for this event.", Math.Max(0, remaining)));
            }

            int lastRegId = 0;
            for (int i = 1; i <= seatsToBook; i++)
            {
                string name = (seatsToBook > 1) ? string.Format("{0} (Seat {1}/{2})", participantName, i, seatsToBook) : participantName;

                string query = @"INSERT INTO dbo.Registrations (EventId, UserId, ParticipantName, ParticipantEmail, ContactNumber, Status)
                                VALUES (@EventId, @UserId, @ParticipantName, @ParticipantEmail, @ContactNumber, 'Confirmed');
                                SELECT SCOPE_IDENTITY();";

                SqlParameter[] parameters = new SqlParameter[]
                {
                    new SqlParameter("@EventId", eventId),
                    new SqlParameter("@UserId", (object)userId ?? DBNull.Value),
                    new SqlParameter("@ParticipantName", name),
                    new SqlParameter("@ParticipantEmail", participantEmail),
                    new SqlParameter("@ContactNumber", contactNumber ?? "")
                };

                object result = dbOps.ExeScalar(query, parameters);
                lastRegId = Convert.ToInt32(result);
            }

            return lastRegId;
        }

        public bool IsUserRegisteredForEvent(int eventId, int userId)
        {
            string query = "SELECT COUNT(*) FROM dbo.Registrations WHERE EventId = @EventId AND UserId = @UserId AND Status = 'Confirmed'";
            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@EventId", eventId),
                new SqlParameter("@UserId", userId)
            };

            int count = Convert.ToInt32(dbOps.ExeScalar(query, parameters));
            return count > 0;
        }

        public List<Registration> GetRegistrationsByEvent(int eventId)
        {
            List<Registration> list = new List<Registration>();
            string query = @"SELECT r.RegistrationId, r.EventId, r.UserId, e.Title AS EventTitle, 
                                   r.ParticipantName, r.ParticipantEmail, r.ContactNumber, 
                                   r.RegistrationDate, r.Status 
                            FROM dbo.Registrations r
                            INNER JOIN dbo.Events e ON r.EventId = e.EventId
                            WHERE r.EventId = @EventId
                            ORDER BY r.RegistrationDate DESC";

            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@EventId", eventId)
            };

            DataTable dt = dbOps.ExeReader(query, parameters);
            foreach (DataRow row in dt.Rows)
            {
                list.Add(MapRowToRegistration(row));
            }
            return list;
        }

        public List<Registration> GetRegistrationsByUser(int userId)
        {
            List<Registration> list = new List<Registration>();
            string query = @"SELECT r.RegistrationId, r.EventId, r.UserId, e.Title AS EventTitle, 
                                   r.ParticipantName, r.ParticipantEmail, r.ContactNumber, 
                                   r.RegistrationDate, r.Status 
                            FROM dbo.Registrations r
                            INNER JOIN dbo.Events e ON r.EventId = e.EventId
                            WHERE r.UserId = @UserId
                            ORDER BY r.RegistrationDate DESC";

            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@UserId", userId)
            };

            DataTable dt = dbOps.ExeReader(query, parameters);
            foreach (DataRow row in dt.Rows)
            {
                list.Add(MapRowToRegistration(row));
            }
            return list;
        }

        public bool CancelRegistration(int registrationId, int requestingUserId, string requestingRole)
        {
            string queryCheck = "SELECT UserId FROM dbo.Registrations WHERE RegistrationId = @RegistrationId";
            SqlParameter[] pCheck = new SqlParameter[] { new SqlParameter("@RegistrationId", registrationId) };
            object result = dbOps.ExeScalar(queryCheck, pCheck);

            if (result == null) return false;

            int? ownerUserId = result != DBNull.Value ? Convert.ToInt32(result) : (int?)null;

            if (requestingRole != "Admin" && ownerUserId != requestingUserId)
            {
                throw new UnauthorizedAccessException("Permission denied. You can only cancel your own registrations.");
            }

            string query = "UPDATE dbo.Registrations SET Status = 'Cancelled' WHERE RegistrationId = @RegistrationId";
            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@RegistrationId", registrationId)
            };

            return dbOps.ExeNonQuery(query, parameters) > 0;
        }

        public int GetRegistrationCountForEvent(int eventId)
        {
            string query = "SELECT COUNT(*) FROM dbo.Registrations WHERE EventId = @EventId AND Status = 'Confirmed'";
            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@EventId", eventId)
            };

            object result = dbOps.ExeScalar(query, parameters);
            return Convert.ToInt32(result);
        }

        private Registration MapRowToRegistration(DataRow row)
        {
            return new Registration
            {
                RegistrationId = Convert.ToInt32(row["RegistrationId"]),
                EventId = Convert.ToInt32(row["EventId"]),
                UserId = row["UserId"] != DBNull.Value ? Convert.ToInt32(row["UserId"]) : (int?)null,
                EventTitle = row["EventTitle"].ToString(),
                ParticipantName = row["ParticipantName"].ToString(),
                ParticipantEmail = row["ParticipantEmail"].ToString(),
                ContactNumber = row["ContactNumber"].ToString(),
                RegistrationDate = Convert.ToDateTime(row["RegistrationDate"]),
                Status = row["Status"].ToString()
            };
        }
    }
}
