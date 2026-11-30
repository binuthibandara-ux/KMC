using System;
using System.Web;
using System.Web.UI;
using Business;

namespace kmc
{
    public partial class About : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            Response.Cache.SetCacheability(HttpCacheability.NoCache);
            Response.Cache.SetExpires(DateTime.UtcNow.AddHours(-1));
            Response.Cache.SetNoStore();

            UpdateNavState();
        }

        private void UpdateNavState()
        {
            User user = Session["LoggedInUser"] as User;
            if (user != null)
            {
                pnlGuestNav.Visible = false;
                pnlUserNav.Visible = true;

                if (user.Role == "Admin")
                {
                    hlRoleDashboard.NavigateUrl = "AdminDashboard.aspx";
                    hlRoleDashboard.Text = "<i class='fa-solid fa-user-shield me-1'></i> Admin Dashboard";
                }
                else if (user.Role == "Organizer")
                {
                    hlRoleDashboard.NavigateUrl = "OrganizerDashboard.aspx";
                    hlRoleDashboard.Text = "<i class='fa-solid fa-building me-1'></i> Organizer Dashboard";
                }
                else
                {
                    hlRoleDashboard.NavigateUrl = "UserDashboard.aspx";
                    hlRoleDashboard.Text = "<i class='fa-solid fa-ticket me-1'></i> My Registrations";
                }
            }
            else
            {
                pnlGuestNav.Visible = true;
                pnlUserNav.Visible = false;
            }
        }
    }
}
