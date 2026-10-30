using System;
using System.Collections.Generic;
using System.Drawing;
using System.Web.UI;
using Modelo;
using Negocio;

public partial class HistorialCompras : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        LblError.Text = "";

        if (!IsPostBack)
        {
            try
            {
                Modelo.Clientes objCli =
                    (Modelo.Clientes)Session["UsuCliente"];

                List<Modelo.Pasajes> vPas =
                    Negocio.NegocioPasajes.ListadoHistoricoCompras(objCli);

                if (vPas == null)
                    vPas = new List<Modelo.Pasajes>();

                Session["Info"] = vPas;

                gvHCompras.DataSource = vPas;
                gvHCompras.DataBind();

                if (vPas.Count == 0)
                {
                    LblError.ForeColor = Color.FromArgb(100, 116, 139);
                    LblError.Text = "Todavía no tenés compras registradas.";
                }
            }
            catch (Exception ex)
            {
                LblError.ForeColor = Color.Red;
                LblError.Text = ex.Message;
            }
        }
    }

    protected void gvHCompras_SelectedIndexChanged(object sender, EventArgs e)
    {
        try
        {
            List<Modelo.Pasajes> oPas =
                Session["Info"] as List<Modelo.Pasajes>;

            if (oPas == null ||
                gvHCompras.SelectedIndex < 0 ||
                gvHCompras.SelectedIndex >= oPas.Count)
            {
                LblError.ForeColor = Color.Red;
                LblError.Text = "No se pudo recuperar la compra seleccionada.";
                return;
            }

            Modelo.Pasajes InfoPas = oPas[gvHCompras.SelectedIndex];

            gvHComInfAd.DataSource =
                new List<Modelo.Pasajes> { InfoPas };

            gvHComInfAd.DataBind();
        }
        catch (Exception ex)
        {
            LblError.ForeColor = Color.Red;
            LblError.Text = ex.Message;
        }
    }
}