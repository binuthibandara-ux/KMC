<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ViewParticipants.aspx.cs" Inherits="KMC.ViewParticipants" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>View Participants</title>
    <link rel="stylesheet" href="css/viewparticipants.css" />
</head>
<body>
    <form id="form1" runat="server">
    <h2>Event Participants</h2>
        <asp:GridView ID="gvParticipants" runat="server" AutoGenerateColumns="true" CssClass="gridView"></asp:GridView>
<asp:Label ID="lblMsg" runat="server" ></asp:Label>
    </form>
</body>
</html>
