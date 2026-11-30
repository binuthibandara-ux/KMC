
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace KMC
{
    public partial class PublicUserRegistration : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                hfEventID.Value = Request.QueryString["EventID"];
                if (Request.QueryString["EventID"] != null)
                {
                    hfEventID.Value = Request.QueryString["EventID"];
                }

            }
        }


        protected void btnRegister_Click(object sender, EventArgs e)
        {
            try
            {
                int eventId;
                if (!int.TryParse(hfEventID.Value, out eventId))
                {
                    lblMsg.Text = "Invalid Event ID";
                    return;
                }
                localhost.KMC_Service service = new localhost.KMC_Service();

                string result = service.RegisterUser(
                    txtFullName.Text,
                    txtEmail.Text, txtPhone.Text, eventId);

                if (result == "Success")
                {
                    lblMsg.Text = "Registration Successfull!";
                }
                else
                {
                    lblMsg.Text = "Registration Failed!";
                }
            }
            catch (Exception ex)
            {
                lblMsg.Text = ex.Message;

            }
        }
    }
}