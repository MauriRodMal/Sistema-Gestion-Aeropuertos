
<%@ Page Title="Mantenimiento de aeropuertos" Language="C#" MasterPageFile="~/MPEmpleado.master" AutoEventWireup="true" CodeFile="Aeropuerto.aspx.cs" Inherits="Aeropuerto" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .airport-page {
            width: 100%;
        }

        .airport-heading {
            margin-bottom: 24px;
        }

        .airport-heading h2 {
            margin: 0 0 8px;
            color: #102a43;
            font-size: 27px;
        }

        .airport-heading p {
            margin: 0;
            color: #64748b;
            font-size: 14px;
            line-height: 1.6;
        }

        .airport-card {
            max-width: 850px;
            margin: 0 auto;
            padding: 30px;
            border: 1px solid #e2e8f0;
            border-radius: 12px;
            background: #ffffff;
            box-shadow: 0 4px 14px rgba(15, 23, 42, 0.05);
        }

        .airport-card-title {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 26px;
            padding-bottom: 20px;
            border-bottom: 1px solid #e2e8f0;
        }

        .airport-card-title img {
            width: 38px;
            height: 38px;
            object-fit: contain;
        }

        .airport-card-title h3 {
            margin: 0;
            color: #102a43;
            font-size: 19px;
        }

        .airport-card-title p {
            margin: 5px 0 0;
            color: #64748b;
            font-size: 13px;
        }

        .airport-fields {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 20px;
        }

        .airport-field {
            min-width: 0;
        }

        .airport-field label,
        .field-label {
            display: block;
            margin-bottom: 8px;
            color: #334155;
            font-size: 13px;
            font-weight: bold;
        }

        .airport-input {
            display: block;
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

        .airport-input:focus {
            outline: 2px solid #bfdbfe;
            border-color: #2563eb;
        }

        .airport-input:disabled {
            background: #f1f5f9;
            color: #64748b;
            cursor: not-allowed;
        }

        .city-search {
            display: flex;
            align-items: stretch;
            gap: 8px;
        }

        .city-search .airport-input {
            flex: 1;
            min-width: 0;
        }

        .city-name {
            display: block;
            margin-top: 8px;
            color: #0f766e;
            font-size: 13px;
            line-height: 1.5;
            overflow-wrap: anywhere;
        }

        .airport-actions {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            margin-top: 28px;
            padding-top: 22px;
            border-top: 1px solid #e2e8f0;
        }

        .airport-button {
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

        .airport-button:hover {
            background: #1e40af;
        }

        .airport-button:disabled {
            background: #cbd5e1;
            color: #64748b;
            cursor: not-allowed;
        }

        .button-secondary {
            background: #475569;
        }

        .button-secondary:hover {
            background: #334155;
        }

        .button-danger {
            background: #b91c1c;
        }

        .button-danger:hover {
            background: #991b1b;
        }

        .button-success {
            background: #0f766e;
        }

        .button-success:hover {
            background: #115e59;
        }

        .button-light {
            border: 1px solid #cbd5e1;
            background: #ffffff;
            color: #334155;
        }

        .button-light:hover {
            background: #f1f5f9;
        }

        .airport-message {
            display: block;
            margin-top: 20px;
            font-size: 14px;
            line-height: 1.6;
            overflow-wrap: anywhere;
        }

        @media (max-width: 600px) {
            .airport-heading h2 {
                font-size: 23px;
            }

            .airport-card {
                padding: 22px 16px;
            }

            .airport-fields {
                grid-template-columns: 1fr;
                gap: 17px;
            }

            .airport-actions {
                gap: 8px;
            }

            .airport-button {
                padding: 10px 12px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

    <div class="airport-page">

        <div class="airport-heading">
            <h2>Gestión de aeropuertos</h2>
            <p>
                Buscá un aeropuerto existente o ingresá sus datos
                para agregar, modificar o eliminar un registro.
            </p>
        </div>

        <section class="airport-card">

            <div class="airport-card-title">
                <asp:Image ID="Image2" runat="server"
                    ImageUrl="~/Img/tower.png.png"
                    AlternateText="Torre de control" />

                <div>
                    <h3>Mantenimiento de aeropuerto</h3>
                    <p>Datos generales, impuestos y ciudad asociada</p>
                </div>
            </div>

            <div class="airport-fields">

                <div class="airport-field">
                    <asp:Label ID="LabelCodigo" runat="server"
                        CssClass="field-label"
                        AssociatedControlID="txtCodigo"
                        Text="Código del aeropuerto" />

                    <asp:TextBox ID="txtCodigo" runat="server"
                        CssClass="airport-input" />
                </div>

                <div class="airport-field">
                    <span class="field-label">Buscar aeropuerto</span>
                    <asp:Button ID="btnBuscarA" runat="server"
                        Text="Buscar por código"
                        CssClass="airport-button"
                        OnClick="btnBuscarA_Click" />
                </div>

                <div class="airport-field">
                    <asp:Label ID="LabelNombre" runat="server"
                        CssClass="field-label"
                        AssociatedControlID="txtNombre"
                        Text="Nombre" />

                    <asp:TextBox ID="txtNombre" runat="server"
                        CssClass="airport-input" />
                </div>

                <div class="airport-field">
                    <asp:Label ID="LabelDireccion" runat="server"
                        CssClass="field-label"
                        AssociatedControlID="txtDir"
                        Text="Dirección" />

                    <asp:TextBox ID="txtDir" runat="server"
                        CssClass="airport-input" />
                </div>

                <div class="airport-field">
                    <asp:Label ID="LabelImpPar" runat="server"
                        CssClass="field-label"
                        AssociatedControlID="txtImpPar"
                        Text="Impuesto de partida" />

                    <asp:TextBox ID="txtImpPar" runat="server"
                        CssClass="airport-input" />
                </div>

                <div class="airport-field">
                    <asp:Label ID="LabelImpLl" runat="server"
                        CssClass="field-label"
                        AssociatedControlID="txtImpLl"
                        Text="Impuesto de llegada" />

                    <asp:TextBox ID="txtImpLl" runat="server"
                        CssClass="airport-input" />
                </div>

                <div class="airport-field">
                    <asp:Label ID="LabelCiudad" runat="server"
                        CssClass="field-label"
                        AssociatedControlID="txtCiu"
                        Text="Código de ciudad" />

                    <div class="city-search">
                        <asp:TextBox ID="txtCiu" runat="server"
                            CssClass="airport-input" />

                        <asp:Button ID="btnBuscarC" runat="server"
                            Text="Buscar"
                            CssClass="airport-button button-secondary"
                            OnClick="btnBuscarC_Click" />
                    </div>

                    <asp:Label ID="lblCiudad" runat="server"
                        CssClass="city-name" />
                </div>

            </div>

            <div class="airport-actions">
                <asp:Button ID="btnAgregar" runat="server"
                    Text="Agregar"
                    CssClass="airport-button button-success"
                    OnClick="btnAgregar_Click" />

                <asp:Button ID="btnModificar" runat="server"
                    Text="Modificar"
                    CssClass="airport-button"
                    OnClick="btnModificar_Click" />

                <asp:Button ID="btnEliminar" runat="server"
                    Text="Eliminar"
                    CssClass="airport-button button-danger"
                    OnClick="btnEliminar_Click"
                    OnClientClick="return confirm('¿Estás seguro de que querés eliminar este aeropuerto?');" />

                <asp:Button ID="btnLimpiar" runat="server"
                    Text="Limpiar campos"
                    CssClass="airport-button button-light"
                    OnClick="btnLimpiar_Click" />
            </div>

            <asp:Label ID="LblError" runat="server"
                CssClass="airport-message" role="status" />

        </section>

    </div>

</asp:Content>
