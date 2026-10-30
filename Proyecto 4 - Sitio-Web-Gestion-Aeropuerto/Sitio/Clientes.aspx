
<%@ Page Title="Mantenimiento de clientes" Language="C#" MasterPageFile="~/MPEmpleado.master" AutoEventWireup="true" CodeFile="Clientes.aspx.cs" Inherits="Clientes" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .clients-page {
            width: 100%;
        }

        .clients-heading {
            margin-bottom: 24px;
        }

        .clients-heading h2 {
            margin: 0 0 8px;
            color: #102a43;
            font-size: 27px;
        }

        .clients-heading p {
            margin: 0;
            color: #64748b;
            font-size: 14px;
            line-height: 1.6;
        }

        .clients-card {
            max-width: 780px;
            margin: 0 auto;
            padding: 30px;
            border: 1px solid #e2e8f0;
            border-radius: 12px;
            background: #ffffff;
            box-shadow: 0 4px 14px rgba(15, 23, 42, 0.05);
        }

        .clients-card-title {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 26px;
            padding-bottom: 20px;
            border-bottom: 1px solid #e2e8f0;
        }

        .clients-card-title img {
            width: 38px;
            height: 38px;
            object-fit: contain;
        }

        .clients-card-title h3 {
            margin: 0;
            color: #102a43;
            font-size: 19px;
        }

        .clients-card-title p {
            margin: 5px 0 0;
            color: #64748b;
            font-size: 13px;
        }

        .clients-fields {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 20px;
        }

        .clients-field {
            min-width: 0;
        }

        .clients-field label,
        .clients-field-label {
            display: block;
            margin-bottom: 8px;
            color: #334155;
            font-size: 13px;
            font-weight: bold;
        }

        .clients-input {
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

        .clients-input:focus {
            outline: 2px solid #bfdbfe;
            border-color: #2563eb;
        }

        .clients-input:disabled {
            background: #f1f5f9;
            color: #64748b;
            cursor: not-allowed;
        }

        .clients-search {
            display: flex;
            align-items: stretch;
            gap: 8px;
        }

        .clients-search .clients-input {
            flex: 1;
            min-width: 0;
        }

        .clients-actions {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            margin-top: 28px;
            padding-top: 22px;
            border-top: 1px solid #e2e8f0;
        }

        .clients-button {
            min-height: 40px;
            padding: 10px 17px;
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

        .clients-button:hover {
            background: #1e40af;
        }

        .clients-button:disabled {
            background: #cbd5e1;
            color: #64748b;
            cursor: not-allowed;
        }

        .clients-button-secondary {
            background: #475569;
        }

        .clients-button-secondary:hover {
            background: #334155;
        }

        .clients-button-success {
            background: #0f766e;
        }

        .clients-button-success:hover {
            background: #115e59;
        }

        .clients-button-danger {
            background: #b91c1c;
        }

        .clients-button-danger:hover {
            background: #991b1b;
        }

        .clients-button-light {
            border: 1px solid #cbd5e1;
            background: #ffffff;
            color: #334155;
        }

        .clients-button-light:hover {
            background: #f1f5f9;
        }

        .clients-message {
            display: block;
            margin-top: 20px;
            font-size: 14px;
            line-height: 1.6;
            overflow-wrap: anywhere;
        }

        @media (max-width: 600px) {
            .clients-heading h2 {
                font-size: 23px;
            }

            .clients-card {
                padding: 22px 16px;
            }

            .clients-fields {
                grid-template-columns: 1fr;
                gap: 17px;
            }

            .clients-actions {
                gap: 8px;
            }

            .clients-button {
                padding: 10px 12px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="clients-page">

        <div class="clients-heading">
            <h2>Gestión de clientes</h2>
            <p>
                Buscá un cliente por su pasaporte o registrá uno nuevo.
                También podés modificar o eliminar registros existentes.
            </p>
        </div>

        <section class="clients-card">

            <div class="clients-card-title">
                <asp:Image
                    ID="Image2"
                    runat="server"
                    ImageUrl="~/Img/usuario.png"
                    AlternateText="Cliente" />

                <div>
                    <h3>Mantenimiento de clientes</h3>
                    <p>Datos personales y de acceso del cliente</p>
                </div>
            </div>

            <div class="clients-fields">

                <div class="clients-field">
                    <asp:Label
                        ID="LabelPasaporte"
                        runat="server"
                        CssClass="clients-field-label"
                        AssociatedControlID="txtPasaporte"
                        Text="Número de pasaporte" />

                    <asp:TextBox
                        ID="txtPasaporte"
                        runat="server"
                        CssClass="clients-input" />
                </div>

                <div class="clients-field">
                    <span class="clients-field-label">Buscar cliente</span>

                    <asp:Button
                        ID="btnBuscar"
                        runat="server"
                        Text="Buscar por pasaporte"
                        CssClass="clients-button clients-button-secondary"
                        OnClick="btnBuscar_Click" />
                </div>

                <div class="clients-field">
                    <asp:Label
                        ID="LabelNombre"
                        runat="server"
                        CssClass="clients-field-label"
                        AssociatedControlID="txtNombre"
                        Text="Nombre completo" />

                    <asp:TextBox
                        ID="txtNombre"
                        runat="server"
                        CssClass="clients-input" />
                </div>

                <div class="clients-field">
                    <asp:Label
                        ID="LabelTarjeta"
                        runat="server"
                        CssClass="clients-field-label"
                        AssociatedControlID="txtTarjeta"
                        Text="Número de tarjeta" />

                    <asp:TextBox
                        ID="txtTarjeta"
                        runat="server"
                        CssClass="clients-input" />
                </div>

                <div class="clients-field">
                    <asp:Label
                        ID="LabelContraseña"
                        runat="server"
                        CssClass="clients-field-label"
                        AssociatedControlID="txtContraseña"
                        Text="Contraseña" />

                    <asp:TextBox
                        ID="txtContraseña"
                        runat="server"
                        CssClass="clients-input"
                        TextMode="Password"
                        autocomplete="new-password" />
                </div>

            </div>

            <div class="clients-actions">

                <asp:Button
                    ID="btnAgregar"
                    runat="server"
                    Text="Agregar"
                    CssClass="clients-button clients-button-success"
                    OnClick="btnAgregar_Click" />

                <asp:Button
                    ID="btnModificar"
                    runat="server"
                    Text="Modificar"
                    CssClass="clients-button"
                    OnClick="btnModificar_Click" />

                <asp:Button
                    ID="btnEliminar"
                    runat="server"
                    Text="Eliminar"
                    CssClass="clients-button clients-button-danger"
                    OnClick="btnEliminar_Click"
                    OnClientClick="return confirm('¿Estás seguro de que querés eliminar este cliente?');" />

                <asp:Button
                    ID="btnLimpiar0"
                    runat="server"
                    Text="Limpiar campos"
                    CssClass="clients-button clients-button-light"
                    OnClick="btnLimpiar_Click" />

            </div>

            <asp:Label
                ID="LblError"
                runat="server"
                CssClass="clients-message"
                role="status" />

        </section>
    </div>
</asp:Content>
