using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;


namespace KMC
{
    public partial class Organizer_Registration : System.Web.UI.Page
    {
       localhost.KMC_Service service = new localhost.KMC_Service();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            try
            {
               
                string fullName = txtName.Text.Trim();
                string OrgName = txtOrgName.Text.Trim();
                string email = txtEmail.Text.Trim();
                string phone = txtPhone.Text.Trim();
                string username = txtUsername.Text.Trim();
                string password = txtPassword.Text.Trim();


                if (fullName == "" || email == "" || phone == "" || username == "" || password == "")
                {
                    lblMsg.Text = "Please fill all required fields!";
                    lblMsg.ForeColor = System.Drawing.Color.Green;
                    return;
                }
                int result = service.RegisterOrganizer(fullName, OrgName, email, phone, username, password);
                if (result >0)
                {
                    lblMsg.Text = "Registration Successfull!";
                    lblMsg.ForeColor = System.Drawing.Color.Green;
                  
                
               
                    txtName.Text = "";
                    txtOrgName.Text = "";
                    txtEmail.Text = "";
                    txtPhone.Text = "";
                    txtUsername.Text = "";
                    txtPassword.Text = "";

                }
                else
                {
                    lblMsg.Text = "Registration Failed!";
                    lblMsg.ForeColor= System.Drawing.Color.Green;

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
    