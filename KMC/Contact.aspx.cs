using System;
using System.Web;
using System.Web.UI;
using Business;

namespace kmc
{
    public partial class Contact : System.Web.UI.Page
    {
        private EMS emsService = new EMS();

        protected void Page_Load(object sender, EventArgs e)
        {
            Response.Cache.SetCacheability(HttpCacheability.NoCache);
            Response.Cache.SetExpires(DateTime.UtcNow.AddHours(-1));
            Response.Cache.SetNoStore();

            UpdateNavState();
        }

        protected void btnSendMessage_Click(object sender, EventArgs e)
        {
            try
            {
                string name = txtName.Text.Trim();
                string email = txtEmail.Text.Trim();
                string subject = txtSubject.Text.Trim();
                string body = txtBody.Text.Trim();

                if (string.IsNullOrEmpty(name) || string.IsNullOrEmpty(email) || string.IsNullOrEmpty(body))
                {
                    ShowMessage("Validation Error: Please fill in your name, email, and message details.", "alert-warning");
                    return;
                }

                int msgId = emsService.SaveContactMessage(name, email, subject, body);
                ShowMessage(string.Format("Thank you {0}! Your inquiry regarding '{1}' has been saved into the database and forwarded to KMC Municipal Headquarters. Reference Ticket #{2}.", name, string.IsNullOrEmpty(subject) ? "General Inquiry" : subject, msgId), "alert-success");

                txtName.Text = "";
                txtEmail.Text = "";
                txtSubject.Text = "";
                txtBody.Text = "";
            }
            catch (Exception ex)
            {
                ShowMessage("Error sending message: " + ex.Message, "alert-danger");
            }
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

        private void ShowMessage(string msg, string cssClass)
        {
            lblMessage.Text = msg;
            lblMessage.CssClass = "alert " + cssClass + " d-block text-center fw-bold my-3";
            lblMessage.Visible = true;
        }
    }
}
