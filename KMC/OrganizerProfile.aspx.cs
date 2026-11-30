
using KMC;
using System;
using System.Collections.Generic;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace KMC
{
    public partial class OrganizerProfile : System.Web.UI.Page
    {
        localhost.KMC_Service service = new localhost.KMC_Service();

        protected void Page_Load(object sender, EventArgs e)
        {

            if (!IsPostBack)
            {
                LoadOrganizerProfile();
            }

        }
        //private void LoadOrganizerProfile()
        //{
        //    try
        //    {
        //        if (!TryGetUserId(out int userId))
        //            return;

        //        Organizer org = new Organizer();
        //        org.UserID = userId;
        //        DataTable dt = org.GetOrganizerByUserId();

        //        if (dt.Rows.Count > 0)
        //        {
        //            txtFullName.Text = dt.Rows[0]["FullName"].ToString();
        //            txtEmail.Text = dt.Rows[0]["Email"].ToString();
        //            txtPhone.Text = dt.Rows[0]["Phone"].ToString();
        //            txtOrgName.Text = dt.Rows[0]["OrganizationName"].ToString();

        //            string imgPath = dt.Rows[0]["ProfileImage"]?.ToString();
        //            imgProfile.ImageUrl = !string.IsNullOrEmpty(imgPath)
        //                ? "~/" + imgPath
        //                : "~/img/default-profile.png";
        //        }
        //    }
        //    catch (Exception ex)
        //    {
        //        lblMsg.ForeColor = System.Drawing.Color.Red;
        //        lblMsg.Text = "Error loading profile: " + ex.Message;
        //    }
        //}
        private void LoadOrganizerProfile()
        {
            try
            {
                if (!TryGetUserId(out int userId))
                    return;

                DataTable dt = service.GetOrganizerProfile(userId);

                if (dt.Rows.Count > 0)
                {
                    txtFullName.Text = dt.Rows[0]["FullName"].ToString();
                    txtEmail.Text = dt.Rows[0]["Email"].ToString();
                    txtPhone.Text = dt.Rows[0]["Phone"].ToString();
                    txtOrgName.Text = dt.Rows[0]["OrganizationName"].ToString();

                    string imgPath = dt.Rows[0]["ProfileImage"]?.ToString();
                    imgProfile.ImageUrl = !string.IsNullOrEmpty(imgPath)
                        ? "~/" + imgPath
                        : "~/img/default-profile.png";
                }
            }
            catch (Exception ex)
            {
                lblMsg.ForeColor = System.Drawing.Color.Red;
                lblMsg.Text = "Error loading profile: " + ex.Message;
            }
        }



        //protected void btnUpdate_Click(object sender, EventArgs e)
        //{
        //    try
        //    {
        //        if (!TryGetUserId(out int userId))
        //            return;

        //        Organizer org = new Organizer
        //        {
        //            UserID = userId,
        //            FullName = txtFullName.Text.Trim(),
        //            Email = txtEmail.Text.Trim(),
        //            Phone = txtPhone.Text.Trim(),
        //            OrganizationName = txtOrgName.Text.Trim()
        //        };


        //        string profileImagePath = HandleProfileImageUpload();
        //        org.ProfileImage = profileImagePath;

        //        int result = org.UpdateOrganizerProfile();

        //        lblMsg.ForeColor = result > 0 ? System.Drawing.Color.Green : System.Drawing.Color.Red;
        //        lblMsg.Text = result > 0 ? "Profile updated successfully!" : "Failed to update profile!";

        //        LoadOrganizerProfile();
        //    }
        //    catch (Exception ex)
        //    {
        //        lblMsg.ForeColor = System.Drawing.Color.Red;
        //        lblMsg.Text = "Error updating profile: " + ex.Message;
        //    }
        //}
        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            try
            {
                if (!TryGetUserId(out int userId))
                    return;

                string profileImagePath = HandleProfileImageUpload();

                int result = service.UpdateOrganizerProfile(
                    userId,
                    txtFullName.Text.Trim(),
                    txtEmail.Text.Trim(),
                    txtPhone.Text.Trim(),
                    txtOrgName.Text.Trim(),
                    profileImagePath
                );

                lblMsg.ForeColor = result > 0 ? System.Drawing.Color.Green : System.Drawing.Color.Red;
                lblMsg.Text = result > 0 ? "Profile updated successfully!" : "Failed to update profile!";

                LoadOrganizerProfile();
            }
            catch (Exception ex)
            {
                lblMsg.ForeColor = System.Drawing.Color.Red;
                lblMsg.Text = "Error updating profile: " + ex.Message;
            }
        }

        private string HandleProfileImageUpload()
        {
            string saveFolder = Server.MapPath("~/Uploads/ProfileImages/");

            if (!Directory.Exists(saveFolder))
                Directory.CreateDirectory(saveFolder);

            if (fuProfileImage.HasFile)
            {
                string fileName = Guid.NewGuid() + Path.GetExtension(fuProfileImage.FileName);
                string savePath = Path.Combine(saveFolder, fileName);
                fuProfileImage.SaveAs(savePath);
                return "Uploads/ProfileImages/" + fileName;
            }
            else
            {

                if (TryGetUserId(out int userId))
                {

                    DataTable dt = service.GetAllOrganizers();

                    if (dt.Rows.Count > 0)
                        return dt.Rows[0]["ProfileImage"]?.ToString() ?? "";
                }
            }

            return "";
        }


        private bool TryGetUserId(out int userId)
        {
            userId = 0;

            if (Session["UserID"] == null || !int.TryParse(Session["UserID"].ToString(), out userId))
            {
                lblMsg.ForeColor = System.Drawing.Color.Red;
                lblMsg.Text = "You must be logged in!";
                return false;
            }

            return true;
        }
    }
}

