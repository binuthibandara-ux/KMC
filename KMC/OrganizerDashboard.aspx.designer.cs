namespace kmc
{
    public partial class OrganizerDashboard
    {
        protected global::System.Web.UI.HtmlControls.HtmlForm form1;
        protected global::System.Web.UI.WebControls.HiddenField hdnActiveTab;
        protected global::System.Web.UI.WebControls.Label lblOrganizerName;
        protected global::System.Web.UI.WebControls.Label lblTotalEvents;
        protected global::System.Web.UI.WebControls.Label lblActiveEvents;
        protected global::System.Web.UI.WebControls.Label lblPendingEvents;
        protected global::System.Web.UI.WebControls.Label lblTotalRegistrations;
        protected global::System.Web.UI.WebControls.Label lblMessage;
        protected global::System.Web.UI.WebControls.Repeater rptOrganizerEvents;
        protected global::System.Web.UI.WebControls.DropDownList ddlFilterEvent;
        protected global::System.Web.UI.WebControls.Repeater rptMasterRoster;
        protected global::System.Web.UI.WebControls.Label lblOrganizerTotalRevenue;
        protected global::System.Web.UI.WebControls.Label lblOrganizerTicketsSold;
        protected global::System.Web.UI.WebControls.Label lblOrganizerTopEvent;
        protected global::System.Web.UI.WebControls.Repeater rptOrganizerRevenue;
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
        protected global::System.Web.UI.WebControls.HiddenField hdnDeleteId;
        protected global::System.Web.UI.WebControls.Button btnTriggerDelete;
        protected global::System.Web.UI.WebControls.Button btnTriggerEditLoad;
        protected global::System.Web.UI.WebControls.Button btnTriggerFilterEvent;
    }
}
