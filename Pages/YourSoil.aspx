<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="YourSoil.aspx.cs" Inherits="WebApplication2.Pages.YourSoil" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Know Your Soil - AgriCare</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { 
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif; 
            background-color: #f5f3ec; 
            color: #111827; 
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        /* Navigation Header */
        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 16px 48px;
            background: #ffffff;
            border-bottom: 1px solid #e5e7eb;
        }

        .brand-logo {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 22px;
            font-weight: 800;
            color: #0c5228;
            text-decoration: none;
        }

        .brand-logo svg {
            width: 26px;
            height: 26px;
            fill: #0c5228;
        }

        .nav-links {
            display: flex;
            gap: 28px;
            align-items: center;
        }

        .nav-item {
            font-size: 13.5px;
            color: #4b5563;
            text-decoration: none;
            font-weight: 500;
            padding-bottom: 4px;
            transition: color 0.2s;
        }

        .nav-item:hover {
            color: #111827;
        }

        .nav-item.active {
            color: #111827;
            font-weight: 700;
            border-bottom: 2px solid #111827;
        }

        /* Main Container */
        .container {
            max-width: 1120px;
            margin: 0 auto;
            padding: 48px 24px;
            width: 100%;
            flex: 1;
        }

        /* Hero Header Section */
        .hero-section {
            text-align: center;
            margin-bottom: 40px;
        }

        .hero-title {
            font-size: 34px;
            font-weight: 800;
            color: #111827;
            margin-bottom: 12px;
            letter-spacing: -0.5px;
        }

        .hero-subtitle {
            font-size: 14px;
            color: #4b5563;
            max-width: 620px;
            margin: 0 auto;
            line-height: 1.5;
        }

        /* Soil Cards Grid */
        .cards-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
            margin-bottom: 32px;
        }

        .soil-card {
            background: #ffffff;
            border-radius: 12px;
            padding: 24px 20px;
            position: relative;
            box-shadow: 0 2px 8px rgba(0,0,0,0.02);
            display: flex;
            flex-direction: column;
        }

        .badge-recommended {
            position: absolute;
            top: 16px;
            right: 16px;
            background-color: #15803d;
            color: #ffffff;
            font-size: 10px;
            font-weight: 700;
            padding: 3px 8px;
            border-radius: 12px;
        }

        .icon-circle {
            width: 40px;
            height: 40px;
            background-color: #f3f4f6;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 16px;
        }

        .icon-circle svg {
            width: 20px;
            height: 20px;
            stroke: #4b5563;
            fill: none;
            stroke-width: 1.8;
            stroke-linecap: round;
            stroke-linejoin: round;
        }

        .card-title {
            font-size: 16px;
            font-weight: 700;
            color: #111827;
            margin-bottom: 14px;
        }

        .feature-list {
            list-style: none;
            display: flex;
            flex-direction: column;
            gap: 10px;
        }

        .feature-item {
            font-size: 12.5px;
            color: #4b5563;
            display: flex;
            align-items: flex-start;
            gap: 8px;
            line-height: 1.4;
        }

        .icon-check {
            width: 14px;
            height: 14px;
            stroke: #6b7280;
            stroke-width: 2;
            fill: none;
            flex-shrink: 0;
            margin-top: 1px;
        }

        .icon-warn {
            width: 14px;
            height: 14px;
            stroke: #d97706;
            fill: none;
            stroke-width: 2;
            flex-shrink: 0;
            margin-top: 1px;
        }

        /* Why Soil Matters Section */
        .info-card {
            background: #ffffff;
            border-radius: 16px;
            padding: 32px;
            display: flex;
            gap: 32px;
            align-items: center;
            box-shadow: 0 2px 8px rgba(0,0,0,0.02);
        }

        .info-content {
            flex: 1;
        }

        .info-title {
            font-size: 22px;
            font-weight: 800;
            color: #111827;
            margin-bottom: 12px;
        }

        .info-text {
            font-size: 13.5px;
            color: #4b5563;
            line-height: 1.6;
            margin-bottom: 24px;
            max-width: 460px;
        }

        .btn-green {
            background-color: #0c5228;
            color: #ffffff;
            border: none;
            padding: 10px 18px;
            border-radius: 8px;
            font-size: 12.5px;
            font-weight: 600;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            text-decoration: none;
            transition: background-color 0.2s;
        }

        .btn-green:hover {
            background-color: #083c1d;
        }

        .info-image-container {
            width: 480px;
            height: 240px;
            border-radius: 12px;
            overflow: hidden;
            flex-shrink: 0;
        }

        .info-image-container img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        /* Footer */
        .footer {
            padding: 24px 48px;
            display: flex;
            align-items: center;
            background: transparent;
        }

        .footer-logo {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 15px;
            font-weight: 700;
            color: #0c5228;
        }

        .footer-logo svg {
            width: 18px;
            height: 18px;
            fill: #0c5228;
        }

        @media (max-width: 900px) {
            .cards-grid { grid-template-columns: 1fr 1fr; }
            .info-card { flex-direction: column; }
            .info-image-container { width: 100%; height: 200px; }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <nav class="ag-uniform-navbar" style="display:flex; align-items:center; justify-content:space-between; padding:0 60px; height:60px; background-color:#ffffff; border-bottom:1px solid #eaeaea; position:sticky; top:0; z-index:1000; width:100%; box-sizing:border-box; font-family:-apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Helvetica, Arial, sans-serif;">
            <a href="Home.aspx" style="font-size:20px; font-weight:800; color:#111827; text-decoration:none; letter-spacing:-0.02em;">AgriCare</a>
            <ul style="display:flex; align-items:center; gap:32px; list-style:none; margin:0; padding:0;">
                <li><a href="Home.aspx" style="text-decoration:none; font-size:14.5px; color:#4b5563; font-weight:500;">Home</a></li>
                <li><a href="About.aspx" style="text-decoration:none; font-size:14.5px; color:#4b5563; font-weight:500;">About</a></li>
                <li><a href="Crops.aspx" style="text-decoration:none; font-size:14.5px; color:#4b5563; font-weight:500;">Crops</a></li>
                <li><a href="Fertilizers.aspx" style="text-decoration:none; font-size:14.5px; color:#4b5563; font-weight:500;">Fertilizers</a></li>
                <li><a href="Diseases.aspx" style="text-decoration:none; font-size:14.5px; color:#4b5563; font-weight:500;">Diseases</a></li>
                <li><a href="Seasons.aspx" style="text-decoration:none; font-size:14.5px; color:#4b5563; font-weight:500;">Seasons</a></li>
                <% if (Session["UserId"] != null) { %>
                <li><a href="YourSoil.aspx" style="text-decoration:none; font-size:14.5px; color:#111827; font-weight:600;">Your Soil</a></li>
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

        <!-- Main Content Container -->
        <div class="container">
            <div class="hero-section">
                <h1 class="hero-title">Know Your Soil</h1>
                <p class="hero-subtitle">Understanding soil is important for healthy crop growth. Different soils support different types of agricultural success.</p>
            </div>

            <!-- Soil Cards Grid -->
            <div class="cards-grid">
                <asp:Repeater ID="rptSoils" runat="server">
                    <ItemTemplate>
                        <div class="soil-card">
                            <div class="icon-circle">
                                <svg viewBox="0 0 24 24"><path d="M12 2.69l5.66 5.66a8 8 0 1 1-11.31 0z"></path></svg>
                            </div>
                            <h3 class="card-title"><%# Server.HtmlEncode(Convert.ToString(Eval("Name"))) %></h3>
                            <p style="font-size:13px; color:#4b5563; line-height:1.5; margin-bottom:10px;"><%# Server.HtmlEncode(Convert.ToString(Eval("Description"))) %></p>
                            <ul class="feature-list">
                                <li class="feature-item">
                                    <svg class="icon-check" viewBox="0 0 24 24"><polyline points="20 6 9 17 4 12"></polyline></svg>
                                    <span><strong>Crops:</strong> <%# Server.HtmlEncode(Convert.ToString(Eval("SuitableCrops"))) %></span>
                                </li>
                                <li class="feature-item">
                                    <svg class="icon-check" viewBox="0 0 24 24"><polyline points="20 6 9 17 4 12"></polyline></svg>
                                    <span><strong>Tip:</strong> <%# Server.HtmlEncode(Convert.ToString(Eval("Tips"))) %></span>
                                </li>
                            </ul>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>

            <!-- Why Soil Matters Banner Section -->
            <div class="info-card">
                <div class="info-content">
                    <div class="icon-circle">
                        <svg viewBox="0 0 24 24"><circle cx="12" cy="12" r="3"></circle><path d="M19.4 15a1.65 1.65 0 0 0 .33 1.82l.06.06a2 2 0 0 1 0 2.83 2 2 0 0 1-2.83 0l-.06-.06a1.65 1.65 0 0 0-1.82-.33 1.65 1.65 0 0 0-1 1.51V21a2 2 0 0 1-2 2 2 2 0 0 1-2-2v-.09A1.65 1.65 0 0 0 9 19.4a1.65 1.65 0 0 0-1.82.33l-.06.06a2 2 0 0 1-2.83 0 2 2 0 0 1 0-2.83l.06-.06a1.65 1.65 0 0 0 .33-1.82 1.65 1.65 0 0 0-1.51-1H3a2 2 0 0 1-2-2 2 2 0 0 1 2-2h.09A1.65 1.65 0 0 0 4.6 9a1.65 1.65 0 0 0-.33-1.82l-.06-.06a2 2 0 0 1 0-2.83 2 2 0 0 1 2.83 0l.06.06a1.65 1.65 0 0 0 1.82.33H9a1.65 1.65 0 0 0 1-1.51V3a2 2 0 0 1 2-2 2 2 0 0 1 2 2v.09a1.65 1.65 0 0 0 1 1.51 1.65 1.65 0 0 0 1.82-.33l.06-.06a2 2 0 0 1 2.83 0 2 2 0 0 1 0 2.83l-.06.06a1.65 1.65 0 0 0-.33 1.82V9a1.65 1.65 0 0 0 1.51 1H21a2 2 0 0 1 2 2 2 2 0 0 1-2 2h-.09a1.65 1.65 0 0 0-1.51 1z"></path></svg>
                    </div>
                    <h2 class="info-title">Why Soil Matters</h2>
                    <p class="info-text">Choosing suitable crops according to soil type can help improve crop growth, reduce resource waste, and maximize yield potential.</p>
                    <asp:Button ID="btnLearnMore" runat="server" CssClass="btn-green" Text="Learn More About Crop Selection →" OnClick="btnLearnMore_Click" />
                </div>
                <div class="info-image-container">
                    <img src="https://images.unsplash.com/photo-1500937386664-56d1dfef3854?q=80&w=1000&auto=format&fit=crop" alt="Soil Field" />
                </div>
            </div>
        </div>
            <footer style="background-color:#efeee9; border-top:1px solid #dcdbd4; width:100%; height:64px; margin-top:40px; display:flex; align-items:center; padding:0 48px; box-sizing:border-box;">
            <div style="max-width:1140px; width:100%; margin:0 auto; display:flex; align-items:center; justify-content:space-between;">
                <span style="font-size:18px; font-weight:800; color:#1b4d3e; letter-spacing:-0.3px;">AgriCare</span>
            </div>
        </footer>
    </form>
</body>
</html>