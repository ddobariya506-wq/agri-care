<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CottonDetail.aspx.cs" Inherits="WebApplication2.Pages.CottonDetail" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Cotton Details - AgriCare</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { 
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif; 
            background-color: #f6f5ef; 
            color: #1a1a1a; 
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        /* Top Header Navbar */
        .site-header {
            background-color: #ffffff;
            border-bottom: 1px solid #e5e7eb;
            padding: 16px 48px;
            width: 100%;
        }

        .header-container {
            max-width: 1140px;
            margin: 0 auto;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .brand-logo {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 26px;
            font-weight: 800;
            color: #134e2a;
            text-decoration: none;
            letter-spacing: -0.5px;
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
            color: #4b5563;
            text-decoration: none;
            transition: color 0.2s;
        }

        .nav-links a:hover { color: #134e2a; }

        .nav-links a.active {
            color: #134e2a;
            font-weight: 700;
            border-bottom: 2.5px solid #134e2a;
            padding-bottom: 4px;
        }

        .search-box {
            position: relative;
            display: flex;
            align-items: center;
        }

        .search-box input {
            background-color: #f3f4f6;
            border: 1px solid #e5e7eb;
            border-radius: 20px;
            padding: 8px 16px 8px 36px;
            font-size: 13px;
            outline: none;
            width: 190px;
            color: #1f2937;
        }

        .search-box input:focus {
            border-color: #134e2a;
        }

        .search-box svg {
            position: absolute;
            left: 12px;
            width: 15px;
            height: 15px;
            stroke: #9ca3af;
            fill: none;
            stroke-width: 2;
        }

        /* Page Container */
        .page-container {
            max-width: 1140px;
            width: 100%;
            margin: 0 auto;
            padding: 32px 24px 60px 24px;
            flex-grow: 1;
        }

        /* Hero Banner */
        .hero-banner {
            position: relative;
            height: 320px;
            border-radius: 20px;
            overflow: hidden;
            background: linear-gradient(180deg, rgba(0, 0, 0, 0.15) 0%, rgba(0, 0, 0, 0.8) 100%), 
                        url('https://images.unsplash.com/photo-1605000797499-95a51c5269ae?q=80&w=1200&auto=format&fit=crop') center/cover no-repeat;
            display: flex;
            flex-direction: column;
            justify-content: flex-end;
            padding: 36px;
            color: #ffffff;
            margin-bottom: 32px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
        }

        .hero-tag {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            background-color: rgba(34, 139, 34, 0.75);
            backdrop-filter: blur(4px);
            padding: 5px 12px;
            border-radius: 14px;
            font-size: 11px;
            font-weight: 600;
            color: #ffffff;
            margin-bottom: 12px;
            width: fit-content;
        }

        .hero-tag svg {
            width: 12px;
            height: 12px;
            stroke: #ffffff;
            fill: none;
            stroke-width: 2.2;
        }

        .hero-title {
            font-size: 40px;
            font-weight: 800;
            margin-bottom: 8px;
            letter-spacing: -0.5px;
        }

        .hero-title span {
            font-size: 24px;
            font-weight: 400;
            color: #86efac;
        }

        .hero-subtitle {
            font-size: 14px;
            color: #e2e8f0;
            max-width: 620px;
            line-height: 1.5;
        }

        /* Layout Grid */
        .content-grid {
            display: grid;
            grid-template-columns: 280px 1fr;
            gap: 28px;
        }

        /* Left Sidebar: Quick Facts */
        .sidebar-card {
            background-color: #ffffff;
            border-radius: 16px;
            padding: 24px 20px;
            box-shadow: 0 1px 3px rgba(0, 0, 0, 0.03);
            border: 1px solid #ebe8de;
            height: fit-content;
        }

        .sidebar-header {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 16px;
            font-weight: 700;
            color: #1a202c;
            margin-bottom: 24px;
        }

        .sidebar-header svg {
            width: 18px;
            height: 18px;
            stroke: #134e2a;
            fill: none;
            stroke-width: 2;
        }

        .fact-list {
            display: flex;
            flex-direction: column;
            gap: 20px;
        }

        .fact-item {
            display: flex;
            align-items: flex-start;
            gap: 12px;
        }

        .fact-icon {
            width: 32px;
            height: 32px;
            border-radius: 8px;
            background-color: #f3f8f1;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }

        .fact-icon svg {
            width: 16px;
            height: 16px;
            stroke: #134e2a;
            fill: none;
            stroke-width: 2;
        }

        .fact-details {
            display: flex;
            flex-direction: column;
        }

        .fact-label {
            font-size: 11px;
            font-weight: 600;
            color: #718096;
            margin-bottom: 2px;
        }

        .fact-value {
            font-size: 13.5px;
            font-weight: 700;
            color: #1a202c;
            line-height: 1.35;
        }

        /* Right Content: Cultivation Guide */
        .main-guide {
            display: flex;
            flex-direction: column;
        }

        .guide-title {
            font-size: 28px;
            font-weight: 800;
            color: #1a202c;
            margin-bottom: 6px;
        }

        .guide-subtitle {
            font-size: 13.5px;
            color: #718096;
            margin-bottom: 24px;
        }

        .cards-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 18px;
            margin-bottom: 18px;
        }

        .guide-card {
            position: relative;
            background-color: #ffffff;
            border-radius: 16px;
            padding: 24px;
            box-shadow: 0 1px 3px rgba(0, 0, 0, 0.03);
            border: 1px solid #ebe8de;
            display: flex;
            flex-direction: column;
            overflow: hidden;
        }

        /* Exact Figma Top-Right Soft Curved Accent */
        .guide-card::after {
            content: '';
            position: absolute;
            top: 0;
            right: 0;
            width: 80px;
            height: 80px;
            background-color: #f2f8f1;
            border-bottom-left-radius: 100%;
            pointer-events: none;
        }

        .guide-card.pink-card::after {
            background-color: #fde8e8;
        }

        .guide-card.full-width {
            grid-column: 1 / -1;
        }

        .card-icon-header {
            width: 38px;
            height: 38px;
            border-radius: 10px;
            background-color: #eaf3de;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 16px;
            position: relative;
            z-index: 1;
        }

        .card-icon-header.pink-bg {
            background-color: #fde8e8;
        }

        .card-icon-header svg {
            width: 20px;
            height: 20px;
            stroke: #134e2a;
            fill: none;
            stroke-width: 2;
        }

        .card-icon-header.pink-bg svg {
            stroke: #e53e3e;
        }

        .card-heading {
            font-size: 16px;
            font-weight: 700;
            color: #1a202c;
            margin-bottom: 10px;
            position: relative;
            z-index: 1;
        }

        .card-text {
            font-size: 13px;
            color: #4a5568;
            line-height: 1.6;
            position: relative;
            z-index: 1;
        }

        /* Site Footer */
        .site-footer {
            background-color: #eae8e0;
            padding: 20px 48px;
            border-top: 1px solid #dedad0;
            margin-top: 40px;
        }

        .footer-container {
            max-width: 1140px;
            margin: 0 auto;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .footer-brand {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 18px;
            font-weight: 800;
            color: #134e2a;
        }

        .footer-brand svg {
            width: 20px;
            height: 20px;
            fill: none;
            stroke: #134e2a;
            stroke-width: 2.2;
        }

        @media (max-width: 868px) {
            .content-grid { grid-template-columns: 1fr; }
            .cards-grid { grid-template-columns: 1fr; }
            .header-container { flex-direction: column; gap: 16px; align-items: flex-start; }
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

        <div class="page-container">
            <!-- Hero Banner Section -->
            <section class="hero-banner">
                <div class="hero-tag">
                    <svg viewBox="0 0 24 24"><path d="M12 22V12"/><path d="M12 12C12 7.5 8.5 4 4 4c0 4.5 3.5 8 8 8z"/></svg>
                    Cash Crop
                </div>
                <h1 class="hero-title">Cotton <span>(Gossypium)</span></h1>
                <p class="hero-subtitle">
                    A comprehensive guide for optimal cotton cultivation, focusing on soil quality, pest management, and fiber quality.
                </p>
            </section>

            <!-- Content Grid -->
            <div class="content-grid">
                <!-- Sidebar: Quick Facts -->
                <aside class="sidebar-card">
                    <div class="sidebar-header">
                        <svg viewBox="0 0 24 24"><circle cx="12" cy="12" r="10"/><line x1="12" y1="16" x2="12" y2="12"/><line x1="12" y1="8" x2="12.01" y2="8"/></svg>
                        Quick Facts
                    </div>
                    <div class="fact-list">
                        <!-- Growing Season -->
                        <div class="fact-item">
                            <div class="fact-icon">
                                <svg viewBox="0 0 24 24"><rect x="3" y="4" width="18" height="18" rx="2" ry="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg>
                            </div>
                            <div class="fact-details">
                                <span class="fact-label">Growing Season</span>
                                <span class="fact-value">Kharif (Monsoon)</span>
                            </div>
                        </div>

                        <!-- Soil Type -->
                        <div class="fact-item">
                            <div class="fact-icon">
                                <svg viewBox="0 0 24 24"><path d="m8 3 4 8 5-5 5 15H2L8 3z"/></svg>
                            </div>
                            <div class="fact-details">
                                <span class="fact-label">Soil Type</span>
                                <span class="fact-value">Black Soil (Regur) or Deep Alluvial</span>
                            </div>
                        </div>

                        <!-- Water Requirement -->
                        <div class="fact-item">
                            <div class="fact-icon">
                                <svg viewBox="0 0 24 24"><path d="M12 2.69l5.66 5.66a8 8 0 1 1-11.31 0z"/></svg>
                            </div>
                            <div class="fact-details">
                                <span class="fact-label">Water Requirement</span>
                                <span class="fact-value">500-700 mm</span>
                            </div>
                        </div>

                        <!-- Temperature -->
                        <div class="fact-item">
                            <div class="fact-icon">
                                <svg viewBox="0 0 24 24"><path d="M14 14.76V3.5a2.5 2.5 0 0 0-5 0v11.26a4.5 4.5 0 1 0 5 0z"/></svg>
                            </div>
                            <div class="fact-details">
                                <span class="fact-label">Temperature</span>
                                <span class="fact-value">21°C to 30°C</span>
                            </div>
                        </div>

                        <!-- Duration -->
                        <div class="fact-item">
                            <div class="fact-icon">
                                <svg viewBox="0 0 24 24"><circle cx="12" cy="12" r="10"/><polyline points="12 6 12 12 16 14"/></svg>
                            </div>
                            <div class="fact-details">
                                <span class="fact-label">Duration</span>
                                <span class="fact-value">160-180 Days</span>
                            </div>
                        </div>
                    </div>
                </aside>

                <!-- Cultivation Guide Grid -->
                <main class="main-guide">
                    <h2 class="guide-title">Cultivation Guide</h2>
                    <p class="guide-subtitle">Detailed instructions for maximizing your cotton yield through proper care and management.</p>

                    <div class="cards-grid">
                        <!-- Soil Preparation -->
                        <div class="guide-card">
                            <div class="card-icon-header">
                                <svg viewBox="0 0 24 24"><path d="M3 17h18"/><path d="M5 17a2 2 0 1 0 0-4 2 2 0 0 0 0 4z"/><path d="M17 17a3 3 0 1 0 0-6 3 3 0 0 0 0 6z"/><path d="M9 11V6h5l3 5H9z"/></svg>
                            </div>
                            <h3 class="card-heading">Soil Preparation</h3>
                            <p class="card-text">
                                Deep plowing is essential to ensure proper root penetration. Black soil is ideal due to its moisture-retention capacity, allowing the plant to thrive even during dry spells.
                            </p>
                        </div>

                        <!-- Sowing & Spacing -->
                        <div class="guide-card">
                            <div class="card-icon-header">
                                <svg viewBox="0 0 24 24"><circle cx="7" cy="14" r="3"/><circle cx="17" cy="14" r="3"/><path d="M12 20v-8"/><path d="M12 12c-2-3-5-4-8-4"/><path d="M12 12c2-3 5-4 8-4"/></svg>
                            </div>
                            <h3 class="card-heading">Sowing &amp; Spacing</h3>
                            <p class="card-text">
                                Sowing usually occurs between April and June. Plants should be spaced 60-90 cm apart to allow for lateral growth and essential air circulation, reducing disease risk.
                            </p>
                        </div>

                        <!-- Irrigation Management -->
                        <div class="guide-card">
                            <div class="card-icon-header">
                                <svg viewBox="0 0 24 24"><path d="M12 3v6"/><path d="M6 9h12"/><path d="M5 14l-2 3"/><path d="M9 14l-1 3"/><path d="M15 14l1 3"/><path d="M19 14l2 3"/></svg>
                            </div>
                            <h3 class="card-heading">Irrigation Management</h3>
                            <p class="card-text">
                                Cotton is sensitive to waterlogging. Moderate but consistent irrigation is required, especially during the critical flowering and boll-opening stages to ensure fiber development.
                            </p>
                        </div>

                        <!-- Pest & Disease Care -->
                        <div class="guide-card pink-card">
                            <div class="card-icon-header pink-bg">
                                <svg viewBox="0 0 24 24"><path d="M12 2a5 5 0 0 0-5 5v3a5 5 0 0 0 10 0V7a5 5 0 0 0-5-5z"/><path d="M19 13H22"/><path d="M2 13h3"/><path d="M20 20l-3-2"/><path d="M4 20l3-2"/></svg>
                            </div>
                            <h3 class="card-heading">Pest &amp; Disease Care</h3>
                            <p class="card-text">
                                Monitor closely for bollworms and aphids. Integrated Pest Management (IPM) and timely application of organic or chemical controls are vital to protect the yield.
                            </p>
                        </div>

                        <!-- Harvesting Criteria -->
                        <div class="guide-card full-width">
                            <div class="card-icon-header">
                                <svg viewBox="0 0 24 24"><circle cx="6" cy="6" r="3"/><circle cx="6" cy="18" r="3"/><line x1="20" y1="4" x2="8.12" y2="15.88"/><line x1="14.47" y1="14.48" x2="20" y2="20"/><line x1="8.12" y1="8.12" x2="12" y2="12"/></svg>
                            </div>
                            <h3 class="card-heading">Harvesting Criteria</h3>
                            <p class="card-text">
                                Harvest when the bolls have fully burst open and the cotton fibers are completely dry. Avoid picking during damp weather or early morning dew to maintain optimum fiber strength and color quality. Proper timing ensures maximum market value.
                            </p>
                        </div>
                    </div>
                </main>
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