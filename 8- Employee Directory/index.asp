<!--#include file="dbConnection.asp"-->

<%
Dim objCmd, objRs, searchText

searchText = Trim(Request.QueryString("search"))

Set objCmd = Server.CreateObject("ADODB.Command")
Set objCmd.ActiveConnection = objConn
objCmd.CommandType = 1

If searchText <> "" Then

    objCmd.CommandText = "SELECT * FROM Employees " & _
        "WHERE FirstName LIKE ? OR LastName LIKE ? " & _
        "OR Email LIKE ? OR Position LIKE ? " & _
        "ORDER BY Id DESC"

    objCmd.Parameters.Append objCmd.CreateParameter("@p1", 202, 1, 200, "%" & searchText & "%")
    objCmd.Parameters.Append objCmd.CreateParameter("@p2", 202, 1, 200, "%" & searchText & "%")
    objCmd.Parameters.Append objCmd.CreateParameter("@p3", 202, 1, 200, "%" & searchText & "%")
    objCmd.Parameters.Append objCmd.CreateParameter("@p4", 202, 1, 200, "%" & searchText & "%")

Else

    objCmd.CommandText = "SELECT * FROM Employees ORDER BY Id DESC"

End If

Set objRs = objCmd.Execute

Function SafeText(value)
    If IsNull(value) Then
        SafeText = ""
    Else
        SafeText = Server.HTMLEncode(CStr(value))
    End If
End Function
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Employee Directory</title>
    <link rel="stylesheet" href="style.css">
</head>

<body>

<div class="container">

    <h1>Employee Directory</h1>

    <a href="AddEmployee.asp" class="btn">+ Add Employee</a>

    <form method="get" action="index.asp" class="search-form">

        <input type="text"
               name="search"
               placeholder="Search name, email, position..."
               value="<%=SafeText(searchText)%>">

        <button type="submit">Search</button>

        <a href="index.asp" class="btn-secondary">Clear</a>

    </form>

    <table>

        <thead>
            <tr>
                <th>ID</th>
                <th>First Name</th>
                <th>Last Name</th>
                <th>Email</th>
                <th>Department ID</th>
                <th>Hire Date</th>
                <th>Salary</th>
                <th>Position</th>
                <th>Actions</th>
            </tr>
        </thead>

        <tbody>

        <%
        If Not objRs.EOF Then

            Do While Not objRs.EOF
        %>

        <tr>
            <td><%=SafeText(objRs("Id"))%></td>
            <td><%=SafeText(objRs("FirstName"))%></td>
            <td><%=SafeText(objRs("LastName"))%></td>
            <td><%=SafeText(objRs("Email"))%></td>
            <td><%=SafeText(objRs("DepartmentId"))%></td>
            <td><%=SafeText(objRs("HireDate"))%></td>
            <td><%=SafeText(objRs("Salary"))%></td>
            <td><%=SafeText(objRs("Position"))%></td>

            <td class="actions">

                <a href="EditEmployee.asp?id=<%=SafeText(objRs("Id"))%>"
                   class="edit-btn">Edit</a>

                <form method="post"
                      action="DeleteEmployee.asp"
                      onsubmit="return confirm('Are you sure you want to delete this employee?');">

                    <input type="hidden"
                           name="id"
                           value="<%=SafeText(objRs("Id"))%>">

                    <button type="submit" class="delete-btn">Delete</button>

                </form>

            </td>
        </tr>

        <%
                objRs.MoveNext
            Loop

        Else
        %>

        <tr>
            <td colspan="9">No employees found.</td>
        </tr>

        <%
        End If
        %>

        </tbody>

    </table>

</div>

</body>
</html>

<%
If objRs.State = 1 Then objRs.Close

Set objRs = Nothing
Set objCmd = Nothing

If objConn.State = 1 Then objConn.Close

Set objConn = Nothing
%>