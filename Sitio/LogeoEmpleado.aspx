
<%@ Page Language="C#" AutoEventWireup="true" CodeFile="LogeoEmpleado.aspx.cs" Inherits="LogeoEmpleado" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Acceso de empleados | Sistema de Gestión de Aeropuertos</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            min-height: 100vh;
            font-family: Arial, Helvetica, sans-serif;
            background: #f1f5f9;
            color: #102a43;
            display: flex;
            flex-direction: column;
        }

        .topbar {
            background: #102a43;
            color: white;
            padding: 20px 24px;
            text-align: center;
        }

        .topbar h1 {
            margin: 0;
            font-size: 23px;
            font-weight: 700;
        }

        .topbar p {
            margin: 7px 0 0;
            font-size: 14px;
            color: #cbd5e1;
        }

        .main-content {
            width: 100%;
            flex: 1;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 40px 18px;
        }

        .login-card {
            width: 100%;
            max-width: 430px;
            background: #ffffff;
            padding: 36px;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(15, 23, 42, 0.08);
            text-align: center;
        }

        .logo {
            width: 66px;
            height: 66px;
            object-fit: contain;
            margin-bottom: 14px;
        }

        .login-card h2 {
            margin: 0 0 8px;
            font-size: 24px;
            color: #102a43;
        }

        .description {
            margin: 0 0 28px;
            color: #64748b;
            font-size: 14px;
            line-height: 1.5;
        }

        .field {
            margin-bottom: 18px;
            text-align: left;
        }

        .field label {
            display: block;
            margin-bottom: 7px;
            font-size: 14px;
            font-weight: 600;
            color: #334155;
        }

        .text-input {
            display: block;
            width: 100%;
            min-height: 44px;
            padding: 11px 12px;
            border: 1px solid #cbd5e1;
            border-radius: 8px;
            background: #ffffff;
            color: #0f172a;
            font-family: inherit;
            font-size: 15px;
            outline: none;
        }

        .text-input:focus {
            border-color: #2563eb;
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.12);
        }

        .login-button {
            width: 100%;
            min-height: 46px;
            margin-top: 6px;
            border: none;
            border-radius: 8px;
            background: #1d4ed8;
            color: #ffffff;
            font-family: inherit;
            font-size: 15px;
            font-weight: 700;
            cursor: pointer;
            transition: background 0.2s ease;
        }

        .login-button:hover {
            background: #1e40af;
        }

        .error-message {
            display: block;
            width: 100%;
            margin-top: 16px;
            color: #b91c1c;
            font-size: 14px;
            line-height: 1.5;
            overflow-wrap: anywhere;
        }

        .home-link {
            display: inline-block;
            margin-top: 22px;
            color: #1d4ed8;
            font-size: 14px;
            font-weight: 600;
            text-decoration: none;
        }

        .home-link:hover {
            text-decoration: underline;
        }

        .footer {
            background: #ffffff;
            border-top: 1px solid #e2e8f0;
            padding: 14px 20px;
            text-align: center;
            color: #64748b;
            font-size: 12px;
        }

        @media (max-width: 480px) {
            .topbar {
                padding: 18px 14px;
            }

            .topbar h1 {
                font-size: 20px;
            }

            .main-content {
                padding: 26px 14px;
            }

            .login-card {
                padding: 28px 22px;
            }
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <header class="topbar">
            <h1>Sistema de Gestión de Aeropuertos</h1>
            <p>Acceso al área de empleados</p>
        </header>

        <main class="main-content">
            <section class="login-card">

                <asp:Image
                    ID="Image1"
                    runat="server"
                    CssClass="logo"
                    ImageUrl="~/Img/plane-tail_9246421.png"
                    AlternateText="Logo del sistema" />

                <h2>Bienvenido</h2>
                <p class="description">
                    Ingresá tus credenciales para acceder al panel de administración.
                </p>

                <div class="field">
                    <label for="<%= TxtNombre.ClientID %>">Usuario</label>
                    <asp:TextBox
                        ID="TxtNombre"
                        runat="server"
                        CssClass="text-input"
                        MaxLength="100"
                        autocomplete="username" />
                </div>

                <div class="field">
                    <label for="<%= TxtContraseña.ClientID %>">Contraseña</label>
                    <asp:TextBox
                        ID="TxtContraseña"
                        runat="server"
                        CssClass="text-input"
                        TextMode="Password"
                        MaxLength="100"
                        autocomplete="current-password" />
                </div>

                <asp:Button
                    ID="BtnLogeoEmp"
                    runat="server"
                    CssClass="login-button"
                    OnClick="BtnLogueoEmp_Click"
                    Text="Iniciar sesión" />

                <asp:Label
                    ID="LblError"
                    runat="server"
                    CssClass="error-message"
                    EnableViewState="false"
                    role="alert" />

                <asp:HyperLink
                    ID="btnInicio1"
                    runat="server"
                    CssClass="home-link"
                    NavigateUrl="~/Default.aspx">
                    ← Volver al inicio
                </asp:HyperLink>

            </section>
        </main>

        <footer class="footer">
            Sistema de Gestión de Aeropuertos
        </footer>

    </form>
</body>
</html>
