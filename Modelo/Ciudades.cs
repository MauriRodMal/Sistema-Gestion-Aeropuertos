using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Text.RegularExpressions;

namespace Modelo
{
    public class Ciudades
    {
        private string codigo, nombre, pais;

        public string Codigo
        {
            get { return codigo; }
            set
            {
                if (value == null || !Regex.IsMatch(value, "^[a-zA-Z]{6}$"))
                    throw new Exception("El código debe contener 6 letras");

                codigo = value;
            }
        }

        public string Nombre
        {
            get { return nombre; }
            set
            {
                if (value == null || value.Trim() == "")
                    throw new Exception("El nombre de la ciudad no puede estar vacío");
                else if (value.Length > 30)
                    throw new Exception("El nombre de la ciudad no debe superar los 30 caracteres");

                nombre = value;
            }
        }

        public string Pais
        {
            get { return pais; }
            set
            {
                if (value == null || value.Trim() == "")
                    throw new Exception("El nombre del país no puede estar vacío");
                else if (value.Length > 30)
                    throw new Exception("El nombre del país no debe superar los 30 caracteres");

                pais = value;
            }
        }

        public Ciudades(string pCodigo, string pNombre, string pPais)
        {
            Codigo = pCodigo;
            Nombre = pNombre;
            Pais = pPais;
        }

        public override string ToString()
        {
            return (Codigo + " - " + Nombre + " - " + Pais);
        }
    }
}
