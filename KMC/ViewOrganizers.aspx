<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ViewOrganizers.aspx.cs" Inherits="KMC.ViewOrganizers" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Registered Organizers</title>
    <link  rel="stylesheet" href="css/vieworganizers.css"/>
</head>
<body>
    <form id="form1" runat="server">
        <h2>Registered Organizers</h2>
        <asp:GridView ID="gvOrganizer" runat="server" AutoGenerateColumns="false" CssClass="gridView">
            <Columns>
                <asp:BoundField DataField="OrganizerID" HeaderText="Organizer ID" SortExpression="OrganizerID"></asp:BoundField>
                <asp:BoundField DataField="FullName" HeaderText="Full Name" SortExpression="FullName"></asp:BoundField>
                <asp:BoundField DataField="OrganizationName" HeaderText="Organization Name" SortExpression="OrganizationName"></asp:BoundField>
                <asp:BoundField DataField="Username" HeaderText="Username" SortExpression="Username"></asp:BoundField>
                <asp:BoundField DataField="Email" HeaderText="Email" SortExpression="Email"></asp:BoundField>
                <asp:BoundField DataField="Phone" HeaderText="Phone" SortExpression="Phone"></asp:BoundField>
            </Columns>
        </asp:GridView>


    </form>
</body>
</html>
