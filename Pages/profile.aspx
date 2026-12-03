<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="profile.aspx.cs" Inherits="WebApplication2.Pages.UserProfile" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>User Profile - AgriCare</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body {
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
            background-color: #f6f3eb;
            color: #333333;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        /* Top Navigation Bar */
        .navbar {
            background: #ffffff;
            padding: 16px 48px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid #e5e5e5;
            width: 100%;
        }

        .brand-logo {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 24px;
            font-weight: 800;
            color: #0c5228;
            text-decoration: none;
        }

        .brand-logo svg { width: 26px; height: 26px; fill: #0c5228; }

        .nav-links {
            display: flex;
            gap: 22px;
            list-style: none;
            align-items: center;
            flex-wrap: wrap;
        }

        .nav-links a {
            text-decoration: none;
            color: #6b7280;
            font-size: 13.5px;
            font-weight: 600;
            transition: color 0.2s;
        }

        .nav-links a:hover { color: #0c5228; }

        .nav-profile-btn {
            background: #edf6ef;
            color: #0c5228 !important;
            padding: 6px 14px;
            border-radius: 20px;
            border: 1px solid #d1e7d6;
            font-weight: 700 !important;
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .nav-profile-btn:hover { background: #0c5228; color: #ffffff !important; }
        .nav-profile-btn svg { width: 15px; height: 15px; fill: currentColor; }

        /* Main Container Layout */
        .page-wrapper {
            max-width: 1120px;
            width: 100%;
            margin: 32px auto;
            padding: 0 24px;
            flex: 1;
            display: flex;
            flex-direction: column;
            gap: 28px;
        }

        .main-content {
            display: flex;
            gap: 28px;
            align-items: stretch;
        }

        /* Left Side Profile Card */
        .left-card {
            width: 320px;
            flex-shrink: 0;
            background: #ffffff;
            border-radius: 12px;
            padding: 28px 20px;
            text-align: center;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.03);
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        .avatar-container {
            position: relative;
            width: 110px;
            height: 110px;
            margin-bottom: 16px;
        }

        .avatar-img {
            width: 100%;
            height: 100%;
            border-radius: 50%;
            object-fit: cover;
        }

        .edit-badge {
            position: absolute;
            bottom: 4px;
            right: 4px;
            background: #0c5228;
            width: 26px;
            height: 26px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            border: 2px solid #ffffff;
        }

        .edit-badge svg { width: 13px; height: 13px; fill: #ffffff; }

        .profile-name { font-size: 20px; font-weight: 800; color: #111827; margin-bottom: 4px; }
        .profile-title { font-size: 12.5px; color: #6b7280; margin-bottom: 24px; }

        .info-pill {
            width: 100%;
            background: #f3f4f6;
            border-radius: 8px;
            padding: 12px 14px;
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 12px;
            font-size: 12.5px;
            color: #374151;
            word-break: break-all;
        }

        .info-pill svg {
            width: 16px;
            height: 16px;
            stroke: #0c5228;
            fill: none;
            stroke-width: 2;
            flex-shrink: 0;
        }

        /* Right Side Farming Details Card */
        .right-card {
            flex: 1;
            background: #ffffff;
            border-radius: 12px;
            padding: 28px 32px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.03);
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .card-header-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 22px;
        }

        .card-title { font-size: 17px; font-weight: 700; color: #111827; }
        .tractor-icon svg { width: 22px; height: 22px; fill: #0c5228; }

        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 18px;
            margin-bottom: 22px;
        }

        .form-group { display: flex; flex-direction: column; }
        .form-label { font-size: 11.5px; font-weight: 600; color: #6b7280; margin-bottom: 6px; }

        .form-input {
            width: 100%;
            padding: 9px 12px;
            border: 1px solid #d1d5db;
            border-radius: 6px;
            font-size: 13.5px;
            color: #111827;
            outline: none;
            transition: all 0.2s ease;
            background: #ffffff;
        }

        .form-disabled {
            background: #f9fafb;
            border-color: #e5e7eb;
            color: #4b5563;
            cursor: not-allowed;
        }

        .editable-active {
            background: #ffffff;
            border-color: #0c5228;
            box-shadow: 0 0 0 2px rgba(12, 82, 40, 0.15);
        }

        .divider { height: 1px; background-color: #e5e7eb; margin-bottom: 18px; }

        .action-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 12px;
            flex-wrap: wrap;
        }

        .button-group { display: flex; gap: 12px; }

        .btn-edit {
            background: #ffffff;
            color: #0c5228;
            border: 1px solid #0c5228;
            padding: 9px 20px;
            border-radius: 6px;
            font-size: 12.5px;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.2s;
        }

        .btn-edit:hover { background: #edf6ef; }

        .btn-save {
            background: #0c5228;
            color: #ffffff;
            border: none;
            padding: 9px 22px;
            border-radius: 6px;
            font-size: 12.5px;
            font-weight: 700;
            cursor: pointer;
            transition: background 0.2s;
        }

        .btn-save:hover { background: #083c1d; }
        .btn-save:disabled { background: #9ca3af; cursor: not-allowed; }

        .status-msg { font-size: 12.5px; font-weight: 600; }
        .status-success { color: #16a34a; }
        .status-info { color: #2563eb; }

        /* Stats & Request Section */
        .stats-row {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
        }

        .stat-card {
            background: #ffffff;
            border-radius: 12px;
            padding: 20px 24px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.03);
        }

        .stat-label { font-size: 12.5px; font-weight: 600; color: #6b7280; margin-bottom: 8px; }
        .stat-value { font-size: 28px; font-weight: 800; color: #0c5228; }

        .requests-grid {
            display: grid;
            grid-template-columns: 1fr 1.4fr;
            gap: 28px;
        }

        .req-card {
            background: #ffffff;
            border-radius: 12px;
            padding: 24px 28px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.03);
        }

        .req-table {
            width: 100%;
            border-collapse: collapse;
            font-size: 13px;
            margin-top: 12px;
        }

        .req-table th {
            background: #edf6ef;
            color: #0c5228;
            padding: 10px 12px;
            text-align: left;
            font-weight: 700;
        }

        .req-table td {
            padding: 10px 12px;
            border-bottom: 1px solid #e5e7eb;
            color: #374151;
        }

        /* Footer */
        .footer {
            background: #eef0eb;
            padding: 22px 48px;
            margin-top: auto;
            border-top: 1px solid #e2e5de;
            width: 100%;
        }

        .footer-inner {
            max-width: 1120px;
            margin: 0 auto;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 16px;
        }

        .footer-brand {
            font-size: 14px;
            font-weight: 700;
            color: #0c5228;
        }

        .footer-links {
            display: flex;
            gap: 20px;
            flex-wrap: wrap;
        }

        .footer-links a {
            text-decoration: none;
            color: #4b5563;
            font-size: 13px;
            font-weight: 600;
        }

        .footer-links a:hover { color: #0c5228; }

        @media (max-width: 900px) {
            .main-content, .requests-grid { flex-direction: column; grid-template-columns: 1fr; }
            .left-card { width: 100%; }
            .stats-row { grid-template-columns: 1fr; }
            .navbar, .footer { padding: 16px 20px; }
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

        <!-- Main Body Content -->
        <div class="page-wrapper">
            <div class="main-content">
                <!-- Left Side Card -->
                <div class="left-card">
                    <div class="avatar-container">
                        <img src="https://images.unsplash.com/photo-1595273670150-bd0c3c392e46?w=300&auto=format&fit=crop&q=80" alt="Farmer Profile" class="avatar-img" />
                        <div class="edit-badge">
                            <svg viewBox="0 0 24 24"><path d="M3 17.25V21h3.75L17.81 9.94l-3.75-3.75L3 17.25zM20.71 7.04c.39-.39.39-1.02 0-1.41l-2.34-2.34c-.39-.39-1.02-.39-1.41 0l-1.83 1.83 3.75 3.75 1.83-1.83z"></path></svg>
                        </div>
                    </div>

                    <div class="profile-name">
                        <asp:Label ID="lblName" runat="server" Text=""></asp:Label>
                    </div>
                    <div class="profile-title"><asp:Label ID="lblRole" runat="server" Text="Farmer"></asp:Label></div>

                    <div class="info-pill">
                        <svg viewBox="0 0 24 24"><path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"></path><polyline points="22,6 12,13 2,6"></polyline></svg>
                        <asp:Label ID="lblEmail" runat="server" Text=""></asp:Label>
                    </div>

                    <div class="info-pill">
                        <svg viewBox="0 0 24 24"><path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6 19.79 19.79 0 0 1-3.07-8.67A2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72 12.84 12.84 0 0 0 .7 2.81 2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.27a2 2 0 0 1 2.11-.45 12.84 12.84 0 0 0 2.81.7A2 2 0 0 1 22 16.92z"></path></svg>
                        <asp:Label ID="lblMobile" runat="server" Text=""></asp:Label>
                    </div>
                </div>

                <!-- Right Side Farming Information Card -->
                <div class="right-card">
                    <div>
                        <div class="card-header-row">
                            <div class="card-title">Farming Information</div>
                            <div class="tractor-icon">
                                <svg viewBox="0 0 24 24"><path d="M19 12c-1.66 0-3 1.34-3 3s1.34 3 3 3 3-1.34 3-3-1.34-3-3-3zm0 4c-.55 0-1-.45-1-1s.45-1 1-1 1 .45 1 1-.45 1-1 1zm-14-4c-1.66 0-3 1.34-3 3s1.34 3 3 3 3-1.34 3-3-1.34-3-3-3zm0 4c-.55 0-1-.45-1-1s.45-1 1-1 1 .45 1 1-.45 1-1 1zm10-7h-3V5H5v4h3v2H3v2h2.2c.4 1.2 1.5 2 2.8 2s2.4-.8 2.8-2h3.4c.4 1.2 1.5 2 2.8 2s2.4-.8 2.8-2H21v-3l-3-2h-3zm-5-2h3v2h-3V7z"></path></svg>
                            </div>
                        </div>

                        <div class="form-grid">
                            <div class="form-group">
                                <label class="form-label">Village</label>
                                <asp:TextBox ID="txtVillage" runat="server" CssClass="form-input form-disabled" Placeholder="Enter village"></asp:TextBox>
                            </div>

                            <div class="form-group">
                                <label class="form-label">District</label>
                                <asp:TextBox ID="txtDistrict" runat="server" CssClass="form-input form-disabled" Placeholder="Enter district"></asp:TextBox>
                            </div>

                            <div class="form-group">
                                <label class="form-label">State</label>
                                <asp:TextBox ID="txtState" runat="server" CssClass="form-input form-disabled" Placeholder="Enter state"></asp:TextBox>
                            </div>

                            <div class="form-group">
                                <label class="form-label">Land Area (Acres)</label>
                                <asp:TextBox ID="txtLandArea" runat="server" CssClass="form-input form-disabled" Placeholder="e.g. 5"></asp:TextBox>
                            </div>
                        </div>
                    </div>

                    <div>
                        <div class="divider"></div>
                        <div class="action-row">
                            <asp:Label ID="lblStatusMsg" runat="server" CssClass="status-msg"></asp:Label>
                            <div class="button-group">
                                <asp:Button ID="btnEdit" runat="server" CssClass="btn-edit" Text="Edit Profile" OnClick="btnEdit_Click" CausesValidation="false" />
                                <asp:Button ID="btnSave" runat="server" CssClass="btn-save" Text="Save Changes" OnClick="btnSave_Click" Enabled="false" CausesValidation="false" />
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- User Activity Summary (starts at 0 for new users) -->
            <div class="stats-row">
                <div class="stat-card">
                    <div class="stat-label">Total Requests</div>
                    <div class="stat-value"><asp:Label ID="lblTotalReq" runat="server" Text="0"></asp:Label></div>
                </div>
                <div class="stat-card">
                    <div class="stat-label">Pending Requests</div>
                    <div class="stat-value"><asp:Label ID="lblPendingReq" runat="server" Text="0"></asp:Label></div>
                </div>
                <div class="stat-card">
                    <div class="stat-label">Completed / Approved</div>
                    <div class="stat-value"><asp:Label ID="lblCompletedReq" runat="server" Text="0"></asp:Label></div>
                </div>
            </div>

            <!-- Submit Request & Request History -->
            <div class="requests-grid">
                <div class="req-card">
                    <div class="card-title" style="margin-bottom: 16px;">Submit Farming Request</div>
                    <div class="form-group" style="margin-bottom: 12px;">
                        <label class="form-label">Request Type</label>
                        <asp:DropDownList ID="ddlReqType" runat="server" CssClass="form-input">
                            <asp:ListItem Text="Soil Testing Pickup" Value="Soil Testing Pickup" />
                            <asp:ListItem Text="Crop Advisory" Value="Crop Advisory" />
                            <asp:ListItem Text="Fertilizer Guidance" Value="Fertilizer Guidance" />
                            <asp:ListItem Text="Disease Help" Value="Disease Help" />
                        </asp:DropDownList>
                    </div>
                    <div class="form-group" style="margin-bottom: 12px;">
                        <label class="form-label">Subject</label>
                        <asp:TextBox ID="txtReqSubject" runat="server" CssClass="form-input" Placeholder="Enter short subject"></asp:TextBox>
                    </div>
                    <div class="form-group" style="margin-bottom: 14px;">
                        <label class="form-label">Message / Details</label>
                        <asp:TextBox ID="txtReqMessage" runat="server" CssClass="form-input" TextMode="MultiLine" Rows="3" Placeholder="Describe your request..."></asp:TextBox>
                    </div>
                    <div class="action-row">
                        <asp:Label ID="lblReqMsg" runat="server" CssClass="status-msg"></asp:Label>
                        <asp:Button ID="btnSubmitRequest" runat="server" CssClass="btn-save" Text="Submit Request" OnClick="btnSubmitRequest_Click" CausesValidation="false" />
                    </div>
                </div>

                <div class="req-card">
                    <div class="card-title" style="margin-bottom: 8px;">My Submitted Requests</div>
                    <asp:GridView ID="gvMyRequests" runat="server" AutoGenerateColumns="false" CssClass="req-table" GridLines="None" EmptyDataText="No requests submitted yet.">
                        <Columns>
                            <asp:BoundField DataField="RequestType" HeaderText="Type" />
                            <asp:BoundField DataField="Subject" HeaderText="Subject" />
                            <asp:BoundField DataField="Status" HeaderText="Status" />
                            <asp:BoundField DataField="AdminReply" HeaderText="Admin Reply" NullDisplayText="-" />
                        </Columns>
                    </asp:GridView>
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
