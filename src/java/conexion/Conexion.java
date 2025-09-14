
package conexion;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;

public class Conexion {

    private static final String url = "jdbc:mysql://localhost:3306/gamersoporte";
    private static final String usuario = "root";
    private static final String password = "root"; 
    
    Connection conexion;

    public Conexion() {
        conexion=null;
    }
    
    public Connection conectar(){
        
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            this.conexion = DriverManager.getConnection(url, usuario, password);

        } catch (ClassNotFoundException | SQLException e) {
            System.out.println("❌ Driver no encontrado: " + e.getMessage());
        }
        
        return this.conexion;
    }
    
    public void desconectar() {
        try {
            conexion.close();
        } catch (SQLException ex) {
            Logger.getLogger(Conexion.class.getName()).log(Level.SEVERE, null, ex);
        }
    }
    
    
}
