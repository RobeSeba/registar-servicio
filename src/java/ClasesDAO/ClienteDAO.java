/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package ClasesDAO;

import clases.*;
import java.sql.*;
import conexion.Conexion;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

public class ClienteDAO {

    public int RegistrarCliente(Cliente cliente, Connection con) {
        int idCliente = -1;

        String sql = "INSERT INTO cliente(dni, nombre, apellido, telefono, correo) VALUES (?, ?, ?, ?, ?)";

        try {
            PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            ps.setString(1, cliente.getDni());
            ps.setString(2, cliente.getNombre());
            ps.setString(3, cliente.getApellido());
            ps.setString(4, cliente.getTelefono());
            ps.setString(5, cliente.getCorreo());

            ps.executeUpdate();

            ResultSet rs = ps.getGeneratedKeys();
            if (rs.next()) {
                idCliente = rs.getInt(1);
            }

            System.out.println("Cliente registrado correctamente.");

            ps.close();

        } catch (Exception e) {
            System.err.println("Error al registrar cliente: " + e.getMessage());
        } finally {

        }
        return idCliente;
    }

    public Cliente traerClienteId(Connection con, int id) {
        Cliente cliente = null;
        String sql = "CALL traerClienteID(?)";

        try {
            PreparedStatement ps = con.prepareCall(sql);
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) { // Como devuelve una sola fila, usamos `if` en lugar de `while`
                cliente = new Cliente(
                        rs.getInt("idcliente"),
                        rs.getString("dni"),
                        rs.getString("nombre"),
                        rs.getString("apellido"),
                        rs.getString("telefono"),
                        rs.getString("correo")
                );
            }

        } catch (SQLException e) {
            e.printStackTrace();
            System.out.println("errorpar traer");
        }
        return cliente;
    }

    public boolean editarCliente(Connection con, Cliente cli) {
        boolean editado=false;
        String sql = "Call editarCliente(?,?,?,?,?,?)";
        try {
            PreparedStatement ps = con.prepareCall(sql);
            ps.setInt(1, cli.getIdcliente());
            ps.setString(2, cli.getDni());
            ps.setString(3, cli.getNombre());
            ps.setString(4, cli.getApellido());
            ps.setString(5, cli.getTelefono());
            ps.setString(6, cli.getCorreo());
            ResultSet rs = ps.executeQuery();
            System.out.println("Editado correctamente");
            editado=true;
        } catch (SQLException e) {
            e.printStackTrace();
            System.out.println("error al editar");
        }

        return editado;
    }
    
    public boolean eliminarCliente(Connection con, int id){
        boolean eliminado=false;
        try {
            PreparedStatement ps = con.prepareCall("call borrarCliente(?)");
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            eliminado=true;
            System.out.println("Cliente eliminado");
        } catch (SQLException ex) {
            Logger.getLogger(ClienteDAO.class.getName()).log(Level.SEVERE, null, ex);
            ex.printStackTrace();
        }
     return eliminado;
    }
    
    public List<Cliente> TraerClienes(Connection con ){
        List<Cliente> listaClientes = new ArrayList<>();
        String sql ="Call traerClientes()";    
        try {
            PreparedStatement ps = con.prepareCall(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                listaClientes.add(new Cliente(
                rs.getInt("idcliente"),rs.getString("dni"),rs.getString("nombre"),rs.getString("apellido"),rs.getString("telefono"),rs.getString("correo")));
            }
        } catch (SQLException ex) {
            Logger.getLogger(ClienteDAO.class.getName()).log(Level.SEVERE, null, ex);
        }
        return listaClientes;
    }
    
}
