using System;
using System.Collections.Generic;
using Modelo;
using Datos;

namespace Negocio
{
    public class NegocioPasajes
    {
        public static void AgregarVentaPasaje(Pasajes pPasaje)
        {
            if (pPasaje == null)
                throw new Exception("El pasaje no es válido.");

            if (pPasaje.Clientes == null)
                throw new Exception("Debe seleccionar un cliente.");

            if (pPasaje.Vuelos == null)
                throw new Exception("Debe seleccionar un vuelo.");

            bool existe = DatosPasajes.ExistePasajeParaClienteYVuelo(
                pPasaje.Clientes.Pasaporte,
                pPasaje.Vuelos.Codigo);

            if (existe)
            {
                throw new Exception(
                    "Este cliente ya tiene un pasaje registrado para el vuelo seleccionado.");
            }

            DatosPasajes.AgregarVentaPasaje(pPasaje);
        }

        public static List<Pasajes> ListadoHistoricoCompras(Clientes pCliente)
        {
            List<Pasajes> pasaje =
                DatosPasajes.ListadoHistoricoCompras(pCliente);

            return pasaje;
        }
    }
}
