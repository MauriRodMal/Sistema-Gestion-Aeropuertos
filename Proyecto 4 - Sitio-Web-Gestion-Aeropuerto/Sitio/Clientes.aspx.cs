
using System;
using System.Drawing;
using System.Web.UI;
using Negocio;
using Modelo;

public partial class Clientes : System.Web.UI.Page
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
            string cliPass = txtPasaporte.Text.Trim();

            if (cliPass == "")
                throw new Exception("El pasaporte no puede estar vacío.");
            if (!System.Text.RegularExpressions.Regex.IsMatch(cliPass, @"^[A-Za-z]\d{8}$"))
                throw new Exception("El pasaporte debe comenzar con una letra seguida de 8 números. Ejemplo: D98765432.");

            Modelo.Clientes objCli =
                NegocioClientes.BuscarCliente(cliPass);

            if (objCli != null)
            {
                txtPasaporte.Text = objCli.Pasaporte;
                txtNombre.Text = objCli.Nombre;
                txtTarjeta.Text = objCli.Tarjeta;

                // No se muestra la contraseña actual.
                txtContraseña.Text = "";

                Session["Cliente"] = objCli;

                ActivoBoton();
            }
            else
            {
                Session["Cliente"] = null;

                LblError.ForeColor = Color.Blue;
                LblError.Text =
                    "No existe un cliente con el pasaporte ingresado. Podés agregarlo.";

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
            string pasaporteCli = txtPasaporte.Text.Trim();
            string nombreCli = txtNombre.Text.Trim();
            string tarjetaCli = txtTarjeta.Text.Trim();
            string contraseñaCli = txtContraseña.Text.Trim();

            if (contraseñaCli == "")
                throw new Exception("La contraseña no puede estar vacía.");

            Modelo.Clientes objCli =
                new Modelo.Clientes(
                    pasaporteCli,
                    nombreCli,
                    contraseñaCli,
                    tarjetaCli
                );

            NegocioClientes.AgregarCliente(objCli);

            LblError.ForeColor = Color.Green;
            LblError.Text =
                "Se agregó el cliente " + nombreCli + " correctamente.";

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
            Modelo.Clientes objCli =
                Session["Cliente"] as Modelo.Clientes;

            if (objCli == null)
                throw new Exception(
                    "Debe buscar un cliente antes de modificarlo.");

            objCli.Nombre = txtNombre.Text.Trim();
            objCli.Tarjeta = txtTarjeta.Text.Trim();

            // Si se ingresa una nueva contraseña, se actualiza.
            // Si queda vacía, se conserva la actual.
            string nuevaContraseña = txtContraseña.Text.Trim();

            if (nuevaContraseña != "")
                objCli.Contraseña = nuevaContraseña;

            NegocioClientes.ModificarCliente(objCli);

            LblError.ForeColor = Color.Green;
            LblError.Text =
                "Se modificó con éxito el cliente " + objCli.Nombre + ".";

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
            Modelo.Clientes objCli =
                Session["Cliente"] as Modelo.Clientes;

            if (objCli == null)
                throw new Exception(
                    "Debe buscar un cliente antes de eliminarlo.");

            NegocioClientes.EliminarCliente(objCli);

            LblError.ForeColor = Color.Green;
            LblError.Text =
                "Se eliminó con éxito el cliente " + objCli.Nombre + ".";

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

        txtPasaporte.Enabled = false;
        txtNombre.Enabled = true;
        txtTarjeta.Enabled = true;
        txtContraseña.Enabled = true;
    }

    private void LimpiarForm()
    {
        btnBuscar.Enabled = true;
        btnEliminar.Enabled = false;
        btnAgregar.Enabled = false;
        btnModificar.Enabled = false;

        txtPasaporte.Text = "";
        txtPasaporte.Enabled = true;

        txtNombre.Text = "";
        txtNombre.Enabled = false;

        txtTarjeta.Text = "";
        txtTarjeta.Enabled = false;

        txtContraseña.Text = "";
        txtContraseña.Enabled = false;

        Session["Cliente"] = null;
    }

    #endregion
}
