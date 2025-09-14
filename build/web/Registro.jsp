<%-- 
    Document   : Prueba
    Created on : 17 may. 2025, 4:28:42 p. m.
    Author     : usuario
--%>

<%@page import="java.util.List"%>
<%@page import="java.util.ArrayList"%>
<%@page import="clases.Cliente"%>
<%@page import="ClasesDAO.ClienteDAO"%>
<%@page import="java.sql.*"%>
<%@page import="conexion.Conexion"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Registro</title>

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-4Q6Gf2aSP4eDXB8Miphtr37CMZZQ5oXLH2yaXMJ2w8e2ZtHTl7GptT4jmndRuHDT" crossorigin="anonymous">

        <link rel="stylesheet" href="estilos/registro.css"/> 
    </head>
    <body>

        <%

            boolean logueado = false;
            try {
                logueado = (boolean) request.getSession().getAttribute("logueado");
            } catch (Exception e) {
                response.sendRedirect("index.jsp");
            }

            if (logueado == true) {

                Conexion conex = new Conexion();
                Connection con = conex.conectar();
                ClienteDAO clientecon = new ClienteDAO();
                List<Cliente> listaclientes = new ArrayList<>();
                listaclientes = clientecon.TraerClienes(con);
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
                                <a class="nav-link active" aria-current="page" href="#">Registrar</a>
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
                                    <li><a class="dropdown-item" href="listarUsuario.jsp">Listar Usuario</a></li>
                                </ul>
                            </li>
                        </ul>
                    </div>
                </div>
            </nav>
        </header>
        <main>
            <h1>Registro de Servicio</h1>
            <div class="container">
                <form action="Registrar" method="post" id="RegistroFormulario">
                    <%--Datos del cliente--%>
                    <fieldset>
                        <legend>Datos del cliente</legend>
                        <div class="row g-3 align-items-center">
                            <div class="col-12 col-md-4">
                                <label class="col-form-label">Nro De Dni: </label>
                                <input type="text"  class="form-control" name="txtDni" id="inputDni" >
                                <span class="error" id="ErrorDni">El Dni ya existe</span>
                            </div>
                            <div class="col-12 col-md-4">
                                <label  class="col-form-label">Nombre: </label>
                                <input type="text" class="form-control" name="txtNombre" >
                            </div>
                            <div class="col-12 col-md-4">
                                <label class="col-form-label">Apellido: </label>
                                <input type="text"  class="form-control" name="txtApellido">
                            </div>
                        </div>
                        <div class="row mt-3 g-3 align-items-center">
                            <div class="col-12 col-md-6">
                                <label class="col-form-label">Telefono</label>
                                <input type="text" class="form-control" name="txtTelefono" id="inputTelefono">
                                <span class="error" id="ErrorTelefono">El Telefono ya existe</span>
                            </div>
                            <div class="col-12 col-md-6">
                                <label class="col-form-label">Correo Electronico:</label>
                                <input type="email" class="form-control" name="txtEmail" >
                            </div>
                        </div>
                    </fieldset>

                    <fieldset class="mt-3">
                        <legend>Datos del equipo</legend>
                        <div class="col-12 mt-3">
                            <label class="col-form-label">Tipo de Maquina:</label>
                            <div class="form-check boton-radio">
                                <input class="form-check-input" type="radio" name="txtEquipo" value="laptop" checked id="radioLaptop" onclick="mostrarOpciones()">
                                <label class="form-check-label" for="radioLaptop">
                                    Laptop
                                </label>
                            </div>
                            <div class="form-check boton-radio">
                                <input class="form-check-input" type="radio" name="txtEquipo" value="pc" id="radioPc" onclick="mostrarOpciones()">
                                <label class="form-check-label" for="radioPc">
                                    Pc
                                </label>
                            </div>
                        </div>
                        <div class="container-fluid form-laptop">
                            <div class="row g-3 align-items-center">
                                <div class="col-12 col-md-4">
                                    <label class="col-form-label">Nro De Serie: </label>
                                    <input type="text"  class="form-control" name="txtSerie" >
                                </div>
                                <div class="col-12 col-md-4">
                                    <label class="col-form-label">Marca: </label>
                                    <input type="text"  class="form-control" name="txtMarca" >
                                </div>
                                <div class="col-12 col-md-4">
                                    <label class="col-form-label">Modelo: </label>
                                    <input type="text"  class="form-control" name="txtModelo" >
                                </div>
                            </div>
                            <div class="col-12">
                                <label class="col-form-label">Especificaciones </label>
                                <input type="text"  class="form-control" name="txtEspecificacion" >
                            </div>
                        </div>
                        <div class="container-fluid form-pc">
                            <div class="row g-3 align-items-center">
                                <div class="col-12 col-md-6">
                                    <label class="col-form-label">Modelo de Placa: </label>
                                    <input type="text"  class="form-control" name="txtPlaca" >
                                </div>
                                <div class="col-12 col-md-6">
                                    <label class="col-form-label">Componentes: </label>
                                    <input type="text"  class="form-control" name="txtComponentes" >
                                </div>
                            </div>
                        </div>
                    </fieldset>
                    <fieldset class="mt-3">
                        <legend>Datos Del servicio </legend>
                        <div class="container servicios mt-3">
                            <div class="col-12">
                                <label class="col-form-label">Cantidad de servicios:</label>
                                <div class="form-check boton-radio">
                                    <input class="form-check-input" type="radio" name="canServicio" value="1" id="can1" checked onclick="renderizarServicios(1)">
                                    <label class="form-check-label" for="can1">
                                        1
                                    </label>
                                </div>
                                <div class="form-check boton-radio">
                                    <input class="form-check-input" type="radio" name="canServicio" value="2" id="can2" onclick="renderizarServicios(2)">
                                    <label class="form-check-label" for="can2">
                                        2
                                    </label>
                                </div>
                                <div class="form-check boton-radio">
                                    <input class="form-check-input" type="radio" name="canServicio" value="3" id="can3" onclick="renderizarServicios(3)">
                                    <label class="form-check-label" for="can3">
                                        3
                                    </label>
                                </div>
                            </div>
                            <div class="container servicios" id="servicios">

                            </div>
                            <div class="mb-3">
                                <label for="exampleFormControlTextarea1" class="form-label">Observaciones: </label>
                                <textarea class="form-control" rows="3" name="txtObservaciones"></textarea>
                            </div>
                        </div>
                    </fieldset>
                    <button type="submit" class="btn btn-success mt-5 botton">Registrar</button>
                </form>
            </div>
        </main>



        <script>
            function mostrarOpciones() {
                const laptop = document.getElementById("radioLaptop");
                const pc = document.getElementById("radioPc");
                const formlaptop = document.querySelector(".form-laptop");
                const formpc = document.querySelector(".form-pc");
                if (laptop.checked) {
                    formlaptop.style.display = 'block';
                    formpc.style.display = "none";
                } else if (pc.checked) {
                    formpc.style.display = "block";
                    formlaptop.style.display = 'none';
                }
            }
            function renderizarServicios(cantidad) {
                let contenedorServicios = document.getElementById("servicios");
                contenedorServicios.innerHTML = ""; // Limpiar antes de agregar

                for (let i = 1; i <= cantidad; i++) {
                    let divFila = document.createElement("div");
                    divFila.classList.add("row", "g-3", "align-items-center", "mb-3");

                    // Creación de elementos explícita
                    let divServicio = document.createElement("div");
                    divServicio.classList.add("col-12", "col-md-4");
                    let labelServicio = document.createElement("label");
                    labelServicio.classList.add("col-form-label");
                    labelServicio.textContent = `Tipo de Servicio:` + i;
                    let inputServicio = document.createElement("input");
                    inputServicio.type = "text";
                    inputServicio.classList.add("form-control");
                    inputServicio.name = `txtServicio` + i;

                    divServicio.appendChild(labelServicio);
                    divServicio.appendChild(inputServicio);

                    let divPrecio = document.createElement("div");
                    divPrecio.classList.add("col-12", "col-md-4");
                    let labelPrecio = document.createElement("label");
                    labelPrecio.classList.add("col-form-label");
                    labelPrecio.textContent = `Precio:`;
                    let inputPrecio = document.createElement("input");
                    inputPrecio.type = "text";
                    inputPrecio.classList.add("form-control");
                    inputPrecio.name = `txtPrecio` + i;

                    divPrecio.appendChild(labelPrecio);
                    divPrecio.appendChild(inputPrecio);

                    let divDescuento = document.createElement("div");
                    divDescuento.classList.add("col-12", "col-md-4");
                    let labelDescuento = document.createElement("label");
                    labelDescuento.classList.add("col-form-label");
                    labelDescuento.textContent = `Descuento:`;
                    let inputDescuento = document.createElement("input");
                    inputDescuento.type = "text";
                    inputDescuento.classList.add("form-control");
                    inputDescuento.name = 'txtDescuento' + i;

                    divDescuento.appendChild(labelDescuento);
                    divDescuento.appendChild(inputDescuento);

                    // Agregar todos los campos a la fila
                    divFila.appendChild(divServicio);
                    divFila.appendChild(divPrecio);
                    divFila.appendChild(divDescuento);

                    // Agregar la fila al contenedor principal
                    contenedorServicios.appendChild(divFila);
                }

                console.log(contenedorServicios.innerHTML); // Para verificar si el código está bien generado
            }

            mostrarOpciones();
            renderizarServicios(1);

        </script>
        <script>
            let inputDni = document.getElementById("inputDni");
            let errorDni = document.getElementById("ErrorDni");
            let inputTelefono = document.getElementById("inputTelefono");
            let ErrorTelefono = document.getElementById("ErrorTelefono");
            
            let dniRegistrados = [];
            <%
               for (Cliente cliente : listaclientes) {
            %>
            dniRegistrados.push("<%=cliente.getDni()%>");

            <%
               }
            %>
            let telefonoRegistrados=[];
            <%
               for (Cliente cliente : listaclientes) {
            %>
            telefonoRegistrados.push("<%=cliente.getTelefono()%>");

            <%
               }
            %>
            
                
            console.log(dniRegistrados);
            console.log(telefonoRegistrados);
            inputDni.addEventListener("input", () => {
                let dniIngresado = inputDni.value;
                if (dniRegistrados.includes(dniIngresado)) {
                    errorDni.style.display = "block";
                } else {
                    errorDni.style.display = "none";
                }
            });
            inputTelefono.addEventListener("input",()=>{
               let telefonoRegistrado= inputTelefono.value;
               if (telefonoRegistrados.includes(telefonoRegistrado)) {
                   ErrorTelefono.style.display="block";
                }else{
                   ErrorTelefono.style.display="none"; 
                }
            });
            
            let RegistroFormulario = document.getElementById("RegistroFormulario");
            RegistroFormulario.addEventListener("submit",(event)=>{
               let telefonoRegistrado= inputTelefono.value;
               let dniIngresado = inputDni.value;
               if(dniRegistrados.includes(dniIngresado)){
                   event.preventDefault();
                   alert("Ingrese un Dni Diferente");
               }
               if(telefonoRegistrados.includes(telefonoRegistrado)){
                   event.preventDefault();
                   alert("Ingrese un Telefono Diferente");
               }
               
            });
          </script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/js/bootstrap.bundle.min.js" integrity="sha384-j1CDi7MgGQ12Z7Qab0qlWQ/Qqz24Gc6BM0thvEMVjHnfYGF0rmFCozFSxQBxwHKO" crossorigin="anonymous"></script>
            <%
                try {
                        con.close();
                    } catch (Exception e) {
                    e.printStackTrace();
                    }
                        } else {
                            out.print("no esta logueado");
                        }

                
            %> 

    </body>
</html>
