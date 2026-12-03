<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SeasonGuide.aspx.cs" Inherits="WebApplication2.Pages.SeasonGuide" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Season Farming Guide - AgriCare</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { 
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif; 
            background-color: #f4f1ea; 
            color: #1a1a1a; 
            min-height: 100vh;
            padding-bottom: 40px;
        }

        .page-container {
            max-width: 1100px;
            margin: 0 auto;
            padding: 0 24px;
        }

        /* Navigation Header */
        .header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 24px 0;
            margin-bottom: 32px;
        }

        .brand-logo {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 24px;
            font-weight: 800;
            color: #134e2a;
            text-decoration: none;
        }

        .brand-logo svg {
            width: 26px;
            height: 26px;
            fill: none;
            stroke: #134e2a;
            stroke-width: 2.2;
        }

        .nav-links {
            display: flex;
            align-items: center;
            gap: 28px;
            list-style: none;
        }

        .nav-links a {
            font-size: 14px;
            font-weight: 500;
            color: #4a5568;
            text-decoration: none;
            transition: color 0.2s;
        }

        .nav-links a:hover {
            color: #134e2a;
        }

        .nav-links a.active {
            color: #134e2a;
            font-weight: 700;
            border-bottom: 2px solid #134e2a;
            padding-bottom: 4px;
        }

        /* Title Section */
        .title-section {
            text-align: center;
            margin-bottom: 44px;
        }

        .page-title {
            font-size: 38px;
            font-weight: 800;
            color: #134e2a;
            margin-bottom: 12px;
            letter-spacing: -0.5px;
        }

        .page-subtitle {
            font-size: 14.5px;
            color: #525252;
            max-width: 580px;
            margin: 0 auto;
            line-height: 1.5;
        }

        /* Main Layout Grid */
        .guide-grid {
            display: grid;
            grid-template-columns: 1.3fr 1fr;
            gap: 24px;
            margin-bottom: 24px;
        }

        .card {
            background-color: #ffffff;
            border-radius: 16px;
            border: 1px solid #e5e2d8;
            overflow: hidden;
            box-shadow: 0 2px 8px rgba(0,0,0,0.015);
        }

        /* Kharif Card (Horizontal Layout) */
        .kharif-card {
            display: flex;
            flex-direction: row;
        }

        .kharif-card .card-image {
            width: 50%;
            min-height: 280px;
            object-fit: cover;
        }

        .kharif-card .card-content {
            width: 50%;
            padding: 28px 24px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        /* Rabi Card (Vertical Layout) */
        .rabi-card {
            display: flex;
            flex-direction: column;
        }

        .rabi-card .card-image {
            width: 100%;
            height: 190px;
            object-fit: cover;
        }

        .rabi-card .card-content {
            padding: 24px;
        }

        /* Summer Card (Full Width Bottom Layout) */
        .summer-card {
            display: flex;
            flex-direction: row;
            margin-bottom: 40px;
        }

        .summer-card .card-content {
            width: 58%;
            padding: 32px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .summer-card .card-image {
            width: 42%;
            min-height: 260px;
            object-fit: cover;
        }

        /* Card Content Shared Typography */
        .card-header-title {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 20px;
            font-weight: 800;
            color: #1a3322;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-bottom: 14px;
        }

        .card-header-title svg {
            width: 18px;
            height: 18px;
            stroke-width: 2.2;
            fill: none;
        }

        .icon-green { stroke: #134e2a; }
        .icon-grey { stroke: #4b5563; }
        .icon-orange { stroke: #d97706; }

        .card-desc {
            font-size: 13.5px;
            color: #525252;
            line-height: 1.55;
            margin-bottom: 22px;
        }

        .crops-label {
            font-size: 11px;
            font-weight: 700;
            color: #737373;
            text-transform: uppercase;
            letter-spacing: 0.6px;
            margin-bottom: 10px;
        }

        .tags-container {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
        }

        .crop-tag {
            background-color: #f1eee6;
            border-radius: 6px;
            padding: 5px 14px;
            font-size: 12.5px;
            font-weight: 500;
            color: #334155;
        }

        /* Footer */
        .footer {
            margin-top: 48px;
            padding-top: 24px;
            border-top: 1px solid #e5e2d8;
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 16px;
            font-weight: 800;
            color: #134e2a;
        }

        .footer svg {
            width: 20px;
            height: 20px;
            fill: none;
            stroke: #134e2a;
            stroke-width: 2.2;
        }

        @media (max-width: 868px) {
            .guide-grid { grid-template-columns: 1fr; }
            .kharif-card, .summer-card { flex-direction: column; }
            .kharif-card .card-image, .kharif-card .card-content,
            .summer-card .card-image, .summer-card .card-content { width: 100%; }
            .header { flex-direction: column; gap: 16px; align-items: flex-start; }
            .nav-links { flex-wrap: wrap; }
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
                <li><a href="Seasons.aspx" style="text-decoration:none; font-size:14.5px; color:#111827; font-weight:600;">Seasons</a></li>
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
        <div class="page-container">

            <!-- Page Title -->
            <section class="title-section">
                <h1 class="page-title">Season Farming Guide</h1>
                <p class="page-subtitle">
                    Learn which crops are commonly grown in different seasons to maximize your agricultural yield and efficiency.
                </p>
            </section>

            <!-- Grid Container (Top Row) -->
            <div class="guide-grid">
                <!-- Kharif Season Card -->
                <div class="card kharif-card">
                    <img class="card-image" src="https://images.unsplash.com/photo-1500382017468-9049fed747ef?q=80&w=800&auto=format&fit=crop" alt="Kharif Season" />
                    <div class="card-content">
                        <div class="card-header-title">
                            <svg class="icon-green" viewBox="0 0 24 24"><path d="M4 15s1-1 4-1 5 2 8 2 4-1 4-1V3s-1 1-4 1-5-2-8-2-4 1-4 1z"/><line x1="4" y1="22" x2="4" y2="15"/></svg>
                            Kharif Season
                        </div>
                        <p class="card-desc">
                            The Kharif season relies heavily on the monsoon rains. It generally starts in June and ends in October. These crops require high temperatures and plenty of water for optimal growth.
                        </p>
                        <div class="crops-label">Key Crops</div>
                        <div class="tags-container">
                            <span class="crop-tag">Rice</span>
                            <span class="crop-tag">Cotton</span>
                            <span class="crop-tag">Groundnut</span>
                            <span class="crop-tag">Maize</span>
                        </div>
                    </div>
                </div>

                <!-- Rabi Season Card -->
                <div class="card rabi-card">
                    <img class="card-image" src="https://images.unsplash.com/photo-1574323347407-f5e1ad6d020b?q=80&w=800&auto=format&fit=crop" alt="Rabi Season" />
                    <div class="card-content">
                        <div class="card-header-title">
                            <svg class="icon-grey" viewBox="0 0 24 24"><line x1="12" y1="2" x2="12" y2="22"/><line x1="17" y1="5" x2="7" y2="19"/><line x1="7" y1="5" x2="17" y2="19"/><line x1="2" y1="12" x2="22" y2="12"/></svg>
                            Rabi Season
                        </div>
                        <p class="card-desc">
                            Sown in winter and harvested in spring, Rabi crops need a cold climate for growth and a warm climate for seed germination.
                        </p>
                        <div class="crops-label">Key Crops</div>
                        <div class="tags-container">
                            <span class="crop-tag">Wheat</span>
                            <span class="crop-tag">Gram</span>
                            <span class="crop-tag">Mustard</span>
                            <span class="crop-tag">Peas</span>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Summer Season Card (Bottom Row) -->
            <div class="card summer-card">
                <div class="card-content">
                    <div class="card-header-title">
                        <svg class="icon-orange" viewBox="0 0 24 24"><circle cx="12" cy="12" r="5"/><line x1="12" y1="1" x2="12" y2="3"/><line x1="12" y1="21" x2="12" y2="23"/><line x1="4.22" y1="4.22" x2="5.64" y2="5.64"/><line x1="18.36" y1="18.36" x2="19.78" y2="19.78"/><line x1="1" y1="12" x2="3" y2="12"/><line x1="21" y1="12" x2="23" y2="12"/><line x1="4.22" y1="19.78" x2="5.64" y2="18.36"/><line x1="18.36" y1="5.64" x2="19.78" y2="4.22"/></svg>
                        Summer Season
                    </div>
                    <p class="card-desc">
                        Also known as the Zaid season, this is a short growing period between Rabi and Kharif. It requires warm, dry weather for major growth periods and longer day length for flowering.
                    </p>
                    <div class="crops-label">Key Crops</div>
                    <div class="tags-container">
                        <span class="crop-tag">Watermelon</span>
                        <span class="crop-tag">Cucumber</span>
                        <span class="crop-tag">Vegetables</span>
                        <span class="crop-tag">Fodder</span>
                    </div>
                </div>
                <img class="card-image" src="https://images.unsplash.com/photo-1585314062340-f1a5a7c9328d?q=80&w=800&auto=format&fit=crop" alt="Summer Season" />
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