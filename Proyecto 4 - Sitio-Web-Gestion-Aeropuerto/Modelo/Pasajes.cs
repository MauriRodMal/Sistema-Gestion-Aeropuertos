using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;

namespace Modelo
{
    public class Pasajes
    {
         int numVenta; 
         double   precio;
         DateTime fecha;
         Clientes cliente;
         Vuelos vuelo;

        public int NumVenta
        {
            get { return numVenta; }
            set { numVenta = value; }
        }

        public double Precio
        {
            get { return precio; }
            set
            {
                if (value <= 0)
                    throw new Exception("El precio del pasaje no puede ser negativo o cero");
                else
                {
                    precio = value;
                }
            }
        }

        public DateTime Fecha
        {
            get { return fecha; }
            set {
                     
                fecha = value; }
        }

        public Clientes Clientes
        {
            get { return cliente; }
            set 
            {
                if (value == null)
                    throw new Exception("Debe seleccionar un cliente");

                cliente = value;
            }
        }

        public Vuelos Vuelos
        {
            get { return vuelo; }
            set
            {
                if (value == null)
                    throw new Exception("Debe seleccionar un vuelo");

                vuelo = value;
            }
        }

        public Pasajes(int pnumVenta,double  pPrecio, DateTime pFecha, Clientes pCliente, Vuelos pVuelo)
        {
            NumVenta = pnumVenta;
            Precio = pPrecio;
            Fecha = pFecha;
            Clientes = pCliente;
            Vuelos = pVuelo;
        }

        public override string ToString()
        {
            return (NumVenta + " - " + Precio + " - " + Fecha + " - " + Clientes + " - " + Vuelos);
        }
    }
}
