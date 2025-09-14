/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package ClasesDAO;

import clases.Usuario;
import java.sql.*;
import conexion.Conexion;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class UsuarioDAO {
    
    
    public List<Usuario> traerUsuarios(Connection con){
        List<Usuario> listaUsuarios = new ArrayList<>();
        String sql="call traerUsuarios()";
        
        try {
            PreparedStatement ps = con.prepareCall(sql);
            ResultSet rs= ps.executeQuery();
            while (rs.next()) {
                listaUsuarios.add(new Usuario(rs.getInt("id_usuarios"),
                                              rs.getString("correo"),rs.getString("passwor"),rs.getString("nombre"),rs.getString("rol")));
            }
            
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return listaUsuarios;
        
    }
    public boolean validarUsuario(Connection con, String correo, String pass) {
        boolean usuarioValido = false;
        String sql = "CALL validarUsuario(?, ?, ?)"; // Llamada al procedimiento almacenado

        try {
            CallableStatement cs = con.prepareCall(sql);
            cs.setString(1, correo);
            cs.setString(2, pass);
            cs.registerOutParameter(3, Types.INTEGER); // Registramos el parámetro OUT

            cs.execute();
            int respuesta = cs.getInt(3); // Capturamos el valor de salida

            usuarioValido = respuesta > 0; // Si el valor es mayor a 0, el usuario existe

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return usuarioValido;
}
    
    public void crearUsuario(Connection con,Usuario usuario){
        String sql="call crearUsuario(?,?,?,?)";
        try {
            PreparedStatement ps = con.prepareCall(sql);
            ps.setString(1, usuario.getCorreo());
            ps.setString(2, usuario.getPassword());
            ps.setString(3, usuario.getNombre());
            ps.setString(4, usuario.getRol());
            ps.executeQuery();
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
    
    public Usuario traerUsuarioId(Connection con ,int id){
        Usuario usuario = null;
        String sql = "CALL traerUsuarioId(?)";

        try {
            PreparedStatement ps = con.prepareCall(sql);
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) { // Como devuelve una sola fila, usamos `if` en lugar de `while`
                usuario = new Usuario(
                        rs.getInt("id_usuarios"),
                        rs.getString("correo"),
                        rs.getString("passwor"),
                        rs.getString("nombre"),
                        rs.getString("rol")
                );
            }
            System.out.println("usuario traido");
        } catch (SQLException e) {
            e.printStackTrace();
            System.out.println("no se trajo el usuario");
        }
        return usuario;   
    }
    
    public boolean editarUsuario(Connection con, Usuario usuario ){
        boolean editado=false;
        String sql = "call editarUsuario(?,?,?,?,?)";
        try {
            PreparedStatement ps = con.prepareCall(sql);
            ps.setInt(1, usuario.getId_usuario());
            ps.setString(2, usuario.getCorreo());
            ps.setString(3, usuario.getPassword());
            ps.setString(4, usuario.getNombre());
            ps.setString(5, usuario.getRol());
            
            ps.executeQuery();
            
            editado=true;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return editado;
    }
    
    public void eliminarUsuario(Connection con , int id){
        String sql=" call borrarUsuario(?)";
        try {
            PreparedStatement ps = con.prepareCall(sql);
            ps.setInt(1, id);
            ResultSet rs=ps.executeQuery();
            System.out.println(rs);
            
        } catch (Exception e) {
        }
        
    }
}
