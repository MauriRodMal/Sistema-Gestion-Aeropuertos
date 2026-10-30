
using System;
using System.Drawing;
using System.Web.UI;
using Modelo;
using Negocio;

public partial class LogeoCliente : System.Web.UI.Page
{
    protected void BtnLogueoCli_Click(object sender, EventArgs e)
    {
        try
        {
            Modelo.Clientes objCli = NegocioClientes.LogueoCliente(
                TxtPasaporte.Text.Trim(),
                TxtContraseña.Text.Trim()
            );

            Session["UsuCliente"] = objCli;
            Response.Redirect("HistorialCompras.aspx");
        }
        catch (Exception ex)
        {
            LblError.ForeColor = Color.Red;
            LblError.Text = ex.Message;
        }
    }

    protected void Page_Load(object sender, EventArgs e)
    {
    }
}
