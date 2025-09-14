/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package servlets;

import ClasesDAO.ClienteDAO;
import ClasesDAO.FichaServicioDAO;
import ClasesDAO.ProductoDAO;
import ClasesDAO.ServicioDAO;
import clases.Cliente;
import clases.Laptop;
import clases.Pc;
import clases.Servicio;
import conexion.Conexion;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;
import testeo.testeo;

/**
 *
 * @author Roberto
 */
@WebServlet(name = "Registrar", urlPatterns = {"/Registrar"})
public class Registrar extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet Registrar</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet Registrar at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Servicio servicio=new Servicio();
        ServicioDAO servcon = new ServicioDAO();
        FichaServicioDAO fichsercon= new FichaServicioDAO();
        
        
        /*variables de cliente*/
        String Dni = "", Nombre = "", Apellido = "", Telefono = "", Correo = "";
        /*variables de laptop*/
        String nroSerie = "", marca = "", modelo = "", especificaciones = "";
        /*variables de pc*/
        String modeloPlaca = "", componentes = "";
        /*Variablede servicio*/
        String cantServicio = "",servicio1="",precio1="",descuento1="";
        Double servicio1Precio=0.0,servicio1Des=0.0; 
        String servicio2="",precio2="",descuento2="";
        Double servicio2Precio=0.0,servicio2Des=0.0;
        String servicio3="",precio3="",descuento3="";
        Double servicio3Precio=0.0,servicio3Des=0.0;
        
        
        int idRegistro=0;
        int idServicio=0;
        Conexion cn = new Conexion();
        Connection con =cn.conectar();
        try {
            con.setAutoCommit(false);
        } catch (SQLException ex) {
            Logger.getLogger(testeo.class.getName()).log(Level.SEVERE, null, ex);
        }
        
        
        /*Observacion*/
        String obs = request.getParameter("txtObservaciones");

        Dni = request.getParameter("txtDni");
        Nombre = request.getParameter("txtNombre");
        Apellido = request.getParameter("txtApellido");
        Telefono = request.getParameter("txtTelefono");
        Correo = request.getParameter("txtEmail");
        
        Cliente cliente = new Cliente(Dni, Nombre, Apellido, Telefono, Correo);
        ClienteDAO clientecon = new ClienteDAO();
        int idCliente=clientecon.RegistrarCliente(cliente, con);
        
        String tipoEquipo = request.getParameter("txtEquipo");
        switch (tipoEquipo) {
            case "laptop":
                nroSerie = request.getParameter("txtSerie");
                marca = request.getParameter("txtMarca");
                modelo = request.getParameter("txtModelo");
                especificaciones = request.getParameter("txtEspecificacion");
                Laptop laptop = new Laptop(nroSerie, marca, modelo, tipoEquipo,especificaciones);
                ProductoDAO lapcon = new ProductoDAO();
                idRegistro=lapcon.registrarLaptop("laptop", especificaciones, obs, laptop, idCliente, con);
                break;
            case "pc":
                modeloPlaca = request.getParameter("txtPlaca");
                componentes = request.getParameter("txtComponentes");
                Pc pc  = new Pc(modeloPlaca,tipoEquipo,especificaciones);
                ProductoDAO pccon = new ProductoDAO();
                idRegistro=pccon.registrarPc("pc", componentes, obs, pc, idCliente, con);
                break;
            default:
                throw new AssertionError();
        }
        cantServicio = request.getParameter("canServicio");
        switch (cantServicio) {
            case "1":
                servicio1=request.getParameter("txtServicio1");
                
                precio1=request.getParameter("txtPrecio1");
                servicio1Precio=Double.parseDouble(precio1);
                
                descuento1=request.getParameter("txtDescuento1");
                if (descuento1.equals("")) {
                    descuento1="0";
                }
                servicio1Des=Double.parseDouble(descuento1);
                
                servicio.setTipo_servicio(servicio1);
                idServicio=servcon.registrarServicio(servicio, con);
                
                fichsercon.registrarEnFichaServicio(idRegistro, idServicio, servicio1Precio, servicio1Des,con);
                
                break;
            case "2":
                servicio1=request.getParameter("txtServicio1");
                
                precio1=request.getParameter("txtPrecio1");
                servicio1Precio=Double.parseDouble(precio1);
                
                descuento1=request.getParameter("txtDescuento1");
                servicio1Des=Double.parseDouble(descuento1);
                
                servicio.setTipo_servicio(servicio1);

                idServicio=servcon.registrarServicio(servicio, con);
                
                fichsercon.registrarEnFichaServicio(idRegistro, idServicio, servicio1Precio, servicio1Des,con);
             
                
                servicio2=request.getParameter("txtServicio2");
                
                precio2=request.getParameter("txtPrecio2");
                servicio2Precio=Double.parseDouble(precio2);
                descuento2=request.getParameter("txtDescuento2");
                servicio2Des = Double.parseDouble(descuento2);
                idServicio=servcon.registrarServicio(servicio, con);
                fichsercon.registrarEnFichaServicio(idRegistro, idServicio, servicio2Precio, servicio2Des,con);
                
                break;
            case "3":
                servicio1=request.getParameter("txtServicio1");
                
                precio1=request.getParameter("txtPrecio1");
                servicio1Precio=Double.parseDouble(precio1);
                
                descuento1=request.getParameter("txtDescuento1");
                servicio1Des=Double.parseDouble(descuento1);
                
                servicio.setTipo_servicio(servicio1);

                idServicio=servcon.registrarServicio(servicio, con);
                
                fichsercon.registrarEnFichaServicio(idRegistro, idServicio, servicio1Precio, servicio1Des,con);
             
                
                servicio2=request.getParameter("txtServicio2");
                
                precio2=request.getParameter("txtPrecio2");
                servicio2Precio=Double.parseDouble(precio2);
                descuento2=request.getParameter("txtDescuento2");
                servicio2Des = Double.parseDouble(descuento2);
                idServicio=servcon.registrarServicio(servicio, con);
                fichsercon.registrarEnFichaServicio(idRegistro, idServicio, servicio2Precio, servicio2Des,con);
                
                
                servicio3=request.getParameter("txtServicio3");
                
                precio3=request.getParameter("txtPrecio3");
                servicio3Precio=Double.parseDouble(precio3);
                descuento3=request.getParameter("txtDescuento3");
                servicio3Des=Double.parseDouble(descuento3);
                fichsercon.registrarEnFichaServicio(idRegistro, idServicio, servicio3Precio, servicio3Des,con);
                break;
            default:
                throw new AssertionError();
        }
         
        try {
            con.commit();
        } catch (SQLException ex) {
            Logger.getLogger(testeo.class.getName()).log(Level.SEVERE, null, ex);
             ex.printStackTrace();
        }
        try {
            con.close();
        } catch (SQLException ex) {
            Logger.getLogger(testeo.class.getName()).log(Level.SEVERE, null, ex);
             ex.printStackTrace();
        }
        
        
        
        response.sendRedirect("Registro.jsp");
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
