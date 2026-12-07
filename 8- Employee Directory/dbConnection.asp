<%
Dim objConn

Set objConn = Server.CreateObject("ADODB.Connection")

Dim connectionString

connectionString = "Provider=MSOLEDBSQL;" & _
                   "Server=localhost\SQLEXPRESS;" & _
                   "Database=InternTraining;" & _
                   "Trusted_Connection=yes;"

objConn.Open connectionString
%>