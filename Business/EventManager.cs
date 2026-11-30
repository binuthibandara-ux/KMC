using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using DataAccess;

namespace Business
{
    public class EventManager
    {
        private DB_Operations dbOps = new DB_Operations();

        public List<Event> GetAllEvents()
        {
            List<Event> events = new List<Event>();
            string query = @"SELECT e.EventId, e.Title, e.Description, e.EventDate, e.Location, 
                                   e.EventType, e.Capacity, e.TicketPrice, e.OrganizerId, u.FullName AS OrganizerName, 
                                   e.Status, e.CreatedAt 
                            FROM dbo.Events e
                            INNER JOIN dbo.Users u ON e.OrganizerId = u.UserId
                            ORDER BY e.EventDate ASC";

            DataTable dt = dbOps.ExeReader(query);
            foreach (DataRow row in dt.Rows)
            {
                events.Add(MapDataRowToEvent(row));
            }
            return events;
        }

        public List<Event> GetPendingEvents(string requestingRole)
        {
            if (requestingRole != "Admin")
            {
                throw new UnauthorizedAccessException("Permission denied. Only Administrators can view pending event approvals.");
            }

            List<Event> events = new List<Event>();
            string query = @"SELECT e.EventId, e.Title, e.Description, e.EventDate, e.Location, 
                                   e.EventType, e.Capacity, e.TicketPrice, e.OrganizerId, u.FullName AS OrganizerName, 
                                   e.Status, e.CreatedAt 
                            FROM dbo.Events e
                            INNER JOIN dbo.Users u ON e.OrganizerId = u.UserId
                            WHERE e.Status = 'Pending'
                            ORDER BY e.CreatedAt DESC";

            DataTable dt = dbOps.ExeReader(query);
            foreach (DataRow row in dt.Rows)
            {
                events.Add(MapDataRowToEvent(row));
            }
            return events;
        }

        public List<Event> SearchEvents(string keyword, string eventType, DateTime? startDate, DateTime? endDate)
        {
            List<Event> events = new List<Event>();
            string query = @"SELECT e.EventId, e.Title, e.Description, e.EventDate, e.Location, 
                                   e.EventType, e.Capacity, e.TicketPrice, e.OrganizerId, u.FullName AS OrganizerName, 
                                   e.Status, e.CreatedAt 
                            FROM dbo.Events e
                            INNER JOIN dbo.Users u ON e.OrganizerId = u.UserId
                            WHERE e.Status = 'Active'";

            List<SqlParameter> parameters = new List<SqlParameter>();

            if (!string.IsNullOrEmpty(keyword))
            {
                query += " AND (e.Title LIKE @Keyword OR e.Description LIKE @Keyword OR e.Location LIKE @Keyword)";
                parameters.Add(new SqlParameter("@Keyword", "%" + keyword + "%"));
            }

            if (!string.IsNullOrEmpty(eventType) && eventType != "All")
            {
                query += " AND e.EventType = @EventType";
                parameters.Add(new SqlParameter("@EventType", eventType));
            }

            if (startDate.HasValue)
            {
                query += " AND e.EventDate >= @StartDate";
                parameters.Add(new SqlParameter("@StartDate", startDate.Value));
            }

            if (endDate.HasValue)
            {
                query += " AND e.EventDate <= @EndDate";
                parameters.Add(new SqlParameter("@EndDate", endDate.Value));
            }

            query += " ORDER BY e.EventDate ASC";

            DataTable dt = dbOps.ExeReader(query, parameters.ToArray());
            foreach (DataRow row in dt.Rows)
            {
                events.Add(MapDataRowToEvent(row));
            }
            return events;
        }

        public Event GetEventById(int eventId)
        {
            string query = @"SELECT e.EventId, e.Title, e.Description, e.EventDate, e.Location, 
                                   e.EventType, e.Capacity, e.TicketPrice, e.OrganizerId, u.FullName AS OrganizerName, 
                                   e.Status, e.CreatedAt 
                            FROM dbo.Events e
                            INNER JOIN dbo.Users u ON e.OrganizerId = u.UserId
                            WHERE e.EventId = @EventId";

            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@EventId", eventId)
            };

            DataTable dt = dbOps.ExeReader(query, parameters);
            if (dt.Rows.Count > 0)
            {
                return MapDataRowToEvent(dt.Rows[0]);
            }
            return null;
        }

        public List<EventRevenueSummary> GetRevenueSummaries(int? organizerId = null)
        {
            List<EventRevenueSummary> summaries = new List<EventRevenueSummary>();
            List<Event> events = GetAllEvents();
            RegistrationManager regMgr = new RegistrationManager();

            foreach (Event evt in events)
            {
                if (organizerId.HasValue && evt.OrganizerId != organizerId.Value)
                    continue;

                int ticketsSold = regMgr.GetRegistrationCountForEvent(evt.EventId);
                decimal totalRevenue = ticketsSold * evt.TicketPrice;
                double occupancy = evt.Capacity > 0 ? Math.Round(((double)ticketsSold / evt.Capacity) * 100, 1) : 0;

                summaries.Add(new EventRevenueSummary
                {
                    EventId = evt.EventId,
                    EventTitle = evt.Title,
                    EventType = evt.EventType,
                    OrganizerName = evt.OrganizerName,
                    TicketPrice = evt.TicketPrice,
                    TicketsSold = ticketsSold,
                    Capacity = evt.Capacity,
                    TotalRevenue = totalRevenue,
                    OccupancyPercentage = occupancy,
                    Status = evt.Status
                });
            }
            return summaries;
        }

        public int CreateEvent(Event evt, string requestingRole)
        {
            if (requestingRole != "Admin" && requestingRole != "Organizer")
            {
                throw new UnauthorizedAccessException("Permission denied. Only Admins and Event Organizers can create events.");
            }

            if (string.IsNullOrWhiteSpace(evt.Title))
                throw new ArgumentException("Event Title is required.");
            if (evt.EventDate < DateTime.Now.Date)
                throw new ArgumentException("Event date cannot be in the past.");

            string status = (requestingRole == "Admin") ? "Active" : "Pending";

            string query = @"INSERT INTO dbo.Events (Title, Description, EventDate, Location, EventType, Capacity, TicketPrice, OrganizerId, Status)
                            VALUES (@Title, @Description, @EventDate, @Location, @EventType, @Capacity, @TicketPrice, @OrganizerId, @Status);
                            SELECT SCOPE_IDENTITY();";

            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@Title", evt.Title),
                new SqlParameter("@Description", evt.Description ?? ""),
                new SqlParameter("@EventDate", evt.EventDate),
                new SqlParameter("@Location", evt.Location ?? ""),
                new SqlParameter("@EventType", evt.EventType ?? "General"),
                new SqlParameter("@Capacity", evt.Capacity > 0 ? evt.Capacity : 100),
                new SqlParameter("@TicketPrice", evt.TicketPrice >= 0 ? evt.TicketPrice : 0m),
                new SqlParameter("@OrganizerId", evt.OrganizerId),
                new SqlParameter("@Status", status)
            };

            object result = dbOps.ExeScalar(query, parameters);
            return Convert.ToInt32(result);
        }

        public bool ApproveEvent(int eventId, string requestingRole)
        {
            if (requestingRole != "Admin")
            {
                throw new UnauthorizedAccessException("Permission denied. Only Administrators can approve events.");
            }

            string query = "UPDATE dbo.Events SET Status = 'Active' WHERE EventId = @EventId";
            SqlParameter[] parameters = new SqlParameter[] { new SqlParameter("@EventId", eventId) };
            return dbOps.ExeNonQuery(query, parameters) > 0;
        }

        public bool RejectEvent(int eventId, string requestingRole)
        {
            if (requestingRole != "Admin")
            {
                throw new UnauthorizedAccessException("Permission denied. Only Administrators can reject events.");
            }

            string query = "UPDATE dbo.Events SET Status = 'Rejected' WHERE EventId = @EventId";
            SqlParameter[] parameters = new SqlParameter[] { new SqlParameter("@EventId", eventId) };
            return dbOps.ExeNonQuery(query, parameters) > 0;
        }

        public bool UpdateEvent(Event evt, int requestingUserId, string requestingRole)
        {
            Event existing = GetEventById(evt.EventId);
            if (existing == null) throw new InvalidOperationException("Event not found.");

            if (requestingRole != "Admin" && existing.OrganizerId != requestingUserId)
            {
                throw new UnauthorizedAccessException("Permission denied. Only Admins or the event creator can update this event.");
            }

            string newStatus = (requestingRole == "Organizer") ? "Pending" : existing.Status;

            string query = @"UPDATE dbo.Events 
                            SET Title = @Title, Description = @Description, EventDate = @EventDate, 
                                Location = @Location, EventType = @EventType, Capacity = @Capacity,
                                TicketPrice = @TicketPrice, Status = @Status
                            WHERE EventId = @EventId";

            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@EventId", evt.EventId),
                new SqlParameter("@Title", evt.Title),
                new SqlParameter("@Description", evt.Description ?? ""),
                new SqlParameter("@EventDate", evt.EventDate),
                new SqlParameter("@Location", evt.Location ?? ""),
                new SqlParameter("@EventType", evt.EventType ?? "General"),
                new SqlParameter("@Capacity", evt.Capacity),
                new SqlParameter("@TicketPrice", evt.TicketPrice >= 0 ? evt.TicketPrice : 0m),
                new SqlParameter("@Status", newStatus)
            };

            return dbOps.ExeNonQuery(query, parameters) > 0;
        }

        public bool DeleteEvent(int eventId, int requestingUserId, string requestingRole)
        {
            Event existing = GetEventById(eventId);
            if (existing == null) return false;

            if (requestingRole != "Admin" && existing.OrganizerId != requestingUserId)
            {
                throw new UnauthorizedAccessException("Permission denied. Only Admins or the event creator can delete this event.");
            }

            string query = "DELETE FROM dbo.Events WHERE EventId = @EventId";
            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@EventId", eventId)
            };

            return dbOps.ExeNonQuery(query, parameters) > 0;
        }

        private Event MapDataRowToEvent(DataRow row)
        {
            return new Event
            {
                EventId = Convert.ToInt32(row["EventId"]),
                Title = row["Title"].ToString(),
                Description = row["Description"].ToString(),
                EventDate = Convert.ToDateTime(row["EventDate"]),
                Location = row["Location"].ToString(),
                EventType = row["EventType"].ToString(),
                Capacity = Convert.ToInt32(row["Capacity"]),
                TicketPrice = row.Table.Columns.Contains("TicketPrice") && row["TicketPrice"] != DBNull.Value ? Convert.ToDecimal(row["TicketPrice"]) : 0m,
                OrganizerId = Convert.ToInt32(row["OrganizerId"]),
                OrganizerName = row.Table.Columns.Contains("OrganizerName") ? row["OrganizerName"].ToString() : "",
                Status = row["Status"].ToString(),
                CreatedAt = Convert.ToDateTime(row["CreatedAt"])
            };
        }
    }
}
