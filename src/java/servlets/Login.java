/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package servlets;

import ClasesDAO.UsuarioDAO;
import clases.Usuario;
import conexion.Conexion;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.sql.Connection;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 *
 * @author usuario
 */
@WebServlet(name = "Login", urlPatterns = {"/Login"})
public class Login extends HttpServlet {

    UsuarioDAO usu = new UsuarioDAO();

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
            out.println("<title>Servlet Login</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet Login at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String correo = request.getParameter("txtCorreo");
        String password = request.getParameter("txtPassword");
        boolean logueado;

        HttpSession misesion = request.getSession();
        Conexion cn = new Conexion();
        Connection con = cn.conectar();
        UsuarioDAO usucon = new UsuarioDAO();
        List<Usuario> listaUsuarios = new ArrayList<>();
        listaUsuarios = usucon.traerUsuarios(con);
        Map<String, String> mapaUsuarios = new HashMap<>();
        for (Usuario usuario : listaUsuarios) {
            mapaUsuarios.put(usuario.getCorreo(), usuario.getPassword());
        }
        boolean ExistEmail = mapaUsuarios.containsKey(correo);
        boolean ExistPass = false;

        if (ExistEmail) {
            String storedPassword = mapaUsuarios.get(correo);
            ExistPass = storedPassword.equals(password);
        }

        if (ExistEmail && !ExistPass) {
            misesion.setAttribute("ExistPass", false);
            System.out.println("Contraseña Incorrecta");
            response.sendRedirect("index.jsp");
            return;

        } else if (!ExistEmail) {
            misesion.setAttribute("ExistEmail", false);
            System.out.println("El usuario no existe");
            response.sendRedirect("index.jsp");
            return;

        }

        logueado = usu.validarUsuario(con, correo, password);

        if (logueado == true) {

            misesion.setAttribute("logueado", logueado);
            response.sendRedirect("Registro.jsp");
        } else {
            response.sendRedirect("index.jsp");
        }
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
