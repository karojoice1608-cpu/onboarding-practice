<!--#include file="dbConnection.asp"-->

<%
Dim employeeId
Dim firstName, lastName, email, position
Dim departmentId, hireDate, salary
Dim objCmd, errorMessage, emailRegex

employeeId = Request.QueryString("Id")

firstName = Trim(Request.Form("FirstName"))
lastName = Trim(Request.Form("LastName"))
email = Trim(Request.Form("Email"))
position = Trim(Request.Form("Position"))
departmentId = Trim(Request.Form("DepartmentId"))
hireDate = Trim(Request.Form("HireDate"))
salary = Trim(Request.Form("Salary"))

errorMessage = ""

' Validate Employee ID
If employeeId = "" Or Not IsNumeric(employeeId) Then
    errorMessage = "Invalid Employee ID."
End If

' Validate required fields
If firstName = "" Or lastName = "" Or email = "" Or position = "" Then
    errorMessage = "All text fields are required."
End If

' Validate lengths
If Len(firstName) > 100 Or Len(lastName) > 100 Then
    errorMessage = "First name and last name must not exceed 100 characters."
End If

If Len(email) > 200 Then
    errorMessage = "Email must not exceed 200 characters."
End If

If Len(position) > 200 Then
    errorMessage = "Position must not exceed 200 characters."
End If

' Validate email
Set emailRegex = New RegExp
emailRegex.Pattern = "^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$"
emailRegex.IgnoreCase = True

If Not emailRegex.Test(email) Then
    errorMessage = "Please enter a valid email address."
End If

Set emailRegex = Nothing

' Validate Department ID
If Not IsNumeric(departmentId) Then
    errorMessage = "Department ID must be a number."
ElseIf CDbl(departmentId) <= 0 Or CDbl(departmentId) > 2147483647 Or CDbl(departmentId) <> Fix(CDbl(departmentId)) Then
    errorMessage = "Department ID must be a positive whole number."
End If

If errorMessage = "" Then
    Set objCmd = Server.CreateObject("ADODB.Command")
    Set objCmd.ActiveConnection = objConn
    objCmd.CommandType = 1
    objCmd.CommandText = "SELECT Id FROM Departments WHERE Id = ?"
    objCmd.Parameters.Append objCmd.CreateParameter("@DepartmentId", 3, 1, , CLng(departmentId))
    Set objRS = objCmd.Execute

    If objRS.EOF Then
        errorMessage = "Please select an existing department."
    End If

    objRS.Close
    Set objRS = Nothing
    Set objCmd = Nothing
End If

' Validate Hire Date
If Not IsDate(hireDate) Then
    errorMessage = "Please enter a valid hire date."
End If

' Validate Salary
If Not IsNumeric(salary) Then
    errorMessage = "Salary must be numeric."
ElseIf CDbl(salary) < 0 Then
    errorMessage = "Salary cannot be negative."
End If

' Display validation error
If errorMessage <> "" Then

    Response.Write "<html><body>"
    Response.Write "<h2>Validation Error</h2>"
    Response.Write "<p>" & Server.HTMLEncode(errorMessage) & "</p>"
    Response.Write "<a href='index.asp'>Back to Employee Directory</a>"
    Response.Write "</body></html>"

    Response.End

End If

' Update Employee
Set objCmd = Server.CreateObject("ADODB.Command")

Set objCmd.ActiveConnection = objConn

objCmd.CommandType = 1

objCmd.CommandText = "UPDATE Employees SET " & _
                     "FirstName = ?, " & _
                     "LastName = ?, " & _
                     "Email = ?, " & _
                     "DepartmentId = ?, " & _
                     "HireDate = ?, " & _
                     "Salary = ?, " & _
                     "Position = ? " & _
                     "WHERE Id = ?"

objCmd.Parameters.Append objCmd.CreateParameter("@FirstName", 202, 1, 100, firstName)
objCmd.Parameters.Append objCmd.CreateParameter("@LastName", 202, 1, 100, lastName)
objCmd.Parameters.Append objCmd.CreateParameter("@Email", 202, 1, 200, email)
objCmd.Parameters.Append objCmd.CreateParameter("@DepartmentId", 3, 1, , CLng(departmentId))
objCmd.Parameters.Append objCmd.CreateParameter("@HireDate", 7, 1, , CDate(hireDate))
objCmd.Parameters.Append objCmd.CreateParameter("@Salary", 6, 1, , CCur(salary))
objCmd.Parameters.Append objCmd.CreateParameter("@Position", 202, 1, 200, position)
objCmd.Parameters.Append objCmd.CreateParameter("@Id", 3, 1, , CLng(employeeId))

objCmd.Execute

Set objCmd = Nothing

objConn.Close
Set objConn = Nothing

Response.Redirect "index.asp"
%>