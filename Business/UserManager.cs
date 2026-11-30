using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using DataAccess;

namespace Business
{
    public class UserManager
    {
        private DB_Operations dbOps = new DB_Operations();

        public User Authenticate(string username, string password)
        {
            string query = "SELECT UserId, Username, FullName, Email, Role, CreatedAt FROM dbo.Users WHERE Username = @Username AND Password = @Password";
            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@Username", username),
                new SqlParameter("@Password", password)
            };

            DataTable dt = dbOps.ExeReader(query, parameters);
            if (dt.Rows.Count > 0)
            {
                DataRow row = dt.Rows[0];
                return new User
                {
                    UserId = Convert.ToInt32(row["UserId"]),
                    Username = row["Username"].ToString(),
                    FullName = row["FullName"].ToString(),
                    Email = row["Email"].ToString(),
                    Role = row["Role"].ToString(),
                    CreatedAt = Convert.ToDateTime(row["CreatedAt"])
                };
            }
            return null;
        }

        public int RegisterUser(User user)
        {
            if (string.IsNullOrWhiteSpace(user.Username) || string.IsNullOrWhiteSpace(user.Password))
            {
                throw new ArgumentException("Username and Password are required.");
            }

            string queryCheck = "SELECT COUNT(*) FROM dbo.Users WHERE Username = @Username OR Email = @Email";
            SqlParameter[] pCheck = new SqlParameter[]
            {
                new SqlParameter("@Username", user.Username),
                new SqlParameter("@Email", user.Email ?? "")
            };
            int count = Convert.ToInt32(dbOps.ExeScalar(queryCheck, pCheck));
            if (count > 0)
            {
                throw new InvalidOperationException("Username or Email is already registered.");
            }

            string query = @"INSERT INTO dbo.Users (Username, Password, FullName, Email, Role)
                            VALUES (@Username, @Password, @FullName, @Email, @Role);
                            SELECT SCOPE_IDENTITY();";

            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@Username", user.Username),
                new SqlParameter("@Password", user.Password),
                new SqlParameter("@FullName", user.FullName ?? ""),
                new SqlParameter("@Email", user.Email ?? ""),
                new SqlParameter("@Role", string.IsNullOrEmpty(user.Role) ? "RegisteredUser" : user.Role)
            };

            object result = dbOps.ExeScalar(query, parameters);
            return Convert.ToInt32(result);
        }

        public List<User> GetAllUsers(string requestingRole)
        {
            if (requestingRole != "Admin")
            {
                throw new UnauthorizedAccessException("Permission denied. Only Administrators can access user accounts list.");
            }

            List<User> list = new List<User>();
            string query = "SELECT UserId, Username, FullName, Email, Role, CreatedAt FROM dbo.Users ORDER BY CreatedAt DESC";
            DataTable dt = dbOps.ExeReader(query);
            foreach (DataRow row in dt.Rows)
            {
                list.Add(new User
                {
                    UserId = Convert.ToInt32(row["UserId"]),
                    Username = row["Username"].ToString(),
                    FullName = row["FullName"].ToString(),
                    Email = row["Email"].ToString(),
                    Role = row["Role"].ToString(),
                    CreatedAt = Convert.ToDateTime(row["CreatedAt"])
                });
            }
            return list;
        }

        public bool UpdateUserRole(int userId, string newRole, string requestingRole)
        {
            if (requestingRole != "Admin")
            {
                throw new UnauthorizedAccessException("Permission denied. Only Administrators can update user roles.");
            }

            string query = "UPDATE dbo.Users SET Role = @Role WHERE UserId = @UserId";
            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@UserId", userId),
                new SqlParameter("@Role", newRole)
            };

            return dbOps.ExeNonQuery(query, parameters) > 0;
        }
    }
}
