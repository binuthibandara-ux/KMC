<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MyEvents.aspx.cs" Inherits="KMC.MyEvents" %>



<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>My Events</title>
    <link rel="stylesheet" href="css/myevents.css" />
</head>
<body>
    <form id="form1" runat="server">
        <h2>My Events</h2>

        <asp:Label ID="lblMsg" runat="server"></asp:Label>

        <asp:GridView ID="gvMyEvents" runat="server" AutoGenerateColumns="false" CssClass="gridView"
                      OnRowCommand="gvMyEvents_RowCommand">
            <Columns>
                <asp:BoundField DataField="EventID" HeaderText="Event ID" />
                <asp:BoundField DataField="EventName" HeaderText="Event Name" />
                <asp:BoundField DataField="EventDate" HeaderText="Date" DataFormatString="{0:yyyy-MM-dd}" />
                <asp:BoundField DataField="EventTime" HeaderText="Time" DataFormatString="{0:hh\\:mm}" />
                <asp:BoundField DataField="Location" HeaderText="Location" />
                <asp:BoundField DataField="Description" HeaderText="Description" />
                <asp:BoundField DataField="CategoryName" HeaderText="Category" />

               <%-- <asp:ButtonField ButtonType="Button" CommandName="EditEvent" Text="Edit" CommandArgument="<%# Eval('EventID') %>" />
                <asp:ButtonField ButtonType="Button" CommandName="DeleteEvent" Text="Delete" CommandArgument="<%# Eval('EventID') %>" />
              --%>
              <asp:TemplateField>
    <ItemTemplate>
        <asp:Button ID="btnEdit" runat="server" Text="Edit" 
            CommandName="EditEvent" CommandArgument='<%# Eval("EventID") %>' CssClass="btn btn-primary"/>
    </ItemTemplate>
</asp:TemplateField>

<asp:TemplateField>
    <ItemTemplate>
        <asp:Button ID="btnDelete" runat="server" Text="Delete" 
            CommandName="DeleteEvent" CommandArgument='<%# Eval("EventID") %>' CssClass="btn btn-danger"/>
    </ItemTemplate>
</asp:TemplateField>
       <asp:TemplateField HeaderText="Participants">
    <ItemTemplate>
        <asp:Button ID="btnView" runat="server" Text="View Participants"
            CommandName="ViewParticipants"
            CommandArgument='<%# Eval("EventID") %>'
            CssClass="btn btn-success" />
    </ItemTemplate>
</asp:TemplateField>
   
            </Columns>
        </asp:GridView>
        
    </form>
    

</body>
</html>