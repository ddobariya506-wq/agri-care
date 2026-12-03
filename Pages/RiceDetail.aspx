<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="RiceDetail.aspx.cs" Inherits="WebApplication2.Pages.RiceDetail" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Rice Details - AgriCare</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { 
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif; 
            background-color: #f3f1e9; 
            color: #1a1a1a; 
            min-height: 100vh;
        }

        /* App Layout Container */
        .app-container {
            display: flex;
            min-height: 100vh;
        }

        /* Sidebar Navigation */
        .sidebar {
            width: 220px;
            padding: 32px 24px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            background-color: #f3f1e9;
            flex-shrink: 0;
        }

        .sidebar-brand {
            font-size: 22px;
            font-weight: 800;
            color: #134e2a;
            margin-bottom: 36px;
            display: flex;
            align-items: center;
            gap: 8px;
            text-decoration: none;
        }

        .nav-menu {
            list-style: none;
            display: flex;
            flex-direction: column;
            gap: 6px;
        }

        .nav-link {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 10px 12px;
            font-size: 13px;
            font-weight: 500;
            color: #4a5568;
            text-decoration: none;
            border-radius: 8px;
            transition: all 0.2s;
        }

        .nav-link:hover {
            color: #134e2a;
        }

        .nav-link.active {
            background-color: #e2ebd8;
            color: #134e2a;
            font-weight: 600;
        }

        .nav-link svg {
            width: 17px;
            height: 17px;
            stroke: currentColor;
            fill: none;
            stroke-width: 2;
        }

        .sidebar-actions {
            margin-top: auto;
            display: flex;
            flex-direction: column;
            gap: 16px;
            padding-top: 24px;
        }

        .btn-support {
            background-color: #1e6038;
            color: #ffffff;
            border: none;
            padding: 12px;
            border-radius: 8px;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            text-align: center;
            text-decoration: none;
            display: block;
        }

        .btn-support:hover {
            background-color: #134e2a;
        }

        .logout-link {
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 13px;
            font-weight: 600;
            color: #4a5568;
            text-decoration: none;
            padding: 4px 12px;
        }

        /* Main Content Area */
        .main-content {
            flex: 1;
            padding: 32px 48px;
            max-width: 1120px;
        }

        /* Breadcrumb */
        .breadcrumb {
            font-size: 12px;
            font-weight: 600;
            color: #718096;
            margin-bottom: 12px;
        }

        /* Page Header */
        .header-section {
            margin-bottom: 28px;
        }

        .page-title {
            font-size: 34px;
            font-weight: 800;
            color: #1a202c;
            display: flex;
            align-items: baseline;
            gap: 10px;
        }

        .scientific-name {
            font-size: 18px;
            font-weight: 400;
            color: #718096;
            font-style: italic;
        }

        .page-description {
            font-size: 13.5px;
            color: #4a5568;
            margin-top: 8px;
            max-width: 760px;
            line-height: 1.5;
        }

        /* Hero Overview Section */
        .hero-section {
            display: grid;
            grid-template-columns: 1.6fr 1fr;
            gap: 20px;
            margin-bottom: 24px;
        }

        .hero-image-box {
            border-radius: 16px;
            overflow: hidden;
            height: 320px;
        }

        .hero-image-box img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        /* Specs Right Column */
        .specs-column {
            display: flex;
            flex-direction: column;
            gap: 12px;
        }

        .spec-card {
            background-color: #e8e5da;
            border-radius: 12px;
            padding: 16px 20px;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .spec-info {
            display: flex;
            flex-direction: column;
        }

        .spec-label {
            font-size: 10px;
            font-weight: 700;
            letter-spacing: 0.6px;
            color: #718096;
            text-transform: uppercase;
            margin-bottom: 4px;
        }

        .spec-value {
            font-size: 16px;
            font-weight: 700;
            color: #1a202c;
        }

        .spec-icon {
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .spec-icon svg {
            width: 22px;
            height: 22px;
            stroke: #2d5e3e;
            fill: none;
            stroke-width: 1.8;
        }

        .spec-grid-two {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 12px;
            background-color: #e8e5da;
            border-radius: 12px;
            padding: 16px 20px;
        }

        .spec-item {
            display: flex;
            flex-direction: column;
            align-items: center;
            text-align: center;
            gap: 4px;
        }

        .spec-item .spec-value {
            font-size: 13.5px;
        }

        .duration-card {
            background-color: #e8e5da;
            border-radius: 12px;
            padding: 16px 20px;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .duration-left {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 12px;
            font-weight: 600;
            color: #4a5568;
        }

        .duration-left svg {
            width: 18px;
            height: 18px;
            stroke: #4a5568;
            fill: none;
            stroke-width: 2;
        }

        /* Detail Cards Grid */
        .details-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 16px;
            margin-bottom: 16px;
        }

        .details-grid-bottom {
            display: grid;
            grid-template-columns: 1fr 1.5fr;
            gap: 16px;
            margin-bottom: 40px;
        }

        .detail-card {
            background-color: #e8e5da;
            border-radius: 14px;
            padding: 24px;
            display: flex;
            flex-direction: column;
        }

        .detail-card.white-card {
            background-color: #ffffff;
            box-shadow: 0 4px 16px rgba(0,0,0,0.03);
        }

        .card-header-icon {
            width: 36px;
            height: 36px;
            border-radius: 8px;
            background-color: #f3f1e9;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 16px;
        }

        .white-card .card-header-icon {
            background-color: #ebf8ff;
        }

        .card-header-icon svg {
            width: 20px;
            height: 20px;
            stroke: #4a5568;
            fill: none;
            stroke-width: 2;
        }

        .white-card .card-header-icon svg {
            stroke: #3182ce;
        }

        .card-title {
            font-size: 16px;
            font-weight: 700;
            color: #1a202c;
            margin-bottom: 12px;
        }

        .card-body-text {
            font-size: 12.5px;
            color: #4a5568;
            line-height: 1.6;
            flex: 1;
        }

        /* Badges / Tags */
        .tags-container {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
            margin-top: 20px;
        }

        .tag {
            font-size: 11px;
            font-weight: 600;
            padding: 6px 12px;
            border-radius: 16px;
            background-color: #f3f1e9;
            color: #4a5568;
        }

        .tag-warning {
            background-color: #fef3c7;
            color: #b45309;
            display: flex;
            align-items: center;
            gap: 4px;
        }

        /* Harvest Metrics Box */
        .harvest-container {
            display: flex;
            gap: 24px;
        }

        .harvest-content {
            flex: 1;
        }

        .harvest-metrics {
            width: 180px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            gap: 12px;
            padding-left: 20px;
            border-left: 1px solid #e2e8f0;
        }

        .metric-item {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 11.5px;
            font-weight: 600;
            color: #2d3748;
        }

        .dot-yellow {
            width: 8px;
            height: 8px;
            border-radius: 50%;
            background-color: #ed8936;
        }

        .dot-blue {
            width: 8px;
            height: 8px;
            border-radius: 50%;
            background-color: #3182ce;
        }

        /* Footer */
        .page-footer {
            padding-top: 24px;
            border-top: 1px solid #e2e0d4;
            font-size: 14px;
            font-weight: 700;
            color: #134e2a;
        }

        @media (max-width: 992px) {
            .hero-section { grid-template-columns: 1fr; }
            .details-grid { grid-template-columns: 1fr; }
            .details-grid-bottom { grid-template-columns: 1fr; }
            .harvest-container { flex-direction: column; }
            .harvest-metrics { width: 100%; border-left: none; border-top: 1px solid #e2e8f0; padding-left: 0; padding-top: 16px; }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="app-container">
            <!-- Sidebar Navigation -->
            <aside class="sidebar">
                <div>
                    <a href="#" class="sidebar-brand">AgriCare</a>
                    <ul class="nav-menu">
                        <li>
                            <a href="#" class="nav-link">
                                <!-- Sprout Icon -->
                                <svg viewBox="0 0 24 24"><path d="M12 22V12"/><path d="M12 12C12 7.5 8.5 4 4 4c0 4.5 3.5 8 8 8z"/><path d="M12 12c0-4.5 3.5-8 8-8 0 4.5-3.5 8-8 8z"/></svg>
                                Farming Tips
                            </a>
                        </li>
                        <li>
                            <a href="#" class="nav-link active">
                                <!-- Gallery / Image Icon -->
                                <svg viewBox="0 0 24 24"><rect x="3" y="3" width="18" height="18" rx="2" ry="2"/><circle cx="8.5" cy="8.5" r="1.5"/><polyline points="21 15 16 10 5 21"/></svg>
                                Gallery
                            </a>
                        </li>
                        <li>
                            <a href="#" class="nav-link">
                                <!-- Contact / Mail Icon -->
                                <svg viewBox="0 0 24 24"><path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"/><polyline points="22,6 12,13 2,6"/></svg>
                                Contact
                            </a>
                        </li>
                        <li>
                            <a href="#" class="nav-link">
                                <!-- Settings / Gear Icon -->
                                <svg viewBox="0 0 24 24"><circle cx="12" cy="12" r="3"/><path d="M19.4 15a1.65 1.65 0 0 0 .33 1.82l.06.06a2 2 0 0 1 0 2.83 2 2 0 0 1-2.83 0l-.06-.06a1.65 1.65 0 0 0-1.82-.33 1.65 1.65 0 0 0-1 1.51V21a2 2 0 0 1-2 2 2 2 0 0 1-2-2v-.09A1.65 1.65 0 0 0 9 19.4a1.65 1.65 0 0 0-1.82.33l-.06.06a2 2 0 0 1-2.83 0 2 2 0 0 1 0-2.83l.06-.06a1.65 1.65 0 0 0 .33-1.82 1.65 1.65 0 0 0-1.51-1H3a2 2 0 0 1-2-2 2 2 0 0 1 2-2h.09A1.65 1.65 0 0 0 4.6 9a1.65 1.65 0 0 0-.33-1.82l-.06-.06a2 2 0 0 1 0-2.83 2 2 0 0 1 2.83 0l.06.06a1.65 1.65 0 0 0 1.82.33H9a1.65 1.65 0 0 0 1-1.51V3a2 2 0 0 1 2-2 2 2 0 0 1 2 2v.09a1.65 1.65 0 0 0 1 1.51 1.65 1.65 0 0 0 1.82-.33l.06-.06a2 2 0 0 1 2.83 0 2 2 0 0 1 0 2.83l-.06.06a1.65 1.65 0 0 0-.33 1.82V9a1.65 1.65 0 0 0 1.51 1H21a2 2 0 0 1 2 2 2 2 0 0 1-2 2h-.09a1.65 1.65 0 0 0-1.51 1z"/></svg>
                                Settings
                            </a>
                        </li>
                    </ul>
                </div>

                <div class="sidebar-actions">
                    <a href="#" class="btn-support">Get Support</a>
                    <a href="#" class="logout-link">
                        <!-- Logout Icon -->
                        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/><polyline points="16 17 21 12 16 7"/><line x1="21" y1="12" x2="9" y2="12"/></svg>
                        Logout
                    </a>
                </div>
            </aside>

            <!-- Main Content Area -->
            <main class="main-content">
                <div class="breadcrumb">Crops &gt; Rice</div>

                <div class="header-section">
                    <h1 class="page-title">
                        Rice <span class="scientific-name">(Oryza sativa)</span>
                    </h1>
                    <p class="page-description">
                        Comprehensive agricultural guide for optimal rice cultivation, detailing seasonal requirements, soil preparation, and harvesting techniques for maximizing yield.
                    </p>
                </div>

                <!-- Hero Section: Image + Right Specs Column -->
                <div class="hero-section">
                    <div class="hero-image-box">
                        <img src="https://images.unsplash.com/photo-1536657464919-892534f60d6e?q=80&w=1000&auto=format&fit=crop" alt="Rice Field Terraces" />
                    </div>

                    <div class="specs-column">
                        <!-- Spec 1: Growing Season (Cloud Icon) -->
                        <div class="spec-card">
                            <div class="spec-info">
                                <span class="spec-label">Growing Season</span>
                                <span class="spec-value">Kharif (Monsoon)</span>
                            </div>
                            <div class="spec-icon">
                                <svg viewBox="0 0 24 24"><path d="M17.5 19B5.5 5.5 0 0 0 18 8h-1.26A8 8 0 1 0 3 16.3"/></svg>
                            </div>
                        </div>

                        <!-- Spec 2: Soil Type (Mound/Soil Triangle Icon) -->
                        <div class="spec-card">
                            <div class="spec-info">
                                <span class="spec-label">Soil Type</span>
                                <span class="spec-value">Clayey or Clay Loamy</span>
                            </div>
                            <div class="spec-icon">
                                <svg viewBox="0 0 24 24"><path d="m8 3 4 8 5-5 5 15H2L8 3z"/></svg>
                            </div>
                        </div>

                        <!-- Spec 3: Water & Temp Grid -->
                        <div class="spec-grid-two">
                            <!-- Water Droplet Icon -->
                            <div class="spec-item">
                                <div class="spec-icon">
                                    <svg viewBox="0 0 24 24" style="stroke: #3182ce;"><path d="M12 2.69l5.66 5.66a8 8 0 1 1-11.31 0z"/></svg>
                                </div>
                                <span class="spec-label">Water</span>
                                <span class="spec-value">1200-1500 mm</span>
                            </div>
                            <!-- Thermometer Icon -->
                            <div class="spec-item">
                                <div class="spec-icon">
                                    <svg viewBox="0 0 24 24" style="stroke: #dd6b20;"><path d="M14 14.76V3.5a2.5 2.5 0 0 0-5 0v11.26a4.5 4.5 0 1 0 5 0z"/></svg>
                                </div>
                                <span class="spec-label">Temp</span>
                                <span class="spec-value">21°C - 37°C</span>
                            </div>
                        </div>

                        <!-- Spec 4: Duration (Clock Icon) -->
                        <div class="duration-card">
                            <div class="duration-left">
                                <svg viewBox="0 0 24 24"><circle cx="12" cy="12" r="10"/><polyline points="12 6 12 12 16 14"/></svg>
                                <span>Duration</span>
                            </div>
                            <span class="spec-value">120-150 Days</span>
                        </div>
                    </div>
                </div>

                <!-- Details Grid Top (3 Cards) -->
                <div class="details-grid">
                    <!-- Card 1: Soil Preparation (Shovel/Plow Icon) -->
                    <div class="detail-card">
                        <div class="card-header-icon">
                            <svg viewBox="0 0 24 24"><path d="M2 22h20"/><path d="M14 11l7-7"/><path d="M13 4l7 7"/><path d="M4 17l6-6 4 4-6 6z"/></svg>
                        </div>
                        <h3 class="card-title">Soil Preparation</h3>
                        <p class="card-body-text">
                            Requires heavily puddled soil to create a semi-impermeable hard pan. This critical step significantly reduces water percolation, ensuring the necessary standing water can be maintained efficiently throughout the growing cycle.
                        </p>
                    </div>

                    <!-- Card 2: Sowing & Transplanting (Plant Sprout Icon) -->
                    <div class="detail-card">
                        <div class="card-header-icon">
                            <svg viewBox="0 0 24 24"><path d="M12 22V12"/><path d="M12 12C12 7.5 8.5 4 4 4c0 4.5 3.5 8 8 8z"/><path d="M12 12c0-4.5 3.5-8 8-8 0 4.5-3.5 8-8 8z"/></svg>
                        </div>
                        <h3 class="card-title">Sowing &amp; Transplanting</h3>
                        <p class="card-body-text">
                            Cultivation usually begins in dedicated nurseries. Seedlings are carefully nurtured before being transplanted to the main, puddled field after approximately 25-30 days of initial growth.
                        </p>
                    </div>

                    <!-- Card 3: Irrigation Management (3 Water Waves Icon - White Card Highlight) -->
                    <div class="detail-card white-card">
                        <div class="card-header-icon">
                            <svg viewBox="0 0 24 24"><path d="M2 6c2.5 0 2.5 2 5 2s2.5-2 5-2 2.5 2 5 2 2.5-2 5-2"/><path d="M2 12c2.5 0 2.5 2 5 2s2.5-2 5-2 2.5 2 5 2 2.5-2 5-2"/><path d="M2 18c2.5 0 2.5 2 5 2s2.5-2 5-2 2.5 2 5 2 2.5-2 5-2"/></svg>
                        </div>
                        <h3 class="card-title">Irrigation Management</h3>
                        <p class="card-body-text">
                            A continuous layer of standing water, maintained between 2-5 cm deep, is essential during the vast majority of the vegetative and reproductive growth periods to suppress weeds and ensure optimal nutrient uptake.
                        </p>
                    </div>
                </div>

                <!-- Details Grid Bottom (2 Cards) -->
                <div class="details-grid-bottom">
                    <!-- Fertilizer Card (Flask/Beaker Icon) -->
                    <div class="detail-card">
                        <div class="card-header-icon">
                            <svg viewBox="0 0 24 24"><path d="M10 2v3a1 1 0 0 1-.3.7L4.3 12a4 4 0 0 0 3.2 6h9a4 4 0 0 0 3.2-6l-5.4-6.3A1 1 0 0 1 14 5V2"/><path d="M8 2h8"/></svg>
                        </div>
                        <h3 class="card-title">Fertilizer Application</h3>
                        <p class="card-body-text">
                            A balanced application of Nitrogen, Phosphorus, and Potassium (NPK) is fundamental for high yields. Careful monitoring is required as Zinc deficiency is a common issue in continuously flooded paddy soils.
                        </p>
                        <div class="tags-container">
                            <span class="tag">Nitrogen (N)</span>
                            <span class="tag">Phosphorus (P)</span>
                            <span class="tag">Potassium (K)</span>
                            <span class="tag tag-warning">
                                <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M10.29 3.86L1.82 18a2 2 0 0 0 1.71 3h16.94a2 2 0 0 0 1.71-3L13.71 3.86a2 2 0 0 0-3.42 0z"/><line x1="12" y1="9" x2="12" y2="13"/><line x1="12" y1="17" x2="12.01" y2="17"/></svg>
                                Check Zinc
                            </span>
                        </div>
                    </div>

                    <!-- Harvesting Card (Wheat Grain Icon - White Card Highlight) -->
                    <div class="detail-card white-card">
                        <div class="card-header-icon" style="background-color: #fefcbf;">
                            <svg viewBox="0 0 24 24" style="stroke: #d69e2e;"><path d="M12 2v20"/><path d="M12 4c-3 0-5 2-5 5s2 5 5 5"/><path d="M12 4c3 0 5 2 5 5s-2 5-5 5"/><path d="M12 10c-3 0-5 2-5 5s2 5 5 5"/><path d="M12 10c3 0 5 2 5 5s-2 5-5 5"/></svg>
                        </div>
                        <h3 class="card-title">Harvesting Criteria</h3>
                        <div class="harvest-container">
                            <p class="card-body-text harvest-content">
                                Timing is crucial for harvest. The crop should be harvested when the grains across the panicle turn a uniform golden yellow color. Additionally, testing should confirm the moisture content of the grain has dropped to approximately 20-25% to prevent milling issues.
                            </p>
                            <div class="harvest-metrics">
                                <div class="metric-item">
                                    <span class="dot-yellow"></span>
                                    <span>Color: Golden Yellow</span>
                                </div>
                                <div class="metric-item">
                                    <span class="dot-blue"></span>
                                    <span>Moisture: 20-25%</span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </main>
        </div>
            <footer style="background-color:#efeee9; border-top:1px solid #dcdbd4; width:100%; height:64px; margin-top:40px; display:flex; align-items:center; padding:0 48px; box-sizing:border-box;">
            <div style="max-width:1140px; width:100%; margin:0 auto; display:flex; align-items:center; justify-content:space-between;">
                <span style="font-size:18px; font-weight:800; color:#1b4d3e; letter-spacing:-0.3px;">AgriCare</span>
            </div>
        </footer>
    </form>
</body>
</html>