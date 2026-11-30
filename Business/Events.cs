using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Data;
using DataAccess;
using System.Diagnostics.Eventing.Reader;
using System.Data.SqlClient;


namespace Business
{
    public class Events
    {
        public DB_Operation db = new DB_Operation();

        public int EventID { get; set; }
        public string EventName { get; set; }
        public DateTime EventDate { get; set; }
        public TimeSpan EventTime { get; set; }
        public string Location { get; set; }
        public string Description { get; set; }
        public int CategoryID { get; set; }
        public int OrganizerID { get; set; }

        public int UserID { get; set; }

        public int AddEvent()
        {
            string sql = $"INSERT INTO Event (EventName, EventDate, EventTime, Location, Description, CategoryID, OrganizerID) " +
                         $"VALUES ('{EventName}', '{EventDate:yyyy-MM-dd}', '{EventTime}', '{Location}', '{Description}', {CategoryID}, {OrganizerID})";
            return db.exeQuery(sql);
        }

        public int UpdateEvent()
        {
            string sql = $"UPDATE Event SET EventName='{EventName}', EventDate='{EventDate:yyyy-MM-dd}', EventTime='{EventTime}', " +
                         $"Location='{Location}', Description='{Description}', CategoryID={CategoryID} " +
                         $"WHERE EventID={EventID}";
            return db.exeQuery(sql);
        }

        public int DeleteEvent()
        {
            string sql1 = $"DELETE FROM Registration WHERE EventID={EventID}";
            db.exeQuery(sql1);

            string sql2 = $"DELETE FROM PublicUser WHERE EventID={EventID}";
            db.exeQuery(sql2);

            string sql3 = $"DELETE FROM Event WHERE EventID = {EventID}";
            return db.exeQuery(sql3);
        }

        public DataTable GetCategories()
        {
            string sql = "SELECT CategoryID, CategoryName FROM Category";
            return db.exeSelectQuery(sql).Tables[0];
        }

        public DataTable GetAllEvents()
        {
            string sql = @"SELECT e.EventID, e.EventName, e.EventDate, e.EventTime, e.Location, e.Description,
                                  c.CategoryName, o.FullName AS OrganizerName
                           FROM Event e
                           INNER JOIN Category c ON e.CategoryID = c.CategoryID
                           INNER JOIN Organizer o ON e.OrganizerID = o.OrganizerID";
            return db.exeSelectQuery(sql).Tables[0];
        }
        public int GetOrganizerIdByUserId()
        {
            object result = db.exeScalar($"SELECT OrganizerID FROM Organizer WHERE UserID={UserID}");
            if (result != null)
                return Convert.ToInt32(result);

            DataTable dtUser = db.exeSelectQuery($"SELECT FullName, Email, Phone FROM [Users] WHERE UserID={OrganizerID}").Tables[0];
            if (dtUser.Rows.Count == 0)
                throw new Exception("User not found in User table.");

            string fullName = dtUser.Rows[0]["FullName"].ToString();
            string email = dtUser.Rows[0]["Email"].ToString();
            string phone = dtUser.Rows[0]["Phone"].ToString();

            string insertSql = $@"
                INSERT INTO Organizer (UserID, FullName, Email, Phone, OrganizationName)
                VALUES ({OrganizerID}, '{fullName}', '{email}', '{phone}', 'N/A');
                SELECT SCOPE_IDENTITY();";

            object newOrganizerId = db.exeScalar(insertSql);
            return Convert.ToInt32(newOrganizerId);
        }


        public DataTable GetEventsByOrganizer()
        {
            string sql = $@"
        SELECT 
            e.EventID,
            e.EventName,
            FORMAT(e.EventDate,'yyyy-MM-dd') AS EventDate,
            LEFT(CONVERT(varchar, e.EventTime, 108), 5) AS EventTime,
            ISNULL(e.Location,'') AS Location,
            ISNULL(e.Description,'') AS Description,
            c.CategoryName AS CategoryName
        FROM Event e
        INNER JOIN Category c ON e.CategoryID = c.CategoryID
        WHERE e.OrganizerID = {OrganizerID}";

            return db.exeSelectQuery(sql).Tables[0];
        }

        public DataTable GetEventById()
        {
            string sql = $@"
        SELECT EventID, EventName, EventDate, EventTime, Location, Description, CategoryID, OrganizerID
        FROM Event
        WHERE EventID = {EventID}";
            return db.exeSelectQuery(sql).Tables[0];
        }


        public DataTable GetUpcomingEvents()
        {
            string query = @"SELECT * FROM Event 
                        WHERE eventDate >= CAST(GETDATE() AS DATE)
                        ORDER BY EventDate ASC";


            return db.ExeSearch(query).Tables[0];
        }

        public DataTable GetEventsByCategory()
        {
            string query = @"SELECT E.EventID, E.EventName, E.EventDate, 
                         E.Location, O.OrganizationName
                         FROM Event E
                         INNER JOIN Organization O ON E.OrganizerID = O.OrganizerID
                         WHERE E.CategoryID =  @CategoryID";
            SqlParameter[] param = new SqlParameter[] {
                new SqlParameter("@CategoryID" , CategoryID)
                };

            return db.GetTable(query, param);

        }
        public DataTable GetParticipantsByEvent()
        {
            string sql = $@"
    SELECT 
        r.RegistrationID,
        p.FullName,
        p.Email,
        p.Phone,
        r.RegistrationDate
    FROM Registration r
    INNER JOIN PublicUser p ON r.PublicUserID = p.PublicUserID
    WHERE r.EventID = {EventID}";

            return db.exeSelectQuery(sql).Tables[0];
        }

    }
}




