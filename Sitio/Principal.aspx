
<%@ Page Title="Panel principal" Language="C#" MasterPageFile="~/MPEmpleado.master" AutoEventWireup="true" CodeFile="Principal.aspx.cs" Inherits="Principal" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .principal-page {
            width: 100%;
        }

        .principal-hero {
            padding: 34px;
            border-radius: 14px;
            background: linear-gradient(135deg, #102a43, #1d4ed8);
            color: #ffffff;
            box-shadow: 0 8px 22px rgba(15, 42, 67, 0.12);
        }

        .principal-hero .eyebrow {
            margin: 0 0 12px;
            color: #bfdbfe;
            font-size: 12px;
            font-weight: bold;
            letter-spacing: 1.5px;
            text-transform: uppercase;
        }

        .principal-hero h2 {
            margin: 0 0 12px;
            font-size: 30px;
            line-height: 1.3;
        }

        .principal-hero p {
            max-width: 650px;
            margin: 0;
            color: #e2e8f0;
            font-size: 15px;
            line-height: 1.7;
        }

        .principal-section {
            margin-top: 32px;
        }

        .principal-section h3 {
            margin: 0 0 8px;
            color: #102a43;
            font-size: 21px;
        }

        .principal-section-description {
            margin: 0 0 20px;
            color: #64748b;
            font-size: 14px;
            line-height: 1.6;
        }

        .principal-grid {
            display: grid;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 18px;
        }

        .principal-card {
            display: block;
            min-width: 0;
            padding: 22px;
            border: 1px solid #e2e8f0;
            border-radius: 12px;
            background: #ffffff;
            color: inherit;
            text-decoration: none;
            box-shadow: 0 3px 12px rgba(15, 23, 42, 0.04);
            transition: transform 0.2s ease, box-shadow 0.2s ease,
                        border-color 0.2s ease;
        }

        .principal-card:hover {
            transform: translateY(-3px);
            border-color: #93c5fd;
            box-shadow: 0 8px 20px rgba(15, 23, 42, 0.08);
        }

        .principal-card-icon {
            display: flex;
            align-items: center;
            justify-content: center;
            width: 44px;
            height: 44px;
            margin-bottom: 17px;
            border-radius: 10px;
            background: #eff6ff;
            color: #1d4ed8;
            font-size: 22px;
            font-weight: bold;
        }

        .principal-card h4 {
            margin: 0 0 9px;
            color: #102a43;
            font-size: 16px;
        }

        .principal-card p {
            margin: 0;
            color: #64748b;
            font-size: 13px;
            line-height: 1.6;
        }

        .principal-card-link {
            display: inline-block;
            margin-top: 17px;
            color: #1d4ed8;
            font-size: 13px;
            font-weight: bold;
        }

        .principal-footer-note {
            margin-top: 28px;
            padding: 17px 20px;
            border: 1px solid #e2e8f0;
            border-radius: 10px;
            background: #ffffff;
            color: #64748b;
            font-size: 13px;
            line-height: 1.6;
        }

        @media (max-width: 900px) {
            .principal-grid {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }
        }

        @media (max-width: 600px) {
            .principal-hero {
                padding: 25px 20px;
            }

            .principal-hero h2 {
                font-size: 25px;
            }

            .principal-grid {
                grid-template-columns: 1fr;
                gap: 13px;
            }

            .principal-card {
                padding: 19px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

    <div class="principal-page">

        <section class="principal-hero">
            <p class="eyebrow">Administración</p>

            <h2>Bienvenido al panel de gestión</h2>

            <p>
                Desde este espacio podés acceder a las distintas secciones
                del sistema para administrar clientes, ciudades, aeropuertos,
                vuelos y ventas de pasajes.
            </p>
        </section>

        <section class="principal-section">
            <h3>Accesos rápidos</h3>

            <p class="principal-section-description">
                Seleccioná el área que querés administrar.
            </p>

            <div class="principal-grid">

                <a href="<%= ResolveUrl("~/Clientes.aspx") %>"
                   class="principal-card">
                    <div class="principal-card-icon">♙</div>
                    <h4>Clientes</h4>
                    <p>
                        Consultá y administrá los datos de los clientes
                        registrados en el sistema.
                    </p>
                    <span class="principal-card-link">Ir a clientes →</span>
                </a>

                <a href="<%= ResolveUrl("~/Ciudades.aspx") %>"
                   class="principal-card">
                    <div class="principal-card-icon">⌖</div>
                    <h4>Ciudades</h4>
                    <p>
                        Gestioná las ciudades y los países asociados
                        a los destinos del sistema.
                    </p>
                    <span class="principal-card-link">Ir a ciudades →</span>
                </a>

                <a href="<%= ResolveUrl("~/Aeropuerto.aspx") %>"
                   class="principal-card">
                    <div class="principal-card-icon">✈</div>
                    <h4>Aeropuertos</h4>
                    <p>
                        Administrá los aeropuertos, sus direcciones,
                        impuestos y ciudades asociadas.
                    </p>
                    <span class="principal-card-link">Ir a aeropuertos →</span>
                </a>

                <a href="<%= ResolveUrl("~/Vuelos.aspx") %>"
                   class="principal-card">
                    <div class="principal-card-icon">⇄</div>
                    <h4>Vuelos</h4>
                    <p>
                        Accedé a la gestión de los vuelos y sus
                        respectivos datos operativos.
                    </p>
                    <span class="principal-card-link">Ir a vuelos →</span>
                </a>

                <a href="<%= ResolveUrl("~/VentaPasajes.aspx") %>"
                   class="principal-card">
                    <div class="principal-card-icon">▤</div>
                    <h4>Venta de pasajes</h4>
                    <p>
                        Accedé a la sección destinada a la gestión
                        de las ventas de pasajes.
                    </p>
                    <span class="principal-card-link">Ir a pasajes →</span>
                </a>

            </div>
        </section>

        <div class="principal-footer-note">
            <strong>Gestión de Aeropuertos</strong> ·
            Utilizá el menú de navegación o los accesos rápidos
            para trabajar con los módulos del sistema.
        </div>

    </div>

</asp:Content>
