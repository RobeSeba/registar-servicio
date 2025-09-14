<%-- 
    Document   : index
    Created on : 17 may. 2025, 3:03:23 p. m.
    Author     : usuario
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Login Gamer</title>
        <%--bootstrap --%>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-4Q6Gf2aSP4eDXB8Miphtr37CMZZQ5oXLH2yaXMJ2w8e2ZtHTl7GptT4jmndRuHDT" crossorigin="anonymous">
        <%--mi css--%>
        <link rel="stylesheet" href="estilos/index.css"/>
    </head>
    <body>

        <%
            HttpSession misesion = request.getSession();
            boolean ExistEmail = true;
            boolean ExistPass = true;
            Object emailAttr = misesion.getAttribute("ExistEmail");
            Object passAttr = misesion.getAttribute("ExistPass");

            if (emailAttr != null) {
                ExistEmail = (Boolean) emailAttr;
            }

            if (passAttr != null) {
                ExistPass = (Boolean) passAttr;
            }
        %>


        %>

        <div class="container contenedor">
            <form class="centrar" action="Login" method="post">
                <div class="container-sm centrar">
                    <img class="logo" src="image/gamer-logo.webp" alt="Logo"/>
                </div>
                <input class="form-control campo" type="text" placeholder="Ingrese su Usuario" aria-label="default input example" name="txtCorreo">
                <span class="error  <%= (ExistEmail == false) ? "errorUsuario" : ""%>">Usuario no Existe</span>
                <input class="form-control campo" type="password" placeholder="Ingrese su contraseña" aria-label="default input example" name="txtPassword">
                <span class="error <%= (ExistPass == false) ? "errorPass" : ""%> errorpass">Password Incorrecto</span>
                <button class="btn btn-success boton" type="submit">Enviar</button>
            </form>
        </div>
        <%
            if (misesion.getAttribute("ExistPass") != null) {
                ExistPass = (Boolean) misesion.getAttribute("ExistPass");
                misesion.removeAttribute("ExistPass");
            }

            if (misesion.getAttribute("ExistEmail") != null) {
                ExistEmail = (Boolean) misesion.getAttribute("ExistEmail");
                misesion.removeAttribute("ExistEmail");
            }
        %>
    </body>
</html>
