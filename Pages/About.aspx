<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="WebApplication2.Pages.About" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>About AgriCare</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { 
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif; 
            background-color: #f6f4ee; 
            color: #1f2937; 
            line-height: 1.5;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        .page-container {
            max-width: 1140px;
            margin: 0 auto;
            padding: 0 24px;
            width: 100%;
        }

        /* Header Navigation */
        .header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 24px 0;
            margin-bottom: 40px;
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
            width: 28px;
            height: 28px;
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

        .nav-links a:hover {
            color: #134e2a;
        }

        /* Active Highlight Specifically for About Page */
        .nav-links a.active {
            color: #134e2a;
            font-weight: 700;
            border-bottom: 2px solid #134e2a;
            padding-bottom: 4px;
        }

        /* Hero / About Top Section */
        .hero-section {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 48px;
            align-items: center;
            margin-bottom: 48px;
        }

        .hero-title {
            font-size: 38px;
            font-weight: 800;
            color: #111827;
            margin-bottom: 16px;
            letter-spacing: -0.5px;
        }

        .hero-desc {
            font-size: 15px;
            color: #4b5563;
            line-height: 1.6;
        }

        .hero-image-wrapper {
            width: 100%;
            height: 320px;
            border-radius: 16px;
            overflow: hidden;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.04);
        }

        .hero-image-wrapper img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        /* Mission & Vision Grid */
        .mission-vision-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 24px;
            margin-bottom: 60px;
        }

        .mv-card {
            background-color: #ffffff;
            border-radius: 14px;
            padding: 32px 28px;
            border: 1px solid #ebe8de;
            box-shadow: 0 2px 8px rgba(0,0,0,0.02);
        }

        .icon-circle {
            width: 38px;
            height: 38px;
            border-radius: 50%;
            background-color: #dcfce7;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 18px;
        }

        .icon-circle svg {
            width: 20px;
            height: 20px;
            stroke: #16a34a;
            fill: none;
            stroke-width: 2.2;
        }

        .mv-title {
            font-size: 22px;
            font-weight: 800;
            color: #111827;
            margin-bottom: 12px;
        }

        .mv-desc {
            font-size: 13.5px;
            color: #4b5563;
            line-height: 1.6;
        }

        /* Why AgriCare Outer Section */
        .why-section-outer {
            background-color: #eeebe3;
            padding: 56px 0;
            margin-top: auto;
        }

        .why-title {
            text-align: center;
            font-size: 26px;
            font-weight: 800;
            color: #111827;
            margin-bottom: 36px;
        }

        .why-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 24px;
        }

        .why-card {
            background-color: #ffffff;
            border-radius: 14px;
            padding: 32px 24px;
            text-align: center;
            border: 1px solid #e2ded4;
            box-shadow: 0 2px 8px rgba(0,0,0,0.015);
        }

        .why-icon {
            width: 28px;
            height: 28px;
            margin: 0 auto 16px auto;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .why-icon svg {
            width: 24px;
            height: 24px;
            stroke: #16a34a;
            fill: none;
            stroke-width: 2;
        }

        .why-card-title {
            font-size: 17px;
            font-weight: 700;
            color: #111827;
            margin-bottom: 10px;
        }

        .why-card-desc {
            font-size: 13px;
            color: #4b5563;
            line-height: 1.55;
        }

        /* Footer */
        .footer-outer {
            background-color: #f6f4ee;
            padding: 24px 0;
            border-top: 1px solid #e5e2d8;
        }

        .footer-logo {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 18px;
            font-weight: 800;
            color: #134e2a;
            text-decoration: none;
        }

        .footer-logo svg {
            width: 20px;
            height: 20px;
            fill: none;
            stroke: #134e2a;
            stroke-width: 2.2;
        }

        @media (max-width: 868px) {
            .hero-section { grid-template-columns: 1fr; }
            .mission-vision-grid { grid-template-columns: 1fr; }
            .why-grid { grid-template-columns: 1fr; }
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
                <li><a href="About.aspx" style="text-decoration:none; font-size:14.5px; color:#111827; font-weight:600;">About</a></li>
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
        <div class="page-container">

            <!-- Hero Section -->
            <section class="hero-section">
                <div>
                    <h1 class="hero-title">About AgriCare</h1>
                    <p class="hero-desc">
                        AgriCare is an agriculture information platform created to provide simple, useful and easy-to-understand farming knowledge.
                    </p>
                </div>
                <div class="hero-image-wrapper">
                    <img src="https://images.unsplash.com/photo-1592982537447-7440770cbfc9?q=80&w=800&auto=format&fit=crop" alt="Farmer standing in field" />
                </div>
            </section>

            <!-- Mission & Vision Cards -->
            <section class="mission-vision-grid">
                <!-- Mission Card -->
                <div class="mv-card">
                    <div class="icon-circle">
                        <svg viewBox="0 0 24 24"><circle cx="12" cy="12" r="10"/><circle cx="12" cy="12" r="6"/><circle cx="12" cy="12" r="2"/></svg>
                    </div>
                    <h2 class="mv-title">Mission</h2>
                    <p class="mv-desc">
                        To empower farmers with clear, actionable agricultural data, ensuring sustainable growth and improved yields through accessible technology.
                    </p>
                </div>

                <!-- Vision Card -->
                <div class="mv-card">
                    <div class="icon-circle">
                        <svg viewBox="0 0 24 24"><path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/><circle cx="12" cy="12" r="3"/></svg>
                    </div>
                    <h2 class="mv-title">Vision</h2>
                    <p class="mv-desc">
                        A future where every farming community, regardless of size, thrives by integrating modern agricultural insights with traditional wisdom.
                    </p>
                </div>
            </section>
        </div>

        <!-- Why AgriCare Section -->
        <div class="why-section-outer">
            <div class="page-container">
                <h2 class="why-title">Why AgriCare?</h2>
                <div class="why-grid">
                    <!-- Card 1 -->
                    <div class="why-card">
                        <div class="why-icon">
                            <svg viewBox="0 0 24 24"><path d="M12 22V12"/><path d="M12 12C12 7.5 8.5 4 4 4c0 4.5 3.5 8 8 8z"/><path d="M12 12c0-4.5 3.5-8 8-8 0 4.5-3.5 8-8 8z"/></svg>
                        </div>
                        <h3 class="why-card-title">Simple Info</h3>
                        <p class="why-card-desc">
                            Complex agricultural science broken down into straightforward, practical steps for everyday farming.
                        </p>
                    </div>

                    <!-- Card 2 -->
                    <div class="why-card">
                        <div class="why-icon">
                            <svg viewBox="0 0 24 24"><path d="M2 3h6a4 4 0 0 1 4 4v14a3 3 0 0 0-3-3H2z"/><path d="M22 3h-6a4 4 0 0 0-4 4v14a3 3 0 0 1 3-3h7z"/></svg>
                        </div>
                        <h3 class="why-card-title">Useful Knowledge</h3>
                        <p class="why-card-desc">
                            Curated data on crops, fertilizers, and diseases tailored to your specific regional needs.
                        </p>
                    </div>

                    <!-- Card 3 -->
                    <div class="why-card">
                        <div class="why-icon">
                            <svg viewBox="0 0 24 24"><path d="M18 11V6a2 2 0 0 0-2-2v0a2 2 0 0 0-2 2v0"/><path d="M14 10V4a2 2 0 0 0-2-2v0a2 2 0 0 0-2 2v6"/><path d="M10 10.5V6a2 2 0 0 0-2-2v0a2 2 0 0 0-2 2v8"/><path d="M18 8a2 2 0 0 1 2 2v4a8 8 0 0 1-8 8h-2c-2.8 0-4.5-.86-5.9-2.3L2 13l1.8-1.2c.5-.3 1.1-.3 1.6 0L8 14"/></svg>
                        </div>
                        <h3 class="why-card-title">Easy Access</h3>
                        <p class="why-card-desc">
                            A reliable platform designed to work seamlessly in the field, on any device.
                        </p>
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