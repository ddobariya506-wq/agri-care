<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CropDetail.aspx.cs" Inherits="WebApplication2.Pages.CropDetail" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Crop Details - AgriCare</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif; background-color: #f5f4ef; color: #1a1a1a; }
        .navbar { background-color: #ffffff; border-bottom: 1px solid #e2e8f0; padding: 18px 60px; display: flex; justify-content: space-between; align-items: center; }
        .brand-logo { font-size: 26px; font-weight: 800; color: #1b4d3e; text-decoration: none; letter-spacing: -0.5px; }
        .nav-links { display: flex; gap: 24px; align-items: center; flex-wrap: wrap; }
        .nav-links a { text-decoration: none; color: #666666; font-size: 13.5px; font-weight: 500; }
        .nav-links a:hover { color: #1b4d3e; }
        .nav-links a.active { color: #1b4d3e; font-weight: 700; border-bottom: 2px solid #1b4d3e; padding-bottom: 3px; }
        .container { max-width: 1020px; margin: 0 auto; padding: 30px 20px 40px 20px; }
        .back-link { color: #1b4d3e; text-decoration: none; font-size: 13px; font-weight: 600; display: inline-block; margin-bottom: 10px; }
        .page-title { font-size: 32px; font-weight: 800; color: #111111; margin-bottom: 4px; }
        .page-subtitle { color: #6b7280; font-size: 14px; margin-bottom: 24px; line-height: 1.5; }
        .hero-grid { display: grid; grid-template-columns: 1.8fr 1fr; gap: 24px; margin-bottom: 36px; }
        .hero-image { width: 100%; height: 330px; object-fit: cover; border-radius: 10px; display: block; }
        .facts-card { background-color: #ffffff; border-radius: 10px; padding: 22px 24px; box-shadow: 0 1px 3px rgba(0,0,0,0.03); }
        .facts-title { font-size: 16px; font-weight: 700; color: #111111; padding-bottom: 12px; border-bottom: 1px solid #eeeeee; margin-bottom: 18px; }
        .fact-item { display: flex; align-items: flex-start; gap: 12px; margin-bottom: 16px; }
        .fact-item:last-child { margin-bottom: 0; }
        .fact-icon { color: #1b4d3e; width: 18px; height: 18px; flex-shrink: 0; margin-top: 2px; }
        .fact-content { display: flex; flex-direction: column; }
        .fact-label { font-size: 11px; color: #888888; line-height: 1.2; margin-bottom: 2px; }
        .fact-value { font-size: 13.5px; font-weight: 700; color: #111111; line-height: 1.3; }
        .guide-header { font-size: 20px; font-weight: 800; color: #111111; margin-bottom: 20px; display: flex; align-items: center; gap: 8px; }
        .guide-header-bar { color: #1b4d3e; font-weight: 900; font-size: 22px; }
        .guide-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; }
        .guide-card { background-color: #ffffff; border-radius: 10px; padding: 22px 24px; box-shadow: 0 1px 3px rgba(0,0,0,0.03); }
        .guide-card-full { grid-column: 1 / -1; }
        .guide-card-title-row { display: flex; align-items: center; gap: 10px; margin-bottom: 12px; }
        .guide-icon { color: #1b4d3e; width: 18px; height: 18px; flex-shrink: 0; }
        .guide-card-title { font-size: 15px; font-weight: 700; color: #111111; }
        .guide-card-body { font-size: 13px; line-height: 1.65; color: #4a5568; }
        .footer-wrapper { background-color: #eae8e1; width: 100%; padding: 24px 60px; margin-top: 40px; border-top: 1px solid #e0ded7; }
        .footer-logo { font-size: 18px; font-weight: 800; color: #1b4d3e; }
        @media (max-width: 820px) { .hero-grid, .guide-grid { grid-template-columns: 1fr; } .navbar { padding: 16px 20px; } }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <nav class="ag-uniform-navbar" style="display:flex; align-items:center; justify-content:space-between; padding:0 60px; height:60px; background-color:#ffffff; border-bottom:1px solid #eaeaea; position:sticky; top:0; z-index:1000; width:100%; box-sizing:border-box; font-family:-apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Helvetica, Arial, sans-serif;">
            <a href="Home.aspx" style="font-size:20px; font-weight:800; color:#111827; text-decoration:none; letter-spacing:-0.02em;">AgriCare</a>
            <ul style="display:flex; align-items:center; gap:32px; list-style:none; margin:0; padding:0;">
                <li><a href="Home.aspx" style="text-decoration:none; font-size:14.5px; color:#4b5563; font-weight:500;">Home</a></li>
                <li><a href="About.aspx" style="text-decoration:none; font-size:14.5px; color:#4b5563; font-weight:500;">About</a></li>
                <li><a href="Crops.aspx" style="text-decoration:none; font-size:14.5px; color:#111827; font-weight:600;">Crops</a></li>
                <li><a href="Fertilizers.aspx" style="text-decoration:none; font-size:14.5px; color:#4b5563; font-weight:500;">Fertilizers</a></li>
                <li><a href="Diseases.aspx" style="text-decoration:none; font-size:14.5px; color:#4b5563; font-weight:500;">Diseases</a></li>
                <li><a href="Seasons.aspx" style="text-decoration:none; font-size:14.5px; color:#4b5563; font-weight:500;">Seasons</a></li>
                <% if (Session["UserId"] != null) { %>
                <li><a href="YourSoil.aspx" style="text-decoration:none; font-size:14.5px; color:#4b5563; font-weight:500;">Your Soil</a></li>
                <% } %>
            </ul>
            <ul style="display:flex; align-items:center; gap:28px; list-style:none; margin:0; padding:0;">
                <% if (Session["UserId"] != null) { %>
                    <% if (string.Equals(Convert.ToString(Session["UserRole"]), "Admin", StringComparison.OrdinalIgnoreCase)) { %>
                        <li><a href="../Admin/AdminDashboard.aspx" style="text-decoration:none; color:#4b5563; font-size:14.5px; font-weight:500;">Admin</a></li>
                    <% } %>
                    <li><a href="profile.aspx" style="text-decoration:none; color:#4b5563; font-size:14.5px; font-weight:500;"><%= Server.HtmlEncode(Convert.ToString(Session["UserName"] ?? "Profile")) %></a></li>
                    <li><a href="Logout.aspx" style="text-decoration:none; color:#4b5563; font-size:14.5px; font-weight:500;">Logout</a></li>
                <% } else { %>
                    <li><a href="Login.aspx" style="text-decoration:none; color:#4b5563; font-size:14.5px; font-weight:500;">Login</a></li>
                    <li><a href="Register.aspx" style="text-decoration:none; color:#4b5563; font-size:14.5px; font-weight:500;">Register</a></li>
                <% } %>
            </ul>
        </nav>

        <div class="container">
            <a href="Crops.aspx" class="back-link">&larr; Back to Crops</a>
            <h1 class="page-title"><asp:Label ID="lblName" runat="server" /></h1>
            <p class="page-subtitle"><asp:Label ID="lblSubtitle" runat="server" /></p>

            <div class="hero-grid">
                <div>
                    <asp:Image ID="imgCrop" runat="server" CssClass="hero-image" />
                </div>
                <div class="facts-card">
                    <h3 class="facts-title">Quick Facts</h3>
                    <div class="fact-item">
                        <svg class="fact-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="4" width="18" height="18" rx="2" ry="2"></rect><line x1="16" y1="2" x2="16" y2="6"></line><line x1="8" y1="2" x2="8" y2="6"></line><line x1="3" y1="10" x2="21" y2="10"></line></svg>
                        <div class="fact-content">
                            <span class="fact-label">Growing Season</span>
                            <asp:Label ID="lblSeason" runat="server" CssClass="fact-value" />
                        </div>
                    </div>
                    <div class="fact-item">
                        <svg class="fact-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M2 20h20"></path><path d="M5 16l4-8 4 5 3-4 3 7"></path></svg>
                        <div class="fact-content">
                            <span class="fact-label">Soil Type</span>
                            <asp:Label ID="lblSoil" runat="server" CssClass="fact-value" />
                        </div>
                    </div>
                    <div class="fact-item">
                        <svg class="fact-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M12 2.69l5.66 5.66a8 8 0 1 1-11.31 0z"></path></svg>
                        <div class="fact-content">
                            <span class="fact-label">Water Requirement</span>
                            <asp:Label ID="lblWater" runat="server" CssClass="fact-value" />
                        </div>
                    </div>
                    <div class="fact-item">
                        <svg class="fact-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"></circle><polyline points="12 6 12 12 16 14"></polyline></svg>
                        <div class="fact-content">
                            <span class="fact-label">Duration</span>
                            <asp:Label ID="lblDuration" runat="server" CssClass="fact-value" />
                        </div>
                    </div>
                </div>
            </div>

            <h2 class="guide-header"><span class="guide-header-bar">|</span> Guide</h2>
            <div class="guide-grid">
                <div class="guide-card">
                    <div class="guide-card-title-row">
                        <svg class="guide-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M12 22v-9"></path><path d="M12 13C7 13 4 8 4 3c5 0 10 3 10 8"></path><path d="M12 13c5 0 8-5 8-10-5 0-10 3-10 8"></path></svg>
                        <span class="guide-card-title">Crop Overview</span>
                    </div>
                    <p class="guide-card-body"><asp:Label ID="lblDescription" runat="server" /></p>
                </div>

                <div class="guide-card">
                    <div class="guide-card-title-row">
                        <svg class="guide-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M12 2a10 10 0 0 1 10 10c0 5.523-4.477 10-10 10S2 17.523 2 12 6.477 2 12 2z"></path><path d="M12 6v12"></path></svg>
                        <span class="guide-card-title">Farming &amp; Cultivation Tips</span>
                    </div>
                    <p class="guide-card-body"><asp:Label ID="lblTips" runat="server" /></p>
                </div>

                <div class="guide-card">
                    <div class="guide-card-title-row">
                        <svg class="guide-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M2 12h20"></path><path d="M2 17h20"></path><path d="M2 7h20"></path></svg>
                        <span class="guide-card-title">Watering &amp; Soil Guidance</span>
                    </div>
                    <p class="guide-card-body"><asp:Label ID="lblWaterSoilGuide" runat="server" /></p>
                </div>

                <div class="guide-card">
                    <div class="guide-card-title-row">
                        <svg class="guide-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M10 2v7.527a2 2 0 0 1-.211.896L4.72 20.55A2 2 0 0 0 6.516 23.5h10.968a2 2 0 0 0 1.796-2.95L14.21 10.423a2 2 0 0 1-.21-.896V2"></path></svg>
                        <span class="guide-card-title">Season &amp; Harvesting</span>
                    </div>
                    <p class="guide-card-body"><asp:Label ID="lblHarvestGuide" runat="server" /></p>
                </div>
            </div>
        </div>        <footer style="background-color:#efeee9; border-top:1px solid #dcdbd4; width:100%; height:64px; margin-top:40px; display:flex; align-items:center; padding:0 48px; box-sizing:border-box;">
            <div style="max-width:1140px; width:100%; margin:0 auto; display:flex; align-items:center; justify-content:space-between;">
                <span style="font-size:18px; font-weight:800; color:#1b4d3e; letter-spacing:-0.3px;">AgriCare</span>
            </div>
        </footer>
    </form>
</body>
</html>
