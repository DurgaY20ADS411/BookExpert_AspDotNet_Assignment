using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace DAL
{
    public class employeeCRUD
    {
        public Data dal = new Data();
        int i = 0;

        public async Task<DataTable> RetriveAll(SqlParameter[] parameters)
        {
            parameters = AddOperationType(parameters, "RetriveEmployees");
            return await dal.GetData("CRUDOperations", parameters);

        }
        public async Task<DataTable> GetEmployeeDesignationSalary(SqlParameter[] parameters)
        {
            parameters = AddOperationType(parameters, "GetEmployeeDesignationSalary");
            return await dal.GetData("CRUDOperations", parameters);

        }
        
        public async Task<DataTable> GetAllStates(SqlParameter[] parameters)
        {
            parameters = AddOperationType(parameters, "GetAllStates");
            return await dal.GetData("CRUDOperations", parameters);

        }
        public async Task<DataTable> RetrieveEmployeeByID(SqlParameter[] parameters)
        {
            parameters = AddOperationType(parameters, "RetrieveEmployeeByID");
            return await dal.GetData("CRUDOperations", parameters);

        }
        
        public async Task<int> InsertEmployee(SqlParameter[] parameters)
        {
            parameters = AddOperationType(parameters, "InsertEmployee");
            i = await dal.ExecuteCommand("CRUDOperations", parameters);
            return i;

        }
        public async Task<int> DeleteEmployee(SqlParameter[] parameters)
        {
            parameters = AddOperationType(parameters, "DeleteEmployee");
            i = await dal.ExecuteCommand("CRUDOperations", parameters);
            return i;

        }
        public async Task<int> UpdateEmployee(SqlParameter[] parameters)
        {
            parameters = AddOperationType(parameters, "UpdateEmployee");
            i = await dal.ExecuteCommand("CRUDOperations", parameters);
            return i;

        }
        private SqlParameter[] AddOperationType(SqlParameter[] parameters, string operationType)
        {
            var operationParam = new SqlParameter("@OperationType", SqlDbType.NVarChar, 50)
            {
                Value = operationType
            };

            if (parameters == null)
            {
                return new[] { operationParam };
            }
            else
            {
                var parameterList = parameters.ToList();
                parameterList.Add(operationParam);
                return parameterList.ToArray();
            }
        }
    }
}
