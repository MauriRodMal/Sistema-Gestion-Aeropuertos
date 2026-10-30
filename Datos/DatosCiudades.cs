using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Data.SqlClient;
using System.Data;
using Modelo;

namespace Datos
{
    public class DatosCiudades
    {
        public static void AgregarCiudad(Ciudades pCiudad)
        {
            SqlConnection conexion = new SqlConnection(Conexion.conexion);
            SqlCommand comando = new SqlCommand("AgregarCiudad", conexion);
            comando.CommandType = CommandType.StoredProcedure;

            comando.Parameters.AddWithValue("@Codigo", pCiudad.Codigo);
            comando.Parameters.AddWithValue("@Nombre", pCiudad.Nombre);
            comando.Parameters.AddWithValue("@Pais", pCiudad.Pais);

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
                    throw new Exception("Ya existe una ciudad con dicho código");
                else if (numero == -2)
                    throw new Exception("Ocurrió un error al agregar la ciudad");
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

        public static void ModificarCiudad(Ciudades pCiudad)
        {
            SqlConnection conexion = new SqlConnection(Conexion.conexion);
            SqlCommand comando = new SqlCommand("ModificarCiudad", conexion);
            comando.CommandType = CommandType.StoredProcedure;

            comando.Parameters.AddWithValue("@Codigo", pCiudad.Codigo);
            comando.Parameters.AddWithValue("@Nombre", pCiudad.Nombre);
            comando.Parameters.AddWithValue("@Pais", pCiudad.Pais);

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
                    throw new Exception("No existe una ciudad con dicho código");
                else if (numero == -2)
                    throw new Exception("Ocurrió un error al modificar la ciudad");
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

        public static void EliminarCiudad(Ciudades pCiudad)
        {
            SqlConnection conexion = new SqlConnection(Conexion.conexion);
            SqlCommand comando = new SqlCommand("EliminarCiudad", conexion);
            comando.CommandType = CommandType.StoredProcedure;

            comando.Parameters.AddWithValue("@Codigo", pCiudad.Codigo);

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
                    throw new Exception("No existe una ciudad con dicho código");
                else if (numero == -2)
                    throw new Exception("La ciudad no se puede eliminar porque tiene aeropuertos asociados");
                else if (numero == -3)
                    throw new Exception("Ocurrió un error al eliminar la ciudad");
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

        public static Ciudades BuscarCiudad(string pCiudad)
        {
            string nombre, pais;
            Ciudades ciudad = null;
            SqlDataReader reader = null;

            SqlConnection conexion = new SqlConnection(Conexion.conexion);
            SqlCommand comando = new SqlCommand("BuscarCiudad", conexion);
            comando.CommandType = CommandType.StoredProcedure;

            comando.Parameters.AddWithValue("@Codigo", pCiudad);

            try
            {
                conexion.Open();
                reader = comando.ExecuteReader();

                if (reader.HasRows)
                {
                    if (reader.Read())
                    {
                        nombre = reader["nombre"].ToString();
                        pais = reader["pais"].ToString();

                        ciudad = new Ciudades(pCiudad, nombre, pais);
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

            return ciudad;
        }
    }
}
