/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package clases;

/**
 *
 * @author Roberto
 */
public class Equipo {
    private int id_equipo;
    private String tipo_equipo;
    private String especificaciones;

    public Equipo() {
    }
    

    public Equipo(int id_equipo, String tipo_equipo, String especificaciones) {
        this.id_equipo = id_equipo;
        this.tipo_equipo = tipo_equipo;
        this.especificaciones = especificaciones;
    }
    public Equipo( String tipo_equipo, String especificaciones) {
        
        this.tipo_equipo = tipo_equipo;
        this.especificaciones = especificaciones;
    }

    public int getId_equipo() {
        return id_equipo;
    }

    public void setId_equipo(int id_equipo) {
        this.id_equipo = id_equipo;
    }

    public String getTipo_equipo() {
        return tipo_equipo;
    }

    public void setTipo_equipo(String tipo_equipo) {
        this.tipo_equipo = tipo_equipo;
    }

    public String getEspecificaciones() {
        return especificaciones;
    }

    public void setEspecificaciones(String especificaciones) {
        this.especificaciones = especificaciones;
    }

    
    
}
