using System;
using System.Web.UI;

public partial class MPEmpleado : System.Web.UI.MasterPage
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!(Session["UsuEmpleado"] is Modelo.Empleados))
        {
            Response.Redirect("~/Default.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
            return;
        }

        Modelo.Empleados empleado = (Modelo.Empleados)Session["UsuEmpleado"];
        LblEmpLog.Text = "Usuario: " + empleado.NomCompleto;
    }

    protected void btnSalir_Click(object sender, EventArgs e)
    {
        Session.Remove("UsuEmpleado");

        Response.Redirect("~/Default.aspx", false);
        Context.ApplicationInstance.CompleteRequest();
    }
}
