<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Fertilizers.aspx.cs" Inherits="WebApplication2.Pages.Fertilizers" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Fertilizer Guide - AgriCare</title>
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

        /* Page Main Container */
        .page-container {
            max-width: 1140px;
            width: 100%;
            margin: 0 auto;
            padding: 36px 24px 60px 24px;
            flex-grow: 1;
        }

        /* Page Header Title */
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

        /* Search and Filter Row */
        .toolbar-row {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 32px;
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

        .filter-btn {
            display: flex;
            align-items: center;
            gap: 8px;
            background-color: #f3f4f6;
            border: 1px solid #e5e7eb;
            padding: 9px 16px;
            border-radius: 8px;
            font-size: 13.5px;
            font-weight: 500;
            color: #134e2a;
            cursor: pointer;
            transition: background-color 0.2s;
        }

        .filter-btn:hover {
            background-color: #e5e7eb;
        }

        .filter-btn svg {
            width: 15px;
            height: 15px;
            stroke: #134e2a;
            fill: none;
            stroke-width: 2;
        }

        /* Fertilizers Grid (3 Columns) */
        .fertilizer-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 24px;
        }

        .fertilizer-card {
            background-color: #ffffff;
            border-radius: 16px;
            overflow: hidden;
            border: 1px solid #e5e7eb;
            box-shadow: 0 1px 3px rgba(0, 0, 0, 0.04);
            display: flex;
            flex-direction: column;
            transition: transform 0.2s, box-shadow 0.2s;
        }

        .fertilizer-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.06);
        }

        .card-image-wrapper {
            position: relative;
            width: 100%;
            height: 180px;
            background-color: #e5e7eb;
            overflow: hidden;
        }

        .card-image-wrapper img {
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

        .card-header-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 10px;
            gap: 8px;
        }

        .card-title {
            font-size: 18px;
            font-weight: 800;
            color: #134e2a;
        }

        .badge-list {
            display: flex;
            align-items: center;
            gap: 6px;
            flex-wrap: wrap;
        }

        .badge {
            background-color: #e5e7eb;
            color: #4b5563;
            font-size: 11px;
            font-weight: 600;
            padding: 3px 8px;
            border-radius: 4px;
        }

        .badge.green {
            background-color: #1e7e43;
            color: #ffffff;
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
            padding: 9px 0;
            background-color: #f7f5ef;
            border: 1px solid #ebe8de;
            border-radius: 8px;
            font-size: 13px;
            font-weight: 600;
            color: #134e2a;
            text-decoration: none;
            transition: all 0.2s;
        }

        .btn-view-details:hover {
            background-color: #efece0;
        }

        /* Soil Testing CTA Card */
        .cta-card {
            background-color: #134e2a;
            border-radius: 16px;
            padding: 32px 24px;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            text-align: center;
            color: #ffffff;
            box-shadow: 0 4px 15px rgba(19, 78, 42, 0.2);
        }

        .cta-icon {
            margin-bottom: 16px;
        }

        .cta-icon svg {
            width: 42px;
            height: 42px;
            stroke: #ffffff;
            fill: none;
            stroke-width: 1.8;
        }

        .cta-title {
            font-size: 24px;
            font-weight: 800;
            margin-bottom: 8px;
            letter-spacing: -0.3px;
        }

        .cta-desc {
            font-size: 13px;
            color: #e2e8f0;
            line-height: 1.4;
            max-width: 250px;
            margin-bottom: 24px;
        }

        .btn-request-test {
            display: inline-block;
            background-color: #ffffff;
            color: #134e2a;
            font-size: 13px;
            font-weight: 700;
            padding: 10px 22px;
            border-radius: 8px;
            text-decoration: none;
            transition: background-color 0.2s, transform 0.1s;
        }

        .btn-request-test:hover {
            background-color: #f8fafc;
            transform: translateY(-1px);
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
            .fertilizer-grid { grid-template-columns: repeat(2, 1fr); }
        }

        @media (max-width: 600px) {
            .fertilizer-grid { grid-template-columns: 1fr; }
            .header-container { flex-direction: column; gap: 16px; align-items: flex-start; }
            .nav-links { flex-wrap: wrap; }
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
            <!-- Page Title -->
            <section class="page-header">
                <h1 class="page-title">Fertilizer Guide</h1>
                <p class="page-subtitle">Learn about common fertilizers and their uses.</p>
            </section>

            <!-- Search & Filters Toolbar -->
            <div class="toolbar-row">
                <div class="search-container">
                    <svg viewBox="0 0 24 24"><circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/></svg>
                    <asp:TextBox ID="txtSearch" runat="server" placeholder="Search Fertilizer" style="width:100%; border:none; outline:none; font-size:14px; background:transparent;" />
                </div>
                <asp:DropDownList ID="ddlTypeFilter" runat="server" CssClass="filter-btn" style="padding:9px 14px;">
                    <asp:ListItem Text="All Types" Value="All" />
                    <asp:ListItem Text="Nitrogen" Value="Nitrogen" />
                    <asp:ListItem Text="Phosphorus" Value="Phosphorus" />
                    <asp:ListItem Text="Potassium" Value="Potassium" />
                    <asp:ListItem Text="Complex" Value="Complex" />
                    <asp:ListItem Text="Organic" Value="Organic" />
                </asp:DropDownList>
                <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="filter-btn" OnClick="btnSearch_Click" CausesValidation="false" style="background:#134e2a; color:#fff; border-color:#134e2a;" />
            </div>

            <!-- Fertilizer Grid Section -->
            <div class="fertilizer-grid">
                <asp:Repeater ID="rptFertilizers" runat="server">
                    <ItemTemplate>
                        <div class="fertilizer-card">
                            <div class="card-image-wrapper">
                                <img src='<%# GetFertilizerImage(Eval("Name"), Eval("ImageUrl")) %>' alt='<%# Server.HtmlEncode(Convert.ToString(Eval("Name"))) %>' />
                            </div>
                            <div class="card-body">
                                <div class="card-header-row">
                                    <h2 class="card-title"><%# Server.HtmlEncode(Convert.ToString(Eval("Name"))) %></h2>
                                    <div class="badge-list">
                                        <span class='badge <%# Convert.ToString(Eval("Type")) == "Organic" ? "green" : "" %>'><%# Server.HtmlEncode(Convert.ToString(Eval("Type"))) %></span>
                                    </div>
                                </div>
                                <p class="card-desc"><%# Server.HtmlEncode(Convert.ToString(Eval("Description"))) %></p>
                                <a href='<%# "FertilizerDetail.aspx?id=" + Eval("Id") %>' class="btn-view-details">View Details</a>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>

                <!-- CTA Card -->
                <div class="cta-card">
                    <div class="cta-icon">
                        <svg viewBox="0 0 24 24"><path d="M10 2v7.31L4.75 18.1A2 2 0 0 0 6.44 21h11.12a2 2 0 0 0 1.69-2.9L14 9.31V2"/><line x1="8.5" y1="2" x2="15.5" y2="2"/><path d="M8.5 14h7"/></svg>
                    </div>
                    <h2 class="cta-title">Need Soil Testing?</h2>
                    <p class="cta-desc">Get accurate fertilizer recommendations based on lab analysis.</p>
                    <a href="profile.aspx" class="btn-request-test">Request Test</a>
                </div>
            </div>
            <asp:Label ID="lblEmpty" runat="server" Text="No fertilizers found." Visible="false" style="display:block; text-align:center; padding:24px; color:#6b7280;" />
        </div>

        <!-- Fertilizer Detail Modal -->
        <div id="fertModal" style="display:none; position:fixed; inset:0; background:rgba(0,0,0,0.5); z-index:999; align-items:center; justify-content:center; padding:16px;">
            <div style="background:#fff; border-radius:14px; max-width:520px; width:100%; padding:24px; box-shadow:0 12px 30px rgba(0,0,0,0.2);">
                <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:14px;">
                    <h2 id="fmName" style="font-size:22px; color:#134e2a; font-weight:800;"></h2>
                    <button type="button" onclick="document.getElementById('fertModal').style.display='none'" style="background:#f3f4f6; border:none; border-radius:6px; padding:6px 12px; cursor:pointer; font-weight:700;">Close</button>
                </div>
                <p style="font-size:13px; color:#4b5563; margin-bottom:12px;"><strong>Type:</strong> <span id="fmType"></span> &nbsp;|&nbsp; <strong>Used For:</strong> <span id="fmUsedFor"></span> &nbsp;|&nbsp; <strong>Dose:</strong> <span id="fmDose"></span> kg/acre</p>
                <p id="fmDesc" style="font-size:14px; color:#1f2937; line-height:1.6;"></p>
            </div>
        </div>
        <script>
            function openFertModal(btn) {
                document.getElementById('fmName').textContent = btn.getAttribute('data-name') || '';
                document.getElementById('fmType').textContent = btn.getAttribute('data-type') || '-';
                document.getElementById('fmUsedFor').textContent = btn.getAttribute('data-usedfor') || '-';
                document.getElementById('fmDose').textContent = btn.getAttribute('data-dose') || '0';
                document.getElementById('fmDesc').textContent = btn.getAttribute('data-desc') || '';
                document.getElementById('fertModal').style.display = 'flex';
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