<%-- 
    Document   : editar
    Created on : 2 jun. 2026, 12:42:16 p. m.
    Author     : ALEXANDRA
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.autoprime.dao.RepuestoDAO"%>
<%@page import="com.autoprime.model.Repuesto"%>
<%@page import="com.autoprime.model.Usuario"%>


<%

Usuario u = (Usuario) session.getAttribute("usuario");

if(u == null){
    response.sendRedirect("../login.jsp");
    return;
}


int id = Integer.parseInt(request.getParameter("id"));


RepuestoDAO dao = new RepuestoDAO();

Repuesto r = dao.buscarPorId(id);


if(r == null){
    response.sendRedirect("listar.jsp");
    return;
}

%>


<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>Editar Repuesto</title>


<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">


<link rel="stylesheet"
href="../assets/css/autoprime.css">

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


<div class="card-header bg-warning">

<h4>
✏️ Editar Repuesto
</h4>

</div>


<div class="card-body">


<form action="../RepuestoServlet"
method="post">


<input type="hidden"
name="accion"
value="actualizar">


<input type="hidden"
name="id"
value="<%=r.getId()%>">




<div class="mb-3">

<label>Nombre</label>

<input type="text"
name="nombre"
value="<%=r.getNombre()%>"
class="form-control"
required>

</div>



<div class="mb-3">

<label>Marca</label>

<input type="text"
name="marca"
value="<%=r.getMarca()%>"
class="form-control"
required>

</div>



<div class="mb-3">

<label>Precio</label>

<input type="number"
step="0.01"
name="precio"
value="<%=r.getPrecio()%>"
class="form-control"
required>

</div>



<div class="mb-3">

<label>Stock</label>

<input type="number"
name="stock"
value="<%=r.getStock()%>"
class="form-control"
required>

</div>



<button class="btn btn-primary">

💾 Actualizar

</button>


<a href="listar.jsp"
class="btn btn-secondary">

Cancelar

</a>


</form>


</div>

</div>


</div>


</div>

</div>


</body>

</html>