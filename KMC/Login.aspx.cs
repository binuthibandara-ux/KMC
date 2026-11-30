using System;
using Business;

namespace kmc
{
    public partial class Login : System.Web.UI.Page
    {
        private EMS emsService = new EMS();

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            try
            {
                string username = txtUsername.Text.Trim();
                string password = txtPassword.Text.Trim();

                User user = emsService.AuthenticateUser(username, password);
                if (user != null)
                {
                    Session["LoggedInUser"] = user;

                    // Redirect to role-specific dashboard
                    if (user.Role == "Admin")
                    {
                        Response.Redirect("AdminDashboard.aspx");
                    }
                    else if (user.Role == "Organizer")
                    {
                        Response.Redirect("OrganizerDashboard.aspx");
                    }
                    else
                    {
                        Response.Redirect("UserDashboard.aspx");
                    }
                }
                else
                {
                    ShowMessage("Invalid username or password.", "alert-danger");
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Login error: " + ex.Message, "alert-danger");
            }
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            try
            {
                string u = txtRegUsername.Text.Trim();
                string p = txtRegPassword.Text.Trim();
                string name = txtRegFullName.Text.Trim();
                string email = txtRegEmail.Text.Trim();
                string role = ddlRegRole.SelectedValue;

                int userId = emsService.RegisterUser(u, p, name, email, role);
                ShowMessage(string.Format("Account created successfully (ID: #{0})! You can now log in.", userId), "alert-success");
            }
            catch (Exception ex)
            {
                ShowMessage("Registration failed: " + ex.Message, "alert-danger");
            }
        }

        private void ShowMessage(string message, string cssClass)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = "alert " + cssClass + " d-block text-center fw-bold my-3";
            lblMessage.Visible = true;
        }
    }
}
