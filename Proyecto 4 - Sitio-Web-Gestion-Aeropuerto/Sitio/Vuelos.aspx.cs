
using System;
using System.Drawing;
using System.Globalization;
using System.Web.UI;
using Modelo;
using Negocio;

public partial class Vuelos : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        lblError.Text = "";

        if (!IsPostBack)
        {
            LimpiarForm();
        }
    }

    protected void btnAgregar_Click(object sender, EventArgs e)
    {
        try
        {
            DateTime fechaSalida;
            DateTime fechaLlegada;

            if (!DateTime.TryParseExact(
                txtFechaSal.Text.Trim() + " " + txtHoraSal.Text.Trim(),
                "yyyy-MM-dd HH:mm",
                CultureInfo.InvariantCulture,
                DateTimeStyles.None,
                out fechaSalida))
            {
                throw new Exception(
                    "La fecha y hora de salida no son válidas.");
            }

            if (fechaSalida <= DateTime.Now)
                throw new Exception(
                    "La fecha y hora de salida deben ser posteriores a la fecha y hora actual.");

            if (!DateTime.TryParseExact(
                txtFechaLleg.Text.Trim() + " " + txtHoraLleg.Text.Trim(),
                "yyyy-MM-dd HH:mm",
                CultureInfo.InvariantCulture,
                DateTimeStyles.None,
                out fechaLlegada))
            {
                throw new Exception(
                    "La fecha y hora de llegada no son válidas.");
            }

            if (fechaLlegada <= fechaSalida)
                throw new Exception(
                    "La fecha y hora de llegada deben ser posteriores a las de salida.");

            Modelo.Aeropuertos aeroSalida =
                Session["AeroP"] as Modelo.Aeropuertos;

            if (aeroSalida == null)
                throw new Exception(
                    "Debe buscar un aeropuerto de partida.");

            Modelo.Aeropuertos aeroLlegada =
                Session["AeroD"] as Modelo.Aeropuertos;

            if (aeroLlegada == null)
                throw new Exception(
                    "Debe buscar un aeropuerto de destino.");

            double precio = ConvertirDecimal(
                txtPrecio.Text.Trim(), "Precio");

            int cantAsientos = ConvertirEntero(
                txtCantAsientos.Text.Trim(), "Cant. Asientos");

            string codigo =
                NegocioVuelos.codigoV(fechaSalida, aeroSalida);

            if (NegocioVuelos.ValidarVuelo(aeroSalida, aeroLlegada))
            {
                Session["AeroD"] = null;
                lblLlegada.Text = "";
                txtAeroLleg.Text = "";
                txtAeroLleg.Enabled = true;
                btnBLlegada.Enabled = true;
                btnCambiarLl.Enabled = false;

                throw new Exception(
                    "El aeropuerto de origen debe ser distinto al de destino.");
            }

            Modelo.Vuelos objVuelos =
                new Modelo.Vuelos(
                    codigo,
                    fechaSalida,
                    aeroSalida,
                    fechaLlegada,
                    aeroLlegada,
                    precio,
                    cantAsientos
                );

            NegocioVuelos.AgregarVuelo(objVuelos);

            lblError.ForeColor = Color.Green;
            lblError.Text =
                "Se agregó el vuelo " + objVuelos.Codigo + " correctamente.";

            LimpiarForm();
        }
        catch (Exception ex)
        {
            lblError.ForeColor = Color.Red;
            lblError.Text = ex.Message;
        }
    }

    protected void btnBSalida_Click(object sender, EventArgs e)
    {
        try
        {
            string codigo = txtAeroSal.Text.Trim();

            if (codigo == "")
                throw new Exception(
                    "El código del aeropuerto de partida no puede estar vacío.");

            Modelo.Aeropuertos objAero =
                NegocioAeropuertos.BuscarAeropuerto(codigo);

            if (objAero != null)
            {
                Session["AeroP"] = objAero;
                lblSalida.Text = objAero.ToString();

                btnBSalida.Enabled = false;
                txtAeroSal.Enabled = false;
                btnCambiarP.Enabled = true;
            }
            else
            {
                Session["AeroP"] = null;
                lblSalida.Text = "";

                txtAeroSal.Enabled = true;
                btnBSalida.Enabled = true;
                btnCambiarP.Enabled = false;

                lblError.ForeColor = Color.Red;
                lblError.Text =
                    "El aeropuerto de partida no existe. Verificá el código ingresado.";
            }
        }
        catch (Exception ex)
        {
            lblError.ForeColor = Color.Red;
            lblError.Text = ex.Message;
        }
    }


    protected void btnBLlegada_Click(object sender, EventArgs e)
    {
        try
        {
            string codigo = txtAeroLleg.Text.Trim();

            if (codigo == "")
                throw new Exception(
                    "El código del aeropuerto de destino no puede estar vacío.");

            Modelo.Aeropuertos objAero =
                NegocioAeropuertos.BuscarAeropuerto(codigo);

            if (objAero != null)
            {
                Session["AeroD"] = objAero;
                lblLlegada.Text = objAero.ToString();

                btnBLlegada.Enabled = false;
                txtAeroLleg.Enabled = false;
                btnCambiarLl.Enabled = true;
            }
            else
            {
                Session["AeroD"] = null;
                lblLlegada.Text = "";

                txtAeroLleg.Enabled = true;
                btnBLlegada.Enabled = true;
                btnCambiarLl.Enabled = false;

                lblError.ForeColor = Color.Red;
                lblError.Text =
                    "El aeropuerto de destino no existe. Verificá el código ingresado.";
            }
        }
        catch (Exception ex)
        {
            lblError.ForeColor = Color.Red;
            lblError.Text = ex.Message;
        }
    }


    protected void btnLimpiar_Click(object sender, EventArgs e)
    {
        LimpiarForm();
    }

    #region Operaciones Auxiliares

    private void LimpiarForm()
    {
        txtPrecio.Text = "";
        txtCantAsientos.Text = "";

        txtAeroSal.Text = "";
        txtAeroLleg.Text = "";

        lblLlegada.Text = "";
        lblSalida.Text = "";

        txtAeroSal.Enabled = true;
        txtAeroLleg.Enabled = true;

        btnBSalida.Enabled = true;
        btnBLlegada.Enabled = true;

        btnCambiarLl.Enabled = false;
        btnCambiarP.Enabled = false;

        Session["AeroP"] = null;
        Session["AeroD"] = null;

        FechaForm();
    }

    private void FechaForm()
    {
        txtFechaSal.Attributes["type"] = "date";
        txtHoraSal.Attributes["type"] = "time";

        txtFechaLleg.Attributes["type"] = "date";
        txtHoraLleg.Attributes["type"] = "time";

        txtFechaSal.Text = DateTime.Now.ToString("yyyy-MM-dd");
        txtHoraSal.Text = DateTime.Now.ToString("HH:mm");

        txtFechaLleg.Text = DateTime.Now.ToString("yyyy-MM-dd");
        txtHoraLleg.Text = DateTime.Now.ToString("HH:mm");
    }

    private int ConvertirEntero(string pDato, string pNomCampo)
    {
        int valorConv;

        if (pDato == "")
            throw new Exception(
                "El campo " + pNomCampo.ToUpper() + " no puede estar vacío.");

        if (!int.TryParse(pDato, out valorConv))
            throw new Exception(
                "El campo " + pNomCampo.ToUpper() + " debe ser un número entero.");

        return valorConv;
    }

    private double ConvertirDecimal(string pDato, string pNomCampo)
    {
        double valorConv;

        if (pDato == "")
            throw new Exception(
                "El campo " + pNomCampo.ToUpper() + " no puede estar vacío.");

        if (!double.TryParse(
            pDato,
            NumberStyles.Number,
            CultureInfo.CurrentCulture,
            out valorConv))
        {
            throw new Exception(
                "El campo " + pNomCampo.ToUpper() + " debe contener un número válido.");
        }

        return valorConv;
    }

    #endregion

    protected void btnCambiarP_Click(object sender, EventArgs e)
    {
        lblSalida.Text = "";

        txtAeroSal.Enabled = true;
        txtAeroSal.Text = "";

        btnBSalida.Enabled = true;
        btnCambiarP.Enabled = false;

        Session["AeroP"] = null;
    }

    protected void btnCambiarLl_Click(object sender, EventArgs e)
    {
        lblLlegada.Text = "";

        txtAeroLleg.Enabled = true;
        txtAeroLleg.Text = "";

        btnBLlegada.Enabled = true;
        btnCambiarLl.Enabled = false;

        Session["AeroD"] = null;
    }
}
