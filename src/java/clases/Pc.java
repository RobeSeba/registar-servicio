/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package clases;

/**
 *
 * @author Roberto
 */
public class Pc extends Equipo{
    private String placa;

    public Pc(String placa, String tipo_equipo, String especificaciones) {
        super(tipo_equipo, especificaciones);
        this.placa = placa;
    }

    public Pc(String placa, int id_equipo, String tipo_equipo, String especificaciones) {
        super(id_equipo, tipo_equipo, especificaciones);
        this.placa = placa;
    }
 
   

    public String getPlaca() {
        return placa;
    }

    public void setPlaca(String placa) {
        this.placa = placa;
    }

   

   
    
}
