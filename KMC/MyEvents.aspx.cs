
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Linq.Expressions;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace KMC
{
    public partial class MyEvents : System.Web.UI.Page
    {
        localhost.KMC_Service service = new localhost.KMC_Service();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindMyEvents();
            }

        }
        public void BindMyEvents()
        {
            try
            {
                if (Session["UserID"] == null || !int.TryParse(Session["UserID"].ToString(), out int userId))
                {
                    lblMsg.Text = "You must be logged in!";
                    lblMsg.ForeColor = System.Drawing.Color.Red;
                    return;
                }

                DataTable dt = service.GetEventByOrganizer(userId);

                if (dt.Rows.Count > 0)
                {
                    gvMyEvents.DataSource = dt;
                    gvMyEvents.DataBind();
                    lblMsg.Text = "";
                }
                else
                {
                    gvMyEvents.DataSource = null;
                    gvMyEvents.DataBind();
                    lblMsg.Text = "No events found!";
                    lblMsg.ForeColor = System.Drawing.Color.Red;
                }
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Error: " + ex.Message;
                lblMsg.ForeColor = System.Drawing.Color.Red;
            }
        }

        protected void gvMyEvents_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (!int.TryParse(e.CommandArgument.ToString(), out int eventId))
                return;



            if (e.CommandName == "DeleteEvent")
            {
                int result = service.DeleteEvent(eventId);
                lblMsg.Text = result > 0 ? "Event deleted successfully!" : "Failed to delete event!";
                lblMsg.ForeColor = result > 0 ? System.Drawing.Color.Green : System.Drawing.Color.Red;
                BindMyEvents();
            }
            else if (e.CommandName == "EditEvent")
            {
                Response.Redirect($"AddEvents.aspx?eventId={eventId}");
            }
            else if (e.CommandName == "ViewParticipants")
            {
                Response.Redirect($"ViewParticipants.aspx?eventId={eventId}");
            }

        }


    }
}



