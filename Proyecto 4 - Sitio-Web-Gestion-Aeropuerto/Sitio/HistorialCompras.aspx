
<%@ Page Title="Historial de compras" Language="C#" MasterPageFile="~/MPCliente.master" AutoEventWireup="true" CodeFile="HistorialCompras.aspx.cs" Inherits="HistorialCompras" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .history-page {
            width: 100%;
        }

        .history-heading {
            margin-bottom: 26px;
        }

        .history-heading h1 {
            margin: 0 0 8px;
            color: #102a43;
            font-size: 28px;
        }

        .history-heading p {
            margin: 0;
            color: #64748b;
            font-size: 14px;
            line-height: 1.6;
        }

        .history-card {
            margin-bottom: 26px;
            padding: 24px;
            overflow: hidden;
            border: 1px solid #e2e8f0;
            border-radius: 12px;
            background: #ffffff;
            box-shadow: 0 4px 14px rgba(15, 23, 42, 0.04);
        }

        .history-card h2 {
            margin: 0 0 18px;
            color: #102a43;
            font-size: 19px;
        }

        .table-scroll {
            width: 100%;
            overflow-x: auto;
        }

        .history-grid {
            width: 100%;
            border-collapse: collapse;
            color: #334155;
            font-family: Arial, Helvetica, sans-serif;
            font-size: 13px;
        }

        .history-grid th {
            padding: 13px 14px;
            background: #1e3a5f;
            color: #ffffff;
            font-weight: bold;
            text-align: left;
            white-space: nowrap;
        }

        .history-grid td {
            padding: 12px 14px;
            border-bottom: 1px solid #e2e8f0;
            text-align: left;
            white-space: nowrap;
        }

        .history-grid tr:nth-child(even) td {
            background: #f8fafc;
        }

        .history-grid tr:hover td {
            background: #eff6ff;
        }

        .history-grid a {
            color: #1d4ed8;
            font-weight: bold;
            text-decoration: none;
        }

        .history-grid a:hover {
            text-decoration: underline;
        }

        .empty-message {
            display: block;
            padding: 18px 0;
            color: #64748b;
            font-size: 14px;
        }

        .error-message {
            display: block;
            margin: 0 0 20px;
            color: #b91c1c;
            font-size: 14px;
            line-height: 1.5;
            overflow-wrap: anywhere;
        }

        @media (max-width: 600px) {
            .history-heading h1 {
                font-size: 24px;
            }

            .history-card {
                padding: 18px 14px;
            }

            .history-card h2 {
                font-size: 17px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

    <div class="history-page">

        <div class="history-heading">
            <h1>Historial de compras</h1>
            <p>
                Consultá tus pasajes comprados y seleccioná una compra
                para ver los detalles del vuelo.
            </p>
        </div>

        <asp:Label ID="LblError" runat="server"
            CssClass="error-message" role="alert" />

        <section class="history-card">
            <h2>Mis compras</h2>

            <div class="table-scroll">
                <asp:GridView ID="gvHCompras" runat="server"
                    AutoGenerateColumns="False"
                    CssClass="history-grid"
                    GridLines="None"
                    CellPadding="0"
                    OnSelectedIndexChanged="gvHCompras_SelectedIndexChanged"
                    EmptyDataText="Todavía no tenés compras registradas.">

                    <Columns>
                        <asp:BoundField DataField="Fecha"
                            HeaderText="Fecha de compra"
                            DataFormatString="{0:d}" />

                        <asp:BoundField DataField="Vuelos.Codigo"
                            HeaderText="Código de vuelo" />

                        <asp:BoundField DataField="Precio"
                            HeaderText="Monto"
                            DataFormatString="{0:F}" />

                        <asp:CommandField SelectText="Más información"
                            ShowSelectButton="True" />
                    </Columns>

                    <EmptyDataRowStyle CssClass="empty-message" />
                </asp:GridView>
            </div>
        </section>

        <section class="history-card">
            <h2>Detalles del vuelo seleccionado</h2>

            <div class="table-scroll">
                <asp:GridView ID="gvHComInfAd" runat="server"
                    AutoGenerateColumns="False"
                    CssClass="history-grid"
                    GridLines="None"
                    CellPadding="0"
                    EmptyDataText="Seleccioná una compra para consultar los detalles del vuelo.">

                    <Columns>
                        <asp:BoundField DataField="Vuelos.AeroSalida.Ciudad.Pais"
                            HeaderText="País de origen" />

                        <asp:BoundField DataField="Vuelos.AeroSalida.Ciudad.Nombre"
                            HeaderText="Ciudad de origen" />

                        <asp:BoundField DataField="Vuelos.AeroLlegada.Ciudad.Pais"
                            HeaderText="País de destino" />

                        <asp:BoundField DataField="Vuelos.AeroLlegada.Ciudad.Nombre"
                            HeaderText="Ciudad de destino" />

                        <asp:BoundField DataField="Vuelos.FechaSalida"
                            HeaderText="Fecha de salida"
                            DataFormatString="{0:g}" />

                        <asp:BoundField DataField="Vuelos.FechaLlegada"
                            HeaderText="Fecha de llegada"
                            DataFormatString="{0:g}" />

                        <asp:BoundField DataField="Vuelos.CantAsientos"
                            HeaderText="Cantidad de asientos" />

                        <asp:BoundField DataField="Vuelos.Precio"
                            HeaderText="Precio del vuelo"
                            DataFormatString="{0:F}" />
                    </Columns>

                    <EmptyDataRowStyle CssClass="empty-message" />
                </asp:GridView>
            </div>
        </section>

    </div>

</asp:Content>
