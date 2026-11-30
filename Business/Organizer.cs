using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Data;
using DataAccess;
using System.Data.SqlClient;


namespace Business
{
    public class Organizer
    {
        DB_Operation db = new DB_Operation();
        public int OrganizerID { get; set; }

        public int UserID { get; set; }

        public string FullName { get; set; }

        public string OrganizationName { get; set; }

        public string Email { get; set; }

        public string Phone { get; set; }

        public string Username { get; set; }

        public string Password { get; set; }

        public string ProfileImage { get; set; }

        public bool IsUsernameExists()
        {
            string sql = $"SELECT * FROM Users WHERE Username='{Username}'";
            DataSet ds = db.exeSelectQuery(sql);
            return ds.Tables[0].Rows.Count > 0;
        }


        public int Register()
        {

            string sqlUser = $"INSERT INTO Users (FullName, Username, Password, Role) " +
                             $"VALUES ('{FullName}', '{Username}', '{Password}', 'Organizer'); " +
                             $"SELECT CAST(scope_identity() AS int);";


            DataSet ds = db.exeSelectQuery(sqlUser);
            if (ds.Tables.Count == 0 || ds.Tables[0].Rows.Count == 0)
            {
                return 0;
            }

            int newUserID = Convert.ToInt32(ds.Tables[0].Rows[0][0]);


            string sqlOrg = $"INSERT INTO Organizer (UserID,FullName,OrganizationName, Email, Phone) " +
                            $"VALUES ({newUserID},'{FullName}', '{OrganizationName}', '{Email}', '{Phone}')";

            int result = db.exeQuery(sqlOrg);

            return result;
        }

        public DataTable GetAllOrganizers()
        {
            string sql = "SELECT o.OrganizerID, o.UserID, u.FullName, o.OrganizationName, u.Username, o.Email, o.Phone " +
                 "FROM Organizer o INNER JOIN Users u ON o.UserID = u.UserID";

            DataSet ds = db.exeSelectQuery(sql);
            if (ds.Tables.Count > 0)
                return ds.Tables[0];
            else
                return new DataTable();
        }

        public int GetOrganizerID()
        {
            string sql = $"SELECT OrganizerID FROM Organizer WHERE UserID = {UserID}";
            DataSet ds = db.exeSelectQuery(sql);

            if (ds.Tables[0].Rows.Count > 0)
                return Convert.ToInt32(ds.Tables[0].Rows[0]["OrganizerID"]);
            else
                throw new Exception("Organizer not found!");
        }

        public int UpdateOrganizerProfile()
        {
            string sql = $@"
        UPDATE Organizer
        SET FullName = '{FullName}',
            Email = '{Email}',
            Phone = '{Phone}',
            OrganizationName = '{OrganizationName}',
            ProfileImage = '{ProfileImage}'
        WHERE UserID = {UserID}";

            return db.exeQuery(sql);
        }
        public DataTable GetOrganizerByUserId()
        {
            string sql = $"SELECT FullName, Email, Phone, OrganizationName,ProfileImage FROM Organizer WHERE UserID = {UserID}";
            DataSet ds = db.exeSelectQuery(sql);
            return ds.Tables.Count > 0 ? ds.Tables[0] : new DataTable();
        }
    }

}



        


