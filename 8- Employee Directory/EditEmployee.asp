<!--#include file="dbConnection.asp"-->

<%
Dim employeeId, objCmd, objRS, objDepartments, employeePosition

employeeId = Request.QueryString("Id")

If Not IsNumeric(employeeId) Or employeeId = "" Then
    Response.Write "Invalid Employee ID."
    Response.End
End If

Set objCmd = Server.CreateObject("ADODB.Command")
Set objCmd.ActiveConnection = objConn
objCmd.CommandType = 1
objCmd.CommandText = "SELECT * FROM Employees WHERE Id = ?"

objCmd.Parameters.Append objCmd.CreateParameter("@Id", 3, 1, , CLng(employeeId))

Set objRS = objCmd.Execute

If objRS.EOF Then
    Response.Write "Employee not found."
    Response.End
End If

If IsNull(objRS("Position")) Then
    employeePosition = ""
Else
    employeePosition = CStr(objRS("Position"))
End If

Set objDepartments = objConn.Execute("SELECT Id, Name FROM Departments ORDER BY Name")
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Employee</title>
    <link rel="stylesheet" href="style.css">
    <script src="script.js" defer></script>
</head>

<body>

<div class="container">

    <h1>Edit Employee</h1>

    <form action="UpdateEmployee.asp?Id=<%= CLng(employeeId) %>"
          method="post"
          onsubmit="return validateEmployeeForm();">

        <label for="FirstName">First Name:</label>
        <input type="text"
               id="FirstName"
               name="FirstName"
               maxlength="100"
               value="<%= Server.HTMLEncode(objRS("FirstName")) %>"
               required>

        <label for="LastName">Last Name:</label>
        <input type="text"
               id="LastName"
               name="LastName"
               maxlength="100"
               value="<%= Server.HTMLEncode(objRS("LastName")) %>"
               required>

        <label for="Email">Email:</label>
        <input type="email"
               id="Email"
               name="Email"
               maxlength="200"
               value="<%= Server.HTMLEncode(objRS("Email")) %>"
               required>

        <label for="DepartmentId">Department:</label>
        <select id="DepartmentId"
                name="DepartmentId"
                required>
            <option value="" disabled>Select a department</option>
            <%
            Do While Not objDepartments.EOF
            %>
            <option value="<%=CLng(objDepartments("Id"))%>"<% If CLng(objDepartments("Id")) = CLng(objRS("DepartmentId")) Then Response.Write " selected" %>><%=Server.HTMLEncode(CStr(objDepartments("Name")))%></option>
            <%
                objDepartments.MoveNext
            Loop
            %>
        </select>

        <label for="HireDate">Hire Date:</label>
        <input type="date"
               id="HireDate"
               name="HireDate"
               value="<%= Year(objRS("HireDate")) & "-" & Right("0" & Month(objRS("HireDate")), 2) & "-" & Right("0" & Day(objRS("HireDate")), 2) %>"
               required>

        <label for="Salary">Salary:</label>
        <input type="number"
               id="Salary"
               name="Salary"
               min="0"
               step="0.01"
               value="<%= Server.HTMLEncode(objRS("Salary")) %>"
               required>

        <label for="Position">Position:</label>
        <input type="text"
               id="Position"
               name="Position"
               maxlength="200"
               value="<%= Server.HTMLEncode(employeePosition) %>"
               required>

        <button type="submit">Update Employee</button>

        <a href="index.asp" class="cancel-button">Cancel</a>

    </form>

</div>

</body>
</html>

<%
objRS.Close
Set objRS = Nothing
objDepartments.Close
Set objDepartments = Nothing
Set objCmd = Nothing

objConn.Close
Set objConn = Nothing
%>