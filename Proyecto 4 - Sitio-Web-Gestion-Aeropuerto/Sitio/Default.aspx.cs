
using System;
using System.Collections.Generic;
using System.Drawing;
using System.Web.UI;
using System.Web.UI.WebControls;
using Modelo;
using Negocio;

public partial class _Default : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        try
        {
            lblError.Text = "";

            if (!IsPostBack)
            {
                Session["UsuCliente"] = null;
                Session["UsuEmpleado"] = null;

                DdlCargoDatos();
            }
        }
        catch (Exception ex)
        {
            lblError.ForeColor = Color.Red;
            lblError.Text = ex.Message;
        }
    }

    private void DdlCargoDatos()
    {
        try
        {
            List<Aeropuertos> colAero =
                NegocioAeropuertos.ListadoAeropuertos();

            Session["Aero"] = colAero;

            if (colAero.Count > 0)
            {
                ddlAeropuerto.DataSource = colAero;
                ddlAeropuerto.DataValueField = "Codigo";
                ddlAeropuerto.DataBind();

                ddlAeropuerto.Items.Insert(
                    0,
                    new ListItem("Seleccioná un aeropuerto", "")
                );
            }
            else
            {
                lblError.ForeColor = Color.Blue;
                lblError.Text = "No existen aeropuertos disponibles.";

                ddlAeropuerto.Enabled = false;
            }
        }
        catch (Exception ex)
        {
            lblError.ForeColor = Color.Red;
            lblError.Text = ex.Message;
        }
    }

    protected void ddlAeropuerto_SelectedIndexChanged(
        object sender, EventArgs e)
    {
        try
        {
            gvPartidas.DataSource = null;
            gvArribos.DataSource = null;

            gvPartidas.DataBind();
            gvArribos.DataBind();

            if (String.IsNullOrEmpty(ddlAeropuerto.SelectedValue))
            {
                lblError.ForeColor = Color.Blue;
                lblError.Text =
                    "Seleccioná un aeropuerto para consultar sus vuelos.";

                return;
            }

            List<Aeropuertos> colAero =
                (List<Aeropuertos>)Session["Aero"];

            string codAero = ddlAeropuerto.SelectedValue;
            Aeropuertos aeroSeleccionado = null;

            foreach (Aeropuertos aero in colAero)
            {
                if (aero.Codigo == codAero)
                {
                    aeroSeleccionado = aero;
                    break;
                }
            }

            if (aeroSeleccionado == null)
            {
                lblError.ForeColor = Color.Red;
                lblError.Text =
                    "No se encontró el aeropuerto seleccionado.";

                return;
            }

            List<Vuelos> colVuelPar =
                NegocioVuelos.ListadoPartida(aeroSeleccionado);

            gvPartidas.DataSource = colVuelPar;
            gvPartidas.DataBind();

            List<Vuelos> colVuelLle =
                NegocioVuelos.ListadoArribos(aeroSeleccionado);

            gvArribos.DataSource = colVuelLle;
            gvArribos.DataBind();

            lblError.Text = "";
        }
        catch (Exception ex)
        {
            lblError.ForeColor = Color.Red;
            lblError.Text = ex.Message;
        }
    }
}
