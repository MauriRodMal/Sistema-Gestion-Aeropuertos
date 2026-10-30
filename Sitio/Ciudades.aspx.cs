
using System;
using System.Drawing;
using System.Web.UI;
using Modelo;
using Negocio;

public partial class Ciudades : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        LblError.Text = "";

        if (!IsPostBack)
            LimpiarForm();
    }

    protected void btnBuscar_Click(object sender, EventArgs e)
    {
        try
        {
            string codigo = txtCodigo.Text.Trim();

            if (codigo == "")
                throw new Exception("El código de la ciudad no puede estar vacío.");
            if (!System.Text.RegularExpressions.Regex.IsMatch(codigo, @"^[a-zA-Z]{6}$"))
                throw new Exception("El código de la ciudad debe contener exactamente 6 letras.");

            Modelo.Ciudades objCiu =
                NegocioCiudades.BuscarCiudad(codigo);

            if (objCiu != null)
            {
                txtCodigo.Text = objCiu.Codigo;
                txtNombre.Text = objCiu.Nombre;
                txtPais.Text = objCiu.Pais;

                Session["Ciudad"] = objCiu;

                ActivoBoton();
            }
            else
            {
                Session["Ciudad"] = null;

                LblError.ForeColor = Color.Blue;
                LblError.Text =
                    "No existe una ciudad con el código ingresado. Podés agregarla.";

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
            string codigoCiu = txtCodigo.Text.Trim();
            string nombreCiu = txtNombre.Text.Trim();
            string paisCiu = txtPais.Text.Trim();

            Modelo.Ciudades objCiu =
                new Modelo.Ciudades(codigoCiu, nombreCiu, paisCiu);

            NegocioCiudades.AgregarCiudad(objCiu);

            LblError.ForeColor = Color.Green;
            LblError.Text =
                "Se agregó la ciudad " + nombreCiu + " correctamente.";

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
            Modelo.Ciudades objCiu =
                Session["Ciudad"] as Modelo.Ciudades;

            if (objCiu == null)
                throw new Exception(
                    "Debe buscar una ciudad antes de modificarla.");

            objCiu.Nombre = txtNombre.Text.Trim();
            objCiu.Pais = txtPais.Text.Trim();

            NegocioCiudades.ModificarCiudad(objCiu);

            LblError.ForeColor = Color.Green;
            LblError.Text =
                "Se modificó con éxito la ciudad " + objCiu.Nombre + ".";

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
            Modelo.Ciudades objCiu =
                Session["Ciudad"] as Modelo.Ciudades;

            if (objCiu == null)
                throw new Exception(
                    "Debe buscar una ciudad antes de eliminarla.");

            NegocioCiudades.EliminarCiudad(objCiu);

            LblError.ForeColor = Color.Green;
            LblError.Text =
                "Se eliminó con éxito la ciudad: " + objCiu.Nombre + ".";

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

    #region Operaciones Auxiliares

    private void ActivoBoton(bool pActivo = false)
    {
        btnBuscar.Enabled = false;
        btnEliminar.Enabled = !pActivo;
        btnModificar.Enabled = !pActivo;
        btnAgregar.Enabled = pActivo;

        txtCodigo.Enabled = false;
        txtNombre.Enabled = true;
        txtPais.Enabled = true;
    }

    private void LimpiarForm()
    {
        btnBuscar.Enabled = true;
        btnEliminar.Enabled = false;
        btnAgregar.Enabled = false;
        btnModificar.Enabled = false;

        txtCodigo.Text = "";
        txtCodigo.Enabled = true;

        txtNombre.Text = "";
        txtNombre.Enabled = false;

        txtPais.Text = "";
        txtPais.Enabled = false;

        Session["Ciudad"] = null;
    }

    #endregion
}
