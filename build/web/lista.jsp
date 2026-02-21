<%-- 
    Document   : lista.jsp
    Created on : 16 feb 2026, 8:23:55 p. m.
    Author     : Valeria
--%>

<%@ page import="java.sql.*, pckmyapp.cconexion" %>
<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>Lista de Productos</title>
</head>
<body>

<h2>Lista de Productos</h2>

<%
    cconexion db = new cconexion();
    ResultSet rs = db.ExecuteQuery("SELECT * FROM productos");
%>

<table border="1">
<tr>
    <th>ID</th>
    <th>Nombre</th>
    <th>Precio</th>
    <th>Stock</th>
</tr>

<%
    while(rs.next()){
%>
<tr>
    <td><%= rs.getInt("id") %></td>
    <td><%= rs.getString("nombre") %></td>
    <td><%= rs.getDouble("precio") %></td>
    <td><%= rs.getInt("stock") %></td>
</tr>
<%
    }
    db.Close();
%>

</table>

<br>
<a href="registro.jsp">Volver a registrar</a>

</body>
</html>

