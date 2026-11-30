using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Business;

namespace KMC
{
    public partial class ViewOrganizers : System.Web.UI.Page
    {
        KMC_Service service = new KMC_Service();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadOrganizers();
            }
        }
        private void LoadOrganizers()
        {
            try
            {

                gvOrganizer.DataSource = service.GetAllOrganizers();
                gvOrganizer.DataBind();
            }
            catch (Exception ex)
            {
                Response.Write("Error: " + ex.Message);

            }
        }
    }
}