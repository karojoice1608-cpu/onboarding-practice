<!--#include file="dbConnection.asp"-->

<%
Dim employeeId
Dim objCmd

employeeId = Request.Form("Id")

' Validate Employee ID
If employeeId = "" Or Not IsNumeric(employeeId) Then
    Response.Write "Invalid Employee ID."
    Response.End
End If

If CLng(employeeId) <= 0 Then
    Response.Write "Invalid Employee ID."
    Response.End
End If

' Create SQL Command
Set objCmd = Server.CreateObject("ADODB.Command")

Set objCmd.ActiveConnection = objConn

objCmd.CommandType = 1

objCmd.CommandText = "DELETE FROM Employees WHERE Id = ?"

' Add Parameter
objCmd.Parameters.Append objCmd.CreateParameter("@Id", 3, 1, , CLng(employeeId))

' Execute Delete
objCmd.Execute

' Close Connection
Set objCmd = Nothing

objConn.Close
Set objConn = Nothing

' Redirect to Employee Directory
Response.Redirect "index.asp"
%>