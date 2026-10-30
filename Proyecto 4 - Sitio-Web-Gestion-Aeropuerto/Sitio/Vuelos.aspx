
<%@ Page Title="Gestión de vuelos" Language="C#" MasterPageFile="~/MPEmpleado.master" AutoEventWireup="true" CodeFile="Vuelos.aspx.cs" Inherits="Vuelos" MaintainScrollPositionOnPostBack="true"%>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .flights-page {
            width: 100%;
        }

        .flights-heading {
            margin-bottom: 24px;
        }

        .flights-heading h2 {
            margin: 0 0 8px;
            color: #102a43;
            font-size: 27px;
        }

        .flights-heading p {
            margin: 0;
            color: #64748b;
            font-size: 14px;
            line-height: 1.6;
        }

        .flights-card {
            max-width: 950px;
            margin: 0 auto;
            padding: 30px;
            border: 1px solid #e2e8f0;
            border-radius: 12px;
            background: #ffffff;
            box-shadow: 0 4px 14px rgba(15, 23, 42, 0.05);
        }

        .flights-card-title {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 26px;
            padding-bottom: 20px;
            border-bottom: 1px solid #e2e8f0;
        }

        .flights-card-title img {
            width: 40px;
            height: 40px;
            object-fit: contain;
        }

        .flights-card-title h3 {
            margin: 0;
            color: #102a43;
            font-size: 19px;
        }

        .flights-card-title p {
            margin: 5px 0 0;
            color: #64748b;
            font-size: 13px;
        }

        .flight-section {
            margin-top: 26px;
            padding: 22px;
            border: 1px solid #e2e8f0;
            border-radius: 10px;
            background: #ffffff;
        }

        .flight-section:first-of-type {
            margin-top: 0;
        }

        .flight-section-heading {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 20px;
        }

        .flight-section-number {
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
            width: 30px;
            height: 30px;
            border-radius: 8px;
            background: #eff6ff;
            color: #1d4ed8;
            font-size: 14px;
            font-weight: bold;
        }

        .flight-section-heading h4 {
            margin: 0;
            color: #102a43;
            font-size: 16px;
        }

        .flight-fields {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 20px;
        }

        .flight-field {
            min-width: 0;
        }

        .flight-field label,
        .flight-field-label {
            display: block;
            margin-bottom: 8px;
            color: #334155;
            font-size: 13px;
            font-weight: bold;
        }

        .flight-input {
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

        .flight-input:focus {
            outline: 2px solid #bfdbfe;
            border-color: #2563eb;
        }

        .flight-input:disabled,
        .flight-input[readonly] {
            background: #f1f5f9;
            color: #64748b;
            cursor: not-allowed;
        }

        .flight-airport-search {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
        }

        .flight-airport-search .flight-input {
            flex: 1;
            min-width: 100px;
        }

        .flight-airport-info {
            display: block;
            margin-top: 10px;
            color: #475569;
            font-size: 13px;
            line-height: 1.6;
            overflow-wrap: anywhere;
        }

        .flight-button {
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

        .flight-button:hover {
            background: #1e40af;
        }

        .flight-button:disabled {
            background: #cbd5e1;
            color: #64748b;
            cursor: not-allowed;
        }

        .flight-button-secondary {
            background: #475569;
        }

        .flight-button-secondary:hover {
            background: #334155;
        }

        .flight-button-success {
            background: #0f766e;
        }

        .flight-button-success:hover {
            background: #115e59;
        }

        .flight-button-light {
            border: 1px solid #cbd5e1;
            background: #ffffff;
            color: #334155;
        }

        .flight-button-light:hover {
            background: #f1f5f9;
        }

        .flight-actions {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            margin-top: 26px;
            padding-top: 22px;
            border-top: 1px solid #e2e8f0;
        }

        .flight-message {
            display: block;
            margin-top: 20px;
            font-size: 14px;
            line-height: 1.6;
            overflow-wrap: anywhere;
        }

        @media (max-width: 650px) {
            .flights-heading h2 {
                font-size: 23px;
            }

            .flights-card {
                padding: 22px 16px;
            }

            .flight-section {
                padding: 18px 14px;
            }

            .flight-fields {
                grid-template-columns: 1fr;
                gap: 17px;
            }

            .flight-airport-search .flight-input {
                flex-basis: 100%;
            }

            .flight-actions {
                gap: 8px;
            }

            .flight-button {
                padding: 10px 12px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

    <div class="flights-page">

        <div class="flights-heading">
            <h2>Gestión de vuelos</h2>
            <p>
                Registrá vuelos indicando sus fechas, horarios, aeropuertos,
                precio y cantidad de asientos.
            </p>
        </div>

        <section class="flights-card">

            <div class="flights-card-title">
                <asp:Image
                    ID="Image2"
                    runat="server"
                    ImageUrl="~/Img/destinos.png"
                    AlternateText="Vuelos y destinos" />

                <div>
                    <h3>Alta de vuelo</h3>
                    <p>Completá los datos del nuevo vuelo</p>
                </div>
            </div>

            <section class="flight-section">
                <div class="flight-section-heading">
                    <span class="flight-section-number">1</span>
                    <h4>Información de salida</h4>
                </div>

                <div class="flight-fields">
                    <div class="flight-field">
                        <asp:Label
                            ID="LabelFechaSal"
                            runat="server"
                            CssClass="flight-field-label"
                            AssociatedControlID="txtFechaSal"
                            Text="Fecha de salida" />

                        <asp:TextBox
                            ID="txtFechaSal"
                            runat="server"
                            CssClass="flight-input" />
                    </div>

                    <div class="flight-field">
                        <asp:Label
                            ID="LabelHoraSal"
                            runat="server"
                            CssClass="flight-field-label"
                            AssociatedControlID="txtHoraSal"
                            Text="Hora de salida" />

                        <asp:TextBox
                            ID="txtHoraSal"
                            runat="server"
                            CssClass="flight-input" />
                    </div>

                    <div class="flight-field">
                        <asp:Label
                            ID="LabelAeroSal"
                            runat="server"
                            CssClass="flight-field-label"
                            AssociatedControlID="txtAeroSal"
                            Text="Código del aeropuerto de salida" />

                        <div class="flight-airport-search">
                            <asp:TextBox
                                ID="txtAeroSal"
                                runat="server"
                                CssClass="flight-input" />

                            <asp:Button
                                ID="btnBSalida"
                                runat="server"
                                Text="Buscar"
                                CssClass="flight-button"
                                OnClick="btnBSalida_Click" />

                            <asp:Button
                                ID="btnCambiarP"
                                runat="server"
                                Text="Cambiar"
                                CssClass="flight-button flight-button-secondary"
                                OnClick="btnCambiarP_Click" />
                        </div>

                        <asp:Label
                            ID="lblSalida"
                            runat="server"
                            CssClass="flight-airport-info" />
                    </div>
                </div>
            </section>

            <section class="flight-section">
                <div class="flight-section-heading">
                    <span class="flight-section-number">2</span>
                    <h4>Información de llegada</h4>
                </div>

                <div class="flight-fields">
                    <div class="flight-field">
                        <asp:Label
                            ID="LabelFechaLleg"
                            runat="server"
                            CssClass="flight-field-label"
                            AssociatedControlID="txtFechaLleg"
                            Text="Fecha de llegada" />

                        <asp:TextBox
                            ID="txtFechaLleg"
                            runat="server"
                            CssClass="flight-input" />
                    </div>

                    <div class="flight-field">
                        <asp:Label
                            ID="LabelHoraLleg"
                            runat="server"
                            CssClass="flight-field-label"
                            AssociatedControlID="txtHoraLleg"
                            Text="Hora de llegada" />

                        <asp:TextBox
                            ID="txtHoraLleg"
                            runat="server"
                            CssClass="flight-input" />
                    </div>

                    <div class="flight-field">
                        <asp:Label
                            ID="LabelAeroLleg"
                            runat="server"
                            CssClass="flight-field-label"
                            AssociatedControlID="txtAeroLleg"
                            Text="Código del aeropuerto de llegada" />

                        <div class="flight-airport-search">
                            <asp:TextBox
                                ID="txtAeroLleg"
                                runat="server"
                                CssClass="flight-input" />

                            <asp:Button
                                ID="btnBLlegada"
                                runat="server"
                                Text="Buscar"
                                CssClass="flight-button"
                                OnClick="btnBLlegada_Click" />

                            <asp:Button
                                ID="btnCambiarLl"
                                runat="server"
                                Text="Cambiar"
                                CssClass="flight-button flight-button-secondary"
                                OnClick="btnCambiarLl_Click" />
                        </div>

                        <asp:Label
                            ID="lblLlegada"
                            runat="server"
                            CssClass="flight-airport-info" />
                    </div>
                </div>
            </section>

            <section class="flight-section">
                <div class="flight-section-heading">
                    <span class="flight-section-number">3</span>
                    <h4>Detalles del vuelo</h4>
                </div>

                <div class="flight-fields">
                    <div class="flight-field">
                        <asp:Label
                            ID="LabelPrecio"
                            runat="server"
                            CssClass="flight-field-label"
                            AssociatedControlID="txtPrecio"
                            Text="Precio del vuelo" />

                        <asp:TextBox
                            ID="txtPrecio"
                            runat="server"
                            CssClass="flight-input" />
                    </div>

                    <div class="flight-field">
                        <asp:Label
                            ID="LabelAsientos"
                            runat="server"
                            CssClass="flight-field-label"
                            AssociatedControlID="txtCantAsientos"
                            Text="Cantidad de asientos" />

                        <asp:TextBox
                            ID="txtCantAsientos"
                            runat="server"
                            CssClass="flight-input"
                            TextMode="Number" />
                    </div>
                </div>
            </section>

            <div class="flight-actions">
                <asp:Button
                    ID="btnAgregar"
                    runat="server"
                    Text="Registrar vuelo"
                    CssClass="flight-button flight-button-success"
                    OnClick="btnAgregar_Click" />

                <asp:Button
                    ID="btnLimpiar"
                    runat="server"
                    Text="Limpiar campos"
                    CssClass="flight-button flight-button-light"
                    OnClick="btnLimpiar_Click" />
            </div>

            <asp:Label
                ID="lblError"
                runat="server"
                CssClass="flight-message"
                role="status" />

        </section>
    </div>

</asp:Content>
