<%-- 
    Document   : listar
    Created on : 9 jul. 2026, 12:24:59 a. m.
    Author     : ALEXANDRA
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="com.autoprime.dao.AuditoriaDAO"%>
<%@page import="com.autoprime.model.Auditoria"%>
<%@page import="com.autoprime.model.Usuario"%>

<%
Usuario usuarioSesion = (Usuario) session.getAttribute("usuario");

if(usuarioSesion == null){
    response.sendRedirect("../login.jsp");
    return;
}

AuditoriaDAO dao = new AuditoriaDAO();
List<Auditoria> lista = dao.listar();
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Registro de Auditoría</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">

<link rel="stylesheet" href="../assets/css/autoprime.css">
<style>
/* TABLA CON SCROLL INTERNO */
.table-responsive{
    max-height:520px;
    overflow-y:auto;
    overflow-x:auto;
}

.table{
    width:100%;
    margin-bottom:0;
}

.table-responsive table{
    width:100%;
}

.table th,
.table td{
    text-align:center;
    vertical-align:middle;
    padding:12px;
    white-space:nowrap;
}

.table-responsive td:last-child{
    min-width:180px;
}

.card{
    border-radius:15px;
}

</style>

</head>

<body>

<div class="container-fluid">

<div class="row">

<!-- SIDEBAR -->

<div class="col-md-2 sidebar">

<h4>AutoPrime</h4>

<a href="../dashboard.jsp" class="menu-item">
🏠 Dashboard
</a>

<a href="../repuestos/listar.jsp" class="menu-item">
🔧 Repuestos
</a>

<%
if ("ADMIN".equalsIgnoreCase(usuarioSesion.getRol())) {
%>

<a href="../proveedores/listar.jsp" class="menu-item">
🏢 Proveedores
</a>

<%
}
%>

<a href="../movimientos/entrada.jsp" class="menu-item">
📥 Entradas
</a>

<a href="../movimientos/salida.jsp" class="menu-item">
📤 Salidas
</a>

<a href="../reportes/reportes.jsp" class="menu-item">
📊 Reportes
</a>

<%
if ("ADMIN".equalsIgnoreCase(usuarioSesion.getRol())) {
%>

<a href="../usuarios/listar.jsp" class="menu-item">
👥 Usuarios
</a>

<a href="../auditoria/listar.jsp" class="menu-item active">
📋 Auditoría
</a>

<%
}
%>

<a href="../LogoutServlet" class="menu-item logout">
🚪 Cerrar Sesión
</a>

</div>

<!-- CONTENIDO -->

<div class="col-md-10 p-4">

<div class="d-flex justify-content-between mb-4">

<h2>Registro de Auditoría</h2>

</div>

<div class="card shadow tabla-card">

<div class="card-body p-3">

<div class="table-responsive">  

<table class="table table-bordered table-hover align-middle">

<thead>

<tr>

<th>ID</th>
<th>Usuario</th>
<th>Módulo</th>
<th>Acción</th>
<th>Descripción</th>
<th>Fecha</th>

</tr>

</thead>

<tbody>

<%

for(Auditoria a : lista){

%>

<tr>

<td><%=a.getIdAuditoria()%></td>

<td><%=a.getNombreUsuario()%></td>

<td><%=a.getModulo()%></td>

<td><%=a.getAccion()%></td>

<td><%=a.getDescripcion()%></td>

<td><%=a.getFecha()%></td>

</tr>

<%

}

%>

</tbody>

</table>

</div>

</div>

</div>

</div>

</div>

</body>

</html>