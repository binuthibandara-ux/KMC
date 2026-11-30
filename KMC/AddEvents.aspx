<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddEvents.aspx.cs" Inherits="KMC.AddEvents" %>


<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Event Management</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link rel="stylesheet" href="css/addevents.css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="container mt-4">
            <h3 class="text-center mb-4">Event Management</h3>

            <asp:Label ID="lblMsg" runat="server"></asp:Label>

            <div class="mb-3">
                <label>Event Name</label>
                <asp:TextBox ID="txtEventName" runat="server" CssClass="form-control"></asp:TextBox>
            </div>

            <div class="mb-3">
                <label>Date</label>
                <asp:TextBox ID="txtEventDate" runat="server" TextMode="Date" CssClass="form-control"></asp:TextBox>
            </div>

            <div class="mb-3">
                <label>Time</label>
                <asp:TextBox ID="txtEventTime" runat="server" TextMode="Time" CssClass="form-control"></asp:TextBox>
            </div>

            <div class="mb-3">
                <label>Location</label>
                <asp:TextBox ID="txtLocation" runat="server" CssClass="form-control"></asp:TextBox>
            </div>

            <div class="mb-3">
                <label>Description</label>
                <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control"></asp:TextBox>
            </div>

            <div class="mb-3">
                <label>Category</label>
                <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-control"></asp:DropDownList>
            </div>

            <div class="mb-3">
                <asp:Button ID="btnAdd" runat="server" Text="Add Event" CssClass="btn btn-success me-2" OnClick="btnAdd_Click"/>

            </div>

            <div class="mt-4">
                <asp:GridView ID="gvEvents" runat="server" AutoGenerateColumns="false" CssClass="table table-bordered">
                    <Columns>
                        <asp:BoundField DataField="EventID" HeaderText="ID" ReadOnly="true" />
                        <asp:BoundField DataField="EventName" HeaderText="Name" />
                        <asp:BoundField DataField="EventDate" HeaderText="Date" DataFormatString="{0:yyyy-MM-dd}" />
                        <asp:BoundField DataField="EventTime" HeaderText="Time" />
                        <asp:BoundField DataField="Location" HeaderText="Location" />
                        <asp:BoundField DataField="Description" HeaderText="Description" />
                        <asp:BoundField DataField="CategoryName" HeaderText="Category" />
                        <asp:BoundField DataField="OrganizerName" HeaderText="Organizer" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </form>
</body>
</html>


