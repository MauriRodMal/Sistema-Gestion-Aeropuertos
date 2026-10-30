using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using Modelo;
using Datos;

namespace Negocio
{
    public class NegocioEmpleados
    {
       
        public static Empleados BuscarEmpleado(string pEmpleado,string pContraseña)
        {
            Empleados emp = DatosEmpleados.BuscarEmpleado(pEmpleado);
            if (emp == null)
                throw new Exception("Los datos ingresados no son validos");
            else if (emp.Contraseña!=pContraseña)
                throw new Exception("Los datos ingresados no son validos");
            return emp;
        }
    }
}
