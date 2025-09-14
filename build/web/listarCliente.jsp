<%@page import="conexion.Conexion"%>
<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Lista de Usuarios</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="estilos/general.css"/>
    </head>
    <body>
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
                                <a class="nav-link active" href="listarCliente.jsp">Listar Clientes</a>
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
                                    <li><a class="dropdown-item" href="listarUsuario.jsp">Listar Usuario</a></li>
                                </ul>
                            </li>
                        </ul>
                    </div>
                </div>
            </nav>
        </header>
        <div class="container mt-5 contenedor">        
            <h2 class="mb-4">Lista de Clientes</h2>
            <table class="table table-bordered table-hover">
                <thead class="table-dark">
                    <tr>
                        <th>IDCliente</th>
                        <th>Dni</th>
                        <th>Nombre</th>
                        <th>Apellido</th>
                        <th>Telefono</th>
                        <th>Correo</th>
                        <th>Acciones</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        Connection con = null;
                        Statement stmt = null;
                        ResultSet rs = null;

                        try {
                            // Conexión 
                            Conexion conn = new Conexion();
                            con = conn.conectar();
                            stmt = con.createStatement();
                            String sql="call traerClientes()";
                            rs = stmt.executeQuery(sql);

                            while (rs.next()) {
                                int id = rs.getInt("idCliente");
                                String dni = rs.getString("dni");
                                String nombre = rs.getString("nombre");
                                String apellido = rs.getString("apellido");
                                String telefono = rs.getString("telefono");
                                String correo = rs.getString("correo");
                    %>
                    <tr>
                        <td><%= id%></td>
                        <td><%= dni%></td>
                        <td><%= nombre%></td>
                        <td><%= apellido%></td>
                        <td><%= telefono%></td>
                        <td><%= correo%></td>
                        <td>
                            <form class="d-inline" action="editarCliente.jsp" method="get">
                                <input type="hidden" id="idCliente" name="idCliente" value="<%=id%>">
                                <button class="btn btn-success">Editar</button>
                            </form>
                            <form class="d-inline" action="svEliminarCliente" method="post">
                                <input type="hidden" id="idCliente" name="idCliente" value="<%=id%>">
                                <button class="btn btn-danger">Eliminar</button>
                            </form>    
                        </td>
                    </tr>
                    <%
                            }
                        } catch (Exception e) {
                            out.println("<tr><td colspan='4'>Error: " + e.getMessage() + "</td></tr>");
                        } finally {
                            if (rs != null) {
                                rs.close();
                            }
                            if (stmt != null) {
                                stmt.close();
                            }
                            if (con != null) {
                                con.close();
                            }
                        }
                    %>
                </tbody>
            </table>
        </div>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/js/bootstrap.bundle.min.js" integrity="sha384-j1CDi7MgGQ12Z7Qab0qlWQ/Qqz24Gc6BM0thvEMVjHnfYGF0rmFCozFSxQBxwHKO" crossorigin="anonymous"></script>                
    </body>
</html>

