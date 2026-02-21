<%-- 
    Document   : index.jsp
    Created on : 21 feb 2026, 12:42:10?p. m.
    Author     : Valeria
--%>

<%@ page import="java.util.List, modelo.Producto" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Lista de Productos</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
  <div class="container-fluid">
    <a class="navbar-brand" href="ProductoServlet">Tienda</a>

    <div class="collapse navbar-collapse">
      <ul class="navbar-nav ms-auto">
        <li class="nav-item">
          <a class="nav-link" href="ProductoServlet">Inicio</a>
        </li>
        <li class="nav-item">
          <a class="nav-link" href="ProductoServlet?accion=nuevo">Nuevo Producto</a>
        </li>
      </ul>
    </div>
  </div>
</nav>

<div class="container mt-4">
<h2>Lista de Productos</h2>

<a href="ProductoServlet?accion=nuevo" class="btn btn-primary mb-3">
Nuevo Producto
</a>

<table class="table table-striped table-hover">
<tr>
<th>ID</th>
<th>Nombre</th>
<th>Precio</th>
<th>Stock</th>
<th>Acciones</th>
</tr>

<%
List<Producto> lista = (List<Producto>) request.getAttribute("lista");

if(lista != null){
    for(Producto p : lista){
%>

<tr>
<td><%= p.getId() %></td>
<td><%= p.getNombre() %></td>
<td><%= p.getPrecio() %></td>
<td><%= p.getStock() %></td>
<td>
<a href="ProductoServlet?accion=editar&id=<%=p.getId()%>"
class="btn btn-warning btn-sm">Editar</a>

<a href="ProductoServlet?accion=eliminar&id=<%=p.getId()%>"
class="btn btn-danger btn-sm"
onclick="return confirm('¿Eliminar producto?')">
Eliminar
</a>
</td>
</tr>

<%
    }
}
%>

</table>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>