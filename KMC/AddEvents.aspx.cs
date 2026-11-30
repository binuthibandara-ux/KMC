
using System;
using System.Collections.Generic;
using System.Data;
using System.EnterpriseServices;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
namespace KMC
{
    public partial class AddEvents : System.Web.UI.Page
    {
        localhost.KMC_Service service = new localhost.KMC_Service();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCategories();
                LoadEvents();
                if (Request.QueryString["eventId"] != null && int.TryParse(Request.QueryString["eventId"], out int eventId))
                {
                    LoadEventForEdit(eventId);
                }
            }
        }
        private void LoadCategories()
        {
            try
            {
                DataTable dt = service.GetCategories();
                ddlCategory.DataSource = dt;
                ddlCategory.DataTextField = "CategoryName";
                ddlCategory.DataValueField = "CategoryID";
                ddlCategory.DataBind();
                ddlCategory.Items.Insert(0, new ListItem("--Select Category__", "0"));
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Error loading category: " + ex.Message;
                lblMsg.ForeColor = System.Drawing.Color.Red;
            }
        }

        private void LoadEvents()
        {
            try
            {
                DataTable dt = service.GetAllEvents();
                gvEvents.DataSource = dt;
                gvEvents.DataBind();
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Error loading events: " + ex.Message;
                lblMsg.ForeColor = System.Drawing.Color.Red;


            }
        }



        protected void btnAdd_Click(object sender, EventArgs e)
        {
            if (ddlCategory.SelectedValue == "0")
            {
                lblMsg.Text = "Please select a category!";
                lblMsg.ForeColor = System.Drawing.Color.Red;
                return;
            }

            try
            {
                int userId = Convert.ToInt32(Session["UserID"]);

                if (ViewState["EventID"] != null)
                {

                    int eventId = (int)ViewState["EventID"];
                    int result = service.UpdateEvent(
                        eventId,
                        txtEventName.Text.Trim(),
                        Convert.ToDateTime(txtEventDate.Text),
                        txtEventTime.Text.Trim(),
                        txtLocation.Text.Trim(),
                        txtDescription.Text.Trim(),
                        Convert.ToInt32(ddlCategory.SelectedValue)
                    );

                    lblMsg.Text = result > 0 ? "Event updated successfully!" : "Error updating event!";
                    lblMsg.ForeColor = result > 0 ? System.Drawing.Color.Green : System.Drawing.Color.Red;

                    ViewState["EventID"] = null;
                    btnAdd.Text = "Add Event";
                }
                else
                {

                    int result = service.AddEvent(
                        txtEventName.Text.Trim(),
                        Convert.ToDateTime(txtEventDate.Text),
                        txtEventTime.Text.Trim(),
                        txtLocation.Text.Trim(),
                        txtDescription.Text.Trim(),
                        Convert.ToInt32(ddlCategory.SelectedValue),
                        userId
                    );

                    lblMsg.Text = result > 0 ? "Event added successfully!" : "Error adding event!";
                    lblMsg.ForeColor = result > 0 ? System.Drawing.Color.Green : System.Drawing.Color.Red;
                }

                LoadEvents();
                ClearFields();
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Error: " + ex.Message;
                lblMsg.ForeColor = System.Drawing.Color.Red;
            }
        }


        protected void btnDelete_Click(object sender, EventArgs e)
        {
            try
            {
                int eventId = Convert.ToInt32(gvEvents.SelectedValue);
                int result = service.DeleteEvent(eventId);

                lblMsg.Text = result > 0 ? "Event deleted successfully!" : "Error deleting event!";
                lblMsg.ForeColor = result > 0 ? System.Drawing.Color.Green : System.Drawing.Color.Red;

                LoadEvents();
                ClearFields();
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Error: " + ex.Message;
                lblMsg.ForeColor = System.Drawing.Color.Red;
            }
        }

        private void LoadEventForEdit(int eventId)
        {
            try
            {
                DataTable dt = service.GetEventById(eventId);
                if (dt.Rows.Count > 0)
                {
                    txtEventName.Text = dt.Rows[0]["EventName"].ToString();
                    txtEventDate.Text = Convert.ToDateTime(dt.Rows[0]["EventDate"]).ToString("yyyy-MM-dd");
                    txtEventTime.Text = TimeSpan.Parse(dt.Rows[0]["EventTime"].ToString()).ToString(@"hh\:mm");
                    txtLocation.Text = dt.Rows[0]["Location"].ToString();
                    txtDescription.Text = dt.Rows[0]["Description"].ToString();
                    ddlCategory.SelectedValue = dt.Rows[0]["CategoryID"].ToString();

                    ViewState["EventID"] = eventId;
                    btnAdd.Text = "Update Event";
                }
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Error loading event: " + ex.Message;
                lblMsg.ForeColor = System.Drawing.Color.Red;
            }
        }

        private void ClearFields()
        {
            txtEventName.Text = "";
            txtEventDate.Text = "";
            txtEventTime.Text = "";
            txtLocation.Text = "";
            txtDescription.Text = "";
            ddlCategory.SelectedIndex = 0;

        }
    }
}


