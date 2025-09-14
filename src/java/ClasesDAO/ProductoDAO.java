/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package ClasesDAO;

import clases.*;
import conexion.Conexion;
import java.sql.*;

public class ProductoDAO {

    /*Retorna el id ficha*/
    public int registrarLaptop(String tipo, String especificaciones,String descripcion, Laptop laptop, int idCliente,Connection con) {
    int idFicha=-1;

    try {
        // Paso 1: Insertar en la tabla Equipo
        String sqlEquipo = "INSERT INTO Equipo (tipo_de_equipo, especificaciones) VALUES (?, ?)";
        PreparedStatement psEquipo = con.prepareStatement(sqlEquipo, Statement.RETURN_GENERATED_KEYS);
        psEquipo.setString(1, tipo); // "Laptop"
        psEquipo.setString(2, especificaciones);
        psEquipo.executeUpdate();

        // Paso 2: Obtener el id generado automáticamente
        ResultSet rs = psEquipo.getGeneratedKeys();
        int idEquipo = -1;
        if (rs.next()) {
            idEquipo = rs.getInt(1);
        }
        FichaDAO ficha = new FichaDAO();
        Date fechaIngreso = new Date(System.currentTimeMillis());
        idFicha=ficha.registrarEnFicha(idEquipo,idCliente, fechaIngreso, descripcion,con);

        // Paso 3: Insertar en la tabla Laptop
        String sqlLaptop = "INSERT INTO Laptop (id_equipo, marca, modelo, serial_number) VALUES (?, ?, ?, ?)";
        PreparedStatement psLaptop = con.prepareStatement(sqlLaptop);
        psLaptop.setInt(1, idEquipo);
        psLaptop.setString(2, laptop.getMarca());
        psLaptop.setString(3, laptop.getModelo());
        psLaptop.setString(4, laptop.getNro_de_serie());
        psLaptop.executeUpdate();

        System.out.println("Laptop registrada correctamente con id_equipo: " + idEquipo);

        psEquipo.close();
        psLaptop.close();

    } catch (Exception e) {
        e.printStackTrace();
    }
    return idFicha;
}
    
    public int registrarPc(String tipo, String especificaciones,String descripcion,Pc pc,int idCliente,Connection con) {
        int idRegistro=-1;
    try {
        // Paso 1: Insertar en la tabla Equipo
        String sqlEquipo = "INSERT INTO Equipo (tipo_de_equipo, especificaciones) VALUES (?, ?)";
        PreparedStatement psEquipo = con.prepareStatement(sqlEquipo, Statement.RETURN_GENERATED_KEYS);
        psEquipo.setString(1, tipo); // "Laptop"
        psEquipo.setString(2, especificaciones);
        psEquipo.executeUpdate();

        // Paso 2: Obtener el id generado automáticamente
        ResultSet rs = psEquipo.getGeneratedKeys();
        int idEquipo = -1;
        if (rs.next()) {
            idEquipo = rs.getInt(1);
        }
        FichaDAO ficha = new FichaDAO();
        Date fechaIngreso = new Date(System.currentTimeMillis());
        idRegistro=ficha.registrarEnFicha(idEquipo,idCliente, fechaIngreso, descripcion,con);
        
        // Paso 3: Insertar en la tabla Laptop
        String sqlPc = "INSERT INTO pc (id_equipo, placa) VALUES (?, ?)";
        PreparedStatement psPc = con.prepareStatement(sqlPc);
        psPc.setInt(1, idEquipo);
        psPc.setString(2, pc.getPlaca());
        psPc.executeUpdate();

        System.out.println("PC registrada correctamente con id_equipo: " + idEquipo);

      
    } catch (Exception e) {
        e.printStackTrace();
    }
    
    return idRegistro;
}
    
   public Equipo traerEquipoId(Connection con, int id) {
        Equipo equipo = null;
        String sql = "CALL traerEquipoID(?)";

        try {
            PreparedStatement ps = con.prepareCall(sql);
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) { // Como devuelve una sola fila, usamos `if` en lugar de `while`
                equipo = new Equipo(
                        rs.getInt("id_equipo"),
                        rs.getString("tipo_de_equipo"),
                        rs.getString("especificaciones")
                );
            }

        } catch (SQLException e) {
            e.printStackTrace();
            System.out.println("errorpar traer");
        }
        return equipo;
    }
    
}
