
<%@ Page Title="Venta de pasajes" Language="C#" MasterPageFile="~/MPEmpleado.master" AutoEventWireup="true" CodeFile="VentaPasajes.aspx.cs" Inherits="VentaPasajes" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .ticket-page {
            width: 100%;
        }

        .ticket-heading {
            margin-bottom: 24px;
        }

        .ticket-heading h2 {
            margin: 0 0 8px;
            color: #102a43;
            font-size: 27px;
        }

        .ticket-heading p {
            margin: 0;
            color: #64748b;
            font-size: 14px;
            line-height: 1.6;
        }

        .ticket-card {
            max-width: 850px;
            margin: 0 auto;
            padding: 30px;
            border: 1px solid #e2e8f0;
            border-radius: 12px;
            background: #ffffff;
            box-shadow: 0 4px 14px rgba(15, 23, 42, 0.05);
        }

        .ticket-card-title {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 26px;
            padding-bottom: 20px;
            border-bottom: 1px solid #e2e8f0;
        }

        .ticket-card-title img {
            width: 40px;
            height: 40px;
            object-fit: contain;
        }

        .ticket-card-title h3 {
            margin: 0;
            color: #102a43;
            font-size: 19px;
        }

        .ticket-card-title p {
            margin: 5px 0 0;
            color: #64748b;
            font-size: 13px;
        }

        .ticket-section {
            margin-top: 25px;
        }

        .ticket-section:first-of-type {
            margin-top: 0;
        }

        .ticket-section-title {
            margin: 0 0 16px;
            color: #102a43;
            font-size: 16px;
        }

        .ticket-fields {
            display: grid;
            grid-template-columns: minmax(0, 1fr) minmax(0, 1fr);
            gap: 20px;
        }

        .ticket-field {
            min-width: 0;
        }

        .ticket-field label,
        .ticket-field-label {
            display: block;
            margin-bottom: 8px;
            color: #334155;
            font-size: 13px;
            font-weight: bold;
        }

        .ticket-input {
            display: block;
            box-sizing: border-box;
            width: 100%;
            min-height: 42px;
            padding: 10px 12px;
            border: 1px solid #cbd5e1;
            border-radius: 7px;
            background: #ffffff;
            color: #1e293b;
            font-family: Arial, Helvetica, sans-serif;
            font-size: 14px;
        }

        .ticket-input:focus {
            outline: 2px solid #bfdbfe;
            border-color: #2563eb;
        }

        .ticket-input:disabled {
            background: #f1f5f9;
            color: #64748b;
            cursor: not-allowed;
        }

        .ticket-search {
            display: flex;
            flex-wrap: wrap;
            align-items: stretch;
            gap: 8px;
        }

        .ticket-search .ticket-input {
            flex: 1;
            min-width: 100px;
        }

        .ticket-button {
            min-height: 40px;
            padding: 10px 15px;
            border: none;
            border-radius: 7px;
            background: #1d4ed8;
            color: #ffffff;
            font-family: Arial, Helvetica, sans-serif;
            font-size: 13px;
            font-weight: bold;
            cursor: pointer;
            transition: background 0.2s ease;
        }

        .ticket-button:hover {
            background: #1e40af;
        }

        .ticket-button:disabled {
            background: #cbd5e1;
            color: #64748b;
            cursor: not-allowed;
        }

        .ticket-button-secondary {
            background: #475569;
        }

        .ticket-button-secondary:hover {
            background: #334155;
        }

        .ticket-button-success {
            background: #0f766e;
        }

        .ticket-button-success:hover {
            background: #115e59;
        }

        .ticket-button-light {
            border: 1px solid #cbd5e1;
            background: #ffffff;
            color: #334155;
        }

        .ticket-button-light:hover {
            background: #f1f5f9;
        }

        .ticket-selection-info {
            display: block;
            margin-top: 10px;
            color: #475569;
            font-size: 13px;
            line-height: 1.6;
            overflow-wrap: anywhere;
        }

        .ticket-price-panel {
            margin-top: 25px;
            padding: 20px;
            border: 1px solid #bfdbfe;
            border-radius: 10px;
            background: #eff6ff;
        }

        .ticket-price-panel .ticket-field-label {
            color: #1e40af;
        }

        .ticket-price-panel .ticket-input {
            border-color: #bfdbfe;
            background: #ffffff;
            font-size: 18px;
            font-weight: bold;
        }

        .ticket-actions {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            margin-top: 28px;
            padding-top: 22px;
            border-top: 1px solid #e2e8f0;
        }

        .ticket-message {
            display: block;
            margin-top: 20px;
            font-size: 14px;
            line-height: 1.6;
            overflow-wrap: anywhere;
        }

        @media (max-width: 600px) {
            .ticket-heading h2 {
                font-size: 23px;
            }

            .ticket-card {
                padding: 22px 16px;
            }

            .ticket-fields {
                grid-template-columns: 1fr;
                gap: 17px;
            }

            .ticket-search .ticket-input {
                flex-basis: 100%;
            }

            .ticket-actions {
                gap: 8px;
            }

            .ticket-button {
                padding: 10px 12px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

    <div class="ticket-page">

        <div class="ticket-heading">
            <h2>Venta de pasajes</h2>
            <p>
                Seleccioná el vuelo y el cliente para registrar una nueva venta.
            </p>
        </div>

        <section class="ticket-card">

            <div class="ticket-card-title">
                <asp:Image
                    ID="Image2"
                    runat="server"
                    ImageUrl="~/Img/tickets-airline_9586007.png"
                    AlternateText="Pasajes aéreos" />

                <div>
                    <h3>Registrar venta</h3>
                    <p>Selección de vuelo, cliente y precio del pasaje</p>
                </div>
            </div>

            <div class="ticket-section">
                <h4 class="ticket-section-title">1. Vuelo</h4>

                <div class="ticket-fields">
                    <div class="ticket-field">
                        <asp:Label
                            ID="LabelVuelo"
                            runat="server"
                            CssClass="ticket-field-label"
                            AssociatedControlID="txtVuelo"
                            Text="Código del vuelo" />

                        <div class="ticket-search">
                            <asp:TextBox
                                ID="txtVuelo"
                                runat="server"
                                CssClass="ticket-input" />

                            <asp:Button
                                ID="btnBuscarV"
                                runat="server"
                                Text="Buscar"
                                CssClass="ticket-button"
                                OnClick="btnVuelo_Click" />

                            <asp:Button
                                ID="btnCambiarV"
                                runat="server"
                                Text="Cambiar"
                                CssClass="ticket-button ticket-button-secondary"
                                OnClick="btnCambiarV_Click" />
                        </div>

                        <asp:Label
                            ID="LblVuelo"
                            runat="server"
                            CssClass="ticket-selection-info" />
                    </div>
                </div>
            </div>

            <div class="ticket-section">
                <h4 class="ticket-section-title">2. Cliente</h4>

                <div class="ticket-fields">
                    <div class="ticket-field">
                        <asp:Label
                            ID="LabelCliente"
                            runat="server"
                            CssClass="ticket-field-label"
                            AssociatedControlID="txtCliente"
                            Text="Número de pasaporte" />

                        <div class="ticket-search">
                            <asp:TextBox
                                ID="txtCliente"
                                runat="server"
                                CssClass="ticket-input" />

                            <asp:Button
                                ID="btnBuscarC"
                                runat="server"
                                Text="Buscar"
                                CssClass="ticket-button"
                                OnClick="btnCliente_Click" />

                            <asp:Button
                                ID="btnCambiarC"
                                runat="server"
                                Text="Cambiar"
                                CssClass="ticket-button ticket-button-secondary"
                                OnClick="btnCambiarC_Click" />
                        </div>

                        <asp:Label
                            ID="LblCliente"
                            runat="server"
                            CssClass="ticket-selection-info" />
                    </div>
                </div>
            </div>

            <div class="ticket-price-panel">
                <asp:Label
                    ID="LabelPrecio"
                    runat="server"
                    CssClass="ticket-field-label"
                    AssociatedControlID="txtPrecio"
                    Text="Precio calculado del pasaje" />

                <asp:TextBox
                    ID="txtPrecio"
                    runat="server"
                    CssClass="ticket-input"
                    ReadOnly="true" />
            </div>

            <div class="ticket-actions">
                <asp:Button
                    ID="btnAgregar"
                    runat="server"
                    Text="Registrar venta"
                    CssClass="ticket-button ticket-button-success"
                    OnClick="btnAgregar_Click" />

                <asp:Button
                    ID="btnLimpiar"
                    runat="server"
                    Text="Limpiar campos"
                    CssClass="ticket-button ticket-button-light"
                    OnClick="btnLimpiar_Click" />
            </div>

            <asp:Label
                ID="LblError"
                runat="server"
                CssClass="ticket-message"
                role="status" />

        </section>
    </div>

</asp:Content>
