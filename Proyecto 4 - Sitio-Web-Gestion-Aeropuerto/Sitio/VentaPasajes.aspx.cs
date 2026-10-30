
using System;
using System.Drawing;
using System.Web.UI;
using Modelo;
using Negocio;

public partial class VentaPasajes : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        LblError.Text = "";

        if (!IsPostBack)
            LimpiarForm();
    }

    protected void btnAgregar_Click(object sender, EventArgs e)
    {
        try
        {
            Modelo.Vuelos oVuelo =
                Session["Vuelo"] as Modelo.Vuelos;

            if (oVuelo == null)
                throw new Exception("Debe buscar un vuelo.");

            Modelo.Clientes oCli =
                Session["Cliente"] as Modelo.Clientes;

            if (oCli == null)
                throw new Exception("Debe buscar un cliente.");

            DateTime fecha = DateTime.Now;
            double precio = oVuelo.CalPrecioBoleto();

            Modelo.Pasajes oPas =
                new Modelo.Pasajes(0, precio, fecha, oCli, oVuelo);

            NegocioPasajes.AgregarVentaPasaje(oPas);

            LblError.ForeColor = Color.Green;
            LblError.Text = "Se registró la venta correctamente.";

            LimpiarForm();
        }
        catch (Exception ex)
        {
            LblError.ForeColor = Color.Red;
            LblError.Text = ex.Message;
        }
    }

    protected void btnLimpiar_Click(object sender, EventArgs e)
    {
        LimpiarForm();
    }

    protected void btnVuelo_Click(object sender, EventArgs e)
    {
        try
        {
            string codigo = txtVuelo.Text.Trim();

            if (codigo == "")
                throw new Exception(
                    "El código del vuelo no puede estar vacío.");

            Modelo.Vuelos objVuelo =
                NegocioVuelos.BuscarVuelo(codigo);

            if (objVuelo != null)
            {
                Session["Vuelo"] = objVuelo;

                txtVuelo.Text = objVuelo.Codigo;
                txtVuelo.Enabled = false;

                btnBuscarV.Enabled = false;
                btnCambiarV.Enabled = true;

                LblVuelo.Text = objVuelo.ToString();

                double precio = objVuelo.CalPrecioBoleto();
                txtPrecio.Text = precio.ToString("N2");

                ActualizarBotonAgregar();
            }
            else
            {
                Session["Vuelo"] = null;

                txtPrecio.Text = "";
                LblVuelo.Text = "";

                LblError.ForeColor = Color.Blue;
                LblError.Text =
                    "No existe un vuelo con el código ingresado.";

                ActualizarBotonAgregar();
            }
        }
        catch (Exception ex)
        {
            LblError.ForeColor = Color.Red;
            LblError.Text = ex.Message;
        }
    }

    protected void btnCliente_Click(object sender, EventArgs e)
    {
        try
        {
            string codigo = txtCliente.Text.Trim();

            if (codigo == "")
                throw new Exception(
                    "El número de pasaporte del cliente no puede estar vacío.");

            Modelo.Clientes objCli =
                NegocioClientes.BuscarCliente(codigo);

            if (objCli != null)
            {
                Session["Cliente"] = objCli;

                txtCliente.Text = objCli.Pasaporte;
                txtCliente.Enabled = false;

                btnBuscarC.Enabled = false;
                btnCambiarC.Enabled = true;

                LblCliente.Text = objCli.ToString();

                ActualizarBotonAgregar();
            }
            else
            {
                Session["Cliente"] = null;
                LblCliente.Text = "";

                LblError.ForeColor = Color.Blue;
                LblError.Text =
                    "No existe un cliente con el pasaporte ingresado.";

                ActualizarBotonAgregar();
            }
        }
        catch (Exception ex)
        {
            LblError.ForeColor = Color.Red;
            LblError.Text = ex.Message;
        }
    }

    protected void btnCambiarC_Click(object sender, EventArgs e)
    {
        txtCliente.Text = "";
        txtCliente.Enabled = true;

        btnBuscarC.Enabled = true;
        btnCambiarC.Enabled = false;

        LblCliente.Text = "";
        Session["Cliente"] = null;

        ActualizarBotonAgregar();
    }

    protected void btnCambiarV_Click(object sender, EventArgs e)
    {
        txtVuelo.Text = "";
        txtVuelo.Enabled = true;

        btnBuscarV.Enabled = true;
        btnCambiarV.Enabled = false;

        txtPrecio.Text = "";
        LblVuelo.Text = "";

        Session["Vuelo"] = null;

        ActualizarBotonAgregar();
    }

    #region Operaciones Auxiliares

    private void LimpiarForm()
    {
        txtCliente.Text = "";
        txtVuelo.Text = "";
        txtPrecio.Text = "";

        txtPrecio.ReadOnly = true;

        txtVuelo.Enabled = true;
        txtCliente.Enabled = true;

        btnBuscarV.Enabled = true;
        btnBuscarC.Enabled = true;

        btnCambiarV.Enabled = false;
        btnCambiarC.Enabled = false;

        LblCliente.Text = "";
        LblVuelo.Text = "";

        Session["Vuelo"] = null;
        Session["Cliente"] = null;

        btnAgregar.Enabled = false;
    }

    private void ActualizarBotonAgregar()
    {
        bool hayVuelo = Session["Vuelo"] is Modelo.Vuelos;
        bool hayCliente = Session["Cliente"] is Modelo.Clientes;

        btnAgregar.Enabled = hayVuelo && hayCliente;
    }

    #endregion
}
