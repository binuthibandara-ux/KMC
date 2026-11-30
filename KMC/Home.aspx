<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="KMC.Home" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>KMC_EVENTS HOME</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <link rel="stylesheet" href="CSS/styles.css">

</head>


<body>

<form id="form1" runat="server">
<asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

<!-- HEADER -->

<div class="header">

<div class="left-header">

<asp:Image ID="logo" runat="server" ImageUrl="img/logo.png" CssClass="logo"/>

<asp:Label ID="lblName" runat="server" Text="KMC Event Management" CssClass="site-name"></asp:Label>

</div>

<div class="right-header">

<asp:HyperLink ID="home" runat="server" NavigateUrl="Home.aspx" CssClass="navlink">Home</asp:HyperLink>

<div class="dropdown">

<a class="dropdown-toggle " href="#" role="button" data-bs-toggle="dropdown">
Events
</a>

<ul class="dropdown-menu">


<li>
    <asp:LinkButton ID="lnkCommunity" runat="server" CssClass="dropdown-item"
        OnClick="Category_Click" CommandArgument="267">
        Community Events
    </asp:LinkButton>
</li>

<li><hr class="dropdown-divider" /></li>

<li>
    <asp:LinkButton ID="lnkSocial" runat="server" CssClass="dropdown-item"
        OnClick="Category_Click" CommandArgument="268">
        Social Events
    </asp:LinkButton>
</li>

<li><hr class="dropdown-divider" /></li>

<li>
    <asp:LinkButton ID="lnkYouth" runat="server" CssClass="dropdown-item"
        OnClick="Category_Click" CommandArgument="269">
        Youth Activities
    </asp:LinkButton>
</li>

<li><hr class="dropdown-divider" /></li>

<li>
    <asp:LinkButton ID="lnkSports" runat="server" CssClass="dropdown-item"
        OnClick="Category_Click" CommandArgument="270">
        Sports Events
    </asp:LinkButton>
</li>

<li><hr class="dropdown-divider" /></li>

<li>
    <asp:LinkButton ID="lnkCultural" runat="server" CssClass="dropdown-item"
        OnClick="Category_Click" CommandArgument="271">
        Cultural Events
    </asp:LinkButton>
</li>

<li><hr class="dropdown-divider" /></li>

<li>
    <asp:LinkButton ID="lnkEdu" runat="server" CssClass="dropdown-item"
        OnClick="Category_Click" CommandArgument="272">
        Educational Events
    </asp:LinkButton>
</li>

<li><hr class="dropdown-divider" /></li>

<li>
    <asp:LinkButton ID="lnkBusiness" runat="server" CssClass="dropdown-item"
        OnClick="Category_Click" CommandArgument="273">
        Business Events
    </asp:LinkButton>
</li>
</ul>
</div>

<asp:HyperLink ID="login" runat="server" NavigateUrl="Login.aspx" CssClass="navlink">Login</asp:HyperLink>

</div>

</div>


<!-- HERO SECTION WITH BOOTSTRAP CAROUSEL -->

<div id="eventCarousel" class="carousel slide" data-bs-ride="carousel">

<div class="carousel-inner">

<!-- Slide 1 -->

<div class="carousel-item active">

<img src="img/s1.png" class="d-block w-100 hero-img">

<div class="carousel-caption">
<div class="center-text">

<h1 class="hero-text">Discover Events in Kandy</h1>

</div>

</div>

</div>


<!-- Slide 2 -->

<div class="carousel-item">

<img src="img/s2.png" class="d-block w-100 hero-img">

<div class="carousel-caption">
<div class="center-text">

<h1 class="hero-text">Join Cultural Festivals</h1>

</div>

</div>

</div>


<!-- Slide 3 -->

<div class="carousel-item">

<img src="img/s3.png" class="d-block w-100 hero-img">

<div class="carousel-caption">
<div class="center-text">

<h1 class="hero-text">Explore Community Activities</h1>


</div>
</div>

</div>
<!-- Slide 4 -->

<div class="carousel-item">

<img src="img/s4.png" class="d-block w-100 hero-img">

<div class="carousel-caption">
<div class="center-text">

<h1 class="hero-text">Sports & Youth Activities</h1>

</div>
</div>

</div>

</div>


<!-- Carousel Controls -->

<button class="carousel-control-prev" type="button" data-bs-target="#eventCarousel" data-bs-slide="prev">

<span class="carousel-control-prev-icon"></span>

</button>

<button class="carousel-control-next" type="button" data-bs-target="#eventCarousel" data-bs-slide="next">

<span class="carousel-control-next-icon"></span>

</button>

</div>



<!-- SEARCH SECTION -->

<div class ="search-section">

    
    <asp:TextBox ID="txtDate" runat="server" CssClass="from-control search-input" TextMode="Date"></asp:TextBox>
    <asp:DropDownList ID="ddlCategory" runat="server" CssClass="from-control search-input">
        <asp:ListItem Value="--Select Category --"></asp:ListItem>
        <asp:ListItem >Community Events</asp:ListItem>
        <asp:ListItem >Social Events</asp:ListItem>
        <asp:ListItem >Youth Activities</asp:ListItem>
        <asp:ListItem >Sports Events</asp:ListItem>
        <asp:ListItem >Cultural Events</asp:ListItem>
        <asp:ListItem >Educational Events</asp:ListItem>
        <asp:ListItem >Business Events</asp:ListItem>
    </asp:DropDownList>
    <asp:Button ID="btnSearch" runat="server" 
    Text="Search" 
    CssClass="btn btn-success"
    OnClick="btnSearch_Click"/>
</div>

<!-- UPCOMING EVENTS -->

<h2 class="section-title">Upcoming Events</h2>
<div class="event-container">

<asp:Repeater ID="rptUpcoming" runat="server" OnItemCommand="rptUpcoming_ItemCommand">
    <ItemTemplate>

        <div class="card event-card">

            

            <div class="card-body">
                <h5><%# Eval("EventName") %></h5>

                <p><b>Date:</b> <%# Eval("EventDate", "{0:yyyy-MM-dd}") %></p>
                <p><b>Time:</b> <%# Eval("EventTime") %></p>
                <p><b>Location:</b> <%# Eval("Location") %></p>

                <p>
                    <%# Eval("Description").ToString().Length > 80 
                        ? Eval("Description").ToString().Substring(0,80) + "..." 
                        : Eval("Description") %>
                </p>
               <%--  --%>

              <asp:Button ID="btnView"
                  runat="server"
                  CssClass="btn btn-primary"
               Text ="Register"
     PostBackUrl='<%# "PublicUserRegistration.aspx?EventID=" + Eval("EventID") %>' />

            </div>

        </div>

    </ItemTemplate>
</asp:Repeater>
</div>

<div class="modal fade" id="eventModal" tabindex="-1">
  <div class="modal-dialog modal-lg">
    <div class="modal-content">

      <div class="modal-header">
        <h5 class="modal-title">Events</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>

      <div class="modal-body">

        <div class="d-flex flex-row overflow-auto" style="gap:15px;">

          <asp:Repeater ID="rptCategoryEvents" runat="server">
            <ItemTemplate>

              <div class="card" style="min-width:300px;">
                <div class="card-body">

                  <h5><%# Eval("EventName") %></h5>
                  <p><b>Date:</b> <%# Eval("EventDate","{0:yyyy-MM-dd}") %></p>
                  <p><b>Location:</b> <%# Eval("Location") %></p>
                  <p><b>Organizer:</b> <%# Eval("OrganizationName") %></p>

                  <asp:Button ID="btnRegister" runat="server"
                    Text="Register"
                    CssClass="btn btn-success"
                    PostBackUrl='<%# "PublicUserRegistration.aspx?EventID=" + Eval("EventID") %>' />

                </div>
              </div>

            </ItemTemplate>
          </asp:Repeater>

        </div>

      </div>

    </div>
  </div>
</div>

<!-- FOOTER -->

<asp:Panel ID="footer" runat="server" CssClass="footer">

<div class="footer-content">

<div>
<h4>KMC Events</h4>
<p>Official event management system for Kandy Municipal Council.</p>
</div>

<div>
<h4>Quick Links</h4>
<p><a href="Default.aspx">Home</a></p>
<p><a href="Events.aspx">Events</a></p>
<p><a href="Organizer/Login.aspx">Organizer Login</a></p>
</div>

<div>
<h4>Contact</h4>
<p>Kandy Municipal Council</p>
<p>Email: kmc@kandy.lk</p>
<p>Phone: +94 81 2222233</p>
</div>
<!-- SOCIAL MEDIA -->

<div>
<h4>Follow Us</h4>

<a href="#">
<img src="img/facebooklogo.png" class="social-icon" />
</a>

<a href="#">
<img src="img/instagramlogo.png" class="social-icon" />
</a>

<a href="#">
<img src="img/youtubelogo.png" class="social-icon" />
</a>

<a href="#">
<img src="img/twitterlogo.png" class="social-icon" />
</a>

</div>

</div>


<div class="footer-bottom">

© 2026 KMC Event Management System

</div>

</asp:Panel>

</form>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
