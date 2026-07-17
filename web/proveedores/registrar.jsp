<%-- 
    Document   : registarr
    Created on : 9 jul. 2026, 12:23:20 a. m.
    Author     : ALEXANDRA
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.autoprime.model.Usuario"%>

<%
Usuario u = (Usuario) session.getAttribute("usuario");

if(u == null){
    response.sendRedirect("../login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>

<head>
<meta charset="UTF-8">
<title>Registrar Proveedor</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

<link rel="stylesheet"
      href="<%=request.getContextPath()%>/assets/css/autoprime.css">

</head>

<body class="dashboard-body">

<div class="container-fluid">
<div class="row">

<!-- MENU -->
<div class="col-md-2 sidebar">

<h4>AutoPrime</h4>

<a href="<%=request.getContextPath()%>/dashboard.jsp" class="menu-item">
🏠 Dashboard
</a>

<a href="<%=request.getContextPath()%>/repuestos/listar.jsp" class="menu-item">
🔧 Repuestos
</a>

<%
if ("ADMIN".equalsIgnoreCase(u.getRol())) {
%>

<a href="<%=request.getContextPath()%>/proveedores/listar.jsp" class="menu-item active">
🏢 Proveedores
</a>

<%
}
%>

<a href="<%=request.getContextPath()%>/movimientos/entrada.jsp" class="menu-item">
📥 Entradas
</a>

<a href="<%=request.getContextPath()%>/movimientos/salida.jsp" class="menu-item">
📤 Salidas
</a>

<a href="<%=request.getContextPath()%>/reportes/reportes.jsp" class="menu-item">
📊 Reportes
</a>

<%
if ("ADMIN".equalsIgnoreCase(u.getRol())) {
%>

<a href="<%=request.getContextPath()%>/usuarios/listar.jsp" class="menu-item">
👥 Usuarios
</a>

<a href="<%=request.getContextPath()%>/auditoria/listar.jsp" class="menu-item">
📋 Auditoría
</a>

<%
}
%>

<a href="<%=request.getContextPath()%>/LogoutServlet" class="menu-item logout">
🚪 Cerrar Sesión
</a>

</div>

<!-- CONTENIDO -->

<div class="col-md-10 p-4">

<div class="card shadow">

<div class="card-header bg-primary text-white">

<h3>Registrar Proveedor</h3>

</div>

<div class="card-body">

<form action="<%=request.getContextPath()%>/ProveedorServlet" method="post">

<input type="hidden" name="accion" value="guardar">

<div class="mb-3">

<label class="form-label">RUC</label>

<input
type="text"
name="ruc"
maxlength="11"
class="form-control"
required>

</div>

<div class="mb-3">

<label class="form-label">Razón Social</label>

<input
type="text"
name="razonSocial"
class="form-control"
required>

</div>

<div class="mb-3">

<label class="form-label">Contacto</label>

<input
type="text"
name="contacto"
class="form-control"
required>

</div>

<div class="mb-3">

<label class="form-label">Cargo del Contacto</label>

<input
type="text"
name="cargoContacto"
class="form-control"
required>

</div>

<div class="mb-3">

<label class="form-label">Teléfono</label>

<input
type="text"
name="telefono"
class="form-control">

</div>

<div class="mb-3">

<label class="form-label">Correo</label>

<input
type="email"
name="correo"
class="form-control">

</div>

<div class="mb-3">

<label class="form-label">Dirección</label>

<input
type="text"
name="direccion"
class="form-control">

</div>

<div class="mb-3">

<label class="form-label">Estado</label>

<select
name="estado"
class="form-select">

<option value="A">Activo</option>
<option value="I">Inactivo</option>

</select>

</div>

<div class="mt-4">

<button type="submit" class="btn btn-success">
💾 Guardar
</button>

<a href="listar.jsp" class="btn btn-secondary">
Cancelar
</a>

</div>

</form>

</div>

</div>

</div>

</div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>

</html>