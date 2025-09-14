/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package ClasesDAO;

import clases.Servicio;
import conexion.Conexion;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.logging.Level;
import java.util.logging.Logger;
import testeo.testeo;

/**
 *
 * @author Roberto
 */
public class ServicioDAO {

    /*devuelde el id del servicio*/
    public int registrarServicio(Servicio servicio, Connection con) {
        int idServicio = -1;

        String sql = "INSERT INTO servicio(tipo_servicio) VALUES (?)";

        try {
            PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            ps.setString(1, servicio.getTipo_servicio());

            ps.executeUpdate();

            ResultSet rs = ps.getGeneratedKeys();
            if (rs.next()) {
                idServicio = rs.getInt(1);
                System.out.println("Servicio registrado correctamente.: " + idServicio);
            }
            // Prueba directa a la base de datos para confirmar que el servicio ya está
            PreparedStatement test = con.prepareStatement("SELECT * FROM servicio WHERE id_servicio = ?");
            test.setInt(1, idServicio);
            ResultSet testRs = test.executeQuery();
            if (testRs.next()) {
                System.out.println("Confirmado en BD: el servicio con ID " + idServicio + " existe.");
            } else {
                System.out.println("¡ERROR! El servicio con ID " + idServicio + " NO EXISTE aún en la BD.");
            }

        } catch (Exception e) {
            System.err.println("Error al registrar Servicio: " + e.getMessage());
        } finally {

        }
        return idServicio;

    }
}
