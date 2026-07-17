<%-- 
    Document   : registrar
    Created on : 2 jun. 2026, 12:42:09 p. m.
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

<title>Registrar Repuesto</title>


<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">


<link rel="stylesheet" href="../assets/css/autoprime.css">


</head>


<body>


<div class="container-fluid">

<div class="row">



<!-- MENU -->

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



<div class="card shadow">



<div class="card-header bg-success text-white">


<h3>
Registrar Repuesto
</h3>


</div>



<div class="card-body">



<form action="../RepuestoServlet"
method="post">



<input type="hidden"
name="accion"
value="guardar">





<div class="mb-3">


<label class="form-label">
Nombre
</label>


<input type="text"
name="nombre"
class="form-control"
required>


</div>





<div class="mb-3">


<label class="form-label">
Marca
</label>


<input type="text"
name="marca"
class="form-control"
required>


</div>





<div class="mb-3">


<label class="form-label">
Precio
</label>


<input type="number"
name="precio"
step="0.01"
class="form-control"
required>


</div>





<div class="mb-3">


<label class="form-label">
Stock
</label>


<input type="number"
name="stock"
class="form-control"
required>


</div>






<div class="mt-4">


<button class="btn btn-success">

💾 Guardar

</button>



<a href="listar.jsp"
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



</body>

</html>