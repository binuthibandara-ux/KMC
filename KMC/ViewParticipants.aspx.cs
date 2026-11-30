using Business;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace KMC
{
    public partial class ViewParticipants : System.Web.UI.Page
    {
        KMC_Service service = new KMC_Service();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadParticipants();
            }
        }
        private void LoadParticipants()
        {
            if (Request.QueryString["eventId"] != null)
            {
                int eventId = Convert.ToInt32(Request.QueryString["eventId"]);

                Events ev = new Events();
                ev.EventID = eventId;
                DataTable dt = service.GetParticipant(eventId);

                if (dt.Rows.Count > 0)
                {
                    gvParticipants.DataSource = dt;
                    gvParticipants.DataBind();
                }
                else
                {
                    lblMsg.Text = "No Participant Found!";
                }
            }
        }
    }
}