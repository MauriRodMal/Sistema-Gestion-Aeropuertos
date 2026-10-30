using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Data.SqlClient;
using System.Data;
using Modelo;

namespace Datos
{
    public class DatosAeropuertos
    {
        public static void AgregarAeropuerto(Aeropuertos pAero)
        {
            SqlConnection conexion = new SqlConnection(Conexion.conexion);
            SqlCommand comando = new SqlCommand("AgregarAeropuerto", conexion);
            comando.CommandType = CommandType.StoredProcedure;

            comando.Parameters.AddWithValue("@Codigo", pAero.Codigo);
            comando.Parameters.AddWithValue("@Nombre", pAero.Nombre);
            comando.Parameters.AddWithValue("@Direccion", pAero.Direccion);
            comando.Parameters.AddWithValue("@ImpuestoPar", pAero.ImpPartida);
            comando.Parameters.AddWithValue("@ImpuestoLle", pAero.ImpLlegada);
            comando.Parameters.AddWithValue("@CodCIUDAD", pAero.Ciudad.Codigo);
            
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
                    throw new Exception("El aeropuerto ya existe");
                else if (numero == -2)
                    throw new Exception("La ciudad indicada no existe");
                else if (numero == -3)
                    throw new Exception("Ocurrió un error al agregar el aeropuerto");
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

        public static void ModificarAeropuerto(Aeropuertos pAero)
        {
            SqlConnection conexion = new SqlConnection(Conexion.conexion);
            SqlCommand comando = new SqlCommand("ModificarAeropuerto", conexion);
            comando.CommandType = CommandType.StoredProcedure;

            comando.Parameters.AddWithValue("@Codigo", pAero.Codigo);
            comando.Parameters.AddWithValue("@Nombre", pAero.Nombre);
            comando.Parameters.AddWithValue("@Direccion", pAero.Direccion);
            comando.Parameters.AddWithValue("@ImpuestoPar", pAero.ImpPartida);
            comando.Parameters.AddWithValue("@ImpuestoLle", pAero.ImpLlegada);
            comando.Parameters.AddWithValue("@CodCIUDAD", pAero.Ciudad.Codigo);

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
                    throw new Exception("El aeropuerto con el código solicitado no existe");
                else if (numero == -2)
                    throw new Exception("La ciudad indicada no existe");
                else if (numero == -3)
                    throw new Exception("Ocurrió un error al modificar el aeropuerto");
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

        public static void EliminarAeropuerto(Aeropuertos pAero)
        {
            SqlConnection conexion = new SqlConnection(Conexion.conexion);
            SqlCommand comando = new SqlCommand("EliminarAeropuerto", conexion);
            comando.CommandType = CommandType.StoredProcedure;

            comando.Parameters.AddWithValue("@Codigo", pAero.Codigo);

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
                    throw new Exception("El aeropuerto con el código solicitado no existe");
                else if (numero == -2)
                    throw new Exception("No se puede eliminar el aeropuerto porque tiene vuelos asociados");
                else if (numero == -3)
                    throw new Exception("Ocurrió un error al eliminar el aeropuerto");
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

        public static Aeropuertos BuscarAeropuerto(string pAero)
        {
            string nombre, direccion, pciudad;
            double impPar, impLle;
            Aeropuertos aeropuerto = null;
            SqlDataReader reader = null;

            SqlConnection conexion = new SqlConnection(Conexion.conexion);
            SqlCommand comando = new SqlCommand("BuscarAeropuerto", conexion);
            comando.CommandType = CommandType.StoredProcedure;

            comando.Parameters.AddWithValue("@Codigo", pAero);

            try
            {
                conexion.Open();
                reader = comando.ExecuteReader();

                if (reader.HasRows)
                {
                    if (reader.Read())
                    {
                        nombre = reader["nombre"].ToString();
                        direccion = reader["direccion"].ToString();
                        impPar = Convert.ToDouble(reader["impuestoPar"]);
                        impLle = Convert.ToDouble(reader["impuestoLle"]);
                        pciudad = reader["codCiudad"].ToString();

                        Ciudades ciudad = DatosCiudades.BuscarCiudad(pciudad);

                        aeropuerto = new Aeropuertos(pAero, nombre, direccion, impPar, impLle, ciudad);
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

            return aeropuerto;
        }

        public static List<Aeropuertos> ListadoAeropuertos()
        {
            string codigo, nombre, direccion;
            double impPartida, impLlegada;
            string ciudad;
            SqlDataReader reader = null;

            List<Aeropuertos> aero = new List<Aeropuertos>();

            SqlConnection conexion = new SqlConnection(Conexion.conexion);
            SqlCommand comando = new SqlCommand("ListadoAeropuertos", conexion);
            comando.CommandType = CommandType.StoredProcedure;

            try
            {
                conexion.Open();
                reader = comando.ExecuteReader();

                if (reader.HasRows)
                {
                    while (reader.Read())
                    {
                        codigo = reader["codigo"].ToString();
                        nombre = reader["nombre"].ToString();
                        direccion = reader["direccion"].ToString();
                        impPartida = Convert.ToDouble(reader["impuestoPar"]);
                        impLlegada = Convert.ToDouble(reader["impuestoLle"]);
                        ciudad = reader["codCiudad"].ToString();

                        Ciudades pCiudad = DatosCiudades.BuscarCiudad(ciudad);

                        Aeropuertos lista = new Aeropuertos(codigo, nombre, direccion, impPartida, impLlegada, pCiudad);
                        aero.Add(lista);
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

            return aero;
        }
    }
}
