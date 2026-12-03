<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="LeafSpot.aspx.cs" Inherits="WebApplication2.Pages.LeafSpot" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Leaf Spot - AgriCare</title>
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

        /* Full Width Site Header Navigation */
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
            padding: 28px 24px 60px 24px;
            flex-grow: 1;
        }

        /* Back Navigation Link */
        .back-nav {
            margin-bottom: 20px;
        }

        .back-link {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            font-size: 14px;
            font-weight: 600;
            color: #134e2a;
            text-decoration: none;
            transition: opacity 0.2s;
        }

        .back-link:hover {
            opacity: 0.8;
        }

        /* Disease Hero Section Card */
        .hero-card {
            display: grid;
            grid-template-columns: 1fr 380px;
            gap: 32px;
            background-color: #ffffff;
            border-radius: 16px;
            border: 1px solid #ebe8de;
            padding: 32px;
            margin-bottom: 32px;
            box-shadow: 0 1px 3px rgba(0, 0, 0, 0.03);
            align-items: center;
        }

        .badge-category {
            display: inline-block;
            background-color: #fee2e2;
            color: #dc2626;
            font-size: 11px;
            font-weight: 700;
            padding: 4px 10px;
            border-radius: 6px;
            margin-bottom: 12px;
        }

        .disease-title {
            font-size: 34px;
            font-weight: 800;
            color: #111827;
            margin-bottom: 12px;
            letter-spacing: -0.5px;
        }

        .disease-desc {
            font-size: 14px;
            color: #4b5563;
            line-height: 1.6;
            margin-bottom: 24px;
        }

        .affected-crops-title {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 14px;
            font-weight: 700;
            color: #1f2937;
            margin-bottom: 12px;
        }

        .affected-crops-title svg {
            width: 16px;
            height: 16px;
            stroke: #134e2a;
            fill: none;
            stroke-width: 2;
        }

        .crops-pills {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
        }

        .crop-pill {
            background-color: #f1f5f9;
            color: #475569;
            font-size: 12.5px;
            font-weight: 500;
            padding: 5px 14px;
            border-radius: 16px;
        }

        .hero-image-wrapper {
            width: 100%;
            height: 240px;
            border-radius: 12px;
            overflow: hidden;
            background-color: #e5e7eb;
        }

        .hero-image-wrapper img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        /* 2x2 Details Grid */
        .details-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 24px;
        }

        .info-card {
            background-color: #ffffff;
            border-radius: 16px;
            border: 1px solid #ebe8de;
            padding: 28px;
            box-shadow: 0 1px 3px rgba(0, 0, 0, 0.03);
            display: flex;
            flex-direction: column;
        }

        .card-header {
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 18px;
            font-weight: 700;
            color: #111827;
            margin-bottom: 16px;
        }

        .card-header-icon {
            width: 32px;
            height: 32px;
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }

        .card-header-icon svg {
            width: 18px;
            height: 18px;
            fill: none;
            stroke-width: 2;
        }

        .icon-orange { background-color: #fef3c7; }
        .icon-orange svg { stroke: #d97706; }

        .icon-green { background-color: #dcfce7; }
        .icon-green svg { stroke: #16a34a; }

        .icon-blue { background-color: #e0f2fe; }
        .icon-blue svg { stroke: #0284c7; }

        .card-text {
            font-size: 13.5px;
            color: #4b5563;
            line-height: 1.65;
        }

        /* Prevention Checkmark List */
        .check-list {
            list-style: none;
            display: flex;
            flex-direction: column;
            gap: 14px;
        }

        .check-list li {
            display: flex;
            align-items: flex-start;
            gap: 10px;
            font-size: 13.5px;
            color: #374151;
            line-height: 1.5;
        }

        .check-icon {
            width: 18px;
            height: 18px;
            border-radius: 50%;
            border: 1.5px solid #16a34a;
            color: #16a34a;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
            margin-top: 2px;
        }

        .check-icon svg {
            width: 10px;
            height: 10px;
            stroke: #16a34a;
            fill: none;
            stroke-width: 3;
        }

        /* Treatment Action Box */
        .treatment-action-box {
            background-color: #f8fafc;
            border: 1px solid #e2e8f0;
            border-radius: 10px;
            padding: 16px 20px;
            margin-top: 16px;
        }

        .action-box-title {
            font-size: 12.5px;
            font-weight: 700;
            color: #1e293b;
            margin-bottom: 10px;
        }

        .action-list {
            list-style: disc;
            padding-left: 18px;
            display: flex;
            flex-direction: column;
            gap: 8px;
        }

        .action-list li {
            font-size: 13px;
            color: #475569;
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
            .hero-card { grid-template-columns: 1fr; }
            .details-grid { grid-template-columns: 1fr; }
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
                <li><a href="Fertilizers.aspx" style="text-decoration:none; font-size:14.5px; color:#4b5563; font-weight:500;">Fertilizers</a></li>
                <li><a href="Diseases.aspx" style="text-decoration:none; font-size:14.5px; color:#111827; font-weight:600;">Diseases</a></li>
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
            <!-- Back Navigation -->
            <div class="back-nav">
                <a href="Diseases.aspx" class="back-link">&larr; Back to Diseases</a>
            </div>

            <!-- Disease Hero Section -->
            <section class="hero-card">
                <div>
                    <span class="badge-category">Fungal Disease</span>
                    <h1 class="disease-title">Leaf Spot</h1>
                    <p class="disease-desc">
                        A widespread fungal or bacterial disease causing characteristic spotting on foliage, leading to premature leaf drop and reduced crop yield.
                    </p>
                    <div class="affected-crops-title">
                        <svg viewBox="0 0 24 24"><path d="M12 22V12"/><path d="M12 12C12 7.5 8.5 4 4 4c0 4.5 3.5 8 8 8z"/><path d="M12 12c0-4.5 3.5-8 8-8 0 4.5-3.5 8-8 8z"/></svg>
                        Affected Crops
                    </div>
                    <div class="crops-pills">
                        <span class="crop-pill">Tomatoes</span>
                        <span class="crop-pill">Peppers</span>
                        <span class="crop-pill">Beans</span>
                        <span class="crop-pill">Cucumbers</span>
                        <span class="crop-pill">Roses</span>
                    </div>
                </div>
                <div class="hero-image-wrapper">
                    <img src="https://images.unsplash.com/photo-1591857177580-dc82b9ac4e1e?q=80&w=600&auto=format&fit=crop" alt="Leaf Spot Infection" />
                </div>
            </section>

            <!-- 2x2 Details Grid -->
            <div class="details-grid">
                <!-- Card 1: Symptoms -->
                <div class="info-card">
                    <div class="card-header">
                        <div class="card-header-icon icon-orange">
                            <svg viewBox="0 0 24 24"><path d="M10.29 3.86L1.82 18a2 2 0 0 0 1.71 3h16.94a2 2 0 0 0 1.71-3L13.71 3.86a2 2 0 0 0-3.42 0z"/><line x1="12" y1="9" x2="12" y2="13"/><line x1="12" y1="17" x2="12.01" y2="17"/></svg>
                        </div>
                        Symptoms
                    </div>
                    <p class="card-text">
                        Initial symptoms often appear as small, water-soaked spots on lower leaves. These spots quickly enlarge, turn brown or black, and may develop a yellow halo. As the disease progresses, spots can merge, causing entire leaves to yellow, wither, and drop prematurely. Lesions may also appear on stems and fruit in severe cases.
                    </p>
                </div>

                <!-- Card 2: Causes & Conditions -->
                <div class="info-card">
                    <div class="card-header">
                        <div class="card-header-icon icon-green">
                            <svg viewBox="0 0 24 24"><circle cx="12" cy="12" r="3"/><path d="M19.4 15a1.65 1.65 0 0 0 .33 1.82l.06.06a2 2 0 0 1 0 2.83 2 2 0 0 1-2.83 0l-.06-.06a1.65 1.65 0 0 0-1.82-.33 1.65 1.65 0 0 0-1 1.51V21a2 2 0 0 1-2 2 2 2 0 0 1-2-2v-.09A1.65 1.65 0 0 0 9 19.4a1.65 1.65 0 0 0-1.82.33l-.06.06a2 2 0 0 1-2.83 0 2 2 0 0 1 0-2.83l.06-.06a1.65 1.65 0 0 0 .33-1.82 1.65 1.65 0 0 0-1.51-1H3a2 2 0 0 1-2-2 2 2 0 0 1 2-2h.09A1.65 1.65 0 0 0 4.6 9a1.65 1.65 0 0 0-.33-1.82l-.06-.06a2 2 0 0 1 0-2.83 2 2 0 0 1 2.83 0l.06.06a1.65 1.65 0 0 0 1.82.33H9a1.65 1.65 0 0 0 1-1.51V3a2 2 0 0 1 2-2 2 2 0 0 1 2 2v.09a1.65 1.65 0 0 0 1 1.51 1.65 1.65 0 0 0 1.82-.33l.06-.06a2 2 0 0 1 2.83 0 2 2 0 0 1 0 2.83l-.06.06a1.65 1.65 0 0 0-.33 1.82V9a1.65 1.65 0 0 0 1.51 1H21a2 2 0 0 1 2 2 2 2 0 0 1-2 2h-.09a1.65 1.65 0 0 0-1.51 1z"/></svg>
                        </div>
                        Causes &amp; Conditions
                    </div>
                    <p class="card-text">
                        Leaf spot is primarily caused by various pathogenic fungi (e.g., <i>Septoria</i>, <i>Alternaria</i>) and occasionally bacteria. The pathogens thrive in warm, humid conditions with frequent rainfall or overhead irrigation. Spores easily spread via wind, splashing water, infected seeds, or contaminated farming tools.
                    </p>
                </div>

                <!-- Card 3: Prevention Strategies -->
                <div class="info-card">
                    <div class="card-header">
                        <div class="card-header-icon icon-green">
                            <svg viewBox="0 0 24 24"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/></svg>
                        </div>
                        Prevention Strategies
                    </div>
                    <ul class="check-list">
                        <li>
                            <span class="check-icon"><svg viewBox="0 0 24 24"><polyline points="20 6 9 17 4 12"/></svg></span>
                            Implement crop rotation, avoiding planting susceptible crops in the same area for at least two years.
                        </li>
                        <li>
                            <span class="check-icon"><svg viewBox="0 0 24 24"><polyline points="20 6 9 17 4 12"/></svg></span>
                            Use drip irrigation instead of overhead sprinklers to keep foliage dry.
                        </li>
                        <li>
                            <span class="check-icon"><svg viewBox="0 0 24 24"><polyline points="20 6 9 17 4 12"/></svg></span>
                            Ensure adequate plant spacing to promote air circulation and rapid drying of leaves.
                        </li>
                        <li>
                            <span class="check-icon"><svg viewBox="0 0 24 24"><polyline points="20 6 9 17 4 12"/></svg></span>
                            Remove and destroy crop debris immediately after harvest to reduce overwintering pathogens.
                        </li>
                    </ul>
                </div>

                <!-- Card 4: Treatment Options -->
                <div class="info-card">
                    <div class="card-header">
                        <div class="card-header-icon icon-blue">
                            <svg viewBox="0 0 24 24"><path d="M10 2v7.31L4.75 18.1A2 2 0 0 0 6.44 21h11.12a2 2 0 0 0 1.69-2.9L14 9.31V2"/><line x1="8.5" y1="2" x2="15.5" y2="2"/></svg>
                        </div>
                        Treatment Options
                    </div>
                    <p class="card-text">
                        Early detection is critical. Once established, leaf spot can be challenging to eradicate entirely without aggressive intervention.
                    </p>
                    <div class="treatment-action-box">
                        <div class="action-box-title">Recommended Actions:</div>
                        <ul class="action-list">
                            <li>Apply broad-spectrum copper-based fungicides at first sign of symptoms.</li>
                            <li>Prune and safely dispose of heavily infected lower leaves.</li>
                            <li>Consider targeted biological controls (e.g., <i>Bacillus subtilis</i>) for organic management.</li>
                        </ul>
                    </div>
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