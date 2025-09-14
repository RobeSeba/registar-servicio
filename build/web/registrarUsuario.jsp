<%-- 
    Document   : registrarUsuario
    Created on : 15 jun. 2025, 3:18:50 p. m.
    Author     : Roberto
--%>

<%@page import="java.util.List"%>
<%@page import="clases.Usuario"%>
<%@page import="clases.Usuario"%>
<%@page import="java.util.ArrayList"%>
<%@page import="ClasesDAO.UsuarioDAO"%>
<%@page import="java.sql.*"%>
<%@page import="conexion.Conexion"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Registrar Usuario</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="estilos/registroUsuario.css"/>
    </head>
    <body>
        <%
            Conexion conex = new Conexion();
            Connection con = conex.conectar();
            UsuarioDAO usuarios = new UsuarioDAO();
            List<Usuario> listaUsuarios = new ArrayList<>();

            listaUsuarios = usuarios.traerUsuarios(con);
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
        <h1 class="text-center mt-2">Registrar Usuario</h1>    
        <div class="container-xl mt-5">
            <form action="svRegistrarUsuario" class="formularioUsuario" method="post">
                <div class="form-container">
                    <div class="mb-3 row">
                        <label for="txtCorreo" class="col-sm-12 col-lg-2 col-form-label">Correo</label>
                        <div class="col-sm-12 col-lg-10">
                            <input type="email" class="form-control" name="txtCorreo" id="IDCorreo" >
                            <span class="error" id="ErrorCorreo">Correo ya existe</span>
                        </div>
                    </div>
                    <div class="mb-3 row">
                        <label for="txtPass" class="col-sm-12 col-lg-2 col-form-label">Password</label>
                        <div class="col-sm-12 col-lg-10">
                            <input type="password" class="form-control" name="txtPass" id="txtPass" >
                        </div>
                    </div>    
                    <div class="mb-3 row">
                        <label for="txtNombre" class="col-sm-12 col-lg-2 col-form-label">Nombre</label>
                        <div class="col-sm-12 col-lg-10">
                            <input type="text" class="form-control" name="txtNombre" id="txtNombre" >
                        </div>
                    </div>
                    <div class="mb-3 row">
                        <label for="txtApellido" class="col-sm-12 col-lg-2 col-form-label">Rol</label>
                        <div class="col-sm-12 col-lg-10">
                            <select class="form-select" name="txtRol" aria-label="Default select example">
                                <option selected>Seleccione el rol</option>
                                <option value="Administrador">Administrador</option>
                                <option value="Asistente">Asistente</option>
                            </select>
                        </div>
                    </div>
                    <div class="mb-3 row">
                        <input type="submit" class="btn btn-primary boton-edit" value="Registrar Usuario">
                    </div>    
                </div>
            </form>
        </div>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/js/bootstrap.bundle.min.js" integrity="sha384-j1CDi7MgGQ12Z7Qab0qlWQ/Qqz24Gc6BM0thvEMVjHnfYGF0rmFCozFSxQBxwHKO" crossorigin="anonymous"></script>        
        <script>
            let correo = document.getElementById("IDCorreo");
            let mensajeError = document.getElementById("ErrorCorreo");
            console.log(mensajeError);
            let correosRegistrados = [];
            <%
                for (Usuario usua : listaUsuarios) {

            %>
            correosRegistrados.push("<%=usua.getCorreo()%>");

            <%
                }
            %>
            correo.addEventListener("input", () => {
                let correoIngresado = correo.value;
                if (correosRegistrados.includes(correoIngresado)) {
                    mensajeError.style.display = "block";
                } else {
                    mensajeError.style.display = "none";
                }
            });

            let formulario = document.querySelector(".formularioUsuario"); // Selecciona el formulario

            formulario.addEventListener("submit", (event) => {
                let correoIngresado = correo.value;

                if (correosRegistrados.includes(correoIngresado)) {
                    event.preventDefault(); // Bloquea el envío del formulario
                    alert("Este correo ya está registrado. Por favor, ingresa otro.");
                }
            });

        </script>
        <%
            try {
                      con.close();
                } catch (Exception e) {
                 e.printStackTrace();
                }
          
        %>
    </body>
</html>
