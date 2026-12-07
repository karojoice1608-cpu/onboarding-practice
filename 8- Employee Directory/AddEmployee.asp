<!--#include file="dbConnection.asp"-->

<%
Dim objDepartments

Set objDepartments = objConn.Execute("SELECT Id, Name FROM Departments ORDER BY Name")
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Add Employee</title>
    <link rel="stylesheet" href="style.css">
    <script src="script.js" defer></script>
</head>

<body>

<div class="container">

    <h1>Add New Employee</h1>

    <form method="post"
          action="SaveEmployee.asp"
          id="employeeForm"
          onsubmit="return validateEmployeeForm();">

        <div class="form-group">
            <label for="FirstName">First Name</label>
            <input type="text"
                   id="FirstName"
                   name="FirstName"
                   maxlength="100"
                   required>
        </div>

        <div class="form-group">
            <label for="LastName">Last Name</label>
            <input type="text"
                   id="LastName"
                   name="LastName"
                   maxlength="100"
                   required>
        </div>

        <div class="form-group">
            <label for="Email">Email</label>
            <input type="email"
                   id="Email"
                   name="Email"
                   maxlength="200"
                   required>
        </div>

        <div class="form-group">
            <label for="DepartmentId">Department</label>
            <select id="DepartmentId"
                    name="DepartmentId"
                    required>
                <option value="" disabled selected>Select a department</option>
                <%
                Do While Not objDepartments.EOF
                %>
                <option value="<%=CLng(objDepartments("Id"))%>"><%=Server.HTMLEncode(CStr(objDepartments("Name")))%></option>
                <%
                    objDepartments.MoveNext
                Loop
                %>
            </select>
        </div>

        <div class="form-group">
            <label for="HireDate">Hire Date</label>
            <input type="date"
                   id="HireDate"
                   name="HireDate"
                   required>
        </div>

        <div class="form-group">
            <label for="Salary">Salary</label>
            <input type="number"
                   id="Salary"
                   name="Salary"
                   min="0"
                   step="0.01"
                   required>
        </div>

        <div class="form-group">
            <label for="Position">Position</label>
            <input type="text"
                   id="Position"
                   name="Position"
                   maxlength="200"
                   required>
        </div>

        <button type="submit" class="btn">Save Employee</button>

        <a href="index.asp" class="btn-secondary">Cancel</a>

    </form>

</div>

</body>
</html>

<%
objDepartments.Close
Set objDepartments = Nothing
objConn.Close
Set objConn = Nothing
%>