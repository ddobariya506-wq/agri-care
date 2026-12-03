<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="WebApplication2.Pages.Home" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Home - AgriCare</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body {
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
            background-color: #ffffff;
            color: #1f2937;
            line-height: 1.5;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        /* Hero Banner Image */
        .hero-banner {
            width: 100%;
            height: 460px;
            overflow: hidden;
            background-color: #e5e7eb;
        }

        .hero-banner img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            object-position: center 25%;
            display: block;
        }

        /* Core Resources Section */
        .resources-section {
            max-width: 1140px;
            width: 100%;
            margin: 0 auto;
            padding: 64px 24px 48px 24px;
            text-align: center;
        }

        .section-title {
            font-size: 22px;
            font-weight: 700;
            color: #111827;
            margin-bottom: 10px;
        }

        .section-subtitle {
            font-size: 14px;
            color: #6b7280;
            margin-bottom: 42px;
        }

        .resources-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
            text-align: left;
        }

        .resource-card {
            background-color: #ffffff;
            border: 1px solid #f1f5f9;
            border-radius: 12px;
            padding: 26px 22px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.03);
            text-decoration: none;
            color: inherit;
            display: flex;
            flex-direction: column;
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }

        .resource-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.06);
        }

        .resource-icon {
            width: 24px;
            height: 24px;
            margin-bottom: 18px;
            color: #111827;
        }

        .resource-icon svg {
            width: 22px;
            height: 22px;
            fill: none;
            stroke: #111827;
            stroke-width: 2;
            stroke-linecap: round;
            stroke-linejoin: round;
        }

        .resource-card h3 {
            font-size: 15px;
            font-weight: 700;
            color: #111827;
            margin-bottom: 8px;
        }

        .resource-card p {
            font-size: 13px;
            color: #6b7280;
            line-height: 1.55;
        }

        /* Stats Strip Section */
        .stats-section {
            max-width: 1040px;
            width: 100%;
            margin: 12px auto 0 auto;
            padding: 36px 24px;
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            text-align: center;
            border-top: 1px solid #f8fafc;
            border-bottom: 1px solid #f8fafc;
        }

        .stat-item {
            padding: 8px 12px;
            border-right: 1px solid #f1f5f9;
        }

        .stat-item:last-child {
            border-right: none;
        }

        .stat-value {
            font-size: 22px;
            font-weight: 700;
            color: #111827;
            margin-bottom: 4px;
        }

        .stat-label {
            font-size: 11px;
            font-weight: 600;
            letter-spacing: 0.08em;
            color: #6b7280;
            text-transform: uppercase;
        }

        /* Bottom CTA Section */
        .cta-section {
            max-width: 680px;
            width: 100%;
            margin: 0 auto;
            padding: 64px 24px 48px 24px;
            text-align: center;
        }

        .cta-title {
            font-size: 20px;
            font-weight: 700;
            color: #111827;
            margin-bottom: 12px;
        }

        .cta-subtitle {
            font-size: 13.5px;
            color: #6b7280;
            line-height: 1.6;
            margin-bottom: 28px;
        }

        .btn-explore {
            display: inline-block;
            background-color: #ffffff;
            color: #111827;
            font-size: 13.5px;
            font-weight: 600;
            padding: 11px 24px;
            border-radius: 8px;
            border: 1px solid #e5e7eb;
            box-shadow: 0 2px 6px rgba(0, 0, 0, 0.05);
            text-decoration: none;
            transition: all 0.2s ease;
        }

        .btn-explore:hover {
            background-color: #f9fafb;
            border-color: #d1d5db;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
        }

        @media (max-width: 960px) {
            .resources-grid { grid-template-columns: repeat(2, 1fr); }
            .stats-section { grid-template-columns: repeat(2, 1fr); gap: 16px; }
            .stat-item { border-right: none; }
        }

        @media (max-width: 600px) {
            .resources-grid, .stats-section { grid-template-columns: 1fr; }
            .hero-banner { height: 300px; }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <nav class="ag-uniform-navbar" style="display:flex; align-items:center; justify-content:space-between; padding:0 60px; height:60px; background-color:#ffffff; border-bottom:1px solid #eaeaea; position:sticky; top:0; z-index:1000; width:100%; box-sizing:border-box; font-family:-apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Helvetica, Arial, sans-serif;">
            <a href="Home.aspx" style="font-size:20px; font-weight:800; color:#111827; text-decoration:none; letter-spacing:-0.02em;">AgriCare</a>
            <ul style="display:flex; align-items:center; gap:32px; list-style:none; margin:0; padding:0;">
                <li><a href="Home.aspx" style="text-decoration:none; font-size:14.5px; color:#111827; font-weight:600;">Home</a></li>
                <li><a href="About.aspx" style="text-decoration:none; font-size:14.5px; color:#4b5563; font-weight:500;">About</a></li>
                <li><a href="Crops.aspx" style="text-decoration:none; font-size:14.5px; color:#4b5563; font-weight:500;">Crops</a></li>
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

        <!-- Clean Full-Width Hero Banner Image -->
        <section class="hero-banner">
            <img src='<%= ResolveUrl("~/Uploads/hero-farmer.jpg") %>' alt="Smart Farming with AgriCare" />
        </section>

        <!-- Core Resources Section -->
        <section class="resources-section">
            <h2 class="section-title">Core Resources</h2>
            <p class="section-subtitle">Everything you need to make informed decisions for your farm, categorized for quick access.</p>

            <div class="resources-grid">
                <a href="Crops.aspx" class="resource-card">
                    <div class="resource-icon">
                        <svg viewBox="0 0 24 24"><path d="M12 22V12"/><path d="M12 12C12 7.5 8.5 4 4 4c0 4.5 3.5 8 8 8z"/><path d="M12 12c0-4.5 3.5-8 8-8 0 4.5-3.5 8-8 8z"/></svg>
                    </div>
                    <h3>Crop Info</h3>
                    <p>Detailed guides on planting, growing, and harvesting a wide variety of crops for maximum yield.</p>
                </a>

                <a href="Fertilizers.aspx" class="resource-card">
                    <div class="resource-icon">
                        <svg viewBox="0 0 24 24"><path d="M10 2v7.31L4.75 18.1A2 2 0 0 0 6.44 21h11.12a2 2 0 0 0 1.69-2.9L14 9.31V2"/><line x1="8.5" y1="2" x2="15.5" y2="2"/></svg>
                    </div>
                    <h3>Fertilizer Guide</h3>
                    <p>Optimize your soil health with comprehensive recommendations on organic and synthetic fertilizers.</p>
                </a>

                <a href="Diseases.aspx" class="resource-card">
                    <div class="resource-icon">
                        <svg viewBox="0 0 24 24"><circle cx="12" cy="12" r="9"/><line x1="12" y1="8" x2="12" y2="12"/><line x1="12" y1="16" x2="12.01" y2="16"/></svg>
                    </div>
                    <h3>Disease Info</h3>
                    <p>Identify, prevent, and treat common plant diseases to protect your agricultural investment.</p>
                </a>

                <a href="Seasons.aspx" class="resource-card">
                    <div class="resource-icon">
                        <svg viewBox="0 0 24 24"><path d="M9 18h6"/><path d="M10 22h4"/><path d="M15.09 14c.18-.98.65-1.74 1.41-2.5A4.65 4.65 0 0 0 18 8 6 6 0 0 0 6 8c0 1 .23 2.23 1.5 3.5A4.61 4.61 0 0 1 8.91 14"/></svg>
                    </div>
                    <h3>Farming Tips</h3>
                    <p>Seasonal advice and proven best practices collected from successful agronomists and farmers.</p>
                </a>
            </div>
        </section>

        <!-- Stats Row -->
        <section class="stats-section">
            <div class="stat-item">
                <div class="stat-value">100+</div>
                <div class="stat-label">Crops</div>
            </div>
            <div class="stat-item">
                <div class="stat-value">50+</div>
                <div class="stat-label">Tips</div>
            </div>
            <div class="stat-item">
                <div class="stat-value">30+</div>
                <div class="stat-label">Fertilizers</div>
            </div>
            <div class="stat-item">
                <div class="stat-value">40+</div>
                <div class="stat-label">Diseases</div>
            </div>
        </section>

        <!-- Bottom CTA Section -->
        <section class="cta-section">
            <h2 class="cta-title">Start Learning About Smart Farming</h2>
            <p class="cta-subtitle">Join our community of forward-thinking farmers and access the data you need to improve your yields and sustainability.</p>
            <a href="Crops.aspx" class="btn-explore">Explore Agriculture</a>
        </section>

        <footer style="background-color:#efeee9; border-top:1px solid #dcdbd4; width:100%; height:64px; margin-top:auto; display:flex; align-items:center; padding:0 48px; box-sizing:border-box;">
            <div style="max-width:1140px; width:100%; margin:0 auto; display:flex; align-items:center; justify-content:space-between;">
                <span style="font-size:18px; font-weight:800; color:#1b4d3e; letter-spacing:-0.3px;">AgriCare</span>
            </div>
        </footer>
    </form>
</body>
</html>
