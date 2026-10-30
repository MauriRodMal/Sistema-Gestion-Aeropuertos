using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Data.SqlClient;
using System.Data;
using Modelo;

namespace Datos
{
    public class DatosPasajes
    {
        public static void AgregarVentaPasaje(Pasajes pPasaje)
        {
            SqlConnection conexion = new SqlConnection(Conexion.conexion);
            SqlCommand comando = new SqlCommand("AgregarVentaPasaje", conexion);
            comando.CommandType = CommandType.StoredProcedure;

            comando.Parameters.AddWithValue("@PasCliente", pPasaje.Clientes.Pasaporte);
            comando.Parameters.AddWithValue("@CodVuelo", pPasaje.Vuelos.Codigo);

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
                    throw new Exception("El vuelo no existe");
                else if (numero == -2)
                    throw new Exception("El cliente no existe");
                else if (numero == -3)
                    throw new Exception("El vuelo seleccionado no tiene más asientos disponibles");
                else if (numero == -4)
                    throw new Exception("No se puede comprar un pasaje para un vuelo que ya salió");
                else if (numero == -5)
                    throw new Exception("Ocurrió un error al registrar la venta del pasaje");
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

        public static List<Pasajes> ListadoHistoricoCompras(Clientes pCliente)
        {
            string pVuelo;
            double precio;
            int codigo;
            DateTime fecha;
            SqlDataReader reader = null;

            List<Pasajes> hcompras = new List<Pasajes>();

            SqlConnection conexion = new SqlConnection(Conexion.conexion);
            SqlCommand comando = new SqlCommand("ListadoHistoricoCompras", conexion);
            comando.CommandType = CommandType.StoredProcedure;

            comando.Parameters.AddWithValue("@pasCodigo", pCliente.Pasaporte);

            try
            {
                conexion.Open();
                reader = comando.ExecuteReader();

                if (reader.HasRows)
                {
                    while (reader.Read())
                    {
                        codigo = Convert.ToInt32(reader["numVenta"]);
                        precio = Convert.ToDouble(reader["preTotal"]);
                        fecha = Convert.ToDateTime(reader["fechaCompra"]);
                        pVuelo = reader["codVuelo"].ToString();

                        Vuelos vuelo = DatosVuelos.BuscarVuelo(pVuelo);
                        
                        Pasajes hpasaje = new Pasajes(codigo, precio, fecha, pCliente, vuelo);
                        hcompras.Add(hpasaje);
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

            return hcompras;
        }

        public static bool ExistePasajeParaClienteYVuelo(string pPasaporte, string pCodVuelo)
        {
            SqlConnection conexion = new SqlConnection(Conexion.conexion);
            SqlCommand comando = new SqlCommand("ExistePasajeParaClienteYVuelo", conexion);

            comando.CommandType = CommandType.StoredProcedure;
            comando.Parameters.AddWithValue("@PasCliente", pPasaporte);
            comando.Parameters.AddWithValue("@CodVuelo", pCodVuelo);

            bool existe = false;

            try
            {
                conexion.Open();

                existe = Convert.ToInt32(comando.ExecuteScalar()) > 0;
            }
            catch
            {
                throw;
            }
            finally
            {
                conexion.Close();
            }

            return existe;
        }

    }
}
