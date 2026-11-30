<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="OrganizerProfile.aspx.cs" Inherits="KMC.OrganizerProfile" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Organizer Profile</title>
    <link rel="stylesheet" href="css/organizerprofile.css" />
</head>
<body>
    <form id="form1" runat="server">
        <h2>Organizer Profile</h2>
        <asp:Label ID="lblMsg" runat="server"  ForeColor="Red"></asp:Label>
     <table>
     <tr>
    <td>Profile Image:</td>
    <td>
        <asp:Image ID="imgProfile" runat="server" Width="150px" Height="150px" />
        <be />
        <asp:FileUpload ID="fuProfileImage" runat="server" />
    </td>
</tr>
     
       <tr>
         <td>Full Name:</td>
         <td><asp:TextBox ID="txtFullName" runat="server"></asp:TextBox></td>
       </tr>
       <tr>
         <td>Email:</td>
         <td>
             <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>
         </td>
       </tr>
       <tr>
       <td>Phone:</td>
       <td>
           <asp:TextBox ID="txtPhone" runat="server"></asp:TextBox>
         
       </td>
       </tr>
       <tr>
       <td>Organization Name:</td>
       <td>
           <asp:TextBox ID="txtOrgName" runat="server"></asp:TextBox>
        
       </td>
       </tr>
       <tr>
         <td colspan="2">
             <asp:Button ID="btnUpdate" runat="server" Text="Update" OnClick="btnUpdate_Click" />
         </td>
       </tr>
     </table>   
    </form>
</body>
</html>
