<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="default.aspx.cs" Inherits="SportsAcademy._default" Async="true" %>

<%@ Register Assembly="Microsoft.ReportViewer.WebForms"
    Namespace="Microsoft.Reporting.WebForms"
    TagPrefix="rsweb" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Book Expert</title>
    <style>
        .container1 {
            max-width: 1000px;
            margin: auto;
            background: #ffffff;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0px 0px 12px rgba(0, 0, 0, 0.15);
            /* margin-top: 150px;*/
        }

        h2 {
            text-align: center;
            color: black;
            margin-bottom: 20px;
            margin-top: 20px;
        }

        h3 {
            margin-bottom: 20px;
            margin-top: 20px;
        }

        .form-label {
            /*font-weight: bold;*/
            display: block;
            margin-bottom: 5px;
            color: #333;
        }

        .form-control {
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 16px;
            transition: border-color 0.3s, box-shadow 0.3s;
        }

            .form-control:focus {
                border-color: #007bff;
                box-shadow: 0px 0px 8px rgba(0, 123, 255, 0.5);
                outline: none;
            }

        .row {
            display: flex;
            gap: 15px;
            margin-bottom: 15px;
            flex-wrap:nowrap;
        }

        .col-6 {
            width: 48%;
        }

        .full-width {
            width: 100%;
        }

        .btn-submit {
            width: 25%;
            background: linear-gradient(45deg, #007bff, #0056b3);
            color: white;
            padding: 12px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 18px;
            transition: background 0.3s ease-in-out, transform 0.2s;
        }

            .btn-submit:hover {
                background: linear-gradient(45deg, #0056b3, #003d80);
                transform: scale(1.02);
            }

        /* Responsive Design */
        @media (max-width: 600px) {
            .row {
                flex-direction: column;
            }

            .col-6 {
                width: 100%;
            }
        }
        /* Styled button for Create State */
        .create-state-btn {
            color: white;
            padding: 12px 22px;
            border: none;
            cursor: pointer;
            font-size: 16px;
            background-color: #5a6268; /* Darker gray */
            border: 1px solid #b1b1b1;
            border-radius: 6px;
            transition: background-color 0.3s ease-in-out, transform 0.2s;
            float: right;
        }

            .create-state-btn:hover {
                background-color: #495057; /* Slightly darker shade on hover */
                transform: scale(1.05);
            }
        /* Flexbox container for buttons */
        .div-button-container {
            display: flex;
            justify-content: center; /* Center buttons */
            gap: 18px;
            margin-top: 20px;
            padding-bottom: 10px;
        }

        .switch {
            position: relative;
            display: inline-block;
            width: 50px;
            height: 25px;
        }

            .switch input {
                opacity: 0;
                width: 0;
                height: 0;
            }

        .slider {
            position: absolute;
            cursor: pointer;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background-color: gray;
            transition: 0.4s;
            border-radius: 25px;
        }

            .slider:before {
                position: absolute;
                content: "";
                height: 18px;
                width: 18px;
                left: 4px;
                bottom: 3px;
                background-color: white;
                transition: 0.4s;
                border-radius: 50%;
            }

        input:checked + .slider {
            background-color: blue;
        }

            input:checked + .slider:before {
                transform: translateX(24px);
            }

        .btn-edit {
            background: none;
            border: none;
            cursor: pointer;
            font-size: 18px; /* Adjust size */
            color: black; /* Pencil color */
        }

            .btn-edit:hover {
                color: blue; /* Change color on hover */
            }





        /* GridView Styling */
        .table-wrapper {
            max-width: 800px;
            margin: 20px auto;
            overflow-x: auto;
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0px 4px 6px rgba(0, 0, 0, 0.1);
        }

        .styled-table {
            width: 100%;
            border-collapse: collapse;
            font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
            margin: 0 auto;
            border-radius: 8px;
            overflow: hidden;
            /* margin-left: 20px;*/
        }

            .styled-table th, .styled-table td {
                border: 1px solid #e0e0e0;
                padding: 14px;
                text-align: left;
            }

        .table-header {
            background-color: /*#1e4672;*/ #1e4672;
            color: white;
            font-weight: bold;
        }

        .table-row:hover {
            background-color: #f0f8ff;
        }

        .table-alt-row {
            background-color: #f4f4f4;
        }

        .styled-table th {
            font-size: 16px;
            padding: 16px;
            text-transform: uppercase;
        }

        .styled-table td {
            font-size: 14px;
            padding: 12px;
        }





















        /* Required label styling */
        .required-label::after {
            content: " *";
            color: red;
            font-weight: bold;
        }

        /* Label styling */
        .form-label2 {
            font-weight: bold;
            color: #444;
            font-size: 14px;
            display: block;
            margin-bottom: 5px;
        }

        /* Input and select styling */
        .form-control2,
        .form-select {
            width: 100%;
            border: 1px solid #ccc;
            border-radius: 6px;
            padding: 12px;
            font-size: 16px;
            outline: none;
            transition: border-color 0.3s ease-in-out;
        }

            .form-control2:focus,
            .form-select:focus {
                border-color: #007bff;
                box-shadow: 0px 0px 5px rgba(0, 123, 255, 0.5);
            }

        /* Container styling */
        .contact-form {
            max-width: 450px;
            margin: 50px auto;
            background: #ffffff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0px 4px 15px rgba(0, 0, 0, 0.12);
            transition: all 0.3s ease-in-out;
        }

            .contact-form:hover {
                box-shadow: 0px 6px 20px rgba(0, 0, 0, 0.15);
            }

            /* Form title */
            .contact-form h2 {
                text-align: center;
                margin-bottom: 25px;
                color: #222;
                font-size: 20px;
            }

        /* Button styling */
        .btn-submit {
            /*width: 49%;*/
            padding: 12px;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            background: #007bff;
            color: white;
            cursor: pointer;
            transition: background 0.3s ease-in-out;
            margin-top: 10px;
        }

            .btn-submit:hover {
                background: #0056b3;
            }

        /* Responsive design */
        @media (max-width: 500px) {
            .contact-form {
                width: 90%;
                padding: 20px;
            }

            .form-control2 {
                font-size: 14px;
                padding: 10px;
            }

            .btn-submit {
                font-size: 14px;
            }
        }




        .search-container2 {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .btn2 {
            padding: 8px 15px;
            border-radius: 5px;
            border: none;
            cursor: pointer;
            transition: 0.3s ease;
        }

        .btn-info2 {
            background-color: #007bff;
            color: white;
        }

            .btn-info2:hover {
                background-color: #0056b3;
            }

        .responsive-textbox2 {
            width: 200px;
        }

        .responsive-button2 {
            padding: 8px 15px;
        }



        .modal-overlay {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0,0,0,0.5);
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .modal-content {
            background: white;
            padding: 20px;
            border-radius: 10px;
        }

        .close-btn {
            float: right;
            margin-bottom: 10px;
        }

        #employeePieChart {
            width: 100% !important;
            height: 300px !important;
        }







        .modalPopup {
            position: fixed;
            top: 10%;
            left: 10%;
            width: 80%;
            height: 80%;
            background-color: white;
            border: 1px solid #ccc;
            z-index: 9999;
            padding: 10px;
            overflow: auto;
            box-shadow: 0 0 10px #000;
        }

        #reportPopup {
            border-radius: 8px;
            background-color: white;
            box-shadow: 0 0 20px rgba(0,0,0,0.5);
            animation: fadeIn 0.3s ease-in-out;
        }

        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: scale(0.95);
            }

            to {
                opacity: 1;
                transform: scale(1);
            }
        }
    </style>

    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>


    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <script>
        function loadChart() {
            $.ajax({
                type: "POST",
                url: "default.aspx/GetChartData",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    var result = response.d;

                    var labels = [];
                    var data = [];

                    for (var i = 0; i < result.length; i++) {
                        labels.push(result[i].Designation);
                        data.push(result[i].TotalSalary);
                    }

                    $('#chartModal').fadeIn();

                    new Chart(document.getElementById('salaryChart'), {
                        type: 'bar', // or 'pie', 'line'
                        data: {
                            labels: labels,
                            datasets: [{
                                label: "Total Salary by Designation",
                                data: data,
                                backgroundColor: ['#007bff', '#28a745', '#ffc107', '#dc3545']
                            }]
                        },
                        options: {
                            responsive: true
                        }
                    });
                },
                error: function (err) {
                    alert("Error loading chart data");
                }
            });
        }

        $(document).ready(function () {
            $('#btnCloseChart').click(function () {
                $('#chartModal').fadeOut();
            });
        });
    </script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.6.0/jquery.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <script>
        $(document).ready(function () {
            $('#btnShowReport').click(function graph() {
                $.ajax({
                    type: "POST",
                    url: "Default.aspx/GetChartData",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: function (response) {
                        var data = response.d;
                        var labels = [];
                        var values = [];

                        data.forEach(function (item) {
                            labels.push(item.Designation);
                            values.push(item.TotalSalary);
                        });

                        // Remove old canvas to prevent overlap
                        $('#empChart').remove();
                        $('#chartModal').append('<canvas id="empChart" width="400" height="400"></canvas>');

                        // Render Pie Chart
                        var ctx = document.getElementById('empChart').getContext('2d');
                        new Chart(ctx, {
                            type: 'pie',
                            data: {
                                labels: labels,
                                datasets: [{
                                    label: 'Salary',
                                    data: values,
                                    backgroundColor: ['#FF6384', '#36A2EB', '#FFCE56', '#4CAF50', '#9C27B0'],
                                }]
                            },
                            options: {
                                responsive: true
                            }
                        });

                        $('#chartModal').show();
                    }
                });
            });

            $('#btnCloseModal').click(function () {
                $('#chartModal').hide();
            });
        });
    </script>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</head>
<body>
    <form id="form1" runat="server" style="margin-top: 40px;">
        <asp:ScriptManager ID="ScriptManager1" runat="server" />

        <h1 style="padding-bottom: 17px; text-align: center; color: black;">Manage Employees</h1>
        <div class="div-button-container" style="display: flex; align-items: center; gap: 5px; float: left;" id="cont" runat="server">

            <asp:Button ID="btnCreateStaff" runat="server" Text="+New Employee" OnClick="btnCreateStaff_Click" CssClass="create-state-btn" />

            <asp:Button ID="btnExportExcel" runat="server" Text="Export to PDF" CssClass="create-state-btn" OnClick="btnExportPDF_Click" />
            <div class="search-container2" style="display: flex; align-items: center; gap: 10px;">
                <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control responsive-textbox2" placeholder="Enter search item" />
                <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn2 btn-info2 responsive-button2" OnClick="btnSearch_Click" />
            </div>
            <asp:Button ID="btnDeleteSelected" runat="server" CssClass="create-state-btn" OnClientClick="return confirm('Are you sure you want to delete the selected records?');"
                Text="Delete Selected" OnClick="btnDeleteSelected_Click" />

            <asp:Button ID="btnShowChart" runat="server"
                Text="Show Chart"
                CssClass="create-state-btn"
                OnClientClick="showChart(); return false;" />

            <asp:Button ID="btnShowReport" runat="server" CssClass="btn btn-primary" Text="View Report"
                OnClick="btnShowReport_Click" />



            

        </div>

        <asp:Panel runat="server" ID="createStaffform" Visible="false">
            <div class="container1">
                <h2>Staff Registration Form</h2>

                <!-- Personal Details -->
                <h3>Personal Details :</h3>
                <div class="row">
                    <div class="col-6">
                        <label class="form-label">Name</label>
                        <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" AutoPostBack="true" OnTextChanged="TextBox1_TextChanged"></asp:TextBox>
                        <asp:Label ID="lblNameExists" runat="server" ForeColor="Red"></asp:Label>
                    </div>
                    <div class="col-6">
                        <label class="form-label">Designation</label>
                        <asp:TextBox ID="txtDesignation" runat="server" CssClass="form-control"></asp:TextBox>
                    </div>
                </div>
                <div class="row">
                    <div class="col-6">
                        <label class="form-label">Date of Join</label>
                        <asp:TextBox ID="txtJoinDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                    </div>
                    <div class="col-6">
                        <label class="form-label">Salary</label>
                        <asp:TextBox ID="txtSalary" runat="server" CssClass="form-control"></asp:TextBox>
                    </div>
                </div>
                <div class="row">
                    <div class="col-6">
                        <label class="form-label">Gender</label>
                        <asp:DropDownList ID="ddlGender" runat="server" CssClass="form-control">
                            <asp:ListItem Text="Select Gender" Value="" />
                            <asp:ListItem Text="Male" Value="Male" />
                            <asp:ListItem Text="Female" Value="Female" />
                            <asp:ListItem Text="Other" Value="Other" />
                        </asp:DropDownList>
                    </div>
                    <div class="col-6">
                        <label class="form-label">State</label>
                        <asp:DropDownList ID="ddlstate" runat="server" CssClass="form-control">
                            <asp:ListItem Text="Select State" Value="" />

                        </asp:DropDownList>
                    </div>

                </div>

                <!-- Buttons -->
                <asp:Button ID="btnSubmit" runat="server" CssClass="btn-submit" Text="Submit" OnClick="CreateStaff_Click" />
                <asp:Button ID="btnUpdate" runat="server" CssClass="btn-submit" Text="Update" OnClick="UpdateStaff_Click" Visible="false" />
                <asp:Button ID="btnCancel" runat="server" CssClass="btn-submit" Text="Cancel" OnClick="cancel_click" />
                <asp:Button ID="btnclear" runat="server" CssClass="btn-submit" Text="Clear" OnClick="clear_click" />

            </div>
        </asp:Panel>


        <asp:GridView ID="gvStaff" runat="server" AutoGenerateColumns="False"
            CssClass="styled-table"
            HeaderStyle-CssClass="table-header" RowStyle-CssClass="table-row" HeaderStyle-ForeColor="White"
            AlternatingRowStyle-CssClass="table-alt-row"
            GridLines="None" BorderStyle="None"
            DataKeyNames="EmployeeRegisterID"
            OnRowCommand="gvStaff_RowCommand"
            OnRowDataBound="gvOrders_RowDataBound"
            AllowPaging="True" PageSize="5" OnPageIndexChanging="gvAllUsers_PageIndexChanging"
            AllowSorting="True" OnSorting="gvStaff_Sorting">


            <Columns>
                <asp:TemplateField>
                    <HeaderTemplate>
                        <asp:CheckBox ID="chkHeader" runat="server" onclick="checkAll(this);" />
                    </HeaderTemplate>
                    <ItemTemplate>
                        <asp:CheckBox ID="chkRow" runat="server" />
                    </ItemTemplate>
                </asp:TemplateField>




                <asp:BoundField DataField="EmployeeRegisterID" HeaderText="S.No." />


                <asp:TemplateField HeaderText="Name" SortExpression="Name">
                    <ItemTemplate>
                        <asp:LinkButton ID="lnkName" runat="server"
                            CommandName="EditStaff"
                            CommandArgument='<%# Eval("EmployeeRegisterID") %>'
                            Text='<%# Eval("Name") %>' />
                    </ItemTemplate>
                </asp:TemplateField>


                <asp:BoundField DataField="Designation" HeaderText="Designation" SortExpression="Designation" />
                <asp:BoundField DataField="DOJ" HeaderText="DOJ" SortExpression="DOJ" />
                <asp:BoundField DataField="Salary" HeaderText="Salary" SortExpression="Salary" />
                <asp:BoundField DataField="Gender" HeaderText="Gender" SortExpression="Gender" />
                <asp:BoundField DataField="State" HeaderText="State" SortExpression="State" />


                <asp:TemplateField HeaderText="Actions">
                    <ItemTemplate>
                        <div class="action-buttons" style="display: flex; align-items: center; gap: 35px;">

                            <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteStaff"
                                CommandArgument='<%# Eval("EmployeeRegisterID") %>'
                                CssClass="btn-delete" ToolTip="Delete"
                                OnClientClick="return confirm('Are you sure you want to delete this record?');">
                        Delete
                            </asp:LinkButton>
                        </div>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>




        <div id="chartModal" style="display: none; position: fixed; top: 50%; left: 50%; transform: translate(-50%, -50%); width: 500px; background: #fff; padding: 20px; border-radius: 10px; box-shadow: 0 0 20px rgba(0,0,0,0.5); z-index: 9999; text-align: center;">
            <h4>Employee Salary by Designation</h4>
            <canvas id="employeePieChart" width="400" height="400"></canvas>
            <br />
            <button onclick="$('#chartModal').hide();" class="btn btn-danger mt-2">Close</button>
        </div>
        <!-- Report Modal -->




        <!-- Staff Edit/Create Modal -->
        <div id="staffModal" runat="server" style="display: none; position: fixed; top: 50%; left: 50%; transform: translate(-50%, -50%); background: white; padding: 20px; border-radius: 10px; box-shadow: 0 0 20px rgba(0,0,0,0.5); z-index: 99999; width: 600px; max-height: 90vh; overflow-y: auto;">
            <asp:Panel runat="server" ID="Panel1" Visible="false">
                <div class="container1">
                    <button type="button" onclick="$('#staffModal').fadeOut();"
                        style="background: #dc3545; color: white; padding: 5px 10px; border: none; border-radius: 5px;">
                        Close
                    </button>

                    <h2>Staff Registration Form</h2>

                    <!-- Personal Details -->
                    <h3>Personal Details :</h3>
                    <div class="row">
                        <div class="col-6">
                            <label class="form-label">Name</label>
                            <asp:TextBox ID="TextBox1" runat="server" CssClass="form-control"></asp:TextBox>
                        </div>
                        <div class="col-6">
                            <label class="form-label">Designation</label>
                            <asp:TextBox ID="TextBox2" runat="server" CssClass="form-control"></asp:TextBox>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-6">
                            <label class="form-label">Date of Join</label>
                            <asp:TextBox ID="TextBox3" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                        </div>
                        <div class="col-6">
                            <label class="form-label">Salary</label>
                            <asp:TextBox ID="TextBox4" runat="server" CssClass="form-control"></asp:TextBox>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-6">
                            <label class="form-label">Gender</label>
                            <asp:DropDownList ID="DropDownList1" runat="server" CssClass="form-control">
                                <asp:ListItem Text="Select Gender" Value="" />
                                <asp:ListItem Text="Male" Value="Male" />
                                <asp:ListItem Text="Female" Value="Female" />
                                <asp:ListItem Text="Other" Value="Other" />
                            </asp:DropDownList>
                        </div>
                        

                        <div class="col-6">
                            <label class="form-label">State</label>
                            <asp:DropDownList ID="DropDownList2" runat="server" CssClass="form-control">
                                <asp:ListItem Text="Select State" Value="" />

                            </asp:DropDownList>
                        </div>

                    </div>

                    <!-- Buttons -->
                    <asp:Button ID="Button1" runat="server" CssClass="btn-submit" Text="Submit" OnClick="CreateStaff_Click" />
                    <asp:Button ID="Button2" runat="server" CssClass="btn-submit" Text="Update" OnClick="UpdateStaff_Click" Visible="false" />
                    <asp:Button ID="Button3" runat="server" CssClass="btn-submit" Text="Cancel" OnClick="cancel_click" />
                    <asp:Button ID="Button4" runat="server" CssClass="btn-submit" Text="Clear" OnClick="clear_click" />

                </div>
            </asp:Panel>
        </div>

         
        <!-- Bootstrap Modal -->
        <div class="modal fade" id="reportModal" tabindex="-1" aria-labelledby="reportModalLabel" aria-hidden="true">
            <div class="modal-dialog modal-xl">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="reportModalLabel">Staff Report</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body">
                        <rsweb:ReportViewer ID="ReportViewer1" runat="server" Width="100%" Height="600px" AsyncRendering="false" SizeToReportContent="true" />
                    </div>
                </div>
            </div>
        </div>





        <script>
            let myPieChart; // global to keep reference

            function showChart() {
                $.ajax({
                    type: "POST",
                    url: "default.aspx/GetChartData",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: function (response) {
                        const data = response.d;
                        const labels = data.map(item => item.Designation);
                        const values = data.map(item => item.TotalSalary);

                        const ctx = document.getElementById("employeePieChart").getContext("2d");

                        // Destroy previous chart if exists
                        if (myPieChart) {
                            myPieChart.destroy();
                        }

                        myPieChart = new Chart(ctx, {
                            type: "pie",
                            data: {
                                labels: labels,
                                datasets: [{
                                    data: values,
                                    backgroundColor: ["#FF6384", "#36A2EB", "#FFCE56", "#4BC0C0", "#9966FF"]
                                }]
                            },
                            options: {
                                responsive: true,
                                maintainAspectRatio: false,
                                animation: {
                                    duration: 1000
                                },
                                plugins: {
                                    legend: {
                                        position: 'bottom'
                                    }
                                }
                            }
                        });

                        $("#chartModal").fadeIn();
                    },
                    error: function (xhr, status, error) {
                        alert("Chart load failed: " + error);
                    }
                });
            }
        </script>



        <asp:HiddenField ID="hfOperationMode" runat="server" />
        <asp:HiddenField ID="hfOldStaffID" runat="server" />
        <script type="text/javascript">
            function checkAll(headerCheckbox) {
                var grid = document.getElementById('<%= gvStaff.ClientID %>');
                var checkboxes = grid.getElementsByTagName("input");
                for (var i = 0; i < checkboxes.length; i++) {
                    if (checkboxes[i].type == "checkbox" && checkboxes[i] !== headerCheckbox) {
                        checkboxes[i].checked = headerCheckbox.checked;
                    }
                }
            }
        </script>











       
    </form>

</body>
</html>
