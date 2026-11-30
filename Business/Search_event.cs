using DataAccess;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Business
{
    public class Search_event
    {
        DB_Operation db = new DB_Operation();

       
        public string EventDate { get; set; }
        public int CategoryID { get; set; }



        public DataSet SearchEvent()
        {
            string query = "SELECT * FROM Event WHERE 1=1";

            if (!string.IsNullOrEmpty(EventDate))
            {
                query += " AND CAST(EventDate AS DATE) = '" + EventDate + "'";
            }
            if (CategoryID > 0)
            {
                query += " AND CategoryID = " + CategoryID;
            }
            return db.ExeSearch(query);

        }
    }
}