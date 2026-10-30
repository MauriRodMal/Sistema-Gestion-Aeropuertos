using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Text.RegularExpressions;

namespace Modelo
{
    public class Vuelos
    {
        private string codigo;
        private double precio;
        private int cantasientos;
        private DateTime fechaLlegada, fechaSalida;
        private Aeropuertos aeroSalida;
        private Aeropuertos aeroLlegada;

        public string Codigo 
        {
            get { return codigo; }
            set { codigo = value; }
        }

        public double Precio
        {
            get { return precio; }
            set 
            {
                if (value <= 0)
                    throw new Exception("El precio no puede ser negativo o igual a 0");

                precio = value; 
            }
        }

        public int CantAsientos
        {
            get { return cantasientos; }
            set
            {
                if (value < 100 || value > 300)
                    throw new Exception("Cantidad de asientos: minimo 100 - máximo 300");

                cantasientos = value;
            }
        }

        public DateTime FechaLlegada
        {
            get { return fechaLlegada; }
            set { fechaLlegada = value; }
        }

        public DateTime FechaSalida
        {
            get { return fechaSalida; }
            set { fechaSalida = value; }
        }

        public Aeropuertos AeroLlegada
        {
            get { return aeroLlegada; }
            set
            {
                if (value == null)
                    throw new Exception("Debe ingresar un aeropuerto de llegada");
                else
                    aeroLlegada = value;
            }
        }

        public Aeropuertos AeroSalida
        {
            get { return aeroSalida; }
            set
            {
                if (value == null)
                    throw new Exception("Debe ingresar un aeropuerto de salida");
                else
                    aeroSalida = value;
            }
        }

        public double CalPrecioBoleto()
        {
            double precio;
            precio = Precio + aeroLlegada.ImpLlegada + AeroSalida.ImpPartida;
            return precio;
        }

        public Vuelos(string pCodigo, DateTime pSalida, Aeropuertos pAerosalida, DateTime pLlegada, Aeropuertos pAerollegada, double pPrecio, int pCantasientos)
        {
            Codigo = pCodigo;                
            FechaSalida = pSalida;
            AeroSalida = pAerosalida;                  
            FechaLlegada = pLlegada;
            AeroLlegada = pAerollegada;  
            Precio = pPrecio;
            CantAsientos = pCantasientos;
        }

        public override string ToString()
        {
            return (Codigo + " - " +  AeroSalida);
        }
    }
}
