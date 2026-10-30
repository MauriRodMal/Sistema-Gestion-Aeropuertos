using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using Modelo;
using Datos;

namespace Negocio
{
    public class NegocioClientes
    {
        
        public static void AgregarCliente(Clientes pCliente)
        {
            DatosClientes.AgregarCliente(pCliente);
        }

        public static void ModificarCliente(Clientes pCliente)
        {
            DatosClientes.ModificarCliente(pCliente);
        }

        public static void EliminarCliente(Clientes pCliente)
        {
            DatosClientes.EliminarCliente(pCliente);
        }

        public static Clientes BuscarCliente(string pCliente)
        {
            Clientes cliente = DatosClientes.BuscarCliente(pCliente);
           
            return cliente;
        }

        public static Clientes LogueoCliente(string pCliente, string pContraseña)
        {
            Clientes cliente = DatosClientes.BuscarCliente(pCliente);
            if (cliente == null)
                throw new Exception("Los datos ingresados no son validos");
            else if (cliente.Contraseña != pContraseña)
                throw new Exception("Los datos ingresados no son validos");

            return cliente;
        }
    }
}
