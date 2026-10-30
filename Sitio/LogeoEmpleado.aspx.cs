using System;
using System.Drawing;
using System.Web.UI;
using Modelo;
using Negocio;

public partial class LogeoEmpleado : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LblError.Text = "";
            Session["UsuEmpleado"] = null;
        }
    }

    protected void BtnLogueoEmp_Click(object sender, EventArgs e)
    {
        try
        {
            string usuario = TxtNombre.Text.Trim();
            string contraseña = TxtContraseña.Text;

            if (string.IsNullOrWhiteSpace(usuario))
                throw new Exception("El usuario es obligatorio.");

            if (string.IsNullOrEmpty(contraseña))
                throw new Exception("La contraseña es obligatoria.");

            Modelo.Empleados objEmp =
                NegocioEmpleados.BuscarEmpleado(usuario, contraseña);

            if (objEmp == null)
                throw new Exception("El usuario o la contraseña son incorrectos.");

            Session["UsuEmpleado"] = objEmp;

            Response.Redirect("~/Principal.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
        }
        catch (Exception ex)
        {
            LblError.ForeColor = Color.Red;
            LblError.Text = ex.Message;
        }
    }
}
