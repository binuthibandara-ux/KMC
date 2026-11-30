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
    public partial class ForgotPassword : System.Web.UI.Page
    {
        localhost.KMC_Service service = new localhost.KMC_Service();

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnReset_Click(object sender, EventArgs e)
        {


            string username = txtUsername.Text.Trim();
            string newpass = txtNewPassword.Text.Trim();
            string confirmpass = txtConfirmPassword.Text.Trim();

            if (username == "" || newpass == "" || confirmpass == "")
            {
                lblMsg.Text = "Please fill all filelds!";
                lblMsg.ForeColor = System.Drawing.Color.Red;
                return;
            }
            if (newpass != confirmpass)
            {
                lblMsg.Text = "Passoword do not match!";
                lblMsg.ForeColor = System.Drawing.Color.Red;
                return;
            }
            try
            {
                int result = service.ResetPassword(username, newpass);
                if (result > 0)
                {
                    lblMsg.ForeColor = System.Drawing.Color.Green;
                    lblMsg.Text = "Password Reset Successful!";
                }
                else
                {
                    lblMsg.Text = "Error resetting password!";
                    lblMsg.ForeColor = System.Drawing.Color.Red;
                }
            }
            catch (Exception ex)
            {
                lblMsg.Text = ex.Message;
                lblMsg.ForeColor = System.Drawing.Color.Red;
            }


        }
    }

}




