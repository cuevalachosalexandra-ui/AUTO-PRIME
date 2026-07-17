<%-- 
    Document   : listar
    Created on : 2 jun. 2026, 12:42:01 p. m.
    Author     : ALEXANDRA
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="com.autoprime.dao.RepuestoDAO"%>
<%@page import="com.autoprime.model.Repuesto"%>
<%@page import="com.autoprime.model.Usuario"%>


<%

Usuario u = (Usuario) session.getAttribute("usuario");


if(u == null){
    response.sendRedirect("../login.jsp");
    return;
}


List<Repuesto> lista =
(List<Repuesto>)request.getAttribute("lista");


if(lista == null){

    RepuestoDAO dao = new RepuestoDAO();

    lista = dao.listar();

}


String mensaje = request.getParameter("msg");

%>



<!DOCTYPE html>

<html>


<head>

<meta charset="UTF-8">

<title>Lista de Repuestos</title>


<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">


<link rel="stylesheet"
href="../assets/css/autoprime.css">

<style>
.table-responsive{
    max-height:520px;
    overflow-y:auto;
}

.card{
    border-radius:15px;
}

h2{
    font-weight:bold;
}
</style>

</head>



<body class="dashboard-body">



<div class="container-fluid">

<div class="row">


<!-- SIDEBAR -->

<div class="col-md-2 sidebar">

<h4>AutoPrime</h4>

<a href="../dashboard.jsp" class="menu-item">
🏠 Dashboard
</a>

<a href="listar.jsp" class="menu-item active">
🔧 Repuestos
</a>


<%
if("ADMIN".equalsIgnoreCase(u.getRol())){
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
if("ADMIN".equalsIgnoreCase(u.getRol())){
%>

<a href="../usuarios/listar.jsp" class="menu-item">
👥 Usuarios
</a>


<a href="../auditoria/listar.jsp" class="menu-item">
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



<div class="d-flex justify-content-between align-items-center mb-4">


<h2>
Gestión de Repuestos
</h2>



<a href="registrar.jsp" class="btn btn-success">
➕ Nuevo Repuesto
</a>


</div>


<form method="get" class="row mb-3">

<div class="col-md-9">

<input type="text"
id="buscar"
class="form-control"
placeholder="Buscar por código, nombre o marca"
onkeyup="filtrarTabla()">

</div>


<div class="col-md-3">

<button type="button"
class="btn btn-primary w-100"
onclick="filtrarTabla()">

🔍 Buscar

</button>

</div>

</form>





<%

if("entrada_ok".equals(mensaje)){

%>


<div class="alert alert-success">

✔ Entrada registrada correctamente.

</div>



<%

}

%>


<div class="card shadow tabla-card">

<div class="card-body  p-3">

    <div class="table-responsive">   

<table class="table table-striped table-hover align-middle">
    
<thead>
    
<tr>

<th>ID</th>
<th>Nombre</th>
<th>Marca</th>
<th>Precio</th>
<th>Stock</th>
<th>Acciones</th>

</tr>

</thead>


<tbody>

<%
for(Repuesto r : lista){
%>

<tr>


<td>
<%=r.getId()%>
</td>


<td>
<%=r.getNombre()%>
</td>


<td>
<%=r.getMarca()%>
</td>


<td>
S/. <%=r.getPrecio()%>
</td>


<td>
<%=r.getStock()%>
</td>



<td>


<a href="editar.jsp?id=<%=r.getId()%>"
class="btn btn-warning btn-sm">

✏ Editar

</a>

<a href="../RepuestoServlet?accion=eliminar&id=<%=r.getId()%>"
class="btn btn-danger btn-sm"
onclick="return confirm('¿Desea eliminar este repuesto?')">

🗑 Eliminar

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








<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>

function filtrarTabla(){

    let texto = document.getElementById("buscar").value.toLowerCase();

    let filas = document.querySelectorAll("tbody tr");


    filas.forEach(function(fila){

        let contenido = fila.textContent.toLowerCase();


        if(contenido.includes(texto)){

            fila.style.display = "";

        }else{

            fila.style.display = "none";

        }

    });

}

</script>

</body>

</html>

