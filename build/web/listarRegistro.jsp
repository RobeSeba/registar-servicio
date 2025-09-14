<%@page import="clases.Equipo"%>
<%@page import="ClasesDAO.ProductoDAO"%>
<%@page import="clases.Cliente"%>
<%@page import="ClasesDAO.ClienteDAO"%>
<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Listado de Registros</title>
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
                                <a class="nav-link" href="listarCliente.jsp">Listar Clientes</a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link active" href="listarRegistro.jsp">Listar Registros</a>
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
            <h2 class="mb-4">Listado de Registros</h2>
            <a href="Registro.jsp"><button type="button" class="btn btn-success registro">Regresar a Registro</button></a>
            <table class="table table-bordered table-hover">
                <thead class="table-dark">
                    <tr>
                        <th>IdRegistro</th>
                        <th>Cliente</th>
                        <th>Especificaciones</th>
                        <th>Fecha_Ingreso</th>
                        <th>observacion</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        Connection con = null;
                        Statement stmt = null;
                        ResultSet rs = null;
                        ClienteDAO cliecon = new ClienteDAO();
                        Cliente cliente = new Cliente();
                        ProductoDAO equicon = new ProductoDAO();
                        Equipo equipo =  new Equipo();

                        try {
                            // Conexión 
                            Class.forName("com.mysql.cj.jdbc.Driver");
                            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/gamersoporte", "root", "root");
                            stmt = con.createStatement();
                            rs = stmt.executeQuery("SELECT * FROM registro");

                            while (rs.next()) {
                                int idRegistro = rs.getInt("id_registro");
                                int idEquipo = rs.getInt("id_equipo");
                                int idCliente = rs.getInt("id_cliente");
                                cliente = cliecon.traerClienteId(con, idCliente);
                                equipo = equicon.traerEquipoId(con, idEquipo);
                                Date fecha = rs.getDate("fecha_ingreso");
                                String observacion = rs.getString("observacion");

                    %>
                    <tr>
                        <td><%= idRegistro%></td>
                        <td><%= cliente.getNombre() %></td>
                        <td><%= equipo.getEspecificaciones() %></td>
                        <td><%= fecha%></td>
                        <td><%= observacion%></td>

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
