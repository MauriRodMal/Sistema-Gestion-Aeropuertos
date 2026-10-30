using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Text.RegularExpressions;

namespace Modelo
{
    public class Empleados
    {
        private string usuario, nomCompleto, labor, contraseña;

        public string Usuario
        {
            get { return usuario; }
            set
            {
                if (value == null || value.Trim() == "")
                    throw new Exception("El campo usuario no puede quedar vacío");
                else if (value.Length > 30)
                    throw new Exception("El usuario no debe superar los 30 caracteres");

                usuario = value;
            }
        }

        public string Contraseña
        {
            get { return contraseña; }
            set
            {
                if (value == null || value.Trim() == "")
                    throw new Exception("Debe ingresar una contraseña");
                else if (value.Length > 15)
                    throw new Exception("La contraseña no puede superar los 15 caracteres");

                contraseña = value;
            }
        }

        public string NomCompleto
        {
            get { return nomCompleto; }
            set
            {
                if (value == null || value.Trim() == "")
                    throw new Exception("El campo *Nombre* no puede quedar vacío");
                else if (value.Length > 20)
                    throw new Exception("El nombre no debe superar los 20 caracteres");

                nomCompleto = value;
            }
        }

        public string Labor
        {
            get { return labor; }
            set
            {
                if (value == null)
                    throw new Exception("Debe ingresar una labor");

                if (value.Trim() != "Gerente" && value.Trim() != "Vendedor" && value.Trim() != "Admin")
                    throw new Exception("La labor debe ser Gerente, Vendedor o Admin");

                labor = value.Trim();
            }
        }

        public Empleados(string pusuario, string pNomCompleto, string pContraseña, string pLabor) 
        {
            Usuario = pusuario;
            NomCompleto = pNomCompleto;
            Labor = pLabor;
            Contraseña = pContraseña;
        }

        public override string ToString()
        {
            return (Usuario + " - " + NomCompleto + " - " + Labor);
        }
    }
}
