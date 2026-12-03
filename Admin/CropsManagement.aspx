<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CropsManagement.aspx.cs" Inherits="WebApplication2.Admin.CropsManagement" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Crops Management - AgriCare Admin</title>
    <style type="text/css">
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif; background-color: #fcfbf9; color: #111827; min-height: 100vh; }
        .dashboard-layout { display: flex; min-height: 100vh; }
        .sidebar { width: 240px; background-color: #ffffff; border-right: 1px solid #e5e7eb; padding: 24px 16px; display: flex; flex-direction: column; justify-content: space-between; flex-shrink: 0; position: sticky; top: 0; height: 100vh; overflow-y: auto; }
        .brand-logo { display: flex; align-items: center; gap: 8px; font-size: 22px; font-weight: 800; color: #134e2a; text-decoration: none; padding: 0 12px; margin-bottom: 24px; }
        .brand-logo svg { width: 24px; height: 24px; fill: none; stroke: #134e2a; stroke-width: 2.2; }
        .sidebar-menu { list-style: none; display: flex; flex-direction: column; gap: 4px; }
        .sidebar-menu a { display: flex; align-items: center; gap: 10px; padding: 9px 12px; border-radius: 8px; font-size: 13.5px; font-weight: 500; color: #374151; text-decoration: none; transition: all 0.2s; }
        .sidebar-menu a:hover { background-color: #f3f4f6; color: #111827; }
        .sidebar-menu a.active { background-color: #134e2a; color: #ffffff; font-weight: 600; }
        .sidebar-menu svg { width: 17px; height: 17px; fill: none; stroke: currentColor; stroke-width: 2; flex-shrink: 0; }
        .logout-link { display: flex; align-items: center; gap: 10px; padding: 10px 12px; font-size: 13.5px; font-weight: 500; color: #374151; text-decoration: none; border-radius: 8px; background: none; border: none; cursor: pointer; width: 100%; }
        .logout-link:hover { background-color: #fee2e2; color: #dc2626; }
        .logout-link svg { width: 17px; height: 17px; fill: none; stroke: currentColor; stroke-width: 2; }

        .main-content { flex: 1; padding: 32px 40px; overflow-y: auto; display: flex; flex-direction: column; }
        .page-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 24px; flex-wrap: wrap; gap: 12px; }
        .header-title { font-size: 26px; font-weight: 800; color: #111827; }
        .header-subtitle { font-size: 14px; color: #6b7280; margin-top: 4px; }

        .card-panel { background-color: #ffffff; border: 1px solid #e5e7eb; border-radius: 12px; padding: 22px; margin-bottom: 24px; box-shadow: 0 1px 2px rgba(0,0,0,0.03); }
        .panel-title { font-size: 16px; font-weight: 700; color: #111827; margin-bottom: 16px; }
        .form-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 16px; }
        .form-group { display: flex; flex-direction: column; gap: 6px; }
        .form-group.full { grid-column: 1 / -1; }
        .form-label { font-size: 12.5px; font-weight: 600; color: #374151; }
        .form-control { padding: 9px 12px; border: 1px solid #d1d5db; border-radius: 8px; font-size: 13.5px; font-family: inherit; outline: none; }
        .form-control:focus { border-color: #134e2a; }
        .btn-row { display: flex; gap: 10px; align-items: center; margin-top: 16px; }
        .btn-primary { background-color: #134e2a; color: #ffffff; border: none; padding: 9px 18px; border-radius: 8px; font-size: 13.5px; font-weight: 600; cursor: pointer; }
        .btn-primary:hover { background-color: #0e3b20; }
        .btn-secondary { background-color: #f3f4f6; color: #374151; border: 1px solid #d1d5db; padding: 9px 16px; border-radius: 8px; font-size: 13.5px; font-weight: 600; cursor: pointer; }
        .btn-sm { padding: 5px 11px; border-radius: 6px; font-size: 12px; font-weight: 600; cursor: pointer; border: none; }
        .btn-edit { background-color: #e0f2fe; color: #0369a1; }
        .btn-del { background-color: #fee2e2; color: #b91c1c; }

        .toolbar { display: flex; gap: 12px; margin-bottom: 16px; flex-wrap: wrap; align-items: center; }
        .search-input { flex: 1; min-width: 220px; padding: 9px 12px; border: 1px solid #d1d5db; border-radius: 8px; font-size: 13.5px; }
        .data-table { width: 100%; border-collapse: collapse; text-align: left; }
        .data-table th { background-color: #f9fafb; padding: 11px 14px; font-size: 12px; font-weight: 700; color: #4b5563; border-bottom: 1px solid #e5e7eb; }
        .data-table td { padding: 12px 14px; font-size: 13.5px; border-bottom: 1px solid #f3f4f6; vertical-align: top; }
        .msg-ok { background: #dcfce7; color: #166534; padding: 10px 14px; border-radius: 8px; font-size: 13px; font-weight: 600; margin-bottom: 16px; display: block; }
        .msg-err { background: #fee2e2; color: #991b1b; padding: 10px 14px; border-radius: 8px; font-size: 13px; font-weight: 600; margin-bottom: 16px; display: block; }
        .badge { display: inline-block; padding: 3px 9px; border-radius: 12px; font-size: 11.5px; font-weight: 600; background: #e8f5e9; color: #134e2a; }

        @media (max-width: 900px) { .form-grid { grid-template-columns: 1fr; } .dashboard-layout { flex-direction: column; } .sidebar { width: 100%; height: auto; position: static; } }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="dashboard-layout">
            <aside class="sidebar">
                <div>
                    <a href="AdminDashboard.aspx" class="brand-logo">
                        <svg viewBox="0 0 24 24"><path d="M12 22V12"/><path d="M12 12C12 7.5 8.5 4 4 4c0 4.5 3.5 8 8 8z"/><path d="M12 12c0-4.5 3.5-8 8-8 0 4.5-3.5 8-8 8z"/></svg>
                        AgriCare
                    </a>
                    <ul class="sidebar-menu">
                        <li><a href="AdminDashboard.aspx"><svg viewBox="0 0 24 24"><rect x="3" y="3" width="7" height="7"/><rect x="14" y="3" width="7" height="7"/><rect x="14" y="14" width="7" height="7"/><rect x="3" y="14" width="7" height="7"/></svg> Dashboard</a></li>
                        <li><a href="CropsManagement.aspx" class="active"><svg viewBox="0 0 24 24"><path d="M12 22V12"/><path d="M12 12C12 7.5 8.5 4 4 4c0 4.5 3.5 8 8 8z"/><path d="M12 12c0-4.5 3.5-8 8-8 0 4.5-3.5 8-8 8z"/></svg> Crops</a></li>
                        <li><a href="DiseasesManagement.aspx"><svg viewBox="0 0 24 24"><circle cx="12" cy="12" r="9"/><line x1="12" y1="8" x2="12" y2="12"/><line x1="12" y1="16" x2="12.01" y2="16"/></svg> Diseases</a></li>
                        <li><a href="FertilizersManagement.aspx"><svg viewBox="0 0 24 24"><path d="M10 2v7.31L4.75 18.1A2 2 0 0 0 6.44 21h11.12a2 2 0 0 0 1.69-2.9L14 9.31V2"/><line x1="8.5" y1="2" x2="15.5" y2="2"/></svg> Fertilizers</a></li>
                        <li><a href="SeasonsManagement.aspx"><svg viewBox="0 0 24 24"><circle cx="12" cy="12" r="5"/><line x1="12" y1="1" x2="12" y2="3"/><line x1="12" y1="21" x2="12" y2="23"/></svg> Seasons</a></li>
                        <li><a href="SoilsManagement.aspx"><svg viewBox="0 0 24 24"><path d="M2 20h20"/><path d="M5 16l4-8 4 5 3-4 3 7"/></svg> Soils</a></li>
                        <li><a href="FarmingTipsManagement.aspx"><svg viewBox="0 0 24 24"><path d="M9 18h6"/><path d="M10 22h4"/><path d="M15.09 14c.18-.98.65-1.74 1.41-2.5A4.65 4.65 0 0 0 18 8 6 6 0 0 0 6 8c0 1 .23 2.23 1.5 3.5A4.61 4.61 0 0 1 8.91 14"/></svg> Farming Tips</a></li>
                        <li><a href="GalleryManagement.aspx"><svg viewBox="0 0 24 24"><rect x="3" y="3" width="18" height="18" rx="2" ry="2"/><circle cx="8.5" cy="8.5" r="1.5"/><polyline points="21 15 16 10 5 21"/></svg> Gallery</a></li>
                        <li><a href="Contact.aspx"><svg viewBox="0 0 24 24"><path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"/><polyline points="22,6 12,13 2,6"/></svg> Requests &amp; Contact</a></li>
                    </ul>
                </div>
                <asp:LinkButton ID="btnLogout" runat="server" CssClass="logout-link" OnClick="btnLogout_Click" CausesValidation="false">
                    <svg viewBox="0 0 24 24"><path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/><polyline points="16 17 21 12 16 7"/><line x1="21" y1="12" x2="9" y2="12"/></svg>
                    Logout
                </asp:LinkButton>
            </aside>

            <main class="main-content">
                <div class="page-header">
                    <div>
                        <h1 class="header-title">Crops Management</h1>
                        <p class="header-subtitle">Add, update, and manage crops displayed on the farmer portal.</p>
                    </div>
                    <a href="../Pages/Crops.aspx" target="_blank" class="btn-secondary" style="text-decoration:none;">View Public Page &rarr;</a>
                </div>

                <asp:Label ID="lblMsg" runat="server" Visible="false" />

                <div class="card-panel">
                    <h2 class="panel-title"><asp:Literal ID="litFormTitle" runat="server" Text="Add New Crop" /></h2>
                    <asp:HiddenField ID="hfEditId" runat="server" />
                    <div class="form-grid">
                        <div class="form-group">
                            <label class="form-label">Crop Name *</label>
                            <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="e.g. Cotton" />
                        </div>
                        <div class="form-group">
                            <label class="form-label">Season</label>
                            <asp:DropDownList ID="ddlSeason" runat="server" CssClass="form-control">
                                <asp:ListItem Text="Kharif" Value="Kharif" />
                                <asp:ListItem Text="Rabi" Value="Rabi" />
                                <asp:ListItem Text="Zaid" Value="Zaid" />
                                <asp:ListItem Text="All Seasons" Value="All" />
                            </asp:DropDownList>
                        </div>
                        <div class="form-group">
                            <label class="form-label">Soil Type</label>
                            <asp:TextBox ID="txtSoil" runat="server" CssClass="form-control" placeholder="e.g. Black soil" />
                        </div>
                        <div class="form-group">
                            <label class="form-label">Water Requirement</label>
                            <asp:DropDownList ID="ddlWater" runat="server" CssClass="form-control">
                                <asp:ListItem Text="Low" Value="Low" />
                                <asp:ListItem Text="Low to moderate" Value="Low to moderate" />
                                <asp:ListItem Text="Moderate" Value="Moderate" Selected="True" />
                                <asp:ListItem Text="High" Value="High" />
                            </asp:DropDownList>
                        </div>
                        <div class="form-group">
                            <label class="form-label">Duration</label>
                            <asp:TextBox ID="txtDuration" runat="server" CssClass="form-control" placeholder="e.g. 120-150 days" />
                        </div>
                        <div class="form-group">
                            <label class="form-label">Image URL (optional)</label>
                            <asp:TextBox ID="txtImageUrl" runat="server" CssClass="form-control" placeholder="https://..." />
                        </div>
                        <div class="form-group full">
                            <label class="form-label">Description</label>
                            <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" Rows="2" CssClass="form-control" placeholder="Short description of the crop..." />
                        </div>
                        <div class="form-group full">
                            <label class="form-label">Farming Tips</label>
                            <asp:TextBox ID="txtTips" runat="server" TextMode="MultiLine" Rows="2" CssClass="form-control" placeholder="Best practices and cultivation tips..." />
                        </div>
                    </div>
                    <div class="btn-row">
                        <asp:Button ID="btnSave" runat="server" Text="Save Crop" CssClass="btn-primary" OnClick="btnSave_Click" />
                        <asp:Button ID="btnCancel" runat="server" Text="Cancel Edit" CssClass="btn-secondary" OnClick="btnCancel_Click" Visible="false" CausesValidation="false" />
                    </div>
                </div>

                <div class="card-panel">
                    <div class="toolbar">
                        <asp:TextBox ID="txtSearch" runat="server" CssClass="search-input" placeholder="Search crops by name, season, or soil..." />
                        <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn-primary" OnClick="btnSearch_Click" CausesValidation="false" />
                        <asp:Button ID="btnReset" runat="server" Text="Show All" CssClass="btn-secondary" OnClick="btnReset_Click" CausesValidation="false" />
                    </div>

                    <asp:GridView ID="gvCrops" runat="server" AutoGenerateColumns="false" CssClass="data-table" GridLines="None" OnRowCommand="gvCrops_RowCommand" EmptyDataText="No crops found.">
                        <Columns>
                            <asp:BoundField DataField="Name" HeaderText="Crop" />
                            <asp:TemplateField HeaderText="Season">
                                <ItemTemplate><span class="badge"><%# Server.HtmlEncode(Convert.ToString(Eval("Season"))) %></span></ItemTemplate>
                            </asp:TemplateField>
                            <asp:BoundField DataField="Soil" HeaderText="Soil" />
                            <asp:BoundField DataField="Water" HeaderText="Water" />
                            <asp:BoundField DataField="Duration" HeaderText="Duration" />
                            <asp:BoundField DataField="Description" HeaderText="Description" />
                            <asp:TemplateField HeaderText="Actions">
                                <ItemTemplate>
                                    <div style="display:flex; gap:6px;">
                                        <asp:Button ID="btnEditRow" runat="server" Text="Edit" CssClass="btn-sm btn-edit" CommandName="EditRow" CommandArgument='<%# Eval("Id") %>' CausesValidation="false" />
                                        <asp:Button ID="btnDelRow" runat="server" Text="Delete" CssClass="btn-sm btn-del" CommandName="DeleteRow" CommandArgument='<%# Eval("Id") %>' OnClientClick="return confirm('Delete this crop?');" CausesValidation="false" />
                                    </div>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
            </main>
        </div>
    </form>
</body>
</html>
