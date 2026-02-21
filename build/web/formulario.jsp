<%-- 
    Document   : formulario.jsp
    Created on : 21 feb 2026, 12:43:21?p. m.
    Author     : Valeria
--%>

<%@ page import="modelo.Producto" %>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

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

<%
Producto p = (Producto) request.getAttribute("producto");
%>

<div class="container mt-4">
<h2>Formulario Producto</h2>

<form action="ProductoServlet" method="post">

<input type="hidden" name="id"
value="<%= p != null ? p.getId() : "" %>">

<div class="mb-3">
<label>Nombre</label>
<input type="text" name="nombre" class="form-control"
value="<%= p != null ? p.getNombre() : "" %>" required>
</div>

<div class="mb-3">
<label>Precio</label>
<input type="number" step="0.01" name="precio"
class="form-control"
value="<%= p != null ? p.getPrecio() : "" %>" required>
</div>

<div class="mb-3">
<label>Stock</label>
<input type="number" name="stock"
class="form-control"
value="<%= p != null ? p.getStock() : "" %>" required>
</div>

<button type="submit" class="btn btn-success">
Guardar
</button>

<a href="ProductoServlet" class="btn btn-secondary">
Volver
</a>

</form>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>