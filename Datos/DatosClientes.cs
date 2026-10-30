using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Data.SqlClient;
using System.Data;
using Modelo;

namespace Datos
{
    public class DatosClientes
    {
        public static void AgregarCliente(Clientes pCliente)
        {
            SqlConnection conexion = new SqlConnection(Conexion.conexion);
            SqlCommand comando = new SqlCommand("AgregarCliente", conexion);
            comando.CommandType = CommandType.StoredProcedure;

            comando.Parameters.AddWithValue("@Pasaporte", pCliente.Pasaporte);
            comando.Parameters.AddWithValue("@NomCliente", pCliente.Nombre);
            comando.Parameters.AddWithValue("@contraseña", pCliente.Contraseña);
            comando.Parameters.AddWithValue("@Tarjeta", pCliente.Tarjeta);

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
                    throw new Exception("El cliente ya existe");
                else if (numero == -2)
                    throw new Exception("Ocurrió un error al agregar el cliente");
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

        public static void ModificarCliente(Clientes pCliente)
        {
            SqlConnection conexion = new SqlConnection(Conexion.conexion);
            SqlCommand comando = new SqlCommand("ModificarCliente", conexion);
            comando.CommandType = CommandType.StoredProcedure;

            comando.Parameters.AddWithValue("@Pasaporte", pCliente.Pasaporte);
            comando.Parameters.AddWithValue("@NomCliente", pCliente.Nombre);
            comando.Parameters.AddWithValue("@contraseña", pCliente.Contraseña);
            comando.Parameters.AddWithValue("@Tarjeta", pCliente.Tarjeta);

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
                    throw new Exception("El cliente con el pasaporte solicitado no existe");
                else if (numero == -2)
                    throw new Exception("Ocurrió un error al modificar el cliente");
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

        public static void EliminarCliente(Clientes pCliente)
        {
            SqlConnection conexion = new SqlConnection(Conexion.conexion);
            SqlCommand comando = new SqlCommand("EliminarCliente", conexion);
            comando.CommandType = CommandType.StoredProcedure;

            comando.Parameters.AddWithValue("@Pasaporte", pCliente.Pasaporte);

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
                    throw new Exception("El cliente con el pasaporte solicitado no existe");
                else if (numero == -2)
                    throw new Exception("El cliente no se puede eliminar porque tiene pasajes asociados");
                else if (numero == -3)
                    throw new Exception("Ocurrió un error al eliminar el cliente");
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

        public static Clientes BuscarCliente(string pCliente)
        {
            string nomCliente, contraseña, tarjeta;
            Clientes cliente = null;
            SqlDataReader reader = null;

            SqlConnection conexion = new SqlConnection(Conexion.conexion);
            SqlCommand comando = new SqlCommand("BuscarCliente", conexion);
            comando.CommandType = CommandType.StoredProcedure;

            comando.Parameters.AddWithValue("@Pasaporte", pCliente);

            try
            {
                conexion.Open();
                reader = comando.ExecuteReader();

                if (reader.HasRows)
                {
                    if (reader.Read())
                    {
                        nomCliente = reader["nomCliente"].ToString();
                        contraseña = reader["contraseña"].ToString();
                        tarjeta = reader["tarjeta"].ToString();

                        cliente = new Clientes(pCliente, nomCliente, contraseña, tarjeta);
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

            return cliente;
        }
    }
}
