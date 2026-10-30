using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Data.SqlClient;
using System.Data;
using Modelo;

namespace Datos
{
    public class DatosVuelos
    {
        public static void AgregarVuelo(Vuelos pVuelo)
        {
            SqlConnection conexion = new SqlConnection(Conexion.conexion);
            SqlCommand comando = new SqlCommand("AgregarVuelo", conexion);
            comando.CommandType = CommandType.StoredProcedure;

            comando.Parameters.AddWithValue("@Codigo", pVuelo.Codigo);
            comando.Parameters.AddWithValue("@PrecioPasaj", pVuelo.Precio);
            comando.Parameters.AddWithValue("@CantAsientos", pVuelo.CantAsientos);
            comando.Parameters.AddWithValue("@FechaSalida", pVuelo.FechaSalida);
            comando.Parameters.AddWithValue("@FechaLlegada", pVuelo.FechaLlegada);
            comando.Parameters.AddWithValue("@CodDestino", pVuelo.AeroLlegada.Codigo);
            comando.Parameters.AddWithValue("@CodOrigen", pVuelo.AeroSalida.Codigo);

            SqlParameter devuelto = new SqlParameter("@Devuelto", SqlDbType.Int);
            devuelto.Direction = ParameterDirection.ReturnValue;
            comando.Parameters.Add(devuelto);

            int numero = 0;

            try
            {
                conexion.Open();
                comando.ExecuteNonQuery();

                numero = (int)devuelto.Value;

                if (numero == -1)
                    throw new Exception("Ya existe un vuelo con este código");
                else if (numero == -2)
                    throw new Exception("El código del aeropuerto de origen no existe");
                else if (numero == -3)
                    throw new Exception("El código del aeropuerto de destino no existe");
                else if (numero == -4)
                    throw new Exception("El aeropuerto de origen y destino no pueden ser iguales");
                else if (numero == -5)
                    throw new Exception("Ocurrió un error inesperado");
            }
            catch
            {
                throw;
            }
            finally
            {
                conexion.Close();
            }
        }

        public static Vuelos BuscarVuelo(string pVuelo)
        {
            string codigo;
            double precio;
            int cantAsientos;
            string pOri, pDes;
            DateTime fechSalida, fechLlegada;
            Vuelos busvuelo = null;
            SqlDataReader reader = null;

            SqlConnection conexion = new SqlConnection(Conexion.conexion);
            SqlCommand comando = new SqlCommand("BuscarVuelo", conexion);
            comando.CommandType = CommandType.StoredProcedure;

            comando.Parameters.AddWithValue("@Codigo", pVuelo);

            try
            {
                conexion.Open();
                reader = comando.ExecuteReader();

                if (reader.HasRows)
                {
                    if (reader.Read())
                    {
                        codigo = Convert.ToString(reader["Codigo"]);
                        fechSalida = Convert.ToDateTime(reader["fechaSalida"]);
                        fechLlegada = Convert.ToDateTime(reader["fechaLlegada"]);
                        precio = Convert.ToDouble(reader["precioPasaj"]);
                        cantAsientos = Convert.ToInt32(reader["cantAsientos"]);
                        pOri = reader["codOrigen"].ToString();
                        pDes = reader["codDestino"].ToString();

                        Aeropuertos origen = DatosAeropuertos.BuscarAeropuerto(pOri);
                        Aeropuertos destino = DatosAeropuertos.BuscarAeropuerto(pDes);

                        busvuelo = new Vuelos(codigo, fechSalida, origen, fechLlegada, destino, precio, cantAsientos);
                    }
                }
            }
            catch
            {
                throw;
            }
            finally
            {
                if (reader != null)
                    reader.Close();

                conexion.Close();
            }

            return busvuelo;
        }

        public static List<Vuelos> ListadoPartida(Aeropuertos pAero)
        {
            string codigo;
            double precio;
            int cantAsientos;
            DateTime fechaLlegada, fechaSalida;
            String aOrigen;
            SqlDataReader reader = null;

            List<Vuelos> lPartida = new List<Vuelos>();

            SqlConnection conexion = new SqlConnection(Conexion.conexion);
            SqlCommand comando = new SqlCommand("ListadoPartida", conexion);
            comando.CommandType = CommandType.StoredProcedure;

            comando.Parameters.AddWithValue("@codAeropuerto", pAero.Codigo);

            try
            {
                conexion.Open();
                reader = comando.ExecuteReader();

                if (reader.HasRows)
                {
                    while (reader.Read())
                    {
                        codigo = reader["codigo"].ToString();
                        precio = Convert.ToDouble(reader["precioPasaj"]);
                        cantAsientos = Convert.ToInt32(reader["cantAsientos"]);
                        fechaLlegada = Convert.ToDateTime(reader["fechaLlegada"]);
                        fechaSalida = Convert.ToDateTime(reader["fechaSalida"]);
                        aOrigen = reader["codDestino"].ToString();

                        
                        Aeropuertos origen = DatosAeropuertos.BuscarAeropuerto(aOrigen);

                        Vuelos partida = new Vuelos(codigo, fechaSalida, pAero, fechaLlegada, origen, precio, cantAsientos);
                        lPartida.Add(partida);
                    }
                }
            }
            catch
            {
                throw;
            }
            finally
            {
                if (reader != null)
                    reader.Close();

                conexion.Close();
            }
            return lPartida;
        }

        public static List<Vuelos> ListadoArribos(Aeropuertos pAero)
        {
            string codigo;
            double precio;
            int cantAsientos;
            DateTime fechaLlegada, fechaSalida;
            string aOrigen;
            SqlDataReader reader = null;

            List<Vuelos> lArribos = new List<Vuelos>();

            SqlConnection conexion = new SqlConnection(Conexion.conexion);
            SqlCommand comando = new SqlCommand("ListadoArribos", conexion);
            comando.CommandType = CommandType.StoredProcedure;

            comando.Parameters.AddWithValue("@codAeropuerto", pAero.Codigo);

            try
            {
                conexion.Open();
                reader = comando.ExecuteReader();

                if (reader.HasRows)
                {
                    while (reader.Read())
                    {
                        codigo = reader["codigo"].ToString();
                        precio = Convert.ToDouble(reader["precioPasaj"]);
                        cantAsientos = Convert.ToInt32(reader["cantAsientos"]);
                        fechaLlegada = Convert.ToDateTime(reader["fechaLlegada"]);
                        fechaSalida = Convert.ToDateTime(reader["fechaSalida"]);
                        aOrigen = reader["codOrigen"].ToString();
                        Aeropuertos origen = DatosAeropuertos.BuscarAeropuerto(aOrigen);

                        Vuelos arribos = new Vuelos(codigo, fechaSalida, origen, fechaLlegada, pAero, precio, cantAsientos);
                        lArribos.Add(arribos);
                    }
                }
            }
            catch
            {
                throw;
            }
            finally
            {
                if (reader != null)
                    reader.Close();

                conexion.Close();
            }
            return lArribos;
        } 

    }
}

