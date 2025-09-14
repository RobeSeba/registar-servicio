/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package servlets.Cliente;

import ClasesDAO.ClienteDAO;
import clases.Cliente;
import conexion.Conexion;
import java.sql.*;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.logging.Level;
import java.util.logging.Logger;
import testeo.testeo;

/**
 *
 * @author Roberto
 */
@WebServlet(name = "svEditarCliente", urlPatterns = {"/svEditarCliente"})
public class svEditarCliente extends HttpServlet {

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
            out.println("<title>Servlet svEditarCliente</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet svEditarCliente at " + request.getContextPath() + "</h1>");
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
       int id = Integer.parseInt(request.getParameter("txtId"));
       String dni = request.getParameter("txtDni");
       String nombre = request.getParameter("txtNombre");
       String apellido = request.getParameter("txtApellido");
       String telefono = request.getParameter("txtTelefono");
       String correo = request.getParameter("txtCorreo");
       
       Conexion conex = new Conexion();
       Connection con = conex.conectar();
       
       ClienteDAO clientecon = new ClienteDAO();
       Cliente clie = new Cliente(id, dni, nombre, apellido, telefono, correo);
       boolean editado =clientecon.editarCliente(con, clie);
       
       try {
            con.close();
        } catch (SQLException ex) {
            Logger.getLogger(testeo.class.getName()).log(Level.SEVERE, null, ex);
             ex.printStackTrace();
        }
        if (editado) {
            response.sendRedirect("listarCliente.jsp");
        }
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
