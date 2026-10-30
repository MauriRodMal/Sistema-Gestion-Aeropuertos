using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Text.RegularExpressions;

namespace Modelo
{
    public class Aeropuertos
    {
        private string codigo, nombre, direccion;
        private double impPartida, impLlegada;
        private Ciudades ciudad;

        public string Codigo
        {
            get { return codigo; }
            set
            {
                if (value == null || !Regex.IsMatch(value, "^[a-zA-Z]{3}$"))
                    throw new Exception("El código debe contener 3 letras");

                codigo = value;
            }
        }

        public string Nombre
        {
            get { return nombre; }
            set
            {
                if (value == null || value.Trim() == "")
                    throw new Exception("Debe ingresar el nombre del aeropuerto");
                else if (value.Length > 20)
                    throw new Exception("Caracteres máximos aceptados = 20");

                nombre = value;
            }
        }

        public string Direccion
        {
            get { return direccion; }
            set
            {
                if (value == null || value.Trim() == "")
                    throw new Exception("Debe ingresar la dirección del aeropuerto");
                else if (value.Length > 20)
                    throw new Exception("Caracteres máximos aceptados = 20");

                direccion = value;
            }
        }

        public double ImpPartida
        {
            get { return impPartida; }
            set
            {
                if (value < 0)
                    throw new Exception("El impuesto de partida debe ser CERO o MAYOR");

                impPartida = value;
            }
        }

        public double ImpLlegada
        {
            get { return impLlegada; }
            set
            {
                if (value < 0)
                    throw new Exception("El impuesto de llegada debe ser CERO o MAYOR");

                impLlegada = value;
            }
        }

        public Ciudades Ciudad
        {
            get { return ciudad; }
            set
            {
                if (value == null)
                    throw new Exception("Debe ingresar una ciudad");
                else
                    ciudad = value;
            }
        }

        public Aeropuertos (string pCodigo, string pNombre, string pDireccion, double pImpPartida, double pImpLLegada, Ciudades pCiudad)
        {
           Codigo = pCodigo;
           Nombre = pNombre;
           Direccion = pDireccion;
           ImpPartida = pImpPartida;
           ImpLlegada = pImpLLegada;
           Ciudad = pCiudad;
        }

        public override string ToString()
        {
            return (Codigo + " - " + Nombre + " - " + Direccion + " - " + Ciudad.Nombre);
        }
    }
}
