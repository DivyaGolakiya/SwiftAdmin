<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="SwiftAdmin.Login" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>SwiftAdmin – Login</title>
    <!-- Bootstrap 5 CDN -->
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH"
          crossorigin="anonymous" />
    <style>
        html, body {
            height: 100%;
        }
        body {
            background: linear-gradient(135deg, #1a1a2e 0%, #16213e 50%, #0f3460 100%);
        }
        .login-card {
            max-width: 420px;
            border-radius: 1rem;
            box-shadow: 0 8px 32px rgba(0,0,0,.4);
        }
        .brand-logo {
            font-size: 2rem;
            font-weight: 700;
            letter-spacing: 1px;
        }
        .brand-logo span {
            color: #e94560;
        }
    </style>
</head>
<body class="d-flex align-items-center justify-content-center min-vh-100">
    <form id="form1" runat="server" class="w-100 px-3" autocomplete="off">
        <div class="login-card card mx-auto p-4 p-md-5">

            <!-- Brand -->
            <div class="text-center mb-4">
                <div class="brand-logo">Swift<span>Admin</span></div>
                <p class="text-muted small mt-1">Small Business Admin Portal</p>
            </div>

            <!-- Error alert (hidden by default) -->
            <asp:Panel ID="pnlError" runat="server" Visible="false"
                CssClass="alert alert-danger alert-dismissible fade show py-2" role="alert">
                <asp:Literal ID="litError" runat="server" />
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </asp:Panel>

            <!-- Username -->
            <div class="mb-3">
                <label for="txtUsername" class="form-label fw-semibold">Username</label>
                <div class="input-group">
                    <span class="input-group-text"><i class="bi bi-person-fill"></i>&#128100;</span>
                    <asp:TextBox ID="txtUsername" runat="server"
                        CssClass="form-control"
                        placeholder="Enter your username"
                        MaxLength="100" />
                </div>
                <asp:RequiredFieldValidator
                    ID="rfvUsername" runat="server"
                    ControlToValidate="txtUsername"
                    ErrorMessage="Username is required."
                    CssClass="text-danger small"
                    Display="Dynamic" />
            </div>

            <!-- Password -->
            <div class="mb-4">
                <label for="txtPassword" class="form-label fw-semibold">Password</label>
                <div class="input-group">
                    <span class="input-group-text">&#128274;</span>
                    <asp:TextBox ID="txtPassword" runat="server"
                        TextMode="Password"
                        CssClass="form-control"
                        placeholder="Enter your password"
                        MaxLength="100" />
                </div>
                <asp:RequiredFieldValidator
                    ID="rfvPassword" runat="server"
                    ControlToValidate="txtPassword"
                    ErrorMessage="Password is required."
                    CssClass="text-danger small"
                    Display="Dynamic" />
            </div>

            <!-- Submit -->
            <div class="d-grid">
                <asp:Button ID="btnLogin" runat="server"
                    Text="Sign In"
                    CssClass="btn btn-danger btn-lg fw-semibold"
                    OnClick="btnLogin_Click" />
            </div>

        </div>
    </form>

    <!-- Bootstrap 5 JS bundle -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
            integrity="sha384-YvpcrYf0tY3lHB60NNkmXc4s9bIOgUxi8T/jzmXVKoqMN0XnBoak+q5ogNcTRoE"
            crossorigin="anonymous"></script>
</body>
</html>
