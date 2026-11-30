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
    public partial class ViewEvents : System.Web.UI.Page
    {
        KMC_Service service = new KMC_Service();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadEvents();
            }
        }
        private void LoadEvents()
        {
            try
            {

                DataTable dt = service.GetAllEvents();

                if (dt.Rows.Count > 0)
                {
                    gvEvents.DataSource = dt;
                    gvEvents.DataBind();
                }
                else
                {
                    lblMsg.Text = "No events found!";
                }
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Error: " + ex.Message;
            }
        }
    }
}
