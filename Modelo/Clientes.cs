using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Text.RegularExpressions;

namespace Modelo
{
    public class Clientes
    {
        private string pasaporte, nombre, contraseña, numTarjeta;

        public string Pasaporte
        {
            get { return pasaporte; }
            set
            {
                if (value == null || !Regex.IsMatch(value, "^[a-zA-Z0-9]{9}$"))
                    throw new Exception("El número de pasaporte debe tener 9 caracteres alfanuméricos");

                pasaporte = value;
            }
        }

        public string Nombre
        {
            get { return nombre; }
            set
            {
                if (value == null || value.Trim() == "")
                    throw new Exception("El campo *Nombre* no puede estar vacío");
                else if (value.Length > 20)
                    throw new Exception("El nombre no puede superar los 20 caracteres");

                nombre = value;
            }
        }

        public string Contraseña
        {
            get { return contraseña; }
            set
            {
                if (value == null || value.Trim() == "")
                    throw new Exception("El campo *contraseña* no puede estar vacío");
                else if (value.Length > 15)
                    throw new Exception("La contraseña no debe superar los 15 caracteres");

                contraseña = value;
            }
        }
        
        public string Tarjeta
        {
            get { return numTarjeta; }
            set
            {
                if (value == null || !Regex.IsMatch(value, "^[0-9]{16}$"))
                    throw new Exception("El número de la tarjeta debe contener 16 dígitos");

                numTarjeta = value;
            }
        }

        public Clientes(string pPasaporte, string pNombre, string pContraseña, string pTarjeta)
        {
            Pasaporte = pPasaporte;
            Nombre = pNombre;
            Contraseña = pContraseña;
            Tarjeta = pTarjeta;
        }

        public string usuContra(string pContraseña) 
        {
            string contr = pContraseña;
            return contr;
        }

        public override string ToString()
        {
            return (Pasaporte + " - " + Nombre);
        }
    }
}
