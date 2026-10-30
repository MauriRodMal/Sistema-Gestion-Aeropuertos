
using System;
using System.Drawing;
using System.Web.UI;
using Modelo;
using Negocio;

public partial class Aeropuerto : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        LblError.Text = "";

        if (!IsPostBack)
            LimpiarForm();
    }

    protected void btnBuscarA_Click(object sender, EventArgs e)
    {
        try
        {
            string aeropuerto = txtCodigo.Text.Trim();

            if (aeropuerto == "")
                throw new Exception("El código del aeropuerto no puede estar vacío.");
            if (!System.Text.RegularExpressions.Regex.IsMatch(aeropuerto, @"^[a-zA-Z]{3}$"))
                throw new Exception("El código debe contener 3 letras");

            Modelo.Aeropuertos objAero = NegocioAeropuertos.BuscarAeropuerto(aeropuerto);

            if (objAero != null)
            {
                txtCodigo.Text = objAero.Codigo;
                txtNombre.Text = objAero.Nombre;
                txtDir.Text = objAero.Direccion;
                txtImpPar.Text = Convert.ToString(objAero.ImpPartida);
                txtImpLl.Text = Convert.ToString(objAero.ImpLlegada);
                txtCiu.Text = Convert.ToString(objAero.Ciudad.Codigo);
                lblCiudad.Text = objAero.Ciudad.ToString();

                Session["Aeropuerto"] = objAero;
                Session["AeroCiudad"] = objAero.Ciudad;

                ActivoBoton();
            }
            else
            {
                Session["Aeropuerto"] = null;
                Session["AeroCiudad"] = null;

                LblError.ForeColor = Color.Blue;
                LblError.Text = "No existe un aeropuerto con el código ingresado. Podés agregarlo.";

                ActivoBoton(true);
            }
        }
        catch (Exception ex)
        {
            LblError.ForeColor = Color.Red;
            LblError.Text = ex.Message;
        }
    }

    protected void btnAgregar_Click(object sender, EventArgs e)
    {
        try
        {
            string Codigo = txtCodigo.Text.Trim();
            string Nombre = txtNombre.Text.Trim();
            string Direccion = txtDir.Text.Trim();
            double ImpPartida = Convert.ToDouble(txtImpPar.Text.Trim());
            double ImpLlegada = Convert.ToDouble(txtImpLl.Text.Trim());

            Modelo.Ciudades objCiu = Session["AeroCiudad"] as Modelo.Ciudades;

            if (objCiu == null)
                throw new Exception("Debe buscar una ciudad válida.");

            Modelo.Aeropuertos objAero =
                new Modelo.Aeropuertos(
                    Codigo,
                    Nombre,
                    Direccion,
                    ImpPartida,
                    ImpLlegada,
                    objCiu
                );

            NegocioAeropuertos.AgregarAeropuerto(objAero);

            LblError.ForeColor = Color.Green;
            LblError.Text =
                "Se agregó el aeropuerto " + objAero.Nombre + " correctamente.";

            LimpiarForm();
        }
        catch (Exception ex)
        {
            LblError.ForeColor = Color.Red;
            LblError.Text = ex.Message;
        }
    }

    protected void btnModificar_Click(object sender, EventArgs e)
    {
        try
        {
            Modelo.Aeropuertos objAero =
                Session["Aeropuerto"] as Modelo.Aeropuertos;

            if (objAero == null)
                throw new Exception("Debe buscar un aeropuerto antes de modificarlo.");

            Modelo.Ciudades objCiu =
                Session["AeroCiudad"] as Modelo.Ciudades;

            if (objCiu == null)
                throw new Exception("Debe buscar una ciudad válida.");

            if (objCiu.Codigo != txtCiu.Text.Trim())
            {
                lblCiudad.Text = "";
                Session["AeroCiudad"] = null;

                throw new Exception(
                    "El código de la ciudad cambió. Debe buscar la ciudad nuevamente."
                );
            }

            objAero.Codigo = txtCodigo.Text.Trim();
            objAero.Nombre = txtNombre.Text.Trim();
            objAero.Direccion = txtDir.Text.Trim();
            objAero.ImpPartida =
                Convert.ToDouble(txtImpPar.Text.Trim());
            objAero.ImpLlegada =
                Convert.ToDouble(txtImpLl.Text.Trim());
            objAero.Ciudad = objCiu;

            NegocioAeropuertos.ModificarAeropuerto(objAero);

            LblError.ForeColor = Color.Green;
            LblError.Text =
                "Se modificó el aeropuerto " + objAero.Nombre + " correctamente.";

            LimpiarForm();
        }
        catch (Exception ex)
        {
            LblError.ForeColor = Color.Red;
            LblError.Text = ex.Message;
        }
    }

    protected void btnEliminar_Click(object sender, EventArgs e)
    {
        try
        {
            Modelo.Aeropuertos objAero =
                Session["Aeropuerto"] as Modelo.Aeropuertos;

            if (objAero == null)
                throw new Exception("Debe buscar un aeropuerto antes de eliminarlo.");

            NegocioAeropuertos.EliminarAeropuerto(objAero);

            LblError.ForeColor = Color.Green;
            LblError.Text =
                "Se eliminó el aeropuerto " + objAero.Nombre + " correctamente.";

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

    protected void btnBuscarC_Click(object sender, EventArgs e)
    {
        try
        {
            string codigo = txtCiu.Text.Trim();

            if (codigo == "")
                throw new Exception("El código de la ciudad no puede estar vacío.");

            Modelo.Ciudades objCiu =
                NegocioCiudades.BuscarCiudad(codigo);

            if (objCiu != null)
            {
                Session["AeroCiudad"] = objCiu;
                lblCiudad.Text = objCiu.ToString();

                txtCiu.Enabled = false;
                btnBuscarC.Enabled = false;
            }
            else
            {
                Session["AeroCiudad"] = null;
                lblCiudad.Text = "";

                LblError.ForeColor = Color.Blue;
                LblError.Text =
                    "No existe una ciudad con el código ingresado.";
            }
        }
        catch (Exception ex)
        {
            LblError.ForeColor = Color.Red;
            LblError.Text = ex.Message;
        }
    }

    #region Operaciones Auxiliares

    private void ActivoBoton(bool pActivo = false)
    {
        btnBuscarC.Enabled = true;
        btnBuscarA.Enabled = false;

        btnEliminar.Enabled = !pActivo;
        btnModificar.Enabled = !pActivo;
        btnAgregar.Enabled = pActivo;

        txtCodigo.Enabled = false;
        txtNombre.Enabled = true;
        txtDir.Enabled = true;
        txtImpPar.Enabled = true;
        txtImpLl.Enabled = true;
        txtCiu.Enabled = true;
    }

    private void LimpiarForm()
    {
        btnBuscarA.Enabled = true;
        btnBuscarC.Enabled = false;
        btnEliminar.Enabled = false;
        btnAgregar.Enabled = false;
        btnModificar.Enabled = false;

        txtCodigo.Text = "";
        txtCodigo.Enabled = true;

        txtNombre.Text = "";
        txtNombre.Enabled = false;

        txtDir.Text = "";
        txtDir.Enabled = false;

        txtImpPar.Text = "";
        txtImpPar.Enabled = false;

        txtImpLl.Text = "";
        txtImpLl.Enabled = false;

        txtCiu.Text = "";
        txtCiu.Enabled = false;

        lblCiudad.Text = "";

        Session["Aeropuerto"] = null;
        Session["AeroCiudad"] = null;
    }

    #endregion
}
