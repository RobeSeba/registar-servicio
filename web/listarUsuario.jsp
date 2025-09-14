<%-- 
    Document   : listarUsuario
    Created on : 15 jun. 2025, 2:36:12 p. m.
    Author     : Roberto
--%>

<%@page import="java.util.List"%>
<%@page import="clases.Usuario"%>
<%@page import="java.util.ArrayList"%>
<%@page import="ClasesDAO.UsuarioDAO"%>
<%@page import="conexion.Conexion"%>
<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Lista De Usuarios</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-4Q6Gf2aSP4eDXB8Miphtr37CMZZQ5oXLH2yaXMJ2w8e2ZtHTl7GptT4jmndRuHDT" crossorigin="anonymous">
        <link rel="stylesheet" href="estilos/listarUsuario.css"/>
    </head>
    <body>
        <%
            Conexion conex = new Conexion();
            Connection con = conex.conectar();
            UsuarioDAO usu = new UsuarioDAO();
            List<Usuario> listaUsuarios = new ArrayList<>();
            listaUsuarios = usu.traerUsuarios(con);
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
                                <a class="nav-link " aria-current="page" href="Registro.jsp">Registrar</a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link" href="listarCliente.jsp">Listar Clientes</a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link" href="listarRegistro.jsp">Listar Registros</a>
                            </li>
                            <li class="nav-item dropdown">
                                <a class="nav-link dropdown-toggle" href="" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                                    Usuarios
                                </a>
                                <ul class="dropdown-menu">
                                    <li><a class="dropdown-item" href="registrarUsuario.jsp">Registrar Usuario</a></li>
                                    <li><a class="dropdown-item active" href="listarUsuario.jsp">Listar Usuario</a></li>
                                </ul>
                            </li>
                        </ul>
                    </div>
                </div>
            </nav>
        </header>
        
        <h1 class="text-center">Usuarios Del Sistema</h1>
        <table class="table table-hover mt-3">
            <thead class="table-dark"> 
                <tr>
                    <th scope="col">ID</th>
                    <th scope="col">CORREO</th>
                    <th scope="col">CONTRASEÑA</th>
                    <th scope="col">NOMBRE</th>
                    <th scope="col">ROL</th>
                    <th scope="col">ACCIONES</th>
                </tr>
            </thead>
            <tbody>
                <%
                    for (Usuario usuario : listaUsuarios) {
                %>
                <tr>
                    <th scope="row"><%= usuario.getId_usuario()%></th>
                    <td><%= usuario.getCorreo()%></td>
                    <td><%= usuario.getPassword()%></td>
                    <td><%= usuario.getNombre()%></td>
                    <td><%= usuario.getRol()%></td>
                    <td>
                        <form class="d-inline" action="editarUsuario.jsp" method="get">
                            <input type="hidden" id="idUsuario" name="idUsuario" value="<%=usuario.getId_usuario()%>">
                            <button class="btn btn-success">Editar</button>
                        </form>
                        <form class="d-inline" action="svEliminarUsuario" method="post">
                            <input type="hidden" id="idUsuario" name="idUsuario" value="<%= usuario.getId_usuario()%>">
                            <button class="btn btn-danger">Eliminar</button>
                        </form> 
                    </td>
                </tr>
                <%
                    }
                %>
            </tbody>
        </table>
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
