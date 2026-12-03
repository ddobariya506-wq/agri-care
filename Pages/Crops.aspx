<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Crops.aspx.cs" Inherits="WebApplication2.Pages.Crops" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Explore Crops - AgriCare</title>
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

        /* Site Header Navigation */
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

        .user-profile-icon {
            display: flex;
            align-items: center;
            justify-content: center;
            width: 32px;
            height: 32px;
            border-radius: 50%;
            background-color: #f3f4f6;
            color: #1f2937;
            text-decoration: none;
            border: 1px solid #d1d5db;
        }

        .user-profile-icon svg {
            width: 18px;
            height: 18px;
            fill: currentColor;
        }

        /* Page Main Container */
        .page-container {
            max-width: 1140px;
            width: 100%;
            margin: 0 auto;
            padding: 36px 24px 60px 24px;
            flex-grow: 1;
        }

        /* Page Banner Title */
        .page-header {
            margin-bottom: 28px;
        }

        .page-title {
            font-size: 38px;
            font-weight: 800;
            color: #134e2a;
            margin-bottom: 6px;
            letter-spacing: -0.5px;
        }

        .page-subtitle {
            font-size: 14.5px;
            color: #6b7280;
        }

        /* Toolbar: Search & Category Filter Pills */
        .toolbar-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 16px;
            margin-bottom: 32px;
            flex-wrap: wrap;
        }

        .search-container {
            position: relative;
            width: 300px;
        }

        .search-container input {
            width: 100%;
            background-color: #ffffff;
            border: 1px solid #d1d5db;
            border-radius: 8px;
            padding: 10px 14px 10px 38px;
            font-size: 13.5px;
            outline: none;
            color: #1f2937;
            transition: border-color 0.2s;
        }

        .search-container input:focus {
            border-color: #134e2a;
        }

        .search-container svg {
            position: absolute;
            left: 12px;
            top: 50%;
            transform: translateY(-50%);
            width: 16px;
            height: 16px;
            stroke: #9ca3af;
            fill: none;
            stroke-width: 2;
        }

        .filter-pills {
            display: flex;
            align-items: center;
            gap: 8px;
            flex-wrap: wrap;
        }

        .pill-btn {
            background-color: #f3f4f6;
            border: 1px solid #e5e7eb;
            color: #374151;
            padding: 7px 16px;
            border-radius: 20px;
            font-size: 12.5px;
            font-weight: 500;
            cursor: pointer;
            text-decoration: none;
            transition: all 0.2s;
        }

        .pill-btn:hover {
            background-color: #e5e7eb;
        }

        .pill-btn.active {
            background-color: #134e2a;
            color: #ffffff;
            border-color: #134e2a;
        }

        /* Cards Grid Layout */
        .cards-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 24px;
        }

        .crop-card {
            background-color: #ffffff;
            border-radius: 12px;
            overflow: hidden;
            border: 1px solid #e5e7eb;
            box-shadow: 0 1px 3px rgba(0, 0, 0, 0.04);
            display: flex;
            flex-direction: column;
            transition: transform 0.2s, box-shadow 0.2s;
        }

        .crop-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.06);
        }

        .card-img-box {
            width: 100%;
            height: 180px;
            background-color: #e5e7eb;
            overflow: hidden;
        }

        .card-img-box img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .card-body {
            padding: 20px;
            display: flex;
            flex-direction: column;
            flex-grow: 1;
        }

        .card-head-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 6px;
        }

        .card-title {
            font-size: 18px;
            font-weight: 800;
            color: #134e2a;
        }

        .badge-season {
            background-color: #e5e7eb;
            color: #4b5563;
            font-size: 10.5px;
            font-weight: 700;
            padding: 3px 8px;
            border-radius: 4px;
            letter-spacing: 0.5px;
            text-transform: uppercase;
        }

        /* Water Requirement Meta Row */
        .water-meta {
            font-size: 12.5px;
            font-weight: 500;
            color: #6b7280;
            margin-bottom: 12px;
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .water-meta.high {
            color: #2563eb;
            font-weight: 600;
        }

        .water-icon {
            width: 12px;
            height: 14px;
            flex-shrink: 0;
        }

        .card-desc {
            font-size: 13px;
            color: #4b5563;
            line-height: 1.5;
            margin-bottom: 20px;
            flex-grow: 1;
        }

        .btn-view-details {
            display: block;
            width: 100%;
            text-align: center;
            padding: 8px 0;
            background-color: #ffffff;
            border: 1px solid #134e2a;
            border-radius: 6px;
            font-size: 13px;
            font-weight: 600;
            color: #134e2a;
            text-decoration: none;
            transition: all 0.2s;
        }

        .btn-view-details:hover {
            background-color: #134e2a;
            color: #ffffff;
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

        @media (max-width: 960px) {
            .cards-grid { grid-template-columns: repeat(2, 1fr); }
        }

        @media (max-width: 640px) {
            .cards-grid { grid-template-columns: 1fr; }
            .header-container { flex-direction: column; gap: 16px; align-items: flex-start; }
            .toolbar-row { flex-direction: column; align-items: stretch; }
            .search-container { width: 100%; }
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
            <!-- Page Title -->
            <section class="page-header">
                <h1 class="page-title">Explore Crops</h1>
                <p class="page-subtitle">Learn about different crops and their growing requirements.</p>
            </section>

            <!-- Search Bar & Category Filter Pills -->
            <div class="toolbar-row">
                <div class="search-container">
                    <svg viewBox="0 0 24 24"><circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/></svg>
                    <asp:TextBox ID="txtSearch" runat="server" placeholder="Search Crop..." style="width:100%; border:none; outline:none; font-size:14px; background:transparent;" />
                </div>
                <div class="filter-pills">
                    <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="pill-btn active" OnClick="btnSearch_Click" CausesValidation="false" />
                    <asp:Button ID="btnFilterAll" runat="server" Text="All" CssClass="pill-btn" CommandArgument="All" OnClick="btnFilter_Click" CausesValidation="false" />
                    <asp:Button ID="btnFilterKharif" runat="server" Text="Kharif" CssClass="pill-btn" CommandArgument="Kharif" OnClick="btnFilter_Click" CausesValidation="false" />
                    <asp:Button ID="btnFilterRabi" runat="server" Text="Rabi" CssClass="pill-btn" CommandArgument="Rabi" OnClick="btnFilter_Click" CausesValidation="false" />
                    <asp:Button ID="btnFilterZaid" runat="server" Text="Zaid" CssClass="pill-btn" CommandArgument="Zaid" OnClick="btnFilter_Click" CausesValidation="false" />
                </div>
            </div>

            <!-- Crops Grid -->
            <div class="cards-grid">
                <asp:Repeater ID="rptCrops" runat="server">
                    <ItemTemplate>
                        <div class="crop-card">
                            <div class="card-img-box">
                                <img src='<%# GetCropImage(Eval("Name"), Eval("ImageUrl")) %>' alt='<%# Server.HtmlEncode(Convert.ToString(Eval("Name"))) %>' />
                            </div>
                            <div class="card-body">
                                <div class="card-head-row">
                                    <h2 class="card-title"><%# Server.HtmlEncode(Convert.ToString(Eval("Name"))) %></h2>
                                    <span class="badge-season"><%# Server.HtmlEncode(Convert.ToString(Eval("Season")).ToUpper()) %></span>
                                </div>
                                <div class="water-meta">
                                    <svg class="water-icon" viewBox="0 0 24 24" fill="none" stroke="#6b7280" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                        <path d="M12 2.69l5.66 5.66a8 8 0 1 1-11.31 0z"/>
                                    </svg>
                                    <%# Server.HtmlEncode(Convert.ToString(Eval("Water"))) %> Water &bull; <%# Server.HtmlEncode(Convert.ToString(Eval("Soil"))) %>
                                </div>
                                <p class="card-desc"><%# Server.HtmlEncode(Convert.ToString(Eval("Description"))) %></p>
                                <a href='<%# "CropDetail.aspx?id=" + Eval("Id") %>' class="btn-view-details">View Details</a>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
            <asp:Label ID="lblEmpty" runat="server" Text="No crops match your search." Visible="false" style="display:block; text-align:center; padding:32px; color:#6b7280;" />
        </div>

        <!-- Crop Detail Modal -->
        <div id="cropModal" style="display:none; position:fixed; inset:0; background:rgba(0,0,0,0.5); z-index:999; align-items:center; justify-content:center; padding:16px;">
            <div style="background:#fff; border-radius:14px; max-width:540px; width:100%; padding:24px; box-shadow:0 12px 30px rgba(0,0,0,0.2);">
                <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:14px;">
                    <h2 id="cmName" style="font-size:22px; color:#134e2a; font-weight:800;"></h2>
                    <button type="button" onclick="document.getElementById('cropModal').style.display='none'" style="background:#f3f4f6; border:none; border-radius:6px; padding:6px 12px; cursor:pointer; font-weight:700;">Close</button>
                </div>
                <p style="font-size:13px; color:#4b5563; margin-bottom:10px;"><strong>Season:</strong> <span id="cmSeason"></span> &nbsp;|&nbsp; <strong>Soil:</strong> <span id="cmSoil"></span> &nbsp;|&nbsp; <strong>Water:</strong> <span id="cmWater"></span> &nbsp;|&nbsp; <strong>Duration:</strong> <span id="cmDuration"></span></p>
                <p id="cmDesc" style="font-size:14px; color:#1f2937; line-height:1.6; margin-bottom:12px;"></p>
                <div style="background:#f0fdf4; border:1px solid #bbf7d0; border-radius:8px; padding:12px;">
                    <strong style="font-size:13px; color:#166534;">Farming Tips:</strong>
                    <p id="cmTips" style="font-size:13.5px; color:#14532d; margin-top:4px; line-height:1.5;"></p>
                </div>
            </div>
        </div>
        <script>
            function openCropModal(btn) {
                document.getElementById('cmName').textContent = btn.getAttribute('data-name') || '';
                document.getElementById('cmSeason').textContent = btn.getAttribute('data-season') || '-';
                document.getElementById('cmSoil').textContent = btn.getAttribute('data-soil') || '-';
                document.getElementById('cmWater').textContent = btn.getAttribute('data-water') || '-';
                document.getElementById('cmDuration').textContent = btn.getAttribute('data-duration') || '-';
                document.getElementById('cmDesc').textContent = btn.getAttribute('data-desc') || '';
                document.getElementById('cmTips').textContent = btn.getAttribute('data-tips') || 'No additional tips.';
                document.getElementById('cropModal').style.display = 'flex';
            }
        </script>
            <footer style="background-color:#efeee9; border-top:1px solid #dcdbd4; width:100%; height:64px; margin-top:40px; display:flex; align-items:center; padding:0 48px; box-sizing:border-box;">
            <div style="max-width:1140px; width:100%; margin:0 auto; display:flex; align-items:center; justify-content:space-between;">
                <span style="font-size:18px; font-weight:800; color:#1b4d3e; letter-spacing:-0.3px;">AgriCare</span>
            </div>
        </footer>
    </form>
</body>
</html>