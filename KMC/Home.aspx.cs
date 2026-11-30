using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Linq.Expressions;
using System.Security.Cryptography.X509Certificates;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Business;
namespace KMC
{
    public partial class Home : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadUpcomingEvents();
            }
        }
        private void LoadUpcomingEvents()
        {
            Events ev = new Events();
            rptUpcoming.DataSource = ev.GetUpcomingEvents();
            rptUpcoming.DataBind();
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            try
            {
                Search_event se = new Search_event();

                se.EventDate = txtDate.Text.Trim();

                int categoryId;
                if (int.TryParse(ddlCategory.SelectedValue, out categoryId))
                {
                    se.CategoryID = categoryId;
                }

                DataSet dt = se.SearchEvent();

                rptUpcoming.DataSource = dt;
                rptUpcoming.DataBind();
            }
            catch (Exception ex)
            {
                lblName.Text = ex.Message;
            }
        }


        protected void ViewEvent_Command(object sender, CommandEventArgs e)
        {
            int eventId = Convert.ToInt32(e.CommandArgument);


            Response.Redirect("PublicUserRegistration.aspx?id=" + eventId);
        }

        protected void rptUpcoming_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "ViewEvent")
            {
                int eventId = Convert.ToInt32(e.CommandArgument);

                Response.Redirect("PublicUserRegistration.aspx?id=" + eventId);
            }
        }
        protected void Category_Click(object sender, EventArgs e)
        {
            lblName.Text = "CLICK WORKED";
            LinkButton btn = (LinkButton)sender;
            int categoryId = Convert.ToInt32(btn.CommandArgument);

            BindCategoryEvents(categoryId);

            ScriptManager.RegisterStartupScript(this, this.GetType(), "popup",
                "var myModal = new bootstrap.Modal(document.getElementById('eventModal')); myModal.show();", true);
        }

        private void BindCategoryEvents(int categoryId)
        {
            Events ev = new Events();
            ev.CategoryID = categoryId;
            rptCategoryEvents.DataSource = ev.GetEventsByCategory();
            rptCategoryEvents.DataBind();
        }
    }
}

