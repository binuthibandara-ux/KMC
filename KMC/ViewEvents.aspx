<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ViewEvents.aspx.cs" Inherits="KMC.ViewEvents" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>All Events</title>
    <link rel="stylesheet" href="css/viewevents.css" />
</head>
<body>
    <form id="form1" runat="server">
        <h2>All Events</h2>

        <asp:Label ID="lblMsg" runat="server"></asp:Label>

        <asp:GridView ID="gvEvents" runat="server" AutoGenerateColumns="false" CssClass="gridView">
            <Columns>
                <asp:BoundField DataField="EventID" HeaderText="Event ID" />
                <asp:BoundField DataField="EventName" HeaderText="Event Name" />
                <asp:BoundField DataField="EventDate" HeaderText="Date" />
                <asp:BoundField DataField="EventTime" HeaderText="Time" />
                <asp:BoundField DataField="Location" HeaderText="Location" />
                <asp:BoundField DataField="Description" HeaderText="Description" />
                <asp:BoundField DataField="CategoryName" HeaderText="Category" />
                <asp:BoundField DataField="OrganizerName" HeaderText="Organizer" />
            </Columns>
        </asp:GridView>

    </form>
</body>
</html>