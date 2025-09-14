/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package ClasesDAO;

import conexion.Conexion;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;

/**
 *
 * @author Roberto
 */
public class FichaServicioDAO {
    
    public void registrarEnFichaServicio(int idFicha, int idServicio, double Precio , double descuento, Connection con) {


    try {
        String sqlRegistro = "INSERT INTO fichaxservicio (id_registro,id_servicio,precio, descuento) VALUES (?, ?, ?,?)";
        PreparedStatement psRegistro = con.prepareStatement(sqlRegistro);
        psRegistro.setInt(1, idFicha);
        psRegistro.setInt(2, idServicio);
        psRegistro.setDouble(3, Precio);
        psRegistro.setDouble(4, descuento);
        psRegistro.executeUpdate();

        System.out.println("Registro creado correctamente para ficha ID: " + idFicha);
        System.out.println("registro para servicio con id: " + idServicio);

        psRegistro.close();

    } catch (Exception e) {
        System.err.println("Error al registrar en fichaServicio: " + e.getMessage());
    }finally {
           
        }
}


}
