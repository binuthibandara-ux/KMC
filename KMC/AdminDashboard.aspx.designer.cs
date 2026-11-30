namespace kmc
{
    public partial class AdminDashboard
    {
        protected global::System.Web.UI.HtmlControls.HtmlForm form1;
        protected global::System.Web.UI.WebControls.Label lblAdminName;
        protected global::System.Web.UI.WebControls.Label lblPendingCount;
        protected global::System.Web.UI.WebControls.Label lblTotalEventsCount;
        protected global::System.Web.UI.WebControls.Label lblUsersCount;
        protected global::System.Web.UI.WebControls.Label lblUnreadMessagesCount;
        protected global::System.Web.UI.WebControls.Label lblMessage;
        protected global::System.Web.UI.WebControls.Repeater rptPendingEvents;
        protected global::System.Web.UI.WebControls.Repeater rptAdminEvents;
        protected global::System.Web.UI.WebControls.Repeater rptUsers;
        protected global::System.Web.UI.WebControls.Repeater rptContactMessages;
        protected global::System.Web.UI.WebControls.Label lblAdminTotalRevenue;
        protected global::System.Web.UI.WebControls.Label lblAdminTotalTickets;
        protected global::System.Web.UI.WebControls.Label lblAdminTopEvent;
        protected global::System.Web.UI.WebControls.Label lblAdminTopOrganizer;
        protected global::System.Web.UI.WebControls.Repeater rptAdminRevenue;
        protected global::System.Web.UI.WebControls.TextBox txtTitle;
        protected global::System.Web.UI.WebControls.TextBox txtDesc;
        protected global::System.Web.UI.WebControls.TextBox txtDate;
        protected global::System.Web.UI.WebControls.DropDownList ddlType;
        protected global::System.Web.UI.WebControls.TextBox txtLocation;
        protected global::System.Web.UI.WebControls.TextBox txtCapacity;
        protected global::System.Web.UI.WebControls.TextBox txtPrice;
        protected global::System.Web.UI.WebControls.Button btnSaveEvent;
        protected global::System.Web.UI.WebControls.HiddenField hdnEditEventId;
        protected global::System.Web.UI.WebControls.TextBox txtEditTitle;
        protected global::System.Web.UI.WebControls.TextBox txtEditDesc;
        protected global::System.Web.UI.WebControls.TextBox txtEditDate;
        protected global::System.Web.UI.WebControls.DropDownList ddlEditType;
        protected global::System.Web.UI.WebControls.TextBox txtEditLocation;
        protected global::System.Web.UI.WebControls.TextBox txtEditCapacity;
        protected global::System.Web.UI.WebControls.TextBox txtEditPrice;
        protected global::System.Web.UI.WebControls.Button btnUpdateEvent;
        protected global::System.Web.UI.WebControls.HiddenField hdnActionId;
        protected global::System.Web.UI.WebControls.HiddenField hdnActionType;
        protected global::System.Web.UI.WebControls.Button btnTriggerAction;
    }
}
