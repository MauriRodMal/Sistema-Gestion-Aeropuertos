using System;
using System.Web.UI;

public partial class MPCliente : System.Web.UI.MasterPage
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!(Session["UsuCliente"] is Modelo.Clientes))
        {
            Response.Redirect("~/Default.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
            return;
        }

        Modelo.Clientes cliente = (Modelo.Clientes)Session["UsuCliente"];
        LblCliLog.Text = "Bienvenido/a, " + cliente.Nombre;
    }

    protected void btnSalir_Click(object sender, EventArgs e)
    {
        Session.Remove("UsuCliente");

        Response.Redirect("~/Default.aspx", false);
        Context.ApplicationInstance.CompleteRequest();
    }
}
