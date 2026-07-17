<%-- 
    Document   : listar
    Created on : 9 jul. 2026, 12:22:59 a. m.
    Author     : ALEXANDRA
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%@page import="java.util.List"%>
<%@page import="com.autoprime.dao.ProveedorDAO"%>
<%@page import="com.autoprime.model.Proveedor"%>
<%@page import="com.autoprime.model.Usuario"%>


<%

Usuario u = (Usuario) session.getAttribute("usuario");


if(u == null){

    response.sendRedirect("../login.jsp");
    return;

}

List<Proveedor> lista =
(List<Proveedor>)request.getAttribute("lista");

if(lista == null){

    ProveedorDAO dao = new ProveedorDAO();

    lista = dao.listar();
}

String mensaje = request.getParameter("msg");

%>


<!DOCTYPE html>

<html>
<head>

<meta charset="UTF-8">
<title>Gestión de Proveedores</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">
<link rel="stylesheet"
href="<%=request.getContextPath()%>/assets/css/autoprime.css">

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


<body class="dashboard-body">

<div class="container-fluid">
<div class="row">

<!-- SIDEBAR -->

<div class="col-md-2 sidebar">

<h4>AutoPrime</h4>

<a href="<%=request.getContextPath()%>/dashboard.jsp"
class="menu-item">

🏠 Dashboard

</a>

<a href="<%=request.getContextPath()%>/repuestos/listar.jsp"
class="menu-item">

🔧 Repuestos

</a>

<%

if("ADMIN".equalsIgnoreCase(u.getRol())){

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

if("ADMIN".equalsIgnoreCase(u.getRol())){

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
<div class="d-flex justify-content-between align-items-center mb-4">
<h2>

Gestión de Proveedores

</h2>
<a href="registrar.jsp"
class="btn btn-success">

➕ Nuevo Proveedor

</a>
</div>

<%

if(mensaje != null){

%>

<div class="alert alert-success alert-dismissible fade show">

<strong>
✅ <%=mensaje%>
</strong>

<button type="button"
class="btn-close"
data-bs-dismiss="alert">

</button>
</div>

<%

}

%>

<!-- BUSCADOR AUTOMATICO -->

<div class="row mb-3">
<div class="col-md-9">
<input type="text"

id="buscar"
class="form-control"
placeholder="Buscar por RUC, Razón Social o Contacto"
onkeyup="filtrarTabla()">

</div>
<div class="col-md-3">

<button type="button"

class="btn btn-primary w-100"
onclick="filtrarTabla()">

🔍 Buscar

</button>

</div>

</div>

<!-- TABLA -->

<div class="card shadow tabla-card">
<div class="card-body p-3">
<div class="table-responsive">  

<table class="table table-bordered table-hover align-middle"
id="tablaProveedores">

<thead>

<tr>

<th>ID</th>
<th>RUC</th>
<th>Razón Social</th>
<th>Contacto</th>
<th>Cargo</th>
<th>Teléfono</th>
<th>Correo</th>
<th>Dirección</th>
<th>Estado</th>
<th width="180">Acciones</th>

</tr>


</thead>

<tbody>


<%

for(Proveedor p : lista){

%>

<tr>

<td>
<%=p.getId()%>
</td>

<td>
<%=p.getRuc()%>
</td>

<td>
<%=p.getRazonSocial()%>
</td>

<td>
<%=p.getContacto()%>
</td>

<td>
<%=p.getCargoContacto()%>
</td>

<td>
<%=p.getTelefono()%>
</td>

<td>
<%=p.getCorreo()%>
</td>

<td>
<%=p.getDireccion()%>
</td>

<td>

<%
if("A".equalsIgnoreCase(p.getEstado())){
%>

<span class="badge bg-success">
Activo
</span>


<%
}else{
%>


<span class="badge bg-danger">
Inactivo
</span>


<%
}
%>
</td>


<td>

<a href="<%=request.getContextPath()%>/ProveedorServlet?accion=editar&id=<%=p.getId()%>"

class="btn btn-warning btn-sm">

✏️ Editar

</a>


<a href="<%=request.getContextPath()%>/ProveedorServlet?accion=eliminar&id=<%=p.getId()%>"

class="btn btn-danger btn-sm"

onclick="return confirm('¿Desea eliminar este proveedor?');">

🗑️ Eliminar


</a>
</td>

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


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>
    
function filtrarTabla(){

    let texto = document
    .getElementById("buscar")
    .value
    .toLowerCase();

    let filas = document
    .querySelectorAll("#tablaProveedores tbody tr");

    filas.forEach(function(fila){

        let contenido =
        fila.textContent.toLowerCase();

        if(contenido.includes(texto)){
            fila.style.display="";

        }else{
            fila.style.display="none";
        }
    });
}

</script>


</body>

</html>