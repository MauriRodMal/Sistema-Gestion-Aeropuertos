
<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Gestión de Aeropuertos</title>

    <style type="text/css">
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            background: #f1f5f9;
            color: #1e293b;
            font-family: Arial, Helvetica, sans-serif;
        }

        /* ENCABEZADO */

        .topbar {
            background: #102a43;
            color: white;
            padding: 20px 5%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 20px;
            flex-wrap: wrap;
        }

        .brand {
            font-size: 23px;
            font-weight: bold;
            letter-spacing: 0.3px;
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

        /* MENU DE INGRESO */

        .menu-area {
            position: relative;
        }

        .login-menu {
            position: relative;
        }

        .login-menu summary {
            display: inline-block;
            padding: 11px 18px;
            border: 1px solid #49647e;
            border-radius: 8px;
            background: #1e3a56;
            color: white;
            cursor: pointer;
            font-size: 14px;
            font-weight: bold;
            list-style: none;
            transition: background 0.2s ease;
        }

        .login-menu summary::-webkit-details-marker {
            display: none;
        }

        .login-menu summary::after {
            content: " ▾";
        }

        .login-menu summary:hover,
        .login-menu[open] summary {
            background: #2563eb;
            border-color: #60a5fa;
        }

        .login-dropdown {
            position: absolute;
            top: calc(100% + 8px);
            right: 0;
            z-index: 1000;
            min-width: 170px;
            padding: 6px;
            background: white;
            border: 1px solid #e2e8f0;
            border-radius: 9px;
            box-shadow: 0 8px 24px rgba(15, 23, 42, 0.18);
        }

        .login-dropdown a {
            display: block;
            padding: 11px 13px;
            border-radius: 6px;
            color: #1e293b;
            text-decoration: none;
            font-size: 14px;
        }

        .login-dropdown a:hover {
            background: #eff6ff;
            color: #1d4ed8;
        }

        /* CONTENIDO PRINCIPAL */

        .main {
            width: 92%;
            max-width: 1400px;
            margin: 32px auto;
        }

        .intro {
            margin-bottom: 24px;
        }

        .intro h1 {
            margin: 0 0 8px;
            color: #102a43;
            font-size: 30px;
        }

        .intro p {
            margin: 0;
            color: #64748b;
            line-height: 1.6;
        }

        /* SELECTOR DE AEROPUERTO */

        .airport-selector {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 20px;
            flex-wrap: wrap;
            margin-bottom: 28px;
            padding: 24px;
            background: white;
            border: 1px solid #e2e8f0;
            border-radius: 12px;
            box-shadow: 0 4px 14px rgba(15, 23, 42, 0.04);
        }

        .selector-text h2 {
            margin: 0 0 6px;
            color: #102a43;
            font-size: 18px;
        }

        .selector-text p {
            margin: 0;
            color: #64748b;
            font-size: 14px;
        }

        .selector-controls {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .airport-dropdown {
            min-width: 220px;
            max-width: 100%;
            padding: 11px 14px;
            border: 1px solid #cbd5e1;
            border-radius: 8px;
            background: white;
            color: #1e293b;
            font-size: 14px;
        }

        .airport-dropdown:focus {
            outline: 2px solid #93c5fd;
            border-color: #2563eb;
        }

        .tower-icon {
            width: 28px;
            height: 28px;
            object-fit: contain;
            flex-shrink: 0;
        }

        /* PANELES DE VUELOS */

        .flight-panels {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            align-items: start;
            gap: 24px;
        }

        .flight-card {
            min-width: 0;
            overflow-x: auto;
            background: white;
            border: 1px solid #e2e8f0;
            border-radius: 12px;
            box-shadow: 0 4px 14px rgba(15, 23, 42, 0.04);
        }

        .flight-heading {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 20px 22px;
            color: white;
            background: #1d4ed8;
        }

        .flight-heading.arrivals {
            background: #0f766e;
        }

        .flight-heading img {
            width: 26px;
            height: 26px;
            object-fit: contain;
            flex-shrink: 0;
            filter: brightness(0) invert(1);
        }

        .flight-heading h2 {
            margin: 0;
            font-size: 19px;
        }

        .flight-description {
            margin: 0;
            padding: 15px 22px 0;
            color: #64748b;
            font-size: 13px;
            line-height: 1.5;
        }

        /* TABLAS */

        .flight-grid {
            width: calc(100% - 32px);
            margin: 16px;
            border-collapse: collapse;
            font-size: 13px;
        }

        .flight-grid th {
            padding: 12px 10px;
            text-align: left;
            color: white;
            background: #334155;
            font-weight: bold;
            white-space: nowrap;
        }

        .flight-grid td {
            padding: 12px 10px;
            border-bottom: 1px solid #e2e8f0;
            color: #334155;
        }

        .flight-grid tr:nth-child(even) td {
            background: #f8fafc;
        }

        .flight-grid tr:hover td {
            background: #eff6ff;
        }

        /* MENSAJES */

        .message {
            display: block;
            margin: 20px 0;
            padding: 12px 16px;
            border-radius: 8px;
            overflow-wrap: anywhere;
        }

        /* IMAGEN INFERIOR */

        .banner {
            margin-top: 28px;
            overflow: hidden;
            border-radius: 12px;
            background: #dbeafe;
        }

        .banner img {
            display: block;
            width: 100%;
            max-height: 230px;
            object-fit: cover;
            object-position: center;
        }

        /* PIE DE PAGINA */

        .footer {
            padding: 22px;
            text-align: center;
            color: #64748b;
            font-size: 12px;
        }

        /* DISEÑO RESPONSIVE */

        @media (max-width: 800px) {
            .flight-panels {
                grid-template-columns: 1fr;
            }

            .main {
                width: 94%;
                margin-top: 24px;
            }

            .intro h1 {
                font-size: 25px;
            }
        }

        @media (max-width: 520px) {
            .topbar {
                padding: 18px 5%;
            }

            .brand {
                font-size: 20px;
            }

            .airport-selector {
                padding: 18px;
            }

            .selector-controls {
                width: 100%;
            }

            .airport-dropdown {
                width: 100%;
                min-width: 0;
            }

            .flight-heading {
                padding: 16px;
            }

            .flight-grid {
                width: calc(100% - 20px);
                margin: 10px;
                font-size: 12px;
            }

            .flight-grid th,
            .flight-grid td {
                padding: 9px 7px;
            }

            .banner img {
                max-height: 160px;
            }
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <header class="topbar">
            <div class="brand">
                Gestión de Aeropuertos
                <small>Información de vuelos</small>
            </div>

            <div class="menu-area">
                <details class="login-menu">
                    <summary>Ingreso</summary>
                    <div class="login-dropdown">
                        <a href="LogeoCliente.aspx">Cliente</a>
                        <a href="LogeoEmpleado.aspx">Empleado</a>
                    </div>
                </details>
            </div>
        </header>

        <main class="main">

            <section class="intro">
                <h1>Estado de vuelos</h1>
                <p>
                    Consultá las próximas partidas y arribos seleccionando
                    el aeropuerto que te interesa.
                </p>
            </section>

            <section class="airport-selector">
                <div class="selector-text">
                    <h2>Seleccionar aeropuerto</h2>
                    <p>Elegí un aeropuerto para consultar sus vuelos.</p>
                </div>

                <div class="selector-controls">
                    <asp:DropDownList ID="ddlAeropuerto" runat="server"
                        CssClass="airport-dropdown"
                        AutoPostBack="True"
                        OnSelectedIndexChanged="ddlAeropuerto_SelectedIndexChanged">
                    </asp:DropDownList>

                    <asp:Image ID="Image2" runat="server"
                        CssClass="tower-icon"
                        AlternateText="Torre de control"
                        ImageUrl="~/Img/tower.png.png" />
                </div>
            </section>

            <section class="flight-panels">

                <article class="flight-card">
                    <div class="flight-heading">
                        <asp:Image ID="Image3" runat="server"
                            ImageUrl="~/Img/PARTIDAS.png"
                            AlternateText="Partidas" />
                        <h2>Partidas</h2>
                    </div>

                    <p class="flight-description">
                        Próximos vuelos que salen de este aeropuerto.
                    </p>

                    <asp:GridView ID="gvPartidas" runat="server"
                        CssClass="flight-grid"
                        CellPadding="4"
                        GridLines="None"
                        AutoGenerateColumns="False"
                        EmptyDataText="No hay partidas disponibles para mostrar."
                        UseAccessibleHeader="true">
                        <Columns>
                            <asp:BoundField DataField="FechaSalida"
                                HeaderText="Fecha"
                                DataFormatString="{0:dd/MM/yyyy}" />
                            <asp:BoundField DataField="FechaSalida"
                                HeaderText="Hora"
                                DataFormatString="{0:HH:mm}" />
                            <asp:BoundField DataField="AeroLlegada.Ciudad.Nombre"
                                HeaderText="Ciudad" />
                            <asp:BoundField DataField="AeroLlegada.Ciudad.Pais"
                                HeaderText="País" />
                        </Columns>
                    </asp:GridView>
                </article>

                <article class="flight-card">
                    <div class="flight-heading arrivals">
                        <asp:Image ID="Image4" runat="server"
                            ImageUrl="~/Img/arribo.png"
                            AlternateText="Arribos" />
                        <h2>Arribos</h2>
                    </div>

                    <p class="flight-description">
                        Próximos vuelos que llegan a este aeropuerto.
                    </p>

                    <asp:GridView ID="gvArribos" runat="server"
                        CssClass="flight-grid"
                        CellPadding="4"
                        GridLines="None"
                        AutoGenerateColumns="False"
                        EmptyDataText="No hay arribos disponibles para mostrar."
                        UseAccessibleHeader="true">
                        <Columns>
                            <asp:BoundField DataField="FechaLlegada"
                                HeaderText="Fecha"
                                DataFormatString="{0:dd/MM/yyyy}" />
                            <asp:BoundField DataField="FechaLlegada"
                                HeaderText="Hora"
                                DataFormatString="{0:HH:mm}" />
                            <asp:BoundField DataField="AeroSalida.Ciudad.Nombre"
                                HeaderText="Ciudad" />
                            <asp:BoundField DataField="AeroSalida.Ciudad.Pais"
                                HeaderText="País" />
                        </Columns>
                    </asp:GridView>
                </article>

            </section>

            <asp:Label ID="lblError" runat="server"
                CssClass="message"
                role="status"
                EnableViewState="false">
            </asp:Label>

            <div class="banner">
                <asp:Image ID="Image1" runat="server"
                    ImageUrl="~/Img/avion 3.png"
                    AlternateText="Avión" />
            </div>

        </main>

        <footer class="footer">
            Sistema de Gestión de Aeropuertos
        </footer>

    </form>
</body>
</html>
