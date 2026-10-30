
<%@ Page Title="Mantenimiento de ciudades" Language="C#" MasterPageFile="~/MPEmpleado.master" AutoEventWireup="true" CodeFile="Ciudades.aspx.cs" Inherits="Ciudades" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .cities-page {
            width: 100%;
        }

        .cities-heading {
            margin-bottom: 24px;
        }

        .cities-heading h2 {
            margin: 0 0 8px;
            color: #102a43;
            font-size: 27px;
        }

        .cities-heading p {
            margin: 0;
            color: #64748b;
            font-size: 14px;
            line-height: 1.6;
        }

        .cities-card {
            max-width: 780px;
            margin: 0 auto;
            padding: 30px;
            border: 1px solid #e2e8f0;
            border-radius: 12px;
            background: #ffffff;
            box-shadow: 0 4px 14px rgba(15, 23, 42, 0.05);
        }

        .cities-card-title {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 26px;
            padding-bottom: 20px;
            border-bottom: 1px solid #e2e8f0;
        }

        .cities-card-title img {
            width: 38px;
            height: 38px;
            object-fit: contain;
        }

        .cities-card-title h3 {
            margin: 0;
            color: #102a43;
            font-size: 19px;
        }

        .cities-card-title p {
            margin: 5px 0 0;
            color: #64748b;
            font-size: 13px;
        }

        .cities-fields {
            display: grid;
            grid-template-columns: minmax(0, 1fr) minmax(0, 1fr);
            gap: 20px;
        }

        .cities-field {
            min-width: 0;
        }

        .cities-field label,
        .cities-field-label {
            display: block;
            margin-bottom: 8px;
            color: #334155;
            font-size: 13px;
            font-weight: bold;
        }

        .cities-input {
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

        .cities-input:focus {
            outline: 2px solid #bfdbfe;
            border-color: #2563eb;
        }

        .cities-input:disabled {
            background: #f1f5f9;
            color: #64748b;
            cursor: not-allowed;
        }

        .cities-search {
            display: flex;
            align-items: stretch;
            gap: 8px;
        }

        .cities-search .cities-input {
            flex: 1;
            min-width: 0;
        }

        .cities-actions {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            margin-top: 28px;
            padding-top: 22px;
            border-top: 1px solid #e2e8f0;
        }

        .cities-button {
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

        .cities-button:hover {
            background: #1e40af;
        }

        .cities-button:disabled {
            background: #cbd5e1;
            color: #64748b;
            cursor: not-allowed;
        }

        .cities-button-secondary {
            background: #475569;
        }

        .cities-button-secondary:hover {
            background: #334155;
        }

        .cities-button-success {
            background: #0f766e;
        }

        .cities-button-success:hover {
            background: #115e59;
        }

        .cities-button-danger {
            background: #b91c1c;
        }

        .cities-button-danger:hover {
            background: #991b1b;
        }

        .cities-button-light {
            border: 1px solid #cbd5e1;
            background: #ffffff;
            color: #334155;
        }

        .cities-button-light:hover {
            background: #f1f5f9;
        }

        .cities-message {
            display: block;
            margin-top: 20px;
            font-size: 14px;
            line-height: 1.6;
            overflow-wrap: anywhere;
        }

        @media (max-width: 600px) {
            .cities-heading h2 {
                font-size: 23px;
            }

            .cities-card {
                padding: 22px 16px;
            }

            .cities-fields {
                grid-template-columns: 1fr;
                gap: 17px;
            }

            .cities-actions {
                gap: 8px;
            }

            .cities-button {
                padding: 10px 12px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="cities-page">

        <div class="cities-heading">
            <h2>Gestión de ciudades</h2>
            <p>
                Buscá una ciudad existente o ingresá sus datos para agregar,
                modificar o eliminar un registro.
            </p>
        </div>

        <section class="cities-card">

            <div class="cities-card-title">
                <asp:Image
                    ID="Image2"
                    runat="server"
                    ImageUrl="~/Img/briefcase-arrow-right_9798078.png"
                    AlternateText="Gestión de ciudades" />

                <div>
                    <h3>Mantenimiento de ciudades</h3>
                    <p>Administración de códigos, nombres y países</p>
                </div>
            </div>

            <div class="cities-fields">

                <div class="cities-field">
                    <asp:Label
                        ID="LabelCodigo"
                        runat="server"
                        CssClass="cities-field-label"
                        AssociatedControlID="txtCodigo"
                        Text="Código de la ciudad" />

                    <asp:TextBox
                        ID="txtCodigo"
                        runat="server"
                        CssClass="cities-input" />
                </div>

                <div class="cities-field">
                    <span class="cities-field-label">Buscar ciudad</span>

                    <asp:Button
                        ID="btnBuscar"
                        runat="server"
                        Text="Buscar por código"
                        CssClass="cities-button cities-button-secondary"
                        OnClick="btnBuscar_Click" />
                </div>

                <div class="cities-field">
                    <asp:Label
                        ID="LabelNombre"
                        runat="server"
                        CssClass="cities-field-label"
                        AssociatedControlID="txtNombre"
                        Text="Nombre de la ciudad" />

                    <asp:TextBox
                        ID="txtNombre"
                        runat="server"
                        CssClass="cities-input" />
                </div>

                <div class="cities-field">
                    <asp:Label
                        ID="LabelPais"
                        runat="server"
                        CssClass="cities-field-label"
                        AssociatedControlID="txtPais"
                        Text="País" />

                    <asp:TextBox
                        ID="txtPais"
                        runat="server"
                        CssClass="cities-input" />
                </div>

            </div>

            <div class="cities-actions">

                <asp:Button
                    ID="btnAgregar"
                    runat="server"
                    Text="Agregar"
                    CssClass="cities-button cities-button-success"
                    OnClick="btnAgregar_Click" />

                <asp:Button
                    ID="btnModificar"
                    runat="server"
                    Text="Modificar"
                    CssClass="cities-button"
                    OnClick="btnModificar_Click" />

                <asp:Button
                    ID="btnEliminar"
                    runat="server"
                    Text="Eliminar"
                    CssClass="cities-button cities-button-danger"
                    OnClick="btnEliminar_Click"
                    OnClientClick="return confirm('¿Estás seguro de que querés eliminar esta ciudad?');" />

                <asp:Button
                    ID="btnLimpiar"
                    runat="server"
                    Text="Limpiar campos"
                    CssClass="cities-button cities-button-light"
                    OnClick="btnLimpiar_Click" />

            </div>

            <asp:Label
                ID="LblError"
                runat="server"
                CssClass="cities-message"
                role="status" />

        </section>
    </div>
</asp:Content>
