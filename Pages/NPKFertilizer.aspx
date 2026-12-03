<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="NPKFertilizer.aspx.cs" Inherits="WebApplication2.Pages.NPKFertilizer" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>NPK Fertilizer - AgriCare</title>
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

        /* Full Width Header Navigation */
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

        /* Page Main Container */
        .page-container {
            max-width: 1140px;
            width: 100%;
            margin: 0 auto;
            padding: 36px 24px 60px 24px;
            flex-grow: 1;
        }

        /* Banner Header */
        .product-header {
            display: flex;
            align-items: flex-start;
            justify-content: space-between;
            gap: 24px;
            margin-bottom: 32px;
        }

        .category-subtitle {
            font-size: 11px;
            font-weight: 700;
            letter-spacing: 1px;
            color: #2e7d32;
            text-transform: uppercase;
            margin-bottom: 6px;
        }

        .product-title {
            font-size: 38px;
            font-weight: 800;
            color: #111827;
            margin-bottom: 12px;
            letter-spacing: -0.5px;
        }

        .product-description {
            font-size: 14px;
            color: #4b5563;
            line-height: 1.6;
            max-width: 600px;
        }

        .header-actions {
            display: flex;
            align-items: center;
            gap: 12px;
            flex-shrink: 0;
            margin-top: 8px;
        }

        .btn-action-outline {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background-color: #ffffff;
            border: 1px solid #cbd5e1;
            padding: 9px 18px;
            border-radius: 8px;
            font-size: 13.5px;
            font-weight: 600;
            color: #334155;
            text-decoration: none;
            transition: all 0.2s;
        }

        .btn-action-outline:hover {
            border-color: #134e2a;
            color: #134e2a;
        }

        .btn-action-outline svg {
            width: 15px;
            height: 15px;
            stroke: currentColor;
            fill: none;
            stroke-width: 2;
        }

        .btn-action-primary {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background-color: #134e2a;
            border: 1px solid #134e2a;
            padding: 9px 18px;
            border-radius: 8px;
            font-size: 13.5px;
            font-weight: 600;
            color: #ffffff;
            text-decoration: none;
            transition: background-color 0.2s;
        }

        .btn-action-primary:hover {
            background-color: #0f3f22;
        }

        .btn-action-primary svg {
            width: 15px;
            height: 15px;
            stroke: currentColor;
            fill: none;
            stroke-width: 2;
        }

        /* Two Column Layout Grid */
        .content-grid {
            display: grid;
            grid-template-columns: 1fr 340px;
            gap: 32px;
            align-items: start;
        }

        /* Left Main Content Card */
        .main-card {
            background-color: #ffffff;
            border-radius: 16px;
            border: 1px solid #ebe8de;
            padding: 32px;
            box-shadow: 0 1px 3px rgba(0, 0, 0, 0.03);
            display: flex;
            flex-direction: column;
            gap: 36px;
        }

        .section-header {
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 20px;
            font-weight: 700;
            color: #111827;
            margin-bottom: 18px;
        }

        .section-header svg {
            width: 20px;
            height: 20px;
            stroke: #134e2a;
            fill: none;
            stroke-width: 2;
        }

        /* Main Nutrients Grid */
        .nutrients-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 16px;
        }

        .nutrient-card {
            background-color: #f7f6f0;
            border-radius: 12px;
            padding: 20px 16px;
            display: flex;
            flex-direction: column;
            gap: 12px;
        }

        .nutrient-badge {
            width: 32px;
            height: 32px;
            border-radius: 50%;
            background-color: #134e2a;
            color: #ffffff;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 700;
            font-size: 14px;
        }

        .nutrient-title {
            font-size: 15px;
            font-weight: 700;
            color: #111827;
        }

        .nutrient-desc {
            font-size: 12.5px;
            color: #64748b;
            line-height: 1.5;
        }

        /* Key Benefits List */
        .benefits-list {
            list-style: none;
            display: flex;
            flex-direction: column;
            gap: 14px;
        }

        .benefits-list li {
            display: flex;
            align-items: flex-start;
            gap: 12px;
            font-size: 14px;
            color: #334155;
            line-height: 1.4;
        }

        .check-icon {
            width: 20px;
            height: 20px;
            border-radius: 50%;
            background-color: #ffffff;
            border: 1px solid #134e2a;
            color: #134e2a;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
            margin-top: 1px;
        }

        .check-icon svg {
            width: 12px;
            height: 12px;
            stroke: #134e2a;
            fill: none;
            stroke-width: 2.5;
        }

        /* Suitable Crops Badges */
        .crops-pills {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
        }

        .crop-pill {
            background-color: #f1f5f9;
            color: #475569;
            font-size: 13px;
            font-weight: 500;
            padding: 6px 16px;
            border-radius: 20px;
        }

        /* Right Sidebar Column */
        .sidebar {
            display: flex;
            flex-direction: column;
            gap: 20px;
        }

        .sidebar-image-card {
            width: 100%;
            height: 210px;
            border-radius: 16px;
            overflow: hidden;
            border: 1px solid #ebe8de;
            background-color: #e5e7eb;
        }

        .sidebar-image-card img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        /* Basic Usage Card */
        .basic-usage-card {
            background-color: #ffffff;
            border-radius: 16px;
            border: 1px solid #ebe8de;
            padding: 24px;
            box-shadow: 0 1px 3px rgba(0, 0, 0, 0.03);
        }

        .usage-desc {
            font-size: 13px;
            color: #64748b;
            line-height: 1.5;
            margin-bottom: 20px;
        }

        .usage-detail-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 12px 0;
            border-top: 1px solid #f1f5f9;
            font-size: 13px;
        }

        .usage-label {
            color: #64748b;
        }

        .usage-value {
            font-weight: 700;
            color: #1e293b;
        }

        /* Important Notice Card */
        .notice-card {
            background-color: #fef2f2;
            border: 1px solid #fee2e2;
            border-left: 4px solid #ef4444;
            border-radius: 12px;
            padding: 20px;
        }

        .notice-header {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 15px;
            font-weight: 700;
            color: #b91c1c;
            margin-bottom: 8px;
        }

        .notice-header svg {
            width: 18px;
            height: 18px;
            stroke: #b91c1c;
            fill: none;
            stroke-width: 2;
        }

        .notice-desc {
            font-size: 12.5px;
            color: #7f1d1d;
            line-height: 1.5;
        }

        /* Site Footer */
        .site-footer {
            background-color: #eae8e0;
            padding: 20px 48px;
            border-top: 1px solid #dedad0;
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

        @media (max-width: 900px) {
            .content-grid { grid-template-columns: 1fr; }
            .nutrients-grid { grid-template-columns: 1fr; }
            .product-header { flex-direction: column; }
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
                <li><a href="Crops.aspx" style="text-decoration:none; font-size:14.5px; color:#4b5563; font-weight:500;">Crops</a></li>
                <li><a href="Fertilizers.aspx" style="text-decoration:none; font-size:14.5px; color:#111827; font-weight:600;">Fertilizers</a></li>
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
            <!-- Product Header Section -->
            <section class="product-header">
                <div>
                    <div class="category-subtitle">Mineral Fertilizer</div>
                    <h1 class="product-title">NPK Fertilizer</h1>
                    <p class="product-description">
                        A complex, highly concentrated mineral fertilizer containing nitrogen, phosphorus, and potassium—essential elements for robust crop development and high yields.
                    </p>
                </div>
                <div class="header-actions">
                    <a href="#" class="btn-action-outline">
                        <svg viewBox="0 0 24 24"><path d="M19 21l-7-5-7 5V5a2 2 0 0 1 2-2h10a2 2 0 0 1 2 2z"/></svg>
                        Save
                    </a>
                    <a href="#" class="btn-action-primary">
                        <svg viewBox="0 0 24 24"><circle cx="9" cy="21" r="1"/><circle cx="20" cy="21" r="1"/><path d="M1 1h4l2.68 13.39a2 2 0 0 0 2 1.61h9.72a2 2 0 0 0 2-1.61L23 6H6"/></svg>
                        Find Suppliers
                    </a>
                </div>
            </section>

            <!-- Two Column Details Grid -->
            <div class="content-grid">
                <!-- Left Main Detail Card -->
                <div class="main-card">
                    <!-- Main Nutrients Section -->
                    <div>
                        <h2 class="section-header">
                            <svg viewBox="0 0 24 24"><path d="M10 2v7.31L4.75 18.1A2 2 0 0 0 6.44 21h11.12a2 2 0 0 0 1.69-2.9L14 9.31V2"/><line x1="8.5" y1="2" x2="15.5" y2="2"/></svg>
                            Main Nutrients
                        </h2>
                        <div class="nutrients-grid">
                            <div class="nutrient-card">
                                <div class="nutrient-badge">N</div>
                                <h3 class="nutrient-title">Nitrogen</h3>
                                <p class="nutrient-desc">Promotes leaf growth and forms proteins and chlorophyll.</p>
                            </div>
                            <div class="nutrient-card">
                                <div class="nutrient-badge">P</div>
                                <h3 class="nutrient-title">Phosphorus</h3>
                                <p class="nutrient-desc">Essential for root development and energy transfer.</p>
                            </div>
                            <div class="nutrient-card">
                                <div class="nutrient-badge">K</div>
                                <h3 class="nutrient-title">Potassium</h3>
                                <p class="nutrient-desc">Improves disease resistance and overall plant health.</p>
                            </div>
                        </div>
                    </div>

                    <!-- Key Benefits Section -->
                    <div>
                        <h2 class="section-header">
                            <svg viewBox="0 0 24 24"><path d="M14 9V5a3 3 0 0 0-3-3l-4 9v11h11.28a2 2 0 0 0 2-1.7l1.38-9a2 2 0 0 0-2-2.3zM7 22H4a2 2 0 0 1-2-2v-7a2 2 0 0 1 2-2h3"/></svg>
                            Key Benefits
                        </h2>
                        <ul class="benefits-list">
                            <li>
                                <span class="check-icon">
                                    <svg viewBox="0 0 24 24"><polyline points="20 6 9 17 4 12"/></svg>
                                </span>
                                Accelerates overall plant growth and speeds up maturity.
                            </li>
                            <li>
                                <span class="check-icon">
                                    <svg viewBox="0 0 24 24"><polyline points="20 6 9 17 4 12"/></svg>
                                </span>
                                Provides a balanced, readily available supply of essential macronutrients.
                            </li>
                            <li>
                                <span class="check-icon">
                                    <svg viewBox="0 0 24 24"><polyline points="20 6 9 17 4 12"/></svg>
                                </span>
                                Enhances root system development, leading to better drought tolerance.
                            </li>
                            <li>
                                <span class="check-icon">
                                    <svg viewBox="0 0 24 24"><polyline points="20 6 9 17 4 12"/></svg>
                                </span>
                                Improves crop yield quality, including size, color, and nutritional value.
                            </li>
                        </ul>
                    </div>

                    <!-- Suitable Crops Section -->
                    <div>
                        <h2 class="section-header">
                            <svg viewBox="0 0 24 24"><path d="M12 22V12"/><path d="M12 12C12 7.5 8.5 4 4 4c0 4.5 3.5 8 8 8z"/><path d="M12 12c0-4.5 3.5-8 8-8 0 4.5-3.5 8-8 8z"/></svg>
                            Suitable Crops
                        </h2>
                        <div class="crops-pills">
                            <span class="crop-pill">Wheat</span>
                            <span class="crop-pill">Corn</span>
                            <span class="crop-pill">Soybeans</span>
                            <span class="crop-pill">Potatoes</span>
                            <span class="crop-pill">Tomatoes</span>
                            <span class="crop-pill">Cotton</span>
                        </div>
                    </div>
                </div>

                <!-- Right Sidebar Column -->
                <aside class="sidebar">
                    <!-- Image Card (Colorful NPK Granules on Soil) -->
                    <div class="sidebar-image-card">
                        <img src="https://images.unsplash.com/photo-1625246333195-78d9c38ad449?q=80&w=600&auto=format&fit=crop" alt="NPK Granules on Soil" />
                    </div>

                    <!-- Basic Usage Section -->
                    <div class="basic-usage-card">
                        <h2 class="section-header" style="font-size: 17px; margin-bottom: 12px;">
                            <svg viewBox="0 0 24 24"><circle cx="12" cy="12" r="10"/><line x1="12" y1="16" x2="12" y2="12"/><line x1="12" y1="8" x2="12.01" y2="8"/></svg>
                            Basic Usage
                        </h2>
                        <p class="usage-desc">
                            Apply uniformly across the field before or during planting. Can be used as a base dressing or top dressing depending on the crop's growth stage.
                        </p>
                        <div class="usage-detail-row">
                            <span class="usage-label">Application Method</span>
                            <span class="usage-value">Broadcasting / Banding</span>
                        </div>
                        <div class="usage-detail-row">
                            <span class="usage-label">Form</span>
                            <span class="usage-value">Granular</span>
                        </div>
                    </div>

                    <!-- Important Notice Section -->
                    <div class="notice-card">
                        <div class="notice-header">
                            <svg viewBox="0 0 24 24"><path d="M10.29 3.86L1.82 18a2 2 0 0 0 1.71 3h16.94a2 2 0 0 0 1.71-3L13.71 3.86a2 2 0 0 0-3.42 0z"/><line x1="12" y1="9" x2="12" y2="13"/><line x1="12" y1="17" x2="12.01" y2="17"/></svg>
                            Important Notice
                        </div>
                        <p class="notice-desc">
                            Use fertilizers according to specific crop and soil requirements. Avoid excessive use, which can lead to nutrient runoff and environmental damage. Always conduct a soil test first.
                        </p>
                    </div>
                </aside>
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