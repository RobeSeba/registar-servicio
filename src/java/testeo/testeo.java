
package testeo;

import ClasesDAO.ClienteDAO;
import ClasesDAO.FichaDAO;
import ClasesDAO.FichaServicioDAO;
import ClasesDAO.ProductoDAO;
import ClasesDAO.ServicioDAO;
import ClasesDAO.UsuarioDAO;
import clases.Cliente;
import clases.Laptop;
import clases.Pc;
import clases.Servicio;
import clases.Usuario;
import conexion.Conexion;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.logging.Level;
import java.util.logging.Logger;

public class testeo {
    public static void main(String[] args) {
        /*
        List<Usuario> usuarios = new ArrayList<>();
        Conexion cn = new Conexion();
        Connection con =cn.conectar();
        
        UsuarioDAO usu = new UsuarioDAO();
        usuarios = usu.traerUsuarios(con);
        cn.desconectar();
        
        for (Usuario usuario : usuarios) {
            System.out.println( usuario.getNombre());
        }
        */
       /*
        FichaDAO ficha = new FichaDAO();
        Conexion conex = new Conexion();
        Connection con = conex.conectar();
        
       ficha.eliminarRegistroXCliente(con, 54);
       */
        Conexion cn = new Conexion();
        Connection con =cn.conectar();
        ClienteDAO clientecon = new ClienteDAO();
        List<Cliente> listaclientes = new ArrayList<>();
        listaclientes =clientecon.TraerClienes(con);
        for (Cliente cliente : listaclientes) {
            System.out.println(cliente.getNombre());
        }
        
        /*
        UsuarioDAO usucon = new UsuarioDAO();
        List<Usuario> listaUsuarios = new ArrayList<>();
        listaUsuarios = usucon.traerUsuarios(con);
        Map<String,String> mapaUsuarios = new HashMap<>();
        for (Usuario usuario : listaUsuarios) {
            mapaUsuarios.put(usuario.getCorreo(), usuario.getPassword());
        }
        
        boolean estaono = mapaUsuarios.containsKey("Javier@admin");
        if (estaono ==true) {
            System.out.println("El valor buscado esta");
        }else{
            System.out.println("El valor no esta");
        }
    */
        
       

    }
}
