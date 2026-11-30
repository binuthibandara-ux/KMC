using System;
using System.Collections;
using System.Data;
using System.Data.SqlClient;

namespace DataAccess
{
    public class DB_Operations
    {
        private string connectionString;

        public DB_Operations()
        {
            connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["KMCConnectionString"] != null 
                ? System.Configuration.ConfigurationManager.ConnectionStrings["KMCConnectionString"].ConnectionString 
                : @"Server=(localdb)\MSSQLLocalDB;Database=KMC_DB;Integrated Security=True;"; 
        }

        public DB_Operations(string customConnectionString)
        {
            this.connectionString = customConnectionString;
        }

        public SqlConnection GetConnection()
        {
            return new SqlConnection(connectionString);
        }

        public DataTable ExeReader(string query, SqlParameter[] parameters = null)
        {
            DataTable dt = new DataTable();
            using (SqlConnection conn = GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    if (parameters != null)
                    {
                        cmd.Parameters.AddRange(parameters);
                    }
                    using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                    {
                        adapter.Fill(dt);
                    }
                }
            }
            return dt;
        }

        public int ExeNonQuery(string query, SqlParameter[] parameters = null)
        {
            using (SqlConnection conn = GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    if (parameters != null)
                    {
                        cmd.Parameters.AddRange(parameters);
                    }
                    conn.Open();
                    return cmd.ExecuteNonQuery();
                }
            }
        }

        public object ExeScalar(string query, SqlParameter[] parameters = null)
        {
            using (SqlConnection conn = GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    if (parameters != null)
                    {
                        cmd.Parameters.AddRange(parameters);
                    }
                    conn.Open();
                    return cmd.ExecuteScalar();
                }
            }
        }
    }
}
