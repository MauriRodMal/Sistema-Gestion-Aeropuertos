using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Data.SqlClient;
using System.Data;
using Modelo;

namespace Datos
{
    public class DatosEmpleados
    {
     
        public static Empleados BuscarEmpleado(string pEmpleado)
        {
            string nombre, contraseña, labor;
            Empleados empleado = null;
            SqlDataReader reader = null;

            SqlConnection conexion = new SqlConnection(Conexion.conexion);
            SqlCommand comando = new SqlCommand("BuscarEmpleado", conexion);
            comando.CommandType = CommandType.StoredProcedure;

            comando.Parameters.AddWithValue("@Usuario", pEmpleado);

            try
            {
                conexion.Open();
                reader = comando.ExecuteReader();

                if (reader.HasRows)
                {
                    if (reader.Read())
                    {
                        nombre = reader["nombre"].ToString();
                        contraseña = reader["contraseña"].ToString();
                        labor = reader["labor"].ToString();

                        empleado = new Empleados(pEmpleado, nombre, contraseña, labor);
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

            return empleado;
        }
    }
}
