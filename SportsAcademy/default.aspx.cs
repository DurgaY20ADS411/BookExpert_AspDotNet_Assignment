using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Text.RegularExpressions;
using ClosedXML.Excel;
using DocumentFormat.OpenXml.Bibliography;
using DocumentFormat.OpenXml.Office2010.PowerPoint;
using DocumentFormat.OpenXml.Wordprocessing;
using System.IO;
using System.Xml.Linq;
using iTextSharp.text;
using iTextSharp.text.pdf;
using System.IO;
using Paragraph = iTextSharp.text.Paragraph;
using Document = iTextSharp.text.Document;
using PageSize = iTextSharp.text.PageSize;
using ListItem = System.Web.UI.WebControls.ListItem;
using TableCell = System.Web.UI.WebControls.TableCell;
using System.Configuration;
using Microsoft.Reporting.WebForms;

namespace SportsAcademy
{
    public partial class _default : System.Web.UI.Page
    {
        public DAL.employeeCRUD dal = new DAL.employeeCRUD();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindStates();
                BindStaff();
            }

        }
       
        private async void BindStates()
        {
            SqlParameter[] sp = new SqlParameter[] {

                    new SqlParameter("@Result", SqlDbType.Int) { Direction = ParameterDirection.Output }
                };
            DataTable dt = await dal.GetAllStates(sp);

            if (dt != null && dt.Rows.Count > 0)
            {
                ddlstate.DataSource = dt;
                ddlstate.DataTextField = "StateName";
                ddlstate.DataValueField = "StateID";
                ddlstate.DataBind();
            }

            ddlstate.Items.Insert(0, new ListItem("--Select State--", ""));
        }

        private async void BindStaff(string searchTerm = null)
        {
            try
            {
                SqlParameter[] sp = new SqlParameter[] {
                    new SqlParameter("@SearchValue", searchTerm ?? (object)DBNull.Value),
                    new SqlParameter("@Result", SqlDbType.Int) { Direction = ParameterDirection.Output }
                };
                DataTable dt = await dal.RetriveAll(sp);

                if (dt != null && dt.Rows.Count > 0)
                {
                    DataTable reversedTable = dt.Clone();
                    for (int i = dt.Rows.Count - 1; i >= 0; i--)
                    {
                        reversedTable.ImportRow(dt.Rows[i]);
                    }
                    gvStaff.DataSource = reversedTable;
                    gvStaff.DataBind();
                }
                else
                {
                    gvStaff.DataSource = null;
                    gvStaff.DataBind();
                }

            }

            catch (Exception ex)
            {
                string pageName = HttpContext.Current.Request.Url.AbsolutePath;
                //ErrorLogger.LogError(ex, pageName);

                if (!Response.IsClientConnected)
                {
                    return;
                }

                Response.Clear();
                Response.Redirect("ErrorPage.aspx", false);
                HttpContext.Current.ApplicationInstance.CompleteRequest();
            }
        }
        protected void gvStaff_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            string employeeID = e.CommandArgument.ToString();

            if (e.CommandName == "EditStaff")
            {
                string agentid = e.CommandArgument.ToString();
                LoadStaffDetails(agentid);
                createStaffform.Visible = true;
                gvStaff.Visible = false;
                btnCreateStaff.Visible = false;
                btnSubmit.Visible = false;
                btnUpdate.Visible = true;
                btnclear.Visible = true;
                btnExportExcel.Visible = false;
                cont.Visible = false;
            }
            else if (e.CommandName == "DeleteStaff")
            {
                DeleteStaff(employeeID);
            }
        }
        private async void DeleteStaff(string employeeID)
        {
            try
            {
                int id = int.Parse(employeeID); // ✅ Safely convert

                SqlParameter[] sp = new SqlParameter[] {
                new SqlParameter("@EmployeeRegisterID", employeeID),
                new SqlParameter("@Result", SqlDbType.Int) { Direction = ParameterDirection.Output }
             };

                int result = await dal.DeleteEmployee(sp);
                int outputResult = (int)sp.Last().Value;

                if (outputResult > 0)
                {
                    BindStaff(); // refresh
                }
            }
            catch (Exception ex)
            {
                Response.Redirect("ErrorPage.aspx", false);
                HttpContext.Current.ApplicationInstance.CompleteRequest();
            }
        }


        protected void gvOrders_RowDataBound(object sender, GridViewRowEventArgs e)
        {

            // Ensure it's a data row
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                // Get the search term from the search box
                string searchTerm = txtSearch.Text.Trim();
                DateTime searchDate;
                bool isDateSearch = DateTime.TryParse(searchTerm, out searchDate); // Check if it's a valid date

                if (!string.IsNullOrEmpty(searchTerm))
                {
                    // Adjusted Column Indexes Based on GridView Structure
                    for (int i = 0; i < e.Row.Cells.Count; i++)
                    {
                        TableCell cell = e.Row.Cells[i];

                        // Decode the text to retain original values
                        string originalText = Server.HtmlDecode(cell.Text);

                        // Skip highlighting the last column (Cancel Order column with checkbox)
                        if (i != 5 && !string.IsNullOrWhiteSpace(originalText))  // Adjust index if necessary
                        {
                            cell.Text = HighlightText(originalText, searchTerm);
                        }
                    }
                }

            }
        }
        protected async void btnExportExcel_Click(object sender, EventArgs e)
        {
            try
            {

                SqlParameter[] parameters = new SqlParameter[]
                {

                    new SqlParameter("@Result", SqlDbType.Int) { Direction = ParameterDirection.Output }
                };

                DataTable dtusers = await dal.RetriveAll(parameters); // Your DAL method

                if (dtusers == null || dtusers.Rows.Count == 0)
                {
                    // Handle case when no data is available
                    Response.Clear();
                    Response.ContentType = "text/plain";
                    Response.Write("No data available for export.");
                    Response.End();
                    return;
                }

                // Generate Excel file using ClosedXML
                using (var workbook = new XLWorkbook())
                {
                    var worksheet = workbook.Worksheets.Add("Employees");

                    // Add column headers
                    for (int colIndex = 0; colIndex < dtusers.Columns.Count; colIndex++)
                    {
                        worksheet.Cell(1, colIndex + 1).Value = dtusers.Columns[colIndex].ColumnName;
                        worksheet.Cell(1, colIndex + 1).Style.Font.Bold = true; // Make headers bold
                    }

                    // Add rows to the worksheet
                    for (int rowIndex = 0; rowIndex < dtusers.Rows.Count; rowIndex++)
                    {
                        for (int colIndex = 0; colIndex < dtusers.Columns.Count; colIndex++)
                        {
                            worksheet.Cell(rowIndex + 2, colIndex + 1).Value = dtusers.Rows[rowIndex][colIndex]?.ToString() ?? string.Empty;
                        }
                    }

                    // Set the response headers for Excel download
                    Response.Clear();
                    Response.Buffer = true;
                    Response.ContentType = "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet";
                    Response.AddHeader("content-disposition", "attachment;filename=Employees.xlsx");

                    using (var memoryStream = new System.IO.MemoryStream())
                    {
                        workbook.SaveAs(memoryStream);
                        memoryStream.Seek(0, System.IO.SeekOrigin.Begin);
                        memoryStream.CopyTo(Response.OutputStream);
                    }
                }

                // Finalize the response
                Response.Flush();
                Response.End();
            }

            catch (Exception ex)
            {
                string pageName = HttpContext.Current.Request.Url.AbsolutePath;
                //ErrorLogger.LogError(ex, pageName);

                if (!Response.IsClientConnected)
                {
                    return; // Prevent further processing if client disconnected
                }

                Response.Clear(); // Clear any output buffer
                Response.Redirect("ErrorPage.aspx", false);
                HttpContext.Current.ApplicationInstance.CompleteRequest();
            }
        }
        private async void LoadStaffDetails(string employeeID)
        {
            try
            {
                int id = int.Parse(employeeID); // ✅ Safely convert

                SqlParameter[] sp = new SqlParameter[] {
                    new SqlParameter("@EmployeeRegisterID", employeeID),
                    new SqlParameter("@Result", SqlDbType.Int) { Direction = ParameterDirection.Output }
                };
                DataTable dt = await dal.RetrieveEmployeeByID(sp);

                if (dt.Rows.Count > 0)
                {
                    DataRow row = dt.Rows[0];

                    // Personal Info
                    txtFullName.Text = row["Name"].ToString();

                    ddlGender.SelectedValue = row["Gender"].ToString();

                    txtJoinDate.Text = row["DOJ"] != DBNull.Value ? Convert.ToDateTime(row["DOJ"]).ToString("yyyy-MM-dd") : "";

                    txtDesignation.Text = row["Designation"].ToString();
                    txtSalary.Text = row["Salary"].ToString();
                    ddlstate.SelectedItem.Text = row["State"].ToString();
                    hfOldStaffID.Value = employeeID;
                    hfOperationMode.Value = "EditStaff";
                }
            }
            catch (Exception ex)
            {
                string pageName = HttpContext.Current.Request.Url.AbsolutePath;
                //ErrorLogger.LogError(ex, pageName);

                if (!Response.IsClientConnected)
                    return;

                Response.Clear();
                Response.Redirect("ErrorPage.aspx", false);
                HttpContext.Current.ApplicationInstance.CompleteRequest();
            }
        }

        protected async void UpdateStaff_Click(Object sender, EventArgs e)
        {
            try
            {

                // 1. Retrieve values from form controls
                string fullName = txtFullName.Text.Trim();

                string gender = ddlGender.SelectedValue;

                string designation = txtDesignation.Text.Trim();
                decimal salary = string.IsNullOrEmpty(txtSalary.Text) ? 0 : Convert.ToDecimal(txtSalary.Text);
                DateTime? hireDate = string.IsNullOrEmpty(txtJoinDate.Text) ? (DateTime?)null : Convert.ToDateTime(txtJoinDate.Text);



                if (hfOperationMode.Value == "EditStaff")
                {

                    SqlParameter[] parameters = new SqlParameter[] {
                    new SqlParameter("@EmployeeRegisterID",hfOldStaffID.Value),
                    new SqlParameter("@Name", fullName),

                    new SqlParameter("@Gender", gender),

                    new SqlParameter("@DOJ", hireDate),

                    new SqlParameter("@Designation", designation),

                    new SqlParameter("@Salary", salary),
                    new SqlParameter("@State",ddlstate.SelectedItem.Text),

                    new SqlParameter("@Result", SqlDbType.Int) { Direction = ParameterDirection.Output }
                    };

                    int result = await dal.UpdateEmployee(parameters);
                    int outputResult = (int)parameters.Last().Value;

                    if (outputResult > 0)
                    {
                        ResetStaffUI();
                        BindStaff();
                    }
                   
                    else
                    {
                        ResetStaffUI();
                        BindStaff();
                    }
                }

            }
            catch (Exception ex)
            {
                string pageName = HttpContext.Current.Request.Url.AbsolutePath;
                //ErrorLogger.LogError(ex, pageName);

                if (!Response.IsClientConnected)
                    return;

                Response.Clear();
                Response.Redirect("ErrorPage.aspx", false);
                HttpContext.Current.ApplicationInstance.CompleteRequest();
            }
        }

        private void ResetStaffUI()
        {
            createStaffform.Visible = false;
            gvStaff.Visible = true;
            btnSubmit.Visible = true;
            btnUpdate.Visible = false;
            btnExportExcel.Visible = true;

            btnCreateStaff.Visible = true;
            cont.Visible = true;
        }

        protected void cancel_click(object sender, EventArgs e)
        {
            gvStaff.Visible = true;


            createStaffform.Visible = false;

            btnExportExcel.Visible = true;
            btnCreateStaff.Visible = true;
            cont.Visible = true;
        }
        protected void btnSearch_Click(object sender, EventArgs e)
        {
            string searchTerm = txtSearch.Text.Trim();  // Capture search term from textbox

            // Call the LoadUsersData method with the selected filter and search term
            BindStaff(searchTerm);
        }
        private string HighlightText(string input, string searchTerm)
        {
            if (string.IsNullOrEmpty(searchTerm) || string.IsNullOrEmpty(input))
                return input;

            return Regex.Replace(input, Regex.Escape(searchTerm),
                match => $"<span style='background-color: yellow'>{match.Value}</span>",
                RegexOptions.IgnoreCase);
        }


        protected void btnCreateStaff_Click(object sender, EventArgs e)
        {
            btnCreateStaff.Visible = false;
            gvStaff.Visible = false;
            createStaffform.Visible = true;
            btnUpdate.Visible = false;

            btnExportExcel.Visible = false;
            cont.Visible = false;
        }
        protected void btncreatepassword_Click(object sender, EventArgs e)
        {
            gvStaff.Visible = false;

            createStaffform.Visible = false;
            btnUpdate.Visible = false;
            btnCreateStaff.Visible = false;

            btnExportExcel.Visible = false;
            cont.Visible = false;
        }
        protected async void CreateStaff_Click(object sender, EventArgs e)
        {
            try
            {
                // 1. Retrieve values from form controls
                string fullName = txtFullName.Text.Trim();

                string gender = ddlGender.SelectedValue;

                string designation = txtDesignation.Text.Trim();
                decimal salary = string.IsNullOrEmpty(txtSalary.Text) ? 0 : Convert.ToDecimal(txtSalary.Text);
                DateTime? hireDate = string.IsNullOrEmpty(txtJoinDate.Text) ? (DateTime?)null : Convert.ToDateTime(txtJoinDate.Text);



                SqlParameter[] parameters = new SqlParameter[] {

                    new SqlParameter("@Name", fullName),

                    new SqlParameter("@Gender", gender),

                    new SqlParameter("@DOJ", hireDate),

                    new SqlParameter("@Designation", designation),

                    new SqlParameter("@Salary", salary),
                    new SqlParameter("@State",ddlstate.SelectedItem.Text),

                    new SqlParameter("@Result", SqlDbType.Int) { Direction = ParameterDirection.Output }
                };

                // 5. Call DB Insert
                int result = await dal.InsertEmployee(parameters);
                int outputResult = (int)parameters.Last().Value;

                if (outputResult > 0)
                {
                    createStaffform.Visible = false;
                    btnCreateStaff.Visible = true;
                    gvStaff.Visible = true;

                    btnUpdate.Visible = false;
                    btnExportExcel.Visible = true;
                    cont.Visible = true;
                    BindStaff();
                }
            }
            catch (Exception ex)
            {
                string pageName = HttpContext.Current.Request.Url.AbsolutePath;
                //ErrorLogger.LogError(ex, pageName);

                if (!Response.IsClientConnected)
                    return;

                Response.Clear();
                Response.Redirect("ErrorPage.aspx", false);
                HttpContext.Current.ApplicationInstance.CompleteRequest();
            }
        }
        protected void gvAllUsers_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvStaff.PageIndex = e.NewPageIndex;
            BindStaff(); // Reload data after page index change
        }
        protected void  clear_click(object sender, EventArgs e)
        {
            txtDesignation.Text = string.Empty;
            txtSalary.Text = string.Empty;
            txtFullName.Text = string.Empty;
            txtJoinDate.Text = string.Empty;
            ddlstate.Items.Clear();
            ddlGender.Items.Clear();
        }

        protected async void btnExportPDF_Click(object sender, EventArgs e)
        {
            try
            {
                SqlParameter[] parameters = new SqlParameter[]
                {
                    new SqlParameter("@Result", SqlDbType.Int) { Direction = ParameterDirection.Output }
                };

                DataTable dtusers = await dal.RetriveAll(parameters);

                if (dtusers == null || dtusers.Rows.Count == 0)
                {
                    Response.Clear();
                    Response.ContentType = "text/plain";
                    Response.Write("No data available for export.");
                    Response.End();
                    return;
                }

                // Create a PDF document
                using (MemoryStream ms = new MemoryStream())
                {
                    Document pdfDoc = new Document(PageSize.A4, 10f, 10f, 20f, 10f);
                    PdfWriter.GetInstance(pdfDoc, ms);
                    pdfDoc.Open();

                    // Add a title
                    Paragraph title = new Paragraph("Employee Details")
                    {
                        Alignment = Element.ALIGN_CENTER
                    };
                    title.SpacingAfter = 20f;
                    pdfDoc.Add(title);

                    // Create PDF table with the same number of columns
                    PdfPTable table = new PdfPTable(dtusers.Columns.Count)
                    {
                        WidthPercentage = 100,
                        SpacingBefore = 10f,
                        HorizontalAlignment = Element.ALIGN_CENTER
                    };

                    // Add headers
                    foreach (DataColumn column in dtusers.Columns)
                    {
                        PdfPCell cell = new PdfPCell(new Phrase(column.ColumnName));
                        cell.BackgroundColor = BaseColor.LIGHT_GRAY;
                        table.AddCell(cell);
                    }

                    // Add data rows
                    foreach (DataRow row in dtusers.Rows)
                    {
                        foreach (var item in row.ItemArray)
                        {
                            table.AddCell(item?.ToString() ?? "");
                        }
                    }

                    pdfDoc.Add(table);
                    pdfDoc.Close();

                    // Send response to browser
                    Response.ContentType = "application/pdf";
                    Response.AddHeader("content-disposition", "attachment;filename=Employees.pdf");
                    Response.Cache.SetCacheability(HttpCacheability.NoCache);
                    Response.BinaryWrite(ms.ToArray());
                    Response.End();
                }
            }
            catch (Exception ex)
            {

            }
        }



        protected async void btnDeleteSelected_Click(object sender, EventArgs e)
        {
            List<int> selectedIDs = new List<int>();

            foreach (GridViewRow row in gvStaff.Rows)
            {
                System.Web.UI.WebControls.CheckBox chk = (System.Web.UI.WebControls.CheckBox)row.FindControl("chkRow");
                if (chk != null && chk.Checked)
                {
                    string idStr = gvStaff.DataKeys[row.RowIndex].Value.ToString();
                    if (int.TryParse(idStr, out int id))
                    {
                        selectedIDs.Add(id);
                    }
                }
            }

            if (selectedIDs.Count > 0)
            {
                foreach (int id in selectedIDs)
                {
                    SqlParameter[] sp = new SqlParameter[] {
                new SqlParameter("@EmployeeRegisterID", id),
                new SqlParameter("@Result", SqlDbType.Int) { Direction = ParameterDirection.Output }
            };

                    await dal.DeleteEmployee(sp);  // Assuming this method exists
                }

                BindStaff(); // Refresh grid
            }
        }

       
        [System.Web.Services.WebMethod]
        public static List<object> GetChartData()
        {
            List<object> chartData = new List<object>();

            string connStr = System.Configuration.ConfigurationManager.ConnectionStrings["sports"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                using (SqlCommand cmd = new SqlCommand(@"
            SELECT Designation, SUM(Salary) AS Salary
            FROM Employees
            GROUP BY Designation", conn))
                {
                    conn.Open();
                    SqlDataReader rdr = cmd.ExecuteReader();

                    while (rdr.Read())
                    {
                        chartData.Add(new
                        {
                            Designation = rdr["Designation"].ToString(),
                            TotalSalary = Convert.ToDecimal(rdr["Salary"])
                        });
                    }
                }
            }

            return chartData;
        }

     
    }
}