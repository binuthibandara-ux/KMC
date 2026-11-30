using DataAccess;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Business
{
    public class PublicUsers
    {
        DB_Operation db = new DB_Operation();

        public string FullName { get; set; }
        public string Email { get; set; }

        public string Phone { get; set; }

        public int EventID { get; set; }

        //public int InsertPublicUser()
        //{
        //string query = "INSERT INTO PublicUser (FullName, Email, Phone, EventID) VALUES ('"
        //      + FullName + "','" + Email + "','" + Phone + "'," + EventID + ")";

        //return db.exeQuery(query);

        public int InsertPublicUser()
        {
            // Insert into PublicUsers
            string query1 = $@"
    INSERT INTO PublicUser (FullName, Email, Phone,EventID)
    VALUES ('{FullName}','{Email}','{Phone}',{EventID});
    SELECT SCOPE_IDENTITY();";

            object publicUserId = db.exeScalar(query1);

            
            object organizerId = db.exeScalar($"SELECT OrganizerID FROM Event WHERE EventID = {EventID}");

            // Insert into Registration WITH OrganizerID ✅
            string query2 = $@"
    INSERT INTO Registration (PublicUserID, EventID, RegistrationDate, OrganizerID)
    VALUES ({publicUserId}, {EventID}, GETDATE(), {organizerId})";

            return db.exeQuery(query2);
        }
    }
}
