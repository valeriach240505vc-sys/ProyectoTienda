<%-- 
    Document   : registro.jsp
    Created on : 16 feb 2026, 8:22:13 p. m.
    Author     : Valeria
--%>

<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>Registrar Producto</title>
</head>
<body>

<h2>Registrar Producto</h2>

<form action="RegistroServlet" method="post">
    Nombre: <input type="text" name="nombre"><br><br>
    Precio: <input type="number" step="0.01" name="precio"><br><br>
    Stock: <input type="number" name="stock"><br><br>
    <input type="submit" value="Guardar">
</form>

<br>
<a href="lista.jsp">Ver productos</a>

</body>
</html>
