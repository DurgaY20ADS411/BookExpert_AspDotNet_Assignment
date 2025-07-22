using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Threading.Tasks;

namespace DAL
{
    public class Data
    {
        private string GetConnectionString()
        {
            return ConfigurationManager.ConnectionStrings["sports"].ConnectionString;
        }
        public async Task<int> ExecuteCommand(string storedProcedure, SqlParameter[] parameters)
        {
            using (SqlConnection con = new SqlConnection(GetConnectionString()))
            {
                using (SqlCommand cmd = new SqlCommand(storedProcedure, con))
                {
                    cmd.CommandType = CommandType.StoredProcedure;

                    if (parameters != null)
                    {
                        cmd.Parameters.AddRange(parameters);
                    }

                    // Add a parameter to capture the return value
                    SqlParameter returnValue = new SqlParameter
                    {
                        Direction = ParameterDirection.ReturnValue
                    };
                    cmd.Parameters.Add(returnValue);

                    try
                    {
                        await con.OpenAsync();
                        await cmd.ExecuteNonQueryAsync();

                        // Retrieve the stored procedure's return value
                        int result = (int)returnValue.Value;
                        return result;
                    }
                    catch (SqlException ex)
                    {
                        throw new Exception("Database operation failed: " + ex.Message);
                    }
                    finally
                    {
                        con.Close();
                    }
                }
            }
        }

        // New method to execute SELECT queries and return a DataTable
        public async Task<DataTable> GetData(string storedProcedure, SqlParameter[] parameters = null)
        {
            using (SqlConnection con = new SqlConnection(GetConnectionString()))
            {
                using (SqlCommand cmd = new SqlCommand(storedProcedure, con))
                {
                    cmd.CommandType = CommandType.StoredProcedure;

                    if (parameters != null)
                    {
                        cmd.Parameters.AddRange(parameters);
                    }

                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        try
                        {
                            //con.Open();
                            //da.Fill(dt);
                            await con.OpenAsync();
                            await Task.Run(() => da.Fill(dt)); // Asynchronous data fill
                        }
                        catch (SqlException ex)
                        {
                            throw new Exception("Data retrieval failed: " + ex.Message);
                        }
                        finally
                        {
                            con.Close();
                        }
                        return dt;
                    }
                }
            }
        }
    }
}
