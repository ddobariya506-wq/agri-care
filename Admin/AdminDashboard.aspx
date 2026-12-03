<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminDashboard.aspx.cs" Inherits="WebApplication2.Pages.AdminDashboard" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Admin Dashboard - AgriCare</title>
    <style type="text/css">
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { 
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif; 
            background-color: #fcfbf9; 
            color: #111827; 
            min-height: 100vh;
        }

        .dashboard-layout {
            display: flex;
            min-height: 100vh;
        }

        /* Sidebar Styling */
        .sidebar {
            width: 240px;
            background-color: #ffffff;
            border-right: 1px solid #e5e7eb;
            padding: 24px 16px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            flex-shrink: 0;
            position: sticky;
            top: 0;
            height: 100vh;
        }

        .brand-logo {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 22px;
            font-weight: 800;
            color: #134e2a;
            text-decoration: none;
            padding: 0 12px;
            margin-bottom: 32px;
        }

        .brand-logo svg {
            width: 24px;
            height: 24px;
            fill: none;
            stroke: #134e2a;
            stroke-width: 2.2;
        }

        .sidebar-menu {
            list-style: none;
            display: flex;
            flex-direction: column;
            gap: 6px;
        }

        .sidebar-menu a {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 10px 14px;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 500;
            color: #374151;
            text-decoration: none;
            transition: all 0.2s;
        }

        .sidebar-menu a:hover {
            background-color: #f3f4f6;
            color: #111827;
        }

        .sidebar-menu a.active {
            background-color: #134e2a;
            color: #ffffff;
            font-weight: 600;
        }

        .sidebar-menu svg {
            width: 18px;
            height: 18px;
            fill: none;
            stroke: currentColor;
            stroke-width: 2;
        }

        .logout-link {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 10px 14px;
            font-size: 14px;
            font-weight: 500;
            color: #374151;
            text-decoration: none;
            border-radius: 8px;
            background: none;
            border: none;
            cursor: pointer;
            width: 100%;
            transition: background-color 0.2s;
        }

        .logout-link:hover {
            background-color: #fee2e2;
            color: #dc2626;
        }

        .logout-link svg {
            width: 18px;
            height: 18px;
            fill: none;
            stroke: currentColor;
            stroke-width: 2;
        }

        /* Main Content Container */
        .main-content {
            flex: 1;
            padding: 32px 40px;
            overflow-y: auto;
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }

        .admin-footer {
            margin-top: auto;
            padding-top: 24px;
            border-top: 1px solid #e5e7eb;
            display: flex;
            justify-content: space-between;
            align-items: center;
            font-size: 13px;
            color: #6b7280;
            flex-wrap: wrap;
            gap: 12px;
        }

        .admin-footer a {
            color: #134e2a;
            text-decoration: none;
            font-weight: 600;
            margin-left: 16px;
        }

        .btn-sm {
            background-color: #134e2a;
            color: #ffffff;
            border: none;
            padding: 5px 10px;
            border-radius: 6px;
            font-size: 12px;
            font-weight: 600;
            cursor: pointer;
        }

        /* Top Header Area */
        .dashboard-header {
            display: flex;
            align-items: flex-start;
            justify-content: space-between;
            margin-bottom: 28px;
        }

        .header-title {
            font-size: 22px;
            font-weight: 700;
            color: #111827;
            margin-bottom: 4px;
        }

        .header-subtitle {
            font-size: 13.5px;
            color: #6b7280;
        }

        .btn-export {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 8px 16px;
            background-color: #ffffff;
            border: 1px solid #d1d5db;
            border-radius: 8px;
            font-size: 13.5px;
            font-weight: 500;
            color: #374151;
            cursor: pointer;
            box-shadow: 0 1px 2px rgba(0,0,0,0.05);
            transition: all 0.2s;
        }

        .btn-export:hover {
            border-color: #9ca3af;
            background-color: #f9fafb;
        }

        .btn-export svg {
            width: 16px;
            height: 16px;
            fill: none;
            stroke: currentColor;
            stroke-width: 2;
        }

        /* Metrics Cards Grid */
        .metrics-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 18px;
            margin-bottom: 28px;
        }

        .metric-card {
            background-color: #ffffff;
            border-radius: 12px;
            border: 1px solid #e5e7eb;
            padding: 20px;
            position: relative;
            box-shadow: 0 1px 3px rgba(0,0,0,0.02);
        }

        .metric-title {
            font-size: 13.5px;
            font-weight: 500;
            color: #374151;
            margin-bottom: 12px;
        }

        .metric-icon {
            position: absolute;
            top: 20px;
            right: 20px;
            color: #4b5563;
        }

        .metric-icon svg {
            width: 18px;
            height: 18px;
            fill: none;
            stroke: currentColor;
            stroke-width: 2;
        }

        .metric-value {
            font-size: 24px;
            font-weight: 700;
            color: #111827;
            margin-bottom: 6px;
        }

        .metric-meta {
            font-size: 12.5px;
            color: #6b7280;
            display: flex;
            align-items: center;
            gap: 4px;
        }

        .metric-meta.warning {
            color: #374151;
        }

        /* Middle Two Column Layout */
        .content-columns {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 24px;
            margin-bottom: 28px;
        }

        .card-panel {
            background-color: #ffffff;
            border-radius: 12px;
            border: 1px solid #e5e7eb;
            padding: 20px;
            box-shadow: 0 1px 3px rgba(0,0,0,0.02);
        }

        .panel-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 16px;
        }

        .panel-title {
            font-size: 15px;
            font-weight: 700;
            color: #111827;
        }

        .panel-link {
            font-size: 13px;
            font-weight: 600;
            color: #111827;
            text-decoration: none;
            display: flex;
            align-items: center;
            gap: 4px;
        }

        .panel-link:hover {
            color: #134e2a;
        }

        /* Table Styling */
        .data-table-wrapper {
            overflow-x: auto;
        }

        .data-table {
            width: 100%;
            border-collapse: collapse;
            text-align: left;
            font-size: 13px;
        }

        .data-table th {
            background-color: #edf5ef;
            color: #1f2937;
            font-weight: 600;
            padding: 10px 14px;
        }

        .data-table th:first-child {
            border-top-left-radius: 6px;
            border-bottom-left-radius: 6px;
        }

        .data-table th:last-child {
            border-top-right-radius: 6px;
            border-bottom-right-radius: 6px;
        }

        .data-table td {
            padding: 14px;
            color: #374151;
            border-bottom: 1px solid #f3f4f6;
        }

        .data-table tr:last-child td {
            border-bottom: none;
        }

        .action-btns {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .action-icon {
            color: #111827;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
        }

        .action-icon svg {
            width: 15px;
            height: 15px;
            fill: none;
            stroke: currentColor;
            stroke-width: 2;
        }

        /* Avatar Circle for Feedback */
        .user-avatar-cell {
            display: flex;
            align-items: center;
            gap: 12px;
            font-weight: 600;
            color: #111827;
        }

        .avatar-circle {
            width: 28px;
            height: 28px;
            border-radius: 6px;
            background-color: #f3f4f6;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 12px;
            font-weight: 700;
            color: #111827;
        }

        .star-rating {
            color: #111827;
            letter-spacing: 2px;
        }

        @media (max-width: 1024px) {
            .metrics-grid { grid-template-columns: repeat(2, 1fr); }
            .content-columns { grid-template-columns: 1fr; }
        }

        @media (max-width: 768px) {
            .dashboard-layout { flex-direction: column; }
            .sidebar { width: 100%; height: auto; position: static; border-right: none; border-bottom: 1px solid #e5e7eb; }
            .metrics-grid { grid-template-columns: 1fr; }
            .main-content { padding: 20px; }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="dashboard-layout">
            <!-- Sidebar Navigation -->
            <aside class="sidebar">
                <div>
                    <a href="AdminDashboard.aspx" class="brand-logo">
                        <svg viewBox="0 0 24 24"><path d="M12 22V12"/><path d="M12 12C12 7.5 8.5 4 4 4c0 4.5 3.5 8 8 8z"/><path d="M12 12c0-4.5 3.5-8 8-8 0 4.5-3.5 8-8 8z"/></svg>
                        AgriCare
                    </a>
                    <ul class="sidebar-menu">
                        <li>
                            <a href="AdminDashboard.aspx" class="active">
                                <svg viewBox="0 0 24 24"><rect x="3" y="3" width="7" height="7"/><rect x="14" y="3" width="7" height="7"/><rect x="14" y="14" width="7" height="7"/><rect x="3" y="14" width="7" height="7"/></svg>
                                Admin Dashboard
                            </a>
                        </li>
                        <li>
                            <a href="CropsManagement.aspx">
                                <svg viewBox="0 0 24 24"><path d="M12 22V12"/><path d="M12 12C12 7.5 8.5 4 4 4c0 4.5 3.5 8 8 8z"/><path d="M12 12c0-4.5 3.5-8 8-8 0 4.5-3.5 8-8 8z"/></svg>
                                Crops
                            </a>
                        </li>
                        <li>
                            <a href="DiseasesManagement.aspx">
                                <svg viewBox="0 0 24 24"><circle cx="12" cy="12" r="9"/><line x1="12" y1="8" x2="12" y2="12"/><line x1="12" y1="16" x2="12.01" y2="16"/></svg>
                                Diseases
                            </a>
                        </li>
                        <li>
                            <a href="FertilizersManagement.aspx">
                                <svg viewBox="0 0 24 24"><path d="M10 2v7.31L4.75 18.1A2 2 0 0 0 6.44 21h11.12a2 2 0 0 0 1.69-2.9L14 9.31V2"/><line x1="8.5" y1="2" x2="15.5" y2="2"/></svg>
                                Fertilizers
                            </a>
                        </li>
                        <li>
                            <a href="SeasonsManagement.aspx">
                                <svg viewBox="0 0 24 24"><circle cx="12" cy="12" r="5"/><line x1="12" y1="1" x2="12" y2="3"/><line x1="12" y1="21" x2="12" y2="23"/></svg>
                                Seasons
                            </a>
                        </li>
                        <li>
                            <a href="SoilsManagement.aspx">
                                <svg viewBox="0 0 24 24"><path d="M2 20h20"/><path d="M5 16l4-8 4 5 3-4 3 7"/></svg>
                                Soils
                            </a>
                        </li>
                        <li>
                            <a href="FarmingTipsManagement.aspx">
                                <svg viewBox="0 0 24 24"><path d="M9 18h6"/><path d="M10 22h4"/><path d="M15.09 14c.18-.98.65-1.74 1.41-2.5A4.65 4.65 0 0 0 18 8 6 6 0 0 0 6 8c0 1 .23 2.23 1.5 3.5A4.61 4.61 0 0 1 8.91 14"/></svg>
                                Farming Tips
                            </a>
                        </li>
                        <li>
                            <a href="GalleryManagement.aspx">
                                <svg viewBox="0 0 24 24"><rect x="3" y="3" width="18" height="18" rx="2" ry="2"/><circle cx="8.5" cy="8.5" r="1.5"/><polyline points="21 15 16 10 5 21"/></svg>
                                Gallery
                            </a>
                        </li>
                        <li>
                            <a href="Contact.aspx">
                                <svg viewBox="0 0 24 24"><path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"/><polyline points="22,6 12,13 2,6"/></svg>
                                Requests &amp; Contact
                            </a>
                        </li>
                    </ul>
                </div>

                <!-- Direct Redirection LinkButton to Pages/Login.aspx -->
                <asp:LinkButton ID="btnLogout" runat="server" CssClass="logout-link" OnClick="btnLogout_Click">
                    <svg viewBox="0 0 24 24"><path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/><polyline points="16 17 21 12 16 7"/><line x1="21" y1="12" x2="9" y2="12"/></svg>
                    Logout
                </asp:LinkButton>
            </aside>

            <!-- Main Content Area -->
            <main class="main-content">
                <!-- Top Header -->
                <header class="dashboard-header">
                    <div>
                        <h1 class="header-title">Dashboard Overview</h1>
                        <p class="header-subtitle">System status and management metrics.</p>
                    </div>
                    <button type="button" class="btn-export">
                        <svg viewBox="0 0 24 24"><path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"/><polyline points="7 10 12 15 17 10"/><line x1="12" y1="15" x2="12" y2="3"/></svg>
                        Export Report
                    </button>
                </header>

                <!-- Metrics Grid -->
                <section class="metrics-grid">
                    <!-- Total Users -->
                    <div class="metric-card">
                        <div class="metric-title">Total Users</div>
                        <div class="metric-icon">
                            <svg viewBox="0 0 24 24"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg>
                        </div>
                        <div class="metric-value"><asp:Label ID="lblTotalUsers" runat="server" Text="0"></asp:Label></div>
                        <div class="metric-meta">Registered accounts</div>
                    </div>

                    <!-- Crop Database -->
                    <div class="metric-card">
                        <div class="metric-title">Crop Database</div>
                        <div class="metric-icon">
                            <svg viewBox="0 0 24 24"><path d="M12 2a10 10 0 0 1 10 10c0 5.523-4.477 10-10 10S2 17.523 2 12A10 10 0 0 1 12 2z"/><path d="M12 6v6l4 2"/></svg>
                        </div>
                        <div class="metric-value"><asp:Label ID="lblTotalCrops" runat="server" Text="0"></asp:Label></div>
                        <div class="metric-meta">Total registered crops</div>
                    </div>

                    <!-- Active Diseases -->
                    <div class="metric-card">
                        <div class="metric-title">Active Diseases</div>
                        <div class="metric-icon">
                            <svg viewBox="0 0 24 24"><circle cx="12" cy="12" r="3"/><path d="M19.4 15a1.65 1.65 0 0 0 .33 1.82l.06.06a2 2 0 0 1 0 2.83 2 2 0 0 1-2.83 0l-.06-.06a1.65 1.65 0 0 0-1.82-.33 1.65 1.65 0 0 0-1 1.51V21a2 2 0 0 1-2 2 2 2 0 0 1-2-2v-.09A1.65 1.65 0 0 0 9 19.4a1.65 1.65 0 0 0-1.82.33l-.06.06a2 2 0 0 1-2.83 0 2 2 0 0 1 0-2.83l.06-.06a1.65 1.65 0 0 0 .33-1.82 1.65 1.65 0 0 0-1.51-1H3a2 2 0 0 1-2-2 2 2 0 0 1 2-2h.09A1.65 1.65 0 0 0 4.6 9a1.65 1.65 0 0 0-.33-1.82l-.06-.06a2 2 0 0 1 0-2.83 2 2 0 0 1 2.83 0l.06.06a1.65 1.65 0 0 0 1.82.33H9a1.65 1.65 0 0 0 1-1.51V3a2 2 0 0 1 2-2 2 2 0 0 1 2 2v.09a1.65 1.65 0 0 0 1 1.51 1.65 1.65 0 0 0 1.82-.33l.06-.06a2 2 0 0 1 2.83 0 2 2 0 0 1 0 2.83l-.06.06a1.65 1.65 0 0 0-.33 1.82V9a1.65 1.65 0 0 0 1.51 1H21a2 2 0 0 1 2 2 2 2 0 0 1-2 2h-.09a1.65 1.65 0 0 0-1.51 1z"/></svg>
                        </div>
                        <div class="metric-value"><asp:Label ID="lblTotalDiseases" runat="server" Text="0"></asp:Label></div>
                        <div class="metric-meta warning">Tracked crop diseases</div>
                    </div>

                    <!-- Pending Requests -->
                    <div class="metric-card">
                        <div class="metric-title">Pending Requests</div>
                        <div class="metric-icon">
                            <svg viewBox="0 0 24 24"><path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"/></svg>
                        </div>
                        <div class="metric-value"><asp:Label ID="lblPendingRequests" runat="server" Text="0"></asp:Label></div>
                        <div class="metric-meta">Awaiting admin review</div>
                    </div>
                </section>

                <!-- Two Columns Layout -->
                <section class="content-columns">
                    <!-- User Management Panel -->
                    <div class="card-panel">
                        <div class="panel-header">
                            <h2 class="panel-title">User Management</h2>
                        </div>
                        <div class="data-table-wrapper">
                            <asp:GridView ID="gvUsers" runat="server" AutoGenerateColumns="false" CssClass="data-table" GridLines="None" EmptyDataText="No registered users yet.">
                                <Columns>
                                    <asp:BoundField DataField="FullName" HeaderText="Name" />
                                    <asp:BoundField DataField="Role" HeaderText="Role" />
                                    <asp:BoundField DataField="Village" HeaderText="Location" />
                                    <asp:BoundField DataField="Status" HeaderText="Status" />
                                </Columns>
                            </asp:GridView>
                        </div>
                    </div>

                    <!-- Crop Database Panel -->
                    <div class="card-panel">
                        <div class="panel-header">
                            <h2 class="panel-title">Crop Database</h2>
                        </div>
                        <div class="data-table-wrapper">
                            <asp:GridView ID="gvCrops" runat="server" AutoGenerateColumns="false" CssClass="data-table" GridLines="None" EmptyDataText="No crops found.">
                                <Columns>
                                    <asp:BoundField DataField="Name" HeaderText="Crop Name" />
                                    <asp:BoundField DataField="Season" HeaderText="Season" />
                                    <asp:BoundField DataField="Soil" HeaderText="Soil Type" />
                                    <asp:BoundField DataField="Water" HeaderText="Water Need" />
                                </Columns>
                            </asp:GridView>
                        </div>
                    </div>
                </section>

                <!-- Farmer Requests Full Width Panel -->
                <section class="card-panel" style="margin-bottom: 24px;">
                    <div class="panel-header">
                        <h2 class="panel-title">Farmer Requests &amp; Pickups</h2>
                        <a href="Contact.aspx" class="panel-link">Manage Inquiries &rarr;</a>
                    </div>
                    <div class="data-table-wrapper">
                        <asp:GridView ID="gvRequests" runat="server" AutoGenerateColumns="false" CssClass="data-table" GridLines="None" OnRowCommand="gvRequests_RowCommand" EmptyDataText="No farmer requests submitted yet.">
                            <Columns>
                                <asp:BoundField DataField="UserName" HeaderText="Farmer" />
                                <asp:BoundField DataField="RequestType" HeaderText="Type" />
                                <asp:BoundField DataField="Subject" HeaderText="Subject" />
                                <asp:BoundField DataField="Message" HeaderText="Details" />
                                <asp:BoundField DataField="Status" HeaderText="Status" />
                                <asp:TemplateField HeaderText="Admin Message &amp; Action">
                                    <ItemTemplate>
                                        <div style="display:flex; flex-direction:column; gap:6px; min-width:220px;">
                                            <asp:TextBox ID="txtAdminMsg" runat="server" Text='<%# Eval("AdminReply") %>' placeholder="Write reply / message..." style="padding:5px 8px; border:1px solid #d1d5db; border-radius:6px; font-size:12px;" />
                                            <div style="display:flex; gap:6px;">
                                                <asp:Button ID="btnApprove" runat="server" Text="Approve" CssClass="btn-sm" CommandName="ApproveReq" CommandArgument='<%# Eval("Id") %>' CausesValidation="false" />
                                                <asp:Button ID="btnReject" runat="server" Text="Reject" CssClass="btn-sm" style="background-color:#dc2626;" CommandName="RejectReq" CommandArgument='<%# Eval("Id") %>' CausesValidation="false" />
                                            </div>
                                        </div>
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>
                    </div>
                </section>

                <!-- Admin Footer -->
                <footer class="admin-footer">
                    <span>&copy; 2025 AgriCare Admin Portal</span>
                    <div>
                        <a href="../Pages/Home.aspx">View Website</a>
                        <a href="FarmingTipsManagement.aspx">Farming Tips</a>
                        <a href="GalleryManagement.aspx">Gallery</a>
                        <a href="Contact.aspx">Contact</a>
                    </div>
                </footer>
            </main>
        </div>
    </form>
</body>
</html>