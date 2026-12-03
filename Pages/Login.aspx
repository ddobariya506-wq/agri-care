<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="WebApplication2.Pages.Login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Login - AgriCare</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { 
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif; 
            background-color: #f2ede4; 
            display: flex; 
            justify-content: center; 
            align-items: center; 
            min-height: 100vh; 
            padding: 20px; 
        }

        .auth-container { 
            background: #ffffff; 
            width: 100%; 
            max-width: 960px; 
            border-radius: 20px; 
            overflow: hidden; 
            display: flex; 
            box-shadow: 0 10px 35px rgba(0,0,0,0.05); 
            min-height: 620px;
        }

        .auth-banner-left { 
            width: 46%; 
            background-color: #d3e7d7; 
            padding: 24px; 
            display: flex; 
            flex-direction: column; 
            justify-content: space-between; 
            position: relative;
        }

        .artwork-group { display: flex; flex-direction: column; gap: 16px; }
        .card-sublabel { font-size: 11px; color: #587560; text-align: center; margin-bottom: 4px; font-weight: 500; }

        .art-frame {
            background: #ffffff;
            border-radius: 18px;
            overflow: hidden;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.04);
            height: 180px;
            position: relative;
        }

        .art-frame svg { width: 100%; height: 100%; display: block; }

        .art-frame-bottom {
            background: linear-gradient(180deg, rgba(30, 86, 44, 0.15) 0%, rgba(15, 61, 29, 0.85) 100%), #d3e7d7;
            border-radius: 18px;
            overflow: hidden;
            height: 230px;
            position: relative;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            padding: 16px;
        }

        .art-frame-bottom .bg-svg { position: absolute; top: 0; left: 0; width: 100%; height: 100%; z-index: 1; }
        .bottom-text-content { position: relative; z-index: 2; margin-top: auto; }
        .banner-text-title { font-size: 26px; font-weight: 800; color: #ffffff; margin-bottom: 6px; line-height: 1.2; }
        .banner-text-sub { font-size: 12.5px; color: rgba(255, 255, 255, 0.92); line-height: 1.4; }

        .auth-form-side { 
            width: 54%; 
            padding: 40px 44px; 
            display: flex;
            flex-direction: column;
            justify-content: center;
            background: #ffffff;
        }

        .top-logo { margin-bottom: 12px; }
        .top-logo svg { width: 30px; height: 30px; fill: #0c5228; }

        .auth-title { font-size: 26px; font-weight: 800; color: #111827; margin-bottom: 4px; letter-spacing: -0.3px; }
        .auth-sub { font-size: 13px; color: #6b7280; margin-bottom: 22px; }

        /* Role Switcher */
        .role-switcher { display: flex; background: #f2ede4; padding: 4px; border-radius: 8px; margin-bottom: 18px; }
        
        .role-btn { 
            flex: 1; text-align: center; padding: 10px; font-size: 13px; font-weight: 600; 
            border-radius: 6px; cursor: pointer; color: #4b5563; display: flex; align-items: center; justify-content: center; gap: 8px; 
            transition: all 0.2s ease;
            user-select: none;
        }
        
        .role-btn.active { background: #ffffff; color: #0c5228; font-weight: 700; box-shadow: 0 1px 3px rgba(0,0,0,0.1); }

        .info-box { 
            background: #edf6ef; border: 1px solid #d1e7d6; color: #1b5e20; padding: 11px 14px; 
            border-radius: 8px; font-size: 12px; line-height: 1.45; margin-bottom: 20px; display: flex; gap: 10px; align-items: flex-start; 
        }
        
        .info-box svg { width: 16px; height: 16px; stroke: #1b5e20; fill: none; stroke-width: 2; flex-shrink: 0; margin-top: 1px; }

        .form-group { margin-bottom: 16px; }
        .form-label-row { display: flex; justify-content: space-between; align-items: center; margin-bottom: 6px; }
        .form-label { font-size: 12px; font-weight: 600; color: #374151; }
        .forgot-link { font-size: 12px; color: #0c5228; text-decoration: none; font-weight: 700; }

        .input-box { position: relative; }
        .input-icon { position: absolute; left: 12px; top: 50%; transform: translateY(-50%); display: flex; align-items: center; justify-content: center; }
        .input-icon svg { width: 16px; height: 16px; stroke: #9ca3af; fill: none; stroke-width: 2; stroke-linecap: round; stroke-linejoin: round; }
        
        .form-input { width: 100%; padding: 10px 12px 10px 38px; border: 1px solid #d1d5db; border-radius: 6px; font-size: 13.5px; outline: none; color: #111827; }
        .form-input:focus { border-color: #0c5228; }

        .field-error {
            color: #dc2626;
            font-size: 11.5px;
            font-weight: 500;
            margin-top: 4px;
            display: block;
        }

        .options-row { display: flex; justify-content: space-between; align-items: center; margin: 14px 0 20px 0; font-size: 12.5px; color: #4b5563; }
        .ssl-badge { background: #e5e5e5; color: #4b5563; font-size: 11px; padding: 3px 8px; border-radius: 4px; font-weight: 600; display: flex; align-items: center; gap: 4px; }

        .btn-submit { 
            width: 100%; background: #0c5228; color: #ffffff; border: none; padding: 12px; border-radius: 6px; 
            font-weight: 700; font-size: 14px; cursor: pointer; transition: background 0.2s; display: flex; align-items: center; justify-content: center; gap: 8px; 
        }
        .btn-submit:hover { background: #083c1d; }

        .auth-footer { text-align: center; margin-top: 22px; font-size: 13px; color: #6b7280; }
        .auth-footer a { color: #0c5228; font-weight: 700; text-decoration: none; }
        .lbl-error { color: #dc2626; font-size: 12px; display: block; margin-top: 8px; text-align: center; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <asp:HiddenField ID="hfRole" runat="server" Value="User" />

        <div class="auth-container">
            <div class="auth-banner-left">
                <div class="artwork-group">
                    <div>
                        <div class="card-sublabel">Login - AgriCare</div>
                        <div class="art-frame">
                            <svg viewBox="0 0 400 220" preserveAspectRatio="none">
                                <rect width="400" height="220" fill="#eaf3ed" />
                                <circle cx="150" cy="55" r="28" fill="#fbc02d" />
                                <path d="M0,110 Q90,75 190,105 T400,95 L400,220 L0,220 Z" fill="#b1dcba" />
                                <path d="M0,130 Q120,100 240,125 T400,120 L400,220 L0,220 Z" fill="#6bc274" />
                                <path d="M0,150 Q160,125 290,150 T400,145 L400,220 L0,220 Z" fill="#388e3c" />
                                <path d="M0,175 Q200,150 400,175 L400,220 L0,220 Z" fill="#1b5e20" />
                            </svg>
                        </div>
                    </div>

                    <div>
                        <div class="card-sublabel" style="color: #43634b;">Login - AgriCare</div>
                        <div class="art-frame-bottom">
                            <svg class="bg-svg" viewBox="0 0 400 220" preserveAspectRatio="none">
                                <rect width="400" height="220" fill="#d3e7d7" />
                                <circle cx="150" cy="55" r="28" fill="#fbc02d" opacity="0.8" />
                                <path d="M0,110 Q90,75 190,105 T400,95 L400,220 L0,220 Z" fill="#b1dcba" />
                                <path d="M0,130 Q120,100 240,125 T400,120 L400,220 L0,220 Z" fill="#6bc274" />
                            </svg>
                            <div class="bottom-text-content">
                                <h2 class="banner-text-title">Grow with Confidence</h2>
                                <p class="banner-text-sub">Access your farm's data anytime, anywhere with AgriCare.</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="auth-form-side">
                <div class="top-logo">
                    <svg viewBox="0 0 24 24"><path d="M17 8C8 10 5 16 5 21h2c0-3.5 1.5-6.5 4.5-8.5C14.5 10.5 17 8 17 8z"></path><path d="M11 20A7 7 0 0 1 9.8 6.1C15.5 5 17 4.4 19 2c1 2 2 4.1 2 7 0 6-4.5 11-10 11z"></path></svg>
                </div>

                <h1 class="auth-title">Welcome to AgriCare</h1>
                <p class="auth-sub">Select your account type to access the platform.</p>

                <!-- Interactive Role Switcher -->
                <div class="role-switcher">
                    <div id="btnRoleUser" class="role-btn active" onclick="setRole('User')">Farmer / User</div>
                    <div id="btnRoleAdmin" class="role-btn" onclick="setRole('Admin')">Admin / Staff</div>
                </div>

                <div class="info-box">
                    <svg viewBox="0 0 24 24"><circle cx="12" cy="12" r="10"></circle><line x1="12" y1="16" x2="12" y2="12"></line><line x1="12" y1="8" x2="12.01" y2="8"></line></svg>
                    <div id="infoText">Access your crops, weather alerts, soil analysis, and farm advisory dashboard.</div>
                </div>

                <!-- Email / Username Field with Validator -->
                <div class="form-group">
                    <label class="form-label">Email or Phone Number</label>
                    <div class="input-box">
                        <span class="input-icon"><svg viewBox="0 0 24 24"><path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"></path><polyline points="22,6 12,13 2,6"></polyline></svg></span>
                        <asp:TextBox ID="txtUser" runat="server" CssClass="form-input" Placeholder="farmer@agricare.org or +1 (555) 000-0000"></asp:TextBox>
                    </div>
                    <asp:RequiredFieldValidator ID="rfvUser" runat="server" 
                        ControlToValidate="txtUser" 
                        ErrorMessage="Email or Phone Number is required." 
                        CssClass="field-error" 
                        Display="Dynamic">
                    </asp:RequiredFieldValidator>
                </div>

                <!-- Password Field with Validator -->
                <div class="form-group">
                    <div class="form-label-row">
                        <label class="form-label">Password</label>
                        <a href="#" class="forgot-link">Forgot Password?</a>
                    </div>
                    <div class="input-box">
                        <span class="input-icon"><svg viewBox="0 0 24 24"><rect x="3" y="11" width="18" height="11" rx="2" ry="2"></rect><path d="M7 11V7a5 5 0 0 1 10 0v4"></path></svg></span>
                        <asp:TextBox ID="txtPassword" runat="server" CssClass="form-input" TextMode="Password" Placeholder="••••••••"></asp:TextBox>
                    </div>
                    <asp:RequiredFieldValidator ID="rfvPassword" runat="server" 
                        ControlToValidate="txtPassword" 
                        ErrorMessage="Password is required." 
                        CssClass="field-error" 
                        Display="Dynamic">
                    </asp:RequiredFieldValidator>
                </div>

                <div class="options-row">
                    <label><asp:CheckBox ID="chkRemember" runat="server" /> Remember session</label>
                    <span class="ssl-badge">• Secure 256-bit SSL</span>
                </div>

                <asp:Button ID="btnLogin" runat="server" CssClass="btn-submit" Text="➔ Sign in as Farmer / User" OnClick="btnLogin_Click" />
                <asp:Label ID="lblMsg" runat="server" CssClass="lbl-error"></asp:Label>

                <div class="auth-footer">
                    Don't have an account? <asp:HyperLink ID="lnkToRegister" runat="server" NavigateUrl="Register.aspx">Register Now</asp:HyperLink>
                </div>
            </div>
        </div>
    </form>

    <script type="text/javascript">
        function setRole(role) {
            document.getElementById('<%= hfRole.ClientID %>').value = role;

            var btnUser = document.getElementById('btnRoleUser');
            var btnAdmin = document.getElementById('btnRoleAdmin');
            var infoText = document.getElementById('infoText');
            var btnLogin = document.getElementById('<%= btnLogin.ClientID %>');

            if (role === 'User') {
                btnUser.classList.add('active');
                btnAdmin.classList.remove('active');
                infoText.innerText = 'Access your crops, weather alerts, soil analysis, and farm advisory dashboard.';
                btnLogin.value = '➔ Sign in as Farmer / User';
            } else {
                btnAdmin.classList.add('active');
                btnUser.classList.remove('active');
                infoText.innerText = 'Access administrative control panel, user management, and system settings.';
                btnLogin.value = '➔ Sign in as Admin / Staff';
            }
        }
    </script>
</body>
</html>