using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using Modelo;
using Datos;

namespace Negocio
{
    public class NegocioCiudades
    {
        public static void AgregarCiudad(Ciudades pCiudad)
        {
            DatosCiudades.AgregarCiudad(pCiudad);
        }

        public static void ModificarCiudad(Ciudades pCiudad)
        {
            DatosCiudades.ModificarCiudad(pCiudad);
        }

        public static void EliminarCiudad(Ciudades pCiudad)
        {
            DatosCiudades.EliminarCiudad(pCiudad);
        }

        public static Ciudades BuscarCiudad(string pCiudad)
        {
            Ciudades ciudad = DatosCiudades.BuscarCiudad(pCiudad);
            return ciudad;
        }
    }
}
