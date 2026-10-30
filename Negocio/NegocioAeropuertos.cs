using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using Modelo;
using Datos;

namespace Negocio
{
    public class NegocioAeropuertos
    {
        public static void AgregarAeropuerto(Aeropuertos pAero)
        {
            DatosAeropuertos.AgregarAeropuerto(pAero);
        }

        public static void ModificarAeropuerto(Aeropuertos pAero)
        {
            DatosAeropuertos.ModificarAeropuerto(pAero);
        }

        public static void EliminarAeropuerto(Aeropuertos pAero)
        {
            DatosAeropuertos.EliminarAeropuerto(pAero);
        }

        public static Aeropuertos BuscarAeropuerto(string pAero)
        {
            Aeropuertos aero = DatosAeropuertos.BuscarAeropuerto(pAero);
            return aero;
        }

        public static List<Aeropuertos> ListadoAeropuertos()
        {
            List<Aeropuertos> colAero = DatosAeropuertos.ListadoAeropuertos();
            return colAero;
        }

    }
}
