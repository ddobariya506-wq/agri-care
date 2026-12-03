<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="WebApplication2.Pages.Register" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Create Your AgriCare Account</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { 
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif; 
            background-color: #f5f4ef; 
            display: flex; 
            justify-content: center; 
            align-items: center; 
            min-height: 100vh; 
            padding: 20px; 
        }

        .auth-container { 
            background: #ffffff; 
            width: 100%; 
            max-width: 920px; 
            border-radius: 16px; 
            overflow: hidden; 
            display: flex; 
            box-shadow: 0 10px 30px rgba(0,0,0,0.05); 
        }

        /* Left Side Image Banner */
        .auth-banner { 
            width: 45%; 
            background: linear-gradient(180deg, rgba(0,0,0,0.05) 0%, rgba(0,0,0,0.35) 100%), url('<%= ResolveUrl("~/Uploads/register-farm.jpg") %>') center/cover no-repeat; 
            position: relative; 
            padding: 30px; 
            display: flex; 
            align-items: flex-end; 
        }
        
        .brand-floating-card { 
            background: rgba(255, 255, 255, 0.95); 
            backdrop-filter: blur(4px); 
            padding: 22px; 
            border-radius: 12px; 
        }

        .brand-floating-title { 
            font-size: 22px; 
            font-weight: 800; 
            color: #0d5c2e; 
            display: flex; 
            align-items: center; 
            gap: 8px; 
            margin-bottom: 8px; 
        }

        .brand-floating-title svg { width: 22px; height: 22px; fill: #0d5c2e; }
        .brand-floating-desc { font-size: 12.5px; color: #4b5563; line-height: 1.5; }

        /* Right Side Form */
        .auth-form-side { width: 55%; padding: 44px 40px; }
        .auth-title { font-size: 24px; font-weight: 800; color: #111827; margin-bottom: 6px; }
        .auth-sub { font-size: 13px; color: #6b7280; margin-bottom: 24px; }

        .form-group { margin-bottom: 16px; }
        .form-label { display: block; font-size: 12px; font-weight: 600; color: #374151; margin-bottom: 6px; }
        .input-box { position: relative; }
        .input-icon { position: absolute; left: 12px; top: 50%; transform: translateY(-50%); display: flex; align-items: center; justify-content: center; }
        .input-icon svg { width: 16px; height: 16px; stroke: #9ca3af; fill: none; stroke-width: 2; stroke-linecap: round; stroke-linejoin: round; }
        .form-input { width: 100%; padding: 10px 12px 10px 38px; border: 1px solid #d1d5db; border-radius: 6px; font-size: 13.5px; outline: none; }
        .form-input:focus { border-color: #0d5c2e; }

        /* Validation Error Style */
        .field-error {
            color: #dc2626;
            font-size: 11.5px;
            font-weight: 500;
            margin-top: 4px;
            display: block;
        }

        .btn-submit { 
            width: 100%; 
            background: #0d5c2e; 
            color: #ffffff; 
            border: none; 
            padding: 12px; 
            border-radius: 6px; 
            font-weight: 700; 
            font-size: 14px; 
            cursor: pointer; 
            margin-top: 8px; 
            transition: background 0.2s; 
        }
        .btn-submit:hover { background: #094220; }

        .auth-footer { text-align: center; margin-top: 18px; font-size: 13px; color: #6b7280; }
        .auth-footer a { color: #0d5c2e; font-weight: 700; text-decoration: none; }
        .lbl-error { color: #dc2626; font-size: 12px; display: block; margin-top: 8px; text-align: center; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="auth-container">
            <!-- Left Side Image Banner -->
            <div class="auth-banner">
                <div class="brand-floating-card">
                    <div class="brand-floating-title">
                        <svg viewBox="0 0 24 24"><path d="M17 10H3V3h14v7zM3 21v-8h18v8H3z"></path></svg>
                        AgriCare
                    </div>
                    <p class="brand-floating-desc">Empowering modern farming with intelligent data insights and comprehensive agricultural management tools.</p>
                </div>
            </div>

            <!-- Right Side Registration Form -->
            <div class="auth-form-side">
                <h1 class="auth-title">Create Your AgriCare Account</h1>
                <p class="auth-sub">Join our platform to optimize your farming operations.</p>

                <!-- Full Name Field -->
                <div class="form-group">
                    <label class="form-label">Full Name</label>
                    <div class="input-box">
                        <span class="input-icon"><svg viewBox="0 0 24 24"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path><circle cx="12" cy="7" r="4"></circle></svg></span>
                        <asp:TextBox ID="txtName" runat="server" CssClass="form-input" Placeholder="Enter full name"></asp:TextBox>
                    </div>
                    <asp:RequiredFieldValidator ID="rfvName" runat="server" 
                        ControlToValidate="txtName" 
                        ErrorMessage="Full Name is required." 
                        CssClass="field-error" 
                        Display="Dynamic">
                    </asp:RequiredFieldValidator>
                </div>

                <!-- Email Field -->
                <div class="form-group">
                    <label class="form-label">Email</label>
                    <div class="input-box">
                        <span class="input-icon"><svg viewBox="0 0 24 24"><path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"></path><polyline points="22,6 12,13 2,6"></polyline></svg></span>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-input" TextMode="Email" Placeholder="Enter email address"></asp:TextBox>
                    </div>
                    <asp:RequiredFieldValidator ID="rfvEmail" runat="server" 
                        ControlToValidate="txtEmail" 
                        ErrorMessage="Email is required." 
                        CssClass="field-error" 
                        Display="Dynamic">
                    </asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="revEmail" runat="server" 
                        ControlToValidate="txtEmail" 
                        ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" 
                        ErrorMessage="Please enter a valid email address." 
                        CssClass="field-error" 
                        Display="Dynamic">
                    </asp:RegularExpressionValidator>
                </div>

                <!-- Mobile Field -->
                <div class="form-group">
                    <label class="form-label">Mobile Number</label>
                    <div class="input-box">
                        <span class="input-icon"><svg viewBox="0 0 24 24"><rect x="5" y="2" width="14" height="20" rx="2" ry="2"></rect><line x1="12" y1="18" x2="12.01" y2="18"></line></svg></span>
                        <asp:TextBox ID="txtMobile" runat="server" CssClass="form-input" Placeholder="Enter mobile number"></asp:TextBox>
                    </div>
                    <asp:RequiredFieldValidator ID="rfvMobile" runat="server" 
                        ControlToValidate="txtMobile" 
                        ErrorMessage="Mobile Number is required." 
                        CssClass="field-error" 
                        Display="Dynamic">
                    </asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="revMobile" runat="server" 
                        ControlToValidate="txtMobile" 
                        ValidationExpression="^[0-9]{10}$" 
                        ErrorMessage="Please enter a valid 10-digit mobile number." 
                        CssClass="field-error" 
                        Display="Dynamic">
                    </asp:RegularExpressionValidator>
                </div>

                <!-- Password Field -->
                <div class="form-group">
                    <label class="form-label">Password</label>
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

                <!-- Confirm Password Field -->
                <div class="form-group">
                    <label class="form-label">Confirm Password</label>
                    <div class="input-box">
                        <span class="input-icon"><svg viewBox="0 0 24 24"><path d="M21 2l-2 2m-7.61 7.61a5.5 5.5 0 1 1-7.778 7.778 5.5 5.5 0 0 1 7.777-7.777zm0 0L15.5 7.5m0 0l3 3L22 7l-3-3m-3.5 3.5L19 4"></path></svg></span>
                        <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="form-input" TextMode="Password" Placeholder="••••••••"></asp:TextBox>
                    </div>
                    <asp:RequiredFieldValidator ID="rfvConfirmPassword" runat="server" 
                        ControlToValidate="txtConfirmPassword" 
                        ErrorMessage="Confirm Password is required." 
                        CssClass="field-error" 
                        Display="Dynamic">
                    </asp:RequiredFieldValidator>
                    <asp:CompareValidator ID="cvPassword" runat="server" 
                        ControlToValidate="txtConfirmPassword" 
                        ControlToCompare="txtPassword" 
                        ErrorMessage="Passwords do not match." 
                        CssClass="field-error" 
                        Display="Dynamic">
                    </asp:CompareValidator>
                </div>

                <asp:Button ID="btnRegister" runat="server" CssClass="btn-submit" Text="Create Account →" OnClick="btnRegister_Click" />
                <asp:Label ID="lblMsg" runat="server" CssClass="lbl-error"></asp:Label>

                <!-- Link to Login.aspx -->
                <div class="auth-footer">
                    Already have an account? <asp:HyperLink ID="lnkToLogin" runat="server" NavigateUrl="Login.aspx">Sign In</asp:HyperLink>
                </div>
            </div>
        </div>
    </form>
</body>
</html>