using System;
using System.Collections.Generic;
using System.Text.RegularExpressions;
using Modelo;
using Datos;

namespace Negocio
{
    public class NegocioVuelos
    {
        public static void AgregarVuelo(Vuelos pVuelo)
        {
            if (pVuelo.FechaSalida < DateTime.Now)
                throw new Exception("La fecha de Partida no puede ser anterior a la fecha actual.");

            if (pVuelo.FechaLlegada <= pVuelo.FechaSalida)
                throw new Exception("La fecha de Arribo debe ser mayor a la fecha de Partida.");

            DatosVuelos.AgregarVuelo(pVuelo);
        }

        public static Vuelos BuscarVuelo(string pVuelo)
        {
            Vuelos vuelo = DatosVuelos.BuscarVuelo(pVuelo);
            return vuelo;
        }

        public static List<Vuelos> ListadoPartida(Aeropuertos pAero)
        {
            List<Vuelos> colVuelos = DatosVuelos.ListadoPartida(pAero);
            return colVuelos;
        }

        public static List<Vuelos> ListadoArribos(Aeropuertos pAero)
        {
            List<Vuelos> colVuelos = DatosVuelos.ListadoArribos(pAero);
            return colVuelos;
        }

        public static string codigoV(DateTime pFecha, Aeropuertos pAero)
        {
            string codigo = pFecha.ToString("yyyyMMddHHmm") + pAero.Codigo.ToUpper();

            if (!Regex.IsMatch(codigo, @"^[0-9]{12}[A-Z]{3}$"))
                throw new Exception("El código del vuelo no cumple el formato");

            return codigo;
        }

        public static bool ValidarVuelo(Aeropuertos aSalida, Aeropuertos aLlegada)
        {
            if (aSalida.Codigo == aLlegada.Codigo)
                return true;
            else
                return false;
        }
    }
}