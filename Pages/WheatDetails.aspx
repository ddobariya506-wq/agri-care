<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WheatDetails.aspx.cs" Inherits="WebApplication2.Pages.WheatDetails" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Wheat - AgriCare</title>
    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }
        body {
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
            background-color: #f5f4ef;
            color: #1a1a1a;
        }

        .navbar {
            background-color: #ffffff;
            border-bottom: 1px solid #e2e8f0;
            padding: 18px 60px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .brand-logo {
            font-size: 26px;
            font-weight: 800;
            color: #1b4d3e;
            text-decoration: none;
            letter-spacing: -0.5px;
        }
        .nav-links {
            display: flex;
            gap: 24px;
            align-items: center;
        }
        .nav-links a {
            text-decoration: none;
            color: #666666;
            font-size: 13.5px;
            font-weight: 500;
        }
        .nav-links a:hover {
            color: #1b4d3e;
        }
        .nav-links a.active {
            color: #1b4d3e;
            font-weight: 700;
            border-bottom: 2px solid #1b4d3e;
            padding-bottom: 3px;
        }

        .container {
            max-width: 1020px;
            margin: 0 auto;
            padding: 30px 20px 40px 20px;
        }

        .back-link {
            color: #1b4d3e;
            text-decoration: none;
            font-size: 12px;
            font-weight: 600;
            display: inline-block;
            margin-bottom: 10px;
        }

        .page-title {
            font-size: 30px;
            font-weight: 800;
            color: #111111;
            margin-bottom: 2px;
        }
        .page-subtitle {
            color: #6b7280;
            font-size: 13px;
            margin-bottom: 24px;
        }

        .hero-grid {
            display: grid;
            grid-template-columns: 1.8fr 1fr;
            gap: 24px;
            margin-bottom: 36px;
        }
        .hero-image {
            width: 100%;
            height: 330px;
            object-fit: cover;
            border-radius: 8px;
            display: block;
        }

        .facts-card {
            background-color: #ffffff;
            border-radius: 10px;
            padding: 22px 24px;
            box-shadow: 0 1px 3px rgba(0,0,0,0.03);
        }
        .facts-title {
            font-size: 16px;
            font-weight: 700;
            color: #111111;
            padding-bottom: 12px;
            border-bottom: 1px solid #eeeeee;
            margin-bottom: 18px;
        }
        .fact-item {
            display: flex;
            align-items: flex-start;
            gap: 12px;
            margin-bottom: 16px;
        }
        .fact-item:last-child {
            margin-bottom: 0;
        }
        .fact-icon {
            color: #1b4d3e;
            width: 18px;
            height: 18px;
            flex-shrink: 0;
            margin-top: 2px;
        }
        .fact-content {
            display: flex;
            flex-direction: column;
        }
        .fact-label {
            font-size: 11px;
            color: #888888;
            line-height: 1.2;
            margin-bottom: 2px;
        }
        .fact-value {
            font-size: 13px;
            font-weight: 700;
            color: #111111;
            line-height: 1.3;
        }

        .guide-header {
            font-size: 20px;
            font-weight: 800;
            color: #111111;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        .guide-header-bar {
            color: #1b4d3e;
            font-weight: 900;
            font-size: 22px;
        }

        .guide-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }
        .guide-card {
            background-color: #ffffff;
            border-radius: 10px;
            padding: 22px 24px;
            box-shadow: 0 1px 3px rgba(0,0,0,0.03);
        }
        .guide-card-full {
            grid-column: 1 / -1;
        }
        .guide-card-title-row {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 12px;
        }
        .guide-icon {
            color: #1b4d3e;
            width: 18px;
            height: 18px;
            flex-shrink: 0;
        }
        .guide-card-title {
            font-size: 15px;
            font-weight: 700;
            color: #111111;
        }
        .guide-card-body {
            font-size: 12.5px;
            line-height: 1.6;
            color: #4a5568;
        }

        .footer-wrapper {
            background-color: #eae8e1;
            width: 100%;
            padding: 24px 60px;
            margin-top: 40px;
            border-top: 1px solid #e0ded7;
        }
        .footer-logo {
            font-size: 18px;
            font-weight: 800;
            color: #1b4d3e;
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
            
            <!-- Back to Crops Link -->
            <asp:HyperLink ID="lnkBack" runat="server" CssClass="back-link" NavigateUrl="Crops.aspx">← Back to Crops</asp:HyperLink>
            
            <h1 class="page-title">
                <asp:Label ID="lblCropTitle" runat="server" Text="Wheat"></asp:Label>
            </h1>
            <p class="page-subtitle">
                <asp:Label ID="lblCropSubtitle" runat="server" Text="Triticum aestivum - Essential Global Cereal Crop"></asp:Label>
            </p>

            <div class="hero-grid">
                <div>
                    <asp:Image ID="imgCrop" runat="server" CssClass="hero-image" ImageUrl="https://images.unsplash.com/photo-1574323347407-f5e1ad6d020b?auto=format&fit=crop&w=1200&q=80" AlternateText="Wheat Field" />
                </div>
                
                <div class="facts-card">
                    <h3 class="facts-title">Quick Facts</h3>
                    
                    <div class="fact-item">
                        <svg class="fact-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="4" width="18" height="18" rx="2" ry="2"></rect><line x1="16" y1="2" x2="16" y2="6"></line><line x1="8" y1="2" x2="8" y2="6"></line><line x1="3" y1="10" x2="21" y2="10"></line></svg>
                        <div class="fact-content">
                            <span class="fact-label">Growing Season</span>
                            <asp:Label ID="lblSeason" runat="server" CssClass="fact-value" Text="Rabi (Winter)"></asp:Label>
                        </div>
                    </div>

                    <div class="fact-item">
                        <svg class="fact-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M3 20h18L12 4z"></path></svg>
                        <div class="fact-content">
                            <span class="fact-label">Soil Type</span>
                            <asp:Label ID="lblSoil" runat="server" CssClass="fact-value" Text="Clay loam to Sandy loam"></asp:Label>
                        </div>
                    </div>

                    <div class="fact-item">
                        <svg class="fact-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M12 2.69l5.66 5.66a8 8 0 1 1-11.31 0z"></path></svg>
                        <div class="fact-content">
                            <span class="fact-label">Water Requirement</span>
                            <asp:Label ID="lblWater" runat="server" CssClass="fact-value" Text="450-650 mm"></asp:Label>
                        </div>
                    </div>

                    <div class="fact-item">
                        <svg class="fact-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M14 14.76V3.5a2.5 2.5 0 0 0-5 0v11.26a4.5 4.5 0 1 0 5 0z"></path></svg>
                        <div class="fact-content">
                            <span class="fact-label">Temperature</span>
                            <asp:Label ID="lblTemp" runat="server" CssClass="fact-value" Text="15°C to 25°C"></asp:Label>
                        </div>
                    </div>

                    <div class="fact-item">
                        <svg class="fact-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"></circle><polyline points="12 6 12 12 16 14"></polyline></svg>
                        <div class="fact-content">
                            <span class="fact-label">Duration</span>
                            <asp:Label ID="lblDuration" runat="server" CssClass="fact-value" Text="120-150 Days"></asp:Label>
                        </div>
                    </div>
                </div>
            </div>

            <h2 class="guide-header"><span class="guide-header-bar">|</span> Guide</h2>
            
            <div class="guide-grid">
                <div class="guide-card">
                    <div class="guide-card-title-row">
                        <svg class="guide-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M12 22v-9"></path><path d="M12 13C7 13 4 8 4 3c5 0 10 3 10 8"></path><path d="M12 13c5 0 8-5 8-10-5 0-10 3-10 8"></path></svg>
                        <span class="guide-card-title">
                            <asp:Label ID="lblSoilPrepTitle" runat="server" Text="Soil Preparation"></asp:Label>
                        </span>
                    </div>
                    <p class="guide-card-body">
                        <asp:Label ID="lblSoilPrepDesc" runat="server" Text="Wheat requires a well-pulverized but compact seedbed for good and uniform germination. One deep ploughing followed by 2-3 harrowings and planking is generally sufficient. Ensure the field is leveled to prevent waterlogging, which is detrimental to the crop in its early stages."></asp:Label>
                    </p>
                </div>

                <div class="guide-card">
                    <div class="guide-card-title-row">
                        <svg class="guide-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M12 2a10 10 0 0 1 10 10c0 5.523-4.477 10-10 10S2 17.523 2 12 6.477 2 12 2z"></path><path d="M12 6v12"></path></svg>
                        <span class="guide-card-title">
                            <asp:Label ID="lblSowingTitle" runat="server" Text="Sowing"></asp:Label>
                        </span>
                    </div>
                    <p class="guide-card-body">
                        <asp:Label ID="lblSowingDesc" runat="server" Text="The ideal time for sowing is usually mid-November, depending on the region. Seed rate varies from 100-125 kg/ha. Sowing should be done in lines 20-22.5 cm apart using a seed drill to ensure uniform depth (4-5 cm) and spacing, which promotes optimal tillering."></asp:Label>
                    </p>
                </div>

                <div class="guide-card">
                    <div class="guide-card-title-row">
                        <svg class="guide-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M2 12h20"></path><path d="M2 17h20"></path><path d="M2 7h20"></path></svg>
                        <span class="guide-card-title">
                            <asp:Label ID="lblWateringTitle" runat="server" Text="Watering"></asp:Label>
                        </span>
                    </div>
                    <p class="guide-card-body">
                        <asp:Label ID="lblWateringDesc" runat="server" Text="Wheat requires 4-6 irrigations depending on soil type and rainfall. The most critical stages for irrigation are Crown Root Initiation (CRI - 21 days after sowing), tillering, late jointing, flowering, milk, and dough stages. Moisture stress at CRI significantly reduces yield."></asp:Label>
                    </p>
                </div>

                <div class="guide-card">
                    <div class="guide-card-title-row">
                        <svg class="guide-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M10 2v7.527a2 2 0 0 1-.211.896L4.72 20.55A2 2 0 0 0 6.516 23.5h10.968a2 2 0 0 0 1.796-2.95L14.21 10.423a2 2 0 0 1-.21-.896V2"></path></svg>
                        <span class="guide-card-title">
                            <asp:Label ID="lblFertilizerTitle" runat="server" Text="Fertilizer"></asp:Label>
                        </span>
                    </div>
                    <p class="guide-card-body">
                        <asp:Label ID="lblFertilizerDesc" runat="server" Text="A balanced application of NPK is crucial. Generally, 120 kg N, 60 kg P2O5, and 40 kg K2O per hectare are recommended for irrigated high-yielding varieties. Apply half dose of N and full doses of P and K at sowing. The remaining N should be top-dressed at the first irrigation."></asp:Label>
                    </p>
                </div>

                <div class="guide-card guide-card-full">
                    <div class="guide-card-title-row">
                        <svg class="guide-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="6" cy="6" r="3"></circle><circle cx="6" cy="18" r="3"></circle><line x1="20" y1="4" x2="8.12" y2="15.88"></line><line x1="14.47" y1="14.48" x2="20" y2="20"></line><line x1="8.12" y1="8.12" x2="12" y2="12"></line></svg>
                        <span class="guide-card-title">
                            <asp:Label ID="lblHarvestingTitle" runat="server" Text="Harvesting"></asp:Label>
                        </span>
                    </div>
                    <p class="guide-card-body">
                        <asp:Label ID="lblHarvestingDesc" runat="server" Text="Harvesting should commence when the grains are completely mature and the moisture content is around 20-22% for combine harvesting, or 14-15% for manual harvesting. Timely harvesting prevents shattering losses and bird damage. The harvested crop must be properly dried before storage to maintain grain quality."></asp:Label>
                    </p>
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