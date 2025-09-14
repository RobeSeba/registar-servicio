/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package ClasesDAO;

import conexion.Conexion;

import java.sql.*;

public class FichaDAO {

    public int registrarEnFicha(int idEquipo, int idCliente, Date fechaIngreso, String descripcion, Connection con) {
    int idRegistro = -1;

    try {
        String sql = "INSERT INTO registro (id_equipo, id_cliente, fecha_ingreso, observacion) VALUES (?, ?, ?, ?)";
        PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
        ps.setInt(1, idEquipo);
        ps.setInt(2, idCliente);
        ps.setDate(3, fechaIngreso);
        ps.setString(4, descripcion);

        ps.executeUpdate();
        ResultSet rs = ps.getGeneratedKeys();
        if (rs.next()) {
            idRegistro = rs.getInt(1);
        }
        ps.close();
    } catch (Exception e) {
        e.printStackTrace();
    }

    return idRegistro; // ✅ este ID va a fichaxservicio
}
    
public void eliminarRegistroXCliente(Connection con , int id_cliente){
   String sql ="call borrarRegistroXCliente(?)";
    try {
        PreparedStatement ps = con.prepareCall(sql);
        ps.setInt(1, id_cliente);
        ResultSet rs = ps.executeQuery();
        System.out.println("registro eliminado");
    } catch (SQLException e) {
        e.printStackTrace();
    }
    }
 
}
