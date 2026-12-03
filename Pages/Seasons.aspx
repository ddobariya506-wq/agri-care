<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Seasons.aspx.cs" Inherits="WebApplication2.Pages.Seasons" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Annual Farming Calendar - AgriCare</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { 
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif; 
            background-color: #f5f3ec; 
            color: #1a1a1a; 
            min-height: 100vh;
            padding-bottom: 40px;
        }

        .page-container {
            max-width: 1140px;
            margin: 0 auto;
            padding: 0 24px;
        }

        /* Header Navigation */
        .header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 20px 0;
            margin-bottom: 32px;
        }

        .brand-logo {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 22px;
            font-weight: 800;
            color: #134e2a;
            text-decoration: none;
        }

        .brand-logo svg {
            width: 24px;
            height: 24px;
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

        /* Header Search Input */
        .header-search {
            position: relative;
            display: flex;
            align-items: center;
        }

        .header-search input {
            background-color: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 8px;
            padding: 8px 12px 8px 34px;
            font-size: 13px;
            color: #334155;
            outline: none;
            width: 160px;
            transition: border-color 0.2s;
        }

        .header-search input:focus {
            border-color: #134e2a;
        }

        .header-search svg {
            position: absolute;
            left: 10px;
            width: 15px;
            height: 15px;
            stroke: #94a3b8;
            fill: none;
            stroke-width: 2;
        }

        /* Page Heading Title Center */
        .title-section {
            text-align: center;
            margin-bottom: 40px;
        }

        .page-title {
            font-size: 32px;
            font-weight: 800;
            color: #134e2a;
            margin-bottom: 8px;
            letter-spacing: -0.5px;
        }

        .page-subtitle {
            font-size: 14.5px;
            color: #4b5563;
        }

        /* Seasons Cards Grid */
        .seasons-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 24px;
            margin-bottom: 32px;
        }

        .season-card {
            background-color: #ffffff;
            border-radius: 16px;
            border: 1px solid #ebe8de;
            padding: 24px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.02);
            position: relative;
            display: flex;
            flex-direction: column;
            border-top: 4px solid transparent;
        }

        .season-card.kharif { border-top-color: #16a34a; }
        .season-card.rabi { border-top-color: #ea580c; }
        .season-card.zaid { border-top-color: #0284c7; }

        .season-card-header {
            display: flex;
            align-items: flex-start;
            justify-content: space-between;
            margin-bottom: 12px;
        }

        .season-name {
            font-size: 18px;
            font-weight: 700;
            color: #111827;
            margin-bottom: 4px;
        }

        .season-period {
            display: inline-block;
            font-size: 12px;
            font-weight: 600;
            color: #475569;
            background-color: #f1f5f9;
            padding: 3px 10px;
            border-radius: 12px;
        }

        .season-icon-wrapper {
            width: 32px;
            height: 32px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }

        .season-icon-wrapper.kharif-icon { background-color: #dcfce7; }
        .season-icon-wrapper.kharif-icon svg { stroke: #16a34a; }

        .season-icon-wrapper.rabi-icon { background-color: #ffedd5; }
        .season-icon-wrapper.rabi-icon svg { stroke: #ea580c; }

        .season-icon-wrapper.zaid-icon { background-color: #e0f2fe; }
        .season-icon-wrapper.zaid-icon svg { stroke: #0284c7; }

        .season-icon-wrapper svg {
            width: 18px;
            height: 18px;
            fill: none;
            stroke-width: 2;
        }

        .season-desc {
            font-size: 13px;
            color: #4b5563;
            line-height: 1.5;
            margin-bottom: 24px;
            min-height: 40px;
        }

        .section-label {
            font-size: 11px;
            font-weight: 700;
            letter-spacing: 0.5px;
            color: #64748b;
            text-transform: uppercase;
            margin-bottom: 10px;
        }

        /* Activity List */
        .activity-list {
            list-style: none;
            display: flex;
            flex-direction: column;
            gap: 10px;
            margin-bottom: 24px;
        }

        .activity-list li {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 13px;
            color: #334155;
        }

        .activity-icon {
            width: 14px;
            height: 14px;
            border-radius: 50%;
            border: 1px solid #94a3b8;
            color: #94a3b8;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
            font-size: 9px;
        }

        /* Divider */
        .card-divider {
            border: 0;
            border-top: 1px solid #f1f5f9;
            margin: 0 0 16px 0;
        }

        /* Crop Tags */
        .crop-tags {
            display: flex;
            flex-wrap: wrap;
            gap: 6px;
        }

        .crop-tag {
            background-color: #ffffff;
            border: 1px solid #e2e8f0;
            color: #334155;
            font-size: 12px;
            font-weight: 500;
            padding: 4px 12px;
            border-radius: 6px;
        }

        /* Bottom Current Focus Section */
        .current-focus-card {
            background-color: #ffffff;
            border-radius: 16px;
            border: 1px solid #ebe8de;
            padding: 24px 28px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.02);
        }

        .focus-header {
            display: flex;
            align-items: flex-start;
            justify-content: space-between;
            margin-bottom: 20px;
        }

        .focus-title {
            font-size: 18px;
            font-weight: 700;
            color: #111827;
            margin-bottom: 4px;
        }

        .focus-subtitle {
            font-size: 13px;
            color: #64748b;
        }

        .focus-controls {
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .btn-arrow {
            width: 30px;
            height: 30px;
            border-radius: 6px;
            border: 1px solid #e2e8f0;
            background-color: #ffffff;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            transition: all 0.2s;
        }

        .btn-arrow:hover {
            border-color: #134e2a;
            color: #134e2a;
        }

        .btn-arrow svg {
            width: 14px;
            height: 14px;
            stroke: #475569;
            fill: none;
            stroke-width: 2;
        }

        /* 4 Focus Subcards Grid */
        .focus-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 16px;
        }

        .sub-focus-card {
            background-color: #f8fafc;
            border: 1px solid #f1f5f9;
            border-radius: 12px;
            padding: 18px 16px;
            display: flex;
            flex-direction: column;
            gap: 10px;
        }

        .sub-focus-header {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 13px;
            font-weight: 700;
        }

        .sub-focus-header svg {
            width: 16px;
            height: 16px;
            fill: none;
            stroke-width: 2;
        }

        .sub-focus-header.green { color: #16a34a; }
        .sub-focus-header.green svg { stroke: #16a34a; }

        .sub-focus-header.orange { color: #d97706; }
        .sub-focus-header.orange svg { stroke: #d97706; }

        .sub-focus-header.olive { color: #4d7c0f; }
        .sub-focus-header.olive svg { stroke: #4d7c0f; }

        .sub-focus-header.blue { color: #0284c7; }
        .sub-focus-header.blue svg { stroke: #0284c7; }

        .sub-focus-desc {
            font-size: 12.5px;
            color: #4b5563;
            line-height: 1.5;
        }

        /* Footer */
        .footer {
            margin-top: 56px;
            padding-top: 24px;
            border-top: 1px solid #e2e0d4;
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

        @media (max-width: 992px) {
            .seasons-grid { grid-template-columns: 1fr; }
            .focus-grid { grid-template-columns: repeat(2, 1fr); }
        }

        @media (max-width: 640px) {
            .focus-grid { grid-template-columns: 1fr; }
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

            <!-- Page Title Header -->
            <section class="title-section">
                <h1 class="page-title">Annual Farming Calendar</h1>
                <p class="page-subtitle">Strategic planning for optimal yields across India's three major agricultural seasons.</p>
            </section>

            <!-- 3 Columns Seasons Cards -->
            <div class="seasons-grid">
                <asp:Repeater ID="rptSeasons" runat="server">
                    <ItemTemplate>
                        <div class='season-card <%# Convert.ToString(Eval("Name")).ToLower().Contains("rabi") ? "rabi" : (Convert.ToString(Eval("Name")).ToLower().Contains("zaid") ? "zaid" : "kharif") %>'>
                            <div class="season-card-header">
                                <div>
                                    <h2 class="season-name"><%# Server.HtmlEncode(Convert.ToString(Eval("Name"))) %> Season</h2>
                                    <span class="season-period"><%# Server.HtmlEncode(Convert.ToString(Eval("Months"))) %></span>
                                </div>
                                <div class='season-icon-wrapper <%# Convert.ToString(Eval("Name")).ToLower().Contains("rabi") ? "rabi-icon" : (Convert.ToString(Eval("Name")).ToLower().Contains("zaid") ? "zaid-icon" : "kharif-icon") %>'>
                                    <svg viewBox="0 0 24 24"><circle cx="12" cy="12" r="5"/><line x1="12" y1="1" x2="12" y2="3"/><line x1="12" y1="21" x2="12" y2="23"/></svg>
                                </div>
                            </div>
                            <p class="season-desc"><%# Server.HtmlEncode(Convert.ToString(Eval("Description"))) %></p>
                            <hr class="card-divider" />
                            <div class="section-label">Explore Crops</div>
                            <div class="crop-tags">
                                <a href="Crops.aspx" class="crop-tag" style="text-decoration:none;">View <%# Server.HtmlEncode(Convert.ToString(Eval("Name"))) %> Crops &rarr;</a>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>

            <!-- Bottom Current Focus Card -->
            <section class="current-focus-card">
                <div class="focus-header">
                    <div>
                        <h2 class="focus-title">Current Focus: September</h2>
                        <p class="focus-subtitle">Transition period from Kharif harvest to Rabi preparation.</p>
                    </div>
                    <div class="focus-controls">
                        <button type="button" class="btn-arrow">&lt;</button>
                        <button type="button" class="btn-arrow">&gt;</button>
                    </div>
                </div>

                <div class="focus-grid">
                    <!-- Sub Focus 1 -->
                    <div class="sub-focus-card">
                        <div class="sub-focus-header green">
                            <svg viewBox="0 0 24 24"><path d="M12 22V12"/><path d="M12 12C12 7.5 8.5 4 4 4c0 4.5 3.5 8 8 8z"/><path d="M12 12c0-4.5 3.5-8 8-8 0 4.5-3.5 8-8 8z"/></svg>
                            Harvesting
                        </div>
                        <p class="sub-focus-desc">
                            Begin harvesting early sown Kharif crops as they reach maturity.
                        </p>
                    </div>

                    <!-- Sub Focus 2 -->
                    <div class="sub-focus-card">
                        <div class="sub-focus-header orange">
                            <svg viewBox="0 0 24 24"><path d="M12 2v20M17 5H9.5a3.5 3.5 0 0 0 0 7h5a3.5 3.5 0 0 1 0 7H6"/></svg>
                            Pest Management
                        </div>
                        <p class="sub-focus-desc">
                            Final pesticide applications on late-maturing crops if needed.
                        </p>
                    </div>

                    <!-- Sub Focus 3 -->
                    <div class="sub-focus-card">
                        <div class="sub-focus-header olive">
                            <svg viewBox="0 0 24 24"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/></svg>
                            Field Prep
                        </div>
                        <p class="sub-focus-desc">
                            Clear harvested fields and prepare soil for upcoming Rabi sowing.
                        </p>
                    </div>

                    <!-- Sub Focus 4 -->
                    <div class="sub-focus-card">
                        <div class="sub-focus-header blue">
                            <svg viewBox="0 0 24 24"><rect x="2" y="7" width="20" height="14" rx="2" ry="2"/><path d="M16 21V5a2 2 0 0 0-2-2h-4a2 2 0 0 0-2 2v16"/></svg>
                            Procurement
                        </div>
                        <p class="sub-focus-desc">
                            Purchase certified seeds and fertilizers for the Rabi season.
                        </p>
                    </div>
                </div>
            </section>
        </div>
            <footer style="background-color:#efeee9; border-top:1px solid #dcdbd4; width:100%; height:64px; margin-top:40px; display:flex; align-items:center; padding:0 48px; box-sizing:border-box;">
            <div style="max-width:1140px; width:100%; margin:0 auto; display:flex; align-items:center; justify-content:space-between;">
                <span style="font-size:18px; font-weight:800; color:#1b4d3e; letter-spacing:-0.3px;">AgriCare</span>
            </div>
        </footer>
    </form>
</body>
</html>