using DataAccess;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Business
{
    internal class admin
    {
        public int AdminID { get; set; }
        public string FullName { get; set; }
        public string Username { get; set; }
        public string Password { get; set; }

        public bool Login()
        {
            try
            {
                string sql = "SELECT * FROM Admin WHERE Username = '" + Username + "' AND Password = '" + Password + "'";
                DataSet ds = new DB_Operation().exeSelectQuery(sql);

                if (ds.Tables[0].Rows.Count > 0)
                {
                    AdminID = Convert.ToInt32(ds.Tables[0].Rows[0]["AdminID"]);
                    FullName = ds.Tables[0].Rows[0]["FullName"].ToString();
                    return true;
                }
                return false;
            }
            catch {
                throw;
            }
        }
    }
}
