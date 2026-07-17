<%-- 
    Document   : editar
    Created on : 9 jul. 2026, 12:23:34 a. m.
    Author     : ALEXANDRA
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.autoprime.model.Proveedor"%>
<%@page import="com.autoprime.model.Usuario"%>

<%
Usuario u = (Usuario) session.getAttribute("usuario");

if(u == null){
    response.sendRedirect(request.getContextPath() + "/login.jsp");
    return;
}

Proveedor p = (Proveedor) request.getAttribute("proveedor");
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Editar Proveedor</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">

<style>

.dashboard-body{
    background:#0b1929;
}

.sidebar{
    min-height:100vh;
    background:#06101d;
    width:250px;
    padding:20px;
}

.sidebar h4{
    color:white;
    text-align:center;
    margin-bottom:30px;
}

.menu-item{
    display:block;
    color:white;
    text-decoration:none;
    padding:12px 15px;
    margin-bottom:10px;
    border-radius:8px;
}

.menu-item:hover{
    background:#198754;
    color:white;
}

.menu-item.active{
    background:#198754;
    color:white;
}

.card{
    border-radius:15px;
    overflow:hidden;
}

.card-header{
    padding:20px;
}

label{
    font-weight:600;
}

.form-control,
.form-select{
    border-radius:8px;
}

</style>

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

<a href="<%=request.getContextPath()%>/proveedores/listar.jsp"
class="menu-item active">
🏢 Proveedores
</a>

<%
}
%>

<a href="<%=request.getContextPath()%>/movimientos/entrada.jsp"
class="menu-item">
📥 Entradas
</a>

<a href="<%=request.getContextPath()%>/movimientos/salida.jsp"
class="menu-item">
📤 Salidas
</a>

<a href="<%=request.getContextPath()%>/reportes/reportes.jsp"
class="menu-item">
📊 Reportes
</a>

<%
if ("ADMIN".equalsIgnoreCase(u.getRol())) {
%>

<a href="<%=request.getContextPath()%>/usuarios/listar.jsp"
class="menu-item">
👥 Usuarios
</a>

<a href="<%=request.getContextPath()%>/auditoria/listar.jsp"
class="menu-item">
📋 Auditoría
</a>

<%
}
%>

<a href="<%=request.getContextPath()%>/LogoutServlet"
class="menu-item logout">
🚪 Cerrar Sesión
</a>

</div>

<!-- CONTENIDO -->

<div class="col-md-10 p-4">

<div class="card shadow mt-4">

<div class="card-header bg-warning">

<h3>Editar Proveedor</h3>

</div>

<div class="card-body">

<form action="<%=request.getContextPath()%>/ProveedorServlet"
method="post">

<input type="hidden" name="accion" value="actualizar">

<input type="hidden" name="id" value="<%=p.getId()%>">

<div class="mb-3">

<label>RUC</label>

<input
type="text"
name="ruc"
class="form-control"
value="<%=p.getRuc()%>"
required>

</div>

<div class="mb-3">

<label>Razón Social</label>

<input
type="text"
name="razonSocial"
class="form-control"
value="<%=p.getRazonSocial()%>"
required>

</div>

<div class="mb-3">

<label>Contacto</label>

<input
type="text"
name="contacto"
class="form-control"
value="<%=p.getContacto()%>">

</div>

<div class="mb-3">

<label>Cargo Contacto</label>

<input
type="text"
name="cargoContacto"
class="form-control"
value="<%=p.getCargoContacto()%>">

</div>

<div class="mb-3">

<label>Teléfono</label>

<input
type="text"
name="telefono"
class="form-control"
value="<%=p.getTelefono()%>">

</div>

<div class="mb-3">

<label>Correo</label>

<input
type="email"
name="correo"
class="form-control"
value="<%=p.getCorreo()%>">

</div>

<div class="mb-3">

<label>Dirección</label>

<input
type="text"
name="direccion"
class="form-control"
value="<%=p.getDireccion()%>">

</div>

<div class="mb-3">

<label>Estado</label>

<select
name="estado"
class="form-select">

<option
value="A"
<%= "A".equals(p.getEstado()) ? "selected" : "" %>>
Activo
</option>

<option
value="I"
<%= "I".equals(p.getEstado()) ? "selected" : "" %>>
Inactivo
</option>

</select>

</div>

<div class="mt-4">

<button type="submit" class="btn btn-warning">
Actualizar
</button>

<a href="<%=request.getContextPath()%>/ProveedorServlet?accion=listar"
class="btn btn-secondary">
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