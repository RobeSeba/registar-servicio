<%-- 
    Document   : editarCliente
    Created on : 15 jun. 2025, 10:54:30 a. m.
    Author     : Roberto
--%>

<%@page import="clases.Cliente"%>
<%@page import="conexion.Conexion"%>
<%@page import="ClasesDAO.ClienteDAO"%>
<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Editar Cliente</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="estilos/editcliente.css"/>
    </head>
    <body>
        <%
            int id = Integer.parseInt(request.getParameter("idCliente"));
            ClienteDAO clientecon = new ClienteDAO();
            Conexion conex = new Conexion();
            Connection con = conex.conectar();
            Cliente clie = clientecon.traerClienteId(con, id);
        %>
        <header>
            <nav class="navbar navbar-expand-lg text-bg-success">
                <div class="container-fluid">
                    <a class="navbar-brand" href="#">GAMER EVOLUTION</a>
                    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
                        <span class="navbar-toggler-icon"></span>
                    </button>
                    <div class="collapse navbar-collapse" id="navbarNav">
                        <ul class="navbar-nav">
                            <li class="nav-item">
                                <a class="nav-link" aria-current="page" href="Registro.jsp">Registrar</a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link " href="listarCliente.jsp">Listar Clientes</a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link" href="listarRegistro.jsp">Listar Registros</a>
                            </li>
                            <li class="nav-item dropdown">
                                <a class="nav-link dropdown-toggle" href="" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                                    Usuarios
                                </a>
                                <ul class="dropdown-menu">
                                    <li><a class="dropdown-item active" href="registrarUsuario.jsp">Registrar Usuario</a></li>
                                    <li><a class="dropdown-item" href="listarUsuario.jsp">Listar Usuario</a></li>
                                </ul>
                            </li>
                        </ul>
                    </div>
                </div>
            </nav>
        </header>
        
        <form action="svEditarCliente" class="formularioedit" method="get">
            <h1 class="text-center">Editar Cliente</h1>
            <div class="form-container">
                <div class="mb-3 row">
                <label for="txId" class="col-sm-12 col-lg-2 col-form-label">Id</label>
                <div class="col-sm-12 col-lg-10">
                    <input type="text" readonly class="form-control-plaintext" name="txtId" id="txtId" value="<%= clie.getIdcliente() %>">
                </div>
            </div>
            <div class="mb-3 row">
                <label for="txtDni" class="col-sm-12 col-lg-2 col-form-label">Dni</label>
                <div class="col-sm-12 col-lg-10">
                    <input type="text" class="form-control" name="txtDni" id="" value="<%= clie.getDni() %>">
                </div>
            </div>    
            <div class="mb-3 row">
                <label for="txtNombre" class="col-sm-12 col-lg-2 col-form-label">Nombre</label>
                <div class="col-sm-12 col-lg-10">
                    <input type="text" class="form-control" name="txtNombre" id="txtNombre" value="<%= clie.getNombre() %>">
                </div>
            </div>
            <div class="mb-3 row">
                <label for="txtApellido" class="col-sm-12 col-lg-2 col-form-label">Apellido</label>
                <div class="col-sm-12 col-lg-10">
                    <input type="text" class="form-control" name="txtApellido" id="" value="<%= clie.getApellido() %>">
                </div>
            </div>
            <div class="mb-3 row">
                <label for="txtTelefono" class="col-sm-12 col-lg-2 col-form-label">Telefono</label>
                <div class="col-sm-12 col-lg-10">
                    <input type="text" class="form-control" name="txtTelefono" id="" value="<%= clie.getTelefono() %>">
                </div>
            </div>
            <div class="mb-3 row">
                <label for="txtCorreo" class="col-sm-12 col-lg-2 col-form-label">Correo</label>
                <div class="col-sm-12 col-lg-10">
                    <input type="text" class="form-control" name="txtCorreo" id="" value="<%= clie.getCorreo() %>">
                </div>
            </div>
            <div class="mb-3 row">
                <input type="submit" class="btn btn-success boton-edit" value="Editar Cliente">
            </div>    
            </div>
        </form>
       <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/js/bootstrap.bundle.min.js" integrity="sha384-j1CDi7MgGQ12Z7Qab0qlWQ/Qqz24Gc6BM0thvEMVjHnfYGF0rmFCozFSxQBxwHKO" crossorigin="anonymous"></script>        
            <%
                try {
                        con.close();
                    } catch (Exception e) {
                    e.printStackTrace();
                    }
            %>
    </body>
</html>
