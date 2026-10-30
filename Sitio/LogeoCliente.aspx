
<%@ Page Language="C#" AutoEventWireup="true" CodeFile="LogeoCliente.aspx.cs" Inherits="LogeoCliente" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Ingreso de clientes | Gestión de Aeropuertos</title>

    <style type="text/css">
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            min-height: 100vh;
            background: #f1f5f9;
            color: #1e293b;
            font-family: Arial, Helvetica, sans-serif;
        }

        .topbar {
            padding: 20px 5%;
            background: #102a43;
            color: white;
        }

        .brand {
            font-size: 23px;
            font-weight: bold;
        }

        .brand small {
            display: block;
            margin-top: 5px;
            color: #bfdbfe;
            font-size: 12px;
            font-weight: normal;
            letter-spacing: 1.5px;
            text-transform: uppercase;
        }

        .main {
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 42px 18px;
        }

        .login-card {
            width: 100%;
            max-width: 440px;
            padding: 36px;
            background: white;
            border: 1px solid #e2e8f0;
            border-radius: 14px;
            box-shadow: 0 10px 30px rgba(15, 23, 42, 0.08);
        }

        .login-icon {
            display: block;
            width: 64px;
            height: 64px;
            margin: 0 auto 20px;
            object-fit: contain;
        }

        .login-card h1 {
            margin: 0 0 10px;
            color: #102a43;
            text-align: center;
            font-size: 25px;
        }

        .subtitle {
            margin: 0 0 28px;
            color: #64748b;
            text-align: center;
            font-size: 14px;
            line-height: 1.6;
        }

        .field {
            margin-bottom: 19px;
        }

        .field label {
            display: block;
            margin-bottom: 8px;
            color: #334155;
            font-size: 14px;
            font-weight: bold;
        }

        .text-input {
            display: block;
            width: 100%;
            padding: 12px 14px;
            border: 1px solid #cbd5e1;
            border-radius: 8px;
            background: #fff;
            color: #1e293b;
            font-family: inherit;
            font-size: 14px;
        }

        .text-input:focus {
            outline: 2px solid #bfdbfe;
            border-color: #2563eb;
        }

        .login-button {
            display: block;
            width: 100%;
            margin-top: 8px;
            padding: 13px 18px;
            border: none;
            border-radius: 8px;
            background: #1d4ed8;
            color: white;
            font-size: 15px;
            font-weight: bold;
            cursor: pointer;
            transition: background 0.2s ease;
        }

        .login-button:hover {
            background: #1e40af;
        }

        .error-message {
            display: block;
            margin-top: 18px;
            color: #b91c1c;
            font-size: 13px;
            line-height: 1.5;
            overflow-wrap: anywhere;
            text-align: center;
        }

        .home-link {
            display: block;
            margin-top: 24px;
            color: #1d4ed8;
            font-size: 14px;
            text-align: center;
            text-decoration: none;
        }

        .home-link:hover {
            color: #1e40af;
            text-decoration: underline;
        }

        .banner {
            width: 92%;
            max-width: 1400px;
            margin: 0 auto;
            overflow: hidden;
            border-radius: 12px;
        }

        .banner img {
            display: block;
            width: 100%;
            max-height: 210px;
            object-fit: cover;
            object-position: center;
        }

        .footer {
            padding: 22px;
            color: #64748b;
            text-align: center;
            font-size: 12px;
        }

        @media (max-width: 480px) {
            .topbar {
                padding: 18px 5%;
            }

            .brand {
                font-size: 20px;
            }

            .main {
                padding: 28px 14px;
            }

            .login-card {
                padding: 26px 22px;
            }

            .login-card h1 {
                font-size: 22px;
            }

            .banner img {
                max-height: 140px;
            }
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <header class="topbar">
            <div class="brand">
                Gestión de Aeropuertos
                <small>Servicios para clientes</small>
            </div>
        </header>

        <main class="main">
            <section class="login-card">

                <asp:Image ID="Image1" runat="server"
                    CssClass="login-icon"
                    ImageUrl="~/Img/usuario.png"
                    AlternateText="Usuario" />

                <h1>Bienvenido</h1>
                <p class="subtitle">
                    Iniciá sesión para consultar tu historial de compras
                    y acceder a tus servicios.
                </p>

                <div class="field">
                    <asp:Label ID="LabelPasaporte" runat="server"
                        AssociatedControlID="TxtPasaporte"
                        Text="Pasaporte" />
                    <asp:TextBox ID="TxtPasaporte" runat="server"
                        CssClass="text-input"
                        MaxLength="9"
                        autocomplete="username" />
                </div>

                <div class="field">
                    <asp:Label ID="LabelContraseña" runat="server"
                        AssociatedControlID="TxtContraseña"
                        Text="Contraseña" />
                    <asp:TextBox ID="TxtContraseña" runat="server"
                        CssClass="text-input"
                        TextMode="Password"
                        autocomplete="current-password" />
                </div>

                <asp:Button ID="BtnLogeoCli" runat="server"
                    CssClass="login-button"
                    OnClick="BtnLogueoCli_Click"
                    Text="Iniciar sesión" />

                <asp:Label ID="LblError" runat="server"
                    CssClass="error-message"
                    role="alert"
                    EnableViewState="false" />

                <asp:HyperLink ID="btnInicio2" runat="server"
                    CssClass="home-link"
                    NavigateUrl="~/Default.aspx">
                    ← Volver al inicio
                </asp:HyperLink>

            </section>
        </main>

        <div class="banner">
            <asp:Image ID="Image2" runat="server"
                ImageUrl="~/Img/avion 3 - copia.png"
                AlternateText="Avión" />
        </div>

        <footer class="footer">
            Sistema de Gestión de Aeropuertos
        </footer>

    </form>
</body>
</html>
